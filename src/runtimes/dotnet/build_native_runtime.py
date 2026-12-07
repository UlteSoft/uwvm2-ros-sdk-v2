#!/usr/bin/env python3
"""Build the Mono guest archives with an installed WROS C-family toolchain."""

import argparse
from hashlib import file_digest
import json
import os
from pathlib import Path, PurePosixPath
import re
import shlex
import shutil
import subprocess
import sys
import tarfile
import tempfile


ROOT = Path(__file__).resolve().parent
ARCHIVES = {
    "monosgen-static": "mono/mini/libmonosgen-2.0.a",
    "mono-ee-interp": "mono/mini/libmono-ee-interp.a",
    "mono-wasm-nosimd": "mono/mini/libmono-wasm-nosimd.a",
    "mono-wasm-eh-wasm": "mono/mini/libmono-wasm-eh-wasm.a",
    "mono-icall-table": "mono/metadata/libmono-icall-table.a",
    "mono-component-debugger-stub-static": "mono/mini/libmono-component-debugger-stub-static.a",
    "mono-component-diagnostics_tracing-stub-static": "mono/mini/libmono-component-diagnostics_tracing-stub-static.a",
    "mono-component-hot_reload-stub-static": "mono/mini/libmono-component-hot_reload-stub-static.a",
    "mono-component-marshal-ilgen-stub-static": "mono/mini/libmono-component-marshal-ilgen-stub-static.a",
}
PAL_TARGETS = ("System.Native-Static", "System.IO.Compression.Native-Static")
PAL_ARCHIVES = (
    "System.Native/libSystem.Native.a",
    "System.IO.Compression.Native/libSystem.IO.Compression.Native.a",
    "_deps/fetchzlibng-build/libz.a",
    "_deps/brotli-build/libbrotlicommon.a",
    "_deps/brotli-build/libbrotlidec.a",
    "_deps/brotli-build/libbrotlienc.a",
)
SOURCE_ROOTS = (("eng", "native"), ("src", "mono"), ("src", "native"))


def digest(path):
    with path.open("rb") as source:
        return file_digest(source, "sha256").hexdigest()


def stage_sources(archive, destination, pin):
    if digest(archive) != pin["archive_sha256"]:
        raise ValueError("the Mono source archive does not match upstream.json")
    with tarfile.open(archive, "r|gz") as source:
        for member in source:
            path = PurePosixPath(member.name)
            relative = PurePosixPath(*path.parts[1:])
            if relative.parts[:2] not in SOURCE_ROOTS or not member.isfile():
                continue
            if path.parts[0] != "runtime-" + pin["commit"] or ".." in relative.parts:
                raise ValueError("unexpected Mono source archive member")
            target = destination / relative
            target.parent.mkdir(parents=True, exist_ok=True)
            with source.extractfile(member) as content, target.open("xb") as output:
                shutil.copyfileobj(content, output)

    changed = {}
    for item in pin["local_source_modifications"]:
        name = item["path"]
        source = ROOT / "upstream" / name
        target = destination / name
        actual = digest(source)
        if actual != item["modified_sha256"] or not target.is_file():
            raise ValueError("local Mono source does not match upstream.json: " + name)
        shutil.copyfile(source, target)
        changed[name] = actual
    return changed


def cmake_string(text):
    # Bracket arguments preserve the shell quoting in compiler flag lists.
    marker = "="
    while "]" + marker + "]" in text:
        marker += "="
    return "[" + marker + "[" + text + "]" + marker + "]"


def stage_archive(backend, source, destination, work, profile, identity):
    from artifacts import MAX_MEMBERS, archive, read_bounded, seal_object

    archiver = backend / "bin/llvm-ar"
    names = subprocess.check_output([archiver, "t", source], text=True).splitlines()
    if (not 1 <= len(names) <= MAX_MEMBERS or len(set(names)) != len(names)
            or any(not re.fullmatch(r"[A-Za-z0-9_][A-Za-z0-9_.-]*\.obj", name) for name in names)):
        raise ValueError("unexpected members in Mono archive " + source.name)
    work.mkdir()
    subprocess.run([archiver, "x", source], cwd=work, check=True)
    members = [seal_object(read_bounded(work / name), profile.to_dict(),
                           identity["compiler_sha256"], identity["closure_sha256"]) for name in names]
    archive(backend, destination, members, work / "objects")


