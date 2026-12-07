# AssemblyScript guests

The AssemblyScript driver emits Core Wasm from a TypeScript-like `.ts` source file. An application exports `_start(): void` and can import SDK operations from `./uwrosv2/<domain>`. The compiler checks the module, name and signature of each imported function in the output.

## Build an application

Choose `--language as` at installation on a host for which the pinned SDK revision lists AssemblyScript. Set `UWVM_ROS_SDK_ROOT` to the installed prefix and copy its `examples/as` directory into your own project. In that directory, run:

```sh
"$UWVM_ROS_SDK_ROOT/bin/wras.py" main.ts --ros-abi --build-receipt -o guest.wasm
"$UWVM_ROS_SDK_ROOT/bin/xmake" build
"$UWVM_ROS_SDK_ROOT/bin/xmake" test -j1
```

The default target is `wasm64_adm16`, with MTE and EH enabled and threads disabled. The build receipt records the emitted memory profile, the compiler digest, the guest digest and actual imports. To build with 64-bit references and plain memory, use:

```sh
"$UWVM_ROS_SDK_ROOT/bin/wras.py" main.ts --target wasm64 --no-mte --ros-abi -o plain.wasm
```

`--target wasm32` selects 32-bit references. The ADM spelling is `wasmN_admM`, where N is the pointer width and M is the number of ignored address bits. The `--memory64` switch enables the instruction set independently of a wasm32 reference ABI. AssemblyScript's current runtime supports single-threaded guests. Its EH switch enables the Wasm feature. Source-level `try/catch` and ADM source maps remain unsupported.

## Platform drivers

Copy `examples/<platform>/as` for a driver using the SDK's bounded request and reply buffers. Its Xmake project selects `wasm32`, plain memory and `as_driver = true`. From that project directory you can also run:

```sh
"$UWVM_ROS_SDK_ROOT/bin/wras.py" main.ts --target wasm32 --no-mte --ros-driver -o guest.wasm
```

The fixed staging window occupies one private page. Use a general application profile for source-defined data, heap objects and ADM memory. The release status for a given revision depends on installation and execution of the matching host package. [Installation and Xmake](../install-xmake.md)
