#include <Rinternals.h>
#include <R_ext/Rdynload.h>
#include "../../../../../platform/robot_state/session.h"
static uint32_t word(SEXP arg) {
    if (XLENGTH(arg) != 1 || (!isInteger(arg) && !isReal(arg))) error("expected a number");
    double n = asReal(arg);
    if (!R_FINITE(n) || n < 0 || n > UINT32_MAX || (double)(uint32_t)n != n) error("expected uint32");
    return (uint32_t)n;
}
static SEXP guest_connect(SEXP profile, SEXP frame_bytes) {
    return ScalarInteger(wros_guest_connect(word(profile), word(frame_bytes)));
}
static SEXP guest_poll(void) {
    return ScalarInteger(wros_guest_poll());
}
static SEXP guest_disconnect(void) {
    return ScalarInteger(wros_guest_disconnect());
}
static SEXP guest_size(void) {
    return ScalarInteger(wros_guest_size());
}
static SEXP guest_byte(SEXP index) {
    return ScalarInteger(wros_guest_byte(word(index)));
}
static SEXP guest_read(SEXP field, SEXP index, SEXP octet) {
    return ScalarReal(wros_guest_read(word(field), word(index), word(octet)));
}
void R_init_wrosguest(DllInfo *info) {
    static const R_CallMethodDef api[] = {
        {"guest_connect", (DL_FUNC)&guest_connect, 2},
        {"guest_poll", (DL_FUNC)&guest_poll, 0},
        {"guest_disconnect", (DL_FUNC)&guest_disconnect, 0},
        {"guest_size", (DL_FUNC)&guest_size, 0},
        {"guest_byte", (DL_FUNC)&guest_byte, 1},
        {"guest_read", (DL_FUNC)&guest_read, 3},
        {NULL, NULL, 0}
    };
    R_registerRoutines(info, NULL, api, NULL, NULL);
    R_useDynamicSymbols(info, FALSE);
}
