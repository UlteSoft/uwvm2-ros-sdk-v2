"""Rebuild the architecture-independent WROS TeaVM distribution offline."""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import runpy
import tarfile


HERE = Path(__file__).resolve().parent


def package(jdk, jars, work, output):
    functions = runpy.run_path(str(HERE / "prepare.py"))
    locked = json.loads((HERE / "java-jars.json").read_bytes())
    inputs = [jars / row["url"].rsplit("/", 1)[1] for row in locked]
    for row, path in zip(locked, inputs, strict=True):
        functions["verify"](path, row["size"], row["sha256"])
    if not any(line.startswith('JAVA_VERSION="21.') for line in (jdk / "release").read_text().splitlines()):
        raise ValueError("the Java class distribution requires OpenJDK 21")
    work.mkdir()
    classes = work / "classes"
    classes.mkdir()
    functions["build_classes"](HERE, jdk, inputs, classes, work)

    members = {}
    bundle = work / "classes.tar.xz"
    with tarfile.open(bundle, "x:xz", format=tarfile.USTAR_FORMAT) as archive:
        for path in sorted(classes.rglob("*.class")):
            relative = path.relative_to(classes).as_posix()
            data = path.read_bytes()
            if data[:4] != b"\xca\xfe\xba\xbe" or int.from_bytes(data[6:8], "big") != 65:
                raise ValueError("expected Java 21 class bytecode: " + relative)
            item = tarfile.TarInfo(relative)
            item.size = len(data)
            item.mode = 0o644
            with path.open("rb") as source:
                archive.addfile(item, source)
            members[relative] = {"bytes": len(data), "sha256": sha256(data).hexdigest()}
    payload = bundle.read_bytes()
    digest = sha256(payload).hexdigest()
    release = {"schema": 1, "archive": f"teavm-wros-{digest[:20]}.tar.xz", "bytes": len(payload),
               "sha256": digest, "members": members}
    output.mkdir()
    (output / release["archive"]).write_bytes(payload)
    (output / "release.json").write_text(json.dumps(release, indent=2) + "\n")
    return release


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("jdk", "jars", "work", "output"):
        parser.add_argument("--" + name, required=True, type=Path)
    args = parser.parse_args()
    print(package(args.jdk.resolve(), args.jars.resolve(), args.work.resolve(), args.output.resolve())["archive"])


if __name__ == "__main__":
    main()
