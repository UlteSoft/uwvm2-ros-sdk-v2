"""Package the two patched Go frontends and their common SDK command."""
import argparse
import json
from pathlib import Path
import sys
import tempfile

HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE), str(HERE.parent)]
from build_host import HOSTS
from package_native import package


def pack(host, products, output):
    base = Path("bin/packages") / host / "wrgo"
    components = {"go": ("wrgo", "go", "asm", "compile", "link"),
                  "tinygo": ("frontend", "prepare-ir")}
    for backend, programs in components.items():
        location = base / backend
        destination = output / location
        destination.mkdir(parents=True, exist_ok=True)
        index = {}
        with tempfile.TemporaryDirectory(dir=destination, prefix=".pack-") as directory:
            stage = Path(directory)
            for name in programs:
                archive = stage / (name + ".tar.xz")
                record = package(products / name, name, archive, host=host)
                filename = f"{name}-{record['compressed_sha256'][:20]}.tar.xz"
                record.update(path=(location / filename).as_posix(), host=host)
                if host == "linux-armhf":
                    record["required_hwcap"] = ["vfp"]
                index[f"{backend}-{name}"] = record
                archive.replace(destination / filename)
            manifest = stage / "native.json"
            manifest.write_text(json.dumps(index, indent=2, sort_keys=True) + "\n")
            manifest.replace(destination / "native.json")


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--host", choices=HOSTS, required=True)
    cli.add_argument("--products", type=Path, required=True)
    cli.add_argument("--output", type=Path, required=True)
    args = cli.parse_args()
    pack(args.host, args.products, args.output)
