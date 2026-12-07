/* WASIp1 memory routines for MTE Rust links with bulk transfers disabled. */
#if !__has_feature(memtag_heap)
#error "the Rust scalar memory routines require WasmMTE"
#endif

typedef __SIZE_TYPE__ size_t;
typedef __UINTPTR_TYPE__ uintptr_t;
/* Wasm permits unaligned loads and stores. The alias type can access any
   object's bytes, and a word is used only when all its bytes fit. */
typedef __UINT64_TYPE__ transfer_word __attribute__((aligned(1), may_alias));

static __attribute__((always_inline)) inline void check_range(const void *p, size_t count)
{
    if (!count)
        return;
    uintptr_t address = __builtin_wasm_memory_offset(p);
    /* Compare page numbers so the byte length cannot wrap on memory32. */
    if (count - 1 > (uintptr_t)-1 - address ||
        ((address + count - 1) >> 16) >= __builtin_wasm_memory_size(0))
        __builtin_trap();

    /* Check every touched granule before any destination byte is changed.
       These ordinary loads use the VM's configured tag-checking policy. */
    const volatile unsigned char *bytes = p;
    (void)bytes[0];
    for (size_t offset = 16 - (address & 15); offset < count; offset += 16) {
        (void)bytes[offset];
        if (count - offset <= 16)
            break;
    }
}

static __attribute__((always_inline)) inline void copy_forward(volatile unsigned char *dst,
                                                               const volatile unsigned char *src,
                                                               size_t count)
{
    size_t offset = 0;
    for (; count - offset >= sizeof(transfer_word); offset += sizeof(transfer_word))
        *(volatile transfer_word *)(dst + offset) = *(const volatile transfer_word *)(src + offset);
    for (; offset < count; ++offset)
        dst[offset] = src[offset];
}

__attribute__((weak)) void *memcpy(void *dst, const void *src, size_t count)
{
    check_range(src, count);
    check_range(dst, count);
    copy_forward(dst, src, count);
    return dst;
}

__attribute__((weak)) void *memmove(void *dst, const void *src, size_t count)
{
    if (!count)
        return dst;
    check_range(src, count);
    check_range(dst, count);
    uintptr_t destination = __builtin_wasm_memory_offset(dst);
    uintptr_t source = __builtin_wasm_memory_offset(src);
    if (destination > source && destination - source < count) {
        volatile unsigned char *d = dst;
        const volatile unsigned char *s = src;
        while (count >= sizeof(transfer_word)) {
            count -= sizeof(transfer_word);
            *(volatile transfer_word *)(d + count) = *(const volatile transfer_word *)(s + count);
        }
        while (count) {
            --count;
            d[count] = s[count];
        }
    } else {
        copy_forward(dst, src, count);
    }
    return dst;
}

__attribute__((weak)) void *memset(void *dst, int value, size_t count)
{
    check_range(dst, count);
    volatile unsigned char *bytes = dst;
    unsigned char byte = (unsigned char)value;
    const transfer_word word = (__UINT64_TYPE__)byte * 0x0101010101010101ull;
    size_t offset = 0;
    for (; count - offset >= sizeof(word); offset += sizeof(word))
        *(volatile transfer_word *)(bytes + offset) = word;
    for (; offset < count; ++offset)
        bytes[offset] = byte;
    return dst;
}
