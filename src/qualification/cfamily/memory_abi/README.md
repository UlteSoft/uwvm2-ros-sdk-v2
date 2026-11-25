# C ABI and linear memory width

`--abi` selects the source C pointer ABI. `--memory` selects the destination owner’s memory type. Both modules are genuine, independently linked `wrc` reactors. Each has one compiler-native primary memory matching its C ABI. The runner reads the memory type, limits and function types from both binaries. The running C code reports `sizeof(void *)`, `sizeof(uintptr_t)`, `sizeof(size_t)`, the size and alignment of a pointer-and-length struct, and its length-field offset.

For equal widths the two modules import one memory owner. Both C modules dereference the same pointer, including its complete tag. For unequal widths, each primary memory has its own owner. The caller’s fixed-width C imports bind directly to the destination’s C exports. The caller writes and reads a byte in the destination’s public area via the destination’s accessor functions. The WAT harness imports that exact memory, checks the written byte with a native-width Wasm load, writes a second value with a Wasm store, and gets that value back from C. It also checks a native C pointer in each module, including nonzero MTE bits when applicable. A source pointer never crosses an unequal-width boundary in a successful run. Independently linked negative fixtures check actual type diagnostics for native pointers, `size_t`, a pointer-bearing struct passed by value and the memory import itself.

The public wire range is 32 bytes. A `uint64_t` offset and `uint32_t` length and index are validated before conversion to a C pointer. The fixture checks an offset beyond 4 GiB, `UINT64_MAX`, an interval crossing the end, and an empty interval. The two modules’ public areas occupy disjoint granules on the last page, beyond each reactor’s linker-declared initial footprint.

Use an installed candidate C SDK with `--guest-import`, both widths’ threaded no-EH sysroots, the matching VM, and WABT’s `wat2wasm`. From the SDK checkout, this command runs one pair in the offline qualification harness.

```sh
/usr/bin/python3 -I -B src/qualification/cfamily/memory_abi/run.py --isolate \
  --cc-sdk /sdk/c --vm /opt/tools/bin/uwvm2-ros --work .tmp/module-widths-32-64 \
  --abi 32 --memory 64 --pair mte-plain --engine int --policy on
```

Omit the five selection flags to enumerate 16 source-ABI, target-memory, source-compile-MTE and runtime-MTE combinations. The peer compile flag doubles this to 32 combinations per engine. The default schedule launches 64 positive processes across INT and AOT and 16 independent link-rejection controls. The isolated `results/` directory contains the actual binary modules, receipts, extracted signatures, VM commands and logs. In `results.jsonl`, `native_shared_dereference` records where both C modules dereferenced the same pointer, and `fixed_width_c_to_c` identifies the direct guest-function path.
