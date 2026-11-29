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
DEFAULT_EXCEPTIONS = "eh"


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
    address_bits: int | None = None
    wasm_version: str = "3.0"
    threads: bool = False
    mte: bool | None = None
    exceptions: str | None = None
    adm_bits: int | None = None

    @classmethod
    def for_target(cls, target, core="3.0", threads=False, mte=None, exceptions=None):
        width, ignored = cfamily_pointer_abi(target)
        return cls(width, core, threads, mte, exceptions, ignored)

    @classmethod
    def from_receipt(cls, record):
        """Read a complete wire profile. Older uninstrumented receipts used plain memory."""
        if not isinstance(record, dict):
            raise ValueError("invalid guest profile receipt")
        if "adm_bits" not in record and record.get("mte") is False:
            record = dict(record, adm_bits=0)
        if not cls.__dataclass_fields__.keys() <= record.keys():
            raise ValueError("guest profile receipt lacks an explicit ABI field")
        profile = cls(**{key: record[key] for key in cls.__dataclass_fields__})
        if record != profile.to_dict():
            raise ValueError("inconsistent guest profile receipt")
        return profile

    def __post_init__(self):
        # A width-only request selects plain memory. The release ABI applies
        # only when the caller has left the primary layout unspecified.
        default_width, default_adm = CFAMILY_TARGETS[CFAMILY_DEFAULT]
        if self.adm_bits is None:
            object.__setattr__(self, "adm_bits", default_adm if self.address_bits is None else 0)
        if self.address_bits is None:
            object.__setattr__(self, "address_bits", default_width)
        if type(self.address_bits) is not int or self.address_bits not in (32, 64):
            raise ValueError("address_bits must be 32 or 64")
        if type(self.adm_bits) is not int or not 0 <= self.adm_bits < self.address_bits:
            raise ValueError("ADM ignored-bit count must be smaller than the pointer width")
        if self.mte is None:
            object.__setattr__(self, "mte", self.adm_bits >= 4)
        if self.wasm_version not in ("1.0", "2.0", "3.0"):
            raise ValueError("wasm_version must be 1.0, 2.0 or 3.0")
        if type(self.threads) is not bool or type(self.mte) is not bool:
            raise ValueError("threads and mte must be explicit booleans")
        self.require_source_abi()
        if self.exceptions is None:
            object.__setattr__(self, "exceptions", DEFAULT_EXCEPTIONS if self.wasm_version == "3.0" else "noeh")
        if self.exceptions not in ("noeh", "eh"):
            raise ValueError("exceptions must be noeh or eh")
        if self.address_bits == 64 and self.wasm_version != "3.0":
            raise ValueError("memory64 requires Wasm Core 3.0; address width is not silently downgraded")
        if self.exceptions == "eh" and self.wasm_version != "3.0":
            raise ValueError("standard exception handling requires Wasm Core 3.0")
        if self.threads and self.wasm_version == "1.0":
            raise ValueError("the WASIp1 thread startup requires Core 2.0 bulk memory; select --no-threads for Core 1.0")

    def require_source_abi(self):
        if self.mte and self.adm_bits < 4:
            raise ValueError("WasmMTE instrumentation requires an ADM ABI with at least four ignored bits")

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

    @property
    def target(self):
        return f"wasm{self.address_bits}" + (f"_adm{self.adm_bits}" if self.adm_bits else "")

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
        extensions = (["wasmadm"] if self.adm_bits else []) + (["wasmmte"] if self.mte else [])
        return dict(asdict(self), triple=self.triple, abi=self.abi, memtag_wire="adm-tag4-v1" if self.mte else None,
                    extensions=extensions + (["threads"] if self.threads else []))


def add_arguments(parser):
    import argparse
    parser.add_argument("--address-bits", type=int, choices=(32, 64),
                        help="select a plain pointer width unless --adm-bits is given (default ABI: wasm64_adm16)")
    parser.add_argument("--adm-bits", type=int, help="upper bits ignored by the primary memory")
    parser.add_argument("--wasm-version", choices=("1.0", "2.0", "3.0"), default="3.0")
    parser.add_argument("--threads", action=argparse.BooleanOptionalAction, default=False)
    parser.add_argument("--mte", action=argparse.BooleanOptionalAction,
                        help="enable instrumentation (default: enabled with at least four ADM bits)")
    parser.add_argument("--exceptions", choices=("noeh", "eh"), help="exception mode (default: eh on Core 3.0, noeh on earlier Core versions)")


def from_arguments(args):
    return Profile(args.address_bits, args.wasm_version, args.threads, args.mte, args.exceptions,
                   getattr(args, "adm_bits", None))
