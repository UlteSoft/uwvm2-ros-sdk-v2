# C-family linear memory pointers

[24 frontend requests and typed cross-module qualification](cfamily-profile-requests.md)

The C, C++, Objective-C and Objective-C++ drivers default to `--target wasm64_adm16`. An ordinary `T *` uses memory zero and the selected ABI. The other target spellings are `wasm32`, `wasm64`, `wasm32_admN` and `wasm64_admN`. The sysroot must match the selected ABI. Plain memory has zero ignored bits. An ADM memory ignores the upper N bits of a 32- or 64-bit operand, with 0 ≤ N < W. A tagged owner reserves four ignored bits for its tag and selects their position at runtime.

Write the qualifier on the pointee. The argument is the fixed memory index, an integer constant expression from 0 through 65535. Index zero must match the primary ABI. The qualifiers participate in type checking, function signatures, pointer fields and C++ overload resolution. A pointer occupies W/8 bytes. For example, these functions each load from their selected memory.

```c
__builtin_wasm_memory_define(1, 32, 0, 0, 1, 4, "samples");
__builtin_wasm_memory_define(2, 64, 16, 1, 1, 4, "labels");
__builtin_wasm_memory_define(3, 32, 0, 0, 1, 4, "history");

typedef int wasm32(1) *sample_ptr;
typedef int wasm64_adm16(2) *label_ptr;
typedef int wasm32(3) *history_ptr;

int read_sample(sample_ptr p) { return *p; }
void write_label(label_ptr p, int n) { *p = n; }
int read_history(history_ptr p) { return *p; }
unsigned long long grow_labels(unsigned long long pages) {
    return __builtin_wasm_memory_grow_for((label_ptr)0, pages);
}
```

The file-scope declaration builtins lower to integrated assembler directives and produce no initialization function. `__builtin_wasm_memory_define(I,W,N,flags,min,max,"export")` creates one definition. Use `""` for a private definition. `__builtin_wasm_memory_import(I,W,N,flags,min,max,"module","field")` selects a Wasm memory import. Counts are in 65536-byte pages. A maximum of `-1` leaves the upper limit unspecified. Flag 1 enables WasmMTE and requires N ≥ 4. Flag 2 selects shared memory and requires a maximum. Combine both flags with 3. The `_pages` variants take one additional last argument, the page-size logarithm (0 or 16). The geometry also limits the number of pages. Secondary memory starts zero-filled. Static C objects, the stack and the heap use memory zero.

A consumer can use the following declaration in place of the first definition above.

```c
__builtin_wasm_memory_import(1, 32, 0, 0, 1, 4, "app.sensor", "samples");
```

Link the provider first. Bind the consumer's primary memory and its selected secondary import on the public driver command line. In this example `app.heap` exports a locally defined `memory` with the consumer's primary ABI. The driver reads each exporting binary, checks the index, module, field and complete memory type of the final import and records the provider digest with `--build-receipt`.

```sh
wrc --reactor --export read_sample consumer.c -o consumer.wasm \
    --memory-import 0 app.heap memory heap.wasm \
    --memory-import 1 app.sensor samples sensor.wasm
```

With raw Clang, pass `-Xlinker --import-memory=app.heap,memory` to bind memory zero. Final indices are consecutive. Wasm puts imported memories before defined memories, so a consumer with a secondary import must import its primary memory too. An existing SDK thread profile can select the bounded primary `env.memory` using `--shared-memory-pages`. Every final nonzero index needs one definition or one matching import. The linker merges identical import declarations, diagnoses incompatible owners and retains unresolved requirements across `wasm-ld -r`. A `.wasm_memory_type I,W,N,0` assembler directive declares a typed use in a separate assembly file. Numbered scalar memargs use `i32.load 0:memory=I`.

`__builtin_wasm_memory_size_for(p)` and `__builtin_wasm_memory_grow_for(p,pages)` select the memory from the pointer type and return the unsigned W-bit page count (all ones on grow failure). The explicit-width forms are `__builtin_wasm_memory_size32(I)`, `size64(I)`, `grow32(I,pages)` and `grow64(I,pages)`, each with the `__builtin_wasm_memory_` prefix. Dereferencing a pointer emits a load or store carrying its memory index. `p-q`, pointer comparisons and truth tests use the low W−N address bits. Element arithmetic preserves the ignored bits. These rules apply with either sanitizer setting. Raw integer arithmetic after a cast uses the complete integer representation.

