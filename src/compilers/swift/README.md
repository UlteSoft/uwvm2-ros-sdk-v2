# Embedded Swift for WROS

[简体中文](README.zh.md)

`wrswift.py` compiles Embedded Swift 6.4.3 through LLVM IR and links a Core Wasm command against an installed WROS C sysroot. The default profile uses the `wasm64_adm16` ABI with EH and MTE enabled and threads disabled. The upstream [release identity](upstream.json) records the qualified native input.

The generic binary selection installs the pinned official Swift distribution and the WROS IR preparer on Linux x86-64 and AArch64. The installer also installs the matching WROS C sysroots. The driver accepts explicit tool paths for development. Keep the official `swiftc` name when unpacking the compiler. Use `--c-source` to link a C translation unit with exported Swift functions.

Use `--package-name Collections` to retain package-scoped declarations and `-DCOLLECTIONS_SINGLE_MODULE` to enable a library's single-module build. In Xmake, use `set_wros_swift_package("Collections")` and `add_defines("COLLECTIONS_SINGLE_MODULE")`. Both options go to the installed Swift compiler.

The installer verifies the official archive, reads its directory and link entries, and writes the compiler and the Embedded Swift resources directly into the selected prefix. The download cache can supply a previously verified archive of the same digest.

```sh
python3 -IB src/compilers/swift/wrswift.py \
  --sdk "$C_SDK" --swiftc "$SWIFT_BIN/swiftc" \
  --ir-preparer "$IR_PREPARER" \
  --c-source src/qualification/swift/embedded/main.c \
  src/qualification/swift/embedded/Checksum.swift -o checksum.wasm
```

`--target wasm32` and `--target wasm64` select ordinary memory. `--no-mte` selects the uninstrumented ADM16 profile. Use `--threads --shared-memory-pages 256` for the sample's WASIp1 worker and its bounded imported memory. `--no-eh` selects the corresponding WASIp1 library profile.

Use `--freestanding --target wasmN_admM` for a command that owns its memory, exports `_start` with signature `() -> ()`, and has no imports. This mode uses the SDK's scalar memory routines and supports custom ADM layouts. An MTE build requires at least four masked bits. [Standalone sources](../../qualification/swift/standalone)

The installed Xmake example checks pointer width, heap allocation and the same checksum through WROS INT and AOT. Its threaded variants call Swift from a WASIp1 pthread.

```sh
export UWVM_ROS_SDK_ROOT="$SWIFT_SDK"
cp -a "$SWIFT_SDK/examples/swift" ./swift-checksum
cd swift-checksum
"$SWIFT_SDK/bin/xmake" build
"$SWIFT_SDK/bin/xmake" test
```

The driver targets Embedded Swift and the shared WROS WASIp1 sysroots. Full Swift standard-library packaging and three 32-bit Linux host ports remain pending.
