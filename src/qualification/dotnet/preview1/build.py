#!/usr/bin/env python3
"""Build the pinned Mono WASIp1 AOT qualification command."""

import argparse
import os
from pathlib import Path
import re
import subprocess
import sys
import tempfile
from xml.sax.saxutils import quoteattr


SDK_VERSION = "10.0.404"
RUNTIME_VERSION = "10.0.15"
FIXTURE = Path(__file__).resolve().parent


def scene_tables(root, dotnet, cross, assemblies, env):
    icalls = root / "runtime-icalls.h"
    with icalls.open("wb") as output:
        subprocess.run([cross, "--print-icall-table"], cwd=root, env=env, stdout=output, check=True)
    pack = dotnet / "packs/Microsoft.NET.Runtime.WebAssembly.Wasi.Sdk" / RUNTIME_VERSION
    builder = pack / "tasks/net10.0/WasmAppBuilder.dll"
    modules = ";".join(map(str, assemblies))
    project = root / "Tables.proj"
    project.write_text(f"""<Project>
  <UsingTask TaskName="Microsoft.WebAssembly.Build.Tasks.ManagedToNativeGenerator" AssemblyFile={quoteattr(str(builder))} />
  <ItemGroup><Managed Include={quoteattr(modules)} /></ItemGroup>
  <Target Name="Generate">
    <ManagedToNativeGenerator Assemblies="@(Managed)" RuntimeIcallTableFile="runtime-icalls.h"
      IcallOutputPath="icall-table.h" PInvokeOutputPath="pinvoke-unfiltered.h"
      PInvokeModules="wros_sdk;libSystem.Native;libSystem.IO.Compression.Native;libSystem.Globalization.Native"
      InterpToNativeOutputPath="wasm_m2n_invoke.g.h" CacheFilePath="tables.cache" IsLibraryMode="false" />
  </Target>
</Project>
""")
    subprocess.run([dotnet / "dotnet", "msbuild", project, "-t:Generate", "-nologo", "-nodeReuse:false"],
                   cwd=root, env=env, check=True)
    # This pinned pack also generates WASIp2 polling bindings. The qualification
    # links the Preview 1 command and keeps its generated native symbol tables.
    text = (root / "pinvoke-unfiltered.h").read_text()
    text, declarations = re.subn(r'^__attribute__\(\(import_module\("wasi:[^"]+"\),import_name\("[^"]+"\)\)\)\nextern [^;]+;\n',
                                  "", text, flags=re.MULTILINE)
    text, arrays = re.subn(r'^static PinvokeImport wasi_[a-zA-Z0-9_]+\s*\[\] = \{.*?^\};\n',
                            "", text, flags=re.MULTILINE | re.DOTALL)
    text, tables = re.subn(r'^    \{"wasi:[^"]+", wasi_[^}]+\},?\n', "", text, flags=re.MULTILINE)
    if (declarations, arrays, tables) != (3, 2, 2) or '"wasi:' in text or '"wros_scene_abi"' not in text:
        raise ValueError("the Mono native symbol table differs from the pinned WASIp1 qualification")
    (root / "pinvoke-table.h").write_text(text)
    (root / "driver-gen.c").write_text("""extern void **mono_aot_module_Payload_info;
static void register_aot_modules(void)
{
    mono_aot_register_module(mono_aot_module_Payload_info);
}
""")


