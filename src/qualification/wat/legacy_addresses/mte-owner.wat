(module
  (memory $linear (export "linear") 1 1 (adm 4) (mte))

  (func (export "prepare") (result i32)
    (if (i32.ne (memtag.tagbits $linear) (i32.const 4))
      (then unreachable))
    (if (i32.ne (memtag.startbit $linear) (i32.const 28))
      (then unreachable))
    ;; Color the aligned 16-byte allocation containing the word at 0x1234.
    (memtag.store $linear
      (memtag.insert $linear (i32.const 0x1230) (i32.const 1))
      (i32.const 16))
    (if (i32.ne
          (memtag.extract $linear (memtag.load $linear (i32.const 0x1230)))
          (i32.const 1))
      (then unreachable))
    (memtag.insert $linear (i32.const 0x1234) (i32.const 1))))
