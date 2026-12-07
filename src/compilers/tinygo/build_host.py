"""Build the TinyGo WASI frontend and bitcode policy tool for an SDK host."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import shlex
import shutil
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "go"))
from build_host import HOSTS


def build(args):
    source = HERE / "upstream"
    lock = json.loads((HERE / "upstream.json").read_bytes())
    for table in ("local_files", "frontend_files"):
        for path, expected in lock[table].items():
            if hashlib.sha256((source / path).read_bytes()).hexdigest() != expected:
                raise ValueError("TinyGo source differs from the upstream overlay receipt: " + path)
    if (args.goroot / "VERSION").read_text().splitlines()[0] != "go1.24.2":
        raise ValueError("TinyGo requires the pinned Go 1.24.2 bootstrap")
    llvm_include = args.llvm_headers / "llvm-19"
    llvm_c_include = args.llvm_headers / "llvm-c-19"
    clang_include = HERE / "frontend/llvm-project/clang/include"
    config = (llvm_include / "llvm/Config/llvm-config.h").read_text()
    for label, value in (("MAJOR", 19), ("MINOR", 1), ("PATCH", 7)):
        if f"#define LLVM_VERSION_{label} {value}\n" not in config:
            raise ValueError("expected LLVM 19.1.7 development headers")
    host_lib = args.host_libraries
    llvm = host_lib / "libLLVM.so.19.1"
    clang = host_lib / "libclang.so"
    if not llvm.is_file() or not clang.is_file():
        raise ValueError("expected the verified LLVM and libclang shared libraries")

    args.work.mkdir(parents=True, exist_ok=True)
    args.output.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=args.work, prefix="tinygo-") as directory:
        work = Path(directory)
        tree = work / "source"
        shutil.copytree(source, tree)
        shutil.copytree(HERE / "frontend/vendor", tree / "vendor")
        includes = ["-I" + str(path) for path in (llvm_include, llvm_c_include, clang_include)]
        library_dir = "-L" + str(host_lib)
        dynamic = [library_dir, "-Wl,-rpath-link," + str(host_lib), "-l:libLLVM.so.19.1"]
        env = dict(os.environ, **HOSTS[args.host])
        env.update(GOOS="linux", GOROOT=str(args.goroot), GOENV="off", GOWORK="off", GOFLAGS="",
                   GOTOOLCHAIN="local", GOPROXY="off", GOSUMDB="off", CGO_ENABLED="1", GOWASM="",
                   CC=str(args.cc), CXX=str(args.cxx), CGO_CPPFLAGS=shlex.join(includes),
                   CGO_CXXFLAGS="-std=c++17", CGO_LDFLAGS=shlex.join(dynamic),
                   GOCACHE=str(args.work / "cache"), GOMODCACHE=str(work / "mods"),
                   GOTMPDIR=str(work), TMPDIR=str(work), GOTELEMETRY="off")
        subprocess.run([args.goroot / "bin/go", "build", "-p", str(args.jobs), "-mod=vendor", "-trimpath",
                        "-buildvcs=false", "-tags=llvm19,osusergo",
                        "-ldflags=-buildid= -s -w", "-o", work / "frontend", "."],
                       check=True, env=env, cwd=tree)
        subprocess.run([args.cxx, "-std=c++17", "-O2", "-g0", "-Wl,--build-id=none",
                        "-ffile-prefix-map=" + str(HERE) + "=/src/tinygo", *includes,
                        HERE / "prepare_ir.cpp", *dynamic, "-o", work / "prepare-ir"],
                       check=True, env=env, cwd=work)
        for artifact in ("frontend", "prepare-ir"):
            os.replace(work / artifact, args.output / artifact)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for option in ("cc", "cxx", "goroot", "llvm-headers", "host-libraries", "output", "work"):
        parser.add_argument("--" + option, type=lambda value: Path(value).absolute(), required=True)
    parser.add_argument("--host", choices=HOSTS, required=True)
    parser.add_argument("--jobs", type=int, default=2)
    arguments = parser.parse_args()
    if arguments.jobs < 1:
        parser.error("--jobs must be positive")
    try:
        build(arguments)
    except (OSError, ValueError, subprocess.CalledProcessError) as error:
        parser.exit(1, f"{parser.prog}: {error}\n")
