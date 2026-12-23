cmake_minimum_required(VERSION 3.20)
project(triton_codegen_shim LANGUAGES C CXX VERSION 0.1.0)

# The shim links a small, private, static LLVM (bitcode reader/writer, IR parser,
# verifier). Point LLVM_DIR at a static LLVM SDK, e.g. the one produced by
# build-triton-amd-codegen.sh: <llvm-project>/install-amdgpu-static/lib/cmake/llvm
find_package(LLVM REQUIRED CONFIG)
message(STATUS "LLVM ${LLVM_PACKAGE_VERSION} from ${LLVM_DIR}")

set(SHIM_DEFAULT_REFERENCE_LIB "" CACHE FILEPATH
    "libtriton_amd_codegen.so used when SHIM_REFERENCE_LIB is unset")

add_library(triton_amd_codegen_shim SHARED
    src/shim.cpp
    src/backend.cpp
    src/ir.cpp
    src/amdgcn.cpp
    src/session.cpp
    src/agent.cpp
    src/util.cpp)
target_compile_features(triton_amd_codegen_shim PRIVATE cxx_std_17)
target_include_directories(triton_amd_codegen_shim PRIVATE src)
target_include_directories(triton_amd_codegen_shim SYSTEM PRIVATE ${LLVM_INCLUDE_DIRS})
target_compile_definitions(triton_amd_codegen_shim PRIVATE
    SHIM_VERSION="${PROJECT_VERSION}"
    SHIM_SOURCE_DIR="${CMAKE_CURRENT_SOURCE_DIR}"
    SHIM_DEFAULT_REFERENCE_LIB="${SHIM_DEFAULT_REFERENCE_LIB}")

# LLVM headers change object layout with NDEBUG, so match the linked LLVM.
if(LLVM_ENABLE_ASSERTIONS)
  target_compile_options(triton_amd_codegen_shim PRIVATE -UNDEBUG)
else()
  target_compile_definitions(triton_amd_codegen_shim PRIVATE NDEBUG)
endif()
if(NOT LLVM_ENABLE_EH)
  target_compile_options(triton_amd_codegen_shim PRIVATE -fno-exceptions)
endif()
if(NOT LLVM_ENABLE_RTTI)
  target_compile_options(triton_amd_codegen_shim PRIVATE -fno-rtti)
endif()

llvm_map_components_to_libnames(SHIM_LLVM_LIBS
    Core BitReader BitWriter IRReader AsmParser Support)
foreach(lib IN LISTS SHIM_LLVM_LIBS)
  get_target_property(type ${lib} TYPE)
  if(NOT type STREQUAL "STATIC_LIBRARY")
    message(FATAL_ERROR "The shim needs static LLVM libraries so its LLVM stays private: ${lib}")
  endif()
endforeach()
target_link_libraries(triton_amd_codegen_shim PRIVATE ${SHIM_LLVM_LIBS} ${CMAKE_DL_LIBS})

# Same isolation as Triton's own codegen library: export only the C ABI, keep
# every LLVM symbol local, and never resolve undefined symbols against another
# LLVM that happens to be loaded in the process.
set(SHIM_EXPORTS "${CMAKE_CURRENT_BINARY_DIR}/shim.exports")
file(WRITE "${SHIM_EXPORTS}" "{\n  global:\n    triton_amdgpu_*;\n  local:\n    *;\n};\n")
set_target_properties(triton_amd_codegen_shim PROPERTIES
    OUTPUT_NAME triton_amd_codegen_shim
    CXX_VISIBILITY_PRESET hidden
    VISIBILITY_INLINES_HIDDEN YES
    POSITION_INDEPENDENT_CODE ON
    LINK_DEPENDS "${SHIM_EXPORTS}")
target_link_options(triton_amd_codegen_shim PRIVATE
    "LINKER:--version-script,${SHIM_EXPORTS}"
    "LINKER:--exclude-libs,ALL"
    "LINKER:-z,defs")

install(TARGETS triton_amd_codegen_shim LIBRARY DESTINATION lib)
