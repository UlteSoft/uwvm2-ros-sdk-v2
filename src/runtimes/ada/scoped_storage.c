/** @file Scoped storage for GNAT variable-size primary-stack objects on WasmMTE. */
#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>

struct temporary {
    struct temporary *previous;
    void *data;
};

extern _Noreturn void __wros_gnat_raise(const char *message, int length);

static _Noreturn void storage_error(void) {
    static const char message[] = "Ada automatic object exceeds available storage";
    __wros_gnat_raise(message, sizeof(message) - 1);
}

/** Create an aligned temporary owned by the current invocation of the Ada subprogram. */
void *__wros_gnat_temp_allocate(struct temporary **head, size_t count, size_t stride, size_t alignment) {
    size_t bytes;
    if (__builtin_mul_overflow(count, stride, &bytes))
        storage_error();
    if (!bytes)
        bytes = 1;
    void *data;
    if (alignment <= _Alignof(max_align_t)) {
        data = malloc(bytes);
    } else {
        size_t padded;
        if (__builtin_add_overflow(bytes, alignment - 1, &padded))
            storage_error();
        data = aligned_alloc(alignment, padded & ~(alignment - 1));
    }
    if (!data)
        storage_error();
    // Keep bookkeeping in a separate allocation with its own tag.
    struct temporary *node = malloc(sizeof *node);
    if (!node) {
        free(data);
        storage_error();
    }
    node->data = data;
    node->previous = *head;
    *head = node;
    return data;
}

/** Release allocations made since a saved stack position, in reverse creation order. */
void __wros_gnat_temp_release(struct temporary **head, struct temporary *mark) {
    while (*head != mark) {
        struct temporary *node = *head;
        *head = node->previous;
        free(node->data);
        free(node);
    }
}
