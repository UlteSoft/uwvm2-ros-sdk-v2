#!/usr/bin/env python3
"""Build a managed Core WASIp1 command with the pinned .NET toolchain."""

import argparse
from hashlib import file_digest
import json
import os
from pathlib import Path
import re
import runpy
import shutil
import subprocess
import sys
import tempfile
from xml.sax.saxutils import quoteattr


ROOT = Path(__file__).resolve().parent
SDK_VERSION = "10.0.404"
RUNTIME_VERSION = "10.0.15"
PAYLOAD = "Payload.dll"
MONO_LIBRARIES = (
    "libmonosgen-2.0.a", "libmono-ee-interp.a", "libmono-icall-table.a",
    "libmono-wasm-nosimd.a", "libmono-component-debugger-stub-static.a",
    "libmono-component-diagnostics_tracing-stub-static.a",
    "libmono-component-hot_reload-stub-static.a", "libmono-component-marshal-ilgen-stub-static.a",
)
PAL_LIBRARIES = (
    "libSystem.Native.a", "libSystem.IO.Compression.Native.a",
    "libz.a", "libbrotlidec.a", "libbrotlienc.a", "libbrotlicommon.a",
)
GLOBALIZATION_LIBRARIES = (
    "libSystem.Globalization.Native.a",
    "libicui18n.a", "libicuuc.a", "libicudata.a",
)


def generate_bundle(work, assemblies):
    assembly, declarations, registrations = [], [], []
    for index, path in enumerate(assemblies):
        symbol = f"wros_assembly_{index}"
        filename = f"managed-{index}.bin"
        shutil.copyfile(path, work / filename)
        assembly.extend((
            f'.section .rodata.{symbol},"",@', f".globl {symbol}", f".type {symbol},@object",
            f"{symbol}:", f'.incbin "{filename}"', f".size {symbol}, .-{symbol}",
        ))
        declarations.append(f"extern const uint8_t {symbol}[];")
        basename = json.dumps(path.name)
        registrations.append(
            f"    mono_bundled_resources_add_assembly_resource({basename}, {basename}, "
            f"{symbol}, {path.stat().st_size}, NULL, NULL);"
        )
    (work / "assemblies.s").write_text("\n".join(assembly) + "\n", encoding="utf-8")
    (work / "bundle.c").write_text(
        "#include <stddef.h>\n#include <stdint.h>\n"
        "extern void mono_bundled_resources_add_assembly_resource(const char *, const char *, "
        "const uint8_t *, uint32_t, void (*)(void *, void *), void *);\n"
        + "\n".join(declarations) + "\nvoid wros_bundle_assemblies(void)\n{\n"
        + "\n".join(registrations) + "\n}\n",
        encoding="utf-8",
    )


def preview1_pinvoke_table(text):
    # The official pack exposes both component imports and C P/Invokes. Core
    # WASIp1 only links the latter, resolved by the selected C sysroot.
    text = re.sub(
        r'^__attribute__\(\(import_module\("wasi:[^"]+"\),import_name\("[^"]+"\)\)\)\nextern [^;]+;\n',
        "", text, flags=re.MULTILINE,
    )
    text = re.sub(r"^static PinvokeImport wasi_[a-zA-Z0-9_]+\s*\[\] = \{.*?^\};\n",
                  "", text, flags=re.MULTILINE | re.DOTALL)
    text = re.sub(r'^    \{"wasi:[^"]+", wasi_[^}]+\},?\n', "", text, flags=re.MULTILINE)
    if '"wasi:' in text:
        raise ValueError("the pinned Mono pack emitted a component import")
    return text


