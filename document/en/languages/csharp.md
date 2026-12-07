# C#

[简体中文](../../zh/languages/csharp.md)

The C# selection builds a Core WebAssembly command for WASIp1 with .NET SDK 10.0.404, ILLink and Mono 10.0.15. The generic profile has Linux x86-64 and AArch64 host packages. It installs the matching C selection for the final native link. Roslyn compiles the declared C# files into one managed assembly before IL trimming and ahead-of-time compilation.

```sh
python3 install.py --commit "$SDK_COMMIT" --prefix "$PWD/wros" install --language csharp --platform generic
```

Set `UWVM_ROS_SDK_ROOT` to the C# selection directory printed by the installer. Copy `examples/csharp` from that directory to a writable project directory, then build and run the example there. It prints `C# sample total: 15`. Xmake runs the resulting command with the interpreter and LLVM engines.

```sh
"$UWVM_ROS_SDK_ROOT/bin/wrcs.py" -o samples.wasm -- Program.cs
"$UWVM_ROS_SDK_ROOT/bin/xmake" build
"$UWVM_ROS_SDK_ROOT/bin/xmake" test
```

Pass all source filenames after `--`. For additional managed dependencies, repeat `--reference path/to/Assembly.dll` or declare them with `add_wros_references("path/to/Assembly.dll")` in Xmake. The installed SDK supplies its reference assemblies, Mono runtime and project build inputs for offline use.

The default `wasm64_adm16` command uses Core 3.0, standard Wasm EH, unshared memory and MTE. Use `--target wasm64_adm16 --no-mte` for uninstrumented ADM16, `--target wasm64` for plain 64-bit pointers or `--target wasm32` for Microsoft's upstream 32-bit runtime. The 64-bit profiles use the UWVM WASIp1 memory64 extension. The local test query is `dotnet-runtime`. [Runtime source and rebuild instructions](../../../src/runtimes/dotnet/README.md)
