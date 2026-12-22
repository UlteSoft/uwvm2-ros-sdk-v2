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

With the updated compiler, `__builtin_wasm_memtag_store(I, p, bytes)` and `__builtin_wasm_memtag_storez(I, p, bytes)` accept a pointer qualified for a secondary memory. The constant index `I` must match the pointer. The address and byte count use the selected memory's width. Check dynamic lengths against that width and the allocation before calling. Casting through the primary `uintptr_t` may truncate a wider pointer. Only the allocation owner should set tags. The `storez` form also clears the data. Older compiler packages need an update. See the [compiler checks](../../src/compilers/cc/llvm-project/clang/test/CodeGen/WebAssembly/memtag-typed-store.c).

Updated SDK Clang supports `__builtin_wasm_memory_copy(dst, src, bytes)` with `-mmultimemory -mbulk-memory`. The compiler derives each module-local memory index from its pointer type. An ordinary pointer selects the primary memory. A qualified pointer selects its declared memory and preserves all address bits, including ADM metadata and allocation tags. The destination must be writable. The count is i64 when both pointers are 64-bit and i32 otherwise. Check dynamic lengths for sign, available space at both ends and the common width. Mixed-width transfers reject implicit narrowing of wider dynamic counts.

Overlapping ranges in one memory follow `memmove` semantics. Even for an empty range neither offset may exceed its memory's end. The operation supplies no publication ordering. Use the atomic interface for shared workspaces. Explicitly disabling `bulk-memory-opt` disables the full feature that requires it. Enabling `bulk-memory` later restores both. Older toolchains use the SDK fallback. See the [code generation and diagnostic tests](../../src/compilers/cc/llvm-project/clang/test/CodeGen/WebAssembly/memory-copy-typed.c).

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

The ranges cover linker-allocated storage and each module's initial stack. Runtime stack usage must fit its reservation. A shared C heap uses the allocator options below.

## Allocate in one module and free in another

Give exactly one participant `--provide-allocator`. Give each other participant `--import-allocator MODULE PROVIDER_WASM RECEIPT_SHA256`. These final-link options work in `wrc`, `wrcc`, `wroc` and `wrocxx`. Every participant selects the same primary layout and imports memory zero from the same owner. A caller uses ordinary C allocation functions. The allocator provider can occupy any of the planned regions.

For example, link two application sources with the following commands. Here `pool.wasm` exports a tagged ADM16 memory64 named `memory`, and `regions.json` contains `app.left` and `app.right`. In an independent build, obtain `left_pin` from the provider's trusted release manifest. This local example takes the digest directly from the provider build it just completed.

```sh
wroc --target wasm64_adm16 --wasi-reactor --build-receipt \
    --memory-import 0 app.pool memory pool.wasm --primary-layout regions.json app.left \
    --provide-allocator left_api.m -o left.wasm
left_pin=$(sha256sum left.wasm.wros-build.json | cut -d ' ' -f 1)
wroc --target wasm64_adm16 --wasi-reactor --build-receipt \
    --memory-import 0 app.pool memory pool.wasm --primary-layout regions.json app.right \
    --import-allocator app.left left.wasm "$left_pin" \
    --primary-layout-peer app.left left.wasm "$left_pin" right_api.m -o right.wasm
```

Instantiate the storage owner once. Bind the same memory object to both modules, bind `app.left` to the checked provider instance, and call each WASI reactor's `_initialize` once, starting with the provider. A custom `--reactor` exports `__wasm_call_ctors` in shared allocator mode for applications managing initialization themselves. Export ordinary application operations with `--export` and select them with `--guest-import`, including functions from the allocator provider. The final consumer can close a larger group by supplying each other module's `--primary-layout-peer` pin.

