//go:build !wasip1 || !wasm.memtag

package runtime

import "unsafe"

const wasmHeapMemtag = false
const wasmHeapPointerTagBits = 0

func wasmHeapAddress(p uintptr) uintptr                              { return p }
func wasmHeapAccess(p uintptr) uintptr                               { return p }
func wasmHeapSlotSize(n uintptr) uintptr                             { return n }
func wasmHeapClaimObject(p unsafe.Pointer, _ uintptr) unsafe.Pointer { return p }
func wasmHeapRetire(base, size uintptr)                              {}
func wasmHeapExtract(pointer uintptr) uintptr                        { return 0 }
func wasmHeapInsert(base, tag uintptr) uintptr                       { return base }
