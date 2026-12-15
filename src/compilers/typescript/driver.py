#!/usr/bin/env python3
"""@file wrts
@brief Type-check TypeScript and compile the application and interpreter into one Wasm module."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import tempfile

PROGRAM = Path(__file__).resolve()
HERE = PROGRAM.parents[1] / "src/compilers/typescript" if PROGRAM.parent.name == "bin" else PROGRAM.parent
sys.path.insert(0, str(HERE.parent))
from sdk_layout import CONTRACT, ROOT, include_root, selected_platform
RELEASE = "1581ad9a53c0c2e95847b9ab4d4b576dedc4d0d1db2c3ad5e5e8fe0f89e038bc"
SOURCE_LIMIT = 1024 * 1024


def digest(path):
    """@brief Hash the exact bytes of a build input or output."""
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def compiler():
    """Return the verified TypeScript release and its installed native QuickJS host."""
    manifest = HERE / "release.json"
    if digest(manifest) != RELEASE:
        raise ValueError("unrecognized TypeScript release")
    inputs = json.loads(manifest.read_bytes())
    directory = HERE / "compiler"
    for name, expected in inputs["files"].items():
        if digest(directory / name) != expected:
            raise ValueError("unexpected TypeScript compiler input: " + name)
    selection = json.loads((ROOT / "selection.json").read_bytes())
    host = ROOT / "share/toolchains/typescript-host"
    installed = json.loads((host / "host.json").read_bytes())
    locks = json.loads((HERE / "debian-hosts.json").read_bytes())
    package = locks["hosts"][selection["host"]]
    js = ROOT.parent.parent / "js/binary"
    companion = json.loads((js / "selection.json").read_bytes())
    if (companion["language"] != "js" or companion["mode"] != "binary" or
            any(companion[k] != selection[k] for k in ("commit", "platform", "host"))):
        raise ValueError("TypeScript requires the JavaScript SDK from the same selection")
    if installed.get("provider") == "host-node" and os.environ.get("WROS_OFFLINE_HOST_FALLBACK") == "1":
        return directory, [Path(installed["node"])], js
    if (selection["language"] != "typescript" or installed["host"] != selection["host"] or
            installed["version"] != locks["version"] or installed["loader"] != package["loader"] or
            digest(host / "bin/qjs") != package["elf_sha256"]):
        raise ValueError("unexpected TypeScript native compiler host")
    native = [host / "lib" / package["loader"], "--inhibit-cache", "--library-path", host / "lib", host / "bin/qjs"]
    return directory, native, js


ALL_NON_GENERIC = (
    "abb", "agibot", "agilex", "booster", "boston_dynamics", "clearpath", "deep_robotics", "dobot",
    "doosan", "elephant", "fanuc", "flexiv", "fourier", "franka", "hello_robot", "kinova", "kuka",
    "leju", "limx", "nvidia", "nvidia-groot", "nvidia-isaac-ros", "nvidia-isaac-sim", "pal",
    "realman", "robotis", "ros", "ros1", "ros2", "trossen", "ubtech", "ufactory", "unitree",
    "universal_robots", "wasi", "yaskawa",
)
AIMDK_FIELDS = ("version", "cdr.encode", "cdr.decode", "feedback.submit", "feedback.take", "command.submit", "command.result")
AGILEX_FIELDS = ("version", "profile", "wire.encode", "wire.decode", "feedback.submit", "feedback.take", "command.submit", "command.result")


def sdk_declarations(operations, platform="generic"):
    """@brief Declare only the selected, registered ROSv2 methods for strict type checking."""
    catalog = json.loads(CONTRACT.read_bytes())
    published = {row["name"] for row in catalog["operations"]}
    universal = set(published)
    if platform in ALL_NON_GENERIC:
        fields = AIMDK_FIELDS if platform == "agibot" else AGILEX_FIELDS + ("rt.compute", "rt.validate") if platform == "franka" else AGILEX_FIELDS
        for prefix in {platform, platform.replace("-", "_")}:
            for field in fields:
                published.add(f"{prefix}.{field}")
    if unknown := set(operations) - published:
        raise ValueError("unknown ROSv2 operations: " + ", ".join(sorted(unknown)))
    methods = {"abi": "abi(): number", "capability.open": "open(alias: string): WrosCapability | number",
               "capability.close": "close(handle: WrosCapability): number"}
    body = ["declare function print(...data: unknown[]): void;",
            "declare const console: { log(...data: unknown[]): void };",
            "interface WrosCapability { readonly __wrosCapability: unique symbol }",
            "interface WrosReply { readonly status: number; readonly written: bigint; readonly data: ArrayBuffer | null }",
            "declare const wros: {",
            "  addressOf(buffer: ArrayBuffer): bigint;",
            "  raw?: Record<string, (...args: Array<number | bigint>) => number>;",
            ]
    for op in operations:
        if op in universal:
            body.append("  " + methods.get(op, json.dumps(op) +
                        "(handle: WrosCapability | null, input: ArrayBuffer, capacity: number): WrosReply") + ";")
    return "\n".join([*body, "};", ""])


def _domain_helper_name(op_name):
    if op_name == "abi":
        return "abiVersion"
    if op_name == "capability.open":
        return "openRecord"
    if op_name == "capability.close":
        return "closeRecord"
    parts = op_name.split(".")
    tail = parts[2:] if parts[:2] == ["module", "call"] else parts[1:]
    snake = "_".join(tail)
    segs = [p for p in snake.split("_") if p]
    camel = segs[0] + "".join(p.capitalize() for p in segs[1:]) if segs else snake
    return camel + "Record"


def sdk_modules(operations, platform):
    include = include_root("typescript")
    public = include / "universal/typescript/uwrosv2"
    # Filter by (domain, function). Many independent domains export an
    # openRecord or readRecord helper and may have different grants.
    selected = {}
    allowed = set(operations)
    for row in json.loads(CONTRACT.read_bytes())["operations"]:
        name = row["name"]
        if name in allowed:
            selected.setdefault(row["domain"], set()).update(
                ("wr_" + name.replace(".", "_"), _domain_helper_name(name)))

    def select_exports(match):
        domain = match[2]
        names = [n.strip() for n in match[1].split(",") if n.strip() in selected.get(domain, ())]
        return f'export {{ {", ".join(names)} }} from "uwrosv2/{domain}";' if names else ""

    index = re.sub(r'^export \{ ([^{}]+) \} from "uwrosv2/(\w+)";$', select_exports,
                   public.with_suffix(".d.ts").read_text(), flags=re.M)
    modules = {"uwrosv2": index}
    for path in sorted(public.glob("*.d.ts")):
        domain = path.name.removesuffix(".d.ts")
        text = path.read_text()
        if domain not in ("memory", "status", "universal"):
            declarations = re.findall(r"^export declare function (\w+)([^\n]+);$", text, re.M)
            text = "\n".join("export declare function " + name + signature + ";"
                             for name, signature in declarations if name in selected.get(domain, ())) or "export {};"
        modules["uwrosv2/" + domain] = text
    if platform != "generic":
        adapter = include / "platform" / platform / "typescript"
        for path in sorted(adapter.rglob("*.d.ts")):
            name = path.relative_to(adapter).as_posix().removesuffix(".d.ts")
            modules[f"uwrosv2/platform/{platform}/{name}"] = path.read_text()
    return modules


def project(args):
    """@brief Snapshot uniquely named UTF-8 source files inside the selected root.
    @return Ordered virtual source files and per-file SHA-256 identities.
    """
    if not 1 <= len(args.sources) <= 128:
        raise ValueError("supply an entry and up to 127 project dependencies")
    root = (args.project_root or args.sources[0].parent).resolve(strict=True)
    remaining = SOURCE_LIMIT
    files, hashes = [], {}
    for source in args.sources:
        path = source.resolve(strict=True)
        if not path.is_relative_to(root) or not path.is_file() or path.suffix != ".ts" or path.name.endswith(".d.ts"):
            raise ValueError("expected a project-local .ts implementation: " + str(source))
        name = path.relative_to(root).as_posix()
        if "\\" in name or name in hashes:
            raise ValueError("duplicate or ambiguous TypeScript module: " + name)
        with path.open("rb") as stream:
            data = stream.read(remaining + 1)
        remaining -= len(data)
        if remaining < 0 or b"\x00" in data:
            raise ValueError("expected up to 1 MiB of UTF-8 TypeScript")
        files.append({"name": name, "source": data.decode("utf-8-sig")})
        hashes[name] = hashlib.sha256(data).hexdigest()
    return files, hashes


def main():
    """@brief Publish the guest after type checking, linking and import verification."""
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("sources", type=Path, nargs="+", help="entry first, then all imported .ts files")
    p.add_argument("-o", "--output", type=Path, required=True)
    p.add_argument("--platform", help="platform ID (default: installed selection or generic)")
    p.add_argument("--project-root", type=Path, help="common module root (default: entry directory)")
    p.add_argument("--target", default="wasm64_adm16")
    p.add_argument("--core", choices=("3.0",), default="3.0")
    for option, default in (("threads", False), ("eh", True), ("mte", None), ("memory64", None)):
        p.add_argument("--" + option, action=argparse.BooleanOptionalAction, default=default)
    p.add_argument("--ros-operation", action="append", default=[])
    p.add_argument("--ros-abi", action="store_true")
    p.add_argument("--build-receipt", action="store_true")
    args = p.parse_args()
    platform_name = selected_platform(args.platform)
    files, hashes = project(args)
    if args.output.suffix != ".wasm":
        raise ValueError("choose a .wasm output")
    operations = sorted(set(args.ros_operation) | ({"abi"} if args.ros_abi else set()))
    declarations = sdk_declarations(operations, platform_name)
    with tempfile.TemporaryDirectory(dir=args.output.parent) as work:
        stage = Path(work).resolve()
        directory, native, backend_sdk = compiler()
        request = stage / "project.json"
        request.write_text(json.dumps(dict(sources=files, entry=files[0]["name"], declarations=declarations,
                                           sdkModules=sdk_modules(operations, platform_name))))
        emitted, wasm = stage / "modules.json", stage / "application.wasm"
        driver = (HERE / "compile.cjs") if native[-1].name == "node" else (HERE / "compile.mjs")
        subprocess.run([*native, driver, directory, request, emitted], cwd=stage,
                       env={"LANG": "C", "TZ": "UTC", "TMPDIR": str(stage)}, check=True)
        output = json.loads(emitted.read_bytes())
        entry = output["entry"]
        expected = {str(Path(name).with_suffix(".js")) for name in hashes}
        if set(output["modules"]) != expected or entry != str(Path(files[0]["name"]).with_suffix(".js")):
            raise ValueError("TypeScript emitted an unexpected module graph")
        paths = {}
        for name, text in output["modules"].items():
            path = stage / "emitted" / name
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(text)
            paths[name] = path
        script = paths[entry]
        args_js = [sys.executable, "-IB", backend_sdk / "bin/wrjs.py", script, "--entry-name", entry,
                   "-o", wasm, "--target", args.target, "--core", args.core, "--platform", platform_name]
        for key in ("threads", "eh", "mte", "memory64"):
            value = getattr(args, key)
            if value is not None:
                args_js.append(("--" if value else "--no-") + key)
        if args.build_receipt:
            args_js.append("--build-receipt")
        for name, path in paths.items():
            if name != entry:
                args_js.extend(["--module", name + "=" + str(path)])
        for op in operations:
            args_js.extend(["--ros-operation", op])
        subprocess.run(args_js, check=True, env=dict(os.environ, UWVM_ROS_SDK_ROOT=str(backend_sdk)))
        if args.build_receipt:
            backend = Path(str(wasm) + ".wros-js.json")
            js = json.loads(backend.read_bytes())
            if (digest(wasm) != js["wasm_sha256"] or js["operations"] != operations
                    or any(js["modules"].get(name) != digest(path) for name, path in paths.items())):
                raise ValueError("TypeScript and JavaScript receipts disagree")
            note = dict(language="typescript", compiler_release_sha256=RELEASE, compiler="TypeScript 5.9.3",
                        compiler_driver_sha256=digest(driver), project_checker_sha256=digest(HERE / "project.mjs"),
                        profile=js["profile"], target="ES2022", strict=True,
                        modules="ES2022", entry=files[0]["name"], inputs=hashes, operations=operations,
                        javascript_sha256=digest(script), emitted_modules={name: digest(path) for name, path in paths.items()}, interpreter_receipt_sha256=digest(backend),
                        wasm_sha256=js["wasm_sha256"])
            (stage / "note").write_text(json.dumps(note, indent=2) + "\n")
            os.replace(stage / "note", str(args.output) + ".wros-ts.json")
            os.replace(backend, str(args.output) + ".wros-js.json")
        os.replace(wasm, args.output)


if __name__ == "__main__":
    try:
        main()
    except (KeyError, ValueError, OSError, subprocess.SubprocessError) as error:
        sys.exit("wrts: " + str(error))
