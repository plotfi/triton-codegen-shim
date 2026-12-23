#include "backend.h"

#include <dlfcn.h>
#include <map>
#include <memory>
#include <mutex>
#include <type_traits>

namespace shim {

namespace {
std::mutex &registryMutex() {
  static std::mutex mutex;
  return mutex;
}
std::map<std::string, std::unique_ptr<Backend>> &registry() {
  static std::map<std::string, std::unique_ptr<Backend>> backends;
  return backends;
}
} // namespace

Backend *Backend::load(const std::string &path, std::string &err) {
  if (path.empty()) {
    err = "no backend library configured";
    return nullptr;
  }
  std::lock_guard<std::mutex> lock(registryMutex());
  auto &backends = registry();
  if (auto it = backends.find(path); it != backends.end())
    return it->second.get();

  // RTLD_LOCAL keeps the backend's symbols (and its private LLVM) out of the
  // global namespace, exactly as Triton itself loads the library.
  void *handle = ::dlopen(path.c_str(), RTLD_NOW | RTLD_LOCAL);
  if (!handle) {
    const char *why = ::dlerror();
    err = "cannot load " + path + ": " + (why ? why : "unknown error");
    return nullptr;
  }
  if (::dlsym(handle, "triton_amdgpu_shim_version")) {
    ::dlclose(handle);
    err = path + " is a triton-codegen-shim, not a codegen backend";
    return nullptr;
  }

  auto backend = std::make_unique<Backend>();
  backend->path_ = path;
  auto bind = [&](auto &slot, const char *name) {
    slot = reinterpret_cast<std::remove_reference_t<decltype(slot)>>(
        ::dlsym(handle, name));
    if (!slot)
      err += std::string(err.empty() ? "" : ", ") + name;
    return slot != nullptr;
  };
  RevisionFn revision = nullptr;
  bool ok = bind(backend->compile_, "triton_amdgpu_compile");
  ok &= bind(backend->toMir_, "triton_amdgpu_translate_to_mir");
  ok &= bind(backend->mirToAsm_, "triton_amdgpu_translate_mir_to_asm");
  ok &= bind(backend->assemble_, "triton_amdgpu_assemble");
  ok &= bind(backend->free_, "triton_amdgpu_free");
  ok &= bind(revision, "triton_amdgpu_revision");
  if (!ok) {
    err = path + " is missing: " + err;
    ::dlclose(handle);
    return nullptr;
  }
  const char *rev = revision();
  backend->revision_ = rev ? rev : "unknown";
  Backend *result = backend.get();
  backends.emplace(path, std::move(backend));
  return result; // handle intentionally kept open for the process lifetime
}

std::string Backend::take(char *buffer, size_t size) const {
  std::string value = buffer ? std::string(buffer, size) : std::string();
  if (buffer)
    free_(buffer);
  return value;
}

std::string Backend::takeError(char *error, llvm::StringRef fallback) const {
  if (!error)
    return fallback.str();
  std::string message(error);
  free_(error);
  return message;
}

bool Backend::compile(llvm::StringRef bitcode, const CodegenOptions *options,
                      std::string &assembly, std::string &err) const {
  char *out = nullptr, *error = nullptr;
  size_t size = 0;
  if (compile_(bitcode.data(), bitcode.size(), options, &out, &size, &error)) {
    err = takeError(error, "compile failed");
    take(out, size);
    return false;
  }
  assembly = take(out, size);
  return true;
}

bool Backend::translateToMir(llvm::StringRef bitcode,
                             const CodegenOptions *options, std::string &mir,
                             std::string &dag, std::string &err) const {
  char *mirOut = nullptr, *dagOut = nullptr, *error = nullptr;
  size_t mirSize = 0, dagSize = 0;
  if (toMir_(bitcode.data(), bitcode.size(), options, &mirOut, &mirSize,
             &dagOut, &dagSize, &error)) {
    err = takeError(error, "MIR translation failed");
    take(mirOut, mirSize);
    take(dagOut, dagSize);
    return false;
  }
  mir = take(mirOut, mirSize);
  dag = take(dagOut, dagSize);
  return true;
}

bool Backend::translateMirToAsm(llvm::StringRef mir,
                                const CodegenOptions *options,
                                std::string &output, std::string &err) const {
  char *out = nullptr, *error = nullptr;
  size_t size = 0;
  if (mirToAsm_(mir.data(), mir.size(), options, &out, &size, &error)) {
    err = takeError(error, "MIR code generation failed");
    take(out, size);
    return false;
  }
  output = take(out, size);
  return true;
}

bool Backend::assemble(llvm::StringRef assembly, const char *triple,
                       const char *processor, const char *features,
                       std::string &object, std::string &err) const {
  char *out = nullptr, *error = nullptr;
  size_t size = 0;
  if (assemble_(assembly.data(), assembly.size(), triple, processor, features,
                &out, &size, &error)) {
    err = takeError(error, "assembly failed");
    take(out, size);
    return false;
  }
  object = take(out, size);
  return true;
}

} // namespace shim
