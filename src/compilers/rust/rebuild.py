"""Build the SDK's native wrrs using the vendored rustc source and its official stage0."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tarfile
import tempfile

HERE = Path(__file__).resolve().parent
SRC = HERE / "upstream"
sys.path.insert(0, str(HERE.parent))
sys.path.insert(0, str(HERE))
from hosts import HOSTS, current_host
from install import require_host
from official_dist import fetch_archive


def stage0_lock():
    return dict(line.split("=", 1) for line in (SRC / "src/stage0").read_text().splitlines()
                if line and not line.startswith("#"))


def install_stage0(archives, work, cache, build_triple):
    lock = stage0_lock()
    root = work / "stage0"
    # Always check the three official archives, even on a retry after a partial installation.
    for component in ("rustc", "rust-std", "cargo"):
        with tempfile.TemporaryDirectory(dir=work) as directory:
            name = f"{component}-{lock['compiler_version']}-{build_triple}"
            filename = name + ".tar.xz"
            relative = f"dist/{lock['compiler_date']}/{filename}"
            archive = (archives / filename if archives else
                       fetch_archive("https://static.rust-lang.org/" + relative, lock[relative], cache))
            with archive.open("rb") as stream:
                actual = hashlib.file_digest(stream, "sha256").hexdigest()
                if actual != lock[relative]:
                    raise ValueError("official stage0 archive SHA-256 mismatch: " + archive.name)
                stream.seek(0)
                with tarfile.open(fileobj=stream, mode="r:xz") as tar:
                    tar.extractall(directory, filter="data")
            subprocess.run(["sh", Path(directory) / name / "install.sh", "--prefix=" + str(root),
                            "--disable-ldconfig"], check=True)
    return root / "bin"


def write_config(work, rust_bin, build_host, compiler_host, tools):
    config = work / "bootstrap.toml"
    compiler = rust_bin / "rustc"
    cargo = rust_bin / "cargo"
    identity = subprocess.check_output([compiler, "-vV"], text=True).splitlines()
    lock = stage0_lock()
    build_triple, build_llvm = HOSTS[build_host]
    target_triple, target_llvm = HOSTS[compiler_host]
    llvm_arches = ";".join(dict.fromkeys((build_llvm, target_llvm, "WebAssembly")))
    if f"commit-hash: {lock['compiler_git_commit_hash']}" not in identity or f"host: {build_triple}" not in identity:
        raise ValueError(f"expected official {build_triple} rustc {lock['compiler_version']} and its host standard library")
    cargo_version = subprocess.check_output([cargo, "-V"], text=True).split()
    if cargo_version[:2] != ["cargo", lock["compiler_version"]]:
        raise ValueError(f"expected cargo {lock['compiler_version']} in the bootstrap bin directory")
    config.write_text(f"""change-id = "ignore"

[build]
build = "{build_triple}"
host = ["{target_triple}"]
target = ["{target_triple}"]
rustc = {json.dumps(str(compiler))}
cargo = {json.dumps(str(cargo))}
build-dir = {json.dumps(str(work / "build"))}
vendor = true
submodules = false
extended = false
docs = false
compiler-docs = false
optimized-compiler-builtins = false

[llvm]
download-ci-llvm = false
ninja = true
link-shared = false
targets = "{llvm_arches}"
experimental-targets = ""
tests = false
assertions = false
link-jobs = 1

[rust]
channel = "stable"
download-rustc = false
rpath = true
debug = false
debuginfo-level = 0
incremental = false
lto = "off"
lld = false
llvm-tools = false
llvm-bitcode-linker = false
deny-warnings = false
remap-debuginfo = true

