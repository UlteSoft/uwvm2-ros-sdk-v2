#!/usr/bin/env python3
"""Build an external JavaScript project with the installed WASIp1 QuickJS interpreter."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile

SELF = Path(__file__).resolve()
ROOT = SELF.parents[1] if SELF.parent.name == "bin" else SELF.parents[3]
ENGINE = ROOT / "src/compilers/js"
sys.path[:0] = [str(ENGINE), str(ROOT / "install")]
from driver import PLATFORM_MODULES, import_address, operation_signatures, selected_platform, selection, source_modules
from guest_profile import CFAMILY_DEFAULT, Profile
from project_image import embed, encode


def digest(path):
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def member(lock, name, profile):
    record = lock["members"].get(name)
    if record is None:
        raise ValueError("no precompiled QuickJS interpreter for " + profile.identity)
    path = ROOT / name
    if (record["profile"] != profile.to_dict() or path.stat().st_size != record["bytes"] or
            digest(path) != record["sha256"]):
        raise ValueError("installed QuickJS package disagrees with its profile or digest: " + name)
    return path


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--version", action="version", version="QuickJS 2026-06-04 (WROS WASIp1)")
    parser.add_argument("script", type=Path)
    parser.add_argument("--entry-name")
    parser.add_argument("--module", action="append", default=[], metavar="NAME=FILE")
    parser.add_argument("--platform")
    parser.add_argument("--ros-operation", action="append", default=[])
    parser.add_argument("--ros-abi", action="store_true")
    parser.add_argument("--target", default=CFAMILY_DEFAULT)
    parser.add_argument("--core", choices=("3.0",), default="3.0")
    parser.add_argument("--build-receipt", action="store_true")
    for flag, default in (("eh", True), ("threads", False), ("mte", None), ("memory64", None)):
        parser.add_argument("--" + flag, action=argparse.BooleanOptionalAction, default=default)
    produce = parser.add_mutually_exclusive_group(required=True)
    produce.add_argument("-o", "--output", type=Path)
    produce.add_argument("--run", choices=("int", "aot"))
    parser.add_argument("--memtag-mode", choices=("no", "unchecked", "checked"))
    args = parser.parse_args()
    if args.memtag_mode and not args.run:
        parser.error("--memtag-mode selects a running VM and requires --run")
    if args.build_receipt and not args.output:
        parser.error("--build-receipt requires an output file")
    profile = Profile.for_target(args.target, threads=args.threads, mte=args.mte,
                                 exceptions="eh" if args.eh else "noeh")
    memory64 = profile.memory64_enabled(args.memory64)
    platform = selected_platform(args.platform)
    entry = args.entry_name or args.script.name
    sources = source_modules(args.script, entry, args.module, platform)
    operations = set(args.ros_operation) | ({"abi"} if args.ros_abi else set())
    selection(operations,platform)
    lock = json.loads((ROOT / f"share/uwros/js/{profile.target}-wasip1/release.json").read_bytes())
    if (lock.get("schema") != 2 or lock.get("language") != "js" or lock.get("version") != "2026-06-04"
            or (lock.get("width"), lock.get("adm_bits")) != (profile.address_bits, profile.adm_bits)):
        raise ValueError("unexpected QuickJS release manifest")
    folder = f"{profile.triple}/{profile.flavor}"
    template = member(lock, f"shared/{folder}/quickjs.wasm", profile)
    if args.output:
        output = args.output.resolve()
        if output.suffix != ".wasm" or output.is_relative_to(ROOT / "shared"):
            parser.error("choose a .wasm output outside the installed runtime directory")
        scratch = output.parent
    else:
        scratch = Path(os.environ.get("TMPDIR") or Path.cwd() / ".tmp").resolve()
    scratch.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=scratch, prefix=".wrjs-") as temporary:
        work = Path(temporary)
        if operations:
            from link_image import build
            library = member(lock, f"lib/{folder}/libquickjs.a", profile)
            producer = member(lock, f"lib/{folder}/quickjs.json", profile)
            backend = ROOT.parent.parent / "c/binary"
            selection_file = json.loads((ROOT / "selection.json").read_bytes())
            compiler = json.loads((backend / "selection.json").read_bytes())
            if (compiler["commit"] != selection_file["commit"] or compiler["language"] != "c" or
                    compiler["host"] != selection_file["host"] or compiler["mode"] != "binary"):
                raise ValueError("QuickJS adapters require the matching installed C SDK")
            build(backend, library, work, operations=operations, archive_receipt=producer, platform=platform)
            template = work / "quickjs.wasm"
            signatures = operation_signatures(platform)
            rows = json.loads((work / "image.json").read_bytes())["imports"]
            actual = {(r["module"],r["name"]): {"parameters": r["params"], "results": r["results"]}
                      for r in rows if r["module"] in ("uwvm_ros_v2",*PLATFORM_MODULES.values())}
            if actual != {import_address(name): signatures[name] for name in operations}:
                raise ValueError("linked JavaScript imports disagree with the selected ROS signatures")
        guest = work / "app.wasm"
        guest.write_bytes(embed(template.read_bytes(), encode(sources)))
        if args.output:
            if args.build_receipt:
                receipt = dict(language="js", interpreter="QuickJS", version=lock["version"],
                               profile=profile.to_dict(), operations=sorted(operations),
                               template_sha256=digest(template), wasm_sha256=digest(guest),
                               modules={name: hashlib.sha256(data).hexdigest() for name, data in sources.items()})
                note = work / "build.json"
                note.write_text(json.dumps(receipt, indent=2) + "\n")
                os.replace(note, str(output) + ".wros-js.json")
            os.replace(guest, output)
            return 0
        runner = [sys.executable, "-IB", ROOT / "tools/xmake/run_guest.py", guest, "--workdir", work,
                  "--engine", args.run, "--core", "3.0", "--query", "js-runtime", "--query", "realtime-clock",
                  "--eh" if args.eh else "--no-eh", "--threads" if args.threads else "--no-threads",
                  "--mte" if profile.mte else "--no-mte", "--memory64" if memory64 else "--no-memory64"]
        if profile.adm_bits:
            runner.append("--adm")
        if args.memtag_mode:
            runner.extend(("--memtag-mode", args.memtag_mode))
        if "abi" in operations:
            runner.extend(("--query", "abi"))
        return subprocess.run(runner).returncode


if __name__ == "__main__":
    try:
        sys.exit(main())
    except (KeyError, OSError, ValueError, subprocess.SubprocessError) as error:
        sys.exit(f"wrjs.py: {error}")
