"""ctypes bindings for the shim and for raw libtriton_amd_codegen.so backends.

The CodegenOptions mirror must match src/abi.h, which mirrors Triton's
third_party/amd/backend/codegen/amdgpu_codegen.cc (ABI version 2).
"""

from __future__ import annotations

import ctypes
import json
import os
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parents[2]
CODEGEN_ABI_VERSION = 2


class CodegenOptions(ctypes.Structure):
    _fields_ = [
        ("abi_version", ctypes.c_uint32),
        ("triple", ctypes.c_char_p),
        ("processor", ctypes.c_char_p),
        ("features", ctypes.c_char_p),
        ("abi", ctypes.c_char_p),
        ("flags", ctypes.c_char_p),
        ("disabled_passes", ctypes.c_char_p),
        ("enable_fp_fusion", ctypes.c_uint8),
        ("disable_optimization", ctypes.c_uint8),
        ("canonicalize_gep", ctypes.c_uint8),
        ("dump_ir", ctypes.c_uint8),
        ("enable_timing", ctypes.c_uint8),
        ("enable_misched", ctypes.c_uint8),
        ("emit_object", ctypes.c_uint8),
    ]

    @classmethod
    def from_json(cls, options: dict) -> "CodegenOptions":
        s = lambda k: (options.get(k) or "").encode()  # noqa: E731
        b = lambda k: 1 if options.get(k) else 0  # noqa: E731
        return cls(CODEGEN_ABI_VERSION, s("triple"), s("processor"), s("features"), s("abi"), s("flags"),
                   s("disabled_passes"), b("enable_fp_fusion"), b("disable_optimization"), b("canonicalize_gep"), 0, 0,
                   b("enable_misched"), b("emit_object"))


def default_shim_path() -> str:
    return os.environ.get("SHIM_LIB") or str(REPO_ROOT / "build" / "libtriton_amd_codegen_shim.so")


class CodegenError(RuntimeError):
    pass


class _Library:
    """Common calls shared by the shim and raw backends."""

    def __init__(self, path: str):
        self.path = str(path)
        self.lib = ctypes.CDLL(self.path, mode=getattr(os, "RTLD_LOCAL", 0) | getattr(os, "RTLD_NOW", 0))
        L = self.lib
        out = [ctypes.POINTER(ctypes.c_void_p), ctypes.POINTER(ctypes.c_size_t), ctypes.POINTER(ctypes.c_void_p)]
        L.triton_amdgpu_compile.argtypes = [ctypes.c_char_p, ctypes.c_size_t, ctypes.POINTER(CodegenOptions)] + out
        L.triton_amdgpu_assemble.argtypes = [ctypes.c_char_p, ctypes.c_size_t] + [ctypes.c_char_p] * 3 + out
        L.triton_amdgpu_free.argtypes = [ctypes.c_void_p]
        L.triton_amdgpu_free.restype = None
        L.triton_amdgpu_revision.restype = ctypes.c_char_p

    def _call(self, fn, *args) -> bytes:
        result, size, error = ctypes.c_void_p(), ctypes.c_size_t(), ctypes.c_void_p()
        status = fn(*args, ctypes.byref(result), ctypes.byref(size), ctypes.byref(error))
        try:
            if status:
                message = ctypes.string_at(error).decode(errors="replace") if error.value else "unknown failure"
                raise CodegenError(message)
            return ctypes.string_at(result, size.value) if result.value else b""
        finally:
            if result.value:
                self.lib.triton_amdgpu_free(result)
            if error.value:
                self.lib.triton_amdgpu_free(error)

    def revision(self) -> str:
        return self.lib.triton_amdgpu_revision().decode()

    def compile(self, bitcode: bytes, options: dict) -> str:
        opts = CodegenOptions.from_json(options)
        return self._call(self.lib.triton_amdgpu_compile, bitcode, len(bitcode), ctypes.byref(opts)).decode()

    def assemble(self, assembly: str, triple: str, processor: str, features: str = "") -> bytes:
        src = assembly.encode()
        return self._call(self.lib.triton_amdgpu_assemble, src, len(src), triple.encode(), processor.encode(),
                          features.encode())


class Backend(_Library):
    """A raw libtriton_amd_codegen.so (reference or candidate)."""


class Shim(_Library):
    """libtriton_amd_codegen_shim.so, including its shim-only API."""

    def __init__(self, path: str | None = None):
        super().__init__(path or default_shim_path())
        L = self.lib
        out = [ctypes.POINTER(ctypes.c_void_p), ctypes.POINTER(ctypes.c_size_t), ctypes.POINTER(ctypes.c_void_p)]
        L.triton_amdgpu_shim_version.restype = ctypes.c_char_p
        for name in ("triton_amdgpu_shim_bitcode_to_text", "triton_amdgpu_shim_text_to_bitcode",
                     "triton_amdgpu_shim_asm_stats"):
            getattr(L, name).argtypes = [ctypes.c_char_p, ctypes.c_size_t] + out
        L.triton_amdgpu_shim_compare_asm.argtypes = [ctypes.c_char_p, ctypes.c_size_t] * 2 + out
        L.triton_amdgpu_shim_validate_session.argtypes = [ctypes.c_char_p] + out

    def version(self) -> str:
        return self.lib.triton_amdgpu_shim_version().decode()

    def bitcode_to_text(self, module: bytes) -> str:
        return self._call(self.lib.triton_amdgpu_shim_bitcode_to_text, module, len(module)).decode()

    def text_to_bitcode(self, text: str | bytes) -> bytes:
        data = text.encode() if isinstance(text, str) else text
        return self._call(self.lib.triton_amdgpu_shim_text_to_bitcode, data, len(data))

    def asm_stats(self, assembly: str) -> dict:
        data = assembly.encode()
        return json.loads(self._call(self.lib.triton_amdgpu_shim_asm_stats, data, len(data)))

    def compare_asm(self, reference: str, candidate: str) -> dict:
        r, c = reference.encode(), candidate.encode()
        return json.loads(self._call(self.lib.triton_amdgpu_shim_compare_asm, r, len(r), c, len(c)))

    def validate_session(self, session_dir: str | os.PathLike) -> dict:
        return json.loads(self._call(self.lib.triton_amdgpu_shim_validate_session, str(session_dir).encode()))
