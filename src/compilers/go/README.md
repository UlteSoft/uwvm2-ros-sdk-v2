# WROS Go toolchains

The SDK uses one executable. `wrgo --go` selects the Go 1.24.2 compiler. `wrgo --tinygo` selects the TinyGo 0.38.0 frontend and WROS LLVM backend. The default invocation selects standard Go.

Both backends default to `wasm64_adm16`, WasmMTE, Core 3.0 exception handling and single-threaded linear memory. The prebuilt ABI set is `wasm32`, `wasm64` and `wasm64_adm16`. `--target wasm32_admM` and `--target wasm64_admM` select custom memory types. `M` is an ignored-bit count smaller than the index width. MTE requires at least four ignored bits. A custom TinyGo target uses its own `--sysroot` directory with compatible Preview1 and TinyGo archives.

Standard Go retains its upstream 64-bit Go `int`, `uintptr` and internal pointer representation on both memory widths. The Wasm function ABI for typed foreign pointers and the WASIp1 records use the selected index width. TinyGo uses that width for its Go words as well. Use `wrgo --print-target` to see the selected sizes.

The standard Go collector records heap offsets separately from tagged program pointers. Its MTE profile claims allocator slots at sixteen-byte granularity and each dynamically allocated goroutine stack, then retires those ranges when they are returned to the allocator. TinyGo compiles its runtime and application into one LLVM module, with the native support routines in `libtinygo_runtime.a`. Core EH is used for a terminal Go panic on the EH profiles.

## Rebuilding

`upstream.json` pins the official distribution, Go Git commit and reviewed source overlays. `rebuild.py --language go --mode source` installs the pinned starting distribution, applies the source overlay and builds the native launcher, Go command, assembler, compiler and linker. `build_host.py` uses a patched build GOROOT to produce those five executables for a selected Linux host. `host_package.py` records the per-host official Go distributions for the remaining stock support files.

`build_stdlib.py` builds standard package archives for one guest profile. Use `--simd128` to enable the SIMD byte-equality routine and `--no-bulk-memory` to lower moves and clears to scalar loads and stores. The four archive directories are `go`, `go-simd`, `go-no-bulk` and `go-simd-no-bulk`, under `lib/<target-triple>/<profile>`. The driver verifies the ABI and instruction settings in the selected archive receipt. The optional `--pack` flag produces a deterministic archive plus compressed and member digests. Use the same pinned source and compiler when building the host-independent guest archives.

`--[no-]reference-types` and `--[no-]wasm-gc` select the TinyGo LLVM feature settings. Both Go backends continue to use their own linear-memory garbage collectors. Standard Go emits its ordinary function table without depending on the reference-types and Wasm GC proposals.

See [TinyGo's build description](../tinygo/README.md) for the frontend and its target runtimes.
