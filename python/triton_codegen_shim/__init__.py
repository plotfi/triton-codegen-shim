"""Tools around libtriton_amd_codegen_shim.so: sessions, validation, runtime
differential testing, and agent-driven optimization of Triton AMDGPU kernels."""

from .abi import Backend, Shim, default_shim_path  # noqa: F401

__version__ = "0.1.0"
