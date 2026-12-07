#!/usr/bin/env python3
"""Compile a standard Pascal command through p2c and the SDK's C backend."""

import argparse
from itertools import product
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile


HERE = Path(__file__).resolve().parent
PREFIX = HERE.parent
INSTALLED = (PREFIX / "selection.json").is_file()
BUNDLED = PREFIX / "share/toolchains/pascal"
RUNTIME = (BUNDLED if INSTALLED else HERE) / "runtime"
ARCHIVE = "libpascaliso.a"


def flags(profile, optimize):
    result = ["-std=gnu17", "-O" + optimize, "-Wno-implicit-int", "-Wno-deprecated-non-prototype",
              "-I" + str(RUNTIME), "-I" + str(RUNTIME / "p2c")]
    if profile.exceptions == "noeh":
        result.append("-DFAKE_TRY=1")
    return result


def prefix_metadata(profile, sysroot, archive, digest):
    return dict(profile=profile.to_dict(), sdk_sysroot_sha256=digest(sysroot), archive_sha256=digest(archive),
                runtime_sources={name: digest(RUNTIME / name) for name in ("p2c/p2c.h", "p2clib.c")})


def library_path(root, profile):
    return root / "lib" / profile.triple / profile.flavor


def release_profiles():
    from guest_profile import CFAMILY_TARGETS, Profile

    for (abi, (_, adm)), threads, exceptions in product(CFAMILY_TARGETS.items(), (False, True), ("eh", "noeh")):
        for mte in (False, True) if adm >= 4 else (False,):
            yield Profile.for_target(abi, threads=threads, exceptions=exceptions, mte=mte)


def selected_profile(args):
    from guest_profile import CFAMILY_DEFAULT, Profile

    profile = Profile.for_target(args.target or CFAMILY_DEFAULT, threads=args.threads, mte=args.mte,
                                 exceptions="eh" if args.eh else "noeh")
    profile.memory64_enabled(args.memory64)
    return profile


def build_archives(sdk, destination, profiles):
    from compiler import compiler_environment, digest, make_command
    from portable_cc import prepare

    destination.parent.mkdir(parents=True, exist_ok=True)
    if destination.exists():
        raise ValueError("choose a fresh output prefix for the Pascal runtime archives")
    with tempfile.TemporaryDirectory(dir=destination.parent, prefix=".pascaliso-runtime-") as directory:
        work = Path(directory)
        staged = work / "ready"
        for profile in profiles:
            tools, sysroot = prepare(sdk, language="c", profile=profile)
            root = library_path(staged, profile)
            root.mkdir(parents=True)
            obj, archive = work / "p2clib.o", root / ARCHIVE
            command, _ = make_command(tools, (sysroot,), profile, "c", [*flags(profile, "2"), "-c"],
                                      sjlj=profile.exceptions == "eh")
            env = dict(compiler_environment(tools), TMPDIR=directory)
            subprocess.run([*command, RUNTIME / "p2clib.c", "-o", obj], env=env, check=True)
            subprocess.run([tools / "bin/llvm-ar", "rcsD", archive, obj], env=env, check=True)
            metadata = prefix_metadata(profile, sysroot, archive, digest)
            (root / "pascaliso-runtime.json").write_text(json.dumps(metadata, indent=2) + "\n")
            print(profile.identity, flush=True)
        staged.rename(destination)


