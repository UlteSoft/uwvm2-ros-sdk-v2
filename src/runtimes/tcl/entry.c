/** @file entry.c
 * @brief Start the upstream Tcl shell with its bundled library and project volume. */
#include <tcl.h>
#include <stdio.h>
#include <stdlib.h>

#ifdef WROS_ROBOT_STATE
#include "../../../platform/robot_state/projection.c"
#include "../../../platform/robot_state/session.c"
#include "../../../include/u2rosv2/platform/robot_state/tcl/guest.c"
#endif
extern int wrtcl_mount(const char **entry);
#ifdef TCL_THREADS
extern int Thread_Init(Tcl_Interp *interp);
#endif

/** @brief Initialize Tcl using the script library shipped with this interpreter. */
static int initialize(Tcl_Interp *interp)
{
    if (!Tcl_SetVar(interp, "tcl_library", "wrtcl:/lib/tcl8.6", TCL_GLOBAL_ONLY) || Tcl_Init(interp) != TCL_OK) {
        fprintf(stderr, "Tcl initialization failed: %s\n", Tcl_GetStringResult(interp));
        exit(EXIT_FAILURE);
    }
#ifdef WROS_ROBOT_STATE
    if (Wrosguest_Init(interp) != TCL_OK) return TCL_ERROR;
#endif
    return TCL_OK;
}

/** @brief Execute the embedded entry with the upstream Tcl shell's argument and error semantics. */
int main(int argc, char **argv)
{
    const char *entry;
    Tcl_FindExecutable(argc > 0 ? argv[0] : "tclsh");
    Tcl_Interp *interp = Tcl_CreateInterp();
    if (wrtcl_mount(&entry) != TCL_OK) {
        fputs("invalid Tcl runtime or project volume\n", stderr);
        return EXIT_FAILURE;
    }
#ifdef TCL_THREADS
    Tcl_StaticPackage(NULL, "Thread", Thread_Init, NULL);
#endif
    if (entry) {
        Tcl_Obj *path = Tcl_NewStringObj("wrtcl:/app/", -1);
        Tcl_AppendToObj(path, entry, -1);
        Tcl_SetStartupScript(path, NULL);
    }
    Tcl_MainEx(argc, argv, initialize, interp);
    return EXIT_SUCCESS;
}
