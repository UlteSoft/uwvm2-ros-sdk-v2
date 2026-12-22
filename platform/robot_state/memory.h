/* An offset is meaningful only in the calling module's selected memory.
   Keep the complete pointer representation, including ADM metadata. */
#pragma once
#include <stddef.h>
#include <stdint.h>

/* Static module composition may relocate the whole C heap. Compile this
   constant into the ROS calls before merging, so the command keeps memory 0
   for WASIp1. The linker must place this module at exactly this local index.
   Standalone modules should leave it at zero. */
#ifndef WROS_STATE_POINTER_MEMORY
#define WROS_STATE_POINTER_MEMORY 0
#endif
#if WROS_STATE_POINTER_MEMORY < 0 || WROS_STATE_POINTER_MEMORY > UINT32_MAX
#error "the linked memory index must fit in uint32_t"
#endif

typedef struct {
    uint32_t index;
    uint64_t address, bytes;
    void (*copy)(uint64_t, void *, size_t, int);
} wros_state_memory;

/* Instantiate with the SDK compiler, e.g.
   WROS_STATE_DEFINE_MEMORY(sensor, wasm64_adm16, 2, 16)
   The qualifier and literal index are checked by Clang against the Wasm
   declaration. PAGE_SHIFT is 16 for normal pages or 0 for one-byte pages.
   Use an exclusive scratch region for each outstanding call and thread. */
#define WROS_STATE_PRIVATE_LOAD(p) (*(p))
#define WROS_STATE_PRIVATE_STORE(p, v) (*(p) = (v))
#define WROS_STATE_ATOMIC_LOAD(p) __atomic_load_n((p), __ATOMIC_RELAXED)
#define WROS_STATE_ATOMIC_STORE(p, v) __atomic_store_n((p), (v), __ATOMIC_RELAXED)

