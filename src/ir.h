// The bitcode reader/writer half of the Triton <-> codegen interface, backed by
// the shim's private static LLVM.
#pragma once

#include "llvm/ADT/StringRef.h"

#include <string>
#include <vector>

namespace shim::ir {

struct KernelSignature {
  std::string name;
  std::string type; // printed FunctionType
  unsigned callingConv = 0;
  bool operator==(const KernelSignature &o) const {
    return name == o.name && type == o.type && callingConv == o.callingConv;
  }
};

// Bitcode (or textual IR) -> textual IR.
bool toText(llvm::StringRef module, std::string &text, std::string &err);
// Textual IR (or bitcode) -> verified bitcode.
bool toBitcode(llvm::StringRef module, std::string &bitcode, std::string &err);
// AMDGPU kernels (amdgpu_kernel calling convention) defined in the module.
bool kernels(llvm::StringRef module, std::vector<KernelSignature> &out,
             std::string &err);

} // namespace shim::ir
