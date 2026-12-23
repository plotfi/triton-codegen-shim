// libtriton_amd_codegen_shim.so
//
// Implements the libtriton_amd_codegen.so C ABI (version 2) so Triton can load
// it through TRITON_AMD_CODEGEN_PATH. Every request is forwarded to a real
// reference backend; depending on SHIM_MODE the shim also records sessions,
// compares against a candidate backend, or substitutes validated candidate
// code written by an agent. See README.md for the configuration variables.

#include "abi.h"
#include "agent.h"
#include "amdgcn.h"
#include "backend.h"
#include "ir.h"
#include "session.h"
#include "util.h"

#include "llvm/Support/raw_ostream.h"

#include <dlfcn.h>
#include <mutex>
#include <set>
#include <string>

#define SHIM_EXPORT extern "C" __attribute__((visibility("default")))

using namespace shim;

namespace {

enum class Mode { Passthrough, Compare, Candidate, Agent };

struct Config {
  Mode mode = Mode::Passthrough;
  std::string modeName = "passthrough";
  bool record = true;
  std::string referencePath;
  std::string candidatePath;
  std::string candidateFlags; // extra LLVM flags for the candidate library only
  std::string agentCommand;
  double agentTimeout = 1800;
  bool returnCandidate = false; // compare mode
  bool inAgent = false;
  std::string salt;
};

const Config &config() {
  static Config cfg = [] {
    Config c;
    c.modeName = llvm::StringRef(env("SHIM_MODE", "passthrough")).lower();
    if (c.modeName == "compare")
      c.mode = Mode::Compare;
    else if (c.modeName == "candidate")
      c.mode = Mode::Candidate;
    else if (c.modeName == "agent")
      c.mode = Mode::Agent;
    else
      c.modeName = "passthrough";
    c.record = envFlag("SHIM_RECORD", true);
    c.referencePath = env("SHIM_REFERENCE_LIB", SHIM_DEFAULT_REFERENCE_LIB);
    c.candidatePath = env("SHIM_CANDIDATE_LIB");
    c.candidateFlags = env("SHIM_CANDIDATE_FLAGS");
    c.agentCommand = env("SHIM_AGENT_CMD");
    llvm::StringRef(env("SHIM_AGENT_TIMEOUT", "1800"))
        .getAsDouble(c.agentTimeout);
    c.returnCandidate = env("SHIM_RETURN", "reference") == "candidate";
    c.inAgent = envFlag("SHIM_IN_AGENT", false);
    c.salt = env("SHIM_REVISION_SALT");
    return c;
  }();
  return cfg;
}

std::string selfPath() {
  Dl_info info;
  if (::dladdr(reinterpret_cast<void *>(&selfPath), &info) && info.dli_fname)
    return info.dli_fname;
  return "";
}

void warnOnce(const std::string &message) {
  static std::mutex mutex;
  static std::set<std::string> seen;
  std::lock_guard<std::mutex> lock(mutex);
  if (seen.insert(message).second)
    llvm::errs() << "[triton-codegen-shim] " << message << "\n";
}

Backend *reference(std::string &err) {
  return Backend::load(config().referencePath, err);
}

void writeOrWarn(const std::string &path, llvm::StringRef data) {
  std::string err;
  if (!writeFile(path, data, err))
    warnOnce(err);
}

void writeJsonOrWarn(const std::string &path, llvm::json::Object object) {
  std::string err;
  if (!writeJson(path, llvm::json::Value(std::move(object)), err))
    warnOnce(err);
}

llvm::json::Object statDelta(const llvm::json::Object &ref,
                             const llvm::json::Object &cand) {
  llvm::json::Object delta;
  for (const auto &kv : cand) {
    auto c = kv.second.getAsInteger();
    const auto *r = ref.get(kv.first);
    if (c && r && r->getAsInteger())
      delta[kv.first] = *c - *r->getAsInteger();
  }
  return delta;
}

// Validates candidate AMDGCN against the reference: ABI-relevant metadata must
// match and the reference assembler must accept it.
llvm::json::Object validateAssembly(const Backend &ref,
                                    const CodegenOptions *options,
                                    llvm::StringRef refAsm,
                                    llvm::StringRef candAsm, bool &ok) {
  amdgcn::Compatibility compat = amdgcn::compare(refAsm, candAsm);
  std::string object, err;
  bool assembled = ref.assemble(candAsm, options->triple, options->processor,
                                options->features ? options->features : "",
                                object, err);
  ok = compat.ok && assembled;
  llvm::json::Object refStats = amdgcn::stats(refAsm);
  llvm::json::Object candStats = amdgcn::stats(candAsm);
  llvm::json::Object report{{"ok", ok},
                            {"compatibility", compat.toJson()},
                            {"assembled", assembled},
                            {"object_bytes", static_cast<int64_t>(object.size())},
                            {"delta", statDelta(refStats, candStats)},
                            {"candidate_stats", std::move(candStats)}};
  if (!assembled)
    report["assembler_error"] = err;
  return report;
}

// Evaluates the agent/user candidate stored in a session: candidate.s if
// present, otherwise candidate.ll (recompiled by the reference backend).
// Returns false if the session holds no candidate.
bool evaluateStoredCandidate(const Backend &ref, const CodegenOptions *options,
                             llvm::StringRef bitcode, llvm::StringRef refAsm,
                             const Session &session, std::string &candAsm,
                             std::string &source, llvm::json::Object &report,
                             bool &ok) {
  ok = false;
  if (auto text = readFile(session.file("candidate.s"))) {
    source = "candidate.s";
    candAsm = *text;
    report = validateAssembly(ref, options, refAsm, candAsm, ok);
    report["source"] = source;
    return true;
  }
  auto ll = readFile(session.file("candidate.ll"));
  if (!ll)
    return false;
  source = "candidate.ll";
  report = llvm::json::Object{{"ok", false}, {"source", source}};
  std::string candBitcode, err;
  if (!ir::toBitcode(*ll, candBitcode, err)) {
    report["ir_error"] = err;
    return true;
  }
  std::vector<ir::KernelSignature> refKernels, candKernels;
  std::string kernelErr;
  ir::kernels(bitcode, refKernels, kernelErr);
  ir::kernels(candBitcode, candKernels, kernelErr);
  if (refKernels != candKernels) {
    report["ir_error"] = "kernel signatures differ from input.ll";
    return true;
  }
  if (!ref.compile(candBitcode, options, candAsm, err)) {
    report["compile_error"] = err;
    return true;
  }
  writeOrWarn(session.file("candidate_from_ll.s"), candAsm);
  report = validateAssembly(ref, options, refAsm, candAsm, ok);
  report["source"] = source;
  return true;
}

agent::Result runAgent(const Backend &ref, const CodegenOptions *options,
                       const Session &session) {
  static std::mutex agentMutex; // one agent at a time per process
  std::lock_guard<std::mutex> lock(agentMutex);
  agent::Result result;
  std::string promptPath, err;
  if (!agent::writeTask(session, ref.revision(), options->processor,
                        promptPath, err)) {
    result.error = err;
    return result;
  }
  std::string pythonPath = joinPath(SHIM_SOURCE_DIR, "python");
  std::string existing = env("PYTHONPATH");
  if (!existing.empty())
    pythonPath += ":" + existing;
  std::vector<std::pair<std::string, std::string>> extra = {
      {"SHIM_SESSION_DIR", session.dir},
      {"SHIM_PROMPT_FILE", promptPath},
      {"SHIM_KERNEL", session.kernel},
      {"SHIM_PROCESSOR", options->processor},
      {"SHIM_LIB", selfPath()},
      {"SHIM_REFERENCE_LIB", ref.path()},
      {"SHIM_IN_AGENT", "1"},
      // Anything the agent compiles through the shim uses stored candidates
      // instead of recursively spawning agents.
      {"SHIM_MODE", "candidate"},
      {"PYTHONPATH", pythonPath},
  };
  result = agent::run(agent::resolveCommand(config().agentCommand), session,
                      extra, config().agentTimeout);
  writeJsonOrWarn(session.file("agent.json"),
                  llvm::json::Object{{"command", config().agentCommand},
                   {"exit_code", result.exitCode},
                   {"timed_out", result.timedOut},
                   {"seconds", result.seconds},
                   {"error", result.error}});
  return result;
}

} // namespace

