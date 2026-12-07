#!/usr/bin/env python3
"""Build the pinned Mono WASIp1 CoreLib for 64-bit pointers."""

import argparse
import json
import os
from pathlib import Path, PurePosixPath
import shutil
import subprocess
import sys
import tarfile
import tempfile
from xml.sax.saxutils import quoteattr

sys.path.insert(0, str(Path(__file__).resolve().parent))

from build_native_runtime import digest
from build_wasip1 import ROOT, RUNTIME_VERSION, SDK_VERSION, managed_abi_inspector


SOURCE_ROOTS = (
    ("eng",), ("src", "mono", "System.Private.CoreLib"), ("src", "libraries", "System.Private.CoreLib"),
    ("src", "libraries", "Common"), ("src", "libraries", "Microsoft.NETCore.Platforms"),
    ("src", "libraries", "System.Runtime.InteropServices", "gen"),
    ("src", "libraries", "System.Runtime.InteropServices", "tests", "Common"),
    ("src", "libraries", "System.Reflection.Metadata", "src"), ("src", "tasks"), ("src", "installer", "pkg"),
)


def select_source(path):
    parts = path.parts
    return (len(parts) == 1 or any(parts[:len(root)] == root for root in SOURCE_ROOTS)
            or parts[:2] == ("src", "libraries") and (len(parts) == 3 or parts[3:4] == ("ref",))
            or parts[:1] == ("src",) and path.name in ("Directory.Build.props", "Directory.Build.targets"))


def stage_source(archive, destination, pin):
    if digest(archive) != pin["archive_sha256"]:
        raise ValueError("the .NET source archive does not match upstream.json")
    with tarfile.open(archive, "r|gz") as source:
        for member in source:
            if not member.isfile():
                continue
            path = PurePosixPath(member.name)
            relative = PurePosixPath(*path.parts[1:])
            if path.parts[0] != "runtime-" + pin["commit"] or ".." in relative.parts:
                raise ValueError("unexpected .NET source archive member")
            if select_source(relative):
                target = destination / relative
                target.parent.mkdir(parents=True, exist_ok=True)
                with source.extractfile(member) as content, target.open("xb") as output:
                    shutil.copyfileobj(content, output)
    for item in pin["managed_source_modifications"]:
        local = ROOT / "upstream" / item["path"]
        if digest(local) != item["modified_sha256"]:
            raise ValueError("modified managed source does not match upstream.json: " + item["path"])
        shutil.copyfile(local, destination / item["path"])


def build(args, work):
    pin = json.loads((ROOT / "upstream.json").read_bytes())
    cache = args.nuget_cache.resolve(strict=True)
    feed = work / "feed"
    feed.mkdir()
    for name, expected in pin["managed_build_packages"].items():
        if digest(cache / name) != expected:
            raise ValueError("the NuGet archive does not match upstream.json: " + name)
        (feed / Path(name).name).symlink_to(cache / name)

    source = work / "source"
    stage_source(args.source_archive, source, pin)
    (source / "NuGet.config").write_text('<configuration><packageSources><clear />'
        '<add key="verified-local-packages" value=' + quoteattr(str(feed))
        + ' /></packageSources></configuration>\n', encoding="utf-8")

    dotnet_root = args.dotnet_sdk.resolve(strict=True)
    dotnet = dotnet_root / "dotnet"
    compiler = dotnet_root / "sdk" / SDK_VERSION / "Roslyn/bincore/csc.dll"
    refs = sorted((dotnet_root / "packs/Microsoft.NETCore.App.Ref" / RUNTIME_VERSION / "ref/net10.0").glob("*.dll"))
    illink = args.illink.resolve(strict=True)
    if not compiler.is_file() or not refs:
        raise ValueError("the selected .NET SDK lacks the pinned compiler or reference pack")
    if illink.name != "ILLink.Tasks.dll":
        raise ValueError("the managed build requires the pinned ILLink.Tasks.dll")
    for name, expected in pin["host_toolchain"]["linux-x86_64"]["illink"]["managed_build_files"].items():
        if digest(illink.parent / name) != expected:
            raise ValueError("the managed build's ILLink file does not match upstream.json: " + name)
    env = dict(os.environ, DOTNET_ROOT=str(dotnet_root), DOTNET_HOST_PATH=str(dotnet), DOTNET_NOLOGO="1",
               DOTNET_CLI_TELEMETRY_OPTOUT="1", DOTNET_CLI_USE_MSBUILD_SERVER="0", MSBuildEnableWorkloadResolver="false",
               DOTNET_CLI_HOME=str(work / "home"), NUGET_PACKAGES=str(work / "packages"), NUGET_HTTP_CACHE_PATH=str(work / "http"),
               TMPDIR=str(work), TMP=str(work), TEMP=str(work))

    def run(argv):
        subprocess.run(argv, cwd=source, env=env, check=True)

    project = source / "src/mono/System.Private.CoreLib/System.Private.CoreLib.csproj"
    run([dotnet, "msbuild", project, "-nologo", "-nodeReuse:false", "-maxcpucount:1",
         "-p:UseSharedCompilation=false", "-p:TargetOS=wasi", "-p:TargetArchitecture=wasm",
         "-p:Is64Bit=true", "-p:Configuration=Release", "-p:RuntimeFlavor=Mono",
         "-p:ContinuousIntegrationBuild=true", f"-p:PathMap={source}=/_/dotnet-runtime",
         "-p:NETCoreSdkVersion=" + SDK_VERSION, "-p:_RequiresLiveILLink=false",
         f"-p:ILLinkTasksAssembly={illink}", "-p:NuGetAudit=false", "-restore", "-t:Build"])

    guest = source / "artifacts/bin/mono/wasi.wasm.Release/IL"
    corelib = guest / "System.Private.CoreLib.dll"
    inspector = managed_abi_inspector(run, dotnet, compiler, refs, work)
    run([*inspector, corelib, "8"])

    stage = work / "release"
    stage.mkdir()
    if args.wasi_libraries:
        for library in sorted(args.wasi_libraries.resolve(strict=True).glob("*.dll")):
            if library.name != corelib.name:
                shutil.copyfile(library, stage / library.name)
    shutil.copyfile(corelib, stage / corelib.name)
    shutil.copyfile(corelib.with_suffix(".pdb"), stage / corelib.with_suffix(".pdb").name)
    (stage / "corelib.json").write_text(json.dumps({"target": "wasm64", "source": pin["commit"],
        "corelib_sha256": digest(corelib)}, indent=2) + "\n", encoding="utf-8")
    stage.rename(args.output.resolve())


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--source-archive", type=Path, required=True)
    parser.add_argument("--nuget-cache", type=Path, required=True)
    parser.add_argument("--dotnet-sdk", type=Path, required=True)
    parser.add_argument("--illink", type=Path, required=True, help="the pinned ILLink.Tasks.dll")
    parser.add_argument("--wasi-libraries", type=Path, help="the remaining managed libraries from the pinned WASIp1 pack")
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    if args.output.exists():
        parser.error("the output directory already exists")
    root = args.output.parent.resolve() / ".tmp"
    root.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(prefix="mono-corelib-", dir=root) as directory:
        build(args, Path(directory))


if __name__ == "__main__":
    try:
        main()
    except (OSError, ValueError, subprocess.CalledProcessError) as error:
        sys.exit(f"CoreLib build failed: {error}")
