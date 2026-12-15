"""Link an actual WASI CPython command and check its final permission surface."""
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
RECIPE_ROOT = HERE.parents[2]
sys.path.insert(0, str(HERE))
import bundle
import wasip1

class RuntimeLayout:
    """Locate the interpreter, its target library and its build inputs for one profile."""

    def __init__(self, profile):
        suffix = Path(profile.triple) / profile.flavor
        self.shared = Path("shared") / suffix / "cpython.wasm"
        self.lib = Path("lib") / suffix / "cpython3.14"
        self.config = Path("include/sysroot/cpython3.14") / suffix
        self.producer = Path("share/uwros/cpython") / suffix / "producer.json"


LIBS = ["-lwasi-emulated-getpid", "-lwasi-emulated-signal", "-lwasi-emulated-process-clocks",
        "-lc-printscan-long-double", "-lm"]


def c_toolchain(sdk, cc_sdk=None):
    """Resolve the C SDK used to build and link the selected Python profile."""
    if cc_sdk is not None:
        return cc_sdk
    embedded = sdk / "libexec/cpython-c"
    return embedded if embedded.is_dir() else sdk.parents[1] / "c/binary"


def guest_profile(sdk, cc_sdk, target, threads, mte, eh):
    """Select the prebuilt interpreter's ABI without opening the C compiler."""
    policy = (cc_sdk if cc_sdk is not None else sdk) / "install"
    if not (policy / "guest_profile.py").is_file():
        policy = c_toolchain(sdk, cc_sdk) / "install"
    sys.path.insert(0, str(policy))
    from guest_profile import Profile
    return Profile.for_target(target, threads=threads, mte=mte, exceptions="eh" if eh else "noeh")


def backend(sdk, cc_sdk, profile):
    """Resolve the compiler command and authenticated runtime closure for this profile."""
    cc_sdk = c_toolchain(sdk, cc_sdk)
    sys.path.insert(0, str(cc_sdk / "install"))
    from compiler import compiler_environment, make_command
    from portable_cc import prepare
    toolchain, sysroot = prepare(cc_sdk, language="c", profile=profile)
    command, receipt = make_command(toolchain, [sysroot], profile, "c", ["-c"], verify=True)
    command.remove("-c")
    return command, receipt, toolchain, compiler_environment(toolchain)


AIMDK_MODULE = "uwvm_ros_v2.platform_extension.agibot.v1"
AIMDK_FIELDS = ("version","cdr.decode","cdr.encode","feedback.submit","feedback.take","command.submit","command.result")


AGILEX_MODULE = "uwvm_ros_v2.platform_extension.agilex.v1"
AGILEX_FIELDS = ("version","profile","wire.decode","wire.encode","feedback.submit","feedback.take","command.submit","command.result")


ALL_PLATFORMS = (
    "abb","agibot","agilex","booster","boston_dynamics","clearpath","deep_robotics","dobot",
    "doosan","elephant","fanuc","flexiv","fourier","franka","hello_robot","kinova","kuka",
    "leju","limx","nvidia","nvidia-groot","nvidia-isaac-ros","nvidia-isaac-sim","pal",
    "realman","robotis","ros","ros1","ros2","trossen","ubtech","ufactory","unitree",
    "universal_robots","wasi","yaskawa",
)
IDENT_TO_PLATFORM = {p.replace("-", "_"): p for p in ALL_PLATFORMS} | {p: p for p in ALL_PLATFORMS}


def import_address(name):
    head, sep, rest = name.partition(".")
    if sep and head in IDENT_TO_PLATFORM:
        plat = IDENT_TO_PLATFORM[head]
        return f"uwvm_ros_v2.platform_extension.{plat}.v1", rest
    return "uwvm_ros_v2", name