// ---------------------------------------------------------------------------
// Triton-facing ABI (identical signatures to libtriton_amd_codegen.so).
// ---------------------------------------------------------------------------

SHIM_EXPORT int triton_amdgpu_compile(const char *llvmIR, size_t llvmIRSize,
                                      const CodegenOptions *options,
                                      char **amdgcn, size_t *amdgcnSize,
                                      char **error) {
  if (error)
    *error = nullptr;
  if (amdgcn)
    *amdgcn = nullptr;
  if (amdgcnSize)
    *amdgcnSize = 0;
  if (!llvmIR || !options || !amdgcn || !amdgcnSize)
    return fail("invalid arguments", error);

  const Config &cfg = config();
  std::string err;
  Backend *ref = reference(err);
  if (!ref)
    return fail(err + " (set SHIM_REFERENCE_LIB)", error);

  llvm::StringRef bitcode(llvmIR, llvmIRSize);
  std::string refAsm;
  if (!ref->compile(bitcode, options, refAsm, err))
    return fail("reference: " + err, error);
  if (options->abiVersion != kCodegenABIVersion)
    return publish(refAsm, amdgcn, amdgcnSize, error); // cannot interpret

  bool wantSession = cfg.record || cfg.mode != Mode::Passthrough;
  Session session;
  if (wantSession && !openSession(bitcode, options, ref->revision(), session,
                                  err)) {
    warnOnce("session disabled: " + err);
    wantSession = false;
  }
  if (!wantSession)
    return publish(refAsm, amdgcn, amdgcnSize, error);

  writeOrWarn(session.file("reference.s"), refAsm);
  writeJsonOrWarn(session.file("reference.stats.json"), amdgcn::stats(refAsm));

  std::string chosen = refAsm;
  std::string used = "reference";
  llvm::json::Object verdict{{"mode", cfg.modeName}};

  auto tryCandidateLib = [&]() -> bool {
    if (cfg.candidatePath.empty())
      return false;
    std::string loadErr;
    Backend *cand = Backend::load(cfg.candidatePath, loadErr);
    llvm::json::Object report{{"candidate_lib", cfg.candidatePath}};
    // SHIM_CANDIDATE_FLAGS appends comma-separated LLVM options for the
    // candidate compile only. The candidate library is a separate LLVM copy
    // with its own cl::opt registry, so the reference compile is unaffected.
    CodegenOptions candOptions = *options;
    std::string candFlags = options->flags ? options->flags : "";
    if (!cfg.candidateFlags.empty()) {
      candFlags += candFlags.empty() ? "" : ",";
      candFlags += cfg.candidateFlags;
      candOptions.flags = candFlags.c_str();
    }
    std::string candAsm, compileErr;
    bool ok = false;
    if (!cand) {
      report["error"] = loadErr;
    } else if (!cand->compile(bitcode, &candOptions, candAsm, compileErr)) {
      report["revision"] = cand->revision();
      report["error"] = compileErr;
    } else {
      writeOrWarn(session.file("candidate_lib.s"), candAsm);
      report = validateAssembly(*ref, options, refAsm, candAsm, ok);
      report["candidate_lib"] = cfg.candidatePath;
      if (!cfg.candidateFlags.empty())
        report["candidate_flags"] = cfg.candidateFlags;
      report["revision"] = cand->revision();
      report["identical"] = candAsm == refAsm;
    }
    writeJsonOrWarn(session.file("compare.json"), std::move(report));
    if (ok && (cfg.mode != Mode::Compare || cfg.returnCandidate)) {
      chosen = candAsm;
      used = "candidate_lib";
    }
    return ok;
  };

  if (cfg.mode == Mode::Compare) {
    tryCandidateLib();
  } else if (cfg.mode == Mode::Candidate || cfg.mode == Mode::Agent) {
    std::string candAsm, source;
    llvm::json::Object report;
    bool ok = false;
    bool found = evaluateStoredCandidate(*ref, options, bitcode, refAsm,
                                         session, candAsm, source, report, ok);
    if (!found && cfg.mode == Mode::Agent && !cfg.inAgent &&
        !cfg.agentCommand.empty()) {
      agent::Result run = runAgent(*ref, options, session);
      verdict["agent"] = llvm::json::Object{{"exit_code", run.exitCode},
                                            {"timed_out", run.timedOut},
                                            {"seconds", run.seconds},
                                            {"error", run.error}};
      found = evaluateStoredCandidate(*ref, options, bitcode, refAsm, session,
                                      candAsm, source, report, ok);
    }
    if (found) {
      writeJsonOrWarn(session.file("validation.json"), llvm::json::Object(report));
      verdict["validation"] = std::move(report);
      if (ok) {
        chosen = candAsm;
        used = source;
      } else {
        warnOnce("rejected " + source + " for " + session.id +
                 " (see validation.json); using reference");
      }
    } else {
      tryCandidateLib();
    }
  }

  verdict["used"] = used;
  verdict["session"] = session.id;
  writeJsonOrWarn(session.file("verdict.json"), llvm::json::Object(verdict));
  logEvent(llvm::json::Object{{"event", "compile"},
            {"session", session.id},
            {"kernel", session.kernel},
            {"processor", options->processor ? options->processor : ""},
            {"mode", cfg.modeName},
            {"used", used}});
  return publish(chosen, amdgcn, amdgcnSize, error);
}