#define WROS_STATE_REGION_TYPES(NAME, QUALIFIER, INDEX) \
typedef volatile uint8_t QUALIFIER(INDEX) *NAME##_pointer; \
typedef __typeof__(__builtin_wasm_memory_offset((NAME##_pointer)0)) NAME##_address;
#define WROS_STATE_REGION_BIND(NAME, INDEX, PAGE_SHIFT) \
static inline int NAME##_bind(wros_state_memory *out, NAME##_pointer base, uint64_t bytes) { \
    if (!out || !(INDEX) || ((PAGE_SHIFT) != 0 && (PAGE_SHIFT) != 16) || bytes < 8) return 22; \
    uint64_t off = __builtin_wasm_memory_offset(base); \
    uint64_t raw = (NAME##_address)base; \
    uint64_t pages = __builtin_wasm_memory_size_for(base); \
    if (!off || bytes - 1 > UINT64_MAX - raw || ((off + bytes - 1) >> (PAGE_SHIFT)) >= pages || \
        __builtin_wasm_memory_offset((NAME##_pointer)(NAME##_address)(raw + bytes - 1)) != off + bytes - 1) return 22; \
    out->index = INDEX; out->address = raw; out->bytes = bytes; out->copy = NAME##_copy; \
    return 0; \
}

#define WROS_STATE_DEFINE_REGION(NAME, QUALIFIER, INDEX, PAGE_SHIFT, LOAD, STORE) \
    WROS_STATE_REGION_TYPES(NAME, QUALIFIER, INDEX) \
static inline void NAME##_copy(uint64_t address, void *local, size_t n, int write) { \
    NAME##_pointer p = (NAME##_pointer)(NAME##_address)address; \
    uint8_t *bytes = (uint8_t *)local; \
    if (write) { for (size_t i = 0; i < n; ++i) STORE(p + i, bytes[i]); } \
    else { for (size_t i = 0; i < n; ++i) bytes[i] = LOAD(p + i); } \
} \
    WROS_STATE_REGION_BIND(NAME, INDEX, PAGE_SHIFT)

#if defined(__wasm__) && defined(__clang__)
/* Avoid unaligned word loads and stores for long, plain-memory transfers.
   The offset of an all-ones address is unchanged only for a plain secondary.
   This is a type constant, independent of the actual pointer's metadata.
   Hosts with slow bulk helpers can opt out for this SDK copy alone. */
#if !defined(WROS_STATE_NO_BULK_COPY) && defined(__wasm_bulk_memory__) && defined(__wasm_bulk_memory_opt__) && defined(__wasm_multimemory__) && \
    __has_builtin(__builtin_wasm_memory_copy) && !__wasm_adm_bits__ && WROS_STATE_POINTER_MEMORY == 0
#define WROS_STATE_TRY_BULK_COPY(NAME, p, local, n, write) do { \
    const NAME##_address mask = (NAME##_address)-1; \
    if (__builtin_wasm_memory_offset((NAME##_pointer)mask) == mask && (n) >= 512 && \
        (((uint64_t)(p) | (uintptr_t)(local)) & 7)) { \
        /* The count is i64 only if both addresses are i64. */ \
        typedef __typeof__(__builtin_choose_expr(sizeof(size_t) < sizeof(NAME##_address), \
                                                  (size_t)0, (NAME##_address)0)) count_type; \
        count_type count = (count_type)(n); \
        if ((size_t)count != (n)) __builtin_trap(); \
        if (write) __builtin_wasm_memory_copy((p), (local), count); \
        else __builtin_wasm_memory_copy((local), (p), count); \
        return; \
    } \
} while (0)
#else
#define WROS_STATE_TRY_BULK_COPY(NAME, p, local, n, write) ((void)0)
#endif

/* Keep the memory qualifier on each load/store, including the ADM address
   bits. One-byte alignment permits unaligned packet buffers in the selected
   linear memory. The local object can have any type and alignment. */
typedef uint64_t wros_state_unaligned_word __attribute__((__aligned__(1), __may_alias__));
#define WROS_STATE_DEFINE_MEMORY(NAME, QUALIFIER, INDEX, PAGE_SHIFT) \
    WROS_STATE_REGION_TYPES(NAME, QUALIFIER, INDEX) \
static inline void NAME##_copy(uint64_t address, void *local, size_t n, int write) { \
    NAME##_pointer p = (NAME##_pointer)(NAME##_address)address; \
    uint8_t *bytes = (uint8_t *)local; \
    WROS_STATE_TRY_BULK_COPY(NAME, p, local, n, write); \
    size_t i = 0; \
    if (write) { \
        _Pragma("clang loop unroll(disable)") \
        for (; n - i >= 8; i += 8) { \
            uint64_t word; \
            __builtin_memcpy(&word, bytes + i, 8); \
            *(volatile wros_state_unaligned_word QUALIFIER(INDEX) *)(p + i) = word; \
        } \
        _Pragma("clang loop unroll(disable)") \
        for (; i < n; ++i) p[i] = bytes[i]; \
    } else { \
        _Pragma("clang loop unroll(disable)") \
        for (; n - i >= 8; i += 8) { \
            uint64_t word = *(volatile wros_state_unaligned_word QUALIFIER(INDEX) *)(p + i); \
            __builtin_memcpy(bytes + i, &word, 8); \
        } \
        _Pragma("clang loop unroll(disable)") \
        for (; i < n; ++i) bytes[i] = p[i]; \
    } \
} \
    WROS_STATE_REGION_BIND(NAME, INDEX, PAGE_SHIFT)
#else
#define WROS_STATE_DEFINE_MEMORY(NAME, QUALIFIER, INDEX, PAGE_SHIFT) \
    WROS_STATE_DEFINE_REGION(NAME, QUALIFIER, INDEX, PAGE_SHIFT, WROS_STATE_PRIVATE_LOAD, WROS_STATE_PRIVATE_STORE)
#endif

/* Byte atomics protect the transport only. A separate ownership protocol
   must cover the complete request, reply and length slot. */
#define WROS_STATE_DEFINE_SHARED_MEMORY(NAME, QUALIFIER, INDEX, PAGE_SHIFT) \
    WROS_STATE_DEFINE_REGION(NAME, QUALIFIER, INDEX, PAGE_SHIFT, WROS_STATE_ATOMIC_LOAD, WROS_STATE_ATOMIC_STORE)

/* Explicit offsets stay 64-bit even for a wasm32 primary with a memory64
   secondary. The VM validates the memory index, tags, ranges and aliases. */
typedef struct {
    uint32_t index;
    uint64_t input, size, output, capacity, length;
} wros_state_record;

static inline int wros_state_prepare(const wros_state_memory *m, const void *input, size_t size,
                                     void *output, size_t capacity, uint64_t *used, wros_state_record *r) {
    if ((!input && size) || (!output && capacity) || !used) return 22;
    r->size = size;
    r->capacity = capacity;
    r->index = m ? m->index : WROS_STATE_POINTER_MEMORY;
    if (!m) {
        r->input = (uintptr_t)input;
        r->output = (uintptr_t)output;
        r->length = (uintptr_t)used;
        return 0;
    }
    if (!m->index || !m->copy || m->bytes < 8 || size > m->bytes - 8 ||
        capacity > m->bytes - 8 - size || m->bytes - 1 > UINT64_MAX - m->address) return 22;
    r->input = size ? m->address + 8 : m->address;
    r->output = capacity ? m->address + 8 + size : m->address;
    r->length = m->address;
    if (size) m->copy(r->input, (void *)input, size, 1);
    return 0;
}

static inline int wros_state_finish(const wros_state_memory *m, const wros_state_record *r,
                                    void *output, uint64_t *used, int status) {
    if (!m || (status && status != 90)) return status;
    m->copy(r->length, used, 8, 0);
    if (status) return status;
    if (*used > r->capacity) return 22;
    if (*used) m->copy(r->output, output, (size_t)*used, 0);
    return 0;
}
