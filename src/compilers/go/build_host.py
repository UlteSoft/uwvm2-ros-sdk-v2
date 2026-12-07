"""Build the locally modified Go executables for a Linux SDK host."""
import argparse
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from host_package import sha


HOSTS = {
    "linux-x86_64": {"GOARCH": "amd64", "GOAMD64": "v1"},
    "linux-i686": {"GOARCH": "386", "GO386": "softfloat"},
    "linux-aarch64": {"GOARCH": "arm64", "GOARM64": "v8.0"},
    "linux-arm": {"GOARCH": "arm", "GOARM": "5,softfloat"},
    "linux-armhf": {"GOARCH": "arm", "GOARM": "7,hardfloat"},
}

def build(goroot, host, output, work, jobs):
    """Use the patched GOROOT, keeping host-specific intermediate files under work."""
    lock = json.loads((HERE / "upstream.json").read_bytes())
    if (goroot / "VERSION").read_text().splitlines()[0] != lock["version"]:
        raise ValueError(f"expected {lock['version']} in the build GOROOT")
    for name, expected in lock["local_files"].items():
        if sha(goroot / name) != expected:
            raise ValueError("staged Go source differs from the SDK: " + name)
    env = dict(os.environ, **HOSTS[host])
    env.update(GOOS="linux", GOROOT=str(goroot), GOWORK="off", GOENV="off", GOFLAGS="",
               GOTOOLCHAIN="local", GOPROXY="off", GOSUMDB="off", CGO_ENABLED="0", GOWASM="",
               GOCACHE=str(work / "cache"), GOMODCACHE=str(work / "mods"), GOTMPDIR=str(work),
               TMPDIR=str(work), GOTELEMETRY="off")
    go = goroot / "bin/go"
    flags = ["build", "-p", str(jobs), "-trimpath", "-buildvcs=false", "-ldflags=-buildid= -s -w"]
    output.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=output, prefix=".stage-") as directory:
        stage = Path(directory)
        tools = ("go", "asm", "compile", "link")
        subprocess.run([go, *flags, "-o", str(stage) + os.sep, *("cmd/" + tool for tool in tools)],
                       check=True, cwd=work, env=env)
        subprocess.run([go, *flags, "-o", stage / "wrgo", "."], check=True, cwd=HERE / "command", env=env)
        for name in (*tools, "wrgo"):
            os.replace(stage / name, output / name)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--goroot", type=Path, required=True)
    parser.add_argument("--host", choices=HOSTS, required=True)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--work", type=Path, required=True)
    parser.add_argument("--jobs", type=int, default=2)
    args = parser.parse_args()
    if args.jobs < 1:
        parser.error("--jobs must be positive")
    args.work.mkdir(parents=True, exist_ok=True)
    try:
        build(args.goroot.resolve(), args.host, args.output.resolve(), args.work.resolve(), args.jobs)
    except (OSError, ValueError, subprocess.CalledProcessError) as error:
        parser.exit(1, f"{parser.prog}: {error}\n")


if __name__ == "__main__":
    main()
