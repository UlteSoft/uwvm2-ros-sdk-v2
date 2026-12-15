#!/usr/bin/env python3
"""Build Ada units and bound WASIp1 programs with GNAT LLVM and the WROS backend."""

import argparse
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile


def target_table(original, width):
    """Select the integer and address model used during Ada semantic analysis."""
    fields = {"Bits_Per_Word", "Long_Size", "Pointer_Size"}
    updated = []
    for line in original.splitlines():
        words = line.split()
        if words and words[0] in fields:
            if len(words) != 2 or words[1] != "32":
                raise ValueError("unexpected AdaWebPack target field: " + line)
            fields.remove(words[0])
            line = line[:-2] + str(width)
        updated.append(line)
    if fields or width not in (32, 64):
        raise ValueError("incomplete AdaWebPack target data model")
    return "\n".join(updated) + "\n"


def permits_external_main(ali):
    """Check GNAT's Pure spec and its per-unit no-elaboration-code records."""
    units = [line.split() for line in ali.read_text().splitlines() if line.startswith("U ")]
    return (bool(units) and all("NE" in row[4:] for row in units)
            and any(row[1].endswith("%s") and "PU" in row[4:] for row in units))


def build(args):
    sdk = args.sdk.resolve(strict=True)
    sys.path.insert(0, str(sdk / "install"))
    from compiler import compiler_environment, digest, make_command, select_closure
    from frontend import shared_memory_link_flags
    from guest_profile import Profile
    from portable_cc import prepare

    profile = Profile.for_target(args.target.replace("-adm", "_adm"), threads=args.threads,
                                 mte=args.mte, exceptions="eh" if args.eh else "noeh")
    profile.memory64_enabled(args.memory64)
    if args.compile_only and (len(args.sources) != 1 or args.shared_memory_pages is not None):
        raise ValueError("-c takes one Ada unit and no command-link options")
    if args.export and not args.reactor:
        raise ValueError("--export requires --reactor")
    if args.reactor and (not args.export or args.shared_memory_pages is not None or args.threads):
        raise ValueError("a freestanding Ada reactor requires explicit exports and private memory")
    if any(not re.fullmatch(r"[A-Za-z_][A-Za-z_0-9]*", symbol) for symbol in args.export):
        raise ValueError("invalid C export name")
    if (args.c_main or args.main) and args.threads != (args.shared_memory_pages is not None):
        raise ValueError("a threaded WASIp1 command requires --threads and --shared-memory-pages")
    toolchain = args.gnat.resolve(strict=True)
    prepare_ir = args.ir_preparer.resolve(strict=True)
    sources = [source.resolve(strict=True) for source in args.sources]
    ada_main = args.main.resolve(strict=True) if args.main else None
    if ada_main:
        if ada_main.suffix.lower() != ".adb":
            raise ValueError("--main expects an Ada subprogram body")
        sources = list(dict.fromkeys([*sources, ada_main]))
    if not sources:
        raise ValueError("supply at least one Ada compilation unit")
    includes = [path.resolve(strict=True) for path in args.include_dir]
    if any(source.suffix.lower() not in (".ads", ".adb") for source in sources):
        raise ValueError("expected an Ada package specification or body")
    if not all(path.is_dir() for path in includes):
        raise ValueError("an Ada source search path is not a directory")
    main = args.c_main.resolve(strict=True) if args.c_main else None
    if main is not None and main.suffix.lower() != ".c":
        raise ValueError("--c-main expects a C translation unit")
    output = args.output.absolute()
    if output.resolve() in (*sources, main):
        raise ValueError("output would overwrite a source file")
    # Object and reactor builds can choose any ADM geometry. Their output does
    # not link a C sysroot, so the plain ABI supplies the compiler resources.
    standalone = args.compile_only or args.reactor
    resources = Profile(profile.address_bits, exceptions=profile.exceptions, mte=False) if standalone else profile
    backend, receipt = prepare(sdk, language="c", profile=resources)
    ada_lib = args.ada_lib.resolve(strict=True) / resources.identity
    details = json.loads((ada_lib / "runtime.json").read_bytes())
    if details["profile"] != resources.to_dict():
        raise ValueError("installed GNAT runtime profile mismatch")
    library = ada_lib / "adalib/libgnat.a"
    if not standalone and digest(library) != details["sha256"]:
        raise ValueError("installed GNAT runtime archive differs from its receipt")
    debug = ["-g"] if args.debug else []
    optimization = "-O" + args.optimize
    installed_root = Path(__file__).resolve().parents[1]
    extra_ada_specs = []
    extra_c_units = []
    if not standalone:
        for root_cand in (installed_root, sdk):
            u_ada = root_cand / "include/u2rosv2/universal/ada"
            if u_ada.is_dir():
                includes.append(u_ada)
                if (u_ada / "uwrosv2.ads").is_file():
                    extra_ada_specs.append(u_ada / "uwrosv2.ads")
                if (u_ada / "uwrosv2_imports.c").is_file():
                    extra_c_units.append(str(u_ada / "uwrosv2_imports.c"))
                break
        if args.platform and args.platform != "generic":
            for root_cand in (installed_root, sdk):
                p_ada = root_cand / "include/u2rosv2/platform" / args.platform / "ada"
                p_c_inc = root_cand / "include/u2rosv2/platform" / args.platform / "c"
                if p_ada.is_dir():
                    includes.append(p_ada)
                    if args.platform == "robot_state":
                        state = root_cand / "platform/robot_state"
                        extra_ada_specs.append(p_ada / "wros_guest.ads")
                        extra_c_units.extend([str(state / "session.c"), str(state / "projection.c")])
                        break
                    for ads_file in sorted(p_ada.glob("*.ads"), key=lambda q: (0 if q.stem == "wros_platform" else 1 if q.stem == "wros_robot" else 2, str(q))):
                        extra_ada_specs.append(ads_file)
                    if (p_ada / "wros_platform_c.c").is_file():
                        u_c_inc = root_cand / "include/u2rosv2/universal/c"
                        extra_c_units.extend(["-I" + str(u_c_inc), "-I" + str(p_c_inc), str(p_ada / "wros_platform_c.c")])
                    break
    source_dirs = list(dict.fromkeys([*(p.parent for p in sources), *includes]))
    target_command = None
    if standalone:
        clang = backend / "bin/clang"
        _, _, _, headers, builtins = select_closure([receipt], resources, digest(clang), backend)
        target_command = [str(clang), "--no-default-config", "--target=" + profile.triple,
                          "--sysroot=" + str(headers), "-resource-dir=" + str(builtins),
                          "-fuse-ld=" + str(backend / "bin/wasm-ld"), *profile.llvm_feature_flags(),
                          "-fsanitize=memtag" if profile.mte else "-fno-sanitize=memtag"]
        if profile.exceptions == "eh":
            target_command += ["-fwasm-exceptions", "-mllvm", "-wasm-use-legacy-eh=false"]

    def command(arguments):
        if target_command is not None:
            return [*target_command, *arguments]
        return make_command(backend, (receipt,), profile, "c", arguments, sjlj=False)[0]

    scratch_root = Path(os.environ.get("TMPDIR", output.parent / ".tmp"))
    scratch_root.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(prefix="wrada-", dir=scratch_root) as scratch:
        work = Path(scratch)
        env = dict(compiler_environment(backend), TMPDIR=scratch, TEMP=scratch, TMP=scratch)
        gnat_env = dict(env, PATH=str(toolchain / "bin") + os.pathsep + env["PATH"])
        hostlib = toolchain.parent / "hostlib"
        if hostlib.is_dir():
            gnat_env["LD_LIBRARY_PATH"] = str(hostlib)
        table = ada_lib / "wasip1.atp"
        if digest(table) != details["target_table_sha256"]:
            raise ValueError("installed GNAT target table differs from its receipt")
        rts = work / "rts"
        rts.mkdir()
        (rts / "adainclude").symlink_to(args.ada_include.resolve(strict=True), target_is_directory=True)
        binding = args.ada_lib / "binding" / f"wasm{resources.address_bits}"
        (rts / "adalib").symlink_to(binding.resolve(strict=True), target_is_directory=True)
        objects, infos = [], []
        stems = set()

        def compile_unit(source, *, generated=False):
            stem = source.stem.lower()
            if stem in stems:
                raise ValueError("duplicate Ada compilation unit: " + source.name)
            stems.add(stem)
            raw = work / (stem + ".ll")
            prepared = work / (stem + ".bc")
            obj = work / (stem + ".o")
            subprocess.run([toolchain / "bin/llvm-gcc", "-c", "-S", "-emit-llvm", "-gnat2022", optimization,
                            *debug, *(["-gnatpg", "-gnatws"] if source.name == "i-c.ads" else []),
                            "-gnateT=" + str(table), "--RTS=" + str(rts),
                            f"--target=wasm{profile.address_bits}-unknown-wasi",
                            *["-I" + str(path) for path in source_dirs], source.name if generated else source, "-o", raw.name],
                           cwd=work, env=gnat_env, check=True)
            ali = raw.with_suffix(".ali")
            if not ali.is_file():
                raise ValueError("GNAT produced no binding information for " + source.name)
            if not generated:
                infos.append(ali)
            if args.reactor and not permits_external_main(ali):
                raise ValueError(f"{source.name} requires Ada elaboration in a hosted command")
            if not raw.is_file():
                if args.compile_only:
                    raise ValueError("GNAT generated a declaration-only unit without an object file")
                return
            intermediate = raw
            if profile.mte:
                intermediate = work / (stem + ".scoped.bc")
                subprocess.run([args.scoped_storage.resolve(strict=True), raw, intermediate], env=env, check=True)
            subprocess.run([prepare_ir, str(profile.address_bits), str(profile.adm_bits),
                            "--mte" if profile.mte else "--no-mte", profile.exceptions, intermediate, prepared],
                           env=env, check=True)
            flags = command([optimization, "-Xclang", "-disable-llvm-passes", *debug,
                             "-c", "-x", "ir", str(prepared), "-o", str(obj)])
            # The IR preparer has already selected the functions and globals to instrument.
            subprocess.run([flag for flag in flags if flag != "-fsanitize=memtag"], env=env, check=True)
            objects.append(obj)
        # Compile the pure C scalar spec against this target's address width.
        # Existing GNAT runtime bundles do not contain its binder information.
        if not args.compile_only and not (binding / "i-c.ali").is_file():
            compile_unit(args.ada_include.resolve(strict=True) / "i-c.ads")
        bodies = {p.with_suffix(".ads") for p in sources if p.suffix.lower() == ".adb"}
        for spec in extra_ada_specs:
            if spec.stem.lower() not in {s.stem.lower() for s in sources}:
                compile_unit(spec)
        for source in sources:
            if source not in bodies:
                compile_unit(source)
        if args.compile_only:
            if args.ali:
                if args.ali.resolve() in (*sources, output.resolve()):
                    raise ValueError("the Ada Library Information file needs its own output path")
                shutil.copyfile(infos[0], args.ali)
            os.replace(objects[0], output)
        elif args.reactor:
            staged = work / "reactor.wasm"
            subprocess.run(command(["-nostdlib", "-Wl,--no-entry", *map(str, objects),
                                    *["-Wl,--export=" + name for name in args.export],
                                    "-o", str(staged)]), env=env, check=True)
            os.replace(staged, output)
        else:
            staged = work / "application.wasm"
            shared = shared_memory_link_flags(profile, args.shared_memory_pages, wasi_crt=True)
            binder = work / "b~wros.adb"
            if ada_main:
                bind = ["-Mwros_gnat_wasip1_entry", ada_main.stem.lower() + ".ali"]
                glue = "extern void wros_gnat_wasip1_entry(void);\nint main(void) { wros_gnat_wasip1_entry(); return 0; }\n"
            else:
                bind = ["-n", *map(str, infos)]
                glue = ("extern void adainit(void), adafinal(void);\n"
                        "__attribute__((constructor(101))) static void initialize(void) { adainit(); }\n"
                        "__attribute__((destructor(101))) static void finalize(void) { adafinal(); }\n")
            subprocess.run([toolchain / "bin/llvm-gnatbind", "--RTS=" + str(rts), "-x", "-o", binder.name, *bind],
                           cwd=work, env=gnat_env, check=True)
            compile_unit(binder, generated=True)
            startup = work / "ada_start.c"
            startup.write_text(glue)
            entry = [str(main)] if main else []
            subprocess.run(command([optimization, "-ffunction-sections", "-Wl,--gc-sections", *debug, *entry, *extra_c_units, str(startup), *map(str, objects), str(library), *shared,
                                    "-o", str(staged)]), env=env, check=True)
            os.replace(staged, output)


