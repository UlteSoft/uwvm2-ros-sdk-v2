#!/usr/bin/env python3
"""Compile a MoonBit executable package to an SDK WASIp1 command."""

import argparse
import json
import os
from pathlib import Path
import shlex
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
SDK = HERE.parents[2] if HERE.parent.name == "compilers" else HERE.parent
RUNTIME = "libmoonbit.a"
RECORD = "moonbit-runtime.json"
RUNTIME_UNITS = ("runtime.c", "env.c", "utf.c", "backtrace.c")


def select_c_policy(sdk):
    """Use the policy shipped with the C compiler that supplies this sysroot."""
    policy = sdk / "install"
    if not (policy / "guest_profile.py").is_file():
        policy = HERE.parent / "cc/policy"
    sys.path.insert(0, str(policy))


def options(moon_home, optimization):
    return ["-std=gnu17", "-O" + optimization, "-I" + str(moon_home / "include"),
            "-fwrapv", "-fno-strict-aliasing", "-ffp-contract=off"]


def emit_c(moon_home, package, output_dir, debug):
    """Run the Moon compiler steps from the frozen native package plan."""
    binaries = moon_home / "bin"
    moon = binaries / "moon"
    moonc = binaries / "moonc"
    if any(not path.is_file() or not os.access(path, os.X_OK) for path in (moon, moonc)):
        raise ValueError("the MoonBit toolchain must contain executable moon and moonc")
    env = dict(os.environ, MOON_HOME=str(moon_home), MOONBIT_NEW_NATIVE="0", TMPDIR=str(output_dir))
    env["PATH"] = str(binaries) + os.pathsep + env.get("PATH", os.defpath)
    mode = "--debug" if debug else "--release"
    common = ["--target", "native", mode, "--frozen", "--target-dir", output_dir]
    # A dry run only prints the build graph. Obtain package metadata through
    # Moon's check command, which does not run a host C linker.
    subprocess.run([moon, "check", *common, "--no-mbti"], cwd=package, env=env, check=True)
    metadata = output_dir / "native" / mode.removeprefix("--") / "check/all_pkgs.json"
    result = subprocess.run([moon, "build", *common, "--dry-run", package],
                            cwd=package, env=env, text=True, stdout=subprocess.PIPE, check=True)
    generated = []
    for line in result.stdout.splitlines():
        if not line.startswith("moonc "):
            continue
        command = [item.replace("$MOON_HOME", str(moon_home)) for item in shlex.split(line)]
        if command[1] not in ("build-package", "link-core") or "-o" not in command:
            raise ValueError("unexpected Moon compiler command in the native package plan")
        target = (package / command[command.index("-o") + 1]).resolve()
        if not target.is_relative_to(output_dir) or target.suffix not in (".core", ".c"):
            raise ValueError("unexpected output of the Moon compiler")
        if "-all-pkgs" in command:
            if not metadata.is_file():
                raise ValueError("Moon check did not produce the requested package metadata")
            command[command.index("-all-pkgs") + 1] = str(metadata)
        target.parent.mkdir(parents=True, exist_ok=True)
        subprocess.run([moonc, *command[1:]], cwd=package, env=env, check=True)
        if target.suffix == ".c":
            generated.append(target)
    if len(generated) != 1:
        raise ValueError("select exactly one MoonBit executable package")
    return generated[0]


def runtime_archive(root, moon_home, profile, sysroot):
    library = root / "lib" / profile.triple / profile.flavor
    archive = library / RUNTIME
    record = json.loads((library / RECORD).read_bytes())
    if record != runtime_record(moon_home, profile, sysroot, archive):
        raise ValueError("MoonBit archive does not match the selected toolchain and sysroot")
    return archive


def runtime_record(moon_home, profile, sysroot, archive):
    from compiler import digest

    return {
        "profile": profile.to_dict(),
        "sysroot_sha256": digest(sysroot),
        "moonc_sha256": digest(moon_home / "bin/moonc"),
        "archive_sha256": digest(archive),
    }


def validate(data, profile, shared, platform="generic"):
    from imports import inspect

    layouts = []
    exports = {}
    imports = inspect(data, memory_layouts=layouts, defined_function_exports=exports)
    if layouts != [(profile.address_bits, profile.adm_bits, profile.mte, 16)] or exports.get("_start") != ([], []):
        raise ValueError("MoonBit output has the wrong primary memory or command entry")
    ext_mod = f"uwvm_ros_v2.platform_extension.{platform}.v1" if platform and platform != "generic" else None
    for entry in imports:
        namespace, name, kind = entry["module"], entry["name"], entry["kind"]
        if namespace == "wasi_snapshot_preview1" and kind == 0 and not name.startswith("sock_"):
            continue
        if namespace == "uwvm_ros_v2" and kind == 0:
            continue
        if ext_mod and namespace == ext_mod and kind == 0:
            continue
        if shared and (namespace, name, kind) == ("env", "memory", 2):
            continue
        if profile.threads and (namespace, name, kind) == ("wasi", "thread-spawn", 0):
            continue
        raise ValueError(f"unsupported MoonBit guest import {namespace}.{name}")


