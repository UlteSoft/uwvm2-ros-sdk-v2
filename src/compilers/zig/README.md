# Zig 0.16.0

[简体中文](README.zh.md)

`wrzig` compiles a Zig project to a Core Wasm command. It uses the official Zig semantic analyzer, the SDK's LLVM backend and the WASIp1 sysroot for the selected guest ABI. The default is `wasm64_adm16` with MTE instrumentation, Wasm EH and a single thread.

## Install and run

Download the root `install.py` at the desired SDK commit. Use the full commit ID for `SDK_COMMIT`. Set `UWVM_ROS_SDK_ROOT` to the Zig selection directory printed by the installer.

```sh
python3 install.py install --commit "$SDK_COMMIT" --language zig --platform generic --prefix "$PWD/sdk"
cp -R "$UWVM_ROS_SDK_ROOT/examples/zig" scene
cd scene
"$UWVM_ROS_SDK_ROOT/bin/wrzig" --run int --query abi -o scene.wasm main.zig
"$UWVM_ROS_SDK_ROOT/bin/xmake" build
"$UWVM_ROS_SDK_ROOT/bin/xmake" test
```

A WASIp1 program declares `pub fn main()`. Import `uwrosv2` to use the installed universal SDK. For another Zig package, pass `--module clap=vendor/clap/clap.zig` and use `@import("clap")`. In Xmake, call `add_wros_zig_module("clap", "vendor/clap/clap.zig")` inside the target. Use `set_wros_entry("main.zig")` when listing several Zig sources.

## Guest profiles

The hosted targets are `wasm32`, `wasm64` and `wasm64_adm16`. Select threads and EH with `--[no-]threads` and `--[no-]eh`. ADM16 supports both `--mte` and `--no-mte`. The plain ABIs require `--no-mte`. For an instrumented command, `--run aot --memtag-mode no|unchecked|checked` selects the runtime tag policy. In Xmake use `set_wros_profile({abi = "wasm64_adm16", threads = true, eh = true, mte = true, runtime_memtag = "checked"})`.

Hosted guest threads use WASIp1 pthreads, the shared libc allocator and separate stacks and TLS. Zig's default worker stack is 16 MiB. The default shared memory maximum is 128 MiB to accommodate four such workers and the application. Override it with `--shared-memory-pages` in 64 KiB pages. A smaller maximum can make a valid spawn fail.

A freestanding guest exports `_start() void`. Select `--freestanding --target wasm32_adm4` or another `wasmN_admM` layout. The ignored-bit count must be smaller than the pointer width. MTE needs at least four ignored bits. Xmake accepts `freestanding = true` in the profile.

## Compiler source

The editable upstream tree is based on Zig 0.16.0 commit `24fdd5b7a4c1c8b5deb5b56756b9dbc8e08c86a8`. The host frontend emits LLVM bitcode. The SDK adapter records the guest ADM width and attaches MTE storage attributes for the WROS LLVM backend. The Zig library uses the WASIp1 libc allocator, clock descriptors and pthreads. The installer checks the official source archive and the original and modified digests for each standard-library overlay. [Upstream release](https://ziglang.org/download/0.16.0/release-notes.html) · [Source, changes and license](upstream.json)

Use `rebuild.py frontend --help` and `rebuild.py marker --help` in this directory for the two host producers. The frontend takes an official Zig bootstrap and a Linux host target. For a cross-built adapter, use the matching WROS LLVM build and the Linux development sysroot used for that build. `package_release.py` verifies the output ELF host ABI and records compressed and expanded SHA-256 digests. Building the compiler is a separate producer operation.
