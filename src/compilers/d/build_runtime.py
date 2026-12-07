"""Build and record druntime and Phobos against an installed WASIp1 sysroot."""
from __future__ import annotations

import argparse
import errno
import json
from pathlib import Path
import subprocess
import sys
import tempfile


sys.path.insert(0, str(Path(__file__).resolve().parent))
from wrd import (DRUNTIME, HERE, PHOBOS, RELEASE, RUNTIME_FORMAT, Toolchain,
                 add_profile_arguments, digest, selected_profile)


RUNTIME_OPTIONS = ("-w", "-de", "-preview=dip1000", "-preview=dtorfields", "-preview=fieldwise", "-O1", "-release")
DRUNTIME_EXCLUDED = {"test_runner.d", "rt/alloca.d", "rt/cmath2.d", "rt/deh_win32.d", "rt/llmath.d",
                     "rt/memset.d", "rt/sections_osx_x86.d", "rt/sections_osx_x86_64.d", "rt/sections_solaris.d"}


def druntime_modules(root):
    # Follow LDC's upstream runtime/CMakeLists.txt WASI source set.
    for path in sorted(root.rglob("*.d")):
        relative = path.relative_to(root)
        parts = relative.parts
        if parts[:2] == ("core", "sys") and len(parts) >= 4 and parts[2] != "posix":
            continue
        if relative.as_posix() not in DRUNTIME_EXCLUDED:
            yield relative


def phobos_modules(root):
    for directory in ("etc", "std"):
        for path in sorted((root / directory).rglob("*.d")):
            relative = path.relative_to(root)
            if relative.parts[:2] != ("std", "windows"):
                yield relative


def build_druntime(tc, work):
    objects = [work / "druntime.o", work / "errno.o", work / "eh_asm.o"]
    tc.compile_d(list(druntime_modules(tc.druntime)), objects[0], work,
                 options=RUNTIME_OPTIONS, cwd=tc.druntime)
    tc.compile_c(tc.druntime / "core/stdc/errno.c", objects[1], work)
    tc.compile_c(tc.druntime / "ldc/eh_asm.S", objects[2], work)
    if tc.profile.mte:
        objects.append(work / "wasip1_gc.o")
        tc.compile_c(HERE / "wasip1_gc.c", objects[-1], work)
    return objects


def build_phobos(tc, work):
    objects = [work / "phobos.o"]
    tc.compile_d(list(phobos_modules(tc.phobos)), objects[0], work,
                 options=RUNTIME_OPTIONS, cwd=tc.phobos)
    zlib = tc.phobos / "etc/c/zlib"
    for source in sorted(zlib.glob("*.c")):
        output = work / ("zlib-" + source.stem + ".o")
        tc.compile_c(source, output, work, "-DHAVE_UNISTD_H=1")
        objects.append(output)
    return objects


def build(tc, *, druntime_only=False):
    dst = tc.runtime
    dst.parent.mkdir(parents=True, exist_ok=True)
    if dst.exists():
        tc.runtime_archives(druntime_only=druntime_only, require_collector_receipt=True)
        return
    with tempfile.TemporaryDirectory(dir=dst.parent, prefix="d-runtime-") as temporary:
        work = Path(temporary)
        package = work / "ready"
        package.mkdir()
        builders = [(DRUNTIME, build_druntime)]
        if not druntime_only:
            builders.append((PHOBOS, build_phobos))
        archives = {}
        for name, compiler in builders:
            archive = package / name
            objects = compiler(tc, work)
            tc.run([tc.ar, "rcsD", archive, *objects], work)
            archives[name] = digest(archive)
            for path in objects:
                path.unlink()
        receipt = {"format": RUNTIME_FORMAT, "ldc_release": RELEASE,
                   "profile": tc.profile.to_dict(), "source_sha256": tc.source_sha256,
                   "sysroots_sha256": tc.sysroot_sha256,
                   "archives": archives}
        if tc.profile.mte:
            receipt["memtag_gc_sha256"] = digest(HERE / "wasip1_gc.c")
        if tc.stack_tagging_options:
            receipt["stack_tagging_options"] = list(tc.stack_tagging_options)
            receipt["producer_sha256"] = {
                "ldc": digest(tc.ldc),
                "ir_adapter": digest(tc.prepare_ir),
                "clang": digest(Path(tc.ir_cc[0])),
            }
        (package / "runtime.json").write_text(json.dumps(receipt, indent=2, sort_keys=True) + "\n")
        try:
            package.rename(dst)
        except OSError as error:
            if error.errno not in (errno.EEXIST, errno.ENOTEMPTY):
                raise
            tc.runtime_archives(druntime_only=druntime_only, require_collector_receipt=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    add_profile_arguments(parser)
    parser.add_argument("--druntime-only", action="store_true")
    args = parser.parse_args()
    try:
        sdk = args.sdk.resolve(strict=True)
        prefix = (args.d_toolchain or sdk / "share/toolchains/d").resolve(strict=True)
        build(Toolchain(sdk, prefix, selected_profile(args)), druntime_only=args.druntime_only)
    except (OSError, ValueError, KeyError, subprocess.CalledProcessError) as error:
        parser.exit(1, f"D runtime build: {error}\n")


if __name__ == "__main__":
    main()
