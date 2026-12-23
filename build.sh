#!/usr/bin/env bash
# Build libtriton_amd_codegen_shim.so.
#
#   LLVM_DIR       static LLVM SDK CMake dir. Defaults to the SDK that
#                  build-triton-amd-codegen.sh produced in ../llvm-project-amd.
#   REFERENCE_LIB  default reference backend baked into the shim (overridable at
#                  runtime with SHIM_REFERENCE_LIB). Defaults to the plugin built
#                  in ../llvm-project-amd.
#   BUILD_DIR      default: ./build
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
AMD="${ROOT}/../llvm-project-amd"
LLVM_DIR="${LLVM_DIR:-${AMD}/install-amdgpu-static/lib/cmake/llvm}"
REFERENCE_LIB="${REFERENCE_LIB:-${AMD}/install-triton-amd-codegen/lib/libtriton_amd_codegen.so}"
BUILD_DIR="${BUILD_DIR:-${ROOT}/build}"

[[ -f "${LLVM_DIR}/LLVMConfig.cmake" ]] || {
    echo "No LLVMConfig.cmake in ${LLVM_DIR}; set LLVM_DIR to a static LLVM SDK" >&2
    exit 1
}
[[ -f "${REFERENCE_LIB}" ]] || echo "warning: ${REFERENCE_LIB} not found; set SHIM_REFERENCE_LIB at runtime" >&2

# Reuse the compiler an existing tree was configured with (switching compilers
# makes CMake drop its cache); otherwise prefer a clang that is not a ccache shim.
cached() { [[ -f "${BUILD_DIR}/CMakeCache.txt" ]] || return 0; sed -n "s/^CMAKE_$1_COMPILER:[A-Z]*=//p" "${BUILD_DIR}/CMakeCache.txt" | head -1; }
real() { local IFS=:; for d in $PATH; do [[ "$d" == *ccache* ]] && continue; [[ -x "$d/$1" ]] && { echo "$d/$1"; return; }; done; command -v "$1"; }
CC="${CC:-$(cached C)}"; CC="${CC:-$(real clang)}"
CXX="${CXX:-$(cached CXX)}"; CXX="${CXX:-$(real clang++)}"

cmake -G Ninja -S "${ROOT}" -B "${BUILD_DIR}" \
    -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_C_COMPILER="${CC}" -DCMAKE_CXX_COMPILER="${CXX}" \
    -DCMAKE_SHARED_LINKER_FLAGS=-fuse-ld=lld \
    -DCMAKE_EXPORT_COMPILE_COMMANDS=ON \
    -DLLVM_DIR="${LLVM_DIR}" \
    -DSHIM_DEFAULT_REFERENCE_LIB="${REFERENCE_LIB}"
ninja -C "${BUILD_DIR}"

LIB="${BUILD_DIR}/libtriton_amd_codegen_shim.so"
echo
echo "built ${LIB}"
nm -D --defined-only "${LIB}" | awk '{print "  export " $3}'
if ldd "${LIB}" | grep -q libLLVM; then echo "error: links a shared libLLVM" >&2; exit 1; fi
echo
echo "export TRITON_AMD_CODEGEN_PATH=${LIB}"
