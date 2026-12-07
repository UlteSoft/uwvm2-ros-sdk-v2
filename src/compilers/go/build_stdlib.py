"""Build reusable standard Go package archives for a WROS guest profile."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
import tarfile
import tempfile

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "cc/policy"))
from guest_profile import Profile


def digest(path):
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def package(archives, destination, suffix):
    """Package only Go link archives, with fixed member names and modes."""
    profile = json.loads((archives / "profile.json").read_bytes())
    output = destination / ("go-sysroot" + suffix + ".tar.xz")
    with tempfile.NamedTemporaryFile(dir=destination, prefix=".go-sysroot-", delete=False) as temporary:
        staged = Path(temporary.name)
    try:
        with tarfile.open(staged, "w:xz", format=tarfile.USTAR_FORMAT, preset=3) as tar:
            for name, expected in profile["archives"].items():
                source = archives / name
                if digest(source) != expected:
                    raise ValueError("staged Go archive has changed: " + name)
                with source.open("rb") as stream:
                    member = tarfile.TarInfo(archives.name + "/" + name)
                    member.size = source.stat().st_size
                    member.mode = 0o644
                    tar.addfile(member, stream)
            with (archives / "profile.json").open("rb") as stream:
                member = tarfile.TarInfo(archives.name + "/profile.json")
                member.size = (archives / "profile.json").stat().st_size
                member.mode = 0o644
                tar.addfile(member, stream)
        staged.chmod(0o644)
        receipt = dict(profile, compressed_sha256=digest(staged), compressed_bytes=staged.stat().st_size)
        manifest = destination / ("go-sysroot" + suffix + ".json")
        with tempfile.NamedTemporaryFile(dir=destination, prefix=".go-contents-", delete=False) as stream:
            pending = Path(stream.name)
            stream.write((json.dumps(receipt, indent=2) + "\n").encode())
        try:
            pending.chmod(0o644)
            staged.replace(output)
            pending.replace(manifest)
        finally:
            pending.unlink(missing_ok=True)
    finally:
        staged.unlink(missing_ok=True)


def build(goroot, work, lib, profile, jobs, *, packed=False, simd128=False, bulk_memory=True):
    """Stage all packages before making the profile available to a linker."""
    features = ["satconv", "signext"]
    if profile.address_bits == 64:
        features.append("memory64")
    if profile.adm_bits:
        features.append(f"adm{profile.adm_bits}")
    if profile.mte:
        features.append("memtag")
    if simd128:
        features.append("simd128")
    if not bulk_memory:
        features.append("nobulk")
    tags = ["u2ros"]
    if profile.exceptions == "eh":
        tags.append("u2ros_eh")
    suffix = ("-simd" if simd128 else "") + ("-no-bulk" if not bulk_memory else "")
    destination = lib / profile.triple / profile.flavor / ("go" + suffix)
    destination.parent.mkdir(parents=True, exist_ok=True)
    published = destination.parent / ("go-sysroot" + suffix + ".tar.xz") if packed else destination
    if published.exists():
        raise FileExistsError(published)
    with tempfile.TemporaryDirectory(dir=work, prefix="stdlib-") as directory:
        staging = Path(directory)
        packages = staging / destination.name
        env = dict(os.environ, GOOS="wasip1", GOARCH="wasm", GOROOT=str(goroot), CGO_ENABLED="0",
                   GOWASM=",".join(features), GODEBUG="installgoroot=all", GOENV="off",
                   GOWORK="off", GOFLAGS="", GOTOOLCHAIN="local", GOPROXY="off", GOSUMDB="off",
                   GOCACHE=str(staging / "cache"), GOMODCACHE=str(staging / "modules"),
                   GOTMPDIR=str(staging), TMPDIR=str(staging))
        subprocess.run([goroot / "bin/go", "install", "-p", str(jobs), "-trimpath", "-buildvcs=false",
                        "-pkgdir", packages, "-tags", ",".join(tags), "std"],
                       check=True, env=env, cwd=staging)
        if not (packages / "runtime.a").is_file() or not (packages / "fmt.a").is_file():
            raise ValueError("Go did not install its standard package archives")
        result = {}
        for path in sorted(packages.rglob("*.a")):
            result[path.relative_to(packages).as_posix()] = digest(path)
        receipt = {"guest_profile": profile.to_dict(),
                   "codegen": {"simd128": simd128, "bulk_memory": bulk_memory}, "archives": result}
        (packages / "profile.json").write_text(json.dumps(receipt, indent=2) + "\n")
        if packed:
            package(packages, destination.parent, suffix)
        else:
            packages.rename(destination)
    return len(result)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--goroot", required=True, type=Path)
    parser.add_argument("--work", required=True, type=Path)
    parser.add_argument("--lib", required=True, type=Path)
    parser.add_argument("--target", required=True)
    parser.add_argument("--eh", action=argparse.BooleanOptionalAction, default=True)
    parser.add_argument("--mte", action=argparse.BooleanOptionalAction)
    parser.add_argument("--simd128", action=argparse.BooleanOptionalAction, default=False)
    parser.add_argument("--bulk-memory", action=argparse.BooleanOptionalAction, default=True)
    parser.add_argument("--jobs", type=int, default=2)
    parser.add_argument("--pack", action="store_true", help="emit a deterministic tar.xz and its digest manifest")
    args = parser.parse_args()
    if args.jobs < 1:
        parser.error("--jobs must be positive")
    args.work.mkdir(parents=True, exist_ok=True)
    try:
        profile = Profile.for_target(args.target, mte=args.mte, exceptions="eh" if args.eh else "noeh")
        print(build(args.goroot.resolve(), args.work.resolve(), args.lib.resolve(), profile, args.jobs,
                    packed=args.pack, simd128=args.simd128, bulk_memory=args.bulk_memory), flush=True)
    except (OSError, ValueError, subprocess.CalledProcessError) as error:
        parser.exit(1, f"{parser.prog}: {error}\n")


if __name__ == "__main__":
    main()
