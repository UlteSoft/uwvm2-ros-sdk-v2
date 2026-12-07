#include <stddef.h>
#include <stdint.h>
#include <unistd.h>

#define WROS_D_PAGE_SIZE ((size_t)4096)
#define WROS_D_ADDR_MASK (UINTPTR_MAX >> __wasm_adm_bits__)

typedef struct WrosDPoolNode {
    size_t size;
    struct WrosDPoolNode *next;
} WrosDPoolNode;

static WrosDPoolNode *g_free_pools = NULL;

/* Linker section boundaries need not have the same tag as the first object. */
__attribute__((visibility("hidden")))
ptrdiff_t __wros_d_memtag_distance(const void *first, const void *last) {
    return __builtin_wasm_memtag_sub(0, (void *)last, (void *)first);
}

/* The conservative collector scans an address range that can span stack,
 * global and arena allocations. Read each slot with its own allocation tag. */
__attribute__((visibility("hidden")))
void *__wros_d_gc_read(const void *slot) {
    void *raw = (void *)((uintptr_t)slot & WROS_D_ADDR_MASK);
    void *address = __builtin_wasm_memtag_load(0, raw);
    return *(void *const *)address;
}

/* GC pool lookup and offset arithmetic use the address bits of this module's ABI. */
__attribute__((visibility("hidden")))
void *__wros_d_gc_untag_ptr(void *p) {
    return (void *)((uintptr_t)p & WROS_D_ADDR_MASK);
}

/* Attach the live shadow tag of a GC allocation base when returning from addrOf/query/finalizers. */
__attribute__((visibility("hidden")))
void *__wros_d_gc_load_tag(void *p) {
    if (!p) return NULL;
    void *raw = (void *)((uintptr_t)p & WROS_D_ADDR_MASK);
    if (__builtin_wasm_memtag_status(0) == 0) return raw;
    return __builtin_wasm_memtag_load(0, raw);
}

/* Compare only the logical tag. ADM bits reserved for other extensions do not
 * participate in ownership checks, and the VM selects the tag position. */
static inline int matches_live_tag(const void *pointer, void *live_base) {
    uintptr_t tag = __builtin_wasm_memtag_extract(0, (void *)pointer);
    return tag != 0 && tag == __builtin_wasm_memtag_extract(0, live_base);
}

/* Verify that an external pointer carries the current shadow tag of its allocation base. */
__attribute__((visibility("hidden")))
int __wros_d_gc_matches_tag(const void *tagged_ptr, const void *untagged_base) {
    if (__builtin_wasm_memtag_status(0) == 0) return 1;
    void *loaded = __builtin_wasm_memtag_load(0, (void *)untagged_base);
    return matches_live_tag(tagged_ptr, loaded);
}

/* addrOf and query hold the collector lock. Return the same tagged base that
 * was checked so each lookup needs a single read of the allocation tag. */
__attribute__((visibility("hidden")))
void *__wros_d_gc_checked_base(const void *pointer, void *base) {
    if (!base) return NULL;
    void *raw = (void *)((uintptr_t)base & WROS_D_ADDR_MASK);
    if (__builtin_wasm_memtag_status(0) == 0) return raw;
    void *live = __builtin_wasm_memtag_load(0, raw);
    return matches_live_tag(pointer, live) ? live : NULL;
}

/* The collector subdivides memory into 4 KiB pages. sbrk grows memory in
 * whole Wasm pages, whose size comes from the linked WASIp1 sysroot. */
static size_t pool_span(size_t bytes, size_t wasm_page) {
    if (!wasm_page || (wasm_page & (wasm_page - 1))) return 0;
    size_t unit = wasm_page > WROS_D_PAGE_SIZE ? wasm_page : WROS_D_PAGE_SIZE;
    if (!bytes || unit > INTPTR_MAX || bytes > (size_t)INTPTR_MAX - (unit - 1)) return 0;
    return (bytes + unit - 1) & ~(unit - 1);
}

/* Map an untagged (tag == 0), page-aligned GC pool arena outside malloc's tagged blocks. */
__attribute__((visibility("hidden")))
void *__wros_d_pool_map(size_t nbytes) {
    size_t wasm_page = (size_t)sysconf(_SC_PAGESIZE);
    size_t aligned_bytes = pool_span(nbytes, wasm_page);
    if (!aligned_bytes) return NULL;
    WrosDPoolNode **prev = &g_free_pools;
    for (WrosDPoolNode *cur = g_free_pools; cur != NULL; prev = &cur->next, cur = cur->next) {
        if (cur->size < aligned_bytes) continue;
        size_t remainder = cur->size - aligned_bytes;
        void *base = (unsigned char *)cur + remainder;
        if (remainder) {
            cur->size = remainder;
        } else {
            *prev = cur->next;
            cur->size = 0;
            cur->next = NULL;
        }
        /* The zeroing effect also applies when the VM disables tagging. */
        return __builtin_wasm_memtag_untagstorez(0, base, aligned_bytes);
    }
    size_t padding = wasm_page < WROS_D_PAGE_SIZE ? WROS_D_PAGE_SIZE - wasm_page : 0;
    if (aligned_bytes > (size_t)INTPTR_MAX - padding) return NULL;
    void *mapped = sbrk((intptr_t)(aligned_bytes + padding));
    if (mapped == (void *)-1) return NULL;
    uintptr_t start = (uintptr_t)mapped & WROS_D_ADDR_MASK;
    /* A positive WASIp1 sbrk exposes newly grown Wasm pages. Both the data
     * and their shadow start at zero before any pointer to them escapes. */
    return (void *)((start + WROS_D_PAGE_SIZE - 1) & ~(uintptr_t)(WROS_D_PAGE_SIZE - 1));
}

