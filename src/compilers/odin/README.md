# Building the WROS Odin toolchain

The checked-in frontend, base runtime and core collections are from the official `dev-2026-11a` release, commit `9a6991685ddf663956d9836602eb421e141fc443`. The manifest records the upstream Git blob and both digests for each modified file. The WROS port adds native-width `wasi_wasm64`, updates the standard WASI runtime and routes its heap to the selected wasi-libc. Odin emits LLVM 20 IR. The LLVM 23 helper prepares its storage, runtime metadata and Preview1 imports for the WROS backend. [Odin release](https://github.com/odin-lang/Odin/releases/tag/dev-2026-11a)

Retrieve the SDK source at the revision named by the native release manifest. The pinned tree contains the Odin sources and the modified WROS LLVM sources. The producer requires a C++ compiler, LLVM 20.1.8 development files and a build of the SDK's LLVM 23.1.5 with its static IR reader, analysis library, and bitcode writer. The IR reader must support the WROS pointer address-space ranges. In MTE builds the helper reconstructs a stack-backed slice at calls where its array is definitely live, after scalar optimization and before Wasm stack tagging. For a WROS LLVM build tree, use its generated llvm-config and supply the matching source include directory.

```sh
git clone https://github.com/UlteSoft/uwvm2-ros-sdk-v2.git wros-sdk
cd wros-sdk
git checkout --detach "$SOURCE_REVISION"
python3 -IB src/compilers/odin/verify_source.py
mkdir -p .tmp/odin
python3 -IB src/compilers/odin/build_host.py --host linux-x86_64 \
  --cxx clang++-20 --llvm20-config "$LLVM20_CONFIG" --llvm23-config "$WROS_LLVM_CONFIG" \
  --llvm23-include "$PWD/src/compilers/cc/llvm-project/llvm/include" \
  --frontend-link shared --output "$PWD/.tmp/odin/toolchain"
python3 -IB src/compilers/odin/package_release.py --toolchain "$PWD/.tmp/odin/toolchain" \
  --source-revision "$SOURCE_REVISION" --output "$PWD/.tmp/odin/packages"
```

For a cross build, run llvm-config on the build machine and pass both target prefixes with `--llvm20-target-prefix` and `--llvm23-target-prefix`. Each prefix supplies the target headers in `include/` and target libraries in `lib/`. The LLVM builds used by llvm-config must match the target builds in version, components and optional system dependencies. Select the target ABI and sysroot in the C++ compiler launcher passed to `--cxx`. The release packager verifies each resulting ELF against `--host` and writes the two archives under that host’s `wrodin/` directory.

The producer checks source and executable hashes before writing one reproducible tar.xz per modified ELF. Archives contain `odin` and `wros-odin-prepare-ir` respectively. The public installer reads source collections from the selected SDK commit and installs the dynamic loader and libraries directly from 13 official Debian packages. Their URLs, archive sizes, archive digests, ELF paths and ELF digests are in `host-libraries.json`. The linker and guest sysroots come from the matching C selection. [User guide](../../../document/en/languages/odin.md) · [Host dependency lock](host-libraries.json)

With explicit development toolchains, invoke the driver from the SDK checkout. Its WASIp1 mode needs the C selection’s full installed portable toolchain and matching guest profile. The freestanding mode accepts an explicitly exported `_start` and an import-free final module.

```sh
python3 -IB src/compilers/odin/wrodin.py --sdk "$PWD" \
  --odin-toolchain "$PWD/.tmp/odin/toolchain" --toolchain "$C_SDK/share/toolchains/portable" \
  -o "$PWD/.tmp/odin/samples.wasm" -- src/examples/odin
```
