#!/usr/bin/env python3
"""Package a Perl entry script and its modules into a standalone Core Wasm command."""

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
sys.path[:0] = [str(SDK / "src/runtimes/perl"),
                str(SDK / ("install" if HERE.parent.name == "bin" else "src/compilers/cc/policy")),
                str(SDK / "src/compilers")]
from guest_profile import CFAMILY_DEFAULT, CFAMILY_TARGETS, Profile
from project import embed, project_files
from stage_interpreter_sdk import stage_project_with_sdk


def interpreter(profile):
    release = json.loads((SDK / "share/uwros/perl" / (profile.target + "-wasip1") / "release.json").read_bytes())
    key = f"shared/{profile.triple}/{profile.flavor}/perl.wasm"
    if (release.get("schema") != 2 or release.get("language") != "perl" or release.get("version") != "5.42.0"
            or (release["width"], release["adm_bits"]) != (profile.address_bits, profile.adm_bits)):
        raise ValueError("invalid Perl runtime release")
    member = release["members"].get(key)
    if not member or member.get("profile") != profile.to_dict():
        raise ValueError(f"Perl runtime profile is unavailable: {profile.identity}")
    template = SDK / key
    with template.open("rb") as stream:
        image = stream.read(member["bytes"] + 1)
    if len(image) != member["bytes"] or hashlib.sha256(image).hexdigest() != member["sha256"]:
        raise ValueError("installed Perl interpreter differs from its release")
    return template, image


def main(argv):
    parser = argparse.ArgumentParser(description=__doc__, epilog="Use --args ARG ... to pass Perl program arguments.")
    parser.add_argument("--version", action="version", version="Perl 5.42.0 (WROS WASIp1)")
    parser.add_argument("sources", type=Path, nargs="+", help="entry script and project modules, or - for stdin")
    parser.add_argument("--entry", type=Path)
    parser.add_argument("--project-root", type=Path)
    parser.add_argument("--target", choices=CFAMILY_TARGETS, default=CFAMILY_DEFAULT)
    parser.add_argument("--platform")
    parser.add_argument("--core", choices=("3.0",), default="3.0")
    parser.add_argument("-O", choices=("2",))
    for name, default in (("threads", False), ("eh", True), ("mte", None), ("memory64", None)):
        parser.add_argument("--" + name, action=argparse.BooleanOptionalAction, default=default)
    parser.add_argument("--memtag-mode", choices=("no", "unchecked", "checked"))
    modes = parser.add_mutually_exclusive_group(required=True)
    modes.add_argument("-o", "--output", type=Path)
    modes.add_argument("--run", choices=("int", "aot"))
    split = argv.index("--args") if "--args" in argv else len(argv)
    args = parser.parse_args(argv[:split])
    if args.output and (split < len(argv) or args.memtag_mode):
        parser.error("--args and --memtag-mode require --run")
    stdin = args.sources == [Path("-")]
    if Path("-") in args.sources and (not stdin or not args.run or args.entry or args.project_root):
        parser.error("to read a Perl program from stdin use --run with one '-'")
    selection = json.loads((SDK / "selection.json").read_bytes())
    if selection["language"] != "perl" or args.platform not in (None, selection["platform"]):
        parser.error("select the installed Perl platform")
    profile = Profile.for_target(args.target, threads=args.threads, exceptions="eh" if args.eh else "noeh", mte=args.mte)
    memory64 = profile.memory64_enabled(args.memory64)
    template, image = interpreter(profile)
    if not stdin:
        scratch_dir = (args.output.parent if args.output else (args.project_root or Path.cwd())).resolve()
        scratch_dir.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory(dir=scratch_dir, prefix=".wrperl-sdk-") as sdk_stage:
            s_srcs, s_entry, s_root = stage_project_with_sdk(SDK, "perl", selection["platform"], args.sources, args.entry, args.project_root, Path(sdk_stage))
            image = embed(image, project_files(s_srcs, s_entry, s_root))
    if args.output:
        output = args.output.resolve()
        if output.suffix != ".wasm" or output.is_relative_to(SDK / "shared"):
            parser.error("choose a .wasm output outside the installed shared runtime directory")
        output.parent.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory(dir=output.parent, prefix=".wrperl-") as directory:
            pending = Path(directory) / "application.wasm"
            pending.write_bytes(image)
            os.replace(pending, output)
        return 0
    scratch = Path.cwd() / ".tmp"
    scratch.mkdir(exist_ok=True)
    with tempfile.TemporaryDirectory(dir=scratch, prefix="wrperl-") as directory:
        if not stdin:
            template = Path(directory) / "project.wasm"
            template.write_bytes(image)
        command = [sys.executable, "-IB", SDK / "tools/xmake/run_guest.py", template,
                   "--workdir", directory, "--engine", args.run, "--core", "3.0",
                   "--query", "perl-stdin" if stdin else "perl-runtime",
                   "--threads" if profile.threads else "--no-threads", "--eh" if args.eh else "--no-eh",
                   "--mte" if profile.mte else "--no-mte", "--memory64" if memory64 else "--no-memory64"]
        if profile.adm_bits:
            command.append("--adm")
        if args.memtag_mode:
            command.extend(("--memtag-mode", args.memtag_mode))
        command.extend("--perl-arg=" + value for value in argv[split + 1:])
        return subprocess.run(command).returncode


if __name__ == "__main__":
    try:
        sys.exit(main(sys.argv[1:]))
    except (OSError, KeyError, ValueError, subprocess.SubprocessError) as exc:
        sys.exit(f"wrperl.py: {exc}")