[target.{target_triple}]
default-linker-linux-override = "off"
""" + "".join(f"{name} = {json.dumps(str(path))}\n" for name, path in tools.items()))
    return config


def needed(path):
    dynamic = subprocess.check_output(["readelf", "-dW", path], text=True)
    return re.findall(r"\(NEEDED\).*?\[([^\]]+)\]", dynamic)


def publish_runtime(stage, prefix, host="linux-x86_64", strip="strip"):
    # Stage1 may use a shared compiler and/or shared host std. Follow the native
    # loader dependencies, including indirect deps, to produce a relocatable pair.
    libdirs = (stage / "lib", stage / "lib/rustlib" / HOSTS[host][0] / "lib")
    files = {"bin/wrrs": stage / "bin/rustc"}
    pending = list(files.values())
    seen = set()
    system = set()
    while pending:
        for name in needed(pending.pop()):
            if name in seen:
                continue
            seen.add(name)
            source = next((directory / name for directory in libdirs if (directory / name).is_file()), None)
            if source is not None:
                files["lib/" + name] = source
                pending.append(source)
            elif name.startswith(("librust", "libstd-", "libLLVM", "libcore-")):
                raise ValueError("stage1 does not contain compiler dependency " + name)
            else:
                system.add(name)
    with tempfile.TemporaryDirectory(dir=prefix) as directory:
        staging = Path(directory)
        for dest, source in files.items():
            target = staging / dest
            target.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(source, target)
            require_host(target, host)
            subprocess.run([strip, "--strip-unneeded", target], check=True)
            target.chmod(0o755)
        os.link(staging / "bin/wrrs", staging / "bin/rustc")
        for item in [*files, "bin/rustc"]:
            target = prefix / item
            target.parent.mkdir(parents=True, exist_ok=True)
            os.replace(staging / item, target)
    return files, sorted(system)


def package_release(files, prefix, output, system, host="linux-x86_64"):
    sys.path.insert(0, str(HERE.parent))
    from package_native import package

    packages, artifacts = {}, {}
    for path in sorted(files):
        if path == "bin/wrrs":
            key, targets = "wrrs", ["bin/wrrs", "bin/rustc"]
        else:
            key, targets = "wrrs-" + re.sub("[^a-z0-9+-]", "-", Path(path).name.lower()), [path]
        archive = output / (key + ".tar.xz")
        metadata = package(prefix / path, key, archive, host=host)
        immutable = output / (key + "-" + metadata["compressed_sha256"][:20] + ".tar.xz")
        os.replace(archive, immutable)
        packages[key] = dict(metadata, path=f"bin/packages/{host}/wrrs/{immutable.name}")
        artifacts[key] = targets
    descriptor = output / "rust-packages.json"
    descriptor.write_text(json.dumps(dict(host=host, packages=packages, artifacts=artifacts, system_libraries=system),
                                     indent=2, sort_keys=True) + "\n")
    print(descriptor)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--work", required=True, type=Path)
    parser.add_argument("--prefix", required=True, type=Path, help="write bin/wrrs, bin/rustc and the compiler libraries")
    group = parser.add_mutually_exclusive_group()
    group.add_argument("--stage0-archives", type=Path, help="use previously downloaded official rustc, rust-std and Cargo archives")
    group.add_argument("--rust-bin", type=Path, help="an installed official stage0 bin directory")
    parser.add_argument("--download-cache", type=Path, help="verified upstream distribution cache")
    parser.add_argument("--host", choices=HOSTS, help="native package ABI (defaults to the build machine)")
    for name in ("cc", "cxx", "ar", "linker"):
        parser.add_argument("--target-" + name, type=Path, help="tool for the selected compiler host")
    parser.add_argument("--strip", default="strip", help="native or cross-platform strip executable")
    parser.add_argument("--jobs", type=int, default=4)
    parser.add_argument("--sysroots", action="store_true",
                        help="also build and install the sixteen Rust standard libraries")
    parser.add_argument("--packages", type=Path, help="also write verified single-ELF release archives and a manifest fragment")
    args = parser.parse_args()
    build_host = current_host()
    if build_host not in HOSTS:
        parser.error("the wrrs source build requires a supported Linux host")
    host = args.host or build_host
    tools = {name: path.resolve(strict=True) for name in ("cc", "cxx", "ar", "linker")
             if (path := getattr(args, "target_" + name)) is not None}
    if build_host != host:
        if args.sysroots:
            parser.error("build the shared guest sysroots on a host that can execute wrrs")
        if set(tools) != {"cc", "cxx", "ar", "linker"}:
            parser.error("a cross build needs --target-cc, --target-cxx, --target-ar and --target-linker")
    work, prefix = args.work.resolve(), args.prefix.resolve()
    if work.is_relative_to(SRC) or prefix.is_relative_to(SRC) or args.jobs < 1:
        parser.error("use positive --jobs and stage build artifacts outside the editable Rust source")
    work.mkdir(parents=True, exist_ok=True)
    prefix.mkdir(parents=True, exist_ok=True)
    temp = work / "tmp"
    temp.mkdir(exist_ok=True)
    os.environ.update(TMPDIR=str(temp), TMP=str(temp), TEMP=str(temp), CARGO_HOME=str(work / "cargo-home"),
                      CARGO_NET_OFFLINE="true", RUSTUP_AUTO_INSTALL="0", PYTHONDONTWRITEBYTECODE="1",
                      SOURCE_DATE_EPOCH="1787011200", LC_ALL="C", TZ="UTC")
    if args.rust_bin:
        rust_bin = args.rust_bin.resolve()
    else:
        rust_bin = install_stage0(args.stage0_archives, work, args.download_cache or work / "downloads",
                                    HOSTS[build_host][0])
    config = write_config(work, rust_bin, build_host, host, tools)
    # An official stage0 can build the compiler for its own machine. The
    # cross-host standard library needs the in-tree build-host compiler first.
    stage = 1 if host == build_host else 2
    subprocess.run([sys.executable, "-B", SRC / "x.py", "build", "--config", config, "--stage", str(stage),
                    "--jobs", str(args.jobs), "compiler/rustc"], cwd=SRC, check=True)
    files, system = publish_runtime(work / "build" / HOSTS[host][0] / f"stage{stage}", prefix, host, args.strip)
    if args.sysroots:
        subprocess.run([sys.executable, "-I", "-B", HERE / "build_sysroots.py", "--sdk", prefix,
                        "--rust-bin", rust_bin, "--work", work / "stdlib", "--output", prefix,
                        "--matrix", "--jobs", str(args.jobs)], check=True)
        subprocess.run([sys.executable, "-I", "-B", HERE / "bundle.py", "--sdk", prefix], check=True)
    if args.packages:
        target = args.packages.resolve()
        target.mkdir(parents=True, exist_ok=True)
        package_release(files, prefix, target, system, host)


if __name__ == "__main__":
    try:
        main()
    except (OSError, ValueError, KeyError, tarfile.TarError, subprocess.CalledProcessError) as error:
        sys.exit(f"wrrs rebuild failed: {error}")
