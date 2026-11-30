"""Rust's WROS target, C ABI and prebuilt standard-library selection."""
from pathlib import Path
from itertools import product
import sys

SDK = Path(__file__).resolve().parents[3]
policy = SDK / "install"
if not (policy / "guest_profile.py").is_file():
    policy = SDK / "src/compilers/cc/policy"
sys.path.insert(0, str(policy))

from frontend import memory_maximum_bytes
from guest_profile import CFAMILY_DEFAULT, Profile

TARGETS = ("wasm32", "wasm64", "wasm64_adm16")
PROFILE_ROOT = Path("lib/rust")
INDEX = PROFILE_ROOT / "sysroots.json"
THREAD_LIMIT = 16384  # 1 GiB, in 64 KiB pages.


def select(target=CFAMILY_DEFAULT, *, eh=True, threads=False, mte=None, memory64=None):
    # The -wasip1 spelling is convenient when moving from a Rust target triple.
    name = target.removesuffix("-wasip1")
    try:
        profile = Profile.for_target(name, threads=threads, mte=mte, exceptions="eh" if eh else "noeh")
    except ValueError as error:
        if "unknown C-family pointer ABI" in str(error):
            raise ValueError("select a wasm32 or wasm64 WASI Preview 1 ABI, with an optional _admM suffix") from error
        raise
    profile.memory64_enabled(memory64)
    return profile


def matrix():
    for target, threads, eh, mte in product(TARGETS, (False, True), (False, True), (False, True)):
        request = dict(target=target, threads=threads, eh=eh, mte=mte)
        try:
            yield request, select(**request), None
        except ValueError as error:
            yield request, None, str(error)


def rust_target(profile):
    target = f"wasm{profile.address_bits}-wasip1"
    if profile.adm_bits:
        target += f"-adm{profile.adm_bits}"
    return target + ("-threads" if profile.threads else "")


def profile_dir(profile):
    return PROFILE_ROOT / profile.triple / profile.flavor


def c_library_dir(sdk, profile):
    return sdk / "lib" / profile.triple / profile.flavor


def rust_flags(profile, optimize="2", debug=False, *, internal=False):
    features = ["bulk-memory", "mutable-globals", "multivalue", "sign-ext",
                "nontrapping-fptoint", "reference-types", "simd128", "relaxed-simd",
                "tail-call", "extended-const"]
    if profile.threads:
        features.append("atomics")
    eh = profile.exceptions == "eh"
    target_features = ",".join(["+" + feature for feature in features]
                               + ["+exception-handling" if eh else "-exception-handling"])
    ir = "plain"
    if profile.mte:
        ir = "mte" if debug else "mte-strip-debug"
    flags = ["-Ctarget-cpu=mvp", "-Ctarget-feature=" + target_features,
             "-Cpanic=" + ("unwind" if eh else "abort"), "-Copt-level=" + optimize,
             "-Cno-prepopulate-passes", "-Clinker-plugin-lto", "-Clto=off",
             "-Ccodegen-units=1", "-Cllvm-args=-wros-ir=" + ir,
             "-Cdebuginfo=" + ("2" if debug or profile.mte else "0")]
    if internal:
        flags.append("-Zforce-unstable-if-unmarked")
    else:
        # Expose the explicit per-function instrumentation control only.
        flags.append("-Zallow-features=sanitize")
    return flags


def thread_limit(profile):
    usable_bits = profile.address_bits - profile.adm_bits
    if profile.mte:
        usable_bits = min(usable_bits, 28 if profile.address_bits == 32 else 48)
    return min(THREAD_LIMIT, (1 << usable_bits) // 65536)


def link_flags(profile, pages=None, *, import_memory=False, reactor=False):
    flags = ["--memory-adm-bits=" + str(profile.adm_bits), "--export-memory"]
    if profile.mte:
        flags.extend(("--memtag-memory", "--require-managed-tls"))
    if profile.threads:
        flags.extend(("--shared-memory", "--export=wasi_thread_start"))
        if profile.mte:
            flags.append("--undefined=__wasilibc_copy_managed_tls_v1")
        size = memory_maximum_bytes(profile, pages if pages is not None else thread_limit(profile),
                                    "--shared-memory-pages")
        flags.append("--max-memory=" + str(size))
        if import_memory:
            flags.append("--import-memory")
    elif pages is not None or import_memory:
        raise ValueError("--shared-memory-pages requires --threads")
    if reactor:
        flags.extend(("--no-entry", "--export=_start"))
    return flags
