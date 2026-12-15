"""Compile a Rust command or reactor using the SDK's prebuilt WASIp1 standard library."""
import argparse
from dataclasses import asdict
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import tempfile

sys.path.insert(0, str(Path(__file__).resolve().parent))

from bundle import CLOSURE, closure
from lower import ld, lower_rlib, secondary_object
from profiles import (APPLICATION_ISA, BASELINE_ISA, SDK, Instructions, c_library_dir, link_flags, profile_dir,
                      rust_flags, rust_target, secondary_memory, select, thread_limit)
from wasi_signatures import PARAMETERS
from artifacts import read_bounded
from imports import inspect

RESERVED = {"std", "core", "alloc", "test", "proc_macro", "compiler_builtins",
            "uwrosv2", "u2rosv2", "abb", "unitree_go2", "wros_observation", "wros_robot", "wros_runtime", "wros_guest"}


def audit(sdk, wasm, profile, pages, secondary=()):
    contract = json.loads((sdk / "share/abi/ros.json").read_bytes())
    approved = {(contract["module"], entry["name"]):
                (entry["wasm_signature"]["parameters"], entry["wasm_signature"]["results"])
                for entry in contract["operations"]}
    plat = installed_platform(sdk)
    if plat != "generic":
        ext_mod = f"uwvm_ros_v2.platform_extension.{plat}.v1"
        for fn in ("version", "profile"):
            approved[ext_mod, fn] = ([], ["i32"])
        records = ("wire.encode", "wire.decode", "feedback.submit", "feedback.take")
        if plat != "robot_state":
            records += ("cdr.encode", "cdr.decode", "command.submit", "command.result", "rt.compute", "rt.validate")
        for fn in records:
            approved[ext_mod, fn] = (["i64", "i32", "i64", "i64", "i64", "i64", "i64"], ["i32"])
    pointer = "i" + str(profile.address_bits)
    suffix = "_wasm64" if profile.address_bits == 64 else ""
    types = {"p": pointer, "i": "i32", "l": "i64"}
    for name, parameters in PARAMETERS.items():
        approved["wasi_snapshot_preview1", name + suffix] = (
            [types[kind] for kind in parameters], [] if name == "proc_exit" else ["i32"])
    if profile.threads:
        approved["wasi", "thread-spawn"] = (["i32"], ["i32"])
    geometry = []
    memories = []
    memory_exports = {}
    exports = {}
    imports = inspect(read_bounded(wasm), memory_layouts=geometry, memory_details=True,
                      all_memories=memories, memory_export_indices=memory_exports,
                      defined_function_exports=exports)
    expected_geometry = (profile.address_bits, profile.adm_bits, profile.mte, 16)
    if (geometry[:1] != [expected_geometry] or memories[1:] != list(secondary)
            or exports.get("_start") != ([], [])):
        raise ValueError("Rust Wasm memory or _start differs from the selected ABI")
    has_owner = False
    for entry in imports:
        key = entry["module"], entry["name"]
        if entry["kind"] == 2 and key == ("env", "memory") and pages is not None:
            memory = entry["memory"]
            if (entry["index"] != 0 or not memory["shared"]
                    or not 0 < memory["minimum"] <= memory["maximum"] == pages):
                raise ValueError("Rust Wasm shared-memory import differs from the selected limit")
            has_owner = True
        elif entry["kind"] != 0 or approved.get(key) != (entry.get("params"), entry.get("results")):
            raise ValueError(f"unauthorized Rust Wasm import or signature {key[0]}.{key[1]}")
    # No alias of a secondary memory can be exposed as the WASIp1 heap.
    if (memories[0]["shared"] != profile.threads or any(memory_exports.values())
            or (not has_owner and memory_exports.get("memory") != 0)):
        raise ValueError("Rust Wasm is missing the selected primary memory")
    if (pages is not None) != has_owner:
        raise ValueError("Rust Wasm is missing the selected shared-memory import")
    if profile.threads and exports.get("wasi_thread_start") != (["i32", "i32"], []):
        raise ValueError("Rust Wasm is missing the selected WASIp1 thread entry")


def compiler_env(work):
    return {"PATH": os.defpath, "RUSTC_BOOTSTRAP": "1", "LC_ALL": "C", "TZ": "UTC",
            **{name: str(work) for name in ("TMPDIR", "TMP", "TEMP")}}