def build(args):
    sdk = args.sdk.resolve(strict=True)
    select_c_policy(sdk)
    from compiler import compiler_environment, make_command
    from frontend import owned_memory_link_flags, shared_memory_link_flags
    from guest_profile import CFAMILY_DEFAULT, Profile
    from portable_cc import prepare

    profile = Profile.for_target(args.target or CFAMILY_DEFAULT, threads=args.threads, mte=args.mte,
                                 exceptions="eh" if args.eh else "noeh")
    profile.memory64_enabled(args.memory64)
    moon_home = args.moon_home.resolve(strict=True)
    package = args.package.resolve(strict=True)
    output = args.output.resolve()
    if not package.is_dir() or output.suffix != ".wasm":
        raise ValueError("expected a MoonBit package directory and a .wasm output")
    tools, receipt = prepare(sdk, language="c", profile=profile)
    archive = runtime_archive(args.runtime_root.resolve(strict=True), moon_home, profile, receipt)
    flags = options(moon_home, args.O)
    flags += shared_memory_link_flags(profile, args.shared_memory_pages, wasi_crt=True)
    flags += owned_memory_link_flags(profile, args.max_memory_pages, args.shared_memory_pages, [], False)
    if args.g:
        flags.append("-g")
    command, _ = make_command(tools, (receipt,), profile, "c", flags, sjlj=False)
    with tempfile.TemporaryDirectory(dir=output.parent, prefix=".wrmoonbit-") as scratch:
        work = Path(scratch)
        import shutil
        pkg_stage = work / "pkg"
        shutil.copytree(package, pkg_stage)
        extra_c = []
        includes = []
        for root_cand in (SDK, sdk):
            u_mbt = root_cand / "include/u2rosv2/universal/moonbit/uwrosv2.mbt"
            u_c = root_cand / "include/u2rosv2/universal/moonbit/uwrosv2_imports.c"
            if u_mbt.is_file() and not (pkg_stage / "uwrosv2.mbt").exists():
                shutil.copyfile(u_mbt, pkg_stage / "uwrosv2.mbt")
                if u_c.is_file():
                    extra_c = [u_c]
            if args.platform and args.platform != "generic":
                p_dir = root_cand / "include/u2rosv2/platform" / args.platform / "moonbit"
                if p_dir.is_dir():
                    for p_mbt in sorted(p_dir.glob("*.mbt")):
                        if not (pkg_stage / p_mbt.name).exists():
                            shutil.copyfile(p_mbt, pkg_stage / p_mbt.name)
                    if args.platform == "robot_state":
                        state = root_cand / "platform/robot_state"
                        extra_c.extend([state / "session.c", state / "projection.c"])
                        break
                    p_c = p_dir / "wros_platform_imports.c"
                    if p_c.is_file() and p_c not in extra_c:
                        extra_c.append(p_c)
                        includes.extend(["-I" + str(root_cand / "include/u2rosv2/universal/c"),
                                         "-I" + str(p_dir.parent / "c")])
        source = emit_c(moon_home, pkg_stage, work / "out", args.g)
        stage = work / "module.wasm"
        env = dict(compiler_environment(tools), TMPDIR=str(work))
        subprocess.run([*command, *includes, "-ffunction-sections", "-Wl,--gc-sections", source, *extra_c, archive, "-o", stage], env=env, check=True)
        validate(stage.read_bytes(), profile, args.shared_memory_pages is not None, args.platform)
        stage.replace(output)


def main():
    parser = argparse.ArgumentParser(prog="wrmoonbit", description=__doc__)
    parser.add_argument("package", type=Path)
    parser.add_argument("-o", "--output", type=Path, required=True)
    selection = SDK / "selection.json"
    c_sdk = SDK
    if selection.is_file() and json.loads(selection.read_bytes())["language"] == "moonbit":
        c_sdk = SDK.parent.parent / "c/binary"
    parser.add_argument("--sdk", type=Path, default=c_sdk)
    parser.add_argument("--moon-home", type=Path, default=SDK / "share/toolchains/moonbit")
    parser.add_argument("--runtime-root", type=Path, default=SDK)
    parser.add_argument("--target", metavar="wasmN[_admM]", help="default: wasm64_adm16")
    parser.add_argument("--platform", default="generic")
    parser.add_argument("--mte", action=argparse.BooleanOptionalAction)
    parser.add_argument("--memory64", action=argparse.BooleanOptionalAction)
    parser.add_argument("--eh", action=argparse.BooleanOptionalAction, default=True)
    parser.add_argument("--threads", action=argparse.BooleanOptionalAction, default=False)
    parser.add_argument("--shared-memory-pages", type=int)
    parser.add_argument("--max-memory-pages", type=int)
    parser.add_argument("-O", choices=list("0123sz"), default="2")
    parser.add_argument("-g", action="store_true")
    try:
        build(parser.parse_args())
    except (ValueError, OSError, KeyError, subprocess.CalledProcessError) as error:
        parser.exit(1, f"wrmoonbit: {error}\n")


if __name__ == "__main__":
    main()