def operations(contract, names, platform="generic"):
    registry = {row["name"]: row["wasm_signature"] for row in contract["operations"]}
    if platform in ALL_PLATFORMS:
        fields = AIMDK_FIELDS if platform == "agibot" else AGILEX_FIELDS + ("rt.compute", "rt.validate") if platform == "franka" else AGILEX_FIELDS
        for prefix in {platform, platform.replace("-", "_")}:
            for field in fields:
                registry[prefix + "." + field] = {
                    "parameters": [] if field in ("version", "profile") else ["i64", "i32", "i64", "i64", "i64", "i64", "i64"],
                    "results": ["i32"],
                }
    selected = {}
    code, table = [], ["static const RawMethod methods[] = {"]
    for name in sorted(set(names)):
        signature = registry.get(name)
        if signature is None or not re.fullmatch(r"[a-z][a-z0-9_-]*(?:\.[a-z][a-z0-9_]*)*", name):
            raise ValueError("unknown ROSv2 operation: " + name)
        params = signature["parameters"]
        if (signature["results"] != ["i32"] or len(params) > 7 or any(t not in {"i32", "i64"} for t in params)):
            raise ValueError("unrepresentable Python ROS import: " + name)
        symbol = name.replace(".", "_").replace("-", "_")
        declaration = ", ".join("uint" + t[1:] + "_t" for t in params) or "void"
        args = ", ".join(f"(uint{t[1:]}_t)a[{i}]" for i, t in enumerate(params))
        module, field = import_address(name)
        code += [f'__attribute__((import_module("{module}"), import_name("{field}")))',
                 f"extern uint32_t ros_{symbol}({declaration});",
                 f"static uint32_t call_{symbol}(const uint64_t *a) {{ return ros_{symbol}({args}); }}"]
        mask = sum((t == "i64") << i for i, t in enumerate(params))
        table.append(f'    {{"{name}", {len(params)}, {mask}, call_{symbol}}},')
        selected[name] = signature
    return "\n".join([*code, *table, "    {NULL, 0, 0, NULL}", "};", ""]), selected


