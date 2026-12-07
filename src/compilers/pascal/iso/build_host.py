"""Build and package the modified p2c translator for a supported Linux host."""

import argparse
from hashlib import file_digest
import json
from pathlib import Path
import shlex
import shutil
import subprocess
import sys
import tempfile


HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parents[1]))
from package_native import INSTALLER, package


def digest(path):
    with path.open("rb") as stream:
        return file_digest(stream, "sha256").hexdigest()


def build(args):
    args.work.mkdir(parents=True, exist_ok=True)
    output = args.package_root / args.host / "wrpascal"
    output.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=args.work, prefix="p2c-") as directory:
        source = Path(directory) / "source"
        shutil.copytree(HERE / "upstream/src", source)
        common = ["make", "-C", source, "-j", str(args.jobs), "OPT=-O2"]
        # makeproto runs on the build machine even when p2c is cross-built.
        subprocess.run([*common, "CC=" + shlex.quote(args.build_cc), "proto"], check=True)
        target = "CC=" + shlex.join([args.cc, *args.cc_arg])
        subprocess.run([*common, target, "P2C_DEFAULT_HOME=.", "p2c"], check=True)
        archive = output / "p2c.tar.xz"
        record = package(source / "p2c", "p2c", archive, host=args.host)
        installed = archive.with_name("p2c-" + record["compressed_sha256"][:20] + ".tar.xz")
        archive.replace(installed)
    upstream = json.loads((HERE / "upstream.json").read_bytes())
    manifest = {
        "schema": 1, "host": args.host, "source": upstream["commit"],
        "modified_source_sha256": digest(HERE / "upstream/src/trans.c"),
        "packages": {"p2c": dict(record, path=f"bin/packages/{args.host}/wrpascal/{installed.name}")},
    }
    (output / "release.json").write_text(json.dumps(manifest, indent=2) + "\n", encoding="utf-8")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--cc", default="cc")
    parser.add_argument("--cc-arg", action="append", default=[])
    parser.add_argument("--build-cc", default="cc")
    parser.add_argument("--host", choices=INSTALLER["HOSTS"], required=True)
    parser.add_argument("--jobs", type=int, default=2)
    parser.add_argument("--work", type=Path, required=True)
    parser.add_argument("--package-root", type=Path, required=True)
    try:
        build(parser.parse_args())
    except (OSError, ValueError, subprocess.CalledProcessError) as error:
        parser.exit(1, f"Pascal translator build: {error}\n")


if __name__ == "__main__":
    main()
