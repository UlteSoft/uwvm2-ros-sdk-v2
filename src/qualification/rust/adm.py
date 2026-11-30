"""Qualify non-release ADM layouts using the native Rust compiler and Core Wasm."""
import argparse
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile


def check_case(sdk, rust_bin, runner, work, jobs, target, mte):
    from build_sysroots import cargo_libraries
    from imports import inspect
    from lower import TOOLS, lower_bitcode, lower_rlib
    from profiles import link_flags, rust_flags, rust_target, select

    profile = select(target, eh=False, mte=mte)
    triple = rust_target(profile)
    compiler = sdk / "bin/rustc"
    tools = sdk / TOOLS
    bits, adm = profile.address_bits, profile.adm_bits
    cfg = subprocess.check_output([compiler, "--target", triple, "--print=cfg"], text=True).splitlines()
    if f'target_abi="adm{adm}"' not in cfg or f'target_pointer_width="{bits}"' not in cfg:
        raise ValueError(f"{target} reported a different Rust pointer ABI")

    output = work / target
    output.mkdir(exist_ok=True)
    with tempfile.TemporaryDirectory(prefix=target + "-", dir=work) as directory:
        scratch = Path(directory)
        sysroot = scratch / "sysroot"
        libraries = sysroot / "lib/rustlib" / triple / "lib"
        libraries.mkdir(parents=True)
        for name, path in cargo_libraries(sdk, profile, rust_bin, scratch, jobs).items():
            if name.startswith(("libcore-", "libcompiler_builtins-")):
                lower_rlib(sdk, profile, path, libraries / name, scratch)
        source = Path(__file__).with_name("adm.rs")
        bitcode, obj, wasm, asm = (output / ("probe." + ext) for ext in ("bc", "o", "wasm", "s"))
        env = dict(os.environ, RUSTC_BOOTSTRAP="1")
        extra = [] if mte else ["--cfg", "adm_without_mte"]
        subprocess.run([compiler, "--target", triple, "--sysroot", sysroot, *rust_flags(profile, internal=True),
                        *extra, "--crate-type=rlib", "--edition=2024", "--emit=llvm-bc", source, "-o", bitcode],
                       env=env, check=True)
        lower_bitcode(sdk, profile, bitcode, obj)
        subprocess.run([tools / "clang", "--no-default-config", "--target=" + profile.triple,
                        *profile.llvm_feature_flags(), "-fno-exceptions", "-O2", "-x", "ir",
                        "-S", bitcode, "-o", asm], check=True)
        listing = asm.read_text()
        registers = listing.split("register_only:", 1)[1].split("end_function", 1)[0]
        reads = listing.split("read_wrapper:", 1)[1].split("end_function", 1)[0]
        if any(op in registers for op in ("memtag.", ".load", ".store")) or "i32.load" not in reads:
            raise ValueError(f"{target} did not preserve the register and volatile-memory distinction")
        if any(op in listing for op in ("memtag.claim", "memtag.reserve")) != mte:
            raise ValueError(f"{target} used the wrong MTE instrumentation")

        subprocess.run([tools / "wasm-ld", "-m", "wasm" + str(bits), *link_flags(profile, reactor=True),
                        obj, *sorted(libraries.glob("*.rlib")), "-o", wasm], check=True)
        memories = []
        if inspect(wasm.read_bytes(), memory_layouts=memories) or memories != [(bits, adm, mte, 16)]:
            raise ValueError(f"{target} did not emit the selected freestanding memory type")
        engines = ("int", "aot")
        for engine in engines:
            subprocess.run([sys.executable, "-I", "-B", runner, wasm, "--engine", engine, "--core", "3.0",
                            "--adm", "--memory64", "--no-eh", "--no-threads", "--mte" if mte else "--no-mte"],
                           check=True, timeout=90)
    return {"target": target, "native_target": triple, "memory": memories[0], "engines": engines,
            "register_elision": True, "unsafe_read": True}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--sdk", type=Path, required=True, help="prefix with the installed Rust compiler and backend")
    parser.add_argument("--source", type=Path, required=True, help="editable src/compilers/rust directory")
    parser.add_argument("--rust-bin", type=Path, required=True, help="official host Cargo and rustc stage0 directory")
    parser.add_argument("--work", type=Path, required=True)
    parser.add_argument("--runner", type=Path, help="use a separate installed VM test runner")
    parser.add_argument("--jobs", type=int, default=4)
    args = parser.parse_args()
    sdk, work = args.sdk.resolve(strict=True), args.work.resolve()
    work.mkdir(parents=True, exist_ok=True)
    sys.path.insert(0, str(args.source.resolve(strict=True)))
    runner = args.runner.resolve(strict=True) if args.runner else sdk / "tools/xmake/run_guest.py"
    cases = (("wasm32_adm1", False), ("wasm32_adm4", True), ("wasm64_adm7", True), ("wasm64_adm23", False))
    rows = []
    for target, mte in cases:
        row = check_case(sdk, args.rust_bin.resolve(strict=True), runner, work, args.jobs, target, mte)
        rows.append(row)
        print(json.dumps(row), flush=True)
    (work / "summary.json").write_text(json.dumps(rows, indent=2) + "\n")


if __name__ == "__main__":
    main()
