#include <stdint.h>

#define IMPORT(module, field) __attribute__((import_module(module), import_name(field)))
#define CHECK(x) do { if (!(x)) __builtin_trap(); } while (0)
#if LEFT_BITS == 32
typedef uint32_t left_word;
#else
typedef uint64_t left_word;
#endif
#if RIGHT_BITS == 32
typedef uint32_t right_word;
#else
typedef uint64_t right_word;
#endif

IMPORT("app.left", "write_views") void left_write(uint32_t, uint32_t);
IMPORT("app.right", "write_views") void right_write(uint32_t, uint32_t);
IMPORT("app.left", "read_views") int left_read(uint32_t, uint32_t);
IMPORT("app.right", "read_views") int right_read(uint32_t, uint32_t);
IMPORT("app.left", "advance") uint64_t left_advance(uint64_t, uint32_t);
IMPORT("app.right", "pointer_rules") int right_rules(uint64_t);
IMPORT("app.left", "pages") uint64_t left_pages(void);
IMPORT("app.right", "pages") uint64_t right_pages(void);
IMPORT("app.left", "grow_small") uint32_t left_grow_small(void);
IMPORT("app.right", "grow_wide") uint64_t right_grow_wide(void);
IMPORT("app.left", "native_pointer") left_word left_pointer(uint32_t);
IMPORT("app.right", "native_pointer") right_word right_pointer(uint32_t);
IMPORT("app.left", "native_read") uint32_t left_native(left_word);
IMPORT("app.right", "native_read") uint32_t right_native(right_word);
IMPORT("app.right", "convert") uint32_t convert(uint64_t, unsigned);

__attribute__((export_name("_start"))) void exchange(void) {
    const uint64_t raw = UINT64_C(0x5a1c000000000080);
    uint64_t advanced = left_advance(raw, 4);
    CHECK(advanced == raw + 4 && right_rules(advanced));
    CHECK(convert(128, 0) == 128 && convert(128, 1) == 128);
    left_write(128, 71);
    CHECK(right_read(128, 71));
    right_write(128, 83);
    CHECK(left_read(128, 83));
    CHECK(left_pages() == UINT64_C(0x01010101) && right_pages() == left_pages());
    CHECK(left_grow_small() == 1 && right_pages() == UINT64_C(0x01010102));
    CHECK(right_grow_wide() == 1 && left_pages() == UINT64_C(0x01010202));
    CHECK(left_grow_small() == UINT32_MAX && right_grow_wide() == UINT64_MAX);
    left_word p = left_pointer(153);
    right_word q = right_pointer(149);
#if SAME_PRIMARY
    CHECK(p == q && right_native(p) == 149 && left_native(q) == 149);
#else
    CHECK(left_native(p) == 153 && right_native(q) == 149);
#endif
}

/* Only the conversion under test can trap on these two entry paths. */
__attribute__((export_name("reject_metadata"))) void reject_metadata(void) {
    (void)convert(UINT64_C(0x1000000000080), 1);
}
__attribute__((export_name("reject_narrow"))) void reject_narrow(void) {
    (void)convert(UINT64_C(0x100000080), 0);
}
