#+build js, wasi, freestanding
#+private
package runtime

when ODIN_OS == .WASI && #config(WROS_WASI_LIBC, false) {
	foreign import libc "wros.wasi-libc"

	@(default_calling_convention="c")
	foreign libc {
		@(link_name="malloc") wasi_malloc  :: proc(size: uint) -> rawptr ---
		@(link_name="calloc") wasi_calloc  :: proc(count, size: uint) -> rawptr ---
		@(link_name="realloc") wasi_realloc :: proc(ptr: rawptr, size: uint) -> rawptr ---
		@(link_name="free") wasi_free    :: proc(ptr: rawptr) ---
	}

	_heap_alloc :: proc "contextless" (size: int, zero_memory := true) -> rawptr {
		if size <= 0 {
			return nil
		}
		if zero_memory {
			return wasi_calloc(1, uint(size))
		}
		return wasi_malloc(uint(size))
	}

	_heap_resize :: proc "contextless" (ptr: rawptr, new_size: int) -> rawptr {
		return wasi_realloc(ptr, uint(new_size))
	}

	_heap_free :: proc "contextless" (ptr: rawptr) {
		wasi_free(ptr)
	}
} else {
	_heap_alloc :: proc "contextless" (size: int, zero_memory := true) -> rawptr {
		context = default_context()
		unimplemented("base:runtime 'heap_alloc' procedure is not supported on this platform")
	}

	_heap_resize :: proc "contextless" (ptr: rawptr, new_size: int) -> rawptr {
		context = default_context()
		unimplemented("base:runtime 'heap_resize' procedure is not supported on this platform")
	}

	_heap_free :: proc "contextless" (ptr: rawptr) {
		context = default_context()
		unimplemented("base:runtime 'heap_free' procedure is not supported on this platform")
	}
}
