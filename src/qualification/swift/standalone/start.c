#include <limits.h>
#include <stdint.h>

extern uint32_t swift_read_word(const uint32_t *, int32_t);
static uint32_t word = UINT32_C(0x75a1071d);

/** Check the pointer width and loads in a command that owns its memory. */
void _start(void)
{
    uintptr_t address = (uintptr_t)&word;
    const int32_t width = CHAR_BIT * sizeof(address);
#if WROS_PROBE_ADM_HIGH_BIT
    address |= (uintptr_t)1 << (width - 1);
#endif
    if (swift_read_word((const uint32_t *)address, width) != UINT32_C(0x75a1071d)) {
        __builtin_trap();
    }
}