/* Unmap a GC pool arena and clear all sub-allocation shadow tags back to 0. */
__attribute__((visibility("hidden")))
int __wros_d_pool_unmap(void *base, size_t nbytes) {
    if (!base || nbytes == 0) return 0;
    size_t aligned_bytes = pool_span(nbytes, (size_t)sysconf(_SC_PAGESIZE));
    if (!aligned_bytes) return -1;
    void *untagged = (void *)((uintptr_t)base & WROS_D_ADDR_MASK);
    if (__builtin_wasm_memtag_status(0) != 0)
        untagged = __builtin_wasm_memtag_untagstore(0, untagged, aligned_bytes);
    /* The retired pages have tag zero and remain owned by the collector.
     * Store the link in the first page so returning a pool never allocates. */
    WrosDPoolNode *node = untagged;
    node->size = aligned_bytes;
    node->next = g_free_pools;
    g_free_pools = node;
    return 0;
}

/* Assign a nonzero logical tag distinct from the immediate pool neighbors. */
__attribute__((visibility("hidden")))
void *__wros_d_gc_tag_alloc(void *p, size_t size, const void *pool_base, const void *pool_top) {
    void *raw = (void *)((uintptr_t)p & WROS_D_ADDR_MASK);
    if (!raw || size == 0 || __builtin_wasm_memtag_status(0) == 0) return raw;
    uintptr_t raw_addr = (uintptr_t)raw;
    uintptr_t base_addr = (uintptr_t)pool_base & WROS_D_ADDR_MASK;
    uintptr_t top_addr = (uintptr_t)pool_top & WROS_D_ADDR_MASK;

    unsigned forbidden = 1U; /* bit 0: never issue tag 0 for live GC objects */
    if (raw_addr > base_addr) {
        void *left = __builtin_wasm_memtag_load(0, (void *)(raw_addr - 16U));
        forbidden |= 1U << (__builtin_wasm_memtag_extract(0, left) & 0xfU);
    }
    if (raw_addr + size < top_addr) {
        void *right = __builtin_wasm_memtag_load(0, (void *)(raw_addr + size));
        forbidden |= 1U << (__builtin_wasm_memtag_extract(0, right) & 0xfU);
    }

    void *rnd = __builtin_wasm_memtag_random(0, raw);
    unsigned chosen = (unsigned)(__builtin_wasm_memtag_extract(0, rnd) & 0xfU);
    if (chosen == 0U) chosen = 1U;
    /* At most two nonzero colors are reserved by the immediate neighbors. */
    while (forbidden & (1U << chosen))
        chosen = chosen == 15U ? 1U : chosen + 1U;
    void *tagged = __builtin_wasm_memtag_insert(0, raw, (uintptr_t)chosen);
    __builtin_wasm_memtag_store(0, tagged, size);
    return tagged;
}

/* Stamp an existing object's tag onto newly extended trailing pages. */
__attribute__((visibility("hidden")))
void __wros_d_gc_extend_tag(void *tagged_base, size_t old_size, size_t add_size) {
    if (!tagged_base || add_size == 0 || __builtin_wasm_memtag_status(0) == 0) return;
    uintptr_t tag = __builtin_wasm_memtag_extract(0, tagged_base) & 0xfU;
    uintptr_t raw_tail = ((uintptr_t)tagged_base & WROS_D_ADDR_MASK) + old_size;
    void *tagged_tail = __builtin_wasm_memtag_insert(0, (void *)raw_tail, tag);
    __builtin_wasm_memtag_store(0, tagged_tail, add_size);
}

/* Reset freed cell shadow tags to 0 so UAF traps immediately and freelist writes use tag 0. */
__attribute__((visibility("hidden")))
void __wros_d_gc_untag_free(void *p, size_t size) {
    if (!p || size == 0 || __builtin_wasm_memtag_status(0) == 0) return;
    void *raw = (void *)((uintptr_t)p & WROS_D_ADDR_MASK);
    (void)__builtin_wasm_memtag_untagstore(0, raw, size);
}
