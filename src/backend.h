// A dlopen'd libtriton_amd_codegen.so (the reference or a candidate).
//
// Every result is copied into a std::string and the backend's own buffer is
// released with the backend's triton_amdgpu_free, so ownership never leaks
// across libraries.
#pragma once

#include "abi.h"

#include "llvm/ADT/StringRef.h"

#include <string>

namespace shim {

class Backend {
public:
  // Loads (once per path) and returns nullptr with `err` on failure. Refuses to
  // load another shim, which would recurse.
  static Backend *load(const std::string &path, std::string &err);

  const std::string &path() const { return path_; }
  const std::string &revision() const { return revision_; }

  bool compile(llvm::StringRef bitcode, const CodegenOptions *options,
               std::string &assembly, std::string &err) const;
  bool translateToMir(llvm::StringRef bitcode, const CodegenOptions *options,
                      std::string &mir, std::string &dag,
                      std::string &err) const;
  bool translateMirToAsm(llvm::StringRef mir, const CodegenOptions *options,
                         std::string &output, std::string &err) const;
  bool assemble(llvm::StringRef assembly, const char *triple,
                const char *processor, const char *features,
                std::string &object, std::string &err) const;

private:
  std::string take(char *buffer, size_t size) const;
  std::string takeError(char *error, llvm::StringRef fallback) const;

  std::string path_;
  std::string revision_;
  CompileFn compile_ = nullptr;
  ToMirFn toMir_ = nullptr;
  MirToAsmFn mirToAsm_ = nullptr;
  AssembleFn assemble_ = nullptr;
  FreeFn free_ = nullptr;
};

} // namespace shim
