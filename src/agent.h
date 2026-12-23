// Runs an external optimization agent (claude, codex, or any command) on a
// session directory.
#pragma once

#include "session.h"

#include <string>
#include <utility>
#include <vector>

namespace shim::agent {

struct Result {
  bool started = false;
  int exitCode = -1;
  bool timedOut = false;
  double seconds = 0;
  std::string error;
};

// "claude" / "codex" map to the wrapper scripts in <repo>/scripts; anything
// else is used verbatim as a /bin/sh command line.
std::string resolveCommand(const std::string &spec);

// Renders the prompt template into <session>/AGENT_TASK.md.
bool writeTask(const Session &session, const std::string &referenceRevision,
               const std::string &processor, std::string &promptPath,
               std::string &err);

// Runs `command` with cwd = session dir, stdout/stderr -> <session>/agent.log,
// in its own process group, killed after `timeoutSeconds`.
Result run(const std::string &command, const Session &session,
           const std::vector<std::pair<std::string, std::string>> &extraEnv,
           double timeoutSeconds);

} // namespace shim::agent
