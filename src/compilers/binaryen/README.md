# Binaryen for WROS interpreter builds

The PHP and ECL producers use the editable Binaryen version_133 sources in this directory. The upstream commit is `fba5005a132d85d578be5bd010e0487ed8e2ce3e`. The inventory records each selected upstream file digest along with the changed and added files. [Changes and license](UPSTREAM.json) · [Original file digests](upstream.sha256)

The binary reader and writer preserve each defined or imported memory's ADM width and WasmMTE flag. The IR represents all 24 WasmMTE operations with a memory index and the selected memory's address type. The validator checks the ADM width, the four-bit minimum for tagging, the declared size and operand types. The effect analysis preserves access checks, tag transitions and their order across Asyncify.

PHP uses Asyncify to suspend and resume linear-memory C stacks. On ADM memories the continuation transform reduces live locals and cleans up control flow. It preserves the distinction between masking the original base address and adding a Wasm memory offset. For EH with tag cleanup, the producer transforms the intermediate catch regions before emitting Core exception handling. The installed PHP command consumes a prebuilt Wasm interpreter.

For a memory instruction, ADM masks the pointer before the instruction adds its immediate offset. The address optimizers fold a constant offset into a constant pointer only when the addition preserves its extension bits. They retain additions to variable pointers on masked memories. The interpreter checks the address width, number of ignored bits and MTE flag when it links memory imports. An explicit ADM width of zero matches ordinary memory.

The script runner retains the defining module and its external interface for as long as a registered instance is available to later imports. This also applies to anonymous modules.

ECL uses `--spill-pointers` to make live values in Wasm locals visible to its conservative collector during a call. The pass uses the address type of the linear stack memory for the stack pointer, frame subtraction and restoration on return. It checks that the stack pointer global has the same type. This preserves i64 addresses on memory64 and the i32 stack convention on memory32. [ECL producer](../../runtimes/ecl/README.md)

Build the producer tool on a machine with CMake, Ninja, a C++20 compiler and LLD. Use a build directory on the project disk.

```sh
cmake -S src/compilers/binaryen/upstream -B .tmp/binaryen -G Ninja \
  -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTS=OFF -DBUILD_SHARED_LIBS=OFF -DBUILD_LLVM_DWARF=ON
cmake --build .tmp/binaryen --target wasm-opt wasm-shell
python3 -IB src/qualification/php/binaryen_memory.py \
  --wasm-opt "$PWD/.tmp/binaryen/bin/wasm-opt" \
  --wasm-shell "$PWD/.tmp/binaryen/bin/wasm-shell" --work "$PWD/.tmp/binaryen-fixtures"
```

[简体中文](README.zh.md)
