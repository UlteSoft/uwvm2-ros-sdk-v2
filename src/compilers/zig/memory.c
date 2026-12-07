/* Freestanding fallback for LLVM memory intrinsics on targets without bulk memory. */
typedef __SIZE_TYPE__ size_t;
typedef __UINTPTR_TYPE__ uintptr_t;

void *memcpy(void *destination, const void *source, size_t length) {
    unsigned char *out = destination;
    const unsigned char *in = source;
    for (size_t i = 0; i < length; ++i) out[i] = in[i];
    return destination;
}

void *memmove(void *destination, const void *source, size_t length) {
    unsigned char *out = destination;
    const unsigned char *in = source;
#if defined(__wasm_memtag__) && defined(__has_feature) && __has_feature(memtag_stack)
    if (__builtin_wasm_memtag_sub(0, out, (void *)in) <= 0) return memcpy(out, in, length);
#elif defined(__wasm_adm_bits__) && (__wasm_adm_bits__ > 0)
    uintptr_t mask = (~(uintptr_t)0) >> __wasm_adm_bits__;
    if (((uintptr_t)out & mask) <= ((uintptr_t)in & mask)) return memcpy(out, in, length);
#else
    if ((uintptr_t)out <= (uintptr_t)in) return memcpy(out, in, length);
#endif
    while (length != 0) {
        --length;
        out[length] = in[length];
    }
    return destination;
}

void *memset(void *destination, int value, size_t length) {
    unsigned char *out = destination;
    for (size_t i = 0; i < length; ++i) out[i] = (unsigned char)value;
    return destination;
}
