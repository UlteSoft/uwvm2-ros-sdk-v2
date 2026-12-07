# WROS TinyGo frontend

Invoke the backend as `wrgo --tinygo`. TinyGo builds an executable Go program and runtime into one LLVM module with the selected 32- or 64-bit Go word. `prepare-ir` validates the IR pointer width and sets the per-memory ADM ABI and sanitizer attributes. The SDK's Clang and LLD produce the final Core Wasm.

`upstream.json` records the upstream TinyGo release, Git commit, license and source overlays. `build_host.py` builds the patched frontend and its bitcode policy tool against an official LLVM 19.1.7 development installation. The installer can reuse the verified distribution libraries. For a source build with the vendored Espressif LLVM closure, use `rebuild_frontend.py`.

`build_runtime.py` compiles the native stack accessor, Wasm panic and allocator helpers that apply to the selected target. Each archive lives under its exact ABI, EH, thread and MTE profile. The launcher also links that profile's WASIp1 libc and compiler-rt libraries.

The target set includes ordinary `wasm32`, `wasm64` and the shipped `wasm64_adm16` ABI. For another `wasmN_admM` target, build a matching native runtime and supply its directory to `wrgo --tinygo --target wasmN_admM --sysroot DIR`. The target uses at least four ADM bits when instrumentation is enabled.

The Go and TinyGo driver share the same toolchain selection. The WASIp1 TinyGo runtime currently uses the upstream single-threaded scheduling path.
