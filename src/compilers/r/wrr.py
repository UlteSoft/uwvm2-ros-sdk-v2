#!/usr/bin/env python3
"""Package GNU R scripts and data as a standalone WASIp1 command, or run R on stdin."""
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
sys.dont_write_bytecode = True
sys.path[:0] = [str(SDK / "src/runtimes/r"),
                str(SDK / ("install" if HERE.parent.name == "bin" else "src/compilers/cc/policy")),
                str(SDK / "src/compilers")]
from guest_profile import CFAMILY_DEFAULT, CFAMILY_TARGETS, Profile
from project import embed, project_files
from stage_interpreter_sdk import stage_project_with_sdk


def interpreter(profile):
    manifest = SDK / f"share/uwros/r/{profile.target}-wasip1/release.json"
    release = json.loads(manifest.read_bytes())
    key = f"shared/{profile.triple}/{profile.flavor}/R.wasm"
    if (release.get("schema") != 2 or release.get("language") != "r" or release.get("version") != "4.5.1"
            or (release.get("width"), release.get("adm_bits")) != (profile.address_bits, profile.adm_bits)):
        raise ValueError("invalid GNU R release manifest")
    member = release["members"][key]
    path = SDK / key
    with path.open("rb") as stream:
        image = stream.read(member["bytes"] + 1)
    if (len(image) != member["bytes"] or member["profile"] != profile.to_dict()
            or hashlib.sha256(image).hexdigest() != member["sha256"]):
        raise ValueError(f"installed GNU R image differs from its release: {key}")
    return path, image


def main(argv):
    parser = argparse.ArgumentParser(description=__doc__, epilog="Append --args ARG ... to pass arguments to a running R program.")
    parser.add_argument("--version", action="version", version="GNU R 4.5.1 (WROS WASIp1, base)")
    parser.add_argument("sources", type=Path, nargs="+", help="project directory, files, or - for standard input")
    parser.add_argument("--entry", type=Path, help="entry .R file relative to the project root or current directory")
    parser.add_argument("--project-root", type=Path)
    parser.add_argument("--platform")
    parser.add_argument("--target", choices=CFAMILY_TARGETS, default=CFAMILY_DEFAULT)
    parser.add_argument("--core", choices=("3.0",), default="3.0")
    parser.add_argument("-O", choices=("2",), help="optimization used for the GNU R interpreter")
    for name, default in (("eh", True), ("threads", False), ("mte", None), ("memory64", None)):
        parser.add_argument("--" + name, action=argparse.BooleanOptionalAction, default=default)
    parser.add_argument("--memtag-mode", choices=("no", "unchecked", "checked"))
    mode = parser.add_mutually_exclusive_group(required=True)
    mode.add_argument("-o", "--output", type=Path)
    mode.add_argument("--run", choices=("int", "aot"))
    split = argv.index("--args") if "--args" in argv else len(argv)
    args = parser.parse_args(argv[:split])
    guest_args = argv[split + 1:]
    if not args.eh:
        parser.error("GNU R nonlocal exits require native Wasm EH")
    if args.output and (split < len(argv) or args.memtag_mode):
        parser.error("--args and --memtag-mode require --run")
    stdin = args.sources == [Path("-")]
    if Path("-") in args.sources and (not stdin or not args.run or args.entry or args.project_root):
        parser.error("stdin requires --run with one '-' source and no project options")
    selection = json.loads((SDK / "selection.json").read_bytes())
    if selection["language"] != "r" or args.platform not in (None, selection["platform"]):
        parser.error("select the installed GNU R platform")
    profile = Profile.for_target(args.target, mte=args.mte, threads=args.threads, exceptions="eh")
    memory64 = profile.memory64_enabled(args.memory64)
    template, image = interpreter(profile)
    output = args.output.resolve() if args.output else None
    if output and (output.suffix != ".wasm" or output.is_relative_to(SDK / "shared")):
        parser.error("choose a .wasm output outside the installed shared runtime directory")
    if not stdin:
        sources = [Path(os.path.abspath(path)) for path in args.sources]
        scratch_dir = (output.parent if output else (args.project_root or Path.cwd())).resolve()
        scratch_dir.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory(dir=scratch_dir, prefix=".wrr-sdk-") as sdk_stage:
            s_srcs, s_entry, s_root = stage_project_with_sdk(SDK, "r", selection["platform"], sources, args.entry, args.project_root, Path(sdk_stage))
            image = embed(image, project_files(s_srcs, s_entry, s_root, output))
    if output:
        output.parent.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory(dir=output.parent, prefix=".wrr-") as stage:
            pending = Path(stage) / "app.wasm"
            pending.write_bytes(image)
            os.replace(pending, output)
        return 0

    scratch = Path.cwd() / ".tmp"
    scratch.mkdir(exist_ok=True)
    with tempfile.TemporaryDirectory(dir=scratch, prefix="wrr-") as directory:
        if not stdin:
            template = Path(directory) / "app.wasm"
            template.write_bytes(image)
        command = [sys.executable, "-IB", SDK / "tools/xmake/run_guest.py", template,
                   "--workdir", directory, "--engine", args.run, "--core", "3.0",
                   "--query", "r-stdin" if stdin else "r-runtime", "--eh",
                   "--threads" if profile.threads else "--no-threads",
                   "--mte" if profile.mte else "--no-mte", "--memory64" if memory64 else "--no-memory64"]
        if profile.adm_bits:
            command.append("--adm")
        if args.memtag_mode:
            command += ["--memtag-mode", args.memtag_mode]
        command.extend("--r-arg=" + value for value in guest_args)
        return subprocess.run(command).returncode


if __name__ == "__main__":
    try:
        sys.exit(main(sys.argv[1:]))
    except (OSError, ValueError, KeyError, subprocess.SubprocessError) as error:
        sys.exit(f"wrr.py: {error}")
