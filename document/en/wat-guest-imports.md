# Import functions and memories from a Wasm guest

Use the installed `wrwat` to assemble each module in your own project directory. Build the provider first. At build time, wrwat reads its linked binary. At launch, the VM loads that binary under the same `app.<id>` name. The provider may come from any toolchain that produces a supported Core Wasm module.

Save the owner as `pool.wat`. It exports one ordinary memory32, one untagged ADM memory64, one tagged memory64 and one function.

```wat
(module
  (memory (export "samples") 1 2)
  (memory (export "masked") i64 1 3 (adm 9))
  (memory (export "tags") i64 1 2 (adm 4) (mte))
  (func (export "next") (param i32) (result i32)
    (i32.add (local.get 0) (i32.const 1))))
```

Save the caller as `reader.wat`. Its first defined function writes and reads the imported memories and calls the provider. The tag operations name the imported owner and use its active tag geometry.

```wat
(module
  (import "app.pool" "next" (func $next (param i32) (result i32)))
  (import "app.pool" "samples" (memory $samples 1 2))
  (import "app.pool" "masked" (memory $masked i64 1 3 (adm 9)))
  (import "app.pool" "tags" (memory $tags i64 1 2 (adm 4) (mte)))
  (func (export "_start")
    (i32.store8 $samples (i32.const 0) (i32.const 41))
    (if (i32.ne (call $next (i32.load8_u $samples (i32.const 0))) (i32.const 42))
      (then unreachable))
    (i32.store8 $masked (i64.const 0x8000000000000000) (i32.const 7))
    (if (i32.ne (i32.load8_u $masked (i64.const 0)) (i32.const 7))
      (then unreachable))
    (if (i64.ne (memtag.extract $tags (memtag.insert $tags (i64.const 0) (i64.const 3)))
                (i64.const 3))
      (then unreachable))))
```

With the SDK's `bin` on `PATH`, assemble and run the two files.

```sh
wrwat pool.wat --target wasm32 --memory64 -o pool.wasm
wrwat reader.wat --target wasm32 --memory64 -o reader.wasm --build-receipt \
  --guest-import app.pool pool.wasm next \
  --memory-import 0 app.pool samples pool.wasm \
  --memory-import 1 app.pool masked pool.wasm \
  --memory-import 2 app.pool tags pool.wasm
uwvm2-ros --wasm-policy-global parser.baseline wasm3 --wasm-policy-global parser.memory64 on \
  --wasm-preload-library pool.wasm app.pool --wasm-set-start-func 0 --run reader.wasm
```

Each `--guest-import MODULE PEER.wasm FUNCTIONS` selects named function exports. Separate names with commas or repeat the option. The assembler validates the core modules and compares the exact Wasm function types across them, including multiple results and typed references. Each selected function must be locally defined in the provider and imported by the caller.

Each `--memory-import INDEX MODULE FIELD PEER.wasm` selects one imported memory at its final, zero-based Wasm memory index. Imported functions occupy a separate index space. The provider must define and export the selected memory. Width, ignored address bits, MTE, shared status, page size, minimum and optional maximum must agree. An explicit 64 KiB page size and an omitted page size denote the same size. Repeat the option for each memory, including two indices that bind the same export. Use one provider file per alias. The application ID after `app.` starts with a lowercase ASCII letter and can contain lowercase letters, digits, underscores and hyphens, up to 63 characters.

The Core 3 default target is `wasm64_adm16`. Both target widths accept an optional `_admN` suffix with 0 ≤ N < width. Here `--target wasm32` selects the 32-bit import ABI and `--memory64` admits the two 64-bit memories. Each WAT memory declaration sets its actual width, ADM count and MTE flag. A tagged memory needs at least four ignored bits. Use `memtag.extract`, `memtag.insert`, `memtag.tagbits` and `memtag.startbit` on the selected memory to access its tag layout. Use `--threads` for shared memory, and `--custom-page-sizes` for an explicit page size.

`reader.wasm.wros-wat.json` records the target ABI width under `address_bits`, the effective `memory64` feature, the assembled module's digest, the actual declarations of all imported and defined memories under `memories`, each selected provider's SHA-256, the function signatures and the memory types by index. Use the recorded digest when binding the provider at launch. Guest selections can coexist with `--ros-operation` and `--wasip1-import`. On either target, a caller importing `wasi.thread-spawn` uses `(param i32) (result i32)` and must select its bounded shared owner with `--threads --shared-memory MODULE FIELD`. VM permissions apply to each module's native imports.

[WebAssembly text projects](languages/wat.md) · [简体中文](../zh/wat-guest-imports.md)
