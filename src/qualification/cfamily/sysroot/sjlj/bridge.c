#include <setjmp.h>

extern void remember(unsigned, int *);

__attribute__((noinline, nothrow))
int through_callback(int (*callback)(void))
{
    int local = 7;
    remember(3, &local);
    return callback() + local;
}

__attribute__((noinline))
int nested_save(int (*callback)(void))
{
    jmp_buf other;
    int local = 5;
    remember(2, &local);
    if (setjmp(other) == 0)
        return through_callback(callback) + local;
    return -1;
}
