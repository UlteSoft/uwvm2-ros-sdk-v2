# Free Pascal for the SDK

[简体中文](README.zh.md)

The prototype uses Free Pascal 3.3.1 development sources at the exact commit recorded in `upstream.json`. It compiles Pascal to plain wasm32 through Free Pascal’s own assembler and linker. The Linux x86-64 qualification verified both single-threaded WASIp1 profiles on the SDK interpreter and LLVM AOT. The EH build raised and caught an `EConvertError` using standard WebAssembly exception handling. Both builds checked 32-bit pointers, heap allocation, `TStringList`, and `SysUtils.Format`. [Free Pascal source](https://gitlab.com/freepascal.org/fpc/source/-/tree/81ea3d94a89bb7c1b024e559d43bbc02c958209e)

Both WASIp1 threads profiles compiled and emitted an import for shared `env.memory`, a `wasi.thread-spawn` import, and the `wasi_thread_start` export. Both failed interpreter execution during RTL heap setup and reached the 60-second LLVM AOT deadline. Application memory and stack sizes are set with Free Pascal’s `$M` directive. The threaded fixture declares a fixed 32 MiB shared memory.

The pinned compiler implements 32-bit Pascal pointers and direct WASIp1 imports. With the SDK's `wasm-ld`, `--target wasm32_admN` declares a primary memory that masks the top `N` bits on access. Code can explicitly construct such an address through `PtrUInt`. The Pascal width and pointer arithmetic retain their ordinary 32-bit semantics. Keep the program's stack, heap and data within the addressable range of the selected memory. A wasm64 port needs 64-bit address instructions, relocations and Preview 1 `_wasm64` imports. Supporting four-bit MTE also requires instrumentation and allocation tags in the compiler and RTL. [Free Pascal WASI targets](https://gitlab.com/freepascal.org/fpc/source/-/blob/81ea3d94a89bb7c1b024e559d43bbc02c958209e/compiler/systems/i_wasi.pas), [SDK ADM semantics](../../../document/en/cfamily-linear-memories.md)

The i686 Free Pascal compiler built from the same source also emitted all four wasm32 forms. The compiled RTLs and the four internal-link guests match the x86-64 outputs byte for byte. The locked i686 VM ran the two single-threaded profiles in INT. LLVM AOT passed both after linking with the SDK `wasm-ld` and `-Xe -XX -k--no-stack-first`. The full internal-link i686 modules reached the 60-second AOT deadline.

The AArch64 Free Pascal compiler emitted all four internal-link guests with the same bytes as x86-64. Both single-threaded SDK `wasm-ld` builds passed INT and LLVM AOT on the locked AArch64 VM under QEMU user-mode emulation. The native EH AOT run passed with a 180-second deadline after reaching the initial 90-second deadline.

## Build and qualify

Download the source archive and Linux x86-64 bootstrap package from the two URLs in `upstream.json` to the checkout’s `.tmp`. The rebuild verifies both SHA-256 values before it runs Free Pascal. A Linux host requires Python 3.11 or newer, GNU make and native binutils, along with the SDK’s strict offline Bubblewrap and systemd user scope. The qualification also uses `wat2wasm` to provide the shared-memory owner for the two threaded cases.

```sh
/usr/bin/python3 -I -B src/compilers/pascal/rebuild.py \
  --source .tmp/fpc-source.tar.gz --bootstrap .tmp/fpc-bootstrap.deb \
  --work .tmp/pascal-build

/usr/bin/python3 -I -B src/compilers/pascal/qualify.py \
  --compiler .tmp/pascal-build/fpc/compiler/ppcrosswasm32 \
  --rtl .tmp/pascal-build/rtl --vm "$SDK_VM" --work .tmp/pascal-proof
```

Add `--private` to run the two single-threaded profiles. A run writes each Wasm file, compiler log, engine output, and `qualification.json` under the work directory. For i686 or AArch64 use `--host linux-i686` or `--host linux-aarch64` with the corresponding native bootstrap binary in `upstream.json`. The rebuild runs on a host that can execute the bootstrap ABI. Set `SDK_VM` to the binary for the same Linux ABI in the SDK release lock. [VM release lock](../../host-tools/releases.json)

In a prepared Pascal prefix, `bin/wrpascal --target wasm32 program.pas` selects the single-threaded native EH RTL and plain wasm32 memory. The SDK default targets `wasm64_adm16` with MTE and requires the wasm64 port. `--no-eh` selects the RTL built without Wasm EH. For an ADM32 build, select `--no-mte` and use the SDK-provided linker in the same prefix or pass its path with `--wasm-ld`.

```sh
wrpascal --target wasm32_adm4 --no-mte --no-eh -oadm4.wasm src/compilers/pascal/qualification/masking.pas
wrpascal --target wasm32_adm8 --no-mte --eh -dWROS_ADM8 -oadm8.wasm src/compilers/pascal/qualification/masking.pas
```

## Upstream host availability

The official WASIp1 and WASIp1-threads snapshot directories provide x86-64 Linux-hosted cross compilers. Their latest artifacts were built using branchful exceptions, so the source build here produces its own matched RTLs for standard EH and for EH disabled. [WASIp1 snapshot](https://downloads.freepascal.org/fpc/snapshot/trunk/wasm32-wasip1/), [WASIp1-threads snapshot](https://downloads.freepascal.org/fpc/snapshot/trunk/wasm32-wasip1threads/)

Free Pascal publishes Linux compiler bootstraps for i386, AArch64, and ARM. It also publishes ARM-target development builds for soft- and hard-float ABIs. A WASI cross compiler hosted on each of those SDK host ABIs requires a corresponding source build. [Linux bootstrap directory](https://downloads.freepascal.org/fpc/dist/3.2.2/bootstrap/linux/), [ARM development snapshots](https://downloads.freepascal.org/fpc/snapshot/trunk/arm-linux/)

The Free Pascal compiler and RTL carry the upstream license notices copied into this directory. [Compiler and RTL notices](LICENSE.upstream), [Runtime library license](COPYING.RTL)
