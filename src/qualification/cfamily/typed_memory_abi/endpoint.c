/* The runner copies this translation unit to .c, .cpp, .m or .mm. */
#include <stddef.h>
#include <stdint.h>

#if PROVIDER
#define INDEX32 1
#define INDEX64 2
#define INDEX_MASK 3
#define INDEX_TAG 4
#define MEMORY(i, w, k, flags, field) __builtin_wasm_memory_define(i, w, k, flags, 1, 2, field)
#else
#define INDEX32 2
#define INDEX64 1
#define INDEX_MASK 4
#define INDEX_TAG 3
#define MEMORY(i, w, k, flags, field) __builtin_wasm_memory_import(i, w, k, flags, 1, 2, "app.left", field)
#endif

MEMORY(INDEX32, 32, 0, PLAIN_FLAGS, "small");
MEMORY(INDEX64, 64, 0, PLAIN_FLAGS, "wide");
MEMORY(INDEX_MASK, 64, 16, PLAIN_FLAGS, "masked");
MEMORY(INDEX_TAG, 64, 16, TAG_FLAGS, "tagged");

typedef volatile uint8_t wasm32(INDEX32) *small_ptr;
typedef volatile uint8_t wasm64(INDEX64) *wide_ptr;
typedef volatile uint8_t wasm64_adm16(INDEX_MASK) *masked_ptr;
typedef volatile uint8_t wasm64_adm16(INDEX_TAG) *tagged_ptr;
struct views {
    small_ptr small;
    wide_ptr wide;
    masked_ptr masked;
    tagged_ptr tagged;
};

#ifdef __cplusplus
#define ASSERT static_assert
static constexpr int owner(small_ptr) { return 1; }
static constexpr int owner(wide_ptr) { return 2; }
static constexpr int owner(masked_ptr) { return 3; }
static constexpr int owner(tagged_ptr) { return 4; }
static_assert(owner((small_ptr)0) == 1 && owner((wide_ptr)0) == 2 &&
              owner((masked_ptr)0) == 3 && owner((tagged_ptr)0) == 4);
#else
#define ASSERT _Static_assert
#define OWNER(p) _Generic((p), small_ptr: 1, wide_ptr: 2, masked_ptr: 3, tagged_ptr: 4)
_Static_assert(OWNER((small_ptr)0) == 1 && OWNER((wide_ptr)0) == 2 &&
               OWNER((masked_ptr)0) == 3 && OWNER((tagged_ptr)0) == 4, "C owner types");
#endif
#ifdef __OBJC__
/* A method declaration must retain the typed argument and return across both dialects. */
@protocol MemoryView
- (masked_ptr)advance:(masked_ptr)p by:(int)distance;
@end
#endif

ASSERT(sizeof(void *) * 8 == PRIMARY_BITS && sizeof(size_t) == sizeof(void *), "primary ABI");
ASSERT(sizeof(small_ptr) == 4 && sizeof(wide_ptr) == 8 && sizeof(masked_ptr) == 8, "pointer carriers");
ASSERT(sizeof(__builtin_wasm_memory_size_for((small_ptr)0)) == 4, "32-bit page count");
ASSERT(sizeof(__builtin_wasm_memory_grow_for((wide_ptr)0, 0)) == 8, "64-bit page count");
ASSERT(sizeof(__builtin_wasm_memory_offset((masked_ptr)0)) == 8, "64-bit offset");

#define EXPORT(n) __attribute__((export_name(n)))
#define METADATA UINT64_C(0x5a1c000000000000)
#define NATIVE_BYTE UINT32_C(0x700000)

/* Every guest independently constructs its own typed views. The same byte
   offset names four different allocations, even when two geometries match. */
static struct views views_at(uint32_t offset) {
    struct views v = {(small_ptr)offset, (wide_ptr)(uint64_t)offset,
                      (masked_ptr)(METADATA | offset), (tagged_ptr)(uint64_t)offset};
    return v;
}
EXPORT("write_views") void write_views(uint32_t offset, uint32_t value) {
    struct views v = views_at(offset);
    *v.small = (uint8_t)value;
    *v.wide = (uint8_t)(value + 1);
    *v.masked = (uint8_t)(value + 2);
    *v.tagged = (uint8_t)(value + 3);
}
EXPORT("read_views") int read_views(uint32_t offset, uint32_t value) {
    struct views v = views_at(offset);
    return *v.small == value && *v.wide == value + 1 &&
           *v.masked == value + 2 && *v.tagged == value + 3;
}
EXPORT("advance") masked_ptr advance(masked_ptr p, unsigned distance) {
    return p + distance;
}
EXPORT("pointer_rules") int pointer_rules(masked_ptr p) {
    uint64_t offset = __builtin_wasm_memory_offset(p);
    masked_ptr canonical = (masked_ptr)offset;
    tagged_ptr tagged = __builtin_wasm_memtag_pointer_insert((tagged_ptr)offset, 11);
    return p == canonical && p + 7 > canonical && p + 7 - canonical == 7 &&
           (uint64_t)(p + 7) == ((uint64_t)p + 7) && !(masked_ptr)METADATA &&
           __builtin_wasm_memtag_pointer_extract(tagged) == 11 &&
           (uint64_t)__builtin_wasm_memtag_pointer_untag(tagged) == offset &&
           __builtin_wasm_memory_offset(tagged) == offset &&
           (uint32_t)(small_ptr)canonical == offset;
}
EXPORT("pages") uint64_t pages(void) {
    return (__builtin_wasm_memory_size_for((small_ptr)0) |
            (__builtin_wasm_memory_size_for((wide_ptr)0) << 8) |
            (__builtin_wasm_memory_size_for((masked_ptr)0) << 16) |
            (__builtin_wasm_memory_size_for((tagged_ptr)0) << 24));
}
EXPORT("grow_small") uint32_t grow_small(void) {
    return __builtin_wasm_memory_grow_for((small_ptr)0, 1);
}
EXPORT("grow_wide") uint64_t grow_wide(void) {
    return __builtin_wasm_memory_grow_for((wide_ptr)0, 1);
}
EXPORT("native_pointer") volatile uint8_t *native_pointer(uint32_t value) {
    volatile uint8_t *p = (volatile uint8_t *)(uintptr_t)NATIVE_BYTE;
    *p = (uint8_t)value;
    return p;
}
EXPORT("native_read") uint32_t native_read(const volatile uint8_t *p) { return *p; }
EXPORT("convert") uint32_t convert(uint64_t value, unsigned masked) {
    if (masked)
        return (uint32_t)(small_ptr)(masked_ptr)value;
    return (uint32_t)(small_ptr)(wide_ptr)value;
}
