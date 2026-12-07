# Nim compiler for WROS

[中文](README.zh.md)

`wrnim.py` compiles Nim with the pinned Nim 2.2.4 C frontend and the installed WROS C compiler. Nim and its ARC runtime are compiled from source for each application. The selected WASIp1 sysroot supplies the startup code, compiler builtins, libc and the allocator. [Upstream revision and modifications](upstream.json)

Install the generic compiler with `python3 install.py install --language nim --platform generic`. The installer returns the Nim prefix and the matching C toolchain prefix. Run `bin/wrnim.py app.nim -o app.wasm` from the installed Nim prefix or use the command's full path from your project.

The default is wasm64 ADM16 with MTE and native Wasm exception handling. The bundled WASIp1 sysroots cover `wasm32`, `wasm64`, and `wasm64_adm16`. With `--eh`, Nim exceptions use the LLVM native Wasm setjmp and longjmp ABI. With `--no-eh`, the compiler uses Nim's goto-based propagation.

The binary selection installs the Nim compiler, the Xmake adapter, and its
application example. Set `UWVM_ROS_SDK_ROOT` to the directory printed by
`install.py`. Copy `examples/nim` from that directory into a writable project
directory and run the installed `bin/xmake build` and `bin/xmake test` there.

The `libnim_runtime.a` archives contain the WASIp1 startup code. Each archive
is built with the matching host's C compiler and records that toolchain's
qualification in its relocatable object. The Nim frontend lowers
the standard-library modules and generic instantiations
used by the application during the application build. To produce all 16
startup archives for a release, run
`python3 -B src/compilers/nim/build_sysroots.py --c-sdk "$C_SDK" --output "$OUTPUT"`
with the exact SDK compiler installed for that host.

`--threads` enables Nim threads and links the threaded WASIp1 sysroot. For a shared memory imported from `env.memory`, use `--shared-memory-pages` and preload a matching owner into the VM. The build requires the matching WROS binaries and WASIp1 sysroots. [WROS linear memory contracts](../../../document/en/cfamily-linear-memories.md)

For WASIp1 builds, `std/sysrand` uses the selected wasi-libc's `getentropy` and the VM's `random_get` interface. Grant the interface and the VM `random` capability to use it. The read-only `std/os.FilePermission` enum is available for archive metadata.

For custom targets, use `--target wasmN_admM` with a pointer width `N` of 32 or 64 and `0 < M < N`. MTE defaults on with at least four ADM bits. Use `--no-mte` to disable instrumentation. Supply a WASIp1 sysroot build receipt for the exact target with `--sysroots`, or use `--freestanding`. In freestanding mode expose a no-argument, void Nim proc with `{.exportc: "_start".}`. This mode links Nim-generated objects and the SDK's scalar memory primitives for the selected ABI. WASIp1 imports, libc, and automatic `NimMain` startup are unavailable. The selected linear address range must fit the image and stack.

```sh
bin/wrnim.py --freestanding --target wasm32_adm4 --no-eh adm_pointer.nim -o probe.wasm
```

Build the modified frontend with the official Nim 2.2.4 bootstrap and a host Clang. Use a Clang launcher configured for the target Linux ABI when cross-compiling.

```sh
python3 src/compilers/nim/build_host.py --nim /path/to/nim-2.2.4/bin/nim \
  --cc /path/to/clang --host linux-x86_64 --work .tmp/nim-host
```

For a local build, stage `wrnim-lower` in the toolchain's `bin/`, upstream `lib/` as `lib/`, and the SDK's Nim `runtime/` as `runtime/`. Use the installed C selection as `--c-sdk`.

```sh
python3 /path/to/wrnim.py --nim-toolchain /path/to/nim-toolchain \
  --c-sdk /path/to/c/binary app.nim -o app.wasm
```