SHIM_EXPORT int triton_amdgpu_translate_to_mir(
    const char *llvmIR, size_t llvmIRSize, const CodegenOptions *options,
    char **mir, size_t *mirSize, char **dag, size_t *dagSize, char **error) {
  if (error)
    *error = nullptr;
  if (mir)
    *mir = nullptr;
  if (dag)
    *dag = nullptr;
  if (mirSize)
    *mirSize = 0;
  if (dagSize)
    *dagSize = 0;
  if (!llvmIR || !options || !mir || !mirSize || !dag || !dagSize)
    return fail("invalid arguments", error);
  std::string err, mirText, dagText;
  Backend *ref = reference(err);
  if (!ref)
    return fail(err, error);
  if (!ref->translateToMir(llvm::StringRef(llvmIR, llvmIRSize), options,
                           mirText, dagText, err))
    return fail("reference: " + err, error);
  if (publish(mirText, mir, mirSize, error))
    return 1;
  if (publish(dagText, dag, dagSize, error)) {
    std::free(*mir);
    *mir = nullptr;
    *mirSize = 0;
    return 1;
  }
  return 0;
}

SHIM_EXPORT int triton_amdgpu_translate_mir_to_asm(
    const char *mirText, size_t mirTextSize, const CodegenOptions *options,
    char **output, size_t *outputSize, char **error) {
  if (error)
    *error = nullptr;
  if (output)
    *output = nullptr;
  if (outputSize)
    *outputSize = 0;
  if (!mirText || !options || !output || !outputSize)
    return fail("invalid arguments", error);
  std::string err, out;
  Backend *ref = reference(err);
  if (!ref)
    return fail(err, error);
  if (!ref->translateMirToAsm(llvm::StringRef(mirText, mirTextSize), options,
                              out, err))
    return fail("reference: " + err, error);
  return publish(out, output, outputSize, error);
}

