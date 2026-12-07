#!/usr/bin/env python3
"""Download the pinned archives used to rebuild Mono and its WASIp1 CoreLib."""

import argparse
import errno
import json
import os
from pathlib import Path
import runpy
import shutil
import tempfile


ROOT = Path(__file__).resolve().parent
FEEDS = "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/"
PUBLIC = "45bacae2-5efb-47c8-91e5-8ec20c22b4f8"
TOOLS = "d1622942-d16f-48e5-bc83-96f4539e7601"
ENGINEERING = "1a5f89f6-d8da-4080-b15f-242650c914a8"
BUILD_TOOLS = {"microsoft.codeanalysis.analyzers", "microsoft.net.compilers.toolset"}
BUILD_INFRA = {"microsoft.dotnet.arcade.sdk", "microsoft.dotnet.build.tasks.targetframework",
               "microsoft.dotnet.codeanalysis", "microsoft.dotnet.genapi", "microsoft.dotnet.xlifftasks"}


def inputs():
    pin = json.loads((ROOT / "upstream.json").read_bytes())
    lock = json.loads((ROOT / "official.json").read_bytes())
    yield "runtime.tar.gz", "https://codeload.github.com/dotnet/runtime/tar.gz/" + pin["commit"], pin["archive_sha256"], None
    llvm = pin["host_toolchain"][lock["host"]]["mono_llvm_sdk"]
    yield "mono-llvm-sdk.nupkg", llvm["url"], llvm["sha256"], None
    for name, record in lock["archives"].items():
        filename = "dotnet-sdk.tar.gz" if name == "dotnet-sdk" else name + ".nupkg"
        yield "official/" + filename, record["url"], record["sha256"], record["bytes"]
    for path, sha in pin["managed_build_packages"].items():
        name = path.split("/", 1)[0]
        feed = TOOLS if name in BUILD_TOOLS else ENGINEERING if name in BUILD_INFRA else PUBLIC
        yield "nuget/" + path, FEEDS + feed + "/nuget/v3/flat2/" + path, sha, None


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=Path(".tmp/dotnet-inputs"))
    parser.add_argument("--cache", type=Path, help="shared SHA-256 cache, including an existing installer cache")
    args = parser.parse_args()
    fetch = runpy.run_path(str(ROOT.parents[1] / "compilers/official_dist.py"))["fetch_archive"]
    cache = args.cache or args.output / ".cache/sha256"
    for name, url, sha, size in inputs():
        path = fetch(url, sha, cache, size=size)
        output = args.output / name
        if output.exists() and path.samefile(output):
            continue
        output.parent.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory(dir=output.parent) as temp:
            staged = Path(temp) / "archive"
            try:
                os.link(path, staged)
            except OSError as error:
                if error.errno != errno.EXDEV:
                    raise
                shutil.copyfile(path, staged)
            staged.replace(output)
        print(name, sha)


if __name__ == "__main__":
    main()