def installed_platform(root):
    receipt = root / "selection.json"
    if receipt.is_file():
        return json.loads(receipt.read_bytes())["platform"]
    platforms = sorted(p.parent.parent.name for p in (root / "include/u2rosv2/platform").glob("*/rust/lib.rs"))
    if len(platforms) > 1:
        raise ValueError("expected a single installed Rust platform")
    return platforms[0] if platforms else "generic"


def build(args):
    secondary = [secondary_memory(*row) for row in args.secondary_memory]
    profile = select(args.target, eh=args.eh, threads=args.threads, mte=args.mte, memory64=args.memory64)
    isa = Instructions(simd=args.simd, bulk_memory=args.bulk_memory,
                       gc=args.reference_types if args.gc is None else args.gc,
                       reference_types=args.reference_types)
    if args.eh and not isa.reference_types:
        raise ValueError("Wasm exception handling requires reference types")
    if args.debug and not isa.reference_types:
        raise ValueError("reference-types-disabled linking requires compact relocations, which cannot retain DWARF")
    if profile.threads and args.shared_memory_pages is None:
        args.shared_memory_pages = thread_limit(profile)
    link_flags(profile, args.shared_memory_pages, import_memory=args.shared_memory_pages is not None)
    platform = installed_platform(SDK)
    if args.platform is not None and args.platform != platform:
        raise ValueError(f"requested platform {args.platform}; installed platform {platform}")
    runtime_root = args.sysroot.resolve(strict=True) if args.sysroot is not None else SDK
    folder = runtime_root / profile_dir(profile)
    if not (folder / CLOSURE).is_file():
        raise ValueError(f"Rust sysroot {profile.identity} is unavailable. "
                         "Build the matching Rust and WASIp1 libraries and select their prefix with --sysroot.")
    release = closure(folder / CLOSURE, profile)
    runtime_isa = {"reference_types": True, **(release.get("runtime_isa") or {})}
    if isa != APPLICATION_ISA and runtime_isa != asdict(BASELINE_ISA):
        raise ValueError("independent instruction switches require the SDK scalar-baseline Rust libraries")
    target = rust_target(profile)
    sysroot_libs = folder / "lib/rustlib" / target / "lib"
    if not all((sysroot_libs / name).is_file() for name in release["libraries"]):
        raise ValueError("incomplete installed Rust sysroot")
    if args.source.suffix != ".rs" or args.output.suffix != ".wasm":
        raise ValueError("supply a .rs crate root and -o GUEST.wasm")
    app = args.source.resolve(strict=True)
    output = args.output.absolute()
    if not output.parent.is_dir():
        raise ValueError("the output parent must exist")
    with tempfile.TemporaryDirectory(prefix=".wrrs-", dir=output.parent) as directory:
        work = Path(directory)
        env = compiler_env(work)
        libs = c_library_dir(runtime_root, profile)
        rustc = [SDK / "bin/rustc", "--sysroot", folder, "--target", target, "-Lnative=" + str(libs),
                 "-Ldependency=" + str(work)]
        flags = rust_flags(profile, args.O, args.debug, isa=isa)
        externs = []
        native = []
        seen = set(RESERVED)

        def library(name, source, edition="2021", *, allow_features=("sanitize",)):
            bitcode = work / (name + ".rlib")
            archive = work / ("lib" + name + ".rlib")
            opt = rust_flags(profile, args.O, args.debug, allow_features=allow_features, isa=isa)
            subprocess.run([*rustc, *opt, *externs, "--edition", edition, "--crate-name", name,
                            "--crate-type=rlib", source.resolve(strict=True), "-o", bitcode],
                           cwd=work, env=env, check=True)
            lower_rlib(SDK, profile, bitcode, archive, work, optimize=args.O, debug=args.debug, isa=isa)
            native.append(archive)
            externs.extend(("--extern", f"{name}={archive}"))
            return archive

        source = SDK / "include/u2rosv2"
        universal = library("uwrosv2", source / "universal/rust/uwrosv2/src/lib.rs")
        externs.extend(("--extern", f"u2rosv2={universal}"))
        if platform != "generic":
            name = "unitree_go2" if platform == "unitree" else "wros_observation"
            root = SDK if platform == "robot_state" else source
            adapter = library(name, root / "platform" / platform / "rust/lib.rs")
            if platform == "unitree":
                externs.extend(("--extern", f"wros_observation={adapter}"))
            externs.extend(("--extern", f"wros_robot={adapter}"))
            if platform == "abb":
                externs.extend(("--extern", f"abb={adapter}"))
        if args.reactor:
            library("wros_runtime", Path(__file__).with_name("runtime.rs"), "2024",
                    allow_features=("core_intrinsics", "lang_items"))
        for name, filename in args.library:
            if name in seen or re.fullmatch(r"[A-Za-z_][A-Za-z0-9_]*", name) is None:
                raise ValueError("reserved, repeated or invalid Rust crate name: " + name)
            seen.add(name)
            library(name, Path(filename), args.edition)

        extra_link = []
        if secondary:
            helper = secondary_object(SDK, profile, work, secondary, isa)
            native.append(helper)
            extra_link.append("-Clink-arg=" + str(helper))
        guest = work / "guest.wasm"
        compile_app = [*rustc, *flags, *externs, "--edition", args.edition, "--crate-name", "wros_guest", app]
        if args.reactor:
            bitcode = work / "guest.bc"
            subprocess.run([*compile_app, "--crate-type=rlib", "--emit=llvm-bc", "-o", bitcode],
                           cwd=work, env=env, check=True)
            ld(SDK, profile, [str(bitcode), *map(str, native), *map(str, sysroot_libs.glob("*.rlib")), "-o", str(guest)],
               work, optimize=args.O, debug=args.debug, pages=args.shared_memory_pages, reactor=True,
               runtime_root=runtime_root, isa=isa)
        else:
            env["WROS_RUST_LINK"] = json.dumps(
                dict(profile=dict(target=profile.target, eh=args.eh, threads=args.threads, mte=profile.mte),
                     optimize=args.O, debug=args.debug, pages=args.shared_memory_pages, runtime_root=str(runtime_root),
                     isa=asdict(isa)))
            subprocess.run([*compile_app, *extra_link, "-Clink-self-contained=no", "-Clinker=" + str(Path(__file__).with_name("lower.py")),
                            "-o", guest], cwd=work, env=env, check=True)
        audit(SDK, guest, profile, args.shared_memory_pages, secondary)
        guest.replace(output)