The provider links the selected sysroot's dlmalloc and sbrk objects directly. LLD sets `__heap_base` to the largest exclusive end in the plan. The provider first uses the remaining initial pages through `__heap_end`, then grows the owner as needed. Normal allocations, heap tag claims and releases, and sbrk calls from consumers all run in that provider. Consumers install strong definitions of `malloc`, `calloc`, `realloc`, `free`, `aligned_alloc`, `posix_memalign`, `malloc_usable_size`, `sbrk` and the three internal wasi-libc allocation aliases. This covers libc calls such as `strdup`, GNUstep runtime allocations and the bundled C++ allocation operators. Use this same interface for code that allocates in memory zero. Reserve the heap for the provider when writing raw memory operations or embedding the group.

The `shared_allocator` receipt records the role, provider name and measured heap boundary. A provider receipt also records the two selected sysroot object digests. A consumer pins the provider Wasm and its approved receipt. The checks read the actual memory import, the provider's two linker-generated bounds and the function signatures, and compare the pointer width, ADM bits, tag mode and thread ABI to the receipt. The returned pointers retain their address metadata across module calls. Zero-size operations follow the selected wasi-libc, and the usual alignment, lifetime and matching allocation/deallocation requirements apply.

Raw C buffers can be released on either side. With a matching C++ ABI and the bundled allocation operators, `new[]` and `delete[]` can also span these modules for plain arrays of the same element type. Keep destruction of objects with module-specific methods, virtual tables, callbacks, custom allocators or other runtime state in their defining module. Independently linked GNUstep runtimes maintain separate class registries and dispatch tables. Pass C buffers between them or export operations on an opaque handle and delegate the object's final release to its originating runtime.

With `--threads`, the Wasm memory must be shared and bounded, and the provider uses the locked wasi-libc allocator for that ABI. The layout measures one initial C stack per module. Concurrent entry requires a separate active stack, stack pointer and initialized per-thread TLS for **each participating module on each worker**, with stack storage disjoint from other live stacks and allocator-owned blocks. A WASIp1 worker entry sets up the entering module's C context. An embedding that starts workers must also install the contexts of the modules they call. Use serial entry when only the initial contexts are installed. Nested calls on that thread can reenter either module with its earlier frames live.

The copyable example links two GNUstep modules, reallocates and frees buffers in both directions, grows the common memory and calls from right to left to right to left with three live stack arrays. With `--objcxx` it also exchanges arrays allocated with `new[]`. Both WASI reactors share the storage-only `app.pool` owner. The script checks that its callback bootstrap produced exactly the final approved Wasm bytes. From an Objective-C SDK installation with `wrwat` and `wroc` on the program search path, use the following command.

```sh
python3 examples/objc/shared-allocator/build.py build/shared-allocator
cd build/shared-allocator
uwvm2-ros --runtime-int --wasm-policy-global parser.baseline wasm3 \
    --wasm-policy-global parser.memory64 on --wasm-policy-global parser.table64 on \
    --wasm-policy-global parser.exceptions on --wasm-policy-global parser.adm on \
    --wasm-policy-global parser.memtag on --wasm-policy-global runtime.memtag-checks on \
    --wasm-policy-global runtime.memtag-backend software --runtime-memtag-mode sync \
    --wasip1-global-enable --wasip1-global-interface clock_time_get_wasm64 deny \
    --wasm-preload-library pool.wasm app.pool --wasm-preload-library left.wasm app.left \
    --wasm-preload-library right.wasm app.right --wasm-set-start-func 0 --run run.wasm
```

UWVM reports the application's callback cycle. A zero exit status means that both reactors initialized and all buffer, heap growth and stack checks passed.

The example's `--target wasm32` selects plain memory32, and `--objcxx` selects the installed `wrocxx` driver. Its `--threads` option links the threaded ABI and keeps this particular exchange on one thread. [Example sources and build script](../../src/examples/objc/shared-allocator)

[简体中文](../zh/cfamily-linear-memories.md)

A threaded C-family program defining memory zero gets up to 64 MiB of growth beyond its linked minimum, capped by its address domain. This changes the declared maximum only. Use `--max-memory-pages 128` or `set_wros_profile({max_memory_pages = 128})` to set an explicit total maximum of 8 MiB. The linker rejects a maximum below the static data and stack. For an imported primary memory, select the owner with `--shared-memory-pages` or `--memory-import`.
