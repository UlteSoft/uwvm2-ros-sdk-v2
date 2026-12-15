#include <tcl.h>
#include "../../../../../platform/robot_state/projection.h"

static int read_state(ClientData data, Tcl_Interp *interp, int argc, Tcl_Obj *const argv[]) {
    (void)data;
    if (argc != 6) {
        Tcl_WrongNumArgs(interp, 1, argv, "body profile field index octet");
        return TCL_ERROR;
    }
    uint32_t words[4];
    for (int i = 0; i < 4; ++i) {
        Tcl_WideInt tmp;
        if (Tcl_GetWideIntFromObj(interp, argv[2 + i], &tmp) != TCL_OK) return TCL_ERROR;
        if (tmp < 0 || (uint64_t)tmp > UINT32_MAX) {
            Tcl_SetObjResult(interp, Tcl_NewStringObj("expected a 32-bit unsigned value", -1));
            return TCL_ERROR;
        }
        words[i] = (uint32_t)tmp;
    }
    int n;
    const uint8_t *p = Tcl_GetByteArrayFromObj(argv[1], &n);
    double value = wros_state_read(p, (uint32_t)n, words[0], words[1], words[2], words[3]);
    if (value != value) {
        Tcl_SetObjResult(interp, Tcl_NewStringObj("invalid observation or absent field", -1));
        return TCL_ERROR;
    }
    Tcl_SetObjResult(interp, Tcl_NewDoubleObj(value));
    return TCL_OK;
}
int Wrosstate_Init(Tcl_Interp *interp) {
    if (!Tcl_CreateObjCommand(interp, "::wros_state_project", read_state, NULL, NULL)) return TCL_ERROR;
    return Tcl_PkgProvide(interp, "wrosstate", "1.0");
}