SHIM_EXPORT int triton_amdgpu_assemble(const char *assembly,
                                       size_t assemblySize, const char *triple,
                                       const char *processor,
                                       const char *features, char **object,
                                       size_t *objectSize, char **error) {
  if (error)
    *error = nullptr;
  if (object)
    *object = nullptr;
  if (objectSize)
    *objectSize = 0;
  if (!assembly || !triple || !processor || !features || !object ||
      !objectSize)
    return fail("invalid arguments", error);
  std::string err, out;
  Backend *ref = reference(err);
  if (!ref)
    return fail(err, error);
  if (!ref->assemble(llvm::StringRef(assembly, assemblySize), triple,
                     processor, features, out, err))
    return fail("reference: " + err, error);
  return publish(out, object, objectSize, error);
}

SHIM_EXPORT void triton_amdgpu_free(void *pointer) { std::free(pointer); }

// Triton keys its kernel cache on this string, so it names everything that
// changes the code the shim returns.
SHIM_EXPORT const char *triton_amdgpu_revision() {
  static const std::string revision = [] {
    const Config &cfg = config();
    std::string err;
    Backend *ref = reference(err);
    std::string rev = std::string("shim-") + SHIM_VERSION + "+" +
                      cfg.modeName + "+ref:" +
                      (ref ? ref->revision() : "unavailable");
    if (!cfg.candidatePath.empty() && cfg.mode != Mode::Passthrough) {
      Backend *cand = Backend::load(cfg.candidatePath, err);
      rev += "+cand:" + (cand ? cand->revision() : "unavailable");
      if (!cfg.candidateFlags.empty())
        rev += "+cflags:" + cfg.candidateFlags;
    }
    if (!cfg.salt.empty())
      rev += "+salt:" + cfg.salt;
    return rev;
  }();
  return revision.c_str();
}

