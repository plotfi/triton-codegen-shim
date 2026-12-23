#!/usr/bin/env bash
# Run Claude Code non-interactively on a shim session (the shim / optimize loop
# sets cwd to the session dir and exports SHIM_SESSION_DIR and SHIM_PROMPT_FILE).
#
#   SHIM_AGENT_MODEL             optional --model
#   SHIM_CLAUDE_PERMISSION_MODE  default acceptEdits
#   SHIM_CLAUDE_ARGS             extra arguments, appended verbatim
set -euo pipefail
: "${SHIM_SESSION_DIR:?}" "${SHIM_PROMPT_FILE:?}"

args=(-p "$(cat "$SHIM_PROMPT_FILE")"
      --permission-mode "${SHIM_CLAUDE_PERMISSION_MODE:-acceptEdits}"
      --add-dir "$SHIM_SESSION_DIR"
      --allowedTools Read Write Edit Glob Grep
                     "Bash(python3 -m triton_codegen_shim validate:*)"
                     "Bash(python3 -m triton_codegen_shim stats:*)"
                     "Bash(python3 -m triton_codegen_shim show:*)")
if [[ -n "${SHIM_AGENT_MODEL:-}" ]]; then
    args+=(--model "$SHIM_AGENT_MODEL")
fi
# shellcheck disable=SC2086
exec claude "${args[@]}" ${SHIM_CLAUDE_ARGS:-}