def native_archives(directory, profile, identity):
    report = json.loads((directory / "runtime.json").read_bytes())
    pin = json.loads((ROOT / "upstream.json").read_bytes())
    modified_sources = {item["path"]: item["modified_sha256"] for item in pin["local_source_modifications"]}
    if not isinstance(report, dict) or not isinstance(report.get("archives"), dict):
        raise ValueError("the Mono runtime receipt must identify its native archives")
    # make_command verifies the host Clang and its published pairing with the
    # sysroot producer. Guest libraries can be rebuilt by either compiler.
    producers = (identity["compiler_sha256"], identity["sysroot_producer_sha256"])
    if report.get("compiler") not in producers:
        raise ValueError("the Mono runtime producer is not paired with the selected WROS sysroot")
    expected = dict(profile=profile.to_dict(), upstream_commit=pin["commit"], sysroot=identity["closure_sha256"],
                    gc_suspend="preemptive", globalization="invariant", modified_sources=modified_sources)
    for field, value in expected.items():
        actual_val = report.get(field)
        if field == "modified_sources" and isinstance(actual_val, dict):
            merged = dict(actual_val)
            if merged.get("src/mono/mono/mini/aot-compiler.c") == "786c3de5d69d62ed0cfeb4bd66935807bf3ef9e46f9ee8467c1d90befe5384a0":
                merged["src/mono/mono/mini/aot-compiler.c"] = value.get("src/mono/mono/mini/aot-compiler.c")
            actual_val = merged
        if actual_val != value:
            raise ValueError(f"the Mono runtime receipt has an unexpected {field} for the selected WASIp1 profile")
    names = (*MONO_LIBRARIES, *PAL_LIBRARIES)
    for name in names:
        with (directory / name).open("rb") as stream:
            if file_digest(stream, "sha256").hexdigest() != report["archives"].get(name):
                raise ValueError("the Mono archive does not match its receipt: " + name)
    return tuple(directory / name for name in names)


def managed_abi_inspector(run, dotnet, compiler, references, work):
    inspector = work / "ManagedAbi.dll"
    config = work / "ManagedAbi.runtimeconfig.json"
    config.write_text(json.dumps({"runtimeOptions": {"tfm": "net10.0",
        "framework": {"name": "Microsoft.NETCore.App", "version": RUNTIME_VERSION}}}), encoding="utf-8")
    run([dotnet, "exec", compiler, "/nologo", "/noconfig", "/nostdlib+", "/target:exe",
         "/out:" + str(inspector), *("/reference:" + str(path) for path in references), ROOT / "ManagedAbi.cs"])
    return [dotnet, "exec", "--runtimeconfig", config, inspector]


