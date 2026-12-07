"""Build the Perl jump runtime and its resumable C callbacks for a serial no-EH command."""
import hashlib
from pathlib import Path
import subprocess
import sys


def digest(path):
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def build_support(work, profile, cc, env, jobs, wasm_opt):
    source_root = Path(__file__).resolve().parents[2]
    php = source_root / "runtimes/php"
    support = php / "wasi/asyncify"
    sources = ["wasm/setjmp.c", "wasm/fiber.c", "runtime.c"]
    machine = "wasm64" if profile.address_bits == 64 else "wasm"
    sources.extend([machine + "/setjmp_core.S", machine + "/machine_core.S"])
    obj = []
    for name in sources:
        unit = support / name
        output = work / "objects" / ("asyncify_" + unit.name + ".o")
        subprocess.run([*cc, "-I" + str(support), "-O1", "-ffunction-sections", "-fdata-sections",
                        "-c", unit, "-o", output], cwd=work, env=env, check=True)
        obj.append(output)
    sys.path.insert(0, str(php))
    from asyncify_libc import build
    libc_source = source_root / "compilers/cc/wasi-libc"
    resource = Path(next(flag.partition("=")[2] for flag in cc if flag.startswith("-resource-dir=")))
    libc = build(work, libc_source, profile, Path(cc[0]).parent.parent, resource, jobs)
    # strsignal in the ordinary signal archive contains a tail call. Compile
    # every optional archive with the same continuation flags as the main libc.
    optional = ["wasi-emulated-signal", "wasi-emulated-process-clocks", "wasi-emulated-getpid"]
    targets = ["sysroot-" + name + "-static" for name in optional]
    subprocess.run(["cmake", "--build", work / "php-libc-objects", "--parallel", str(jobs), "--target",
                    *targets, "sysroot-c-printscan-long-double"], check=True, env=env)
    libraries = [libc.parent / ("lib" + name + ".a") for name in [*optional, "c-printscan-long-double"]]
    libraries.append(libc)
    dependencies = [*support.rglob("*"), php / "asyncify_libc.py", Path(__file__),
                    libc_source.parent / "policy/scalar_memory.c"]
    source_hash = hashlib.sha256()
    for f in sorted(libc_source.rglob("*")):
        if f.is_file() and ".git" not in f.relative_to(libc_source).parts:
            source_hash.update(str(f.relative_to(libc_source)).encode() + b"\0" + bytes.fromhex(digest(f)))
    receipt = dict(wasm_opt_sha256=digest(wasm_opt), archives={p.name: digest(p) for p in libraries},
                   libc_source_sha256=source_hash.hexdigest(),
                   sources={str(p.relative_to(source_root)): digest(p) for p in dependencies if p.is_file()})
    return obj, libraries, receipt