def main():
    if sys.argv[1:] in (["-V"], ["--version"]):
        print("wrrs (WROS SDK native Rust compiler)", flush=True)
        subprocess.run([SDK / "bin/rustc", "-vV"], check=True)
        return
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--target", default="wasm64_adm16-wasip1")
    parser.add_argument("--core", choices=("3.0",), default="3.0")
    parser.add_argument("--platform")
    parser.add_argument("--sysroot", type=Path, help="prefix containing matching WASIp1 and Rust libraries")
    parser.add_argument("--edition", choices=("2018", "2021", "2024"), default="2021")
    parser.add_argument("--shared-memory-pages", type=int)
    parser.add_argument("--secondary-memory", type=int, nargs=6, action="append", default=[],
                        metavar=("WIDTH", "ADM", "FLAGS", "SHIFT", "MIN", "MAX"),
                        help="append a module-local memory (flags 1=MTE, 2=shared, shift 0 or 16, limits in pages)")
    parser.add_argument("--reactor", action="store_true", help="link a no_std crate with its own _start")
    parser.add_argument("--library", nargs=2, metavar=("NAME", "ROOT.rs"), action="append", default=[])
    for name, default in (("memory64", None), ("eh", True), ("threads", False), ("mte", None)):
        parser.add_argument("--" + name, action=argparse.BooleanOptionalAction, default=default)
    for name, label in (("simd", "SIMD128 and relaxed SIMD"), ("bulk-memory", "bulk copy and fill lowering"),
                        ("reference-types", "reference types and multiple tables")):
        parser.add_argument("--" + name, action=argparse.BooleanOptionalAction, default=True,
                            help="select " + label)
    parser.add_argument("--gc", action=argparse.BooleanOptionalAction, default=None,
                        help="select Wasm GC (defaults to the reference types setting)")
    parser.add_argument("-O", choices=list("0123sz"), default="2")
    parser.add_argument("-g", "--debug", dest="debug", action="store_true")
    parser.add_argument("-o", "--output", required=True, type=Path)
    parser.add_argument("source", type=Path)
    args = parser.parse_args()
    if args.shared_memory_pages is not None and not args.threads:
        parser.error("--shared-memory-pages requires --threads")
    build(args)


if __name__ == "__main__":
    try:
        main()
    except (KeyError, OSError, ValueError, subprocess.CalledProcessError) as error:
        sys.exit(f"wrrs: {error}")