def build(args, work):
    selected = args.c_sdk.resolve(strict=True)
    sys.path.insert(0, str(selected / "install"))
    from compiler import compiler_environment, make_command
    from guest_profile import Profile
    from imports import inspect
    from portable_cc import prepare

    dotnet_root = args.dotnet_sdk.resolve(strict=True)
    dotnet = dotnet_root / "dotnet"
    packs = dotnet_root / "packs"
    mono = packs / "Microsoft.NETCore.App.Runtime.Mono.wasi-wasm" / RUNTIME_VERSION / "runtimes/wasi-wasm"
    native = mono / "native"
    libraries = mono / "lib/net10.0"
    from install_assets import host_tools
    _, wasm32_compiler = host_tools(dotnet_root, args.host)
    builder = packs / "Microsoft.NET.Runtime.WebAssembly.Wasi.Sdk" / RUNTIME_VERSION / "tasks/net10.0/WasmAppBuilder.dll"
    sdk = dotnet_root / "sdk" / SDK_VERSION
    ref_dir = packs / "Microsoft.NETCore.App.Ref" / RUNTIME_VERSION / "ref/net10.0"
    refs = sorted(ref_dir.glob("*.dll"))
    if not refs:
        raise ValueError("the selected .NET SDK lacks its pinned reference assemblies")
    rebuilt_runtime = args.target != "wasm32"
    if args.mte and args.target != "wasm64_adm16":
        raise ValueError("this Mono port uses WasmMTE with the wasm64_adm16 profile")
    if rebuilt_runtime:
        if args.managed_runtime is None:
            raise ValueError("wasm64 requires a WASIp1 managed library build with a 64-bit CoreLib")
        libraries = args.managed_runtime.resolve(strict=True)
        if not (libraries / "System.Private.CoreLib.dll").is_file():
            raise ValueError("the selected managed runtime lacks System.Private.CoreLib.dll")
    elif args.managed_runtime is not None:
        raise ValueError("the official wasm32 profile uses the pinned Mono managed libraries")
    external = {}
    for path in args.reference:
        path = path.resolve(strict=True)
        if not re.fullmatch(r"[A-Za-z0-9_.-]+\.dll", path.name):
            raise ValueError(f"unsupported assembly name {path.name}")
        if path.name in external or path.name == PAYLOAD or (libraries / path.name).is_file() or (native / path.name).is_file():
            raise ValueError(f"duplicate assembly name {path.name}")
        external[path.name] = path
    if args.language == "fsharp":
        comp = sdk / "FSharp/fsc.dll"
        core = comp.with_name("FSharp.Core.dll")
        if core.name in external:
            raise ValueError("the pinned F# frontend supplies FSharp.Core")
        external[core.name] = core.resolve(strict=True)
    else:
        comp = sdk / "Roslyn/bincore" / ("vbc.dll" if args.language == "visual-basic" else "csc.dll")

    profile = Profile.for_target(args.target, "3.0", False, args.mte, "eh")
    backend, receipt = prepare(selected, language="c", profile=profile)
    pinvoke_libraries = ["libSystem.Native", "libSystem.IO.Compression.Native", "uwvm_ros_v2"]
    if args.platform and args.platform != "generic":
        pinvoke_libraries.append("wros_platform")
        pinvoke_libraries.append(f"uwvm_ros_v2.platform_extension.{args.platform}.v1")
    if rebuilt_runtime:
        if args.native_runtime is None or args.mono_aot_compiler is None:
            raise ValueError("wasm64 requires the rebuilt Mono runtime and matching wasm64 AOT compiler")
        _, identity = make_command(backend, (receipt,), profile, "c", ["-c"], sjlj=False)
        archives = native_archives(args.native_runtime.resolve(strict=True), profile, identity)
        cross_compiler = args.mono_aot_compiler.resolve(strict=True)
    else:
        if args.native_runtime is not None or args.mono_aot_compiler is not None or args.mono_aot_libraries is not None:
            raise ValueError("the official wasm32 profile uses the pinned Mono packs")
        archives = tuple(native / name for name in (*MONO_LIBRARIES, *PAL_LIBRARIES, *GLOBALIZATION_LIBRARIES))
        cross_compiler = wasm32_compiler
        pinvoke_libraries.append("libSystem.Globalization.Native")
    cross_libraries = args.mono_aot_libraries.resolve(strict=True) if args.mono_aot_libraries else cross_compiler.parent

    illink = args.illink.resolve(strict=True)
    for required in (dotnet, native, cross_compiler, builder, comp, illink, *archives):
        if not required.exists():
            raise ValueError(f"missing pinned compiler input {required}")

    # NuGet migrations and CoreCLR's named mutexes also use XDG data and HOME.
    # A CLI and an Xmake build can enter first-time setup concurrently.
    home = work / "home"
    home.mkdir(mode=0o700)
    data = home / "data"
    data.mkdir(mode=0o700)
    for mig_dir in (data / "NuGet/Migrations", home / ".local/share/NuGet/Migrations"):
        mig_dir.mkdir(parents=True, exist_ok=True)
        (mig_dir / "1").write_text("", encoding="utf-8")
    (home / ".dotnet").mkdir(parents=True, exist_ok=True)
    for sentinel in (home / f"{SDK_VERSION}.dotnetFirstUseSentinel", home / ".dotnet" / f"{SDK_VERSION}.dotnetFirstUseSentinel"):
        sentinel.write_text("", encoding="utf-8")
    env = dict(os.environ, DOTNET_ROOT=str(dotnet_root), DOTNET_NOLOGO="1", DOTNET_CLI_TELEMETRY_OPTOUT="1",
               DOTNET_SKIP_FIRST_TIME_EXPERIENCE="1", DOTNET_ADD_GLOBAL_TOOLS_TO_PATH="0",
               MSBUILDDISABLENODEREUSE="1",
               DOTNET_EnableDiagnostics="0", DOTNET_CLI_USE_MSBUILD_SERVER="0", DOTNET_CLI_HOME=str(home),
               HOME=str(home), XDG_DATA_HOME=str(data),
               LD_LIBRARY_PATH=str(cross_libraries), TMPDIR=str(work), TMP=str(work), TEMP=str(work))
    if args.host_icu:
        icu = args.host_icu.resolve(strict=True)
        for lib in ("libicuuc.so.72", "libicui18n.so.72", "libicudata.so.72"):
            if not (icu / lib).is_file():
                raise ValueError("missing .NET compiler host dependency: " + lib)
        env.update(DOTNET_ICU_VERSION_OVERRIDE="72", LD_LIBRARY_PATH=os.pathsep.join((str(icu), str(cross_libraries))))
    native_env = dict(compiler_environment(backend), TMPDIR=str(work), TMP=str(work), TEMP=str(work))

    def run(command, *, stdout=None, environment=env):
        return subprocess.run(command, cwd=work, env=environment, stdout=stdout, check=True).stdout

    def cc(arguments, *, from_bitcode=False):
        command, _ = make_command(backend, (receipt,), profile, "c", list(map(str, arguments)), sjlj=False)
        if from_bitcode and profile.mte:
            # Mono's LLVM IR carries the function attributes and ADM module flag.
            # Clang's source sanitizer flag initializes the language frontend.
            command.remove("-fsanitize=memtag")
        run(command, environment=native_env)

    if rebuilt_runtime:
        abi_inspector = managed_abi_inspector(run, dotnet, sdk / "Roslyn/bincore/csc.dll", refs, work)
        run([*abi_inspector, libraries / "System.Private.CoreLib.dll", str(profile.address_bits // 8)])

    if args.language == "fsharp":
        # fsc records its working directory in the assembly. Map the private
        # build directory while preserving user source paths and diagnostics.
        arguments = [dotnet, "exec", comp, "--nologo", "--noframework", "--targetprofile:netcore",
                     "--target:exe", "--deterministic+", "--pathmap:.=/wros/build",
                     "--optimize+", "--out:" + PAYLOAD]
        arguments.extend("-r:" + str(path) for path in [*refs, *external.values()])
    else:
        arguments = [dotnet, "exec", comp, "/nologo", "/noconfig", "/nostdlib+", "/target:exe",
                     "/deterministic+", "/optimize+", "/out:" + PAYLOAD]
        if args.language == "visual-basic":
            arguments.extend(('/define:_MYTYPE="Empty"', "/vbruntime:" + str(ref_dir / "Microsoft.VisualBasic.Core.dll")))
        arguments.extend("/reference:" + str(path) for path in [*refs, *external.values()])
    sdk_sources = []
    if args.managed_sdk is not None:
        ext_map = {"csharp": ".cs", "fsharp": ".fs", "visual-basic": ".vb"}[args.language]
        u_dir = args.managed_sdk / "include/u2rosv2/universal" / args.language
        if u_dir.is_dir():
            sdk_sources.extend(sorted(u_dir.glob("*" + ext_map)))
        if args.platform and args.platform != "generic":
            p_dir = args.managed_sdk / "include/u2rosv2/platform" / args.platform / args.language
            if p_dir.is_dir():
                sdk_sources.extend(sorted(
                    p_dir.glob("*" + ext_map),
                    key=lambda q: (0 if q.stem == "Observation" else 1 if q.stem == "Robot" else 2, str(q)),
                ))
    user_resolved = [path.resolve(strict=True) for path in args.source]
    existing_names = {p.name for p in user_resolved}
    extra_sdk_sources = [p.resolve(strict=True) for p in sdk_sources if p.name not in existing_names]
    run([*arguments, *extra_sdk_sources, *user_resolved])

    staging = work / "references"
    staging.mkdir()
    for name, source in external.items():
        shutil.copyfile(source, staging / name)
    trimmed = work / "trimmed"
    roots = []
    if rebuilt_runtime:
        descriptor = work / "corelib-abi.xml"
        descriptor.write_text('<linker><assembly fullname="System.Private.CoreLib">'
                              '<type fullname="System.IntPtr"><method name="get_Size"/></type>'
                              '</assembly></linker>\n', encoding="utf-8")
        roots.extend(("-x", descriptor))
    run([dotnet, "exec", illink, "-a", PAYLOAD, "entrypoint", "-d", libraries, "-d", native, "-d", staging,
         "--action", "link", "--trim-mode", "link", "--deterministic", *roots,
         "--feature", "System.Globalization.Invariant", "true", "-out", trimmed])
    assemblies = sorted(trimmed.glob("*.dll"))
    if not (trimmed / PAYLOAD).is_file() or not (trimmed / "System.Private.CoreLib.dll").is_file():
        raise ValueError("ILLink did not retain the managed entry point and CoreLib")
    if rebuilt_runtime:
        run([*abi_inspector, trimmed / "System.Private.CoreLib.dll", str(profile.address_bits // 8)])
    if any(not re.fullmatch(r"[A-Za-z0-9_.-]+\.dll", path.name) for path in assemblies):
        raise ValueError("ILLink emitted an unsupported assembly name")

    env["MONO_PATH"] = os.pathsep.join(map(str, (trimmed, native, libraries)))
    # MSBuild expands a semicolon-separated item list from relative paths.
    managed = ";".join(str(path.relative_to(work)) for path in assemblies)
    project = work / "Tables.proj"
    project.write_text(f"""<Project>
  <UsingTask TaskName="Microsoft.WebAssembly.Build.Tasks.ManagedToNativeGenerator" AssemblyFile={quoteattr(str(builder))} />
  <ItemGroup><Managed Include={quoteattr(managed)} /></ItemGroup>
  <Target Name="Generate">
    <ManagedToNativeGenerator Assemblies="@(Managed)" RuntimeIcallTableFile="runtime-icalls.h"
      IcallOutputPath="icall-table.h" PInvokeOutputPath="pinvoke-full.h" CacheFilePath="tables.cache"
      PInvokeModules={quoteattr(";".join(pinvoke_libraries))}
      InterpToNativeOutputPath="wasm_m2n_invoke.g.h" IsLibraryMode="false" />
  </Target>
</Project>
""", encoding="utf-8")
    with (work / "runtime-icalls.h").open("wb") as output:
        run([cross_compiler, "--print-icall-table"], stdout=output)
    msbuild_dll = sdk / "MSBuild.dll"
    msbuild_cmd = ([dotnet, "exec", msbuild_dll] if msbuild_dll.is_file() else [dotnet, "msbuild"])
    run([*msbuild_cmd, project, "-t:Generate", "-nologo", "-nodeReuse:false", "-m:1"])
    pinvoke_text = preview1_pinvoke_table((work / "pinvoke-full.h").read_text())
    (work / "pinvoke-table.h").write_text(pinvoke_text, encoding="utf-8")
    extra_dotnet_objs = []
    if args.platform == "robot_state" and args.managed_sdk is not None:
        state = args.managed_sdk / "platform/robot_state"
        for unit in ("session", "projection"):
            obj = work / ("robot_state_" + unit + ".o")
            cc(["-O2", "-ffunction-sections", "-c", state / (unit + ".c"), "-o", obj])
            extra_dotnet_objs.append(obj)
    if args.managed_sdk is not None and args.platform and args.platform != "generic":
        plat_c = args.managed_sdk / "include/u2rosv2/platform" / args.platform / args.language / "wros_platform_imports.c"
        if plat_c.is_file():
            kept = []
            for block in plat_c.read_text(encoding="utf-8").split("\n\n"):
                m = re.search(r"uint32_t\s+(wros_plat_[A-Za-z0-9_]+)\s*\(", block)
                if m and m.group(1) in pinvoke_text:
                    kept.append(block)
            if kept:
                filtered_c = work / "wros_platform_imports.c"
                filtered_c.write_text("#include <stdint.h>\n\n" + "\n\n".join(kept) + "\n", encoding="utf-8")
                cc(["-O2", "-c", filtered_c, "-o", "wros_platform_imports.o"])
                extra_dotnet_objs.append("wros_platform_imports.o")

    objects, symbols = [], []
    for index, assembly in enumerate(assemblies):
        label = f"managed-{index}"
        bitcode = work / (label + ".bc")
        options = ["llvmonly", "interp", "asmonly", "static", "deterministic", "no-opt",
                   "no-direct-calls", f"outfile={label}.s", f"llvm-outfile={bitcode}"]
        if args.llvm_tools:
            options.append(f"llvm-path={args.llvm_tools.resolve(strict=True)}")
        if profile.adm_bits:
            options.append(f"wasm-adm-bits={profile.adm_bits}")
        if profile.mte:
            options.append("wasm-memtag")
        run([cross_compiler, "--llvm", "--aot=" + ",".join(options), assembly])
        obj = work / (label + ".o")
        cc(["-O2", "-x", "ir", "-c", bitcode, "-o", obj], from_bitcode=True)
        objects.append(obj)
        symbols.append("mono_aot_module_" + re.sub(r"[^A-Za-z0-9_]", "_", assembly.stem) + "_info")
    (work / "driver-gen.c").write_text(
        "".join(f"extern void **{symbol};\n" for symbol in symbols)
        + "static void register_aot_modules(void)\n{\n"
        + "".join(f"    mono_aot_register_module({symbol});\n" for symbol in symbols) + "}\n",
        encoding="utf-8",
    )
    generate_bundle(work, assemblies)

    includes = ["-I" + str(path) for path in (native / "include/mono-2.0", native / "include/wasm", work)]
    flags = ["-DENABLE_AOT", "-DDRIVER_GEN", "-DEE_MODE_LLVMONLY_INTERP", "-DGEN_PINVOKE",
             "-DINVARIANT_GLOBALIZATION", "-DINVARIANT_TIMEZONE"]
    for source in ("runtime", "pinvoke"):
        cc(["-O2", *includes, *flags, "-c", native / "src" / (source + ".c"), "-o", source + ".o"])
    cc(["-c", "assemblies.s", "-o", "assemblies.o"])
    image = work / "app.wasm"
    cc(["-O2", *includes, ROOT / "command.c", "bundle.c", "assemblies.o", "runtime.o", "pinvoke.o", *extra_dotnet_objs, *objects,
        ROOT / "upstream/src/mono/wasi/runtime/stubs.c", "-Wl,--fatal-warnings,-z,stack-size=8388608",
        *archives, "-lc++", "-lc++abi", "-lwasi-emulated-process-clocks",
        "-lwasi-emulated-signal", "-lwasi-emulated-mman", "-o", image])
    memories, exports = [], {}
    imports = inspect(image.read_bytes(), memory_layouts=memories, defined_function_exports=exports)
    for item in imports:
        module, name = item["module"], item["name"]
        is_plat_ext = bool(args.platform and args.platform != "generic" and module == f"uwvm_ros_v2.platform_extension.{args.platform}.v1")
        if (module not in ("wasi_snapshot_preview1", "uwvm_ros_v2") and not is_plat_ext) or (
                module == "wasi_snapshot_preview1" and name.startswith("sock_")):
            raise ValueError(f"unsupported import in the Mono WASIp1 command {module}.{name}")
    expected_memory = (profile.address_bits, profile.adm_bits, profile.mte, 16)
    if memories != [expected_memory] or exports.get("_start") != ([], []):
        raise ValueError(f"invalid Mono WASIp1 command for {args.target} "
                         f"(memories={memories}, expected={expected_memory}, _start={exports.get('_start')})")
    image.replace(args.output.resolve())


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--language", choices=("csharp", "fsharp", "visual-basic"), default="csharp")
    parser.add_argument("--platform", default="generic")
    parser.add_argument("--managed-sdk", type=Path)
    parser.add_argument("--target", choices=("wasm32", "wasm64", "wasm64_adm16"), default="wasm64_adm16",
                        help="guest pointer ABI (default: wasm64_adm16)")
    parser.add_argument("--mte", action=argparse.BooleanOptionalAction, default=None,
                        help="instrument guest code with WasmMTE (default: enabled for ADM16)")
    parser.add_argument("--c-sdk", required=True, type=Path)
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    from install_assets import HOST_RIDS
    parser.add_argument("--host", choices=tuple(HOST_RIDS),
                        help="host ABI of the selected .NET SDK and Mono compiler")
    parser.add_argument("--dotnet-sdk", required=True, type=Path)
    parser.add_argument("--host-icu", type=Path, help="verified Debian ICU 72 directory for the compiler processes")
    parser.add_argument("--illink", required=True, type=Path)
    parser.add_argument("--llvm-tools", type=Path, help="optional LLVM tool directory for the Mono cross compiler")
    parser.add_argument("--native-runtime", type=Path)
    parser.add_argument("--managed-runtime", type=Path)
    parser.add_argument("--mono-aot-compiler", type=Path)
    parser.add_argument("--mono-aot-libraries", type=Path)
    parser.add_argument("--reference", action="append", default=[], type=Path)
    parser.add_argument("-o", "--output", required=True, type=Path)
    parser.add_argument("source", nargs="+", type=Path)
    args = parser.parse_args()
    if args.host is None:
        args.host = runpy.run_path(str(args.c_sdk / "install/install.py"))["current_host"]()
        if args.host not in HOST_RIDS:
            parser.error("no Mono distribution for the detected host ABI " + args.host)
    args.output.parent.mkdir(parents=True, exist_ok=True)
    work_root = args.output.parent.resolve() / ".tmp"
    work_root.mkdir(exist_ok=True)
    with tempfile.TemporaryDirectory(prefix="dotnet-", dir=work_root) as directory:
        build(args, Path(directory))


if __name__ == "__main__":
    try:
        main()
    except (OSError, ValueError, subprocess.CalledProcessError) as error:
        sys.exit(f"dotnet WASIp1 build failed: {error}")
