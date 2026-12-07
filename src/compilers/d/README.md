# D for WASIp1

[中文](README.zh.md)

`wrd` compiles D with the DMD frontend in LDC 1.43.0 and uses the SDK's Clang and LLD to generate and link the guest. Build applications with `int main()` or `void main()`. The runtime archives are built against the exact C sysroot for each profile. The SDK records the upstream LDC release, Phobos commit, and native download hashes. [Release inputs](release.json), [Upstream LDC release](https://github.com/ldc-developers/ldc/releases/tag/v1.43.0)

- The eight serial Core 3.0 profiles build druntime and Phobos for `wasm32`, `wasm64`, and `wasm64_adm16`. The driver defaults to ADM16 with EH and MTE. `--no-eh` preserves normal scope cleanup and terminates on a throw. `--druntime-only` selects the smaller archive set.
- The MTE runtime in this source tree assigns a logical tag to each collected object. Its allocator avoids the tags of the two neighboring allocations. The compiler also instruments addressable stack objects and globals. The collector change is awaiting package qualification. [D collector](wasip1_gc.c)
- Serial BetterC exposes `extern(C) uint wros_main()` and traps on a nonzero result. Threaded BetterC uses the WASIp1 threads CRT and passes the result of `wros_main` to the process exit routine. Set bounded shared memory with `--threads --shared-memory-pages MAX`. [BetterC entry](betterc/entry.c), [Threaded fixture](qualification/betterc_threads.d)
- Hosted druntime and Phobos currently support serial guests. Use `--betterc` for a WASIp1 threads command or `-c` to emit a threaded object. [Upstream WASI limitations](https://github.com/ldc-developers/ldc/releases/tag/v1.43.0)
- `-c` accepts the SDK's generic `wasmN_admM` ABI and emits a relocatable object without a sysroot. BetterC links without libc or compiler-rt when the target has no packaged sysroot or when `--freestanding` is explicit. The current published ADM sysroot is `wasm64_adm16`.

## Build the D-YAML example

The installation includes the D-YAML parser and its tinyendian dependency under `examples/d/yaml`. From a writable directory outside the SDK, set `UWVM_ROS_SDK_ROOT` to the `directory` in the D installation receipt and run the following commands.

```sh
cp -R "$UWVM_ROS_SDK_ROOT/examples/d/yaml" readings-yaml
cd readings-yaml
"$UWVM_ROS_SDK_ROOT/bin/xmake" f -y
"$UWVM_ROS_SDK_ROOT/bin/xmake" build
"$UWVM_ROS_SDK_ROOT/bin/xmake" test -v
```

Each engine parses 24 records twelve times per batch and checks the record index, scalar fields and coordinates. A successful run prints six lines containing `dyaml value=15984`. The `ns` field measures each batch inside the guest. The copied project's `upstreams.json` records the original source commits and archive hashes.

## Stage the toolchain

For a host that has a published `wrd/d.json`, run the GitHub bootstrap with
`install --language d --platform generic --mode binary`. It installs the
pinned LDC compiler, the WROS lowering adapter, and the hosted D archives.
Copy the installed `examples/d` directory to a project directory, set
`UWVM_ROS_SDK_ROOT` to the receipt's `directory`, and run the installed
`xmake build` and `xmake test` commands there.
For a slower host or emulator, set `WROS_TEST_TIMEOUT_SECONDS` to extend the
600-second deadline per guest execution.

The recipe takes the verified upstream source archive and a verified native compiler archive from [release.json](release.json). The SDK builds `wros-d-prepare-ir` with the LLVM 23 development tree from the C-family toolchain. `SDK`, `LDC_SOURCE_ARCHIVE`, `LDC_HOST_ARCHIVE`, and `SDK_LLVM_CMAKE` below are absolute paths.

```sh
d=src/compilers/d
prefix="$SDK/share/toolchains/d"
mkdir -p .tmp/d-work
export TMPDIR="$PWD/.tmp/d-work"
python3 -IB "$d/provision.py" --prefix "$prefix" \
  --source-archive "$LDC_SOURCE_ARCHIVE" --host linux-x86_64 --host-archive "$LDC_HOST_ARCHIVE"
cmake -S "$d" -B .tmp/d-helper -G Ninja -DLLVM_DIR="$SDK_LLVM_CMAKE" \
  -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX="$prefix"
cmake --build .tmp/d-helper
cmake --install .tmp/d-helper
python3 -IB "$d/build_runtime.py" --sdk "$SDK" --target wasm64_adm16
python3 -IB "$d/wrd.py" --sdk "$SDK" --target wasm64_adm16 -I "$d/qualification" "$d/qualification/guest.d" \
  -o .tmp/d-work/guest.wasm
```

The installer takes the frontend from the selected host's `wrd/d.json` when
the manifest lists `ldc2`. The x86-64 and AArch64 SDK frontends are static.
The i686, ARM soft-float and ARM hard-float frontends use their own pinned
Debian loaders and libraries. The installer
verifies the archive and extracted executable digests. [Debian host libraries](debian-host.json)

The installed driver scripts live in `libexec/d`. The D executable, IR helper,
runtime sources and profile archives live under `share/toolchains/d`.
The release manifest pins the original and modified digests for each overlay.
The installer also matches the runtime archives to the installed module sources.
Under MTE, druntime derives the lengths of the module registry and the global
GC scan range from the address portions of the linker symbols.
[SDK source overlays](overlays/runtime), [Overlay provenance](release.json), [Section boundaries](upstream/runtime/druntime/src/rt/sections_wasm.d)

## Rebuild the WASIp1 TLS compiler

`upstream/` contains the editable LDC 1.43.0 release source. The driver passes
`--wros-wasi-threads` when building a threaded guest so that each worker gets
its own local-exec TLS. The commands below build the five Linux frontends from the
SDK checkout. ARM soft-float uses cross-GDC 14.2.0 and gdmd. The other four use
the official x86-64 LDC 1.43.0 bootstrap. Set the variables to absolute paths.
[Source commit and modification digests](upstream.json)

```sh
python3 -IB src/compilers/d/build_frontend.py --build-dir .tmp/d-ldc-x64 \
  --bootstrap "$LDC_BOOTSTRAP" --llvm-config "$LLVM22_CONFIG" --linker "$ELF_LLD"
python3 -IB src/compilers/d/build_i686_frontend.py --build-dir .tmp/d-ldc-i686 \
  --bootstrap "$LDC_BOOTSTRAP" --llvm-config "$I686_LLVM_CONFIG" --linker "$ELF_LLD" \
  --sysroot "$I686_LINUX_SYSROOT" --host-lib "$I686_LDC_LIBS"
python3 -IB src/compilers/d/build_aarch64_frontend.py --build-dir .tmp/d-ldc-aarch64 \
  --bootstrap "$LDC_BOOTSTRAP" --llvm-config "$ARM64_LLVM_CONFIG" --linker "$ELF_LLD" \
  --sysroot "$ARM64_LINUX_SYSROOT" --target-runtime "$ARM64_LDC_LIBS" \
  --target-libdir "$ARM64_STATIC_LIBS" --qemu "$QEMU_AARCH64"
python3 -IB src/compilers/d/build_armhf_frontend.py --build-dir .tmp/d-ldc-armhf \
  --bootstrap "$LDC_BOOTSTRAP" --llvm-config "$ARMHF_LLVM_CONFIG" --linker "$ELF_LLD" \
  --sysroot "$ARMHF_LINUX_SYSROOT" --host-lib "$ARMHF_LDC_LIBS" --qemu "$QEMU_ARM"
python3 -IB src/compilers/d/build_armel_frontend.py --build-dir .tmp/d-ldc-armel \
  --gdmd "$ARMEL_GDMD" --llvm-config "$ARMEL_LLVM_CONFIG" --llvm-lib "$ARMEL_LLVM_LIB" \
  --sysroot "$ARMEL_LINUX_SYSROOT" --linker "$ELF_LLD" --host-lib "$ARMEL_LDC_LIBS" --qemu "$QEMU_ARM"
```

The x86-64 producer links LLVM 22.1.8 and the bootstrap runtime statically.
For i686, `I686_LLVM_CONFIG` must report the paths and version for the i386
LLVM 21.1.8 headers and libraries, `I686_LINUX_SYSROOT` must include the C++
cross-toolchain, and `I686_LDC_LIBS` must contain the loader and libraries from
the D installation's `share/toolchains/d/host-lib`. Each command writes
`bin/ldc2` into the specified build directory.

For AArch64, extract the pinned Debian development packages into a staging
directory. Place the target's `llvm-config` next to the staged LLVM 21
libraries, under `usr/lib/llvm-21/bin`. Set `ARM64_LLVM_CONFIG` to an
executable wrapper that invokes `"$QEMU_AARCH64" -L "$ARM64_LINUX_SYSROOT"
"$ARM64_LLVM_PREFIX/bin/llvm-config" "$@"`. Its `--libdir` must resolve to
the AArch64 LLVM 21.1.8 static archives. Set `ARM64_STATIC_LIBS` to the
staged `usr/lib/aarch64-linux-gnu` directory. Use a Linux sysroot with the
AArch64 C++ toolchain and point `ARM64_LDC_LIBS` at the `lib` directory of
the official AArch64 LDC 1.43.0 release. The resulting frontend includes its
native D and LLVM libraries. [Debian package digests](../../../bin/packages/linux-aarch64/wrd/d.json) · [LDC release archives](release.json)

For armhf, the recipe also builds the native hard-float druntime and Phobos
from the same LDC release. It compiles each D module independently to make
the native archives reproducible. Its C unwinder shim uses the ARM EHABI headers
paired with the target's libgcc. Set `ARMHF_LINUX_SYSROOT` to the staged
Debian armhf C++ sysroot and `ARMHF_LDC_LIBS` to the directory holding the
pinned armhf loader and shared libraries. `ARMHF_LLVM_CONFIG` must report
`arm-unknown-linux-gnueabihf` and the staged target paths. In a cross-build,
run the target `llvm-config` executable with `qemu-arm -L "$ARMHF_LOADER_ROOT"
-E LD_LIBRARY_PATH="$ARMHF_LDC_LIBS"`. The loader root provides
`lib/ld-linux-armhf.so.3`. The producer verifies the resulting ELF ABI and
queries its WASIp1 TLS option through that loader. [Target package versions and digests](../../../bin/packages/linux-armhf/wrd/d.json)

For ARM soft-float, place a cross-GDC executable named `gdc` next to `gdmd`.
Set `ARMEL_LLVM_LIB` to the directory holding the target's LLVM 21.1.8 shared
library. The `ARMEL_LLVM_CONFIG` wrapper runs the target's `usr/lib/llvm-21/bin/llvm-config`
with `qemu-arm -L "$ARMEL_LINUX_SYSROOT" -E LD_LIBRARY_PATH="$ARMEL_LDC_LIBS"`.
Leave `llvm-config` in its extracted LLVM tree so it can locate its prefix.
The recipe checks the ARMv5TE soft-float ELF, loading it with the target
`ld-linux.so.3` to verify WASIp1 TLS support. [Target package versions and digests](../../../bin/packages/linux-arm/wrd/d.json)

The ARM soft-float package uses a cross-CMake toolchain with target
`arm-linux-gnueabi` and `-march=armv5te -mfloat-abi=soft`. Set `D_COMPILER`
to Debian's `gdmd` wrapper for the ARM cross-GDC and let `LLVM_CONFIG` query
the target's LLVM 21.1.8 build. Supply the cross file via
`-DCMAKE_TOOLCHAIN_FILE` when configuring. The native package manifest records
the build inputs and the ELF digests.

## Qualification

The tagged collector reserves its arenas in multiples of the linked WASIp1 page size and aligns them to druntime's 4 KiB pages. When an allocation takes part of a retired arena, the remaining pages stay on the free list. The hosted fixture writes to the arena, recycles it into two live ranges and checks that both ranges start zeroed and retain independent writes. It also passes interior addresses of small and large objects to `GC.addrOf` and `GC.query` and checks the complete returned pointers. [Collector](wasip1_gc.c), [D fixture](qualification/guest.d)

The hosted guest keeps three independently allocated objects alive across two garbage collections and an exception, then checks each object after further allocations. It checks the bundled zlib ABI and uses Phobos for output in the untagged profiles. It reports the logical stack, global, and arena tags in the MTE profile. The BetterC fixture covers the runtime-free entry contract and checks the stack and global tags for `wasm32_adm4` and `wasm64_adm8`. [D fixture](qualification/guest.d), [BetterC fixture](qualification/betterc.d)

Set `D_SDK` to the D binary directory reported by the installer.

```sh
mkdir -p .tmp/d-qualification
python3 -IB "$D_SDK/src/compilers/d/qualification/replay.py" --sdk "$D_SDK" --workdir .tmp/d-qualification
```

The threaded BetterC fixture starts and joins two workers, checks their TLS
values and the main thread's TLS, and verifies the shared atomic result. The
replay checks the actual shared memory limit and thread-spawn import, then
runs the four ABI/instrumentation choices with EH enabled and disabled under
both engines. To run just the default ABI with threads, add
`--case threads-adm16-mte-eh`.

For an external Xmake project, copy `examples/d/threads` from the installed
SDK and set `UWVM_ROS_SDK_ROOT` as in the D-YAML example. Run `xmake build`
and `xmake test -v` with the installed Xmake. Both workers sum independent
batches, and the program prints `D workers: 36` after joining them. Its
Xmake target sets `betterc = true`, `threads = true`, and
`max_memory_pages = 128`. Serial BetterC also supports `freestanding = true`
for a runtime-free executable.

The replay uses the installed `bin/wrd.py`, prebuilt archives, and the same VM runner as Xmake. It runs each instrumented binary in all three runtime modes. The hosted guest queries the logical tags through Wasm instructions. The replay checks for zero on all three objects in `no` mode and values from 1 to 15 in `unchecked` and `checked` modes.

For a serial EH guest with private tagged memory, D and its runtime use LLVM's lifetime checks to defer stack claims. The stack object's address must stay inside its proven live range on every applicable path. The runtime receipt records the code generation options used for druntime and Phobos.

### Rebuilding the tagged Phobos archive

The Wasm pointer-spill pass in the editable LDC sources visits candidate GC roots in source IR order. The order also governs edge splitting when a root dies. Address-based iteration gave different local indices across clean Phobos builds. Root discovery, volatile stores and lifetime boundaries still follow the upstream GC algorithm.

The private, single-threaded ADM16 EH archive producer uses this LDC 1.43.0 frontend with LLVM 22.1.8, the installed D IR adapter and the matching WROS LLVM 23 backend. Run the x86-64 producer above, place its `ldc2` under the producer toolchain's `bin`, then run `build_runtime.py` with that toolchain. The profile receipt records the three executable digests. The guest libraries can be used on all SDK hosts.