def build(args):
    sdk = args.c_sdk.resolve(strict=True)
    sys.path.insert(0, str(sdk / "install"))
    from compiler import compiler_environment, make_command
    from guest_profile import Profile
    from imports import inspect
    from portable_cc import prepare

    profile = Profile.for_target("wasm32", "3.0", False, False, "eh")
    backend, receipt = prepare(sdk, language="c", profile=profile)
    dotnet = args.dotnet.resolve(strict=True)
    packs = dotnet / "packs"
    runtime = packs / "Microsoft.NETCore.App.Runtime.Mono.wasi-wasm" / RUNTIME_VERSION / "runtimes/wasi-wasm"
    native = runtime / "native"
    aot_tools = packs / "Microsoft.NETCore.App.Runtime.AOT.linux-x64.Cross.wasi-wasm" / RUNTIME_VERSION / "tools"
    llvm_tools = args.llvm_tools.resolve(strict=True)
    output = args.output.resolve()
    stub = FIXTURE.parents[2] / "runtimes/dotnet/upstream/src/mono/wasi/runtime/stubs.c"

    with tempfile.TemporaryDirectory(prefix="wros-mono-", dir=output.parent) as directory:
        root = Path(directory)
        home = root / "home"
        home.mkdir()
        temporary = dict(HOME=str(home), TMPDIR=directory, TMP=directory, TEMP=directory)
        env = dict(os.environ, **temporary, DOTNET_ROOT=str(dotnet), DOTNET_CLI_HOME=str(home),
                   DOTNET_CLI_TELEMETRY_OPTOUT="1", DOTNET_NOLOGO="1", DOTNET_EnableDiagnostics="0",
                   DOTNET_PROCESSOR_COUNT="2", DOTNET_CLI_USE_MSBUILD_SERVER="0",
                   MONO_PATH=os.pathsep.join(map(str, (native, runtime / "lib/net10.0"))),
                   LD_LIBRARY_PATH=str(aot_tools))
        clang_env = dict(compiler_environment(backend), **temporary)

        def run(command, environment=env):
            subprocess.run(command, cwd=root, env=environment, check=True)

        def cc(arguments):
            command, _ = make_command(backend, (receipt,), profile, "c", list(map(str, arguments)), sjlj=False)
            run(command, clang_env)

        source = FIXTURE / ("Vector.cs" if args.vector else "Command.cs")
        refs = packs / "Microsoft.NETCore.App.Ref" / RUNTIME_VERSION / "ref/net10.0"
        references = ["/reference:" + str(path) for path in sorted(refs.glob("*.dll"))]
        if not references:
            raise ValueError("missing the pinned net10.0 reference assemblies")
        payload = root / "compiled/Payload.dll"
        payload.parent.mkdir()
        csc = dotnet / "sdk" / SDK_VERSION / "Roslyn/bincore/csc.dll"
        defines = ["/define:WROS_SCENE"] if args.scene else []
        run([dotnet / "dotnet", "exec", csc, "/nologo", "/noconfig", "/nostdlib+", "/target:exe",
             "/deterministic+", "/optimize+", "/out:" + str(payload), *references, *defines, source])
        bitcode = root / "payload.bc"
        options = ["llvmonly", "interp", "asmonly", "static", "deterministic", "no-opt", "no-direct-calls",
                   f"llvm-path={llvm_tools}", f"outfile={root / 'payload.s'}", f"llvm-outfile={bitcode}"]
        cross = aot_tools / "mono-aot-cross"
        run([cross, "--llvm", "--aot=" + ",".join(options), payload])
        assemblies = (payload, native / "System.Private.CoreLib.dll", runtime / "lib/net10.0/System.Runtime.dll")
        for path in assemblies:
            (root / path.name).symlink_to(path)
        cc(["-O2", "-x", "ir", "-c", bitcode, "-o", "payload.o"])
        cc(["-c", FIXTURE / "assemblies.s", "-o", "assemblies.o"])

        support = [FIXTURE / "alloc_vector.c"] if args.vector else []
        libraries = ("libmonosgen-2.0.a", "libmono-ee-interp.a", "libmono-icall-table.a", "libmono-wasm-nosimd.a",
                     "libmono-component-debugger-stub-static.a", "libmono-component-diagnostics_tracing-stub-static.a",
                     "libmono-component-hot_reload-stub-static.a", "libmono-component-marshal-ilgen-stub-static.a",
                     "libSystem.Native.a", "libz.a")
        includes = ["-I" + str(native / "include/mono-2.0")]
        if args.scene:
            scene_tables(root, dotnet, cross, assemblies, env)
            includes += ["-I" + str(native / "include/wasm"), "-I" + str(root),
                         "-I" + str(sdk / "include/u2rosv2/universal/c")]
            flags = ["-DENABLE_AOT", "-DDRIVER_GEN", "-DEE_MODE_LLVMONLY_INTERP", "-DGEN_PINVOKE",
                     "-DINVARIANT_GLOBALIZATION", "-DINVARIANT_TIMEZONE"]
            for name in ("runtime", "pinvoke"):
                cc(["-O2", *includes, *flags, "-c", native / "src" / (name + ".c"), "-o", name + ".o"])
            support = [FIXTURE / "scene.c", "runtime.o", "pinvoke.o", "-DWROS_MONO_SCENE=1"]
            libraries += ("libSystem.IO.Compression.Native.a", "libSystem.Globalization.Native.a", "libbrotlidec.a",
                          "libbrotlienc.a", "libbrotlicommon.a", "libicui18n.a", "libicuuc.a", "libicudata.a")
        staged = root / "command.wasm"
        cc(["-O2", *includes, FIXTURE / "command.c", *support,
            "assemblies.o", "payload.o", native / "src/synthetic-pthread.c", stub, "-Wl,-z,stack-size=8388608",
            *(native / name for name in libraries), "-lc++", "-lc++abi", "-lwasi-emulated-process-clocks",
            "-lwasi-emulated-signal", "-lwasi-emulated-mman", "-o", staged])
        memories, exports = [], {}
        imports = inspect(staged.read_bytes(), memory_layouts=memories, defined_function_exports=exports)
        modules = {"wasi_snapshot_preview1", "uwvm_ros_v2"} if args.scene else {"wasi_snapshot_preview1"}
        if ({row["module"] for row in imports} != modules
                or memories != [(32, 0, False, 16)] or exports.get("_start") != ([], [])):
            raise ValueError("expected a wasm32 WASIp1 command")
        if args.scene:
            scene, = (row for row in imports if row["module"] == "uwvm_ros_v2")
            if (scene["name"], scene["params"], scene["results"]) != ("abi", [], ["i32"]):
                raise ValueError("invalid scene query signature")
        os.replace(staged, output)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--c-sdk", required=True, type=Path)
    parser.add_argument("--dotnet", required=True, type=Path, help="pinned .NET SDK root with the WASI workload packs")
    parser.add_argument("--llvm-tools", required=True, type=Path, help="directory containing the official AOT opt tool")
    fixture = parser.add_mutually_exclusive_group()
    fixture.add_argument("--vector", action="store_true", help="build the managed array qualification")
    fixture.add_argument("--scene", action="store_true", help="build the managed scene query qualification")
    parser.add_argument("-o", "--output", required=True, type=Path)
    try:
        build(parser.parse_args())
    except (OSError, ValueError, subprocess.CalledProcessError) as error:
        parser.exit(1, f"Mono qualification: {error}\n")
