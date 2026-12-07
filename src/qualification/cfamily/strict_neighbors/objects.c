#include <stddef.h>
#include "fixtures.h"
#include <unistd.h>

unsigned char a[16] ALIGNED = {1}, b[16] ALIGNED = {2}, c[16] ALIGNED = {3};
unsigned char d[16] ALIGNED = {4}, e[16] ALIGNED = {5}, f[16] ALIGNED = {6};

void emit(uint64_t event, uint64_t a, uint64_t b, uint64_t c, uint64_t d, uint64_t e) {
    const uint64_t words[] = {event, a, b, c, d, e};
    check(write(1, words, sizeof words) == (ssize_t)sizeof words);
}

void fill_block(unsigned char *p, size_t size, unsigned char value) {
    check(tag(p) && (base(p) & 15) == 0);
    for (size_t i = 0; i < size; ++i) {
        if (i % 16 == 0)
            check(shadow_tag(base(p + i)) == tag(p));
        p[i] = value;
    }
}

struct packet bounce(struct packet input) {
    /* Preserve the whole by-value object representation across a real store
       and reload, including both interior pointers and their metadata. */
    volatile unsigned char bytes[sizeof input];
    struct packet result;
    for (size_t i = 0; i < sizeof input; ++i)
        bytes[i] = ((const unsigned char *)&input)[i];
    for (size_t i = 0; i < sizeof result; ++i)
        ((unsigned char *)&result)[i] = bytes[i];
    return result;
}

/* The public allocation_lifecycle fixture calls these across translation units. */
uint32_t read_word(const unsigned char *p) {
    uint32_t result;
    __builtin_memcpy(&result, p, sizeof result);
    return result;
}
void write_word(unsigned char *p, uint32_t value) {
    __builtin_memcpy(p, &value, sizeof value);
}
void observe(unsigned mode, unsigned delta, uintptr_t address, unsigned logical, unsigned first, unsigned last) {
    check(delta == 0);
    emit(4, mode, address, logical, first, last);
}
void completed(uint32_t result) { check(result == 0); }
