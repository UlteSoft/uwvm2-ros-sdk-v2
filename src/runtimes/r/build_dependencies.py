"""Build the static compression and Unicode regex libraries used by GNU R on WASIp1."""
import argparse
from concurrent.futures import ThreadPoolExecutor
import hashlib
import json
from pathlib import Path
import re
import shlex
import shutil
import subprocess
import sys


HERE = Path(__file__).resolve().parent
ZLIB_UNITS = ("adler32", "compress", "crc32", "deflate", "gzclose", "gzlib",
              "gzread", "gzwrite", "infback", "inffast", "inflate", "inftrees",
              "trees", "uncompr", "zutil")
BZIP_UNITS = ("blocksort", "huffman", "crctable", "randtable", "compress", "decompress", "bzlib")


def digest(path):
    with path.open("rb") as f:
        return hashlib.file_digest(f, "sha256").hexdigest()


def verify(root, entries):
    for name, expected in entries.items():
        if digest(root / name) != expected:
            raise ValueError(f"unexpected dependency source {root / name}")


def check_borrowed(runtime, directory, prefix):
    """Verify the upstream base and any recorded WROS change to a borrowed file."""
    entries = {name[len(prefix):]: value for value, name in
               (line.split("  ", 1) for line in (runtime / "upstream.sha256").read_text().splitlines())
               if name.startswith(prefix)}
    if not entries:
        raise ValueError(f"no release provenance for {directory}")
    changes = json.loads((runtime / "upstream.json").read_bytes()).get("local_source_modifications", {})
    for name, change in changes.items():
        if name.startswith(prefix):
            short = name[len(prefix):]
            if entries.get(short) != change["upstream_sha256"]:
                raise ValueError(f"unexpected upstream base for {name}")
            entries[short] = change["modified_sha256"]
    compiled = {p.name for p in directory.iterdir() if p.suffix in (".c", ".h")}
    if not compiled <= entries.keys():
        raise ValueError(f"unrecorded library source in {directory}")
    verify(directory, {name: entries[name] for name in compiled})


