#include "fixtures.h"

/* The caller keeps the C owner alive while the C++ callback handles its
   exception. The exception is caught before control returns to this C frame. */
void with_c_frame(void (*callback)(unsigned), unsigned round) {
    unsigned char alive[32] ALIGNED;
    fill_block(alive, sizeof alive, 61);
    uintptr_t address = base(alive);
    unsigned logical = tag(alive);
    callback(round);
    check(alive[0] == 61 && alive[31] == 61 && shadow_tag(address) == logical);
}
