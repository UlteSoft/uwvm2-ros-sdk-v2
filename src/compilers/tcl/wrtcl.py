#!/usr/bin/env python3
"""Package declared Tcl sources in a WASIp1 interpreter, or run them under uwvm2-ros."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve()
SDK = HERE.parents[1] if HERE.parent.name == "bin" else HERE.parents[3]
POLICY = SDK / ("install" if HERE.parent.name == "bin" else "src/compilers/cc/policy")
sys.path[:0] = [str(SDK / "src/runtimes/tcl"), str(POLICY), str(SDK / "src/compilers")]
from guest_profile import CFAMILY_DEFAULT, CFAMILY_TARGETS, Profile
from bundle import embed, project_files
from stage_interpreter_sdk import stage_project_with_sdk


def shared_guest(profile):
    base = f"{profile.target}-wasip1"
    directory = SDK / "share/uwros/tcl" / base
    manifest = json.loads((directory / "release.json").read_bytes())
    key = f"shared/{profile.triple}/{profile.flavor}/tclsh.wasm"
    if (manifest.get("schema") != 2 or manifest.get("language") != "tcl" or manifest.get("version") != "8.6.18"
            or (manifest.get("width"), manifest.get("adm_bits")) != (profile.address_bits, profile.adm_bits) or key not in manifest["members"]):
        raise ValueError(f"missing Tcl release profile {profile.identity}")
    record = manifest["members"][key]
    path = SDK / key
    data = path.read_bytes()
    if (record["profile"] != profile.to_dict() or len(data) != record["bytes"]
            or hashlib.sha256(data).hexdigest() != record["sha256"]):
        raise ValueError("installed Tcl interpreter differs from its release manifest")
    return path, data, record["template_bytes"]


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--version", action="version", version="Tcl 8.6.18 (WROS WASIp1)")
    p.add_argument("sources", type=Path, nargs="+", help="project .tcl files, or - for --run from stdin")
    p.add_argument("--entry", type=Path)
    p.add_argument("--project-root", type=Path)
    p.add_argument("--platform", help="platform selected in the installed SDK")
    p.add_argument("--target", choices=CFAMILY_TARGETS, default=CFAMILY_DEFAULT)
    p.add_argument("--core", choices=("3.0",), default="3.0")
    p.add_argument("-O", choices=("2",), help="published Tcl interpreter optimization level")
    p.add_argument("--memtag-mode", choices=("no", "unchecked", "checked"),
                   help="runtime memory-tag policy for --run")
    for flag, default in (("eh", True), ("mte", None), ("threads", False), ("memory64", None)):
        p.add_argument("--" + flag, action=argparse.BooleanOptionalAction, default=default)
    mode = p.add_mutually_exclusive_group(required=True)
    mode.add_argument("-o", "--output", type=Path, help="write a self-contained .wasm command")
    mode.add_argument("--run", choices=("int", "aot"), help="execute the project or stdin")
    args = p.parse_args()
    if args.memtag_mode is not None and not args.run:
        p.error("--memtag-mode applies to --run")
    selection = json.loads((SDK / "selection.json").read_bytes())
    if selection.get("language") != "tcl" or args.platform not in (None, selection["platform"]):
        p.error("requested language and platform must match the installed Tcl selection")
    profile = Profile.for_target(args.target, threads=args.threads, mte=args.mte,
                                 exceptions="eh" if args.eh else "noeh")
    memory64 = profile.memory64_enabled(args.memory64)
    raw_stdin = args.sources == [Path("-")]
    if raw_stdin and (not args.run or args.entry or args.project_root):
        p.error("stdin takes --run int|aot and one '-' source")
    if not raw_stdin and Path("-") in args.sources:
        p.error("stdin and named Tcl files cannot be combined")
    shared_path, template, template_bytes = shared_guest(profile)
    if not raw_stdin:
        scratch_dir = (args.output.parent if args.output else (args.project_root or Path.cwd())).resolve()
        scratch_dir.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory(dir=scratch_dir, prefix=".wrtcl-sdk-") as sdk_stage:
            s_srcs, s_entry, s_root = stage_project_with_sdk(SDK, "tcl", selection["platform"], args.sources, args.entry, args.project_root, Path(sdk_stage))
            app = embed(template, template_bytes, project_files(s_srcs, s_entry, s_root))
    if args.output:
        output = args.output.resolve()
        if output.suffix != ".wasm" or output.is_relative_to(SDK / "shared"):
            p.error("choose a .wasm application output outside the installed shared interpreter directory")
        output.parent.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory(dir=output.parent, prefix=".wrtcl-") as directory:
            pending = Path(directory) / "tcl.wasm"
            pending.write_bytes(app)
            os.replace(pending, output)
        return 0
    default_work = (args.project_root or Path.cwd()) / ".tmp"
    work = Path(os.environ.get("TMPDIR") or default_work).resolve()
    if work.is_relative_to(SDK):
        p.error("set TMPDIR to a writable project directory outside the installed Tcl SDK")
    work.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=work, prefix="wrtcl-") as directory:
        module = shared_path
        if not raw_stdin:
            module = Path(directory) / "app.wasm"
            module.write_bytes(app)
        command = [sys.executable, "-I", "-B", SDK / "tools/xmake/run_guest.py", module,
                   "--workdir", directory, "--engine", args.run, "--core", args.core,
                   "--query", "tcl-stdin" if raw_stdin else "tcl-runtime",
                   "--eh" if args.eh else "--no-eh", "--mte" if profile.mte else "--no-mte",
                   "--threads" if profile.threads else "--no-threads",
                   "--memory64" if memory64 else "--no-memory64"]
        if profile.adm_bits:
            command.append("--adm")
        if args.memtag_mode is not None:
            command += ["--memtag-mode", args.memtag_mode]
        return subprocess.run(command).returncode


if __name__ == "__main__":
    try:
        sys.exit(main())
    except (OSError, ValueError, KeyError, subprocess.SubprocessError) as error:
        sys.exit(f"wrtcl.py: {error}")
