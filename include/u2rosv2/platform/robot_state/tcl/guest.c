#include <tcl.h>
#include "../../../../../platform/robot_state/session.h"
static int command(ClientData data, Tcl_Interp *interp, int objc, Tcl_Obj *const objv[]) {
    static const int arity[] = {2, 0, 0, 0, 1, 3};
    unsigned op = (unsigned)(uintptr_t)data;
    if (op >= sizeof(arity)/sizeof(arity[0]) || objc != arity[op]+1) {
        Tcl_SetObjResult(interp,Tcl_NewStringObj("invalid guest arguments",-1));
        return TCL_ERROR;
    }
    uint32_t x[3];
    for (int i = 1; i < objc; ++i) {
        Tcl_WideInt n;
        if (Tcl_GetWideIntFromObj(interp,objv[i],&n) != TCL_OK || n < 0 || n > UINT32_MAX) {
            Tcl_SetObjResult(interp,Tcl_NewStringObj("expected uint32",-1));
            return TCL_ERROR;
        }
        x[i-1] = (uint32_t)n;
    }
    switch (op) {
    case 0: Tcl_SetObjResult(interp, Tcl_NewIntObj(wros_guest_connect(x[0], x[1]))); break;
    case 1: Tcl_SetObjResult(interp, Tcl_NewIntObj(wros_guest_poll())); break;
    case 2: Tcl_SetObjResult(interp, Tcl_NewIntObj(wros_guest_disconnect())); break;
    case 3: Tcl_SetObjResult(interp, Tcl_NewIntObj(wros_guest_size())); break;
    case 4: Tcl_SetObjResult(interp, Tcl_NewIntObj(wros_guest_byte(x[0]))); break;
    case 5: Tcl_SetObjResult(interp, Tcl_NewDoubleObj(wros_guest_read(x[0], x[1], x[2]))); break;
    }
    return TCL_OK;
}
int Wrosguest_Init(Tcl_Interp *interp) {
    if (!Tcl_CreateObjCommand(interp, "::wros_guest::connect", command, (ClientData)(uintptr_t)0, NULL)) return TCL_ERROR;
    if (!Tcl_CreateObjCommand(interp, "::wros_guest::poll", command, (ClientData)(uintptr_t)1, NULL)) return TCL_ERROR;
    if (!Tcl_CreateObjCommand(interp, "::wros_guest::disconnect", command, (ClientData)(uintptr_t)2, NULL)) return TCL_ERROR;
    if (!Tcl_CreateObjCommand(interp, "::wros_guest::size", command, (ClientData)(uintptr_t)3, NULL)) return TCL_ERROR;
    if (!Tcl_CreateObjCommand(interp, "::wros_guest::byte_at", command, (ClientData)(uintptr_t)4, NULL)) return TCL_ERROR;
    if (!Tcl_CreateObjCommand(interp, "::wros_guest::read", command, (ClientData)(uintptr_t)5, NULL)) return TCL_ERROR;
    return Tcl_PkgProvide(interp, "wrosguest", "1.0");
}
