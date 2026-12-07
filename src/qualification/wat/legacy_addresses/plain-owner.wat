(module
  ;; 4097 * 65536 = 0x10010000, above both tested four-byte accesses.
  (memory $linear (export "linear") 4097 4097)

  (func (export "copy_record") (param $word i32) (result i32)
    ;; A 12-byte Wasm32 record with the pointer field at byte offset 4.
    (i32.store $linear (i32.const 0x100) (i32.const 0x31415926))
    (i32.store $linear offset=4 (i32.const 0x100) (local.get $word))
    (i32.store $linear offset=8 (i32.const 0x100) (i32.const 0x27182818))
    (memory.copy $linear $linear (i32.const 0x120) (i32.const 0x100) (i32.const 12))
    (if (i32.ne (i32.load $linear (i32.const 0x120)) (i32.const 0x31415926))
      (then unreachable))
    (if (i32.ne (i32.load $linear offset=8 (i32.const 0x120)) (i32.const 0x27182818))
      (then unreachable))
    (i32.load $linear offset=4 (i32.const 0x120))))
