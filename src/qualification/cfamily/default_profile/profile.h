#include <stdint.h>
#include <stdio.h>

#if !defined(__wasm64__) || defined(__wasm_atomics__) || !__has_feature(memtag_stack) || !__has_feature(memtag_globals)
#error Expected single-threaded wasm64 with compiler-generated stack and global tags
#endif
#if defined(EXPECT_WASM_EH) != defined(__wasm_exception_handling__)
#error Unexpected Wasm exception mode
#endif
#if (defined(__cplusplus) && !defined(__OBJC__)) != defined(__HERBCEPTIONS__)
#error Only the C++ frontend enables Herbceptions by default
#endif

static volatile unsigned char input = 41;

__attribute__((noinline)) static int check_buffer(unsigned char *buffer) {
    unsigned logical = __builtin_wasm_memtag_extract(0, buffer);
    void *last = __builtin_wasm_memtag_load(0, buffer + 31);
    return sizeof(void *) == 8 && __builtin_wasm_memtag_tagbits(0) == 4 &&
        logical != 0 && __builtin_wasm_memtag_extract(0, last) == logical &&
        buffer[0] == 41 && buffer[31] == 42;
}

static int report(unsigned result) {
    unsigned char buffer[32] __attribute__((aligned(16)));
    buffer[0] = input;
    buffer[31] = (unsigned char)result;
    if (!check_buffer(buffer))
        return 1;
    puts("profile-ok");
    return 0;
}
