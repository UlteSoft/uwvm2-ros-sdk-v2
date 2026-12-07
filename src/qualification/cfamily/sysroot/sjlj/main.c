#include <setjmp.h>
#include <stdint.h>
#include <stdlib.h>

static jmp_buf target;
static uintptr_t issued[4];

void remember(unsigned slot, int *value)
{
    issued[slot] = (uintptr_t)value;
}

static int generation_is_live(unsigned slot)
{
#if __has_feature(memtag_stack)
    void *p = (void *)issued[slot];
    unsigned tag = __builtin_wasm_memtag_extract(0, p);
    return tag && tag == __builtin_wasm_memtag_extract(0, __builtin_wasm_memtag_load(0, p));
#else
    (void)slot;
    return 1;
#endif
}

extern int nested_save(int (*callback)(void));

static int jump_zero(void)
{
    longjmp(target, 0);
}

static int compare(const void *left, const void *right)
{
    (void)left;
    (void)right;
    longjmp(target, 37);
}

static int resume(int normal)
{
    int outer = 19;
    remember(0, &outer);
    switch (setjmp(target)) {
    case 0: {
        if (normal)
            return outer == 19 && generation_is_live(0);
        int inner = 23;
        remember(1, &inner);
        return nested_save(jump_zero) + inner;
    }
    case 1:
        if (outer != 19 || !generation_is_live(0))
            return 0;
#if __has_feature(memtag_stack)
        if (generation_is_live(1) || generation_is_live(2) || generation_is_live(3))
            return 0;
#endif
        return 1;
    default:
        return 0;
    }
}

static int runtime_callback(void)
{
    int items[] = {3, 1, 2};
    switch (setjmp(target)) {
    case 0:
        qsort(items, 3, sizeof(items[0]), compare);
        return 0;
    case 37:
        return 1;
    default:
        return 0;
    }
}

static int reenter_scope(void)
{
    {
        int local;
        switch (setjmp(target)) {
        case 0:
            local = 1;
            remember(1, &local);
            break;
        case 9:
            local = 9;
            remember(0, &local);
            return local == 9 && generation_is_live(0);
        default:
            return 0;
        }
    }
#if __has_feature(memtag_stack)
    // The old binding is dead now. A later activation may reuse its tag.
    if (generation_is_live(1))
        return 0;
#endif
    longjmp(target, 9);
}

int main(void)
{
    for (int i = 0; i < 16; ++i)
        if (!resume(1) || !resume(0) || !runtime_callback() || !reenter_scope())
            return 1;
    return 0;
}
