#!/usr/bin/env python3
"""Package PHP files as a standalone WASIp1 command and execute them with uwvm2-ros."""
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
sys.path[:0] = [str(SDK / "src/runtimes/php"),
                str(SDK / ("install" if HERE.parent.name == "bin" else "src/compilers/cc/policy")),
                str(SDK / "src/compilers")]
from guest_profile import CFAMILY_DEFAULT, CFAMILY_TARGETS, Profile
from project import embed, project_files
from stage_interpreter_sdk import stage_project_with_sdk


def interpreter(profile):
    """Authenticate the installed interpreter and its guest profile."""
    base = f"{profile.target}-wasip1"
    manifest = json.loads((SDK / "share/uwros/php" / base / "release.json").read_bytes())
    key = f"shared/{profile.triple}/{profile.flavor}/php.wasm"
    if (manifest.get("schema") != 2 or manifest.get("language") != "php" or
            manifest.get("version") != "8.4.13" or (manifest.get("width"), manifest.get("adm_bits")) != (profile.address_bits, profile.adm_bits)):
        raise ValueError("invalid PHP interpreter manifest")
    item = manifest["members"][key]
    path = SDK / key
    template = path.read_bytes()
    if (item["profile"] != profile.to_dict() or len(template) != item["bytes"] or
            hashlib.sha256(template).hexdigest() != item["sha256"]):
        raise ValueError("PHP guest bytes differ from the selected release profile")
    return path, template


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--version", action="version", version="PHP 8.4.13 (WROS WASIp1)")
    parser.add_argument("sources", type=Path, nargs="+", help="project files, a directory with main.php, or stdin (-)")
    parser.add_argument("--entry", type=Path, help="PHP entry filename inside the project")
    parser.add_argument("--project-root", type=Path)
    parser.add_argument("--platform")
    parser.add_argument("--target", choices=CFAMILY_TARGETS, default=CFAMILY_DEFAULT)
    parser.add_argument("--core", choices=("3.0",), default="3.0")
    parser.add_argument("-O", choices=("1",), help="optimization used to build the Zend interpreter")
    for flag, default in (("mte", None), ("eh", True), ("threads", False), ("memory64", None)):
        parser.add_argument("--" + flag, action=argparse.BooleanOptionalAction, default=default)
    parser.add_argument("--memtag-mode", choices=("no", "unchecked", "checked"))
    mode = parser.add_mutually_exclusive_group(required=True)
    mode.add_argument("-o", "--output", type=Path)
    mode.add_argument("--run", choices=("int", "aot"))
    args = parser.parse_args()
    selection = json.loads((SDK / "selection.json").read_bytes())
    if selection["language"] != "php" or args.platform not in (None, selection["platform"]):
        parser.error("select the installed PHP platform")
    if args.memtag_mode is not None and not args.run:
        parser.error("--memtag-mode requires --run")
    stdin = args.sources == [Path("-")]
    if Path("-") in args.sources and (not stdin or not args.run or args.entry or args.project_root):
        parser.error("stdin requires --run and one '-' source")
    profile = Profile.for_target(args.target, threads=args.threads, mte=args.mte,
                                 exceptions="eh" if args.eh else "noeh")
    memory64 = profile.memory64_enabled(args.memory64)
    image, template = interpreter(profile)
    if not stdin:
        scratch_dir = (args.output.parent if args.output else (args.project_root or Path.cwd())).resolve()
        scratch_dir.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory(dir=scratch_dir, prefix=".wrphp-sdk-") as sdk_stage:
            s_srcs, s_entry, s_root = stage_project_with_sdk(SDK, "php", selection["platform"], args.sources, args.entry, args.project_root, Path(sdk_stage))
            template = embed(template, project_files(s_srcs, s_entry, s_root))
    if args.output:
        output = args.output.resolve()
        if output.suffix != ".wasm" or output.is_relative_to(SDK / "shared"):
            parser.error("choose a .wasm output outside the installed runtime directory")
        output.parent.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory(dir=output.parent, prefix=".wrphp-") as stage:
            pending = Path(stage) / "app.wasm"
            pending.write_bytes(template)
            os.replace(pending, output)
        return 0
    scratch = Path(os.environ.get("TMPDIR") or (Path.cwd() / ".tmp")).resolve()
    scratch.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=scratch, prefix="wrphp-") as directory:
        if not stdin:
            image = Path(directory) / "app.wasm"
            image.write_bytes(template)
        command = [sys.executable, "-IB", SDK / "tools/xmake/run_guest.py", image,
                   "--workdir", directory, "--engine", args.run, "--core", "3.0",
                   "--query", "php-stdin" if stdin else "php-runtime",
                   "--eh" if args.eh else "--no-eh", "--threads" if args.threads else "--no-threads",
                   "--mte" if profile.mte else "--no-mte", "--memory64" if memory64 else "--no-memory64"]
        if profile.adm_bits:
            command.append("--adm")
        if args.memtag_mode:
            command += ["--memtag-mode", args.memtag_mode]
        return subprocess.run(command).returncode


if __name__ == "__main__":
    try:
        sys.exit(main())
    except (KeyError, OSError, ValueError, subprocess.SubprocessError) as error:
        sys.exit(f"wrphp.py: {error}")
