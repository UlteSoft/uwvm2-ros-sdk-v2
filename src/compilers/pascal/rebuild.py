#!/usr/bin/env python3
"""Build the native Free Pascal cross compiler and four wasm32 WASIp1 RTLs."""
import argparse
import hashlib
import json
from pathlib import Path, PurePosixPath
import shutil
import subprocess
import sys
import tarfile
from types import SimpleNamespace

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path[:0] = [str(ROOT / "src/qualification"), str(ROOT / "src/qualification/cfamily")]
import isolated
from sysroot_suite import vm_elf_host

RTLS = {"aarch64", "arm", "charmaps", "common", "i386", "inc", "linux", "namespaced", "objpas", "ucmaps", "unix", "wasicommon",
        "wasip1", "wasip1threads", "wasm32", "x86_64"}
BOOTSTRAPS = {"linux-x86_64": "bootstrap", "linux-i686": "bootstrap_i686", "linux-aarch64": "bootstrap_aarch64",
              "linux-arm": "bootstrap_arm", "linux-armhf": "bootstrap_arm"}


def sha256(path):
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def unpack_source(archive, root, commit):
    """Extract the upstream compiler and RTL files used by the native and cross builds."""
    prefix = f"FPCSource-{commit}"
    with tarfile.open(archive, "r|gz") as tar:
        for member in tar:
            top, *parts = PurePosixPath(member.name).parts
            if top != prefix or ".." in parts:
                raise ValueError(f"unexpected upstream path {member.name}")
            if not parts or not member.isfile():
                continue
            if not (parts[0] in {"LICENSE", "Makefile", "Makefile.fpc", "README.md"} or parts[0] == "compiler" or
                    parts[0] == "rtl" and (len(parts) == 2 or parts[1] in RTLS)):
                continue
            dest = root.joinpath(*parts)
            dest.parent.mkdir(parents=True, exist_ok=True)
            with tar.extractfile(member) as source, dest.open("xb") as target:
                shutil.copyfileobj(source, target)
            dest.chmod(0o755 if member.mode & 0o111 else 0o644)


def unpack_bootstrap(package, member, dest):
    with subprocess.Popen(["dpkg-deb", "--fsys-tarfile", package], stdout=subprocess.PIPE) as deb:
        with dest.open("xb") as out:
            subprocess.run(["tar", "-xOf", "-", member], stdin=deb.stdout, stdout=out, check=True)
        if deb.wait():
            raise ValueError("failed to unpack the Free Pascal bootstrap package")
    dest.chmod(0o755)


def make(directory, target, log, *options):
    with log.open("wb") as out:
        subprocess.run(["make", "-C", directory, target, *options], stdout=out, stderr=out, check=True)


def build_arm(source, bootstrap, work, host):
    compiler_dir = source / "compiler"
    common = ("OS_TARGET=linux", "CPU_TARGET=arm", "BINUTILSPREFIX=", "CROSSCYCLEBOOTSTRAP=1", "RELEASE=1")
    hard_float = "OPT=-n -O- -CaEABIHF -CpARMV7A -CfVFPV3 -dFPC_ARMHF"
    stage_one = (*common, "CYCLELEVEL=1", hard_float, f"FPC={bootstrap}")
    make(compiler_dir, "rtl", work / "arm-rtl-bootstrap.log", *stage_one)
    native_compiler = compiler_dir / "ppc-host"
    make(compiler_dir, "compiler", work / "arm-native.log", *stage_one, f"EXENAME={native_compiler.name}")

    # The 3.2.2 bootstrap does not expose -CaEABI. Its pinned-source successor can build either ARM ABI.
    abi = "OPT=-n -O- -CaEABI -CpARMV6 -CfSOFT -dFPC_ARMEL" if host == "linux-arm" else hard_float
    stage_two = (*common, "CYCLELEVEL=2", abi, f"FPC={native_compiler}")
    make(compiler_dir, "rtlclean", work / "arm-rtl-clean.log", *stage_two)
    make(compiler_dir, "rtl", work / "arm-rtl-native.log", *stage_two)
    make(compiler_dir, "compiler", work / "cross.log", *stage_two, "PPC_TARGET=wasm32", "EXENAME=ppcrosswasm32")


