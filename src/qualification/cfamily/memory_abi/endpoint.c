#include <stddef.h>
#include <stdint.h>

#if __has_builtin(__builtin_wasm_memtag_storez) != TEST_MTE
#error Incorrect compiler MTE profile
#endif

#define EXPORT(name) __attribute__((export_name(name)))
typedef volatile unsigned char byte;
struct span {
    byte *data;
    size_t length;
};

/* The last page belongs to the test protocol. The two halves are distinct slots. */
enum { capacity = 32 };

EXPORT("layout") uint64_t layout(void) {
    return (uint64_t)sizeof(byte *) | ((uint64_t)sizeof(uintptr_t) << 8) |
           ((uint64_t)sizeof(size_t) << 16) | ((uint64_t)sizeof(struct span) << 24) |
           ((uint64_t)offsetof(struct span, length) << 32) | ((uint64_t)_Alignof(struct span) << 40);
}

EXPORT("native_pointer") byte *native_pointer(byte *p) { return p; }
EXPORT("native_size") size_t native_size(size_t n) { return n; }
EXPORT("native_span") unsigned native_span(struct span s) {
    return s.length ? s.data[s.length - 1] : 256;
}

EXPORT("prepare") byte *prepare(void) {
    byte *p = (byte *)(uintptr_t)(PUBLIC_BASE + 64);
#if TEST_MTE
    p = __builtin_wasm_memtag_insert(0, (void *)p, sizeof(p) == 4 ? 0xb : 0xab);
    __builtin_wasm_memtag_storez(0, (void *)p, 16);
#endif
    p[3] = 197;
    return p;
}
EXPORT("native_read") unsigned native_read(byte *p) { return p[3]; }

/* Only module-local, zero-colored public bytes are addressable by the wire ABI. */
static int valid(uint64_t offset, uint32_t length, uint32_t index) {
    return offset <= capacity && length <= capacity - offset && index < length;
}

EXPORT("wire_write") int wire_write(uint64_t offset, uint32_t length, uint32_t index, uint32_t value) {
    if (!valid(offset, length, index) || value > 255)
        return 0;
    ((byte *)(uintptr_t)PUBLIC_BASE)[(uintptr_t)offset + index] = (unsigned char)value;
    return 1;
}
EXPORT("wire_read") unsigned wire_read(uint64_t offset, uint32_t length, uint32_t index) {
    if (!valid(offset, length, index))
        return 256;
    return ((byte *)(uintptr_t)PUBLIC_BASE)[(uintptr_t)offset + index];
}

#if WITH_PEER
#define IMPORT(name) __attribute__((import_module("app.peer"), import_name(name)))
IMPORT("wire_write") int peer_write(uint64_t, uint32_t, uint32_t, uint32_t);
IMPORT("wire_read") unsigned peer_read(uint64_t, uint32_t, uint32_t);

/* Both calls go from this C binary directly to the other C binary. The receiver
   operates on its own public bytes while the caller retains its native pointer ABI. */
EXPORT("peer_exchange") unsigned peer_exchange(uint64_t offset, uint32_t length, uint32_t value) {
    if (!length || !peer_write(offset, length, length - 1, value))
        return 256;
    return peer_read(offset, length, length - 1);
}
#endif