def build(sdk, target, eh, threads, mte, work, jobs):
    sys.path.insert(0, str(sdk / "install"))
    from compiler import compiler_environment, make_command
    from guest_profile import Profile
    from portable_cc import prepare

    profile = Profile.for_target(target, threads=threads, mte=mte, exceptions="eh" if eh else "noeh")
    toolchain, receipt = prepare(sdk, language="c", profile=profile)
    cc, compiler_info = make_command(toolchain, [receipt], profile, "c", ["-c"], verify=True, sjlj=eh)
    cc.remove("-c")
    env = compiler_environment(toolchain)
    ar = toolchain / "bin/llvm-ar"
    work.mkdir(parents=True, exist_ok=True)
    include, lib = work / "include", work / "lib"
    include.mkdir(exist_ok=True)
    lib.mkdir(exist_ok=True)
    flags = ["-O2", "-g0", "-ffunction-sections", "-fdata-sections", "-Wno-unused-command-line-argument"]
    deps = HERE / "dependencies"
    for name, source in json.loads((deps / "sources.json").read_bytes()).items():
        verify(deps / name, source["files"])
    tcl, php = HERE.parent / "tcl", HERE.parent / "php"
    zlib = tcl / "upstream/compat/zlib"
    pcre = php / "upstream/ext/pcre/pcre2lib"
    check_borrowed(tcl, zlib, "compat/zlib/")
    check_borrowed(php, pcre, "ext/pcre/pcre2lib/")

    def run(argv):
        subprocess.run(list(map(str, argv)), cwd=work, env=env, check=True)

    def compile_library(name, source, units, extra, headers):
        objects = work / (name + "-objects")
        objects.mkdir(exist_ok=True)
        def compile_unit(unit):
            dest = objects / (unit + ".o")
            run([*cc, *flags, *extra, "-I", source, "-c", source / (unit + ".c"), "-o", dest])
            return dest
        with ThreadPoolExecutor(max_workers=jobs) as pool:
            members = list(pool.map(compile_unit, units))
        archive = work / (name + ".new.a")
        archive.unlink(missing_ok=True)
        run([ar, "rcsD", archive, *members])
        archive.replace(lib / ("lib" + name + ".a"))
        for header in headers:
            shutil.copyfile(source / header, include / header)

    compile_library("z", zlib, ZLIB_UNITS, ["-DHAVE_UNISTD_H"], ("zlib.h", "zconf.h"))
    compile_library("bz2", deps / "bzip2", BZIP_UNITS, [], ("bzlib.h",))

    # PHP vendors PCRE2 10.44 with its character tables. Compile the same
    # standalone library units with PCRE2's generic configuration for WASI.
    config_file = php / "upstream/ext/pcre/config0.m4"
    expected_manifest = (f"{digest(config_file)}  ext/pcre/config0.m4")
    if expected_manifest not in (php / "upstream.sha256").read_text().splitlines():
        raise ValueError("PCRE2 source list differs from the PHP release")
    source_list = re.search(r'pcrelib_sources=m4_normalize\(\["([^"]+)"\]\)', config_file.read_text())
    if not source_list:
        raise ValueError("missing PCRE2 library list in the pinned PHP release")
    units = [Path(part).stem for part in source_list[1].split()]
    compile_library("pcre2-8", pcre, units, ["-include", deps / "pcre2/config.h.generic",
            "-DPCRE2_CODE_UNIT_WIDTH=8", "-DSUPPORT_PCRE2_8", "-DSUPPORT_UNICODE",
            "-DHAVE_MEMMOVE", "-DHAVE_STDLIB_H", "-DPCRE2_STATIC"], ("pcre2.h",))

    xz = deps / "xz"
    xz_build = work / "xz-build"
    ranlib = work / "llvm-ranlib"
    if not ranlib.exists():
        ranlib.symlink_to(ar)
    run(["cmake", "-S", xz, "-B", xz_build, "-G", "Ninja", "-DCMAKE_SYSTEM_NAME=Generic",
         f"-DCMAKE_SYSTEM_PROCESSOR=wasm{profile.address_bits}", "-DCMAKE_C_COMPILER=" + str(cc[0]),
         "-DCMAKE_C_FLAGS=" + shlex.join(map(str, [*cc[1:], *flags])), "-DCMAKE_AR=" + str(ar),
         "-DCMAKE_RANLIB=" + str(ranlib), "-DBUILD_SHARED_LIBS=OFF", "-DBUILD_TESTING=OFF",
         "-DXZ_TOOL_XZ=OFF", "-DXZ_TOOL_XZDEC=OFF", "-DXZ_TOOL_LZMADEC=OFF",
         "-DXZ_TOOL_LZMAINFO=OFF", "-DXZ_TOOL_SCRIPTS=OFF", "-DXZ_NLS=OFF", "-DXZ_DOC=OFF",
         "-DXZ_THREADS=no"])
    run(["cmake", "--build", xz_build, "--target", "liblzma", "--parallel", jobs])
    shutil.copyfile(xz_build / "liblzma.a", lib / "liblzma.a")
    shutil.copyfile(xz / "src/liblzma/api/lzma.h", include / "lzma.h")
    shutil.copytree(xz / "src/liblzma/api/lzma", include / "lzma", dirs_exist_ok=True)
    result = {"profile": profile.to_dict(), "compiler": compiler_info,
              "archives": {f.name: digest(f) for f in sorted(lib.glob("*.a"))}}
    (work / "dependencies.json").write_text(json.dumps(result, indent=2) + "\n")
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--sdk", type=Path, required=True, help="installed C SDK prefix")
    parser.add_argument("--target", default="wasm64_adm16")
    parser.add_argument("--threads", action=argparse.BooleanOptionalAction, default=False)
    parser.add_argument("--eh", action=argparse.BooleanOptionalAction, default=True)
    parser.add_argument("--mte", action=argparse.BooleanOptionalAction, default=None)
    parser.add_argument("--work", type=Path, required=True)
    parser.add_argument("--jobs", type=int, default=1)
    args = parser.parse_args()
    if args.jobs < 1:
        parser.error("--jobs must be positive")
    build(args.sdk.resolve(strict=True), args.target, args.eh, args.threads, args.mte,
          args.work.resolve(), args.jobs)


if __name__ == "__main__":
    main()
