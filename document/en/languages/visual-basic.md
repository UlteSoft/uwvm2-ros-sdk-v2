# Visual Basic

[简体中文](../../zh/languages/visual-basic.md)

The Visual Basic selection builds a Core WebAssembly command for WASIp1 with .NET SDK 10.0.404, ILLink and Mono 10.0.15. The generic profile has Linux x86-64 and AArch64 host packages. It installs the matching C selection for the final native link. Roslyn uses Microsoft.VisualBasic.Core from the pinned reference pack. Declare an entry point in a module or class.

```sh
python3 install.py --commit "$SDK_COMMIT" --prefix "$PWD/wros" install --language visual-basic --platform generic
```

Set `UWVM_ROS_SDK_ROOT` to the Visual Basic selection directory printed by the installer. Copy `examples/visual-basic` from that directory to a writable project directory, then build and run the example there. It prints `Visual Basic sample total: 15`. Xmake runs the resulting command with the interpreter and LLVM engines.

```sh
"$UWVM_ROS_SDK_ROOT/bin/wrvb.py" -o samples.wasm -- Program.vb
"$UWVM_ROS_SDK_ROOT/bin/xmake" build
"$UWVM_ROS_SDK_ROOT/bin/xmake" test
```

Pass all source filenames after `--`. For additional managed dependencies, repeat `--reference path/to/Assembly.dll` or declare them with `add_wros_references("path/to/Assembly.dll")` in Xmake. The installed SDK supplies its reference assemblies, Mono runtime and project build inputs for offline use.

The default `wasm64_adm16` command uses Core 3.0, standard Wasm EH, unshared memory and MTE. Use `--target wasm64_adm16 --no-mte` for uninstrumented ADM16, `--target wasm64` for plain 64-bit pointers or `--target wasm32` for Microsoft's upstream 32-bit runtime. The 64-bit profiles use the UWVM WASIp1 memory64 extension. The local test query is `dotnet-runtime`. [Runtime source and rebuild instructions](../../../src/runtimes/dotnet/README.md)
