#!/usr/bin/env python3
"""Build a profile-specific GNAT runtime archive from the Ada runtime sources."""

import argparse
import hashlib
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
# These GNAT ghost/specifier units have zero-byte object members in the
# official archive. Their ALI files still participate in binding.
DECLARATION_ONLY = {"a-nbnbig", "s-vaispe", "s-valspe", "s-vauspe"}
# GNAT records source and target-table times in ALI dependency entries.
SOURCE_DATE_EPOCH = 946684800


def checksum(path):
    with path.open("rb") as source:
        return hashlib.file_digest(source, "sha256").hexdigest()


def build(args):
    sdk = args.sdk.resolve(strict=True)
    sys.path[:0] = [str(sdk / "install"), str(args.frontend.resolve(strict=True))]
    from compiler import compiler_environment, make_command
    from guest_profile import Profile
    from portable_cc import prepare
    from wrada import target_table

    profile = Profile.for_target(args.target, threads=args.threads, mte=args.mte,
                                 exceptions="eh" if args.eh else "noeh")
    if profile.target not in ("wasm32", "wasm64", "wasm64_adm16"):
        raise ValueError("select a hosted WROS C sysroot")
    gnat = args.gnat.resolve(strict=True)
    prepare_ir = args.ir_preparer.resolve(strict=True)
    scoped_storage = args.scoped_storage.resolve(strict=True) if profile.mte else None
    backend, receipt = prepare(sdk, language="c", profile=profile)
    env = compiler_environment(backend)
    gnat_env = dict(env, PATH=str(gnat / "bin") + os.pathsep + env["PATH"])
    if (gnat.parent / "hostlib").is_dir():
        gnat_env["LD_LIBRARY_PATH"] = str(gnat.parent / "hostlib")
    args.output.mkdir(parents=True, exist_ok=True)
    destination = args.output.resolve() / profile.identity
    if destination.exists():
        raise ValueError("output profile already exists: " + str(destination))
    units = json.loads((HERE / "units.json").read_bytes())
    with tempfile.TemporaryDirectory(dir=destination.parent, prefix=profile.identity + "-") as temporary:
        work = Path(temporary)
        result = work / "sysroot"
        libs = result / "adalib"
        libs.mkdir(parents=True)
        sources = work / "adainclude"
        shutil.copytree(HERE / "adainclude", sources, copy_function=shutil.copyfile)
        for source in sources.iterdir():
            os.utime(source, (SOURCE_DATE_EPOCH, SOURCE_DATE_EPOCH))
        env.update(TMPDIR=str(work), TMP=str(work), TEMP=str(work))
        gnat_env.update(TMPDIR=str(work), TMP=str(work), TEMP=str(work))
        table = work / "wasip1.atp"
        table.write_text(target_table((gnat / "bin/target.atp").read_text(), profile.address_bits))
        os.utime(table, (SOURCE_DATE_EPOCH, SOURCE_DATE_EPOCH))
        shutil.copy2(table, result / table.name)
        ordinary_flags = ["-O2", "-ffunction-sections", "-fdata-sections", "-c"]
        clang, record = make_command(backend, (receipt,), profile, "c", ordinary_flags, sjlj=False)
        lower = [flag for flag in clang if flag != "-fsanitize=memtag"]
        lower += ["-Xclang", "-disable-llvm-passes", "-x", "ir"]
        objects = []
        for filename in units:
            source = sources / filename
            raw = work / (source.stem + ".ll")
            bitcode = work / (source.stem + ".bc")
            obj = work / (source.stem + ".o")
            subprocess.run([gnat / "bin/llvm-gcc", "-c", "-S", "-emit-llvm", "-O2", "-gnatpg",
                            "-gnatws", "-nostdinc", "-Iadainclude", "-gnateT=" + table.name,
                            f"--target=wasm{profile.address_bits}-unknown-wasi", source.relative_to(work), "-o", raw.name],
                           cwd=work, env=gnat_env, check=True)
            # Some GNAT builds expand -gnateT to an absolute path in an ALI
            # dependency. Its basename, timestamp and source checksum identify
            # the same target table in the user's installation.
            info = raw.with_suffix(".ali").read_bytes().replace(b"D " + os.fsencode(table) + b" ", b"D wasip1.atp ")
            if os.fsencode(work) in info:
                raise ValueError("nonrelocatable Ada binding information for " + filename)
            (libs / (source.stem + ".ali")).write_bytes(info)
            if source.stem in DECLARATION_ONLY and not raw.exists():
                continue
            intermediate = raw
            if scoped_storage:
                intermediate = work / (source.stem + ".scoped.bc")
                subprocess.run([scoped_storage, raw.name, intermediate.name], cwd=work, env=env, check=True)
            subprocess.run([prepare_ir, str(profile.address_bits), str(profile.adm_bits),
                            "--mte" if profile.mte else "--no-mte", profile.exceptions, intermediate.name, bitcode.name],
                           cwd=work, env=env, check=True)
            subprocess.run([*lower, bitcode.name, "-o", obj.name], cwd=work, env=env, check=True)
            objects.append(obj)
        c_sources = ["wasip1_io.c"]
        if scoped_storage:
            c_sources.append("scoped_storage.c")
        for name in c_sources:
            obj = work / Path(name).with_suffix(".o")
            shutil.copyfile(HERE / name, work / name)
            subprocess.run([*clang, name, "-o", obj.name], cwd=work, env=env, check=True)
            objects.append(obj)
        ar = backend / "bin/llvm-ar"
        library = libs / "libgnat.a"
        subprocess.run([ar, "rcsD", library, *objects], cwd=work, env=env, check=True)
        listed = subprocess.check_output([ar, "t", library], cwd=work, env=env, text=True).splitlines()
        if listed != [obj.name for obj in objects]:
            raise ValueError("incomplete GNAT static runtime")
        manifest = dict(profile=profile.to_dict(), archive="adalib/libgnat.a", sha256=checksum(library),
                        compiler_sha256=record["compiler_sha256"], c_sysroot_sha256=record["closure_sha256"],
                        gnat_sha256=checksum(gnat / "bin/llvm-gnat1"), ir_preparer_sha256=checksum(prepare_ir),
                        source_hashes={p.name: checksum(p) for p in sorted(sources.iterdir())},
                        binding_files={f.name: checksum(f) for f in sorted(libs.glob("*.ali"))},
                        target_table_sha256=checksum(table), source_date_epoch=SOURCE_DATE_EPOCH,
                        scoped_storage_sha256=checksum(scoped_storage) if scoped_storage else None,
                        c_sources={name: checksum(HERE / name) for name in c_sources}, members=listed)
        (result / "runtime.json").write_text(json.dumps(manifest, indent=2) + "\n")
        os.rename(result, destination)
    print(profile.identity, manifest["sha256"], len(listed), flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--sdk", type=Path, required=True, help="installed WROS C compiler prefix")
    parser.add_argument("--gnat", type=Path, required=True, help="official GNAT producer directory")
    parser.add_argument("--ir-preparer", type=Path, required=True)
    parser.add_argument("--scoped-storage", type=Path, required=True,
                        help="WROS GNAT variable-size storage lowering for WasmMTE profiles")
    parser.add_argument("--frontend", type=Path, default=HERE.parents[1] / "compilers/ada")
    parser.add_argument("--target", default="wasm64_adm16")
    parser.add_argument("--threads", action=argparse.BooleanOptionalAction, default=False)
    parser.add_argument("--eh", action=argparse.BooleanOptionalAction, default=True)
    parser.add_argument("--mte", action=argparse.BooleanOptionalAction)
    parser.add_argument("--output", type=Path, required=True)
    build(parser.parse_args())


if __name__ == "__main__":
    main()
