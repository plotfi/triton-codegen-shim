"""Experiment hook: with this directory on PYTHONPATH, EXTRA_LLVM_FN_ATTRS (Triton's
`llvm_fn_attrs` syntax, e.g. "amdgpu-post-ra-direction=bottomup") is added to every AMD
kernel compiled by the process, unless the launch passes llvm_fn_attrs itself. Used to
A/B LLVM function attributes over benchmarks that cannot take extra launch kwargs."""
import os

_attrs = os.environ.get("EXTRA_LLVM_FN_ATTRS")
if _attrs:
    from triton.backends.amd import compiler as _c

    _orig = _c.HIPBackend.parse_options

    def _parse_options(self, opts):
        if not opts.get("llvm_fn_attrs"):
            opts = dict(opts, llvm_fn_attrs=_attrs)
        return _orig(self, opts)

    _c.HIPBackend.parse_options = _parse_options