// ---------------------------------------------------------------------------
// Shim-only API (used by the Python tools; not called by Triton).
// ---------------------------------------------------------------------------

SHIM_EXPORT const char *triton_amdgpu_shim_version() { return SHIM_VERSION; }

SHIM_EXPORT int triton_amdgpu_shim_bitcode_to_text(const char *module,
                                                   size_t size, char **text,
                                                   size_t *textSize,
                                                   char **error) {
  if (error)
    *error = nullptr;
  std::string out, err;
  if (!module || !text || !textSize)
    return fail("invalid arguments", error);
  if (!ir::toText(llvm::StringRef(module, size), out, err))
    return fail(err, error);
  return publish(out, text, textSize, error);
}

SHIM_EXPORT int triton_amdgpu_shim_text_to_bitcode(const char *module,
                                                   size_t size, char **bitcode,
                                                   size_t *bitcodeSize,
                                                   char **error) {
  if (error)
    *error = nullptr;
  std::string out, err;
  if (!module || !bitcode || !bitcodeSize)
    return fail("invalid arguments", error);
  if (!ir::toBitcode(llvm::StringRef(module, size), out, err))
    return fail(err, error);
  return publish(out, bitcode, bitcodeSize, error);
}

SHIM_EXPORT int triton_amdgpu_shim_asm_stats(const char *assembly, size_t size,
                                             char **json, size_t *jsonSize,
                                             char **error) {
  if (error)
    *error = nullptr;
  if (!assembly || !json || !jsonSize)
    return fail("invalid arguments", error);
  return publish(toJson(llvm::json::Value(
                     amdgcn::stats(llvm::StringRef(assembly, size)))),
                 json, jsonSize, error);
}

SHIM_EXPORT int triton_amdgpu_shim_compare_asm(const char *reference,
                                               size_t referenceSize,
                                               const char *candidate,
                                               size_t candidateSize,
                                               char **json, size_t *jsonSize,
                                               char **error) {
  if (error)
    *error = nullptr;
  if (!reference || !candidate || !json || !jsonSize)
    return fail("invalid arguments", error);
  auto compat = amdgcn::compare(llvm::StringRef(reference, referenceSize),
                                llvm::StringRef(candidate, candidateSize));
  return publish(toJson(llvm::json::Value(compat.toJson())), json, jsonSize,
                 error);
}

// Re-runs the reference backend on a session's input and validates its stored
// candidate. Writes <session>/validation.json and returns the same report.
SHIM_EXPORT int triton_amdgpu_shim_validate_session(const char *dir,
                                                    char **json,
                                                    size_t *jsonSize,
                                                    char **error) {
  if (error)
    *error = nullptr;
  if (!dir || !json || !jsonSize)
    return fail("invalid arguments", error);
  std::string err;
  Session session;
  if (!loadSession(dir, session, err))
    return fail(err, error);
  auto optionsJson = readJson(session.file("options.json"), err);
  OwnedOptions options;
  if (!optionsJson || !optionsFromJson(*optionsJson, options, err))
    return fail(err, error);
  auto bitcode = readFile(session.file("input.bc"));
  if (!bitcode)
    return fail("missing input.bc in " + session.dir, error);
  Backend *ref = reference(err);
  if (!ref)
    return fail(err, error);
  std::string refAsm;
  if (!ref->compile(*bitcode, &options.raw, refAsm, err))
    return fail("reference: " + err, error);

  std::string candAsm, source;
  llvm::json::Object report;
  bool ok = false;
  if (!evaluateStoredCandidate(*ref, &options.raw, *bitcode, refAsm, session,
                               candAsm, source, report, ok))
    report = llvm::json::Object{
        {"ok", false},
        {"source", nullptr},
        {"error", "no candidate.s or candidate.ll in session"}};
  report["session"] = session.id;
  report["reference_revision"] = ref->revision();
  report["reference_stats"] = amdgcn::stats(refAsm);
  std::string text = toJson(llvm::json::Value(std::move(report)));
  writeOrWarn(session.file("validation.json"), text + "\n");
  return publish(text, json, jsonSize, error);
}
