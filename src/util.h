#pragma once

#include "llvm/ADT/StringRef.h"
#include "llvm/Support/JSON.h"

#include <optional>
#include <string>

namespace shim {

// Environment.
std::string env(const char *name, llvm::StringRef fallback = "");
bool envFlag(const char *name, bool fallback);

// Files (LLVM Support based; this library is built without exceptions).
std::optional<std::string> readFile(llvm::StringRef path);
bool writeFile(llvm::StringRef path, llvm::StringRef data, std::string &err);
bool fileExists(llvm::StringRef path);
bool makeDirs(llvm::StringRef path, std::string &err);
std::string joinPath(llvm::StringRef a, llvm::StringRef b);
bool appendLine(llvm::StringRef path, llvm::StringRef line);

// JSON.
std::string toJson(const llvm::json::Value &value, bool pretty = true);
bool writeJson(llvm::StringRef path, const llvm::json::Value &value,
               std::string &err);
std::optional<llvm::json::Value> readJson(llvm::StringRef path,
                                          std::string &err);

// C ABI helpers: results and errors are malloc'd and released with
// triton_amdgpu_free.
char *copyToMalloc(llvm::StringRef value);
int fail(llvm::StringRef message, char **error);
int publish(llvm::StringRef value, char **out, size_t *outSize, char **error);

std::string sha256Hex(llvm::StringRef data);
double nowSeconds();

} // namespace shim
