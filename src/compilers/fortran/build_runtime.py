"""Build a Flang-RT WASIp1 archive for one exact SDK profile."""
import argparse
from concurrent.futures import ThreadPoolExecutor
import json
from pathlib import Path
import subprocess
import tempfile

from target import HERE, arguments, resolve
from compiler import compiler_environment, digest, make_command
from guest_profile import RUNTIME_ISA_FLAGS

LLVM = HERE / "llvm-project"
RUNTIME = LLVM / "flang-rt/lib/runtime"
ARCHIVE = "libflang_rt.a"
STARTUP = "flang_main.o"
RECEIPT = "fortran-runtime.json"
FORMAT = "wros-flang-runtime-v1"

# Host-independent runtime units from Flang-RT. WASIp1 has no GPU RPC server or
# executable mmap for native trampolines. Those two units are left out.
UNITS = """
    ISO_Fortran_binding allocator-registry allocatable array-constructor assign
    buffer character command complex-powi connection copy derived-api derived
    descriptor-io descriptor dot-product-integer dot-product-real
    dot-product-complex edit-input edit-output environment exceptions execute
    extensions external-unit extrema-maxloc extrema-minloc extrema-maxloc-dim
    extrema-minloc-dim extrema-value file findloc-total findloc-dim format
    inquiry internal-unit io-api io-api-minimal io-error io-stmt iostat
    iso_fortran_env_impl main matmul-transpose-integer matmul-transpose-real
    matmul-transpose-complex matmul-transpose-extypes-int16
    matmul-transpose-extypes-real10 matmul-transpose-extypes-real16 matmul-integer
    matmul-real matmul-complex matmul-extypes-int16 matmul-extypes-real10
    matmul-extypes-real16 memory misc-intrinsic namelist non-tbp-dio numeric
    pointer product pseudo-unit ragged random reduce reduction stat stl-overrides
    stop sum support temporary-stack terminator time-intrinsic tools
    transformational type-code type-info unit-map unit utf work-queue
""".split()

SOURCES = [RUNTIME / (name + ".cpp") for name in UNITS] + [
    RUNTIME / "complex-reduction.c",
    LLVM / "flang/lib/Decimal/binary-to-decimal.cpp",
    LLVM / "flang/lib/Decimal/decimal-to-binary.cpp",
]
INCLUDE = [LLVM / "flang/include", LLVM / "flang-rt/include"]
LINK_LIBRARIES = ["wasi-emulated-process-clocks", "wasi-emulated-signal"]


def identity(profile, closure):
    return {"format": FORMAT, "profile": profile.to_dict(),
            "producer_sha256": closure["sysroot_producer_sha256"],
            "sysroot_sha256": closure["closure_sha256"], "native_sjlj": closure["sjlj"]}


def build(args):
    profile = resolve(args)
    output = args.output.resolve()
    output.mkdir(parents=True, exist_ok=True)
    env = compiler_environment(args.toolchain)
    with tempfile.TemporaryDirectory(dir=output) as scratch:
        work = Path(scratch)
        (work / "config.h").write_text("#define HAVE_STRERROR_R 1\n")
        flags = ["-c", "-O2", "-Wno-unused-command-line-argument", *RUNTIME_ISA_FLAGS,
                 "-D_WASI_EMULATED_PROCESS_CLOCKS", "-D_WASI_EMULATED_SIGNAL",
                 *("-I" + str(path) for path in (*INCLUDE, work))]
        cc, closure = make_command(args.toolchain, args.sysroots, profile, "c",
                                   [*flags, "-std=c11"], verify=True)
        cxx, _ = make_command(args.toolchain, args.sysroots, profile, "cpp",
                              [*flags, "-std=c++17"])

        def compile_unit(source, obj):
            command = cc if source.suffix == ".c" else cxx
            subprocess.run([*command, source, "-o", obj], check=True, env=env, cwd=work)
            return obj

        def compile_runtime_unit(source):
            return compile_unit(source, work / (source.stem + ".o"))

        with ThreadPoolExecutor(max_workers=args.jobs) as workers:
            objects = list(workers.map(compile_runtime_unit, SOURCES))
        compile_unit(HERE / "runtime/wasi_main.c", work / STARTUP)
        subprocess.run([args.toolchain / "bin/llvm-ar", "--format=gnu", "rcsD",
                        work / ARCHIVE, *objects], check=True, env=env, cwd=work)
        record = identity(profile, closure)
        record["runtime_isa_flags"] = list(RUNTIME_ISA_FLAGS)
        record["files"] = {name: digest(work / name) for name in (ARCHIVE, STARTUP)}
        (work / RECEIPT).write_text(json.dumps(record, indent=2) + "\n")
        for name in (ARCHIVE, STARTUP, RECEIPT):
            (work / name).replace(output / name)
    return record


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    arguments(parser)
    parser.add_argument("--output", type=Path, required=True, help="directory for this profile's guest runtime")
    parser.add_argument("--jobs", type=int, choices=range(1, 33), metavar="1..32", default=4)
    try:
        build(parser.parse_args())
    except (OSError, ValueError, KeyError, subprocess.CalledProcessError) as exc:
        parser.exit(1, f"build_runtime: {exc}\n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
