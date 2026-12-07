"""Rebuild the CPython target archive from the editable release and link the shared guest."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import shlex
import shutil
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from link import RuntimeLayout, backend, guest_profile, link

BUILTINS = {
    "array", "binascii", "cmath", "math", "unicodedata",
    "_bisect", "_blake2", "_contextvars", "_csv", "_decimal", "_heapq", "_hmac",
    "_json", "_md5", "_pickle", "_queue", "_random", "_sha1", "_sha2", "_sha3",
    "_statistics", "_struct",
}


def cold_archive(sdk, work, jobs, cc_sdk, profile, freezer):
    """Build the matching native freezer and target libpython with the installed WasmMTE compiler."""
    cc, producer, tools, env = backend(sdk, cc_sdk, profile)
    layout = RuntimeLayout(profile)
    runtime = sdk / "src/runtimes/cpython"
    source = work / "Python-3.14.8"
    shutil.copytree(runtime / "upstream", source)
    source_index = (runtime / "upstream.sha256").read_bytes()
    locked = {name: checksum for checksum, name in (line.split("  ", 1) for line in source_index.decode().splitlines())}
    actual = {p.relative_to(source).as_posix(): hashlib.sha256(p.read_bytes()).hexdigest()
              for p in source.rglob("*") if p.is_file()}
    if actual != locked:
        raise ValueError("the CPython source tree differs from its release index")
    native, target = work / "native", work / "target"
    (target / "Modules").mkdir(parents=True)
    env.update(TMPDIR=str(work), SOURCE_DATE_EPOCH="1790812800", PYTHONDONTWRITEBYTECODE="1")
    host = dict(env, PATH="/usr/bin:/bin", CC="/usr/bin/cc", AR="/usr/bin/ar",
                RANLIB="/usr/bin/ranlib", CFLAGS="-O2")
    configure = ["/bin/sh", source / "configure", "--without-ensurepip", "--disable-test-modules"]
    if freezer is None:
        native.mkdir()
        subprocess.run(configure, cwd=native, env=host, check=True)
        subprocess.run(["make", f"-j{jobs}", "python"], cwd=native, env=host, check=True)
        freezer = native / "python"
    version = subprocess.check_output([freezer, "-IB", "-c", "import sys; print(sys.version.split()[0])"],
                                      env=host, cwd=work, text=True).strip()
    if version != "3.14.8":
        raise ValueError("the CPython release requires a 3.14.8 build interpreter")
    modules = re.findall(r"^@MODULE_\w+_TRUE@(\w+) ", (source / "Modules/Setup.stdlib.in").read_text(), re.M)
    if not {"_socket", "_ctypes"} <= set(modules):
        raise ValueError("unexpected upstream extension inventory")
    (target / "Modules/Setup.local").write_text("*disabled*\n" + "\n".join(sorted(set(modules) - BUILTINS)) + "\n")
    flags = ["-O3", "-g", "-Wno-unused-command-line-argument", f"-ffile-prefix-map={sdk}=/wros/sdk",
             f"-ffile-prefix-map={work}=/wros/build", f"-ffile-prefix-map={tools}=/wros/toolchain",
             "-fdebug-compilation-dir=/wros/build"]
    if profile.mte:
        flags.append("-DUWROS_WASM_MTE=1")
    for option, logical in (("--sysroot=", "/wros/sysroot"), ("-resource-dir=", "/wros/resource")):
        actual = next(arg[len(option):] for arg in cc if arg.startswith(option))
        flags.append(f"-ffile-prefix-map={actual}={logical}")
    guest = dict(env, CC=shlex.join(cc), AR=str(tools / "bin/llvm-ar"),
                 RANLIB=shlex.join([str(tools / "bin/llvm-ar"), "s"]), READELF="/usr/bin/readelf",
                 CONFIG_SITE=str(source / "Tools/wasm/wasi/config.site-wasm32-wasi"),
                 PKG_CONFIG_LIBDIR="/nonexistent", CFLAGS=shlex.join(flags), ac_cv_func_dlopen="no",
                 LDFLAGS="-Wl,-z,stack-size=8388608 -Wl,--threads=1")
    machine = subprocess.check_output(["/usr/bin/cc", "-dumpmachine"], env=host, text=True).strip()
    subprocess.run([*configure, f"--host=wasm{profile.address_bits}-unknown-wasip1", "--build=" + machine,
                    "--with-build-python=" + str(freezer), "--enable-wasm-pthreads" if profile.threads else "--disable-wasm-pthreads", "--without-pymalloc",
                    "--without-mimalloc", "--prefix=/wros/python"], cwd=target, env=guest, check=True)
    subprocess.run(["make", f"-j{jobs}", "-f", "Makefile", "-f", HERE / "runtime_paths.mk",
                    "UWVM_PYTHON_LOGICAL_SOURCE=/wros/python", "libpython3.14.a"], cwd=target, env=guest, check=True)
    subprocess.run([freezer, "-I", "-B", HERE / "freeze_encodings.py", "--source", source,
                    "--out", target / "frozen.h"], cwd=target, env=host, check=True)
    products = {}
    for name in ("libpython3.14.a", "pyconfig.h", "frozen.h"):
        out = sdk / (layout.lib if name.endswith(".a") else layout.config) / name
        out.parent.mkdir(parents=True, exist_ok=True)
        products[name] = hashlib.sha256((target / name).read_bytes()).hexdigest()
        # Replace each staged inode. Installer inputs may be hard-linked to its immutable cache.
        os.replace(target / name, out)
    receipt = {"source_index_sha256": hashlib.sha256(source_index).hexdigest(),
               "compiler_sha256": producer["compiler_sha256"], "closure_sha256": producer["closure_sha256"],
               "profile": producer["profile"], "extracted": products}
    pending = work / "producer.json"
    pending.write_text(json.dumps(receipt, indent=2) + "\n")
    (sdk / layout.producer).parent.mkdir(parents=True, exist_ok=True)
    os.replace(pending, sdk / layout.producer)


def check_shared(sdk, cc_sdk, directory, profile):
    """Verify that the installed shared guest was built from this profile and compiler."""
    from compiler import digest
    from imports import inspect
    layout = RuntimeLayout(profile)
    guest = directory / layout.shared.name
    record = json.loads(guest.with_suffix(".json").read_bytes())
    layouts = []
    imports = inspect(guest.read_bytes(), memory_layouts=layouts)
    _, producer, _, _ = backend(sdk, cc_sdk, profile)
    library = json.loads((sdk / layout.producer).read_bytes())
    if (record["sha256"] != digest(guest) or record["bytes"] != guest.stat().st_size or record["imports"] != imports
            or layouts != [(profile.address_bits, profile.adm_bits, profile.mte, 16)]
            or producer["profile"] != library["profile"] or record["profile"] != library["profile"]
            or record["link_closure_sha256"] != producer["closure_sha256"]
            or record["libpython_sha256"] != library["extracted"]["libpython3.14.a"]):
        raise ValueError("shared CPython differs from its module or library receipt")
    return {"sha256": record["sha256"], "profile": record["profile"]}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--sdk", type=Path, required=True, help="isolated SDK staging prefix")
    parser.add_argument("--cc-sdk", type=Path, help="standalone verified C SDK, default SDK/libexec/cpython-c")
    parser.add_argument("--work", type=Path, help="private build directory")
    parser.add_argument("--target", choices=("wasm32", "wasm64", "wasm64_adm16"), default="wasm64_adm16")
    parser.add_argument("--eh", action=argparse.BooleanOptionalAction, default=True)
    parser.add_argument("--threads", action=argparse.BooleanOptionalAction, default=False)
    parser.add_argument("--mte", action=argparse.BooleanOptionalAction)
    parser.add_argument("--build-python", type=Path, help="existing native release-matched freezer")
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--from-source", action="store_true", help="build libpython and config headers in --sdk before linking")
    mode.add_argument("--check-shared", type=Path, metavar="DIR", help="verify a shared Wasm and JSON receipt and report link status")
    parser.add_argument("--output-dir", type=Path, help="publish the shared Wasm and receipt to a new directory")
    parser.add_argument("--jobs", type=int, default=2)
    opts = parser.parse_args()
    if opts.jobs < 1:
        parser.error("--jobs must be positive")
    sdk = opts.sdk.resolve()
    cc_sdk = opts.cc_sdk.resolve() if opts.cc_sdk else None
    profile = guest_profile(sdk, cc_sdk, opts.target, opts.threads, opts.mte, opts.eh)
    layout = RuntimeLayout(profile)
    if opts.check_shared:
        if opts.output_dir:
            parser.error("--output-dir is a build option")
        print(json.dumps(check_shared(sdk, cc_sdk, opts.check_shared, profile)))
        return
    if opts.work is None:
        parser.error("--work is required for a build")
    opts.work.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=opts.work.resolve(), prefix="cpython-") as scratch:
        work = Path(scratch)
        if opts.from_source:
            cold_archive(sdk, work, opts.jobs, cc_sdk, profile,
                         opts.build_python.resolve(strict=True) if opts.build_python else None)
        destination = opts.output_dir.resolve() if opts.output_dir else (sdk / layout.shared).parent
        destination.parent.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory(dir=destination.parent, prefix=".cpython-") as staging:
            release = Path(staging) / "release"
            guest = release / layout.shared.name
            record = link(sdk, guest, "generic", cc_sdk=cc_sdk, profile=profile)
            receipt = guest.with_suffix(".json")
            receipt.write_text(json.dumps(record, indent=2) + "\n")
            if opts.output_dir or not destination.exists():
                release.rename(destination)
            else:
                os.replace(guest, destination / guest.name)
                os.replace(receipt, destination / receipt.name)


if __name__ == "__main__":
    try:
        main()
    except (OSError, ValueError, subprocess.CalledProcessError) as error:
        sys.exit("CPython build failed: " + str(error))
