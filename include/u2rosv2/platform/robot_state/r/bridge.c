#include <Rinternals.h>
#include <R_ext/Rdynload.h>
#include "../../../../../platform/robot_state/projection.h"

static uint32_t word(SEXP arg) {
    if (XLENGTH(arg) != 1 || (!isInteger(arg) && !isReal(arg))) error("expected a number");
    double v = asReal(arg);
    if (!R_FINITE(v) || v < 0 || v > UINT32_MAX || (double)(uint32_t)v != v)
        error("expected an unsigned 32-bit integer");
    return (uint32_t)v;
}
static SEXP read_state(SEXP raw, SEXP profile, SEXP field, SEXP index, SEXP octet) {
    if (TYPEOF(raw) != RAWSXP || XLENGTH(raw) > 15380) error("expected raw observation bytes");
    double result = wros_state_read(RAW(raw), (uint32_t)XLENGTH(raw), word(profile),
                                    word(field), word(index), word(octet));
    return ScalarReal(R_FINITE(result) ? result : NA_REAL);
}
void R_init_wrosstate(DllInfo *info) {
    static const R_CallMethodDef api[] = {{"read_state", (DL_FUNC)&read_state, 5}, {NULL, NULL, 0}};
    R_registerRoutines(info, NULL, api, NULL, NULL);
    R_useDynamicSymbols(info, FALSE);
}
