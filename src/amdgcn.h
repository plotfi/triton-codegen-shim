// Static analysis of AMDGCN assembly produced by a codegen backend or an agent.
#pragma once

#include "llvm/ADT/StringRef.h"
#include "llvm/Support/JSON.h"

#include <string>
#include <vector>

namespace shim::amdgcn {

// Register usage, occupancy, LDS/scratch and instruction mix, as JSON.
llvm::json::Object stats(llvm::StringRef assembly);

// The .amdgpu_metadata YAML document converted to JSON (all scalars as
// strings), plus the .amdgcn_target string.
bool metadata(llvm::StringRef assembly, llvm::json::Value &out,
              std::string &target, std::string &err);

struct Compatibility {
  bool ok = true;
  std::vector<std::string> errors;   // candidate must be rejected
  std::vector<std::string> warnings; // allowed, but worth knowing
  llvm::json::Object toJson() const;
};

// Checks that `candidate` can replace `reference` without changing how Triton
// launches the kernel: same target, kernels, argument layout, kernarg size,
// wavefront and workgroup sizes. Register counts, scratch and LDS may differ.
Compatibility compare(llvm::StringRef reference, llvm::StringRef candidate);

} // namespace shim::amdgcn
