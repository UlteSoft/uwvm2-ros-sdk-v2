#include <stdint.h>

extern uint32_t wros_main(void);

#ifdef WROS_D_WASI_CRT
int main(void)
{
    if (wros_main() != 0) __builtin_trap();
    return 0;
}
#else
void _start(void)
{
    if (wros_main() != 0) __builtin_trap();
}
#endif
