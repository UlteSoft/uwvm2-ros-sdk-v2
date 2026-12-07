#!/usr/bin/env python3
"""Build the Mono cross compiler for a selected Core WASIp1 pointer width."""

import argparse
from hashlib import file_digest
import json
import os
from pathlib import Path, PurePosixPath
import platform
import re
import runpy
import shutil
import subprocess
import sys
import tempfile
from zipfile import ZipFile

sys.path.insert(0, str(Path(__file__).resolve().parent))

from build_native_runtime import ROOT, configure_wasi, digest, stage_sources


HOST_INPUTS = {"linux-x86_64": "official.json", "linux-aarch64": "official-aarch64.json",
               "linux-armhf": "official-armhf.json"}
BINUTILS = {"AR": "ar", "NM": "nm", "RANLIB": "ranlib", "STRINGS": "strings", "LINK": "ld",
            "OBJDUMP": "objdump", "READELF": "readelf", "OBJCOPY": "objcopy"}


def required_armhf_glibc(binary, readelf="readelf"):
    """Return the highest imported GNU libc version supported by the Debian 12 SDK host."""
    output = subprocess.check_output([readelf, "--version-info", binary], text=True,
                                     env=dict(os.environ, LC_ALL="C"))
    versions = re.findall(r"\bName:\s+GLIBC_([0-9]+\.[0-9]+(?:\.[0-9]+)?)\b", output)
    if not versions:
        raise ValueError(f"no GNU libc symbol versions in {binary}")
    version = max(tuple(map(int, item.split("."))) for item in versions)
    if version + (0,) * (3 - len(version)) > (2, 36, 0):
        raise ValueError(f"{binary} needs GLIBC_{'.'.join(map(str, version))} on a glibc 2.36 host")
    return ".".join(map(str, version))


def stage_llvm(archive, root, pin, reuse=False):
    if digest(archive) != pin["sha256"]:
        raise ValueError("the Mono LLVM development pack does not match upstream.json")
    tool_prefix = ("tools", pin["host"])
    with ZipFile(archive) as pack:
        for member in pack.infolist():
            path = PurePosixPath(member.filename)
            if member.is_dir() or path.parts[:2] not in (tool_prefix, ("bindings", "python")):
                continue
            if ".." in path.parts or path.is_absolute():
                raise ValueError("unsafe path in the pinned Mono LLVM development pack")
            target = root / path
            with pack.open(member) as content:
                if reuse:
                    recorded = file_digest(content, "sha256").hexdigest()
                    if not target.is_file() or not target.resolve().is_relative_to(root) or digest(target) != recorded:
                        raise ValueError("the extracted Mono LLVM development file differs: " + str(path))
                else:
                    target.parent.mkdir(parents=True, exist_ok=True)
                    with target.open("xb") as output:
                        shutil.copyfileobj(content, output)
                    if (member.external_attr >> 16) & 0o111:
                        target.chmod(0o755)
    llvm = root.joinpath(*tool_prefix)
    # The NuGet zip contains the versioned libraries. Their linker scripts
    # refer to ELF sonames, which need aliases when building from a fresh pack.
    for name in ("libc++", "libc++abi"):
        library = llvm / "lib" / (name + ".so.1.0")
        soname = library.with_name(name + ".so.1")
        if not library.is_file() or library.is_symlink():
            raise ValueError("missing Mono LLVM runtime library: " + library.name)
        if soname.exists() or soname.is_symlink():
            if not soname.is_file() or soname.resolve() != library.resolve():
                raise ValueError("unexpected Mono LLVM soname: " + soname.name)
        else:
            soname.symlink_to(library.name)
    return llvm, root / "bindings/python"


