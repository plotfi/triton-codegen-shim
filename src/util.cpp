#include "util.h"

#include "llvm/ADT/ArrayRef.h"
#include "llvm/ADT/SmallString.h"
#include "llvm/ADT/StringExtras.h"
#include "llvm/Support/FileSystem.h"
#include "llvm/Support/FormatVariadic.h"
#include "llvm/Support/MemoryBuffer.h"
#include "llvm/Support/Path.h"
#include "llvm/Support/SHA256.h"
#include "llvm/Support/raw_ostream.h"

#include <chrono>
#include <cstdlib>
#include <cstring>
#include <fcntl.h>
#include <unistd.h>

namespace shim {

std::string env(const char *name, llvm::StringRef fallback) {
  const char *value = std::getenv(name);
  return value && *value ? std::string(value) : fallback.str();
}

bool envFlag(const char *name, bool fallback) {
  std::string value = llvm::StringRef(env(name)).lower();
  if (value.empty())
    return fallback;
  return value == "1" || value == "true" || value == "on" || value == "yes";
}

std::optional<std::string> readFile(llvm::StringRef path) {
  auto buffer = llvm::MemoryBuffer::getFile(path, /*IsText=*/false,
                                            /*RequiresNullTerminator=*/false);
  if (!buffer)
    return std::nullopt;
  return (*buffer)->getBuffer().str();
}

bool writeFile(llvm::StringRef path, llvm::StringRef data, std::string &err) {
  // Write to a temporary and rename so readers (agents, Triton processes) never
  // observe a partially written file.
  llvm::SmallString<256> tmp(path);
  tmp += llvm::formatv(".tmp.{0}", ::getpid()).str();
  {
    std::error_code ec;
    llvm::raw_fd_ostream os(tmp, ec, llvm::sys::fs::OF_None);
    if (ec) {
      err = "cannot write " + tmp.str().str() + ": " + ec.message();
      return false;
    }
    os << data;
    os.close();
    if (os.has_error()) {
      err = "write failed for " + tmp.str().str();
      os.clear_error();
      return false;
    }
  }
  if (std::error_code ec = llvm::sys::fs::rename(tmp, path)) {
    err = "cannot rename to " + path.str() + ": " + ec.message();
    return false;
  }
  return true;
}

bool fileExists(llvm::StringRef path) { return llvm::sys::fs::exists(path); }

bool makeDirs(llvm::StringRef path, std::string &err) {
  if (std::error_code ec = llvm::sys::fs::create_directories(path)) {
    err = "cannot create " + path.str() + ": " + ec.message();
    return false;
  }
  return true;
}

std::string joinPath(llvm::StringRef a, llvm::StringRef b) {
  llvm::SmallString<256> path(a);
  llvm::sys::path::append(path, b);
  return path.str().str();
}

bool appendLine(llvm::StringRef path, llvm::StringRef line) {
  // O_APPEND writes of one line are atomic enough for concurrent processes.
  std::string text = line.str() + "\n";
  int fd = ::open(path.str().c_str(), O_WRONLY | O_CREAT | O_APPEND, 0644);
  if (fd < 0)
    return false;
  ssize_t written = ::write(fd, text.data(), text.size());
  ::close(fd);
  return written == static_cast<ssize_t>(text.size());
}

std::string toJson(const llvm::json::Value &value, bool pretty) {
  std::string out;
  llvm::raw_string_ostream os(out);
  if (pretty)
    os << llvm::formatv("{0:2}", value);
  else
    os << value;
  os.flush();
  return out;
}

bool writeJson(llvm::StringRef path, const llvm::json::Value &value,
               std::string &err) {
  return writeFile(path, toJson(value) + "\n", err);
}

std::optional<llvm::json::Value> readJson(llvm::StringRef path,
                                          std::string &err) {
  auto text = readFile(path);
  if (!text) {
    err = "cannot read " + path.str();
    return std::nullopt;
  }
  auto parsed = llvm::json::parse(*text);
  if (!parsed) {
    err = "invalid JSON in " + path.str() + ": " +
          llvm::toString(parsed.takeError());
    return std::nullopt;
  }
  return std::move(*parsed);
}

char *copyToMalloc(llvm::StringRef value) {
  auto *result = static_cast<char *>(std::malloc(value.size() + 1));
  if (!result)
    return nullptr;
  std::memcpy(result, value.data(), value.size());
  result[value.size()] = '\0';
  return result;
}

int fail(llvm::StringRef message, char **error) {
  if (error)
    *error = copyToMalloc(("[shim] " + message).str());
  return 1;
}

int publish(llvm::StringRef value, char **out, size_t *outSize,
            char **error) {
  *out = copyToMalloc(value);
  if (!*out)
    return fail("out of memory", error);
  *outSize = value.size();
  return 0;
}

std::string sha256Hex(llvm::StringRef data) {
  auto digest = llvm::SHA256::hash(llvm::arrayRefFromStringRef(data));
  return llvm::toHex(digest, /*LowerCase=*/true);
}

double nowSeconds() {
  using namespace std::chrono;
  return duration<double>(system_clock::now().time_since_epoch()).count();
}

} // namespace shim
