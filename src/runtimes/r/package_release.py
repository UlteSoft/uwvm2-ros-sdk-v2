"""Publish all eight GNU R 4.5.1 EH interpreter templates from their producer receipts."""
import argparse
import hashlib
import io
import json
import os
from pathlib import Path
import re
import sys
import tarfile
import tempfile

HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE), str(HERE.parents[1] / "compilers/cc/policy")]
from build_runtime import digest, producer_sources, verify_image, verify_sources
from guest_profile import CFAMILY_TARGETS, Profile
from project import data_count


def collect(paths):
    upstream = verify_sources()
    lock = json.loads((HERE / "upstream.json").read_bytes())
    sources = producer_sources()
    version = lock["tag"].removeprefix("R-").replace("-", ".")
    expected = {Profile.for_target(target, mte=mte, threads=threads, exceptions="eh").identity
                for target in CFAMILY_TARGETS for threads in (False, True)
                for mte in ((False, True) if target == "wasm64_adm16" else (False,))}
    artifacts = {target: {} for target in CFAMILY_TARGETS}
    seen = set()
    compiler = None
    for path in paths:
        record = json.loads(path.read_bytes())
        profile = Profile.from_receipt(record["profile"])
        if profile.identity in seen or profile.identity not in expected:
            raise ValueError(f"unexpected or duplicate GNU R profile: {profile.identity}")
        if (record["upstream"] != upstream or record["producer_sources"] != sources
                or record["source_manifest_sha256"] != sources["upstream.json"]
                or record["compiler"]["profile"] != profile.to_dict()):
            raise ValueError(f"GNU R producer sources or compiler profile differ: {path}")
        seen.add(profile.identity)
        image = path.parent / "R.wasm"
        data = image.read_bytes()
        sha = hashlib.sha256(data).hexdigest()
        if (record["sha256"] != sha or verify_image(data, profile) != record["imports"]
                or record["project_segment"] != data_count(data) - 1):
            raise ValueError(f"GNU R executable differs from its producer receipt: {image}")
        compiler_sha = record["compiler"]["compiler_sha256"]
        if compiler is not None and compiler_sha != compiler:
            raise ValueError("GNU R profiles were produced by different C compilers")
        compiler = compiler_sha
        dependencies = record["dependencies"]
        if (set(dependencies) != {"libz.a", "libbz2.a", "libpcre2-8.a", "liblzma.a"}
                or any(not re.fullmatch("[0-9a-f]{64}", value) for value in
                       [*dependencies.values(), compiler, record["compiler"]["closure_sha256"],
                        record["blas"], record["flang_runtime_sha256"]])):
            raise ValueError(f"incomplete GNU R library provenance: {path}")
        closure = hashlib.sha256(json.dumps(record, sort_keys=True, separators=(",", ":")).encode()).hexdigest()
        key = f"shared/{profile.triple}/{profile.flavor}/R.wasm"
        artifacts[profile.target][key] = (image, dict(profile=profile.to_dict(), bytes=len(data), sha256=sha,
                compiler_sha256=compiler, closure_sha256=closure, project_segment=record["project_segment"],
                sysroot_sha256=record["compiler"]["closure_sha256"], blas_sha256=record["blas"],
                flang_runtime_sha256=record["flang_runtime_sha256"], dependencies=dependencies))
    if seen != expected:
        raise ValueError("missing GNU R release profiles: " + ", ".join(sorted(expected - seen)))
    metadata = dict(schema=2, language="r", version=version, upstream=upstream, upstream_url=lock["archive_url"],
                    upstream_archive_sha256=lock["archive_sha256"], source_index_sha256=sources["upstream.sha256"],
                    source_manifest_sha256=sources["upstream.json"], producer_sources=sources)
    return artifacts, metadata


def publish(root, paths):
    artifacts, metadata = collect(paths)
    for target, members in artifacts.items():
        width, adm = CFAMILY_TARGETS[target]
        directory = root / f"{target}-wasip1/wrr"
        directory.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory(dir=directory, prefix=".wrr-") as stage:
            pending = Path(stage) / "images.tar.xz"
            with tarfile.open(pending, "w:xz", format=tarfile.USTAR_FORMAT, preset=4) as tar:
                for key, (image, member) in sorted(members.items()):
                    data = image.read_bytes()
                    if hashlib.sha256(data).hexdigest() != member["sha256"]:
                        raise ValueError(f"GNU R template changed during publication: {image}")
                    info = tarfile.TarInfo(key)
                    info.size, info.mode, info.mtime = len(data), 0o644, 0
                    tar.addfile(info, io.BytesIO(data))
            sha = digest(pending)
            name = f"wrr-{metadata['version']}-{sha[:20]}.tar.xz"
            manifest = dict(metadata, width=width, adm_bits=adm, archive=name, bytes=pending.stat().st_size,
                            sha256=sha, members={key: member for key, (_, member) in members.items()})
            lock = Path(stage) / "release.json"
            lock.write_text(json.dumps(manifest, indent=2, sort_keys=True) + "\n")
            os.replace(pending, directory / name)
            os.replace(lock, directory / "release.json")
            print(f"{target}: {len(members)} GNU R templates in {name}", flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, required=True, help="destination bin/packages directory")
    parser.add_argument("receipts", type=Path, nargs="+", help="one runtime.json per producer output")
    args = parser.parse_args()
    publish(args.output, args.receipts)
