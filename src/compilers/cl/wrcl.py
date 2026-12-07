#!/usr/bin/env python3
"""Build a Core Wasm Common Lisp command from declared files or run it in WROS."""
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
sys.path[:0] = [str(SDK / "src/runtimes/ecl"), str(POLICY), str(SDK / "src/compilers")]
from guest_profile import CFAMILY_DEFAULT, CFAMILY_TARGETS, Profile
from project import embed, project_files
from stage_interpreter_sdk import stage_project_with_sdk


def interpreter(profile):
    """Find and authenticate the template for this exact guest ABI."""
    release = SDK / "share/uwros/cl" / (profile.target + "-wasip1") / "release.json"
    manifest = json.loads(release.read_bytes())
    key = f"shared/{profile.triple}/{profile.flavor}/ecl.wasm"
    if (manifest.get("schema") != 2 or manifest.get("language") != "cl"
            or (manifest.get("width"), manifest.get("adm_bits")) != (profile.address_bits, profile.adm_bits)
            or key not in manifest["members"]):
        raise ValueError(f"missing Common Lisp release profile {profile.identity}")
    member = manifest["members"][key]
    path = SDK / key
    data = path.read_bytes()
    if (member["profile"] != profile.to_dict() or len(data) != member["bytes"]
            or hashlib.sha256(data).hexdigest() != member["sha256"]):
        raise ValueError("installed ECL interpreter differs from its release manifest")
    return path, data


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--version", action="version", version="ECL 26.5.5 (WROS WASIp1)")
    parser.add_argument("sources", nargs="+", type=Path, help="declared project files, or - to evaluate standard input")
    parser.add_argument("--entry", type=Path, help="Lisp source loaded first")
    parser.add_argument("--project-root", type=Path)
    parser.add_argument("--platform")
    parser.add_argument("--target", choices=CFAMILY_TARGETS, default=CFAMILY_DEFAULT)
    parser.add_argument("--core", choices=("3.0",), default="3.0")
    parser.add_argument("-O", choices=("2",), help="release interpreter optimization level")
    for name, default in (("eh", True), ("threads", False), ("mte", None), ("memory64", None)):
        parser.add_argument("--" + name, action=argparse.BooleanOptionalAction, default=default)
    parser.add_argument("--memtag-mode", choices=("no", "unchecked", "checked"))
    parser.add_argument("--arg", action="append", default=[], help="one application argument for --run")
    mode = parser.add_mutually_exclusive_group(required=True)
    mode.add_argument("-o", "--output", type=Path)
    mode.add_argument("--run", choices=("int", "aot"))
    args = parser.parse_args()
    if args.threads or not args.eh:
        parser.error("the ECL release requires a single-threaded guest with Wasm EH")
    if (args.memtag_mode or args.arg) and not args.run:
        parser.error("--memtag-mode and --arg apply to --run")
    selection = json.loads((SDK / "selection.json").read_bytes())
    if selection.get("language") != "cl" or args.platform not in (None, selection["platform"]):
        parser.error("select the platform installed with this Common Lisp SDK")
    profile = Profile.for_target(args.target, exceptions="eh", threads=False, mte=args.mte)
    memory64 = profile.memory64_enabled(args.memory64)
    stdin = Path("-") in args.sources
    if stdin and (args.sources != [Path("-")] or not args.run or args.entry or args.project_root):
        parser.error("use a single - with --run to evaluate standard input")
    template, data = interpreter(profile)
    if not stdin:
        scratch_dir = (args.output.parent if args.output else (args.project_root or Path.cwd())).resolve()
        scratch_dir.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory(dir=scratch_dir, prefix=".wrcl-sdk-") as sdk_stage:
            s_srcs, s_entry, s_root = stage_project_with_sdk(SDK, "cl", selection["platform"], args.sources, args.entry, args.project_root, Path(sdk_stage))
            data = embed(data, project_files(s_srcs, s_entry, s_root))
    if args.output:
        output = args.output.resolve()
        if output.suffix != ".wasm" or output.is_relative_to(SDK / "shared"):
            parser.error("choose a .wasm output outside the shared interpreter directory")
        output.parent.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory(dir=output.parent, prefix=".wrcl-") as temp:
            staged = Path(temp) / "app.wasm"
            staged.write_bytes(data)
            os.replace(staged, output)
        return 0
    work = (args.project_root or Path.cwd()).resolve() / ".tmp"
    work.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=work, prefix="wrcl-") as temp:
        module = template
        if not stdin:
            module = Path(temp) / "app.wasm"
            module.write_bytes(data)
        command = [sys.executable, "-IB", SDK / "tools/xmake/run_guest.py", module, "--workdir", temp,
                   "--engine", args.run, "--core", args.core, "--eh", "--no-threads",
                   "--query", "cl-stdin" if stdin else "cl-runtime", "--mte" if profile.mte else "--no-mte",
                   "--memory64" if memory64 else "--no-memory64"]
        if profile.adm_bits:
            command.append("--adm")
        if args.memtag_mode:
            command += ["--memtag-mode", args.memtag_mode]
        command += ["--cl-arg=" + value for value in args.arg]
        return subprocess.run(command).returncode


if __name__ == "__main__":
    try:
        sys.exit(main())
    except (KeyError, ValueError, OSError) as error:
        sys.exit(f"wrcl.py: {error}")
