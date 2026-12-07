"""Build QuickJS with the selected WROS C sysroot for a guest ABI."""
import argparse
from concurrent.futures import ThreadPoolExecutor
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
UNITS = ("quickjs", "libregexp", "libunicode", "cutils", "dtoa")


def digest(path):
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def verify_sources():
    """Verify the whole selected interpreter against the recorded release adaptation."""
    directory = HERE / "quickjs"
    manifest = json.loads((directory / "official-source.json").read_bytes())
    files = {p.name for p in directory.iterdir() if p.is_file() and p.name != "official-source.json"}
    if files != manifest["files"].keys():
        raise ValueError("QuickJS source inventory differs from its release")
    for name, hashes in manifest["files"].items():
        if digest(directory / name) != hashes["sdk_sha256"]:
            raise ValueError(f"QuickJS source differs from the release adaptation: {name}")
    return manifest


def build(sdk, output, target, threads, eh, mte, jobs):
    """Write a deterministic archive of profile-specific QuickJS Wasm objects."""
    sys.path.insert(0, str(sdk / "install"))
    from artifacts import archive_members, check_object, seal_object
    from compiler import compiler_environment, make_command
    from guest_profile import CFAMILY_DEFAULT, Profile, RUNTIME_ISA_FLAGS
    from portable_cc import prepare

    lock = verify_sources()
    profile = Profile.for_target(target or CFAMILY_DEFAULT, threads=threads,
                                 exceptions="eh" if eh else "noeh", mte=mte)
    tools, sysroot = prepare(sdk, language="c", profile=profile)
    compiler, record = make_command(tools, [sysroot], profile, "c", ["-c"], verify=True)
    source = HERE / "quickjs"
    output.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=output) as temp:
        work = Path(temp)
        env = dict(compiler_environment(tools), TMPDIR=str(work), SOURCE_DATE_EPOCH="0")
        flags = ["-O2", "-g0", "-std=gnu11", "-D_GNU_SOURCE", '-DCONFIG_VERSION="2026-06-04"',
                 "-ffunction-sections", "-fdata-sections", "-fno-optimize-sibling-calls",
                 "-mno-tail-call", "-Wno-unused-command-line-argument", *RUNTIME_ISA_FLAGS,
                 f"-ffile-prefix-map={source}=/wros/quickjs"]

        def compile_object(unit):
            obj = work / (unit + ".o")
            subprocess.run([*compiler, *flags, source / (unit + ".c"), "-o", obj],
                           env=env, cwd=work, check=True)
            data = seal_object(obj.read_bytes(), profile.to_dict(), record["compiler_sha256"],
                               record["closure_sha256"], disabled=("bulk_memory_opt", "simd128"))
            obj.write_bytes(data)
            return obj

        with ThreadPoolExecutor(max_workers=jobs) as pool:
            objects = list(pool.map(compile_object, UNITS))
        archive = work / "libquickjs.a"
        subprocess.run([tools / "bin/llvm-ar", "--format=gnu", "rcsD", archive, *objects],
                       env=env, cwd=work, check=True)
        members = archive_members(archive.read_bytes())
        if len(members) != len(objects):
            raise ValueError("QuickJS archive lacks interpreter objects")
        for member in members:
            check_object(member, profile.to_dict(), record["compiler_sha256"], record["closure_sha256"])
        receipt = {"profile": profile.to_dict(), "archive_sha256": digest(archive),
                   "compiler_sha256": record["compiler_sha256"], "sysroot_sha256": record["closure_sha256"],
                   "upstream_archive_sha256": lock["archive_sha256"],
                   "source_lock_sha256": digest(source / "official-source.json"),
                   "build_recipe_sha256": digest(Path(__file__)),
                   "objects": {o.name: digest(o) for o in objects}}
        (work / "release.json").write_text(json.dumps(receipt, indent=2) + "\n")
        os.replace(archive, output / archive.name)
        os.replace(work / "release.json", output / "release.json")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--cc-sdk", type=Path, required=True)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--target")
    parser.add_argument("--threads", action=argparse.BooleanOptionalAction, default=False)
    parser.add_argument("--eh", action=argparse.BooleanOptionalAction, default=True)
    parser.add_argument("--mte", action=argparse.BooleanOptionalAction, default=None)
    parser.add_argument("--jobs", type=int, default=2)
    args = parser.parse_args()
    if args.jobs < 1:
        parser.error("--jobs must be positive")
    build(args.cc_sdk.resolve(), args.output.resolve(), args.target, args.threads, args.eh, args.mte, args.jobs)
