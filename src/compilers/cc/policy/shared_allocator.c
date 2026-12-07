/* Strong definitions for the complete allocation interface of this wasi-libc.
   The final link compiles this unit as C, including for the C++ frontends. */
#define _DEFAULT_SOURCE
#include <errno.h>
#include <malloc.h>
#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>
#include <unistd.h>

#define HEAP(name) __attribute__((import_module(WROS_ALLOCATOR_MODULE), import_name(#name)))
HEAP(malloc) void *heap_malloc(size_t);
HEAP(calloc) void *heap_calloc(size_t, size_t);
HEAP(realloc) void *heap_realloc(void *, size_t);
HEAP(free) void heap_free(void *);
HEAP(aligned_alloc) void *heap_aligned_alloc(size_t, size_t);
HEAP(posix_memalign) int heap_posix_memalign(void **, size_t, size_t);
HEAP(malloc_usable_size) size_t heap_usable_size(void *);
HEAP(sbrk) void *heap_sbrk(intptr_t);

/* Mark all forwarding definitions as linker GC roots, even for leaf clients. */
#define FORWARD __attribute__((used, retain))

/* The provider and caller have separate libc instances and errno locations. */
static void *allocation_result(void *value) {
    if (!value)
        errno = ENOMEM;
    return value;
}

FORWARD void *malloc(size_t bytes) {
    return allocation_result(heap_malloc(bytes));
}

FORWARD void *calloc(size_t count, size_t size) {
    return allocation_result(heap_calloc(count, size));
}

FORWARD void *realloc(void *old, size_t size) {
    return allocation_result(heap_realloc(old, size));
}

FORWARD void free(void *ptr) {
    heap_free(ptr);
}

FORWARD void *aligned_alloc(size_t alignment, size_t size) {
    return allocation_result(heap_aligned_alloc(alignment, size));
}

FORWARD int posix_memalign(void **out, size_t alignment, size_t size) {
    return heap_posix_memalign(out, alignment, size);
}

FORWARD size_t malloc_usable_size(void *ptr) {
    return heap_usable_size(ptr);
}

FORWARD void *sbrk(intptr_t increment) {
    void *previous = heap_sbrk(increment);
    if (previous == (void *)-1)
        errno = ENOMEM;
    return previous;
}

void *__libc_malloc(size_t) __attribute__((alias("malloc")));
void *__libc_calloc(size_t, size_t) __attribute__((alias("calloc")));
void __libc_free(void *) __attribute__((alias("free")));
