# Working on triton-codegen-shim

- This repo builds `libtriton_amd_codegen_shim.so`, which implements Triton's AMD codegen C ABI (version 2). The source of truth for that ABI is Triton's `third_party/amd/backend/codegen/amdgpu_codegen.cc` (`CodegenOptions`, `codegenABIVersion`) and `third_party/amd/backend/compiler.py` (`_AMDGPUCodegenOptions`). `src/abi.h` and `python/triton_codegen_shim/abi.py` mirror it. Change all of them together.
- The shim must stay a transparent drop-in. In `passthrough` mode it returns the reference backend's bytes unchanged (`test_passthrough_matches_direct_backend`). Never return unvalidated candidate code: any validation failure falls back to the reference.
- Keep the shim's LLVM private: static libraries only, the `triton_amdgpu_*` export list, `--exclude-libs,ALL`, `-z defs`, and `NDEBUG` matched to the SDK's assertions setting. The library is built without exceptions or RTTI, so use LLVM Support (`llvm::sys::fs`, `MemoryBuffer`, `llvm::json`) instead of `std::filesystem` or iostreams.
- Every buffer returned over the C ABI is `malloc`'d and freed with `triton_amdgpu_free`. Buffers from a dlopen'd backend are copied and released with that backend's own `free` (see `Backend::take`).
- Build: `./build.sh`. Test: `pytest -s --tb=short tests/`, with the Triton venv active. GPU tests need an AMD GPU and torch.
- Validation is static (ABI metadata plus assembler). Semantic checks belong in `diffrun` and the optimize loop, which compare outputs from separate processes. Don't weaken either check to make a candidate pass.
