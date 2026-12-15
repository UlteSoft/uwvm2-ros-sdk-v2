"""Cross-build the standalone GNU R evaluator with WROS Clang, Flang and WASI Preview 1."""
import argparse
import hashlib
import json
from pathlib import Path
import platform
import re
import shlex
import shutil
import subprocess
import sys

HERE = Path(__file__).resolve().parent
SOURCE = HERE / "upstream"
EMULATED = ("getpid", "mman", "process-clocks", "signal")


def digest(path):
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def verify_sources():
    """Verify the R release files and each published local replacement before configuring."""
    identity = json.loads((HERE / "upstream.json").read_bytes())
    changes = identity["local_source_modifications"]
    originals = {name: checksum for checksum, name in
                 (line.split("  ", 1) for line in (HERE / "upstream.sha256").read_text().splitlines())}
    if len(originals) != identity["selected_files"] or not changes.keys() <= originals.keys():
        raise ValueError("inconsistent R source inventory")
    for name, original in originals.items():
        change = changes.get(name)
        if change and change["upstream_sha256"] != original:
            raise ValueError(f"local R patch has a different upstream base: {name}")
        expected = change["modified_sha256"] if change else original
        if digest(SOURCE / name) != expected:
            raise ValueError(f"R source differs from its release record: {name}")
    return identity["commit"]


def producer_sources():
    """Identify the exact port and recipes needed to reproduce this interpreter."""
    names = ("build_runtime.py", "build_dependencies.py", "build_blas.py", "configure_fortran.py",
             "embed_base.py", "project.c", "project_read.S", "project.py", "wasi/posix.c", "wasi/posix.h",
             "upstream.sha256", "upstream.json", "dependencies/sources.json")
    return {name: digest(HERE / name) for name in names}


