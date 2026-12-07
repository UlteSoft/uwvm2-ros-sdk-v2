# AssemblyScript

The source-checkout driver builds one AssemblyScript application with asc 0.28.20, Binaryen.js 131.0.0 and long 5.3.2. The pointer ABI selects the width of `isize`, `usize`, references, the linear memory and memory page counts. The general application exports its memory and a user-defined `_start(): void`. The compiler emits native AssemblyScript loads, stores, static data and its bump allocator. `--target wasm32` and `--target wasm64` both select plain memory. `--build-receipt` records the compiler and application hashes, imports and requested profile.

```sh
python3 -B src/compilers/as/driver.py src/compilers/as/fixtures/native-memory.ts --target wasm32 --no-eh --build-receipt -o plain32.wasm
python3 -B src/compilers/as/driver.py src/compilers/as/fixtures/native-memory.ts --target wasm64 --build-receipt -o plain64.wasm
python3 -B src/compilers/as/driver.py src/examples/as/main.ts --target wasm32 --ros-abi -g -o app.wasm
```

The default target is `wasm64_adm16`, with MTE and EH enabled and threads disabled. The `wras-memory` backend supports per-memory ADM, including `--target wasm64_adm16 --no-mte`. The driver accepts `wasmN_admM` for either pointer width and any ignored-bit count smaller than that width. `--memory64` controls the ISA independently of `--target`. For example, `--target wasm32 --memory64` keeps 32-bit references. Threaded builds require a thread-safe runtime and WASIp1 startup. The EH option enables the Core instruction set in asc. Its upstream language implementation diagnoses try/catch and lowers throw to an abort or trap. The general profile disables the JavaScript abort import so the guest traps on a runtime abort. Plain-memory `-g` output embeds the asc source map.

The bounded `--ros-driver` mode accepts plain wasm32. It provides a private fixed page and bounded buffers for the operations declared by `./wros`. It supports debug function names. Use the general profile for source-defined memory and allocation.

```sh
python3 -B src/compilers/as/driver.py src/examples/as/driver.ts --target wasm32 --ros-driver -o driver.wasm \
  --ros-operation capability.open --ros-operation capability.close --ros-operation driver.connect
```

The public modules in `include/u2rosv2/universal/as/uwrosv2` declare the VM contract. Import, for example, `wr_abi` from `./uwrosv2/capability`. The general driver checks imported operations and their signatures against the SDK contract. `--platform <id>` adds the selected platform bindings.

## ADM, static objects and heap allocation

For ADM profiles the frontend emits typed Wasm with its original address expressions. The SDK's Binaryen v133 backend applies the ADM width and MTE mode to the selected memory, resolves the typed tag intrinsics, then optimizes and validates the module. The SDK driver configures memory zero for the AssemblyScript application. ADM source maps require native source-map propagation.

With MTE enabled, asc gives each static allocation its own 16-byte granules and emits version 2 of `uwvm.memtag.linear.globals`. Module startup reads each referenced permanent object's tag once, initializes pointer fields, arrays of references and the runtime type table, then runs the application's initializers. A pointer with a constant displacement retains the tag of its original allocation. Numeric data and null slots stay in the data segment.

The non-collecting heap runtime uses `memtag.claimz` for aligned allocations and `memtag.release` for complete extents. Reallocation copies the existing payload into the new block. Growing a statically initialized Array copies its permanent backing buffer to the heap. Reset releases the remaining live heap allocations. The default build receipt records `tagged-linear-memory`.

```sh
python3 -B src/compilers/as/driver.py src/compilers/as/fixtures/adm-memory.ts \
  --target wasm64_adm16 --no-mte --producer-backend /path/to/wras-memory --build-receipt -o adm.wasm
python3 -B src/compilers/as/driver.py src/compilers/as/fixtures/telemetry.ts \
  --producer-backend /path/to/wras-memory --build-receipt -o telemetry.wasm
```

The producer builds the backend from `memory.cpp` and the SDK Binaryen source inventory. `build_memory.py` verifies each Binaryen source against the original inventory and local patch hashes. A matching C++20 GCC toolchain, CMake and Ninja can build each Linux ABI. The default GNU prefixes for x86_64, i686, AArch64, ARM EABI and ARM hard float are `x86_64-linux-gnu`, `i686-linux-gnu`, `aarch64-linux-gnu`, `arm-linux-gnueabi` and `arm-linux-gnueabihf`. Use `--cc` and `--cxx` for a native or cross compiler in a different location. The build validates the resulting ELF ABI and writes a receipt alongside the executable.

```sh
python3 -B src/compilers/as/build_memory.py --host linux-x86_64 --work /path/to/native-build --jobs 2
```

A published installation consumes the matching backend at `libexec/as/wras-memory`. The backend accepts `INPUT OUTPUT --[no-]eh --[no-]memory64` followed by one or more `--memory INDEX WIDTH ADM_BITS` or `--tagged-memory INDEX WIDTH ADM_BITS` entries. `--capabilities` identifies its protocol, ADM support and managed heap support. The public installer needs only verified prebuilt artifacts.

## Compiler provenance

The modified upstream source and original Git identities are in `upstream/` and `UPSTREAM.json`. The executable bundles, library sources and consumer dependency hashes are in `compiler/` and `compiler.json`. The driver verifies the Node.js executable for the active host ABI against `../node/binary-hosts.json`. Installed selections use a private dynamic loader and the matching Debian libraries. A source checkout can set `WROS_NODE` to the corresponding pinned upstream binary.

The producer rebuild uses the source lockfile and the original asc build script. Set `--work` to a new directory and use `--offline` with a populated npm cache. A successful rebuild verifies the generated compiler code, declarations and modified standard library against the consumer lock.

```sh
python3 -B src/compilers/as/rebuild.py --node /path/to/node-v22.22.3-linux-x64/bin/node \
  --work /path/to/new/producer --npm-cache /path/to/npm-cache
```

The separate import fixture checks linkage against the complete VM contract.

```sh
python3 -B src/compilers/as/prove_imports.py --output /path/to/new/import-proof
```