def link(sdk, output, platform, *, project=None, entry=None, sources=(), names=(), cc_sdk=None, debug=False, profile):
    """Produce a new guest atomically from the static interpreter and the chosen modules."""
    command, producer, toolchain, env = backend(sdk, cc_sdk, profile)
    from compiler import digest
    from imports import inspect
    runtime = sdk / "src/runtimes/cpython"
    layout = RuntimeLayout(profile)
    config = sdk / layout.config
    library = sdk / layout.lib / "libpython3.14.a"
    lib_receipt = json.loads((sdk / layout.producer).read_bytes())
    if any(lib_receipt[key] != producer[key] for key in ("profile", "closure_sha256")):
        raise ValueError("CPython and the selected C SDK have different guest profiles or sysroot contents")
    # make_command verifies the host executable and its pairing with the guest
    # sysroot producer. A portable libpython can originate from that producer
    # or from a source build with the selected host compiler.
    if lib_receipt["compiler_sha256"] not in (producer["compiler_sha256"], producer["sysroot_producer_sha256"]):
        raise ValueError("CPython build compiler is outside the selected SDK's authenticated compiler pair")
    for path in (library, config / "frozen.h", config / "pyconfig.h"):
        if digest(path) != lib_receipt["extracted"][path.name]:
            raise ValueError("CPython release input differs: " + path.name)
    contract_file = sdk / "share/abi/ros.json"
    if not contract_file.is_file():
        contract_file = sdk / "src/abi/contract.json"
    declarations, selected = operations(json.loads(contract_file.read_bytes()), names, platform)
    addresses = {import_address(name):name for name in selected}
    sysroot = Path(next(word[10:] for word in command if word.startswith("--sysroot=")))
    resource = Path(next(word[14:] for word in command if word.startswith("-resource-dir=")))
    shared = entry is None
    output = output.resolve()
    if output.suffix != ".wasm" or any(output == Path(path).resolve() for path in sources):
        raise ValueError("choose a new .wasm output separate from all Python inputs")
    output.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(prefix=".wrpy-", dir=output.parent) as scratch:
        work = Path(scratch)
        env.update(TMPDIR=str(work), SOURCE_DATE_EPOCH="1790812800")
        bundle.write(sdk, platform, work, project, entry, sources)
        (work / "operations.inc").write_text(declarations)
        denials, wrappers = wasip1.declarations(sysroot / "include" / profile.triple / "wasi/wasip1.h", shared, profile.threads)
        (work / "permissions.c").write_text(denials)
        artifact = work / "guest.wasm"
        flags = ["-O3", "-fdebug-compilation-dir=/wros/build",
                 f"-ffile-prefix-map={sdk}=/wros/sdk", f"-ffile-prefix-map={sysroot}=/wros/sysroot",
                 f"-ffile-prefix-map={resource}=/wros/resource", f"-ffile-prefix-map={work}=/wros/build"]
        if sdk != RECIPE_ROOT:
            flags.append(f"-ffile-prefix-map={RECIPE_ROOT}=/wros/sdk")
        if profile.mte:
            flags.append("-DUWROS_WASM_MTE=1")
        from frontend import shared_memory_link_flags
        memory = shared_memory_link_flags(profile, 1024, wasi_crt=True) if profile.threads else []
        unwind = ["-lunwind"] if profile.exceptions == "eh" else []
        flags += ["-I" + str(config), "-I" + str(runtime / "upstream/Include"), "-I" + str(work)]
        flags += ["-g"] if debug else ["-Wl,--strip-debug"]
        units = []
        session = RECIPE_ROOT / "platform/robot_state"
        if platform == "robot_state":
            if shared or names:
                raise ValueError("robot_state requires a static application without extra ROS operations")
            flags += ["-DWROS_ROBOT_STATE", "-ffp-contract=off"]
            units = [session / "session.c", session / "projection.c",
                     RECIPE_ROOT / "include/u2rosv2/platform/robot_state/py/guest.c"]
        subprocess.run([*command, *flags, HERE / "entry.c", "permissions.c", "sources.S", *units, library,
                        *wrappers, *LIBS, *unwind, *memory, "-Wl,-z,stack-size=8388608",
                        "-Wl,--threads=1", "-o", artifact], cwd=work, env=env, check=True)
        data = artifact.read_bytes()
        layouts = []
        imports = inspect(data, memory_layouts=layouts)
        if layouts != [(profile.address_bits, profile.adm_bits, profile.mte, 16)]:
            raise ValueError("unexpected CPython memory declaration: " + str(layouts))
        suffix = "_wasm64" if profile.address_bits == 64 else ""
        types = wasip1.signatures(profile.address_bits)
        fields = {name + suffix: name for name in wasip1.allowed(shared, profile.threads)}
        session_api = set()
        if units:
            import runpy
            session_api = runpy.run_path(str(session / "runtime_imports.py"))["session_imports"](imports)
        actual, wasi = set(), set()
        for row in imports:
            module, name = row["module"], row["name"]
            if profile.threads and (module, name) == ("env", "memory") and row["kind"] == 2:
                continue
            if (module, name) in session_api:
                continue
            if (module, name) in addresses:
                selection = addresses[module, name]
                args, returns = selected[selection]["parameters"], selected[selection]["results"]
                actual.add(selection)
            elif module == "wasi_snapshot_preview1" and name in fields:
                field = fields[name]
                args = types[field]
                returns = [] if field == "proc_exit" else ["i32"]
                wasi.add(field)
            elif profile.threads and (module, name) == ("wasi", "thread-spawn"):
                args, returns = ["i32"], ["i32"]
            else:
                raise ValueError(f"unexpected CPython import {module}.{name}")
            if row["kind"] != 0 or row["params"] != args or row["results"] != returns:
                raise ValueError("incompatible CPython core import signature: " + name)
        if actual != selected.keys():
            raise ValueError("linked ROSv2 imports differ from explicit selection")
        if shared and not wasip1.SHARED_ONLY <= wasi:
            raise ValueError("shared CPython is missing Preview1 imports: " + str(sorted(wasip1.SHARED_ONLY - wasi)))
        result = {"interpreter": "CPython 3.14.8", "profile": producer["profile"],
                  "link_compiler_sha256": producer["compiler_sha256"], "link_closure_sha256": producer["closure_sha256"],
                  "libpython_sha256": lib_receipt["extracted"][library.name], "sha256": digest(artifact),
                  "bytes": len(data), "imports": imports}
        os.replace(artifact, output)
    return result