def verify_image(data, profile, *, robot_state=False):
    from artifacts import sections
    from imports import inspect
    from project import EMPTY, embed

    layouts, functions, memories = [], {}, {}
    imports = inspect(data, memory_layouts=layouts, defined_function_exports=functions,
                      defined_memory_exports=memories, memory_details=True)
    if (profile.exceptions != "eh" or profile.wasm_version != "3.0" or
            layouts != [(profile.address_bits, profile.adm_bits, profile.mte, 16)] or
            functions.get("_start") != ([], []) or
            not any(data[start] == 13 and body.uint() for start, _, _, body in sections(data)) or
            embed(data, EMPTY) != data):
        raise ValueError("GNU R command entry, memory layout, EH or project slot differs from its profile")
    allowed = set()
    if robot_state:
        import runpy
        allowed = runpy.run_path(str(HERE.parents[2] / "platform/robot_state/runtime_imports.py"))["session_imports"](imports)
    owners = []
    for item in imports:
        key = item["module"], item["name"]
        if item["kind"] == 0 and (item["module"] == "wasi_snapshot_preview1" or key in allowed):
            continue
        if profile.threads and key == ("env", "memory") and item["kind"] == 2:
            owners.append(item["memory"])
        elif not (profile.threads and key == ("wasi", "thread-spawn") and item["kind"] == 0
                  and (item["params"], item["results"]) == (["i32"], ["i32"])):
            raise ValueError(f"unexpected GNU R import {key[0]}.{key[1]}")
    worker = functions.get("wasi_thread_start")
    if profile.threads:
        pages = 1 << (min(profile.address_bits - profile.adm_bits, 48) - 16)
        if (len(owners) != 1 or not owners[0]["shared"] or owners[0]["maximum"] != pages
                or not 0 < owners[0]["minimum"] <= pages or worker != (["i32", "i32"], [])):
            raise ValueError("threaded GNU R requires bounded imported env.memory and wasi_thread_start(i32, i32)")
    elif memories.get("memory", {}).get("shared") is not False or worker is not None:
        raise ValueError("single-thread GNU R requires its own memory and command entry")
    return imports


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--sdk", type=Path, required=True, help="installed C SDK")
    p.add_argument("--wrf", type=Path, required=True, help="installed bin/wrf.py")
    p.add_argument("--dependencies", type=Path, required=True, help="output of build_dependencies.py")
    p.add_argument("--blas", type=Path, required=True, help="sealed output of build_blas.py")
    p.add_argument("--work", type=Path, required=True)
    p.add_argument("--target", default="wasm64_adm16")
    p.add_argument("--mte", action=argparse.BooleanOptionalAction, default=None)
    p.add_argument("--eh", action=argparse.BooleanOptionalAction, default=True)
    p.add_argument("--threads", action=argparse.BooleanOptionalAction, default=False)
    p.add_argument("--jobs", type=int, default=1)
    p.add_argument("--robot-state", action="store_true", help="register the static observer in the embedding DLL")
    args = p.parse_args()
    if not args.eh:
        p.error("GNU R nonlocal exits require native Wasm EH")
    if args.jobs < 1:
        p.error("--jobs must be positive")
    sdk, wrf, deps, blas = (v.resolve(strict=True) for v in
                             (args.sdk, args.wrf, args.dependencies, args.blas))
    work = args.work.resolve()
    work.mkdir(parents=True, exist_ok=True)
    sys.path[:0] = [str(HERE), str(sdk / "install")]
    from embed_base import embed
    from project import data_count, reserve
    from compiler import compiler_environment, make_command
    from frontend import shared_memory_link_flags
    from guest_profile import Profile
    from portable_cc import prepare

    revision = verify_sources()
    profile = Profile.for_target(args.target, threads=args.threads, mte=args.mte, exceptions="eh")
    toolchain, receipt = prepare(sdk, language="c", profile=profile)
    cc, c_info = make_command(toolchain, [receipt], profile, "c", ["-c"], verify=True, sjlj=True)
    cc.remove("-c")
    cc.append("-Wno-unused-command-line-argument")
    dependency_record = json.loads((deps / "dependencies.json").read_bytes())
    if dependency_record["profile"] != profile.to_dict() or dependency_record["compiler"]["closure_sha256"] != c_info["closure_sha256"]:
        raise ValueError("compression and regex libraries must match R's C sysroot")
    if set(dependency_record["archives"]) != {"libz.a", "libbz2.a", "libpcre2-8.a", "liblzma.a"}:
        raise ValueError("incomplete GNU R dependency set")
    for name, value in dependency_record["archives"].items():
        if digest(deps / "lib" / name) != value:
            raise ValueError("unexpected dependency archive: " + name)
    blas_record = json.loads(blas.with_name(blas.name + ".wros-build.json").read_bytes())
    if (blas_record.get("artifact_sha256") != digest(blas) or blas_record["profile"] != profile.to_dict()
            or blas_record.get("sysroot_sha256") != c_info["closure_sha256"]):
        raise ValueError("GNU R BLAS archive differs from its recorded ABI or digest")
    ar = toolchain / "bin/llvm-ar"
    rt = wrf.parent.parent / "lib" / profile.triple / profile.flavor / "libflang_rt.a"
    rt_record = json.loads((rt.parent / "fortran-runtime.json").read_bytes())
    if digest(rt) != rt_record["files"][rt.name]:
        raise ValueError("installed Flang-RT archive differs from its receipt")
    env = compiler_environment(toolchain)
    build = work / "build"
    build.mkdir(exist_ok=True)

    def run(cmd, cwd=build):
        subprocess.run(list(map(str, cmd)), cwd=cwd, env=env, check=True)

    posix = HERE / "wasi/posix.h"
    obj = work / "posix.o"
    compat = work / "libwros-r.a"
    run([*cc, "-O2", "-c", HERE / "wasi/posix.c", "-o", obj])
    run([ar, "rcsD", compat, obj])
    pcre = work / "pcre2-config"
    pcre.write_text("#!/bin/sh\ncase \"$1\" in\n--cflags) echo " + shlex.quote("-I" + str(deps / "include"))
                    + ";;\n--libs8) echo " + shlex.quote("-L" + str(deps / "lib") + " -lpcre2-8")
                    + ";;\n*) exit 1;;\nesac\n")
    pcre.chmod(0o755)
    cppflags = ["-D_GNU_SOURCE", *["-D_WASI_EMULATED_" + n.upper().replace("-", "_") for n in EMULATED],
                "-I" + str(SOURCE / "src/main"), "-I" + str(SOURCE / "src/unix"),
                "-I" + str(deps / "include"), "-include", str(posix)]
    libs = [str(compat), *["-lwasi-emulated-" + name for name in EMULATED], "-lsetjmp", "-lunwind"]
    env.update(CC=shlex.join(cc), CXX=shlex.join([*cc, "--driver-mode=g++"]),
               FC=shlex.join([sys.executable, "-IB", str(HERE / "configure_fortran.py")]),
               WROS_R_FC=json.dumps([str(wrf), "--target", args.target, "--threads" if args.threads else "--no-threads",
                                     "--eh", "--mte" if profile.mte else "--no-mte"]),
               FC_LEN_T="size_t", FCFLAGS="-O2", FFLAGS="-O2", FLIBS=shlex.join([str(rt), "-lm"]),
               CFLAGS="-O2 -g0 -DNO_THREADED_CODE", CXXFLAGS="-O2 -g0",
               AR=str(ar), RANLIB=shlex.join([str(ar), "s"]), NM=shutil.which("llvm-nm") or "nm",
               CPPFLAGS=shlex.join(cppflags), LDFLAGS=shlex.join(["-L" + str(deps / "lib")]),
               LIBS=shlex.join(libs), PCRE2_CONFIG=str(pcre), PKG_CONFIG_PATH="", PKG_CONFIG_LIBDIR=str(deps / "lib/pkgconfig"),
               ac_cv_c_bigendian="no", r_cv_cstack_direction="down", r_cv_have_utf8="yes",
               gl_cv_size_max="yes", r_cv_size_max="yes", r_cv_header_setjmp_posix="no",
               r_cv_header_zlib_h="yes", r_cv_have_bzlib="yes", r_cv_have_lzma="yes",
               r_cv_have_pcre2utf="yes")
    options = ["--without-" + name for name in ("x", "readline", "recommended-packages", "tcltk",
                                                "libpng", "jpeglib", "libtiff", "cairo", "aqua")]
    options += ["--disable-" + name for name in ("openmp", "R-shlib", "java", "nls")]
    run(["/bin/sh", SOURCE / "configure", f"--host=wasm{profile.address_bits}-unknown-wasi",
         "--build=" + platform.machine() + "-pc-linux-gnu", *options,
         "--with-blas=no", "--with-lapack=no", "--with-internal-tzcode"])
    shutil.copyfile(SOURCE / "SVN-REVISION", build / "SVN-REVISION")
    conf = build / "Makeconf"
    conf.write_text(re.sub(r"^BLAS_LIBS =.*$", "BLAS_LIBS = " + shlex.quote(str(blas)),
                           conf.read_text(), flags=re.M))
    for directory, goal in (("src/include", "all"), ("src/library/base", "mkRbase"),
                            ("src/library/profile", "all"), ("etc", "Renviron")):
        run(["make", "-j", args.jobs, goal], build / directory)
    data = work / "embedded.c"
    data_record = embed(build, SOURCE / "src/extra/tzone/zoneinfo.zip", data)
    embedded = work / "embedded.o"
    run([*cc, "-O2", "-c", data, "-o", embedded])
    application = work / "project.o"
    reader = work / "project_read.o"
    run([*cc, "-O2", "-c", HERE / "project.c", "-o", application])
    extra = []
    if args.robot_state:
        root = HERE.parents[2]
        session = root / "platform/robot_state"
        bridge = root / "include/u2rosv2/platform/robot_state/r"
        for unit in (session / "session.c", session / "projection.c", bridge / "guest.c", bridge / "startup.c"):
            obj = work / (unit.stem + ".o")
            run([*cc, "-O2", "-ffp-contract=off", "-I", build / "src/include", "-I", SOURCE / "src/include",
                 "-c", unit, "-o", obj])
            extra.append(obj)
    with conf.open("a") as stream:
        if extra:
            stream.write("MAIN_LDFLAGS += -Wl,--wrap=Rf_mainloop\n")

        stream.write("\nLIBS += " + shlex.join(map(str, (embedded, application, reader, *extra))) + "\n")
        stream.write("MAIN_LDFLAGS += -Wl,-z,stack-size=8388608\n")
        if profile.threads:
            # R's XZ encoder uses preset 9e, whose workspace alone exceeds
            # LLD's default 64 MiB shared-heap growth allowance.
            address_bits = min(profile.address_bits - profile.adm_bits, 48)
            shared_max_bytes = 1 << address_bits
            flags = shared_memory_link_flags(profile, shared_max_bytes >> 16, wasi_crt=True)
            stream.write("MAIN_LDFLAGS += " + shlex.join(flags) + "\n")
    for part in ("tre", "xdr", "tzone"):
        run(["make", "-j", args.jobs], build / "src/extra" / part)
    # The upstream parent Makefile delegates to src/unix only for a missing archive.
    run(["make", "-j", args.jobs, "libunix.a"], build / "src/unix")
    linked = build / "src/main/R.bin"

    def link(segment):
        run([*cc, f"-DWROS_R_PROJECT_SEGMENT={segment}", "-c", HERE / "project_read.S", "-o", reader])
        # The external slot object is listed in LIBS instead of Make's prerequisites.
        linked.unlink(missing_ok=True)
        run(["make", "-j", args.jobs, "R.bin"], linked.parent)
        return linked.read_bytes()

    index = data_count(link(0))
    data = reserve(link(index), index)
    imports = verify_image(data, profile, robot_state=args.robot_state)
    image = work / "R.wasm"
    image.write_bytes(data)
    record = dict(upstream=revision, source_manifest_sha256=digest(HERE / "upstream.json"),
                  producer_sources=producer_sources(), project_segment=index, profile=profile.to_dict(),
                  sha256=digest(image), compiler=c_info, blas=digest(blas), flang_runtime_sha256=digest(rt),
                  dependencies=dependency_record["archives"], embedded=data_record, imports=imports)
    if profile.threads:
        record["shared_max_bytes"] = shared_max_bytes
    (work / "runtime.json").write_text(json.dumps(record, indent=2) + "\n")


if __name__ == "__main__":
    main()
