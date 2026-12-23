#include "agent.h"

#include "util.h"

#include <cerrno>
#include <csignal>
#include <cstring>
#include <fcntl.h>
#include <map>
#include <spawn.h>
#include <sys/wait.h>
#include <time.h>
#include <unistd.h>

extern char **environ;

namespace shim::agent {

namespace {

const char *kDefaultPrompt = R"(# Optimize one Triton AMDGPU kernel

Session directory: {{SESSION_DIR}}
Kernel: {{KERNEL}}  Target: {{PROCESSOR}}  Reference backend: {{REFERENCE_REVISION}}

Read input.ll (the LLVM IR Triton gave the backend) and reference.s (the
reference AMDGCN). Write either candidate.s (complete edited AMDGCN) or
candidate.ll (complete edited LLVM IR, recompiled by the reference backend),
plus candidate.notes.md explaining the change and why it is equivalent.
Keep the kernel name and argument layout. Semantics must be bit-identical.
Validate with: {{VALIDATE_CMD}}
If you find no safe improvement, write only opportunities.md.
)";

void sleepMs(int ms) {
  timespec ts{ms / 1000, (ms % 1000) * 1000000L};
  ::nanosleep(&ts, nullptr);
}

std::string replaceAll(std::string text, const std::string &from,
                       const std::string &to) {
  for (size_t pos = text.find(from); pos != std::string::npos;
       pos = text.find(from, pos + to.size()))
    text.replace(pos, from.size(), to);
  return text;
}

} // namespace

std::string resolveCommand(const std::string &spec) {
  if (spec == "claude" || spec == "codex")
    return joinPath(joinPath(SHIM_SOURCE_DIR, "scripts"),
                    "agent-" + spec + ".sh");
  return spec;
}

bool writeTask(const Session &session, const std::string &referenceRevision,
               const std::string &processor, std::string &promptPath,
               std::string &err) {
  std::string templatePath = env(
      "SHIM_PROMPT_TEMPLATE",
      joinPath(joinPath(SHIM_SOURCE_DIR, "prompts"), "optimize-amdgcn.md"));
  std::string prompt = readFile(templatePath).value_or(kDefaultPrompt);
  prompt = replaceAll(prompt, "{{SESSION_DIR}}", session.dir);
  prompt = replaceAll(prompt, "{{KERNEL}}", session.kernel);
  prompt = replaceAll(prompt, "{{PROCESSOR}}", processor);
  prompt = replaceAll(prompt, "{{REFERENCE_REVISION}}", referenceRevision);
  prompt = replaceAll(prompt, "{{VALIDATE_CMD}}",
                      "python3 -m triton_codegen_shim validate .");
  prompt = replaceAll(prompt, "{{FEEDBACK}}",
                      readFile(session.file("FEEDBACK.md"))
                          .value_or("(no feedback yet: this is the first "
                                    "attempt)"));
  prompt = replaceAll(prompt, "{{HISTORY}}",
                      fileExists(session.file("history.jsonl"))
                          ? "See history.jsonl and attempts/*/record.json."
                          : "(none)");
  promptPath = session.file("AGENT_TASK.md");
  return writeFile(promptPath, prompt, err);
}

Result run(const std::string &command, const Session &session,
           const std::vector<std::pair<std::string, std::string>> &extraEnv,
           double timeoutSeconds) {
  Result result;
  double start = nowSeconds();

  // Environment: inherit, then override.
  std::map<std::string, std::string> vars;
  for (char **e = environ; e && *e; ++e) {
    llvm::StringRef entry(*e);
    auto [k, v] = entry.split('=');
    vars[k.str()] = v.str();
  }
  for (const auto &[k, v] : extraEnv)
    vars[k] = v;
  std::vector<std::string> envStrings;
  for (const auto &[k, v] : vars)
    envStrings.push_back(k + "=" + v);
  std::vector<char *> envp;
  for (auto &s : envStrings)
    envp.push_back(s.data());
  envp.push_back(nullptr);

  std::string logPath = session.file("agent.log");
  posix_spawn_file_actions_t actions;
  posix_spawn_file_actions_init(&actions);
  posix_spawn_file_actions_addchdir_np(&actions, session.dir.c_str());
  posix_spawn_file_actions_addopen(&actions, STDIN_FILENO, "/dev/null",
                                   O_RDONLY, 0);
  posix_spawn_file_actions_addopen(&actions, STDOUT_FILENO, logPath.c_str(),
                                   O_WRONLY | O_CREAT | O_APPEND, 0644);
  posix_spawn_file_actions_adddup2(&actions, STDOUT_FILENO, STDERR_FILENO);
  posix_spawnattr_t attr;
  posix_spawnattr_init(&attr);
  posix_spawnattr_setflags(&attr, POSIX_SPAWN_SETPGROUP);
  posix_spawnattr_setpgroup(&attr, 0); // own group: timeouts kill the tree

  std::string shell = "/bin/sh", dashC = "-c", cmd = command;
  char *argv[] = {shell.data(), dashC.data(), cmd.data(), nullptr};
  pid_t pid = 0;
  int rc = ::posix_spawn(&pid, "/bin/sh", &actions, &attr, argv, envp.data());
  posix_spawn_file_actions_destroy(&actions);
  posix_spawnattr_destroy(&attr);
  if (rc != 0) {
    result.error = std::string("posix_spawn failed: ") + std::strerror(rc);
    return result;
  }
  result.started = true;

  int status = 0;
  for (;;) {
    pid_t done = ::waitpid(pid, &status, WNOHANG);
    if (done == pid)
      break;
    if (done < 0 && errno != EINTR) {
      result.error = std::string("waitpid failed: ") + std::strerror(errno);
      return result;
    }
    if (nowSeconds() - start > timeoutSeconds) {
      result.timedOut = true;
      ::kill(-pid, SIGTERM);
      bool reaped = false;
      for (int i = 0; i < 50 && !reaped; ++i) {
        reaped = ::waitpid(pid, &status, WNOHANG) == pid;
        if (!reaped)
          sleepMs(100);
      }
      if (!reaped) { // never signal a group whose leader was already reaped
        ::kill(-pid, SIGKILL);
        ::waitpid(pid, &status, 0);
      }
      break;
    }
    sleepMs(200);
  }
  result.seconds = nowSeconds() - start;
  if (WIFEXITED(status))
    result.exitCode = WEXITSTATUS(status);
  else if (WIFSIGNALED(status))
    result.exitCode = 128 + WTERMSIG(status);
  return result;
}

} // namespace shim::agent
