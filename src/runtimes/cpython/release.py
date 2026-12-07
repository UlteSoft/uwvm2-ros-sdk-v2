"""Pack and install the precompiled CPython libraries and interpreters for each WASIp1 ABI."""
import argparse
from hashlib import file_digest
import json
from pathlib import Path
import re
import shutil
import tarfile
import tempfile

VERSION = "3.14.8"
HERE = Path(__file__).resolve().parent


def digest(path):
    with path.open("rb") as stream:
        return file_digest(stream, "sha256").hexdigest()


def layouts(width, adm_bits):
    """Yield the public sysroot names for this package ABI."""
    for threads in (False, True):
        triple = f"wasm{width}-wasip1" + ("-threads" if threads else "")
        variants = ("nomte-adm16", "mte-adm16") if adm_bits else ("nomte",)
        for eh in ("eh", "noeh"):
            for mode in variants:
                yield f"{triple}/core3.0-{eh}-{mode}"


def members(layout):
    """Return the exact root-relative archive members belonging to a profile."""
    return (f"lib/{layout}/cpython3.14/libpython3.14.a",
            f"include/sysroot/cpython3.14/{layout}/pyconfig.h", f"include/sysroot/cpython3.14/{layout}/frozen.h",
            f"share/uwros/cpython/{layout}/producer.json", f"shared/{layout}/cpython.wasm", f"shared/{layout}/cpython.json")


def validate_profile(root, layout, source_digest):
    library, header, frozen, receipt, guest, image = (root / name for name in members(layout))
    producer = json.loads(receipt.read_bytes())
    record = json.loads(image.read_bytes())
    profile = record["profile"]
    triple, flavor = layout.split("/")
    width = 32 if triple.startswith("wasm32-") else 64
    if (profile != producer["profile"] or profile["triple"] != triple or profile["address_bits"] != width
            or profile["adm_bits"] != (16 if flavor.endswith("-adm16") else 0)
            or profile["mte"] != ("-mte-" in flavor) or profile["threads"] != triple.endswith("-threads")
            or profile["exceptions"] != flavor.split("-")[1] or profile["wasm_version"] != "3.0"
            or producer["source_index_sha256"] != source_digest
            or producer["extracted"] != {p.name: digest(p) for p in (library, header, frozen)}
            or record["link_compiler_sha256"] != producer["compiler_sha256"]
            or record["link_closure_sha256"] != producer["closure_sha256"]
            or record["libpython_sha256"] != producer["extracted"][library.name]
            or record["sha256"] != digest(guest) or record["bytes"] != guest.stat().st_size):
        raise ValueError("CPython artifacts do not match their producer for " + layout)


def pack(stages, width, adm_bits, output):
    """Package the frozen build directories into deterministic, individually verified archives."""
    entries = {}
    base = f"wasm{width}" + (f"_adm{adm_bits}" if adm_bits else "") + "-wasip1"
    release = output / base / "wrpy"
    release.mkdir(parents=True, exist_ok=True)
    source_digest = digest(HERE / "upstream.sha256")
    with tempfile.TemporaryDirectory(prefix=".wrpy-", dir=release) as directory:
        work = Path(directory)
        for layout in layouts(width, adm_bits):
            matches = [stage for stage in stages if (stage / members(layout)[3]).is_file()]
            if len(matches) != 1:
                raise ValueError(f"expected one complete build for {layout}, found {len(matches)}")
            stage = matches[0]
            validate_profile(stage, layout, source_digest)
            files = {}
            archive = work / "profile.tar.xz"
            with tarfile.open(archive, "w:xz", preset=3) as writer:
                for name in members(layout):
                    path = stage / name
                    info = tarfile.TarInfo(name)
                    info.mode = 0o644
                    info.size = path.stat().st_size
                    files[name] = {"bytes": info.size, "sha256": digest(path)}
                    with path.open("rb") as inp:
                        writer.addfile(info, inp)
            sha = digest(archive)
            name = "python-" + sha[:20] + ".tar.xz"
            entries[layout] = {"archive": name, "sha256": sha, "bytes": archive.stat().st_size, "members": files}
            archive.replace(work / name)
        manifest = {"schema": 2, "version": VERSION, "width": width, "adm_bits": adm_bits, "source_index_sha256": source_digest, "profiles": entries}
        (work / "release.json").write_text(json.dumps(manifest, sort_keys=True, indent=2) + "\n")
        # Readers can select the new release only once all its archives exist.
        for path in sorted(work.glob("*.tar.xz")):
            path.replace(release / path.name)
        (work / "release.json").replace(release / "release.json")


def install(stage):
    """Extract only the signed selection's profile members into the private install stage."""
    source_digest = digest(stage / "src/runtimes/cpython/upstream.sha256")
    for target, width, adm_bits in (("wasm32", 32, 0), ("wasm64", 64, 0), ("wasm64_adm16", 64, 16)):
        directory = stage / f"share/uwros/cpython/packages/{target}-wasip1"
        manifest = json.loads((directory / "release.json").read_bytes())
        if (manifest.get("schema") != 2 or manifest.get("version") != VERSION
                or (manifest.get("width"), manifest.get("adm_bits")) != (width, adm_bits)
                or manifest.get("source_index_sha256") != source_digest or set(manifest["profiles"]) != set(layouts(width, adm_bits))):
            raise ValueError("invalid CPython interpreter catalog: " + str(directory))
        for layout, record in manifest["profiles"].items():
            sha = record["sha256"]
            if (not re.fullmatch(r"[0-9a-f]{64}", sha) or record["archive"] != "python-" + sha[:20] + ".tar.xz"
                    or set(record["members"]) != set(members(layout))):
                raise ValueError("invalid CPython archive entry for " + layout)
            archive = directory / record["archive"]
            if archive.stat().st_size != record["bytes"] or digest(archive) != sha:
                raise ValueError("CPython compressed archive differs for " + layout)
            required = dict(record["members"])
            with tarfile.open(archive, "r|xz") as reader:
                for item in reader:
                    entry = required.pop(item.name, None)
                    if entry is None or not item.isfile() or item.size != entry["bytes"]:
                        raise ValueError("unexpected CPython archive member: " + item.name)
                    path = stage / item.name
                    path.parent.mkdir(parents=True, exist_ok=True)
                    with reader.extractfile(item) as source, path.open("xb") as target:
                        shutil.copyfileobj(source, target)
                    if digest(path) != entry["sha256"]:
                        raise ValueError("CPython member failed verification: " + item.name)
            if required:
                raise ValueError("incomplete CPython profile: " + layout)
            validate_profile(stage, layout, source_digest)
            archive.unlink()


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--width", required=True, choices=(32, 64), type=int)
    parser.add_argument("--output", required=True, type=Path, help="bin/packages release directory")
    parser.add_argument("stages", type=Path, nargs="+", help="SDK stages built by build_runtime.py")
    args = parser.parse_args()
    for adm_bits in ((0, 16) if args.width == 64 else (0,)):
        pack(args.stages, args.width, adm_bits, args.output)