def main():
    installed = Path(__file__).resolve().parents[1]
    tools = installed / "share/toolchains/ada"
    parser = argparse.ArgumentParser(prog="wrada", description=__doc__)
    parser.add_argument("--sdk", type=Path, default=installed.parent.parent / "c/binary")
    parser.add_argument("--gnat", type=Path, default=tools / "adawebpack")
    parser.add_argument("--ir-preparer", type=Path, default=tools / "bin/wros-d-prepare-ir")
    parser.add_argument("--scoped-storage", type=Path, default=tools / "bin/wros-ada-scoped-storage")
    parser.add_argument("--ada-include", type=Path, default=installed / "include/sysroot/ada")
    parser.add_argument("--ada-lib", type=Path, default=installed / "lib/ada")
    parser.add_argument("--target", default="wasm64_adm16")
    parser.add_argument("--platform", default="generic")
    parser.add_argument("--mte", action=argparse.BooleanOptionalAction)
    parser.add_argument("--memory64", action=argparse.BooleanOptionalAction)
    parser.add_argument("--threads", action=argparse.BooleanOptionalAction, default=False)
    parser.add_argument("--eh", action=argparse.BooleanOptionalAction, default=True)
    parser.add_argument("--shared-memory-pages", type=int)
    parser.add_argument("-I", dest="include_dir", type=Path, action="append", default=[])
    mode = parser.add_mutually_exclusive_group(required=True)
    mode.add_argument("-c", dest="compile_only", action="store_true")
    mode.add_argument("--reactor", action="store_true", help="link pure Ada packages without a runtime entry point")
    mode.add_argument("--c-main", type=Path, help="bind Ada units before a WASIp1 C command starts")
    mode.add_argument("--main", type=Path, help="bind an Ada main and build its WASIp1 command")
    parser.add_argument("--export", action="append", default=[], help="name of a function exported by --reactor")
    parser.add_argument("--ali", type=Path, help="save the unit's GNAT library information alongside -c")
    parser.add_argument("-g", dest="debug", action="store_true")
    parser.add_argument("-O", dest="optimize", choices=("0", "1", "2", "3", "s"), default="2")
    parser.add_argument("-o", dest="output", type=Path, required=True)
    parser.add_argument("sources", type=Path, nargs="*")
    args = parser.parse_args()
    if args.ali and not args.compile_only:
        parser.error("--ali requires -c")
    try:
        build(args)
    except (ImportError, KeyError, OSError, ValueError, subprocess.CalledProcessError) as error:
        parser.exit(1, f"wrada: {error}\n")


if __name__ == "__main__":
    main()
