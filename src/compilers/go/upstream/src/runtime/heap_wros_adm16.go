//go:build wasm.adm16 && wasm.memtag

package runtime

// The release ABI leaves 48 bits for the offsets stored by the allocator.
func wasmHeapAddress(p uintptr) uintptr { return p & (1<<48 - 1) }
