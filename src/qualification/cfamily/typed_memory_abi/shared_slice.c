/* The same layout is compiled by wrc and wrcc, with their roles reversed. */
#include <stddef.h>
#include <stdint.h>

#if __has_feature(memtag_stack) != PUBLISHER || __has_feature(memtag_heap) != PUBLISHER || \
    __has_feature(memtag_globals) != PUBLISHER
#error Unexpected instrumentation for the selected endpoint
#endif

#if PUBLISHER
#define SAMPLES_MEMORY 0
#else
#define SAMPLES_MEMORY 1
__builtin_wasm_memory_import(SAMPLES_MEMORY, 64, 16, 3, 128, 132, "app.pool", "memory");
#endif

typedef const volatile uint32_t wasm64_adm16(SAMPLES_MEMORY) *sample_ptr;
struct slice {
    sample_ptr pointer;
    uint32_t length;
};
typedef const volatile struct slice wasm64_adm16(SAMPLES_MEMORY) *slice_ptr;

#ifdef __cplusplus
#define ASSERT static_assert
extern "C" {
#else
#define ASSERT _Static_assert
#endif
ASSERT(sizeof(sample_ptr) == 8 && offsetof(struct slice, pointer) == 0 &&
       offsetof(struct slice, length) == 8 && sizeof(struct slice) == 16, "shared slice ABI");

#define EXPORT(field) __attribute__((export_name(field)))
#define IMPORT(field) __attribute__((import_module("app.publisher"), import_name(field)))
enum { sample_count = 4 };

#if PUBLISHER
static volatile uint32_t samples[sample_count] __attribute__((aligned(16)));
static volatile struct slice published;

static uint64_t published_bits(void) {
    uint64_t tag_mask = UINT64_C(15) << __builtin_wasm_memtag_startbit(0);
    uint64_t metadata = UINT64_C(0xffff000000000000) & ~tag_mask;
    return (uint64_t)samples | metadata;
}

EXPORT("publish") slice_ptr publish(void) {
    for (unsigned i = 0; i < sample_count; ++i)
        samples[i] = 19 + 7 * i;
    published.pointer = (sample_ptr)published_bits();
    published.length = sample_count;
    return &published;
}

EXPORT("sample_at") sample_ptr sample_at(unsigned index) {
    return samples + index;
}

EXPORT("checked_read") uint32_t checked_read(sample_ptr p, uint32_t length) {
    if (length != sample_count || (uint64_t)p != published_bits())
        __builtin_trap();
    uint64_t tag = __builtin_wasm_memtag_pointer_extract(p);
    void *allocation = __builtin_wasm_memtag_load(0, (void *)p);
    if (!tag || tag > 15 || tag != __builtin_wasm_memtag_extract(0, allocation))
        __builtin_trap();
    return p[length - 1];
}
#else
IMPORT("publish") slice_ptr publish(void);
IMPORT("sample_at") sample_ptr sample_at(unsigned index);
IMPORT("checked_read") uint32_t checked_read(sample_ptr p, uint32_t length);

EXPORT("_start") __attribute__((no_sanitize("memtag"))) void read_slice(void) {
    slice_ptr slice = publish();
    sample_ptr first = slice->pointer;
    uint32_t length = slice->length;
    if (length != sample_count)
        __builtin_trap();

    sample_ptr base = sample_at(0), middle = sample_at(2), end = sample_at(length);
    if ((uint64_t)first == (uint64_t)base || first - base != 0 ||
        middle - first != 2 || first - middle != -2 || end - first != (ptrdiff_t)length ||
        (uint64_t)(first + length) != (uint64_t)first + length * sizeof(*first))
        __builtin_trap();
    if (first[0] != 19 || first[length - 1] != 40 || checked_read(first, length) != 40)
        __builtin_trap();
}
#endif

#ifdef __cplusplus
}
#endif