def build(args, work):
    sdk = args.cxx_sdk.resolve(strict=True)
    sys.path.insert(0, str(sdk / "install"))
    from guest_profile import Profile

    pin = json.loads((ROOT / "upstream.json").read_bytes())
    official = json.loads((ROOT / HOST_INPUTS[args.host]).read_bytes())
    llvm_pin = official.get("mono_llvm_sdk") or pin["host_toolchain"][args.host]["mono_llvm_sdk"]
    triple = args.target + "-unknown-wasip1"
    tree = work / "source"
    changes = stage_sources(args.source_archive, tree, pin)
    layout = work / "layout"
    layout.mkdir()
    profile = Profile.for_target(args.target, "3.0", False, False, "eh")
    _, identity, sysroot, _, guest_env, guest_config = configure_wasi(sdk, profile, tree, layout)
    extracted = args.extracted_llvm.resolve(strict=True) if args.extracted_llvm else work / "llvm"
    llvm, binding = stage_llvm(args.llvm_sdk, extracted, llvm_pin, reuse=bool(args.extracted_llvm))
    mono = tree / "src/mono"
    layout_header = work / (triple + ".h")
    run_offsets = "import runpy,sys;sys.path.insert(0,sys.argv.pop(1));runpy.run_path(sys.argv.pop(1),run_name='__main__')"
    subprocess.run([sys.executable, "-IB", "-c", run_offsets, binding, mono / "mono/offsets/offsets-tool.py",
                    f"--libclang={args.libclang.resolve(strict=True)}",
                    f"--libclang-headers={args.libclang_headers.resolve(strict=True)}",
                    f"--wasi-sdk={sdk}", f"--monodir={mono}", f"--nativedir={tree / 'src/native'}",
                    f"--targetdir={guest_config}", f"--abi={triple}", f"--sysroot={sysroot}", f"--outfile={layout_header}"],
                   cwd=work, env=guest_env, check=True)
    layout_text = layout_header.read_text()
    pointer_bytes = profile.address_bits // 8
    if (f"DECL_SIZE2(gpointer,{pointer_bytes})" not in layout_text
            or f"DECL_SIZE2(MonoObject,{2 * pointer_bytes})" not in layout_text):
        raise ValueError(f"the measured Mono WASIp1 layout differs from {args.target}")

    native_env = dict(os.environ, TMPDIR=str(work), TMP=str(work), TEMP=str(work))
    for key, tool in BINUTILS.items():
        if args.llvm_binutils:
            spelling = "ld.lld" if key == "LINK" else "llvm-" + tool
            path = shutil.which(spelling, path=str(args.llvm_binutils.resolve(strict=True)))
        else:
            path = shutil.which(tool)
        if path is None:
            raise ValueError("missing host executable " + tool)
        native_env["CLR_" + key] = path
    host_build = work / "host-build"
    native_options = []
    if args.host_toolchain:
        native_options.append("-DCMAKE_TOOLCHAIN_FILE=" + str(args.host_toolchain.resolve(strict=True)))
    subprocess.run(["cmake", "-G", "Ninja", "-S", mono, "-B", host_build, *native_options,
                    f"-DAOT_TARGET_TRIPLE={triple}", f"-DAOT_OFFSETS_FILE={layout_header}", f"-DLLVM_PREFIX={llvm}",
                    f"-DCMAKE_C_COMPILER={args.cc.resolve(strict=True)}",
                    f"-DCMAKE_CXX_COMPILER={args.cxx.resolve(strict=True)}", "-DCMAKE_BUILD_TYPE=Release",
                    "-DGC_SUSPEND=preemptive", "-DENABLE_ICALL_SYMBOL_MAP=ON", "-DDISABLE_EVENTPIPE=ON",
                    "-DCLR_CMAKE_USE_SYSTEM_ZLIB=ON", "-DDISABLE_EMBEDDED_PDB=ON", "-DDISABLE_LOG_PROFILER_GZ=ON",
                    "-DDISABLE_ASSERT_MESSAGES=ON", "-DDISABLE_DEBUGGER_AGENT=ON", "-DDISABLE_LLDB=ON",
                    "-DDISABLE_SOCKETS=ON", "-DDISABLE_SIMD=ON", "-DENABLE_WEBCIL=ON",
                    f"-DPython_EXECUTABLE={sys.executable}"], cwd=work, env=native_env, check=True)
    subprocess.run(["cmake", "--build", host_build, "--parallel", str(args.jobs), "--target", "mono-sgen"],
                   cwd=work, env=native_env, check=True)

    stage = work / "release"
    stage.mkdir()
    binary = stage / "mono-aot-cross"
    shutil.copy2(host_build / "mono/mini/mono-sgen", binary)
    runpy.run_path(str(sdk / "install/install.py"))["require_host"](binary, args.host)
    shutil.copyfile(layout_header, stage / layout_header.name)
    receipt = {"triple": triple, "host": llvm_pin["host"], "mono_commit": pin["commit"],
               "modified_sources": changes, "llvm_pack_sha256": llvm_pin["sha256"],
               "sysroot_sha256": identity["closure_sha256"], "layout_sha256": digest(layout_header),
               "compiler_sha256": digest(binary)}
    if args.keep_debug_symbols:
        symbols = stage / "mono-aot-cross.dbg"
        shutil.copyfile(host_build / "mono/mini/mono-sgen.dbg", symbols)
        receipt["debug_symbols"] = {"file": symbols.name, "sha256": digest(symbols)}
    if args.host == "linux-armhf":
        receipt["required_glibc"] = required_armhf_glibc(binary, native_env["CLR_READELF"])
    (stage / "compiler.json").write_text(json.dumps(receipt, indent=2) + "\n", encoding="utf-8")
    stage.rename(args.output.resolve())


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--source-archive", type=Path, required=True)
    parser.add_argument("--cxx-sdk", type=Path, required=True)
    parser.add_argument("--host", choices=HOST_INPUTS,
                        help="Linux host on which the resulting Mono AOT compiler will run")
    parser.add_argument("--target", choices=("wasm32", "wasm64"), default="wasm64",
                        help="pointer ABI of the Mono guest (default: wasm64)")
    parser.add_argument("--keep-debug-symbols", action="store_true",
                        help="retain the separate ELF debugging file in the producer output")
    parser.add_argument("--llvm-binutils", type=Path,
                        help="directory with host LLVM object utilities and ld.lld for cross producers")
    parser.add_argument("--host-toolchain", type=Path, help="CMake toolchain file for a foreign Linux host")
    parser.add_argument("--llvm-sdk", type=Path, required=True)
    parser.add_argument("--extracted-llvm", type=Path)
    parser.add_argument("--cc", type=Path, required=True)
    parser.add_argument("--cxx", type=Path, required=True)
    parser.add_argument("--libclang", type=Path, required=True)
    parser.add_argument("--libclang-headers", type=Path, required=True)
    parser.add_argument("--jobs", type=int, default=1)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    if platform.system() != "Linux":
        parser.error("the Mono cross-compiler producer requires Linux")
    native_host = runpy.run_path(str(args.cxx_sdk.resolve(strict=True) / "install/install.py"))["current_host"]()
    args.host = args.host or native_host
    if args.host not in HOST_INPUTS:
        parser.error("select a Linux host with a pinned Mono LLVM development pack")
    if args.host != native_host and not args.host_toolchain:
        parser.error("--host-toolchain is required when producing a foreign host compiler")
    if args.jobs < 1 or args.output.exists():
        parser.error("provide a positive job count and an unused output directory")
    scratch = args.output.parent.resolve() / ".tmp"
    scratch.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(prefix="mono-cross-", dir=scratch) as directory:
        build(args, Path(directory))


if __name__ == "__main__":
    try:
        main()
    except (OSError, ValueError, subprocess.CalledProcessError) as error:
        sys.exit("Mono cross compiler build failed: " + str(error))
