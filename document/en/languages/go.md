# Go

Install the Go selection to get both compilers. `wrgo` defaults to Go 1.24.2. Use `wrgo --tinygo` for the TinyGo frontend.

```sh
python3 install.py install --language go --platform generic --prefix "$PWD/sdk"
```

Set `UWVM_ROS_SDK_ROOT` to the `directory` printed by the installer. In a directory containing your own `go.mod` and a `main` package, run the compiler or copy an installed example.

```sh
"$UWVM_ROS_SDK_ROOT/bin/wrgo" --go . -o hello.wasm
cp -r "$UWVM_ROS_SDK_ROOT/examples/go" go-example
cd go-example
"$UWVM_ROS_SDK_ROOT/bin/xmake" build
"$UWVM_ROS_SDK_ROOT/bin/xmake" test
```

The default is Core 3.0, `wasm64_adm16`, MTE and Wasm EH enabled, with threads disabled. The prebuilt standard libraries cover `wasm32`, `wasm64` and `wasm64_adm16`, with or without EH. ADM16 has both MTE settings. `--no-mte` preserves the selected ADM width. The current Go guest runtime is single-threaded.

Use `--simd` or `--no-simd` to select SIMD code generation and `--bulk-memory` or `--no-bulk-memory` to select copy and fill lowering. Standard Go ships a matching prebuilt package set for each combination. Its SIMD setting enables vectorized byte equality. The default enables bulk memory for both backends and SIMD for TinyGo.

TinyGo accepts `--[no-]reference-types` and `--[no-]wasm-gc` as LLVM feature settings. Go's and TinyGo's collectors run in linear memory. A runtime can enforce Core proposal gates independently of the Go collector.

For another ADM ABI, pass `--target wasm32_admM` or `--target wasm64_admM`. The ignored-bit count must be smaller than the linear-memory width. Instrumentation requires four or more ADM bits. The linker checks that the program's initial memory fits the remaining address bits. For a custom ABI, the Go compiler builds standard packages from the installed pinned sources when building the application.

```sh
"$UWVM_ROS_SDK_ROOT/bin/wrgo" --go --target wasm32_adm4 . -o adm4.wasm
"$UWVM_ROS_SDK_ROOT/bin/wrgo" --go --target wasm64_adm8 --no-mte . -o adm8.wasm
```

Standard Go uses 64-bit `int`, `uintptr` and Go pointers on either memory width. Typed foreign pointers and Preview1 records use the selected memory index width. Use `wrgo --print-target` to check both. The MTE profile tags heap allocations and dynamically allocated goroutine stacks. Go's `defer` and `recover` use Go semantics. In the EH profile, a terminal panic throws a Wasm exception.

Platform bindings and examples are selected at installation. [ABB ROS 1](../../../include/u2rosv2/platform/abb/go/README.md) · [Franka ROS 2](../../../include/u2rosv2/platform/franka/go/README.md)

See the [Go source recipes](../../../src/compilers/go/README.md) and the [TinyGo guide](tinygo.md).
