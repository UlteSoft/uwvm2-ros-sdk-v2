# WROS Rust compiler and WASIp1 standard libraries

[中文版](README.zh.md)

The vendored source is the Rust 1.98.0 release at commit `88d9e12ae178fab0fb5cc050a94da85685d449ea`. The Rust compiler, its LLVM 22 frontend bridge, bootstrap and standard-library sources are under `upstream`. Release, bootstrap and license information is in [UPSTREAM.json](UPSTREAM.json).

`wrrs` selects a command or reactor profile. The Rust compiler generates LLVM IR with Rust types, panic strategy, address masking and instrumentation attributes. The SDK's patched LLVM 23 compiles the IR to Core Wasm objects. LLD links those objects and the exact WASIp1 runtime. All shipped `.rlib` files contain the matching Rust metadata and already lowered Wasm object code.

The WASIp1 port preserves the scalar argument widths from Preview 1. Pointer and size arguments use the width of the guest ABI. The 64-bit imports use the `_wasm64` names registered by WROS. The C and Rust thread runtimes share the matching pthread layouts.

Repeat `--secondary-memory` to define module-local secondary memories. WASIp1, Rust slices and the thread heap keep using the primary memory. See [ROS memory selection](../../../document/en/ros-memory.md) for declaration syntax, address methods and an example.

## Optional Wasm instructions

Use `--no-simd` to select the scalar path. `--no-bulk-memory` disables
application `memory.copy` and `memory.fill` lowering. Threaded programs
retain the bulk-memory operations needed to initialize shared memory.

Use `--no-reference-types --no-eh` for the single-table compatibility
encoding. This selection also disables Wasm GC by default. An explicit
`--gc` requires reference types. Compatibility encoding with the
packaged runtime uses compact relocations, which discard DWARF. Use the
default reference-types setting to build with `-g`.

## Build on Linux x86-64

Use Python 3.12+, a native C/C++ compiler, CMake, Ninja and GNU binutils. The bootstrap uses official Rust 1.97.1 components pinned by `upstream/src/stage0`. Stage the SDK's matching native LLVM tools and C libraries in the output prefix before running the low-level rebuild command. The source installer stages those inputs for you.

```sh
python3 -I -B install.py rebuild --commit "$revision" --platform generic --language rust --prefix "$PWD/sdk"
```

To build and package the guest libraries in a development checkout, use a prefix with the built Rust compiler, SDK Clang, LLD, llvm-ar, and WASIp1 C runtime present. The bootstrap bin path contains the official host compiler and Cargo. The standard-library build uses only vendored sources and writes one archive and receipt per profile under the specified output root.

```sh
python3 -I -B src/compilers/rust/build_sysroots.py \
    --sdk "$prefix" --rust-bin "$bootstrap_bin" \
    --work "$PWD/.tmp/rust-build" --output "$PWD/.tmp/rust-release" --matrix
```

The archive records describe guest options, file digests and C runtime digests. Use the same compiler and runtime when reproducing the archives. The binary installer verifies and unpacks the archives in its staging directory. The application build uses those installed libraries directly.

To add a non-release profile, place its matching WASIp1 C archives in the prefix and build one Rust sysroot with the same target and flags. This example adds a 64-bit WASIp1 ABI with seven ignored address bits and MTE.

```sh
python3 -I -B src/compilers/rust/build_sysroots.py --sdk "$prefix" --rust-bin "$bootstrap_bin" \
    --work "$PWD/.tmp/rust-build" --output "$prefix" --target wasm64_adm7 --mte --no-eh
python3 -I -B src/compilers/rust/bundle.py --sdk "$prefix" --target wasm64_adm7 --mte --no-eh
"$prefix/bin/wrrs" --sysroot "$prefix" --target wasm64_adm7 --mte --no-eh main.rs -o guest.wasm
```
