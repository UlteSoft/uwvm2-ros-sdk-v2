"""Finish one robot_state guest session build from reviewed compiler outputs.

Run in the SDK checkout. The check command prints the imports to review,
never approves them. Use separate scratch and output paths per invocation.
"""
import argparse
import hashlib
import json
from pathlib import Path
import runpy
import subprocess
import sys
import tempfile
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[3]
STATE = ROOT / "platform/robot_state"
BINDINGS = ROOT / "include/u2rosv2/platform/robot_state"
POLICY = ROOT / "src/compilers/cc/policy"
sys.path[:0] = [str(ROOT / "platform"), str(POLICY)]
from robot_state.runtime_imports import session_imports
from robot_state.deployment import signing_capabilities, startup_rights
from imports import inspect

SCRIPTS = {"lua": "lua/project", "ruby": "mruby/ruby_project", "tcl": "tcl/bundle",
           "r": "r/project", "perl": "perl/project", "php": "php/project", "cl": "ecl/project"}


def inventory(data, workspace=False):
    imports = inspect(data)
    expected = session_imports(imports)
    wasi = sorted({r["name"] for r in imports if r["module"] == "wasi_snapshot_preview1"})
    if any(r["kind"] != 0 or (r["module"] != "wasi_snapshot_preview1" and
           (r["module"], r["name"]) not in expected) for r in imports):
        raise ValueError("unexpected imports in observer")
    rights = ET.Element("recommendations")
    startup_rights(rights, wasi, private_workspace=workspace)
    return dict(sha256=hashlib.sha256(data).hexdigest(), import_count=len(imports),
                signing_capabilities=signing_capabilities(wasi), startup_imports=wasi,
                private_workspace=workspace,
                expected_startup_denials=[e.get("name") for e in rights if e.get("expose") == "deny"],
                suggested_startup_rights=ET.tostring(rights, encoding="unicode"))


def embed(args, work):
    lang, entry = args.language, args.entry
    runtime = args.runtime.read_bytes()
    if lang in ("js", "typescript"):
        if entry.suffix != ".mjs":
            raise ValueError("compile TypeScript to an ES module first")
        js = runpy.run_path(str(ROOT / "src/compilers/js/project_image.py"))
        project = {"main.mjs": entry.read_bytes(),
                   "guest.mjs": (BINDINGS / "js/guest.mjs").read_bytes()}
        return js["embed"](runtime, js["encode"](project))
    api = runpy.run_path(str(ROOT / "src/runtimes" / (SCRIPTS[lang] + ".py")))
    if lang == "r":
        combined = work / "main.R"
        combined.write_bytes((BINDINGS / "r/guest.R").read_bytes() + b"\n" + entry.read_bytes())
        entry = combined
    inputs = [runtime]
    if lang == "tcl":
        if not args.receipt:
            raise ValueError("Tcl requires the runtime build receipt")
        inputs.append(json.loads(args.receipt.read_text())["template_bytes"])
    return api["embed"](*inputs, api["project_files"]([entry]))


def link(args, work):
    out = work / "guest.wasm"
    if args.action == "objects":
        subprocess.run([args.linker, "--no-entry", "-z", "stack-size=32768", "--fatal-warnings",
                        *args.objects, args.archive, "-o", out], check=True)
    else:
        # The shared ABI only passes scalars. The module which owns all
        # WASIp1 pointers must have the first memory in the merged image.
        if args.language == "go":
            modules = [args.program, "command", args.session, "session"]
        else:
            name = "system:wros_guest" if args.language == "odin" else "session"
            modules = [args.session, name, args.program, "application"]
        subprocess.run([args.linker, *modules, "--enable-multimemory", "--enable-reference-types",
                        "--enable-bulk-memory", "--enable-sign-ext", "--enable-mutable-globals",
                        "--enable-nontrapping-float-to-int", "--rename-export-conflicts", "-o", out], check=True)
    return out.read_bytes()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--private-workspace", action="store_true",
                        help="include the optional supervised scratch directory in the suggestions")
    sub = parser.add_subparsers(dest="action", required=True)
    sub.add_parser("check").add_argument("image", type=Path)
    for name in ("embed", "merge", "objects"):
        command = sub.add_parser(name)
        command.add_argument("-o", "--output", type=Path, required=True)
        if name == "embed":
            command.add_argument("language", choices=(*SCRIPTS, "js", "typescript"))
            command.add_argument("--entry", type=Path, required=True)
            command.add_argument("--runtime", type=Path, required=True)
            command.add_argument("--receipt", type=Path)
        elif name == "merge":
            command.add_argument("language", choices=("wat", "as", "odin", "go"))
            command.add_argument("--linker", default="wasm-merge")
            command.add_argument("--program", type=Path, required=True)
            command.add_argument("--session", type=Path, required=True,
                                 help="session compiled for pointer memory 1 for Go and 0 otherwise")
        else:
            command.add_argument("--linker", default="wasm-ld")
            command.add_argument("--archive", type=Path, required=True)
            command.add_argument("objects", nargs="+", type=Path)
    args = parser.parse_args()
    if args.action == "check":
        report = inventory(args.image.read_bytes(), args.private_workspace)
    else:
        with tempfile.TemporaryDirectory(dir=args.output.parent) as tmp:
            build = embed if args.action == "embed" else link
            data = build(args, Path(tmp))
            report = inventory(data, args.private_workspace)
            with args.output.open("xb") as f:
                f.write(data)
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