def compile_command(args, sdk):
    from compiler import compiler_environment, digest, make_command
    from frontend import shared_memory_link_flags
    from imports import inspect
    from portable_cc import prepare

    profile = selected_profile(args)
    source, output = args.source.resolve(strict=True), args.output.resolve()
    if source.suffix.lower() not in (".p", ".pas") or output.suffix != ".wasm":
        raise ValueError("expected a Pascal program and a .wasm output")
    tools, sysroot = prepare(sdk, language="c", profile=profile)
    root = library_path(args.runtime_root.resolve(strict=True), profile)
    archive = root / ARCHIVE
    if json.loads((root / "pascaliso-runtime.json").read_bytes()) != prefix_metadata(profile, sysroot, archive, digest):
        raise ValueError("the Pascal runtime does not match the selected WASIp1 profile")
    opts = flags(profile, args.O) + shared_memory_link_flags(profile, args.shared_memory_pages, wasi_crt=True)
    if args.g:
        opts.append("-g")
    command, _ = make_command(tools, (sysroot,), profile, "c", opts, sjlj=args.eh)
    with tempfile.TemporaryDirectory(dir=output.parent, prefix=".pascaliso-") as scratch:
        work = Path(scratch)
        generated, guest = work / "command.c", work / "guest.wasm"
        config = work / "wros.p2crc"
        config.write_text(f"Target WROS-WASM{profile.address_bits}\nMainType int\nUseGets 0\n", encoding="ascii")
        # p2c interprets P2CRC as a replacement for the system configuration.
        translator_env = dict(os.environ, TMPDIR=scratch)
        translator_env.pop("P2CRC", None)
        env = dict(compiler_environment(tools), TMPDIR=scratch)
        subprocess.run([args.p2c.resolve(strict=True), "-H", args.p2c_home.resolve(strict=True),
                        "-a", "-c", config.name, "-o", generated.name, source],
                       cwd=work, env=translator_env, check=True)
        import shutil
        extra_c = []
        for root_cand in (PREFIX, sdk):
            u_dir = root_cand / "include/u2rosv2/universal/pascal"
            u_c = u_dir / "uwrosv2_imports.c"
            if u_dir.is_dir():
                for inc in sorted(u_dir.glob("*.inc")):
                    if not (work / inc.name).exists():
                        shutil.copyfile(inc, work / inc.name)
            if u_c.is_file():
                extra_c.append(u_c)
                break
        if args.platform and args.platform != "generic":
            for root_cand in (PREFIX, sdk):
                p_dir = root_cand / "include/u2rosv2/platform" / args.platform / "pascal"
                p_c = p_dir / "wros_platform_c.c"
                p_inc = root_cand / "include/u2rosv2/platform" / args.platform / "c"
                u_inc = root_cand / "include/u2rosv2/universal/c"
                if p_dir.is_dir():
                    for inc in sorted(p_dir.glob("*.inc")):
                        if not (work / inc.name).exists():
                            shutil.copyfile(inc, work / inc.name)
                if p_c.is_file():
                    extra_c.extend(["-I" + str(u_inc), "-I" + str(p_inc), p_c])
                    break
        subprocess.run([*command, "-ffunction-sections", "-Wl,--gc-sections", generated, *extra_c, archive, "-o", guest], cwd=work, env=env, check=True)
        memory = []
        inspect(guest.read_bytes(), memory_layouts=memory)
        if memory != [(profile.address_bits, profile.adm_bits, profile.mte, 16)]:
            raise ValueError("the linker did not emit the selected Pascal memory type")
        guest.replace(output)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--sdk", default=PREFIX.parent.parent / "c/binary" if INSTALLED else None, type=Path)
    parser.add_argument("-o", "--output", required=True, type=Path)
    parser.add_argument("--build-sysroots", action="store_true")
    parser.add_argument("source", nargs="?", type=Path)
    parser.add_argument("--p2c", type=Path, default=BUNDLED / "bin/p2c" if INSTALLED else None)
    parser.add_argument("--p2c-home", type=Path, default=BUNDLED / "home" if INSTALLED else None)
    parser.add_argument("--runtime-root", type=Path, default=PREFIX if INSTALLED else None)
    parser.add_argument("--target", metavar="wasmN[_admM]",
                        help="application ABI or a single runtime profile to build")
    parser.add_argument("--platform", default="generic")
    parser.add_argument("--eh", action=argparse.BooleanOptionalAction, default=True)
    parser.add_argument("--mte", action=argparse.BooleanOptionalAction)
    parser.add_argument("--memory64", action=argparse.BooleanOptionalAction)
    parser.add_argument("--threads", action=argparse.BooleanOptionalAction, default=False)
    parser.add_argument("--shared-memory-pages", type=int)
    parser.add_argument("-O", choices=list("0123sz"), default="2")
    parser.add_argument("-g", action="store_true")
    args = parser.parse_args()
    if args.sdk is None:
        parser.error("--sdk is required when running from the source tree")
    try:
        sdk = args.sdk.resolve(strict=True)
        sys.path.insert(0, str(sdk / "install"))
        if args.build_sysroots:
            profiles = (selected_profile(args),) if args.target else release_profiles()
            build_archives(sdk, args.output.resolve(), profiles)
        else:
            if not all((args.source, args.p2c, args.p2c_home, args.runtime_root)):
                parser.error("compilation requires a source, --p2c, --p2c-home and --runtime-root")
            compile_command(args, sdk)
    except (ValueError, OSError, KeyError, subprocess.CalledProcessError) as error:
        parser.exit(1, f"wrpascaliso: {error}\n")


if __name__ == "__main__":
    main()
