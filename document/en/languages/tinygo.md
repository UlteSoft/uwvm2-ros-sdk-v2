# TinyGo

Install the Go selection and run `wrgo --tinygo` from your Go module directory. The same SDK prefix contains the standard Go backend, the TinyGo 0.38.0 frontend and the WROS LLVM backend. [Installation and examples](go.md)

```sh
"$UWVM_ROS_SDK_ROOT/bin/wrgo" --tinygo . -o hello.wasm
```

TinyGo uses 32-bit Go words on a wasm32 target and 64-bit Go words on a wasm64 target. The default `wasm64_adm16` enables MTE and EH. The TinyGo runtime uses single-threaded memory and conservative garbage collection. The EH setting permits a terminal panic to throw a Wasm exception.

The release provides the native support archives for `wasm32`, `wasm64` and `wasm64_adm16`. To compile a custom `wasm32_admM` or `wasm64_admM` target, first build the matching WASIp1 libc and compiler-rt with the WROS C producer. Add the archive from TinyGo's `build_runtime.py` to that profile directory. Pass the directory containing `libc.a`, `libclang_rt.builtins.a` and `libtinygo_runtime.a` to `--sysroot`.

```sh
"$UWVM_ROS_SDK_ROOT/bin/wrgo" --tinygo --target wasm64_adm8 --no-mte \
    --sysroot "$PWD/wasm64-adm8-sysroot" . -o hello.wasm
```

Copy `examples/tinygo` out of the installed prefix to run the Xmake build and test. [TinyGo source recipes](../../../src/compilers/tinygo/README.md)
