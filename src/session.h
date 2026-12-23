// Sessions: one directory per (kernel bitcode, codegen options), stable across
// processes so offline agents and later compiles meet at the same place.
//
//   <workdir>/<kernel>-<processor>-<key16>/   (key ignores debug info)
//     input.bc input.ll options.json meta.json     written by the shim
//     reference.s reference.stats.json              reference backend output
//     candidate_lib.s compare.json                  compare mode
//     candidate.s | candidate.ll                    written by an agent / you
//     verdict.json validation.json events           written by the shim
#pragma once

#include "abi.h"

#include "llvm/ADT/StringRef.h"
#include "llvm/Support/JSON.h"

#include <string>

namespace shim {

struct Session {
  std::string id;
  std::string dir;
  std::string kernel;
  std::string key;
  std::string file(llvm::StringRef name) const;
};

// Codegen options with owned string storage.
struct OwnedOptions {
  std::string triple, processor, features, abi, flags, disabledPasses;
  CodegenOptions raw{};
  void bind(); // point raw's string fields at the owned strings
};

std::string workdir();
llvm::json::Object optionsToJson(const CodegenOptions *options);
bool optionsFromJson(const llvm::json::Value &json, OwnedOptions &out,
                     std::string &err);

// Creates (or reuses) the session for this compile request and records its
// inputs. `referenceRevision` goes into meta.json.
bool openSession(llvm::StringRef bitcode, const CodegenOptions *options,
                 llvm::StringRef referenceRevision, Session &session,
                 std::string &err);
bool loadSession(llvm::StringRef dir, Session &session, std::string &err);

// Appends one JSON line to <workdir>/events.jsonl and to $SHIM_EVENT_LOG.
void logEvent(llvm::json::Object event);

} // namespace shim
