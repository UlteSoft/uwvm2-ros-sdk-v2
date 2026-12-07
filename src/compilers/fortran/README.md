# Fortran for Core Wasm

[简体中文](README.zh.md)

The SDK uses LLVM 23.1.5 Flang, MLIR and Flang-RT. Fortran source is lowered to LLVM IR and compiled with the SDK's Wasm backend. The IR adapter checks target pointer and descriptor widths, bridges the Fortran program to the WASIp1 command CRT, and attaches instrumentation for a tagged primary memory. The same C toolchain builds the guest runtime archives, including allocation, array reductions, formatted I/O and clock support. [Source record](upstream.json)

Core 3.0 targets are `wasm32`, `wasm64` and `wasm64_adm16`. Each has independent thread and exception options. `wasm64_adm16` selects four-bit MTE by default and accepts `--no-mte` for ADM without tagging. A thread command can use `--shared-memory-pages MAX` to import a matching bounded memory and export `wasi_thread_start`. Programs can call C routines from SDK-sealed objects or archives using `--link-object`. Select the same ABI for all objects and archives.

`-msimd128` and `-mno-simd128` select vector or scalar code generation. `-mbulk-memory-opt` and `-mno-bulk-memory-opt` select whether application copies and fills lower to bulk instructions. Threaded programs retain the bulk-memory support needed by their startup. Disabling either family in a hosted link requires the scalar-baseline C sysroot and Flang-RT, plus matching options on any C or Fortran object passed to `--link-object`.

The compiler also accepts `wasmN_admM` for 32-bit and 64-bit pointers with a valid count of ignored high bits. `--freestanding --toolchain "$SDK_TOOLCHAIN"` builds objects and commands without a C sysroot or Flang-RT. A freestanding command supplies `bind(c, name="_start")` and owns its linear memory. The hosted route requires an exact ABI match, and the distributed ADM sysroot targets `wasm64_adm16`. [Freestanding example](../../qualification/fortran/standalone.f90)

## Build the Linux tools and guest runtime

The binary selection installs `bin/wrf.py`, the host Flang compiler and IR
adapter, and all 16 Flang-RT archives. The default is
`wasm64_adm16-nothread-eh-mte`. The installed examples are under
`examples/fortran`. Copy the example into a writable application directory,
set `UWVM_ROS_SDK_ROOT` to the installed prefix, and run the installed
`bin/xmake build` and `bin/xmake test` from the application directory.

Build the host tools with CMake and Ninja. A Linux cross build can supply `--cmake-toolchain` and the matching build-machine TableGen tools through `--native-tools`. `--package-dir` plus `--host` writes separate native executable archives and a digest manifest for the specified Linux host.

When Clang builds the ARM soft-float driver, it links the libstdc++ futex implementation from GCC 14.2.0 to supply the host `std::future` operations used by the driver. [ARM host source and license](host-compat/gcc14/upstream.json)

```sh
python3 -B src/compilers/fortran/build_flang.py --work "$PWD/.tmp/flang" \
  --cc /usr/bin/clang --cxx /usr/bin/clang++ --jobs 4
```

Build the complete 16-profile Flang-RT set from an installed SDK prefix with the matching C-family toolchain and sysroots. The command creates a new prefix with runtime archives and receipts under `lib/`.

```sh
python3 -B src/compilers/fortran/build_sysroots.py --sdk "$SDK" \
  --output "$PWD/.tmp/flang/sysroots" --jobs 4
```

To build a single profile, set `SDK_TOOLCHAIN` to the C toolchain prefix and `SDK_SYSROOT_RECEIPT` to that profile's `sysroots.json`.

```sh
profile=wasm64_adm16
runtime="$PWD/.tmp/flang/runtime-$profile"
python3 -B src/compilers/fortran/build_runtime.py \
  --target "$profile" --toolchain "$SDK_TOOLCHAIN" --sysroots "$SDK_SYSROOT_RECEIPT" \
  --output "$runtime"
python3 -B src/compilers/fortran/wrf.py src/qualification/fortran/smoke.f90 \
  --target "$profile" --toolchain "$SDK_TOOLCHAIN" --sysroots "$SDK_SYSROOT_RECEIPT" \
  --flang "$PWD/.tmp/flang/build/bin/flang" --ir-tool "$PWD/.tmp/flang/build/bin/wros-flang-mte" \
  --runtime-dir "$runtime" --build-receipt -o "$PWD/.tmp/flang/smoke.wasm"
```

`wrf.py` accepts sources in module dependency order. Use `-c` for a single object, `--static` for a Wasm archive, or `-J` to retain generated module files. The final-link receipt records the frontend, IR adapter, C code generator, C sysroot, Flang-RT archive and selected primary memory.

When a threaded Fortran Xmake test imports `wasi.thread-spawn`, the local runner
grants bounded worker permissions. It allows 64 MiB of storage, 128 MiB of code,
2,097,152 IR instructions and 524,288 basic blocks per worker. Set
`WROS_TEST_TIMEOUT_SECONDS` to extend the test deadline on a slow host.
[Fortran pthread fixture](../../qualification/fortran/thread_command.f90)

The derived-type regression checks that a WASIp1 program preserves negative
array bounds, copies allocatable components independently, and deallocates
both copies. Flang and Flang-RT use the same layout for the Wasm32 CFI
descriptors and derived-type metadata. [Derived-type fixture](../../qualification/fortran/derived_type_deep_copy.f90)

Scratch files use the guest `TMPDIR` or `/scratch`, with a writable WASIp1 preopen and randomness authority. `EXECUTE_COMMAND_LINE` reports the Fortran unavailable status on WASIp1. The Linux host package matrix and release qualification are pending. [Synthetic SDK inputs](../../qualification/fortran/)