def build(args):
    work = Path("/work")
    (work / "isolation.json").write_text(json.dumps(isolated.verify_offline_namespace(), indent=2) + "\n")
    upstream = json.loads((HERE / "upstream.json").read_text())
    bootstrap_input = upstream[BOOTSTRAPS[args.host]]
    for path, record in ((args.source, upstream["source_archive"]), (args.bootstrap, bootstrap_input)):
        if sha256(path) != record["sha256"]:
            raise ValueError(f"checksum mismatch for {path}")
    source = work / "fpc"
    bootstrap = work / "ppc-bootstrap"
    unpack_source(args.source, source, upstream["commit"])
    if "member" in bootstrap_input:
        unpack_bootstrap(args.bootstrap, bootstrap_input["member"], bootstrap)
    else:
        shutil.copyfile(args.bootstrap, bootstrap)
        bootstrap.chmod(0o755)
    if args.host in ("linux-arm", "linux-armhf"):
        build_arm(source, bootstrap, work, args.host)
    else:
        make(source, "compiler_cycle", work / "cross.log", f"PP={bootstrap}", "OS_TARGET=wasip1",
             "CPU_TARGET=wasm32", "BINUTILSPREFIX=", "CROSSINSTALL=1", "OPT=-n -O-", "RELEASE=1")
    compiler = source / "compiler/ppcrosswasm32"
    if vm_elf_host(compiler) != args.host:
        raise ValueError(f"Free Pascal compiler does not have the {args.host} host ABI")
    for target in ("wasip1", "wasip1threads"):
        for exceptions in ("noexceptions", "wasmexceptions"):
            profile = f"{target}-{exceptions}"
            units = work / "rtl" / profile
            units.mkdir(parents=True)
            make(source / "rtl" / target, "units", work / f"rtl-{profile}.log", f"OS_TARGET={target}",
                 "CPU_TARGET=wasm32", f"FPC={compiler}", "BINUTILSPREFIX=", f"COMPILER_UNITTARGETDIR={units}",
                 "RELEASE=1", f"OPT=-n -O1 -CX -CT{exceptions}")
    print(compiler)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--work", required=True, type=Path)
    parser.add_argument("--source", required=True, type=Path)
    parser.add_argument("--bootstrap", required=True, type=Path)
    parser.add_argument("--host", choices=BOOTSTRAPS, default="linux-x86_64")
    parser.add_argument("--scope", action="store_true", help=argparse.SUPPRESS)
    parser.add_argument("--inside", action="store_true", help=argparse.SUPPRESS)
    args = parser.parse_args()
    if args.inside:
        build(args)
        return 0
    work = args.work.resolve()
    if ROOT / ".tmp" not in work.parents:
        parser.error("place the work directory within the SDK checkout's .tmp")
    if not args.scope:
        return isolated.scope([sys.executable, "-I", "-B", __file__, *sys.argv[1:], "--scope"])
    work.mkdir(mode=0o700, parents=True)
    source = Path("/inputs/fpc.tar.gz")
    bootstrap = Path("/inputs/bootstrap")
    recipe = Path("/checkout/src/compilers/pascal")
    helpers = ("src/qualification/isolated.py", "src/qualification/cfamily/sysroot_suite.py")
    mounts = [(HERE, recipe), *((ROOT / path, Path("/checkout") / path) for path in helpers),
              (args.source, source), (args.bootstrap, bootstrap)]
    cmd = ["/usr/bin/python3", "-I", "-B", recipe / "rebuild.py", "--inside", "--work", "/work",
           "--source", source, "--bootstrap", bootstrap, "--host", args.host]
    options = SimpleNamespace(network="offline", vm=None, xmake=None, xmake_data=None, rust=None, command=cmd)
    return isolated.sandbox(options, work, readonly=mounts, strict_offline=True)


if __name__ == "__main__":
    raise SystemExit(main())
