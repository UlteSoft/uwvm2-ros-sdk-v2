/* Copied to .c, .cpp, .m or .mm by the request runner. */
#include <stdint.h>
#include <wasi/api.h>

#if defined(__cplusplus)
static_assert(sizeof(void *) * 8 == PROFILE_BITS);
#else
_Static_assert(sizeof(void *) * 8 == PROFILE_BITS, "primary pointer size");
#endif
#ifdef __OBJC__
@protocol ProfileMemory
- (void *)address;
@end
#endif

static volatile uint8_t bytes[32] __attribute__((aligned(16), no_sanitize("memtag")));

__attribute__((export_name("_start"))) void profile_request(void) {
    volatile uint8_t *p = bytes;
#if PROFILE_MTE
    p = (volatile uint8_t *)__builtin_wasm_memtag_insert(0, (void *)p, 7);
    __builtin_wasm_memtag_storez(0, (void *)p, sizeof(bytes));
    if (__builtin_wasm_memtag_extract(0, (void *)p) != 7 ||
        __builtin_wasm_memtag_extract(0, __builtin_wasm_memtag_load(0, (void *)bytes)) != 7)
        __builtin_trap();
#endif
#if PROFILE_ADM
    /* The software owner uses bits 60..63 for tags. Set other ignored bits
       and verify both metadata preservation and access through the alias. */
    p = (volatile uint8_t *)((uintptr_t)p | UINT64_C(0x0a7e000000000000));
    if (__builtin_wasm_memory_offset(p) != (uintptr_t)bytes ||
        (uintptr_t)(p + 1) != (uintptr_t)p + 1)
        __builtin_trap();
#endif
    uint8_t output[32];
    for (unsigned i = 0; i < sizeof(output); ++i)
        p[i] = (uint8_t)(i * i + PROFILE_BITS + 17);
    for (unsigned i = 0; i < sizeof(output); ++i)
        output[i] = p[sizeof(output) - 1 - i];
#if PROFILE_MTE
    __builtin_wasm_memtag_untagstorez(0, (void *)p, sizeof(bytes));
    if (bytes[0] || bytes[31] ||
        __builtin_wasm_memtag_extract(0, __builtin_wasm_memtag_load(0, (void *)bytes)))
        __builtin_trap();
#endif
    __wasi_ciovec_t iov = {output, sizeof(output)};
    __wasi_size_t count;
    if (__wasi_fd_write(1, &iov, 1, &count) || count != sizeof(output))
        __builtin_trap();
}
