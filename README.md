# triton-codegen-shim

`libtriton_amd_codegen_shim.so` is a drop-in replacement for Triton's AMD codegen library (`libtriton_amd_codegen.so`), built for experimenting on how Triton AMDGPU kernels are code-generated, including with LLM agents (Claude Code, Codex).

Triton hands the AMD codegen library **LLVM bitcode** and gets back AMDGCN assembly and ELF objects through a small C ABI. The shim implements that same ABI (version 2), so Triton loads it via `TRITON_AMD_CODEGEN_PATH`. Every request is forwarded to a real **reference** `libtriton_amd_codegen.so`. Around that call the shim can:

- **record** each kernel as a *session*: input bitcode decoded to `.ll`, exact codegen options, reference AMDGCN, register/occupancy/instruction-mix stats;
- **compare** the reference against a second **candidate backend** library (for example, an LLVM fork);
- **substitute** a candidate written by an agent or by hand (`candidate.s` or `candidate.ll`), after checking that it keeps the kernel's launch ABI and assembles, falling back to the reference otherwise;
- **run an agent inline** during compilation (`claude` / `codex` / any command) for kernels that have no candidate yet.

The Python tools add the parts that need execution: **runtime differential testing** (outputs + timing, each variant in its own process) and an **offline optimization loop** that runs an agent, validates its output, checks correctness on the GPU, times it, and keeps the best.

```
Triton ──bitcode──▶ libtriton_amd_codegen_shim.so ──▶ reference libtriton_amd_codegen.so
                       │  private static LLVM: bitcode reader/writer, IR verifier
                       │  sessions/<kernel>-<arch>-<key>/ ◀──▶ agents (claude, codex)
                       └──▶ candidate libtriton_amd_codegen.so (optional)
```

## Build

