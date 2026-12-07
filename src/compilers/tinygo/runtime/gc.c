// The collector records linear offsets. Application pointers retain their
// allocation tag until the exact complete extent is swept.
typedef __UINTPTR_TYPE__ uptr;
typedef __SIZE_TYPE__ usize;
typedef __UINT64_TYPE__ scrub_word __attribute__((__may_alias__));

uptr wros_gc_tag_mask(void) {
    return (uptr)__builtin_wasm_memtag_insert(0, (void *)0, 15);
}

uptr wros_gc_address_limit(void) {
    _Static_assert(__wasm_adm_bits__ >= 4 && __wasm_adm_bits__ < sizeof(uptr) * __CHAR_BIT__,
                   "the tagged heap requires a valid ADM profile");
    return (uptr)1 << (sizeof(uptr) * __CHAR_BIT__ - __wasm_adm_bits__);
}

void *wros_gc_tagged(uptr ptr) {
    return __builtin_wasm_memtag_load(0, (void *)ptr);
}

static void check_extent(uptr base, usize size) {
    if (!size || ((base | size) & 15)) __builtin_trap();
}

void *wros_gc_claim(uptr base, usize size) {
    check_extent(base, size);
    return __builtin_wasm_memtag_claimz(0, (void *)base, size);
}

void wros_gc_retire(uptr base, usize size) {
    check_extent(base, size);
    void *ptr = __builtin_wasm_memtag_load(0, (void *)base);
    // Both ends are granule aligned. Each store scrubs eight bytes within
    // one granule and retains the object's tag until release.
    volatile scrub_word *words = ptr;
    for (usize i = 0; i < size / sizeof(*words); ++i) words[i] = 0;
    (void)__builtin_wasm_memtag_release(0, ptr, size);
}
