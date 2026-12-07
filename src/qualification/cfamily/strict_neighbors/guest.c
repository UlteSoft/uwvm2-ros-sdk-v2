#include <stddef.h>
#include "fixtures.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static uintptr_t live_base;
static unsigned live_tag;

static NOINLINE void stack_frame(unsigned char value) {
    unsigned char data[32] ALIGNED;
    fill_block(data, sizeof data, value);
    check(data[0] == value && data[31] == value);
    live_base = base(data);
    live_tag = tag(data);
}

static void globals(void) {
    unsigned char *objects[] = {a, b, c, d, e, f};
    for (unsigned i = 0; i < 6; ++i) {
        unsigned char *p = objects[i];
        check(p[0] == i + 1);
        p[15] = (unsigned char)(20 + i);
        emit(2, i, base(p), tag(p), shadow_tag(base(p + 15)), p[15]);
    }
}

static void aggregate(void) {
    unsigned char first[32] ALIGNED, second[32] ALIGNED;
    fill_block(first, sizeof first, 41);
    fill_block(second, sizeof second, 72);
    struct packet original = {first + 3, sizeof first, {second + 11, 1969}};
    struct packet result = bounce(original);
    check((uintptr_t)result.left == (uintptr_t)original.left &&
          (uintptr_t)result.nested.right == (uintptr_t)original.nested.right);
    check(result.length == sizeof first && result.nested.cookie == 1969);
    check(*result.left == 41 && *result.nested.right == 72);
    *result.left += 1;
    *result.nested.right += 1;
    check(first[3] == 42 && second[11] == 73);
    emit(3, base(result.left), tag(result.left), base(result.nested.right), tag(result.nested.right),
         first[3] + second[11]);
}

static int order(const void *a, const void *b) {
    int left = *(const int *)a, right = *(const int *)b;
    return (left > right) - (left < right);
}

static void libc_case(void) {
    int numbers[8] = {7, 1, 6, 2, 5, 3, 4, 0};
    char buffer[24], *end;
    qsort(numbers, 8, sizeof numbers[0], order);
    for (int i = 0; i < 8; ++i)
        check(numbers[i] == i);
    int count = snprintf(buffer, sizeof buffer, "%d/%d", numbers[7], numbers[0]);
    unsigned long value = strtoul(buffer, &end, 10);
    check(count == 3 && value == 7 && end == buffer + 1 && strcmp(end, "/0") == 0);
    emit(5, 8, count, value, *end, end[1]);
}

int main(void) {
    check(sizeof(void *) == 8 && __builtin_wasm_memtag_status(0) &&
          __builtin_wasm_memtag_tagbits(0) == 4 && __builtin_wasm_memtag_startbit(0) == 60);
    for (unsigned i = 0; i < 32; ++i) {
        stack_frame((unsigned char)i);
        /* The previous frame is gone. Only its saved integer address is used
           to inspect shadow, before any function call can reuse that slot. */
        unsigned first = shadow_tag(live_base), last = shadow_tag(live_base + 31);
        emit(1, i, live_base, live_tag, first, last);
    }
    globals();
    aggregate();
    check_lifecycle(4);
    check_lifecycle(5);
    libc_case();
#ifdef __cplusplus
    check_new_delete(0);
#endif
    return 0;
}
