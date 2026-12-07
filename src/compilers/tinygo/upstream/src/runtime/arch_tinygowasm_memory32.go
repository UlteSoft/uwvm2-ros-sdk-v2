//go:build tinygo.wasm && !wasm_memory64

package runtime

// The memory index is an immediate i32 even for a memory64 instruction.
// Page counts and the grow failure sentinel use the indexed memory's width.

//export llvm.wasm.memory.size.i32
func wasm_memory_size(index int32) uintptr

//export llvm.wasm.memory.grow.i32
func wasm_memory_grow(index int32, delta uintptr) uintptr
