"""Configure Perl against the selected WROS target without executing host feature probes as Wasm."""

import argparse
import json
import os
from pathlib import Path
import re
import shlex
import subprocess
import sys

HERE = Path(__file__).resolve().parent
TYPE_SIZES = {
    "charsize": "char", "shortsize": "short", "intsize": "int", "longsize": "long",
    "doublesize": "double", "ptrsize": "void *", "longdblsize": "long double",
    "longlongsize": "long long", "sizesize": "size_t", "fpossize": "fpos_t",
    "lseeksize": "off_t", "uidsize": "uid_t", "gidsize": "gid_t", "timesize": "time_t",
}


def target_layout(cc, width, cwd, env):
    """Let the target compiler measure C library types, including opaque fpos_t."""
    source = ["#include <stddef.h>", "#include <stdio.h>", "#include <time.h>", "#include <sys/types.h>", "#include <locale.h>",
              "_Static_assert(__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__, \"Wasm endian\");",
              "_Static_assert(__LDBL_MANT_DIG__ == 113, \"WASI binary128 long double\");",
              "_Static_assert(LC_CTYPE == 0 && LC_NUMERIC == 1 && LC_TIME == 2 && LC_COLLATE == 3 && "
              "LC_MONETARY == 4 && LC_MESSAGES == 5 && LC_ALL == 6, \"WASI libc locale categories\");"]
    source.extend(f"const unsigned int perl_size_{name} = sizeof({ctype});" for name, ctype in TYPE_SIZES.items())
    ir = subprocess.run([*cc, "-x", "c", "-", "-S", "-emit-llvm", "-o", "-"],
                        text=True, input="\n".join(source) + "\n", stdout=subprocess.PIPE, check=True, cwd=cwd, env=env).stdout
    sizes = {name: int(size) for name, size in re.findall(r"^@perl_size_(\w+) = [^\n]*?\bconstant i32 (\d+)\b", ir, re.M)}
    if set(sizes) != TYPE_SIZES.keys() or sizes["ptrsize"] * 8 != width:
        raise ValueError("target compiler did not report every expected ABI size")
    return sizes


