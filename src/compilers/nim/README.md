# Nim compiler for WROS

[中文](README.zh.md)

`wrnim.py` compiles Nim with the pinned Nim 2.2.4 C frontend and the installed WROS C compiler. Nim and its ARC runtime are compiled from source for each application. The selected WASIp1 sysroot supplies the startup code, compiler builtins, libc and the allocator. [Upstream revision and modifications](upstream.json)

Install the generic compiler with `python3 install.py --language nim --platform generic`. The installer returns the Nim prefix and the matching C toolchain prefix. Run `bin/wrnim.py app.nim -o app.wasm` from the installed Nim prefix or use the command's full path from your project.

The default is wasm64 ADM16 with MTE and native Wasm exception handling. Select `--target wasm32`, `--target wasm64`, or `--target wasm64_adm16`. MTE requires ADM16 among these three targets. With `--eh`, Nim exceptions use the LLVM native Wasm setjmp and longjmp ABI. With `--no-eh`, the compiler uses Nim's goto-based propagation.

`--threads` enables Nim threads and links the threaded WASIp1 sysroot. For a shared memory imported from `env.memory`, use `--shared-memory-pages` and preload a matching owner into the VM. The build requires the matching WROS binaries and WASIp1 sysroots. [WROS linear memory contracts](../../../document/en/cfamily-linear-memories.md)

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