def configure_wasi(sdk, profile, tree, work):
    """Configure the same guest ABI for the runtime and the AOT offsets tool."""
    from compiler import compiler_environment, make_command
    from portable_cc import prepare

    backend, receipt = prepare(sdk, verify=True, language="cpp", profile=profile)
    ranlib = work / "ranlib"
    archiver = backend / "bin/llvm-ar"
    # The compiler package uses llvm-ar for creating and indexing archives.
    ranlib.write_text("#!/bin/sh\nexec " + shlex.quote(str(archiver)) + ' s "$@"\n', encoding="utf-8")
    ranlib.chmod(0o755)
    settings = {
        "CMAKE_SYSTEM_NAME": "WASI", "CMAKE_SYSTEM_PROCESSOR": "wasm" + str(profile.address_bits),
        "CMAKE_AR": str(archiver), "CMAKE_RANLIB": str(ranlib),
    }
    identities = {}
    sysroots = set()
    for cmake, language in (("C", "c"), ("CXX", "cpp")):
        argv, identity = make_command(backend, (receipt,), profile, language, ["-c"], sjlj=False)
        linker, = (flag for flag in argv[1:-1] if flag.startswith("-fuse-ld="))
        flags = [flag for flag in argv[1:-1] if flag != linker]
        if profile.mte:
            flags.append("-DWROS_MONO_WASM_MTE=1")
        sysroots.update(Path(flag.removeprefix("--sysroot=")) for flag in flags if flag.startswith("--sysroot="))
        identities[language] = (identity["compiler_sha256"], identity["closure_sha256"])
        settings.update({
            f"CMAKE_{cmake}_COMPILER": argv[0],
            f"CMAKE_{cmake}_FLAGS_INIT": shlex.join(["-Qunused-arguments", *flags]),
            "CMAKE_EXE_LINKER_FLAGS_INIT": shlex.quote(linker),
            f"CMAKE_{cmake}_STANDARD_LIBRARIES_INIT":
                "-lunwind -lwasi-emulated-process-clocks -lwasi-emulated-signal -lwasi-emulated-mman",
        })
    if identities["c"] != identities["cpp"]:
        raise ValueError("Mono archives require matching C and C++ compiler and sysroot identities")
    sysroot, = sysroots
    settings["CMAKE_ASM_COMPILER"] = settings["CMAKE_C_COMPILER"]
    settings["CMAKE_ASM_FLAGS_INIT"] = settings["CMAKE_C_FLAGS_INIT"]
    toolchain = work / "wasi.cmake"
    toolchain.write_text("".join(f"set({key} {cmake_string(value)})\n" for key, value in settings.items()), encoding="utf-8")
    env = dict(compiler_environment(backend), TMPDIR=str(work), TMP=str(work), TEMP=str(work),
               __CMakeBinDir=str(work / "pal-install"))
    build_dir = work / "build"
    # Match the upstream WASI Mono pack's serial collector and runtime surface.
    minimal = ("jit,sgen_major_marksweep_conc,sgen_split_nursery,sgen_gc_bridge,sgen_toggleref,"
               "sgen_debug_helpers,sgen_binary_protocol,logging,interpreter,qcalls")
    config = ["cmake", "-G", "Ninja", "-S", tree / "src/mono", "-B", build_dir,
              f"-DCMAKE_TOOLCHAIN_FILE={toolchain}", "-DCLR_CMAKE_TARGET_OS=wasi",
              "-DCMAKE_BUILD_TYPE=Release", f"-DPython_EXECUTABLE={sys.executable}",
              "-DGC_SUSPEND=preemptive", "-DENABLE_LAZY_GC_THREAD_CREATION=ON", "-DDISABLE_THREADS=ON",
              f"-DENABLE_MINIMAL={minimal}", "-DDISABLE_EXECUTABLES=ON",
              "-DDISABLE_EVENTPIPE=ON", "-DDISABLE_SOCKETS=ON", "-DDISABLE_DEBUGGER_AGENT=ON",
              "-DDISABLE_LLDB=ON", "-DDISABLE_EMBEDDED_PDB=ON", "-DDISABLE_LOG_PROFILER_GZ=ON",
              "-DDISABLE_SIMD=ON", "-DDISABLE_ICALL_TABLES=ON", "-DENABLE_INTERP_LIB=ON", "-DENABLE_ICALL_EXPORT=ON",
              "-DENABLE_WEBCIL=ON",
              "-DENABLE_LLVM_RUNTIME=ON"]
    subprocess.run(config, env=env, cwd=work, check=True)
    return backend, identity, sysroot, toolchain, env, build_dir


