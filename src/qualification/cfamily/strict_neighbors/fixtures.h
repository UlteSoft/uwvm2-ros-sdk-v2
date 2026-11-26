#ifndef WROS_STRICT_NEIGHBORS_H
#define WROS_STRICT_NEIGHBORS_H
#include <stddef.h>
#include "tag_access.h"

#if !__has_feature(memtag_stack) || !__has_feature(memtag_globals)
#error The qualification requires automatic stack and global tagging
#endif
#if defined(EXPECT_WASM_EH) != defined(__wasm_exception_handling__)
#error The frontend selected the wrong Wasm exception mode
#endif
#define NOINLINE __attribute__((noinline))
#define ALIGNED __attribute__((aligned(16)))

#ifdef __cplusplus
extern "C" {
#endif

extern unsigned char a[16], b[16], c[16], d[16], e[16], f[16];
struct packet {
    unsigned char *left;
    size_t length;
    struct { unsigned char *right; size_t cookie; } nested;
};
struct packet bounce(struct packet input);
void fill_block(unsigned char *p, size_t size, unsigned char value);
void emit(uint64_t event, uint64_t a, uint64_t b, uint64_t c, uint64_t d, uint64_t e);

static inline void check(int success) {
    if (!success)
        __builtin_trap();
}
static inline uintptr_t base(const void *pointer) {
    return (uintptr_t)__builtin_wasm_memtag_untag(0, (void *)pointer);
}
static inline unsigned tag(const void *pointer) {
    return (unsigned)__builtin_wasm_memtag_extract(0, (void *)pointer);
}

#ifdef __cplusplus
}
void check_new_delete(unsigned destroyed);
#endif
#endif