When two modules share a tagged ADM16 memory, loading a pointer member of a C struct returns all 64 stored bits. An uninstrumented function can pass that value and the accompanying length to its peer. On dereference, ADM masks the address operand to its low 48 bits for bounds checking and byte access. With checks on, MTE reads the owner's four-bit field from the original operand and compares it with the allocation tag of each touched 16-byte granule. Turning checks off for one module leaves the imported memory type, address domain and stored pointer intact. A reader built with `--no-mte` can use a typed secondary import for the tagged owner. [C/C++ shared-struct example and run command](cfamily-profile-requests.md#shared-pointer-and-length-in-c-and-c)

A direct pointer conversion between owners requires an explicit C-style cast or C++ `reinterpret_cast`. A nonzero source metadata field or an address outside the destination domain traps. To transfer a byte offset intentionally, obtain it with `__builtin_wasm_memory_offset(p)` and explicitly construct a destination pointer from the representable integer. Dereferencing that pointer uses the destination memory. For a tagged owner, `__builtin_wasm_memtag_pointer_extract(p)`, `__builtin_wasm_memtag_pointer_insert(p,tag)` and `__builtin_wasm_memtag_pointer_untag(p)` select that owner's MTE instructions. Insertion returns the same pointer type. The methods accept either pointer width on either primary ABI. Compiling with `--no-mte` disables automatic instrumentation and leaves the MTE ISA available for explicit operations on a tagged secondary owner.

## Placing two modules in one imported primary memory

The final-link option `--primary-layout PLAN_JSON MODULE` is available in `wrc`, `wrcc`, `wroc` and `wrocxx`. Pass the same plan to each participant and select its own module name. Each entry reserves a half-open byte range `[begin, end)` in the owner selected by `--memory-import 0`. The plan accepts 1–256 unique `app.<id>` entries. Each entry has an exclusive end and a positive `stack_bytes` count. All three fields must be 16-byte-aligned integers. Every range must start above zero, fit in the owner's *initial* memory and have room for its stack. The driver rejects overlap between any two ranges or with the owner's active data. A provider exporting its own memory zero must be a storage-only module. A C-family provider with executable code can export a separate secondary memory for the participants.

LLD starts each module's static area at its chosen base. This area includes alignment padding, initialized data, BSS, linked GNUstep metadata and any fixed TLS backing or shared initialization flag. The module's initial stack follows at the next 16-byte boundary. Before publishing the module, the driver reads the initial stack pointer from the final bytes, checks the reserved stack and checks active primary data segments. With `--build-receipt`, `primary_layout` records the whole plan, its canonical SHA-256, the selected name and the measured `stack_low` and `stack_high`. Static storage including alignment occupies `[begin, stack_low)`. The initial stack occupies `[stack_low, stack_high)`.

The following link example builds a C owner with a separate tagged ADM16 storage export and two genuine GNUstep modules. Run from the SDK source root with the three installed drivers on the command search path. [Example sources and layout](../../src/qualification/cfamily/typed_memory_abi/primary_layout)

```sh
example=src/qualification/cfamily/typed_memory_abi/primary_layout
wrc --target wasm64_adm16 --reactor --export storage_pages \
    "$example/owner.c" -o owner.wasm
wroc --target wasm64_adm16 --reactor --export next_value --build-receipt \
    --memory-import 0 app.pool storage owner.wasm \
    --primary-layout "$example/regions.json" app.left "$example/probe.m" -o left.wasm
left_receipt=$(sha256sum left.wasm.wros-build.json | cut -d ' ' -f 1)
cp "$example/probe.m" right.mm
wrocxx --target wasm64_adm16 --reactor --export next_value --build-receipt \
    -D PROBE_CLASS=RightRegionProbe --memory-import 0 app.pool storage owner.wasm \
    --primary-layout "$example/regions.json" app.right \
    --primary-layout-peer app.left left.wasm "$left_receipt" right.mm -o right.wasm
```

On the final participant's link, repeat `--primary-layout-peer MODULE PEER_WASM RECEIPT_SHA256` once for every other participant. Use the receipt digest from the trusted build of that peer. The driver checks the receipt digest, the peer artifact digest, the actual memory import, the exact owner and the measured layout. The final receipt records those peer digests under `primary_layout_peers`. Instantiate each named participant once with that owner and reserve its range in any other code using the memory.

The ranges describe linker-allocated storage and the initial stack. Runtime stack usage must fit its reservation. Additional thread stacks, per-thread TLS allocations, application-selected byte offsets and allocator ownership require their own placement. The example checks linkage and storage placement. Cross-module allocation and deallocation require a separate allocator contract.

[简体中文](../zh/cfamily-linear-memories.md)
