//go:build wasip1 && wasm.memtag

package runtime

import "unsafe"

const wasmHeapMemtag = true
const wasmHeapPointerTagBits = 4

func wasmHeapSlotSize(n uintptr) uintptr { return alignUp(n, 16) }

func wasmHeapClaimObject(p unsafe.Pointer, slotSize uintptr) unsafe.Pointer {
	// The optional Go type header sits at the start of the aligned slot.
	base := alignDown(uintptr(p), 16)
	return unsafe.Pointer(wasmHeapClaim(base, slotSize) + (uintptr(p) - base))
}

func wasmHeapRetire(base, size uintptr) {
	wasmStackRelease(wasmHeapAccess(base), size)
}

// Only the collector and allocator may reconstruct access pointers from their
// own live offsets. Program pointers retain their original tags at dereference.
//
//go:noescape
func wasmHeapAccess(base uintptr) uintptr

//go:noescape
func wasmHeapClaim(base, size uintptr) uintptr

//go:noescape
func wasmHeapExtract(pointer uintptr) uintptr

//go:noescape
func wasmHeapInsert(base, tag uintptr) uintptr
