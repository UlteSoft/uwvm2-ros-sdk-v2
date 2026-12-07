# RUN: llvm-mc -filetype=obj -triple=wasm32-unknown-unknown %s -o %t.o
# RUN: wasm-ld --import-memory -o %t.wasm %t.o
# RUN: obj2yaml %t.wasm | FileCheck %s

.wasm_memory_import 1, 32, 0, 0, 1, 2, "pool", "first"
.wasm_memory_import 1, 32, 0, 0, 1, 2, "pool", "first"
.wasm_memory_import 2, 32, 0, 0, 1, 2, "pool", "second"
.wasm_memory_define 3, 32, 0, 0, 1, 2, "scratch"

.globl callback
.import_module callback, peer
.import_name callback, read
.functype callback () -> ()

.globl _start
_start:
  .functype _start () -> ()
  call callback
  end_function

## Count each imported memory once, then emit the function import. The
## defined memory has its own section and uses the next memory index.
# CHECK:      - Type: IMPORT
# CHECK:        Field: memory
# CHECK-NEXT:   Kind: MEMORY
# CHECK:        Field: first
# CHECK-NEXT:   Kind: MEMORY
# CHECK-NOT:    Field: first
# CHECK:        Field: second
# CHECK-NEXT:   Kind: MEMORY
# CHECK:      - Module: peer
# CHECK-NEXT:   Field: read
# CHECK-NEXT:   Kind: FUNCTION
# CHECK-NEXT:   SigIndex: 0
# CHECK-NEXT: - Type: FUNCTION
# CHECK:      - Type: MEMORY
# CHECK:      - Name: scratch
# CHECK-NEXT:   Kind: MEMORY
# CHECK-NEXT:   Index: 3
# CHECK:      - Name: _start
# CHECK-NEXT:   Kind: FUNCTION
# CHECK-NEXT:   Index: 1
# CHECK:      - Type: CODE
# CHECK:        Body: 1080808080000B
