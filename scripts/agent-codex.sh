#!/usr/bin/env bash
# Run Codex non-interactively on a shim session (cwd = session dir; the shim /
# optimize loop exports SHIM_SESSION_DIR and SHIM_PROMPT_FILE).
#
#   SHIM_AGENT_MODEL     optional -m
#   SHIM_CODEX_SANDBOX   default workspace-write (writes limited to the session)
#   SHIM_CODEX_ARGS      extra arguments, inserted before the prompt
set -euo pipefail
: "${SHIM_SESSION_DIR:?}" "${SHIM_PROMPT_FILE:?}"

args=(exec -C "$SHIM_SESSION_DIR"
      -s "${SHIM_CODEX_SANDBOX:-workspace-write}"
      --skip-git-repo-check
      -o "$SHIM_SESSION_DIR/agent.last-message.md")
if [[ -n "${SHIM_AGENT_MODEL:-}" ]]; then
    args+=(-m "$SHIM_AGENT_MODEL")
fi
# shellcheck disable=SC2086
exec codex "${args[@]}" ${SHIM_CODEX_ARGS:-} "$(cat "$SHIM_PROMPT_FILE")"
