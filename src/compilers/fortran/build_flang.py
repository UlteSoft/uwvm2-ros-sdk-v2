"""Build WASM-only Flang and its IR adapter from the SDK's embedded LLVM source."""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import subprocess
import sys

HERE = Path(__file__).resolve().parent
HOSTS = ("linux-x86_64", "linux-i686", "linux-aarch64", "linux-arm", "linux-armhf")
LINUX_32BIT_HOSTS = {"linux-i686", "linux-arm", "linux-armhf"}
TOOLS = ("flang", "wros-flang-mte")


def assemble(source):
    """Create the LLVM sibling layout without duplicating vendored sources."""
    source.mkdir(parents=True, exist_ok=True)

    def link(path, original):
        if not path.is_symlink() or path.resolve() != original:
            path.symlink_to(original, target_is_directory=original.is_dir())

    for tree in (HERE.parent / "cc/llvm-project", HERE / "llvm-project"):
        for project in tree.iterdir():
            name = source / project.name
            if project.is_dir():
                # Project roots must be directories so paths containing
                # project/../sibling resolve inside the assembled tree.
                if name.is_symlink():
                    raise ValueError(f"expected an assembled project directory at {name}")
                name.mkdir(exist_ok=True)
                for entry in project.iterdir():
                    link(name / entry.name, entry)
            else:
                link(name, project)


def build(args):
    work = args.work.resolve()
    source, binary = work / "source", work / "build"
    assemble(source)
    release_flags = "-Os -DNDEBUG -g0"
    if args.host == "linux-arm":
        release_flags += " -march=armv5te -mfloat-abi=soft"
    options = {
        "CMAKE_BUILD_TYPE": "Release",
        "CMAKE_C_FLAGS_RELEASE": release_flags,
        "CMAKE_CXX_FLAGS_RELEASE": release_flags,
        "CMAKE_DISABLE_PRECOMPILE_HEADERS": "ON",
        "LLVM_ENABLE_PROJECTS": "clang;mlir;flang",
        "LLVM_EXTERNAL_PROJECTS": "wros-flang-mte",
        "LLVM_EXTERNAL_WROS_FLANG_MTE_SOURCE_DIR": HERE / "host-ir-tool",
        "LLVM_TARGETS_TO_BUILD": "WebAssembly",
        "LLVM_DEFAULT_TARGET_TRIPLE": "wasm32-unknown-wasip1",
        "LLVM_ENABLE_ASSERTIONS": "ON",
        "LLVM_ENABLE_BINDINGS": "OFF",
        "LLVM_ENABLE_ZLIB": "OFF",
        "LLVM_ENABLE_ZSTD": "OFF",
        "LLVM_ENABLE_LIBXML2": "OFF",
        "LLVM_INCLUDE_TESTS": "OFF",
        "LLVM_INCLUDE_EXAMPLES": "OFF",
        "LLVM_INCLUDE_BENCHMARKS": "OFF",
        "LLVM_INCLUDE_DOCS": "OFF",
        "LLVM_APPEND_VC_REV": "OFF",
        "LLVM_PARALLEL_LINK_JOBS": "1",
        "CLANG_ENABLE_CIR": "OFF",
        "CLANG_INCLUDE_TESTS": "OFF",
        "MLIR_INCLUDE_TESTS": "OFF",
        "FLANG_INCLUDE_TESTS": "OFF",
        "FLANG_ENABLE_WROS_32BIT_HOST": "ON" if args.host in LINUX_32BIT_HOSTS else "OFF",
        "FLANG_ENABLE_FLANG_RT": "OFF",
        "Python3_EXECUTABLE": sys.executable,
    }
    for variable, path in (("CMAKE_C_COMPILER", args.cc), ("CMAKE_CXX_COMPILER", args.cxx),
                           ("CMAKE_TOOLCHAIN_FILE", args.cmake_toolchain),
                           ("LLVM_NATIVE_TOOL_DIR", args.native_tools)):
        if path:
            options[variable] = path.absolute()
    subprocess.run([args.cmake, "-S", source / "llvm", "-B", binary, "-G", "Ninja",
                    *(f"-D{name}={value}" for name, value in options.items())], check=True)
    if args.configure_only:
        return
    subprocess.run([args.cmake, "--build", binary, "--parallel", str(args.jobs),
                    "--target", *TOOLS], check=True)
    if args.package_dir:
        sys.path.insert(0, str(HERE.parent))
        from package_native import package

        root = args.package_dir.resolve() / args.host / "wrf"
        packages = {}
        for name in TOOLS:
            entry = package(binary / "bin" / name, name, root / (name + ".tar.xz"), host=args.host)
            path = root / (name + "-" + entry["compressed_sha256"][:20] + ".tar.xz")
            (root / (name + ".tar.xz")).replace(path)
            packages[name] = dict(entry, host=args.host, path=f"bin/packages/{args.host}/wrf/{path.name}")
        source = (HERE / "upstream.json").read_bytes()
        record = dict(schema=1, host=args.host, upstream_llvm=json.loads(source)["commit"],
                      source_record_sha256=sha256(source).hexdigest(), packages=packages)
        (root / "fortran.json").write_text(json.dumps(record, indent=2) + "\n")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--work", required=True, type=Path)
    parser.add_argument("--cmake", default="cmake")
    parser.add_argument("--cc", type=Path)
    parser.add_argument("--cxx", type=Path)
    parser.add_argument("--cmake-toolchain", type=Path, help="Linux cross build toolchain file")
    parser.add_argument("--native-tools", type=Path, help="native LLVM, MLIR and Clang TableGen tools")
    parser.add_argument("--jobs", type=int, choices=range(1, 33), metavar="1..32", default=4)
    parser.add_argument("--configure-only", action="store_true")
    parser.add_argument("--host", choices=HOSTS)
    parser.add_argument("--package-dir", type=Path)
    args = parser.parse_args()
    if args.package_dir and (not args.host or args.configure_only):
        parser.error("--package-dir requires a complete build and an explicit --host")
    try:
        build(args)
    except (OSError, ValueError, subprocess.CalledProcessError) as exc:
        parser.exit(1, f"build_flang: {exc}\n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