def configure(sdk, profile, work):
    """Materialize an independent Perl target config and a compiler for this profile."""
    sys.path.insert(0, str(HERE))
    from build_host import verify_source
    verify_source("cross")
    sys.path.insert(0, str(sdk / "install"))
    from compiler import compiler_environment, make_command
    from portable_cc import prepare

    eh = profile.exceptions == "eh"
    tools, receipt = prepare(sdk, language="c", profile=profile)
    cc, record = make_command(tools, [receipt], profile, "c", ["-c"], verify=True, sjlj=eh)
    cc.remove("-c")
    cc += ["-Wno-unused-command-line-argument", "-D_GNU_SOURCE", "-D_WASI_EMULATED_SIGNAL", "-D_WASI_EMULATED_PROCESS_CLOCKS",
           "-D_WASI_EMULATED_GETPID", "-ffile-prefix-map=" + str(work) + "=/wros/perl"]
    env = dict(compiler_environment(tools), LC_ALL="C", SOURCE_DATE_EPOCH="0", TMPDIR=str(work),
               TMP=str(work), TEMP=str(work), TZ="UTC", HOME=os.environ["HOME"])
    libs = ["-lwasi-emulated-signal", "-lwasi-emulated-process-clocks", "-lwasi-emulated-getpid",
            "-lc-printscan-long-double"]
    if eh:
        libs.extend(["-lsetjmp", "-lunwind"])
    else:
        # Continuation lowering must see each call that can return to a Perl
        # exception frame, including indirect calls made by the C library.
        cc.extend(["-I" + str(HERE.parent / "php/wasi/asyncify"), "-mno-tail-call", "-fno-optimize-sibling-calls",
                   "-DWROS_PERL_ASYNCIFY"])
        if profile.mte:
            # The tagged parser and regex engine spill more Wasm locals while
            # capturing exception frames. Each live Perl handler owns its buffer.
            cc.extend(["-DWROS_PERL_HEAP_JUMP", "-DWASM_SETJMP_STACK_BUFFER_SIZE=65536"])
    libs.append("-lm")
    work.mkdir(parents=True, exist_ok=True)
    cwd = work / "target"
    cwd.mkdir(exist_ok=True)
    for path in (HERE / "upstream").iterdir():
        link = cwd / path.name
        if not link.exists():
            link.symlink_to(path, target_is_directory=path.is_dir())
    cnf = cwd / "cnf"
    cnf.mkdir(exist_ok=True)
    for path in (HERE / "cross/cnf").iterdir():
        link = cnf / path.name
        if not link.exists():
            link.symlink_to(path, target_is_directory=path.is_dir())
    compiler = work / "target-cc"
    compiler.write_text("#!/bin/sh\nexec " + shlex.join(cc) + ' "$@"\n')
    compiler.chmod(0o755)
    sizes = target_layout(cc, profile.address_bits, work, env)
    (work / "sizes.json").write_text(json.dumps(sizes, sort_keys=True, indent=2) + "\n")
    # Perl 5.42's config_h.SH consumes d_nanosleep. perl-cross 1.6.3
    # leaves it unset. Check the declaration and an actual resolved call.
    nanosleep = subprocess.run([*cc, "-Werror=implicit-function-declaration", "-x", "c", "-", "-x", "none",
                                *libs, "-o", work / "nanosleep.wasm"], cwd=work, env=env, text=True,
                               input="#include <time.h>\nint main(void) { struct timespec t = {0}; return nanosleep(&t, 0); }\n",
                               stdout=subprocess.PIPE, stderr=subprocess.PIPE)
    target = f"wasm{profile.address_bits}-unknown-wasi"
    configure_args = ["sh", "cnf/configure", "--mode=target", "--target=" + target, "--targetarch=" + target,
                      "--prefix=/wros/perl", "--with-cc=" + str(compiler), "--with-ar=" + str(tools / "bin/llvm-ar"),
                      "-Dreadelf=readelf", "-Dobjdump=objdump", "-Dnm=nm", "-Dcpp=" + str(compiler) + " -E",
                      "-Dosname=wasi", "-Dbyteorder=12345678", "-Dlongdblkind=1", "-Duse64bitint",
                      "-Uuseshrplib", "-Uusedl", "-Dusethreads" if profile.threads else "-Uusethreads",
                      "-Uusemymalloc", "-Dlibs=" + " ".join(libs),
                      "--only-mod=lib/strict", "-Dcf_by=WROS", "-Dcf_email=wros",
                      "-Dd_nanosleep=" + ("define" if nanosleep.returncode == 0 else "undef"),
                      # WASI libc serializes mixed LC_ALL in category order, separated by semicolons.
                      "-Ud_perl_lc_all_uses_name_value_pairs", "-Dd_perl_lc_all_separator",
                      '-Dperl_lc_all_separator=";"', "-Dd_perl_lc_all_category_positions_init",
                      "-Dperl_lc_all_category_positions_init={LC_CTYPE,LC_NUMERIC,LC_TIME,LC_COLLATE,LC_MONETARY,LC_MESSAGES}",
                      "-Divdformat=PRId64", "-Duvuformat=PRIu64", "-Duvoformat=PRIo64",
                      "-Duvxformat=PRIx64", "-DuvXUformat=PRIX64"]
    configure_args.extend(f"-D{name}={value}" for name, value in sizes.items())
    subprocess.run(configure_args, cwd=cwd, env=env, check=True)
    subprocess.run(["sh", "./config_h.SH"], cwd=cwd, env=env, check=True)
    if not (cwd / "config.h").is_file():
        raise ValueError("Perl configure did not produce its C configuration")
    return cwd, cc, libs, env, record


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--sdk", type=Path, required=True)
    parser.add_argument("--work", type=Path, required=True)
    parser.add_argument("--target", choices=("wasm32", "wasm64", "wasm64_adm16"), default="wasm64_adm16")
    parser.add_argument("--mte", action=argparse.BooleanOptionalAction, default=None)
    parser.add_argument("--eh", action=argparse.BooleanOptionalAction, default=True)
    parser.add_argument("--threads", action=argparse.BooleanOptionalAction, default=False)
    args = parser.parse_args()
    sdk = args.sdk.resolve(strict=True)
    sys.path.insert(0, str(sdk / "install"))
    from guest_profile import Profile

    profile = Profile.for_target(args.target, exceptions="eh" if args.eh else "noeh", threads=args.threads, mte=args.mte)
    configure(sdk, profile, args.work.resolve())
