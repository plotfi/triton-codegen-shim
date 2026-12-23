#include "amdgcn.h"

#include "util.h"

#include "llvm/ADT/SmallString.h"
#include "llvm/ADT/StringExtras.h"
#include "llvm/ADT/StringSet.h"
#include "llvm/Support/SourceMgr.h"
#include "llvm/Support/YAMLParser.h"

#include <map>

namespace shim::amdgcn {

namespace {

// "; NumVgprs: 12" style comments the AMDGPU asm printer emits per kernel.
const std::pair<const char *, const char *> kStatComments[] = {
    {"NumVgprs", "vgpr"},          {"NumAgprs", "agpr"},
    {"TotalNumVgprs", "total_vgpr"}, {"NumSgprs", "sgpr"},
    {"TotalNumSgprs", "total_sgpr"}, {"ScratchSize", "scratch_bytes"},
    {"Occupancy", "occupancy"},    {"LDSByteSize", "lds_bytes"},
};

const char *classify(llvm::StringRef mnemonic) {
  if (mnemonic.starts_with("v_mfma") || mnemonic.starts_with("v_smfmac") ||
      mnemonic.starts_with("v_wmma") || mnemonic.starts_with("v_swmmac"))
    return "matrix";
  if (mnemonic.starts_with("s_waitcnt") || mnemonic.starts_with("s_wait_"))
    return "wait";
  if (mnemonic.starts_with("s_barrier"))
    return "barrier";
  if (mnemonic.starts_with("s_cbranch") || mnemonic == "s_branch" ||
      mnemonic.starts_with("s_setpc") || mnemonic.starts_with("s_swappc"))
    return "branch";
  if (mnemonic == "s_nop" || mnemonic.starts_with("s_sleep"))
    return "nop";
  if (mnemonic.starts_with("s_load") || mnemonic.starts_with("s_buffer_load") ||
      mnemonic.starts_with("s_store") || mnemonic.starts_with("s_buffer_store"))
    return "smem";
  if (mnemonic.starts_with("global_") || mnemonic.starts_with("buffer_") ||
      mnemonic.starts_with("flat_") || mnemonic.starts_with("scratch_") ||
      mnemonic.starts_with("tensor_"))
    return "vmem";
  if (mnemonic.starts_with("ds_"))
    return "lds";
  if (mnemonic.starts_with("v_"))
    return "valu";
  if (mnemonic.starts_with("s_"))
    return "salu";
  return "other";
}

llvm::json::Value yamlToJson(llvm::yaml::Node *node) {
  if (!node)
    return nullptr;
  if (auto *scalar = llvm::dyn_cast<llvm::yaml::ScalarNode>(node)) {
    llvm::SmallString<64> storage;
    return scalar->getValue(storage).str();
  }
  if (auto *block = llvm::dyn_cast<llvm::yaml::BlockScalarNode>(node))
    return block->getValue().str();
  if (auto *sequence = llvm::dyn_cast<llvm::yaml::SequenceNode>(node)) {
    llvm::json::Array array;
    for (llvm::yaml::Node &item : *sequence)
      array.push_back(yamlToJson(&item));
    return std::move(array);
  }
  if (auto *mapping = llvm::dyn_cast<llvm::yaml::MappingNode>(node)) {
    llvm::json::Object object;
    for (llvm::yaml::KeyValueNode &kv : *mapping) {
      llvm::SmallString<64> storage;
      auto *key = llvm::dyn_cast_or_null<llvm::yaml::ScalarNode>(kv.getKey());
      std::string name = key ? key->getValue(storage).str() : "?";
      object[name] = yamlToJson(kv.getValue());
    }
    return std::move(object);
  }
  return nullptr;
}

// Kernel metadata keys a semantically equivalent candidate may change.
const llvm::StringSet<> &mayDiffer() {
  static const llvm::StringSet<> keys = {
      ".sgpr_count",       ".vgpr_count",
      ".agpr_count",       ".sgpr_spill_count",
      ".vgpr_spill_count", ".private_segment_fixed_size",
      ".group_segment_fixed_size", ".uses_dynamic_stack"};
  return keys;
}

std::string kernelName(const llvm::json::Object &kernel) {
  if (auto name = kernel.getString(".name"))
    return name->str();
  return "?";
}

int64_t asInt(const llvm::json::Object &object, llvm::StringRef key) {
  int64_t value = 0;
  if (auto text = object.getString(key))
    text->getAsInteger(10, value);
  return value;
}

} // namespace

llvm::json::Object stats(llvm::StringRef assembly) {
  llvm::json::Object result;
  std::map<std::string, int64_t> mix;
  int64_t instructions = 0;
  llvm::SmallVector<llvm::StringRef, 0> lines;
  assembly.split(lines, '\n');
  for (llvm::StringRef raw : lines) {
    llvm::StringRef line = raw.trim();
    if (line.starts_with(";")) {
      llvm::StringRef comment = line.drop_front().trim();
      for (auto [label, key] : kStatComments) {
        if (!comment.consume_front(label))
          continue;
        if (!comment.consume_front(":"))
          break;
        int64_t value = 0;
        llvm::StringRef digits = comment.trim().take_while(llvm::isDigit);
        if (!digits.getAsInteger(10, value) && !result.get(key))
          result[key] = value;
        break;
      }
      continue;
    }
    // Instructions are tab-indented mnemonics; skip directives and labels.
    if (!raw.starts_with("\t") || line.empty() || line.starts_with(".") ||
        line.ends_with(":"))
      continue;
    llvm::StringRef mnemonic = line.take_until([](char c) {
      return c == ' ' || c == '\t' || c == ';';
    });
    if (mnemonic.empty() || !llvm::isAlpha(mnemonic.front()))
      continue;
    ++instructions;
    ++mix[classify(mnemonic)];
  }
  result["instructions"] = instructions;
  llvm::json::Object mixJson;
  for (auto &[name, count] : mix)
    mixJson[name] = count;
  result["mix"] = std::move(mixJson);
  return result;
}

bool metadata(llvm::StringRef assembly, llvm::json::Value &out,
              std::string &target, std::string &err) {
  size_t targetPos = assembly.find(".amdgcn_target");
  if (targetPos != llvm::StringRef::npos) {
    llvm::StringRef rest = assembly.substr(targetPos);
    size_t open = rest.find('"');
    size_t close = open == llvm::StringRef::npos
                       ? llvm::StringRef::npos
                       : rest.find('"', open + 1);
    if (close != llvm::StringRef::npos)
      target = rest.slice(open + 1, close).str();
  }
  size_t begin = assembly.find(".amdgpu_metadata");
  size_t end = assembly.find(".end_amdgpu_metadata");
  if (begin == llvm::StringRef::npos || end == llvm::StringRef::npos ||
      end < begin) {
    err = "no .amdgpu_metadata block";
    return false;
  }
  llvm::StringRef yaml = assembly.slice(begin, end);
  yaml = yaml.drop_front(yaml.find('\n') + 1); // drop the directive line
  llvm::SourceMgr sources;
  std::string diagnostics;
  sources.setDiagHandler(
      [](const llvm::SMDiagnostic &d, void *ctx) {
        *static_cast<std::string *>(ctx) += d.getMessage().str() + "; ";
      },
      &diagnostics);
  llvm::yaml::Stream stream(yaml, sources);
  auto doc = stream.begin();
  if (doc == stream.end()) {
    err = "empty .amdgpu_metadata";
    return false;
  }
  out = yamlToJson(doc->getRoot());
  if (stream.failed()) {
    err = "invalid .amdgpu_metadata YAML: " + diagnostics;
    return false;
  }
  return true;
}

llvm::json::Object Compatibility::toJson() const {
  llvm::json::Array errorList, warningList;
  for (const auto &e : errors)
    errorList.push_back(e);
  for (const auto &w : warnings)
    warningList.push_back(w);
  return llvm::json::Object{{"ok", ok},
                            {"errors", std::move(errorList)},
                            {"warnings", std::move(warningList)}};
}

Compatibility compare(llvm::StringRef reference, llvm::StringRef candidate) {
  Compatibility result;
  auto error = [&](std::string message) {
    result.ok = false;
    result.errors.push_back(std::move(message));
  };

  llvm::json::Value refMeta = nullptr, candMeta = nullptr;
  std::string refTarget, candTarget, err;
  if (!metadata(reference, refMeta, refTarget, err)) {
    error("reference: " + err);
    return result;
  }
  err.clear();
  if (!metadata(candidate, candMeta, candTarget, err)) {
    error("candidate: " + err);
    return result;
  }
  if (refTarget != candTarget)
    error(".amdgcn_target differs: '" + refTarget + "' vs '" + candTarget +
          "'");

  const auto *ref = refMeta.getAsObject();
  const auto *cand = candMeta.getAsObject();
  if (!ref || !cand) {
    error("metadata is not a mapping");
    return result;
  }
  for (const char *key : {"amdhsa.target", "amdhsa.version"}) {
    const auto *a = ref->get(key);
    const auto *b = cand->get(key);
    if (!a || !b || toJson(*a, false) != toJson(*b, false))
      error(std::string(key) + " differs");
  }

  std::map<std::string, const llvm::json::Object *> refKernels, candKernels;
  auto collect = [](const llvm::json::Object *meta, auto &into) {
    if (const auto *kernels = meta->getArray("amdhsa.kernels"))
      for (const auto &k : *kernels)
        if (const auto *object = k.getAsObject())
          into[kernelName(*object)] = object;
  };
  collect(ref, refKernels);
  collect(cand, candKernels);
  if (refKernels.empty())
    error("reference declares no kernels");

  for (const auto &[name, refKernel] : refKernels) {
    auto it = candKernels.find(name);
    if (it == candKernels.end()) {
      error("kernel '" + name + "' missing from candidate");
      continue;
    }
    const llvm::json::Object &candKernel = *it->second;
    llvm::StringSet<> keys;
    for (const auto &kv : *refKernel)
      keys.insert(kv.first.str());
    for (const auto &kv : candKernel)
      keys.insert(kv.first.str());
    for (const auto &key : keys) {
      llvm::StringRef k = key.getKey();
      const auto *a = refKernel->get(k);
      const auto *b = candKernel.get(k);
      std::string av = a ? toJson(*a, false) : "<absent>";
      std::string bv = b ? toJson(*b, false) : "<absent>";
      if (av == bv)
        continue;
      if (mayDiffer().contains(k))
        continue;
      error("kernel '" + name + "' " + k.str() + " differs: " + av + " vs " +
            bv);
    }
    int64_t refLds = asInt(*refKernel, ".group_segment_fixed_size");
    int64_t candLds = asInt(candKernel, ".group_segment_fixed_size");
    if (candLds > refLds)
      result.warnings.push_back("kernel '" + name + "' static LDS grows " +
                                std::to_string(refLds) + " -> " +
                                std::to_string(candLds) + " bytes");
    int64_t refScratch = asInt(*refKernel, ".private_segment_fixed_size");
    int64_t candScratch = asInt(candKernel, ".private_segment_fixed_size");
    if (candScratch > refScratch)
      result.warnings.push_back("kernel '" + name + "' scratch grows " +
                                std::to_string(refScratch) + " -> " +
                                std::to_string(candScratch) + " bytes");
    if (asInt(candKernel, ".vgpr_spill_count") >
        asInt(*refKernel, ".vgpr_spill_count"))
      result.warnings.push_back("kernel '" + name + "' VGPR spills increase");
  }
  for (const auto &[name, _] : candKernels)
    if (!refKernels.count(name))
      error("candidate adds kernel '" + name + "'");
  return result;
}

} // namespace shim::amdgcn
