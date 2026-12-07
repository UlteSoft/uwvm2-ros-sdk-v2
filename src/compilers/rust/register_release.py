"""Register the native Rust package descriptor produced by rebuild.py in a release checkout."""
import argparse
import fcntl
import json
import os
from pathlib import Path
import shutil
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(Path(__file__).resolve().parent))
sys.path.insert(0, str(ROOT / "install"))
from hosts import HOSTS
from install import digest, native_packages, unpack_executable


def register(source):
    source = source.resolve(strict=True)
    descriptor = json.loads((source / "rust-packages.json").read_bytes())
    host = descriptor.get("host", "linux-x86_64")
    if host not in HOSTS:
        raise ValueError("unsupported native Rust package host")
    directory = ROOT / "bin/packages" / host
    catalog = directory / "manifest.json"
    directory = directory / "wrrs"
    directory.mkdir(exist_ok=True)
    scratch = ROOT / ".tmp/rust-register"
    scratch.mkdir(exist_ok=True, parents=True)
    with (scratch / "lock").open("a") as lock, tempfile.TemporaryDirectory(dir=scratch) as work:
        fcntl.flock(lock, fcntl.LOCK_EX)
        manifest = json.loads(catalog.read_bytes())
        if manifest["host"] != host:
            raise ValueError("Rust descriptor and host catalog identify different platforms")
        packages, artifacts = descriptor["packages"], descriptor["artifacts"]
        if (set(packages) != set(artifacts) or artifacts.get("wrrs") != ["bin/wrrs", "bin/rustc"]
                or any(key != "wrrs" and not key.startswith("wrrs-") for key in packages)):
            raise ValueError("expected a complete native wrrs package descriptor")
        scripts = "src/compilers/rust"
        licenses = {f"{scripts}/upstream/{name}": f"share/licenses/rust/{name}" for name in (
            "COPYRIGHT", "LICENSE-APACHE", "LICENSE-MIT", "LICENSES", "license-metadata.json")}
        owner = {"support_roots": [f"{scripts}/{name}" for name in (
                    "driver.py", "profiles.py", "lower.py", "bundle.py", "runtime.rs", "wasi_signatures.py", "UPSTREAM.json")]
                 + ["src/compilers/cc/policy", *licenses],
                 "source_roots": [f"{scripts}/{name}" for name in (
                    "upstream", "rebuild.py", "build_sysroots.py", "hosts.py")]
                 + ["src/compilers/package_native.py", "src/compilers/official_dist.py"],
                 "support_map": {"src/compilers/cc/policy": "install", **licenses},
                 "host_tools": {name: [f"share/toolchains/portable/bin/{name}"]
                                for name in ("clang", "llvm-ar", "wasm-ld")}}
        previous = set(manifest["selections"].get("rust", {}).get("artifacts", {}))
        manifest["selections"]["rust"] = owner
        if (set(manifest["packages"]) - previous) & set(packages):
            raise ValueError("Rust package key collides with a different release")
        for key in previous:
            del manifest["packages"][key]
        manifest["packages"].update(packages)
        owner["artifacts"] = artifacts
        owner["system_libraries"] = descriptor["system_libraries"]
        selected = native_packages(manifest, artifacts, "wrrs")
        pending = []
        for rel, (metadata, _) in selected.items():
            dest = ROOT / rel
            expected_name = metadata["member"] + "-" + metadata["compressed_sha256"][:20] + ".tar.xz"
            if dest.parent != directory or dest.name != expected_name:
                raise ValueError("expected content-addressed package below the host catalog")
            archive = Path(work) / dest.name
            shutil.copyfile(source / dest.name, archive)
            unpack_executable(archive, metadata, Path(work) / metadata["member"], host=host)
            if dest.exists():
                if digest(dest) != metadata["compressed_sha256"]:
                    raise ValueError("previous file differs at immutable package path " + str(dest))
            else:
                pending.append((archive, dest))
        replacement = Path(work) / "manifest.json"
        replacement.write_text(json.dumps(manifest, indent=2) + "\n")
        for archive, dest in pending:
            os.replace(archive, dest)
        os.replace(replacement, catalog)
    print(catalog)


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--from", dest="source", required=True, type=Path)
    try:
        register(cli.parse_args().source)
    except (OSError, ValueError, KeyError, TypeError) as error:
        sys.exit(f"Rust release registration failed: {error}")
