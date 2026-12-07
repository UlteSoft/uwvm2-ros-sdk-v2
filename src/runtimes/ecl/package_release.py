"""Package the four single-threaded ECL interpreters made by build_runtime.py."""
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
from build_runtime import sha256, verify_source
from guest_profile import CFAMILY_TARGETS, Profile
from imports import inspect
from project import EMPTY, data_count, embed


def publish(root, paths):
    upstream = verify_source()
    sources = {name: sha256(HERE / name) for name in ("build_runtime.py", "project.py", "project.c", "project_read.S")}
    source_digest = sha256(HERE / "upstream.json")
    expected = {Profile.for_target(target, exceptions="eh", mte=mte).identity
                for target in CFAMILY_TARGETS for mte in ((False, True) if target == "wasm64_adm16" else (False,))}
    profiles = set()
    producers = set()
    packages = {target: {} for target in CFAMILY_TARGETS}
    for path in paths:
        record = json.loads(path.read_bytes())
        profile = Profile.from_receipt(record["profile"])
        if profile.identity not in expected or profile.identity in profiles:
            raise ValueError(f"unexpected or duplicate interpreter profile {profile.identity}")
        profiles.add(profile.identity)
        if ((record["ecl"], record["source_commit"], record["upstream_tree"]) !=
                (upstream["tag"], upstream["commit"], upstream["tree"]) or
                record["source_manifest_sha256"] != source_digest or record["producer_sources"] != sources):
            raise ValueError(f"ECL sources differ from the producer receipt {path}")
        hashes = ("compiler_sha256", "host_ecl_sha256", "wasm_opt_sha256",
                  "closure_sha256", "generated_clos_fixup_sha256", "raw_sha256", "sha256")
        if not all(re.fullmatch("[0-9a-f]{64}", record[key]) for key in hashes):
            raise ValueError(f"invalid producer digest in {path}")
        producers.add(tuple(record[key] for key in hashes[:3]))
        image = path.parent / "ecl.wasm"
        data = image.read_bytes()
        layouts, exports = [], {}
        imports = inspect(data, memory_layouts=layouts, defined_function_exports=exports)
        if (hashlib.sha256(data).hexdigest() != record["sha256"] or
                layouts != [(profile.address_bits, profile.adm_bits, profile.mte, 16)] or exports.get("_start") != ([], []) or
                imports != record["imports"] or any(row["kind"] != 0 or row["module"] != "wasi_snapshot_preview1" for row in imports)
                or data_count(data) - 1 != record["project_segment"] or embed(data, EMPTY) != data):
            raise ValueError(f"interpreter binary disagrees with {path}")
        key = f"shared/{profile.triple}/{profile.flavor}/ecl.wasm"
        packages[profile.target][key] = (image, dict(profile=profile.to_dict(), bytes=len(data),
            sha256=record["sha256"], compiler_sha256=record["compiler_sha256"], closure_sha256=sha256(path),
            sysroot_sha256=record["closure_sha256"], project_segment=record["project_segment"],
            host_ecl_sha256=record["host_ecl_sha256"], wasm_opt_sha256=record["wasm_opt_sha256"]))
    if profiles != expected or len(producers) != 1:
        raise ValueError("all four profiles must use the same WROS compiler, native ECL and Binaryen")

    for target, members in packages.items():
        directory = root / (target + "-wasip1") / "wrcl"
        directory.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory(dir=directory, prefix=".wrcl-") as temp:
            archive = Path(temp) / "guests.tar.xz"
            with tarfile.open(archive, "w:xz", format=tarfile.USTAR_FORMAT, preset=4) as bundle:
                for key, (path, member) in sorted(members.items()):
                    data = path.read_bytes()
                    if hashlib.sha256(data).hexdigest() != member["sha256"]:
                        raise ValueError(f"ECL changed while packaging {path}")
                    info = tarfile.TarInfo(key)
                    info.size, info.mtime, info.mode = len(data), 0, 0o644
                    bundle.addfile(info, io.BytesIO(data))
            digest = sha256(archive)
            name = f"wrcl-{upstream['tag']}-{digest[:20]}.tar.xz"
            width, adm = CFAMILY_TARGETS[target]
            manifest = dict(schema=2, language="cl", version=upstream["tag"], width=width, adm_bits=adm,
                            upstream=upstream["commit"], upstream_url=upstream["repository"],
                            source_index_sha256=source_digest, source_manifest_sha256=source_digest,
                            producer_sources=sources, members={key: member for key, (_, member) in members.items()},
                            archive=name, bytes=archive.stat().st_size, sha256=digest)
            lock = Path(temp) / "release.json"
            lock.write_text(json.dumps(manifest, indent=2, sort_keys=True) + "\n")
            os.replace(archive, directory / name)
            os.replace(lock, directory / "release.json")
            print(f"{target}: {len(members)} ECL templates in {name}", flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, required=True, help="destination bin/packages")
    parser.add_argument("receipts", nargs="+", type=Path, help="one producer.json for each profile")
    args = parser.parse_args()
    publish(args.output, args.receipts)
