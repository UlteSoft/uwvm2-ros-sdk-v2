"""Publish reproducible PHP Wasm archives from the complete set of producer receipts."""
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
sys.path[:0] = [str(HERE), str(HERE.parents[1] / "compilers/cc/policy")]
from build_runtime import digest, tree_digest, verify_image, verify_php_sources
from guest_profile import CFAMILY_TARGETS, Profile


def collect(inputs):
    config = json.loads((HERE / "upstream.json").read_bytes())
    source_index = verify_php_sources(config)
    source_keys = {
        "upstream": config["commit"], "upstream_index_sha256": source_index,
        "source_lock_sha256": digest(HERE / "upstream.json"), "port_sha256": tree_digest(HERE / "wasi"),
        "build_recipe_sha256": digest(HERE / "build_runtime.py"), "entry_sha256": digest(HERE / "entry.c"),
        "libc_recipe_sha256": digest(HERE / "asyncify_libc.py"),
        "project_inputs": {name: digest(HERE / name) for name in ("project.c", "project.h", "project.py", "project_read.S")},
    }
    wanted = {p.identity for target, mte in (("wasm32", False), ("wasm64", False),
                                             ("wasm64_adm16", False), ("wasm64_adm16", True))
              for thread in (False, True) for eh in ("eh", "noeh")
              for p in [Profile.for_target(target, mte=mte, threads=thread, exceptions=eh)]}
    seen = set()
    artifacts = {target: {} for target in CFAMILY_TARGETS}
    toolchain = None
    for receipt_path in inputs:
        receipt = json.loads(receipt_path.read_bytes())
        if 'diagnostic' in receipt or any(receipt.get(key) != value for key, value in source_keys.items()):
            raise ValueError(f"stale producer recipe or source in {receipt_path}")
        tools = tuple(receipt[key] for key in ("clang_sha256", "linker_sha256", "wasm_opt_sha256",
                                               "libc_source_sha256", "scalar_memory_sha256"))
        if toolchain is not None and tools != toolchain:
            raise ValueError("PHP release mixes different compilers, libc sources or continuation tools")
        toolchain = tools
        profile = Profile.from_receipt(receipt["profile"])
        if profile.identity in seen or profile.identity not in wanted:
            raise ValueError(f"invalid or duplicate profile {profile.identity}")
        seen.add(profile.identity)
        image = receipt_path.parent / "php.wasm"
        data = image.read_bytes()
        verify_image(data, profile)
        if digest(image) != receipt["wasm_sha256"]:
            raise ValueError(f"PHP executable does not match its {profile.identity} receipt")
        key = f"shared/{profile.triple}/{profile.flavor}/php.wasm"
        closure = hashlib.sha256(json.dumps(receipt, sort_keys=True, separators=(",", ":")).encode()).hexdigest()
        artifacts[profile.target][key] = (image, {
            "profile": profile.to_dict(), "bytes": len(data), "sha256": receipt["wasm_sha256"],
            "compiler_sha256": receipt["clang_sha256"], "closure_sha256": closure})
    if seen != wanted:
        raise ValueError("missing PHP release profiles: " + ", ".join(sorted(wanted - seen)))
    return artifacts, source_index, config["tag"].removeprefix("php-")


def write_archives(root, artifacts, source_index, version):
    for target, members in artifacts.items():
        width, adm_bits = CFAMILY_TARGETS[target]
        directory = root / f"{target}-wasip1/wrphp"
        directory.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory(dir=directory, prefix=".wrphp-") as scratch:
            pending = Path(scratch) / "images.tar.xz"
            with tarfile.open(pending, "w:xz", format=tarfile.USTAR_FORMAT, preset=4) as archive:
                for key, (path, record) in sorted(members.items()):
                    data = path.read_bytes()
                    if hashlib.sha256(data).hexdigest() != record["sha256"]:
                        raise ValueError(f"interpreter changed before packaging: {path}")
                    info = tarfile.TarInfo(key)
                    info.size, info.mode, info.mtime = len(data), 0o644, 0
                    archive.addfile(info, io.BytesIO(data))
            sha = digest(pending)
            name = f"wrphp-{version}-{sha[:20]}.tar.xz"
            manifest = dict(schema=2, adm_bits=adm_bits, language="php", version=version, width=width, archive=name,
                            bytes=pending.stat().st_size, sha256=sha, source_index_sha256=source_index,
                            members={key: record for key, (_, record) in members.items()})
            lock = Path(scratch) / "release.json"
            lock.write_text(json.dumps(manifest, indent=2, sort_keys=True) + "\n")
            os.replace(pending, directory / name)
            os.replace(lock, directory / "release.json")
            print(f"{target}: {len(members)} guest images in {name}", flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, required=True, help="destination bin/packages directory")
    parser.add_argument("receipts", type=Path, nargs="+", help="one build-receipt.json per guest profile")
    args = parser.parse_args()
    write_archives(args.output, *collect(args.receipts))
