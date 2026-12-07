"""Package the ABI-specific QuickJS interpreters and linkable libraries for a binary install."""
import argparse
import hashlib
import io
import json
import os
from pathlib import Path
import sys
import tarfile
import tempfile

HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE), str(HERE.parent / "cc/policy")]
from build_runtime import digest, verify_sources
from guest_profile import CFAMILY_TARGETS, Profile


def release_members(receipts):
    """Require one command and one matching library for every published guest profile."""
    source = verify_sources()
    source_lock = digest(HERE / "quickjs/official-source.json")
    recipe = digest(HERE / "build_runtime.py")
    link_recipe = digest(HERE / "link_image.py")
    entry_sources = {name: digest(HERE / name) for name in
                     ("entry.c", "embedded.c", "embedded.h", "project_read.S", "project_image.py")}
    wanted = {Profile.for_target(abi, threads=t, mte=m, exceptions=eh).identity
              for abi, m in (("wasm32", False), ("wasm64", False),
                             ("wasm64_adm16", False), ("wasm64_adm16", True))
              for t in (False, True) for eh in ("noeh", "eh")}
    artifacts = {target: {} for target in CFAMILY_TARGETS}
    toolchains = set()
    for path in receipts:
        image = json.loads(path.read_bytes())
        directory = path.parent
        receipt = directory / "release.json"
        built = json.loads(receipt.read_bytes())
        profile = Profile.from_receipt(built["profile"])
        if profile.identity not in wanted:
            raise ValueError(f"unexpected or repeated QuickJS profile {profile.identity}")
        wanted.remove(profile.identity)
        if (any(image.get(k) != v for k, v in built.items()) or built["profile"] != profile.to_dict()
                or built["upstream_archive_sha256"] != source["archive_sha256"]
                or built["source_lock_sha256"] != source_lock or built["build_recipe_sha256"] != recipe
                or image["link_recipe_sha256"] != link_recipe or image["entry_sources"] != entry_sources
                or image["link_compiler_sha256"] != built["compiler_sha256"]
                or image["link_sysroot_sha256"] != built["sysroot_sha256"]):
            raise ValueError(f"stale or mismatched QuickJS inputs in {path}")
        toolchains.add(built["compiler_sha256"])
        folder = f"{profile.triple}/{profile.flavor}"
        for filename, member, expected in (
                ("quickjs.wasm", f"shared/{folder}/quickjs.wasm", image["wasm_sha256"]),
                ("libquickjs.a", f"lib/{folder}/libquickjs.a", built["archive_sha256"]),
                ("release.json", f"lib/{folder}/quickjs.json", digest(receipt))):
            item = directory / filename
            if digest(item) != expected:
                raise ValueError(f"QuickJS producer digest mismatch for {item}")
            artifacts[profile.target][member] = (item, dict(
                profile=profile.to_dict(), bytes=item.stat().st_size, sha256=expected,
                compiler_sha256=built["compiler_sha256"], closure_sha256=built["sysroot_sha256"]))
    if wanted or len(toolchains) != 1:
        raise ValueError(f"incomplete or mixed QuickJS build; missing {sorted(wanted)}")
    return artifacts, source_lock


def package(output, receipts):
    version = json.loads((HERE / "upstream.json").read_bytes())["tag"]
    artifacts, source_lock = release_members(receipts)
    for target, members in artifacts.items():
        width, adm_bits = CFAMILY_TARGETS[target]
        directory = output / f"{target}-wasip1/wrjs"
        directory.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory(dir=directory) as temporary:
            archive = Path(temporary) / "quickjs.tar.xz"
            with tarfile.open(archive, "w:xz", format=tarfile.USTAR_FORMAT, preset=4) as packed:
                for name, (path, metadata) in sorted(members.items()):
                    data = path.read_bytes()
                    if hashlib.sha256(data).hexdigest() != metadata["sha256"]:
                        raise ValueError(f"QuickJS output changed during packaging: {path}")
                    info = tarfile.TarInfo(name)
                    info.size, info.mode, info.mtime = len(data), 0o644, 0
                    packed.addfile(info, io.BytesIO(data))
            sha = digest(archive)
            filename = f"wrjs-{version}-{sha[:20]}.tar.xz"
            lock = dict(schema=2, adm_bits=adm_bits, language="js", version=version, width=width, archive=filename,
                        bytes=archive.stat().st_size, sha256=sha, source_index_sha256=source_lock,
                        members={name: record for name, (_, record) in members.items()})
            release = Path(temporary) / "release.json"
            release.write_text(json.dumps(lock, sort_keys=True, indent=2) + "\n")
            os.replace(archive, directory / filename)
            os.replace(release, directory / "release.json")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("receipts", nargs="+", type=Path, help="one linked image.json for each ABI profile")
    args = parser.parse_args()
    package(args.output, args.receipts)
