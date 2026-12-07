"""Prepare a relocatable MoonBit native core bundle for SDK releases."""

import argparse
import os
from pathlib import Path
import subprocess
import tarfile
import tempfile


def build(home, output):
    core = home / "lib/core"
    with tempfile.TemporaryDirectory(dir=output.parent, prefix=".moon-core-") as directory:
        scratch = Path(directory)
        binaries = home / "bin"
        env = dict(os.environ, MOON_HOME=str(home), MOONBIT_NEW_NATIVE="0", TMPDIR=str(scratch))
        env["PATH"] = str(binaries) + os.pathsep + env.get("PATH", os.defpath)
        subprocess.run([binaries / "moon", "bundle", "--target", "native", "--target-dir", scratch],
                       cwd=core, env=env, check=True)
        bundle = scratch / "native/release/bundle"
        files = sorted(path for path in bundle.rglob("*") if path.is_file() and path.suffix in (".core", ".mi"))
        if not files or not (bundle / "builtin/builtin.core").is_file():
            raise ValueError("Moon did not produce the native core bundle")
        # Package type and interface files. Moon's generated all_pkgs.json
        # contains absolute build paths and is produced per application by check.
        archive = scratch / "core.tar.xz"
        with tarfile.open(archive, "w:xz", format=tarfile.USTAR_FORMAT) as stream:
            for path in files:
                metadata = tarfile.TarInfo(path.relative_to(bundle).as_posix())
                metadata.size = path.stat().st_size
                metadata.mode = 0o644
                with path.open("rb") as content:
                    stream.addfile(metadata, content)
        archive.replace(output)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--moon-home", type=Path, required=True)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    try:
        build(args.moon_home.resolve(strict=True), args.output.resolve())
    except (OSError, ValueError, subprocess.CalledProcessError) as error:
        parser.exit(1, f"MoonBit core bundle: {error}\n")


if __name__ == "__main__":
    main()
