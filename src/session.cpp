#include "session.h"

#include "ir.h"
#include "util.h"

#include "llvm/ADT/StringExtras.h"
#include "llvm/Support/Path.h"

#include <unistd.h>

namespace shim {

std::string Session::file(llvm::StringRef name) const {
  return joinPath(dir, name);
}

void OwnedOptions::bind() {
  raw.abiVersion = kCodegenABIVersion;
  raw.triple = triple.c_str();
  raw.processor = processor.c_str();
  raw.features = features.c_str();
  raw.abi = abi.c_str();
  raw.flags = flags.c_str();
  raw.disabledPasses = disabledPasses.c_str();
}

std::string workdir() {
  std::string dir = env("SHIM_WORKDIR");
  if (!dir.empty())
    return dir;
  std::string cache = env("XDG_CACHE_HOME");
  if (cache.empty())
    cache = joinPath(env("HOME", "/tmp"), ".cache");
  return joinPath(cache, "triton-codegen-shim");
}

static const char *orEmpty(const char *s) { return s ? s : ""; }

llvm::json::Object optionsToJson(const CodegenOptions *o) {
  return llvm::json::Object{
      {"abi_version", static_cast<int64_t>(o->abiVersion)},
      {"triple", orEmpty(o->triple)},
      {"processor", orEmpty(o->processor)},
      {"features", orEmpty(o->features)},
      {"abi", orEmpty(o->abi)},
      {"flags", orEmpty(o->flags)},
      {"disabled_passes", orEmpty(o->disabledPasses)},
      {"enable_fp_fusion", o->enableFPFusion != 0},
      {"disable_optimization", o->disableOptimization != 0},
      {"canonicalize_gep", o->canonicalizeGEP != 0},
      {"dump_ir", o->dumpIR != 0},
      {"enable_timing", o->enableTiming != 0},
      {"enable_misched", o->enableMISched != 0},
      {"emit_object", o->emitObject != 0},
  };
}

bool optionsFromJson(const llvm::json::Value &json, OwnedOptions &out,
                     std::string &err) {
  const auto *o = json.getAsObject();
  if (!o) {
    err = "options.json is not an object";
    return false;
  }
  auto str = [&](const char *key) {
    auto v = o->getString(key);
    return v ? v->str() : std::string();
  };
  auto flag = [&](const char *key) -> uint8_t {
    auto v = o->getBoolean(key);
    return v && *v ? 1 : 0;
  };
  out.triple = str("triple");
  out.processor = str("processor");
  out.features = str("features");
  out.abi = str("abi");
  out.flags = str("flags");
  out.disabledPasses = str("disabled_passes");
  out.raw.enableFPFusion = flag("enable_fp_fusion");
  out.raw.disableOptimization = flag("disable_optimization");
  out.raw.canonicalizeGEP = flag("canonicalize_gep");
  out.raw.dumpIR = 0;
  out.raw.enableTiming = 0;
  out.raw.enableMISched = flag("enable_misched");
  out.raw.emitObject = flag("emit_object");
  out.bind();
  if (out.triple.empty() || out.processor.empty()) {
    err = "options.json lacks triple/processor";
    return false;
  }
  return true;
}

static std::string sanitize(llvm::StringRef name) {
  std::string out;
  for (char c : name.take_front(80))
    out += (llvm::isAlnum(c) || c == '_' || c == '-') ? c : '_';
  return out.empty() ? "module" : out;
}

bool openSession(llvm::StringRef bitcode, const CodegenOptions *options,
                 llvm::StringRef referenceRevision, Session &session,
                 std::string &err) {
  // Key on everything that can change the generated code.
  llvm::json::Object keyed = optionsToJson(options);
  keyed.erase("dump_ir");
  keyed.erase("enable_timing");
  // Key on the canonicalized module so that moving code around in the Python
  // source (which only changes debug locations) keeps the same session.
  std::string keyMaterial, canonErr;
  if (!ir::canonicalBitcode(bitcode, keyMaterial, canonErr))
    keyMaterial = bitcode.str();
  keyMaterial.push_back('\0');
  keyMaterial += toJson(llvm::json::Value(std::move(keyed)), false);
  session.key = sha256Hex(keyMaterial).substr(0, 16);

  std::vector<ir::KernelSignature> kernels;
  std::string irErr;
  if (ir::kernels(bitcode, kernels, irErr) && !kernels.empty())
    session.kernel = kernels.front().name;
  else
    session.kernel = "module";

  session.id = sanitize(session.kernel) + "-" +
               sanitize(orEmpty(options->processor)) + "-" + session.key;
  session.dir = joinPath(workdir(), session.id);
  if (!makeDirs(session.dir, err))
    return false;

  if (!fileExists(session.file("input.bc")) &&
      !writeFile(session.file("input.bc"), bitcode, err))
    return false;
  if (!fileExists(session.file("input.ll"))) {
    std::string text;
    if (!ir::toText(bitcode, text, irErr))
      text = "; shim could not decode the input bitcode: " + irErr + "\n";
    if (!writeFile(session.file("input.ll"), text, err))
      return false;
  }
  if (!fileExists(session.file("options.json")) &&
      !writeJson(session.file("options.json"),
                 llvm::json::Value(optionsToJson(options)), err))
    return false;

  llvm::json::Object meta{{"id", session.id},
                          {"kernel", session.kernel},
                          {"key", session.key},
                          {"processor", orEmpty(options->processor)},
                          {"reference_revision", referenceRevision.str()},
                          {"updated", nowSeconds()}};
  std::string ignored;
  if (auto old = readJson(session.file("meta.json"), ignored))
    if (const auto *object = old->getAsObject())
      if (auto created = object->getNumber("created"))
        meta["created"] = *created;
  if (!meta.get("created"))
    meta["created"] = nowSeconds();
  return writeJson(session.file("meta.json"), llvm::json::Value(std::move(meta)),
                   err);
}

bool loadSession(llvm::StringRef dir, Session &session, std::string &err) {
  session.dir = dir.str();
  auto meta = readJson(joinPath(dir, "meta.json"), err);
  if (!meta)
    return false;
  const auto *object = meta->getAsObject();
  if (!object) {
    err = "meta.json is not an object";
    return false;
  }
  if (auto v = object->getString("id"))
    session.id = v->str();
  if (auto v = object->getString("kernel"))
    session.kernel = v->str();
  if (auto v = object->getString("key"))
    session.key = v->str();
  return true;
}

void logEvent(llvm::json::Object event) {
  event["ts"] = nowSeconds();
  event["pid"] = static_cast<int64_t>(::getpid());
  std::string line = toJson(llvm::json::Value(std::move(event)), false);
  std::string dir = workdir();
  std::string ignored;
  if (makeDirs(dir, ignored))
    appendLine(joinPath(dir, "events.jsonl"), line);
  std::string extra = env("SHIM_EVENT_LOG");
  if (!extra.empty())
    appendLine(extra, line);
}

} // namespace shim
