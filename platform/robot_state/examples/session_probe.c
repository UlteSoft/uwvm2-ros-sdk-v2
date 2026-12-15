/* A single read, using only the scalar Guest ABI. The approved profile
   and wire reservation must be supplied by the deployment build. */
#include "../session.h"
#include "../projection.h"
#include "../projection_profiles.h"
#ifndef WROS_SITE_FRAME_BYTES
#error "Set WROS_SITE_FRAME_BYTES to the frame reservation of the site"
#endif

__attribute__((export_name("_start"))) void start(void) {
    int status;
    do {
        status = wros_guest_connect(WROS_SITE_PROFILE, WROS_SITE_FRAME_BYTES);
    } while (status == 11);
    if (status) __builtin_trap();
    do {
        status = wros_guest_poll();
    } while (status == 11);
    if (status || !wros_guest_size() || wros_guest_byte(0) != 'W' ||
        wros_guest_read(WROS_KIND, 0, 0) != wros_profile_kind(WROS_SITE_PROFILE)) __builtin_trap();
    do {
        status = wros_guest_disconnect();
    } while (status == 11);
    if (status || wros_guest_size()) __builtin_trap();
}
