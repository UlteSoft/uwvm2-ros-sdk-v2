#+private
package os

import "base:runtime"

when #config(WROS_WASI_LIBC, false) {
	_heap_allocator_proc :: runtime.heap_allocator_proc
} else {
	_heap_allocator_proc :: runtime.wasm_allocator_proc
}