def build(args, work):
    sdk = args.cxx_sdk.resolve(strict=True)
    sys.path.insert(0, str(sdk / "install"))
    from guest_profile import Profile

    profile = Profile.for_target(args.target, "3.0", False, args.mte, "eh")
    pin = json.loads((ROOT / "upstream.json").read_bytes())
    tree = work / "source"
    changed = stage_sources(args.source_archive, tree, pin)
    backend, identity, _, toolchain, env, build_dir = configure_wasi(sdk, profile, tree, work)
    subprocess.run(["cmake", "--build", build_dir, "--parallel", str(args.jobs), "--target", *ARCHIVES],
                   env=env, cwd=work, check=True)
    pal_dir = work / "pal"
    subprocess.run(["cmake", "-G", "Ninja", "-S", tree / "src/native/libs", "-B", pal_dir,
                    f"-DCMAKE_TOOLCHAIN_FILE={toolchain}", "-DCMAKE_BUILD_TYPE=Release",
                    "-DCLR_CMAKE_TARGET_OS=wasi", "-DWROS_WASIP1=ON", "-DSTATIC_LIBS_ONLY=ON",
                    "-DCLR_CMAKE_USE_SYSTEM_ZLIB=OFF"], env=env, cwd=work, check=True)
    subprocess.run(["cmake", "--build", pal_dir, "--parallel", str(args.jobs), "--target", *PAL_TARGETS],
                   env=env, cwd=work, check=True)

    stage = work / "release"
    stage.mkdir()
    archives = {}
    sources = [*(build_dir / filename for filename in ARCHIVES.values()),
               *(pal_dir / filename for filename in PAL_ARCHIVES)]
    if len({source.name for source in sources}) != len(sources):
        raise ValueError("duplicate Mono archive filename")
    for source in sources:
        stage_archive(backend, source, stage / source.name, work / source.stem, profile, identity)
        archives[source.name] = digest(stage / source.name)
    report = {"profile": profile.to_dict(), "upstream_commit": pin["commit"], "modified_sources": changed,
              "gc_suspend": "preemptive", "globalization": "invariant",
              "sysroot": identity["closure_sha256"], "compiler": identity["compiler_sha256"], "archives": archives}
    (stage / "runtime.json").write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    stage.rename(args.output.resolve())


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--source-archive", required=True, type=Path)
    parser.add_argument("--cxx-sdk", required=True, type=Path)
    parser.add_argument("--target", default="wasm64_adm16")
    parser.add_argument("--mte", action=argparse.BooleanOptionalAction, default=None)
    parser.add_argument("--jobs", type=int, default=1)
    parser.add_argument("--output", required=True, type=Path)
    args = parser.parse_args()
    if args.jobs < 1:
        parser.error("--jobs must be positive")
    if args.output.exists():
        parser.error("the output directory already exists")
    work_root = args.output.parent.resolve() / ".tmp"
    work_root.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(prefix="mono-native-", dir=work_root) as directory:
        build(args, Path(directory))


if __name__ == "__main__":
    try:
        main()
    except (OSError, ValueError, subprocess.CalledProcessError) as error:
        sys.exit(f"Mono native runtime build failed: {error}")
