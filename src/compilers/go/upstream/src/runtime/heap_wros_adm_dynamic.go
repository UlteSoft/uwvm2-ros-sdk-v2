//go:build wasip1 && wasm.memtag && !wasm.adm16

package runtime

// wasmHeapAddress obtains the offset using memory zero's declared ADM width.
//
//go:noescape
func wasmHeapAddress(p uintptr) uintptr