You need a **static** LLVM SDK (for the shim's private bitcode reader/writer) and a reference `libtriton_amd_codegen.so`. `build-triton-amd-codegen.sh` in a Triton checkout's `llvm-project-*` directory produces both. By default, `build.sh` uses the ones in `../llvm-project-amd`, which is Triton's pinned AMD LLVM.

```sh
./build.sh                         # or: LLVM_DIR=... REFERENCE_LIB=... ./build.sh
export TRITON_AMD_CODEGEN_PATH=$PWD/build/libtriton_amd_codegen_shim.so
export PYTHONPATH=$PWD/python      # or: pip install -e .
python3 -m triton_codegen_shim info
```

Build the shim against the **same LLVM as the reference backend** (or an older one that is still at least as new as Triton's core LLVM). Bitcode the shim writes from an edited `candidate.ll` must be readable by the reference.

## Configuration (environment)

| Variable | Default | Meaning |
|---|---|---|
| `SHIM_MODE` | `passthrough` | `passthrough`, `compare`, `candidate`, `agent` (see below) |
| `SHIM_REFERENCE_LIB` | baked in at build time | Reference `libtriton_amd_codegen.so` |
| `SHIM_CANDIDATE_LIB` | none | Second backend for `compare` mode (and the fallback in `candidate` mode) |
| `SHIM_CANDIDATE_FLAGS` | none | Extra comma-separated LLVM options (`name=value`) for the `SHIM_CANDIDATE_LIB` compile only, e.g. `misched-postra-direction=bottomup`; lets you A/B a cl::opt against the same library |
| `SHIM_RETURN` | `reference` | In `compare` mode, `candidate` returns the candidate library's code if it validates |
| `SHIM_AGENT_CMD` | none | `claude`, `codex`, or a shell command (runs with cwd = session dir) |
| `SHIM_AGENT_TIMEOUT` | `1800` | Seconds before an inline agent is killed |
| `SHIM_RECORD` | `1` | Record sessions in `passthrough` mode |
| `SHIM_WORKDIR` | `~/.cache/triton-codegen-shim` | Where sessions and `events.jsonl` live |
| `SHIM_EVENT_LOG` | none | Extra JSONL file receiving one event per compile |
| `SHIM_PROMPT_TEMPLATE` | `prompts/optimize-amdgcn.md` | Agent prompt template |
| `SHIM_REVISION_SALT` | none | Appended to the revision string (Triton's cache key) |
| `SHIM_AGENT_MODEL`, `SHIM_CLAUDE_*`, `SHIM_CODEX_*` | | Passed through by `scripts/agent-*.sh` |

### Modes

- **passthrough**: returns the reference output unchanged and records the session.
- **compare**: also compiles with `SHIM_CANDIDATE_LIB`, then writes `candidate_lib.s` and `compare.json` (validity, whether the output is identical, stat deltas). Returns the reference unless `SHIM_RETURN=candidate`.
- **candidate**: uses the session's `candidate.s`, or else `candidate.ll` (recompiled by the reference), if it validates. Otherwise it uses `SHIM_CANDIDATE_LIB`, and otherwise the reference.
- **agent**: like `candidate`, but if the session has no candidate it first runs `SHIM_AGENT_CMD` synchronously in the session directory. Inside the agent, `SHIM_MODE=candidate` and `SHIM_IN_AGENT=1` are set, so agents never nest.

**Triton's kernel cache.** Triton keys AMD kernels on the backend's revision string. The shim's revision names the mode, reference and candidate library, but not the contents of candidate files. When candidates change, use `TRITON_ALWAYS_COMPILE=1` (the Python tools do this for you) or set `SHIM_REVISION_SALT`.

## Sessions

One directory per (kernel bitcode, codegen options), stable across processes:

| File | Writer | Content |
|---|---|---|
| `input.bc`, `input.ll` | shim | Bitcode exactly as Triton sent it, and its textual IR |
| `options.json`, `meta.json` | shim | Codegen options; kernel, key, reference revision |
| `reference.s`, `reference.stats.json` | shim | Reference AMDGCN and its stats |
| `candidate_lib.s`, `compare.json` | shim (`compare`) | Candidate-library output and comparison |
| `candidate.s` **or** `candidate.ll` | agent / you | Proposed replacement (`candidate.s` wins if both exist) |
| `candidate.notes.md`, `opportunities.md` | agent | Rationale, or ideas when no safe change was found |
| `validation.json`, `verdict.json` | shim | Last validation report; what the last compile used |
| `AGENT_TASK.md`, `agent.log`, `agent.json` | shim / loop | Rendered prompt, agent output, exit status |
| `best/`, `attempts/NNN/`, `history.jsonl` | optimize loop | Best accepted candidate, every attempt, a one-line log per attempt |

### What validation checks

Static validation (`python3 -m triton_codegen_shim validate <session>`, and the same check at compile time):

- **`.ll` candidates:** the module parses and verifies, and its kernel signatures equal the input's. It's then recompiled by the reference.
- **ABI metadata:** the `.amdgpu_metadata` matches the reference in everything Triton's launcher depends on: target, kernel names and symbols, every argument's offset, size and kind, kernarg size, wavefront size, max workgroup size. Register counts, LDS, scratch and spills may differ, and growth is reported as a warning.
- **Assembly:** the **reference assembler** accepts the code.

Static checks can't prove semantic equivalence. That's what `diffrun` is for, and the optimize loop refuses any candidate whose outputs differ.

## Python tools

```sh
python3 -m triton_codegen_shim sessions                  # list recorded kernels
python3 -m triton_codegen_shim show <session-id-prefix>  # stats ref vs candidate, files, history
python3 -m triton_codegen_shim validate <session>        # static validation (exit 1 if rejected)
python3 -m triton_codegen_shim dis input.bc -o x.ll      # bitcode -> IR   (shim's LLVM)
python3 -m triton_codegen_shim asm x.ll -o x.bc          # IR -> verified bitcode
python3 -m triton_codegen_shim stats reference.s         # AMDGCN stats

# Runtime differential test: each variant in a fresh process, outputs compared bit-exactly by default.
python3 -m triton_codegen_shim diffrun examples/matmul.py --variants reference,candidate
SHIM_CANDIDATE_LIB=/path/to/other/libtriton_amd_codegen.so \
  python3 -m triton_codegen_shim diffrun examples/matmul.py --variants reference,direct,candidate_lib

# One agent attempt on one session, then validation.
python3 -m triton_codegen_shim agent <session> --agent claude     # or codex, or "my-cmd ..."

# Full loop: reference run -> N x (agent -> validate -> diffrun -> time -> keep best).
python3 -m triton_codegen_shim optimize examples/matmul.py --agent claude --iterations 5
```

Variants: `reference` (shim passthrough), `candidate` (stored candidates), `candidate_lib` (compare mode returning `SHIM_CANDIDATE_LIB`), `agent` (inline `SHIM_AGENT_CMD`), `direct` (the reference library without the shim).

A **bench script** defines `run()`, returning a tensor, tuple or dict of tensors from deterministic inputs, and optionally `bench()`, returning a zero-arg callable to time. See `examples/`. Timing uses `triton.testing.do_bench` (median).

### Agents

`scripts/agent-claude.sh` runs `claude -p` with `--permission-mode acceptEdits`, file tools, and only the shim's `validate`/`stats`/`show` commands allowed in Bash. `scripts/agent-codex.sh` runs `codex exec -C <session> -s workspace-write`. Any other value of `--agent` / `SHIM_AGENT_CMD` is run with `/bin/sh -c` in the session directory, with these exported:

`SHIM_SESSION_DIR`, `SHIM_PROMPT_FILE`, `SHIM_KERNEL`, `SHIM_PROCESSOR`, `SHIM_LIB`, `SHIM_REFERENCE_LIB`, `SHIM_IN_AGENT=1`, `SHIM_MODE=candidate`, and `PYTHONPATH` (so `python3 -m triton_codegen_shim` works).

The prompt (`prompts/optimize-amdgcn.md`) gives the agent the files, the hard rules (bit-identical semantics, same launch ABI, the memory model), the validation command, feedback from its last attempt, and the attempt history.

## C ABI

The six Triton-facing functions match `libtriton_amd_codegen.so` exactly: `triton_amdgpu_compile`, `_translate_to_mir`, `_translate_mir_to_asm`, `_assemble`, `_free`, `_revision`. MIR entry points and `assemble` are forwarded to the reference.

Shim-only functions:

- `triton_amdgpu_shim_version`
- `_bitcode_to_text`, `_text_to_bitcode`
- `_asm_stats`, `_compare_asm`
- `_validate_session`

As in Triton's library, every returned buffer is `malloc`'d and released with `triton_amdgpu_free`. Only `triton_amdgpu_*` symbols are exported, and the private LLVM is hidden, so several LLVM copies can coexist in one process: Triton's, the shim's, the reference's and the candidate's.

`src/abi.h` mirrors Triton's `third_party/amd/backend/codegen/amdgpu_codegen.cc`. If Triton bumps `codegenABIVersion`, update `src/abi.h` and `python/triton_codegen_shim/abi.py`.

## Tests

```sh
pytest -s --tb=short tests/      # GPU tests use the local AMD GPU and skip without one
```

`tests/fake_agent.py` is a deterministic stand-in for an LLM agent. The tests use it to exercise accepted, rejected (ABI break, bad assembly) and semantically wrong candidates through validation, the shim's candidate and agent modes, diffrun, and the optimize loop.
