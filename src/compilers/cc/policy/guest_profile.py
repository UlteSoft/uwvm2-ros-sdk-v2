"""Independent guest profile axes; a request is not a compiler qualification."""
from __future__ import annotations
from dataclasses import asdict, dataclass
import re


# Shared libraries must be linkable with either independent ISA switch.
RUNTIME_ISA_FLAGS = ("-mno-relaxed-simd", "-mno-simd128", "-mllvm", "-wasm-disable-bulk-memory-opt")


# Image names are user-visible ABIs. Clang still uses the corresponding WASI
# triple for its data layout and libc search directories.
CFAMILY_TARGETS = {"wasm32": (32, 0), "wasm64": (64, 0), "wasm64_adm16": (64, 16)}
CFAMILY_DEFAULT = "wasm64_adm16"


def cfamily_pointer_abi(target):
    match = re.fullmatch(r"wasm(32|64)(?:_adm(0|[1-9][0-9]?))?", target)
    if not match:
        raise ValueError("unknown C-family pointer ABI: " + str(target))
    width = int(match.group(1))
    ignored = int(match.group(2) or 0)
    if ignored >= width:
        raise ValueError("ADM ignored-bit count must be smaller than the pointer width")
    return width, ignored


@dataclass(frozen=True)
class Profile:
    address_bits: int = 32
    wasm_version: str = "3.0"
    threads: bool = False
    mte: bool = True
    exceptions: str = "eh"
    # Historical receipts lacked this field and describe the packed-v1 ABI.
    adm_bits: int | None = None

    @classmethod
    def for_target(cls, target, core="3.0", threads=False, mte=None, exceptions="eh"):
        width, ignored = cfamily_pointer_abi(target)
        return cls(width, core, threads, ignored >= 4 if mte is None else mte, exceptions, ignored)

    @classmethod
    def from_receipt(cls, record):
        data = {key: record[key] for key in cls.__dataclass_fields__ if key != "adm_bits"}
        return cls(**data, adm_bits=record.get("adm_bits"))

    def __post_init__(self):
        if type(self.address_bits) is not int or self.address_bits not in (32, 64):
            raise ValueError("address_bits must be 32 or 64")
        if self.adm_bits is not None:
            if type(self.adm_bits) is not int or not 0 <= self.adm_bits < self.address_bits:
                raise ValueError("ADM ignored-bit count must be smaller than the pointer width")
            if self.mte and self.adm_bits < 4:
                raise ValueError("WasmMTE instrumentation requires an ADM ABI with at least four ignored bits")
        if self.wasm_version not in ("1.0", "2.0", "3.0"):
            raise ValueError("wasm_version must be 1.0, 2.0 or 3.0")
        if type(self.threads) is not bool or type(self.mte) is not bool:
            raise ValueError("threads and mte must be explicit booleans")
        if self.exceptions not in ("noeh", "eh"):
            raise ValueError("exceptions must be noeh or eh")
        if self.address_bits == 64 and self.wasm_version != "3.0":
            raise ValueError("memory64 requires Wasm Core 3.0; address width is not silently downgraded")
        if self.exceptions == "eh" and self.wasm_version != "3.0":
            raise ValueError("standard exception handling requires Wasm Core 3.0")
        if self.threads and self.wasm_version == "1.0":
            raise ValueError("the WASIp1 thread startup requires Core 2.0 bulk memory; select --no-threads for Core 1.0")

    def require_source_abi(self):
        if self.mte and (self.adm_bits or 0) < 4:
            raise ValueError("building an instrumented C-family sysroot requires at least four ADM bits")

    def llvm_feature_flags(self):
        """Stable LLVM feature selection, independent of pointer width and MTE.

        Core feature membership follows the specification's change history:
        https://webassembly.github.io/spec/core/appendix/changes.html
        A development CPU preset can silently enable unstandardized features;
        start at MVP and list the requested standard features explicitly.
        """
        flags = ["-mcpu=mvp"]
        if self.wasm_version in ("2.0", "3.0"):
            flags += ["-mbulk-memory", "-mbulk-memory-opt", "-mmultivalue",
                      "-mmutable-globals", "-mnontrapping-fptoint",
                      "-mreference-types", "-msign-ext", "-msimd128"]
        if self.wasm_version == "3.0":
            flags += ["-mextended-const", "-mtail-call", "-mmultimemory",
                      "-mgc", "-mrelaxed-simd"]
        if self.threads:
            flags += ["-matomics", "-pthread"]
        if self.adm_bits is not None:
            # The ISA remains available for explicitly typed secondary memories.
            # The primary memory declaration selects its own independent geometry.
            flags.extend(("-madm", "-mmte", "-mwasm-adm-bits=" + str(self.adm_bits)))
        return flags

    def memory64_enabled(self, enabled=None):
        """The VM feature gate is independent of the LLVM C/C++ pointer ABI."""
        if enabled is None:
            enabled = self.wasm_version == "3.0"
        if type(enabled) is not bool or (enabled and self.wasm_version != "3.0"):
            raise ValueError("the memory64 feature requires Wasm Core 3.0")
        if self.address_bits == 64 and not enabled:
            raise ValueError("the LLVM wasm64 C/C++ backend uses 64-bit linear memory and requires --memory64")
        return enabled

    def uwvm_feature_flags(self, *, memory64=None):
        """Select the declared Core grammar without granting any host API."""
        memory64 = self.memory64_enabled(memory64)
        if self.wasm_version == "1.0":
            return ["--wasm-feature-wasmmvp"]
        core2 = ["multi-value", "reference-types", "table-instructions",
                 "multiple-tables", "bulk-memory", "sign-extension",
                 "nontrapping-float-to-int", "simd"]
        core3 = ["extended-const", "table-initializer", "relaxed-simd",
                 "multi-memory", "tail-call", "function-references", "gc",
                 "exceptions"]
        enabled = set(core2)
        if self.wasm_version == "3.0":
            enabled.update(core3)
        if memory64:
            enabled.update(["memory64", "table64"])
        if self.threads:
            enabled.add("threads")
        return ["--wasm-feature-" + ("enable-" if name in enabled else "disable-") + name
                for name in core2 + core3 + ["memory64", "table64", "threads"]]

    @property
    def triple(self):
        return f"wasm{self.address_bits}-wasip1" + ("-threads" if self.threads else "")

    @property
    def abi(self):
        return "wasi_snapshot_preview1" if self.address_bits == 32 else "uwvm-preview1-memory64-extension"

    @property
    def flavor(self):
        name = f"core{self.wasm_version}-{self.exceptions}-" + ("mte" if self.mte else "nomte")
        return name + (f"-adm{self.adm_bits}" if self.adm_bits else "")

    @property
    def identity(self):
        return f"{self.triple}-{self.flavor}"

    def to_dict(self):
        fields = asdict(self)
        if self.adm_bits is None:
            del fields["adm_bits"]
        extensions = (["wasmadm"] if self.adm_bits else []) + (["wasmmte"] if self.mte else [])
        wire = ("adm-tag4-v1" if self.adm_bits else "packed-v1") if self.mte else None
        return dict(fields, triple=self.triple, abi=self.abi, memtag_wire=wire,
                    extensions=extensions + (["threads"] if self.threads else []))


def add_arguments(parser):
    import argparse
    parser.add_argument("--address-bits", type=int, choices=(32, 64), default=32)
    parser.add_argument("--wasm-version", choices=("1.0", "2.0", "3.0"), default="3.0")
    parser.add_argument("--threads", action=argparse.BooleanOptionalAction, default=False)
    parser.add_argument("--mte", action=argparse.BooleanOptionalAction, default=True)
    parser.add_argument("--exceptions", choices=("noeh", "eh"), default="eh")


def from_arguments(args):
    return Profile.from_receipt(vars(args))
