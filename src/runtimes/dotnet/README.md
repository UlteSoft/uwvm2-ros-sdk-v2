# Mono for WASI

[简体中文](README.zh.md)

The native sources come from .NET Runtime v10.0.15, commit `a3788b71495457354b64ca8040b6ded5ff6ca4f9`. They include the Mono AOT compiler and runtime sources, SGen collector, Mono-specific CoreLib sources, WASI platform code and shared native headers. The source index gives the original Git blob for each selected file. [Upstream release](https://github.com/dotnet/runtime/tree/a3788b71495457354b64ca8040b6ded5ff6ca4f9) · [Source and license metadata](upstream.json) · [File index](upstream.git-blobs)

On WASI, SGen delegates sorting to wasi-libc to bound scratch storage while the collector holds the heap lock. Mono also uses its fixed software allocation granule to size the Wasm card-table scratch at compile time.

The Preview 1 scalar and array fixtures use the pinned Mono LLVM AOT entry point. The array fixture delegates allocation to SGen. The scene fixture invokes `uwvm_ros_v2.abi` through the C SDK with signature `() -> i32`. [Qualification sources](../../qualification/dotnet/preview1)

The command builder uses the .NET SDK frontends, ILLink and Mono LLVM AOT to link C#, F# and Visual Basic programs into WASIp1 commands. The runtime dispatches the managed entry point with the guest arguments. The wasm32 and wasm64 builders use single-threaded EH C sysroots. Five-host installer packages and native Wasm EH for managed exceptions are still under qualification.

The installer obtains ICU 72.1 for the compiler host from Debian. The archive and each extracted shared library are pinned by SHA-256. Roslyn, F# and ILLink load these libraries from the selection during an offline build. The 64-bit Wasm guest uses the globalization mode recorded in its own Mono runtime receipt.

Use the x86-64 or AArch64 .NET SDK 10.0.404, the official Mono WASI and cross-AOT packs for 10.0.15, and ILLink 10.0.15. Mono emits LLVM bitcode and the WROS backend optimizes it. Run the builder from a project directory with the installed WROS C sysroot.

```sh
python3 -IB "$WROS_SOURCE/src/runtimes/dotnet/build_wasip1.py" \
  --c-sdk "$C_SDK" --dotnet-sdk "$DOTNET_SDK" \
  --illink "$ILLINK_DLL" --target wasm32 \
  -o app.wasm Program.cs
```

The default guest uses wasm64_adm16 with MTE, EH and a single thread and requires the matching native archives, AOT compiler and 64-bit CoreLib described below. Select `--no-mte` to link the uninstrumented ADM16 profile.

Use `--language fsharp` for F# sources and `--language visual-basic` for Visual Basic sources. C# is the default frontend. Repeat `--reference` to add managed libraries and their dependencies. The language qualification programs use `System.Text.Json` from the pinned Mono packs. [Qualification sources](../../qualification/dotnet/preview1)

## Native Mono archives

The source builder compiles SGen, the interpreter and icall archives, the C++ Wasm exception bridge, and the invariant WASIp1 platform and compression libraries for the selected pointer width. It checks the upstream source archive and every local overlay against the provenance file. Use the installed WROS C++ SDK and provide CMake and Ninja on PATH.

```sh
mkdir -p .tmp
curl --fail --location --output .tmp/dotnet-runtime.tar.gz \
  https://codeload.github.com/dotnet/runtime/tar.gz/a3788b71495457354b64ca8040b6ded5ff6ca4f9
python3 -IB "$WROS_SOURCE/src/runtimes/dotnet/build_native_runtime.py" \
  --cxx-sdk "$CXX_SDK" --source-archive .tmp/dotnet-runtime.tar.gz \
  --target wasm64 --jobs 4 --output .tmp/mono-wasm64
```

The native build emits fifteen static archives. A wasm64 command also requires an AOT cross compiler built against the same guest layout and WASIp1 managed libraries built for 64-bit pointers. The builder checks the pointer width directly in CoreLib's IL. The ADM16 source profile selects `--target wasm64_adm16` and the matching archive set. Add `--mte` to both builds to try the instrumented configuration. Mono sends methods with local allocations outside a provable static entry frame through its instrumented interpreter.

## Mono AOT cross compiler

Use the pinned Linux x86_64 Mono LLVM development pack from `upstream.json`. Use host Clang 19 and libclang 19 for the CMake and layout steps. The builder compiles the compiler from source and records the measured wasm64 layout beside the executable.

```sh
python3 -IB "$WROS_SOURCE/src/runtimes/dotnet/build_cross_compiler.py" \
  --source-archive .tmp/dotnet-runtime.tar.gz --cxx-sdk "$CXX_SDK" \
  --llvm-sdk "$MONO_LLVM_SDK" --cc "$CLANG19" --cxx "$CLANGXX19" \
  --libclang "$LIBCLANG19" --libclang-headers "$CLANG19_HEADERS" \
  --jobs 4 --output .tmp/mono-cross
```

Use `--extracted-llvm` to reuse a locally extracted pack. The producer verifies each reused file against the pinned archive. For the command builder, `MONO_LLVM_LIB` points to the host pack's `tools/linux-x64/lib` directory providing the `libc++.so.1` and `libc++abi.so.1` runtime libraries.

Pass `--keep-debug-symbols` when producing a compiler for qualification. The producer saves `mono-aot-cross.dbg` and records its SHA-256 alongside the compiler digest in `compiler.json`. Use the symbol file from the same build when mapping a native address to Mono source.

## Managed CoreLib for wasm64

Use the same pinned source archive and the NuGet archives listed in `upstream.json`. Place each archive at its recorded relative path under `NUGET_ARCHIVES`. The builder restores into its project scratch directory and runs the pinned ILLink tasks inside MSBuild. It verifies that the resulting `System.IntPtr.Size` returns eight. `WASI_LIBRARIES` is the `lib/net10.0` directory from the pinned Mono WASI runtime pack.

```sh
python3 -IB "$WROS_SOURCE/src/runtimes/dotnet/build_managed_corelib.py" \
  --source-archive .tmp/dotnet-runtime.tar.gz --nuget-cache "$NUGET_ARCHIVES" \
  --dotnet-sdk "$DOTNET_SDK" --illink "$ILLINK_TASKS_DLL" \
  --wasi-libraries "$WASI_LIBRARIES" --output .tmp/mono-wasm64-managed
```

Build the wasm64 command with all three products.

```sh
python3 -IB "$WROS_SOURCE/src/runtimes/dotnet/build_wasip1.py" \
  --target wasm64 --native-runtime .tmp/mono-wasm64 \
  --managed-runtime .tmp/mono-wasm64-managed \
  --mono-aot-compiler .tmp/mono-cross/mono-aot-cross --mono-aot-libraries "$MONO_LLVM_LIB" \
  --c-sdk "$C_SDK" --dotnet-sdk "$DOTNET_SDK" \
  --illink "$ILLINK_DLL" -o app.wasm Program.cs
```

## Rebuild the binary release

The source checkout includes a downloader for the immutable runtime archive, the pinned Mono LLVM SDK, the five official application build inputs and the 42 NuGet archives used by the CoreLib build. It verifies SHA-256 before making each file available. An existing installer cache can supply previously downloaded files.

```sh
python3 -IB src/runtimes/dotnet/fetch_sources.py --output .tmp/dotnet-inputs \
  --cache "$PWD/wros/.cache/sha256"
```

Use `.tmp/dotnet-inputs/runtime.tar.gz` for `--source-archive`, `.tmp/dotnet-inputs/mono-llvm-sdk.nupkg` for `--llvm-sdk` and `.tmp/dotnet-inputs/nuget` for `--nuget-cache` in the source builds above. Build the native archives three times using `--target wasm64 --no-mte`, `--target wasm64_adm16 --no-mte` and `--target wasm64_adm16 --mte`, respectively. The installed `share/toolchains/dotnet` directory contains the unpacked `sdk` and `illink/tools/net` directories.

```sh
python3 -IB src/runtimes/dotnet/package_release.py \
  --plain64 .tmp/mono-wasm64 --adm16 .tmp/mono-adm16 --mte .tmp/mono-adm16-mte \
  --cross .tmp/mono-cross --managed .tmp/mono-wasm64-managed \
  --cross-pack .tmp/dotnet-inputs/official/Microsoft.NETCore.App.Runtime.AOT.linux-x64.Cross.wasi-wasm.nupkg \
  --output .tmp/dotnet-packages
```

The release producer verifies the source overlays and build receipts before writing a host ELF package and two guest archives. Its JSON manifest contains the SHA-256 and size of each archive and each guest file. Under `bin/packages/`, `wasm64-wasip1/wrdotnet` carries the 64-bit CoreLib shared by all three 64-bit profiles, the 15 plain wasm64 libraries and their build receipts. `wasm64_adm16-wasip1/wrdotnet` carries the 15 ADM16 libraries for each of the two MTE settings and their receipts. The installer verifies both archives when installing a 64-bit .NET selection. The application installer obtains the original 32-bit Mono pack, managed assemblies, SDK frontends, WebAssembly build task and linker directly from the pinned Microsoft distributions. It verifies and extracts these files without invoking a compiler.

## Build for an AArch64 SDK host

The AArch64 installer selects Microsoft's Linux Arm64 .NET SDK and WASI cross pack, then installs the WROS wasm64 Mono compiler. All three frontends use the same guest libraries as x86-64. The host distribution and producer SDK digests are recorded in [official-aarch64.json](official-aarch64.json).

To cross-build this ELF from Linux x86-64, give `build_cross_compiler.py` the Arm64 Mono LLVM development archive, `--host linux-aarch64`, an AArch64 Linux CMake file with `--host-toolchain`, and a directory containing LLVM binary utilities and LLD with `--llvm-binutils`. The layout probe still uses build-host libclang to measure the wasm64 guest. Pass `--host linux-aarch64` and the corresponding official NuGet cross pack to `package_release.py`.

## Build for an ARM hard-float SDK host

Microsoft distributes the Linux ARM hard-float .NET SDK and Mono LLVM tools. The WASI AOT pack for runtime 10.0.15 is available for Linux x64 and Arm64. On ARM hard-float the WROS producer builds both guest widths from the pinned Mono source. The SDK installer extracts two prebuilt ELF32 EABI hard-float compilers. The 32-bit compiler uses the official wasm32 runtime pack. The 64-bit compiler uses the rebuilt CoreLib and native libraries for wasm64 or wasm64_adm16. [Host distribution, digests and licenses](official-armhf.json)

Run `build_cross_compiler.py` twice with `--host linux-armhf`, the pinned ARM Mono LLVM development NuGet, and respectively `--target wasm32` and `--target wasm64`. The producer checks the measured pointer and object sizes for each guest. Supply the two output directories to `package_release.py --host linux-armhf` with `--cross-wasm32` and `--cross`. Pass the plain wasm32 EH C `sysroots.json` with `--wasm32-sysroot` and Microsoft's ARM Mono LLVM **Tools** NuGet with `--cross-pack`. That smaller distribution supplies the two host C++ runtime libraries and their license during installation. Each library must match the one used to build the compiler.

On a Linux cross-build host, point `ROOTFS_DIR` at the Debian armhf development sysroot and pass `--host-toolchain src/runtimes/dotnet/armhf-toolchain.cmake` and `--llvm-binutils` for the build-host LLVM tools and LLD. The CMake file sets the hard-float triple for C, C++ and assembly.

Use `python3 -IB src/runtimes/dotnet/prepare_armhf_sysroot.py --cache .tmp/cache --output .tmp/armhf-sysroot` to assemble the pinned Debian 12 libraries and headers. Set `ROOTFS_DIR="$PWD/.tmp/armhf-sysroot"`. Both the producer and packager inspect the ELF version requirements and reject a compiler importing symbols newer than glibc 2.36. [Debian packages and SHA-256 digests](armhf-sysroot.json)
