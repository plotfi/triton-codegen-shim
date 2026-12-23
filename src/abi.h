// Mirror of the C ABI between Triton and libtriton_amd_codegen.so.
//
// Source of truth: triton/third_party/amd/backend/codegen/amdgpu_codegen.cc
// (CodegenOptions, codegenABIVersion) and the ctypes mirror
// _AMDGPUCodegenOptions in triton/third_party/amd/backend/compiler.py.
// Keep all three in sync; a layout change must bump kCodegenABIVersion.
#pragma once

#include <cstddef>
#include <cstdint>

namespace shim {

constexpr uint32_t kCodegenABIVersion = 2;

struct CodegenOptions {
  uint32_t abiVersion;
  const char *triple;
  const char *processor;
  const char *features;
  const char *abi;
  const char *flags;
  const char *disabledPasses;
  uint8_t enableFPFusion;
  uint8_t disableOptimization;
  uint8_t canonicalizeGEP;
  uint8_t dumpIR;
  uint8_t enableTiming;
  uint8_t enableMISched; // read only by translate_mir_to_asm
  uint8_t emitObject;    // read only by translate_mir_to_asm
};

using CompileFn = int (*)(const char *, size_t, const CodegenOptions *,
                          char **, size_t *, char **);
using ToMirFn = int (*)(const char *, size_t, const CodegenOptions *, char **,
                        size_t *, char **, size_t *, char **);
using MirToAsmFn = int (*)(const char *, size_t, const CodegenOptions *,
                           char **, size_t *, char **);
using AssembleFn = int (*)(const char *, size_t, const char *, const char *,
                           const char *, char **, size_t *, char **);
using FreeFn = void (*)(void *);
using RevisionFn = const char *(*)();

} // namespace shim
