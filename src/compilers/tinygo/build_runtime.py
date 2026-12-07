"""Produce TinyGo's target-specific Wasm runtime archive alongside the WASIp1 libraries."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "cc/policy"))
from guest_profile import CFAMILY_TARGETS, Profile, RUNTIME_ISA_FLAGS


def build(profile, clang, ar, lib, work):
    """Compile the stack accessor and the lifecycle helpers required by this profile."""
    destination = lib / profile.triple / profile.flavor / "libtinygo_runtime.a"
    destination.parent.mkdir(parents=True, exist_ok=True)
    flags = ["--no-default-config", "--target=" + profile.triple, *profile.llvm_feature_flags(),
             *RUNTIME_ISA_FLAGS, "-O2", "-ffreestanding", "-fno-builtin", "-nostdinc",
             "-fsanitize=memorytag" if profile.mte else "-fno-sanitize=memtag"]
    if profile.exceptions == "eh":
        flags.extend(("-fwasm-exceptions", "-mexception-handling", "-mllvm", "-wasm-use-legacy-eh=false"))
    else:
        flags.extend(("-fno-exceptions", "-mno-exception-handling"))
    sources = [HERE / "upstream/src/runtime/asm_tinygowasm.S"]
    if profile.exceptions == "eh":
        sources.append(HERE / "runtime/panic.S")
    if profile.mte:
        sources.append(HERE / "runtime/gc.c")
    with tempfile.TemporaryDirectory(dir=work) as temporary:
        scratch = Path(temporary)
        objects = []
        for source in sources:
            obj = scratch / (source.stem + ".o")
            subprocess.run([clang, *flags, "-c", source, "-o", obj], check=True)
            objects.append(obj)
        # Publish complete archives only. llvm-ar's D modifier fixes member timestamps.
        with tempfile.NamedTemporaryFile(dir=destination.parent, delete=False) as staged:
            archive = Path(staged.name)
        try:
            archive.write_bytes(b"!<arch>\n")
            subprocess.run([ar, "rcsD", archive, *objects], check=True)
            archive.chmod(0o644)
            os.replace(archive, destination)
        finally:
            archive.unlink(missing_ok=True)
    return {"path": str(destination.relative_to(lib)), "guest_profile": profile.to_dict(),
            "sha256": hashlib.sha256(destination.read_bytes()).hexdigest(),
            "members": [obj.name for obj in objects]}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--clang", type=Path, required=True)
    parser.add_argument("--llvm-ar", type=Path, required=True)
    parser.add_argument("--lib", type=Path, required=True, help="destination for the guest library tree")
    parser.add_argument("--work", type=Path, required=True, help="project-disk staging directory")
    parser.add_argument("--target", help="build one memory ABI instead of the complete release matrix")
    for feature in ("threads", "eh", "mte"):
        parser.add_argument("--" + feature, action=argparse.BooleanOptionalAction)
    args = parser.parse_args()
    args.work.mkdir(parents=True, exist_ok=True)
    builds = []
    if args.target is None:
        if any(getattr(args, feature) is not None for feature in ("threads", "eh", "mte")):
            parser.error("explicit feature switches require --target")
        profiles = [Profile.for_target(target, threads=threads, mte=mte, exceptions=eh)
                    for target in CFAMILY_TARGETS for threads in (False, True) for eh in ("noeh", "eh")
                    for mte in ((False, True) if target == "wasm64_adm16" else (False,))]
    else:
        try:
            profiles = [Profile.for_target(args.target, threads=bool(args.threads), mte=args.mte,
                                           exceptions="noeh" if args.eh is False else "eh")]
        except ValueError as error:
            parser.error(str(error))
    for profile in profiles:
        builds.append(build(profile, args.clang.resolve(), args.llvm_ar.resolve(),
                            args.lib.resolve(), args.work.resolve()))
    print(json.dumps(builds, indent=2))


if __name__ == "__main__":
    main()
