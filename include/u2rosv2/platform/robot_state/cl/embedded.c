/* The ECL bytecode interpreter has no C compiler. Register these functions
   once after cl_boot. The compiled FFI declarations remain in guest.lisp. */
#include <ecl/ecl.h>
#include "../../../../../platform/robot_state/session.h"
static cl_object guest_connect(cl_object p, cl_object n) {
    return ecl_make_int32_t(wros_guest_connect(ecl_to_uint32_t(p), ecl_to_uint32_t(n)));
}
static cl_object guest_poll(void) { return ecl_make_int32_t(wros_guest_poll()); }
static cl_object guest_disconnect(void) { return ecl_make_int32_t(wros_guest_disconnect()); }
static cl_object guest_size(void) { return ecl_make_int32_t(wros_guest_size()); }
static cl_object guest_byte(cl_object i) { return ecl_make_int32_t(wros_guest_byte(ecl_to_uint32_t(i))); }
static cl_object guest_read(cl_object f, cl_object i, cl_object b) {
    return ecl_make_double_float(wros_guest_read(ecl_to_uint32_t(f), ecl_to_uint32_t(i), ecl_to_uint32_t(b)));
}
void wros_ecl_register_session(void) {
    cl_eval(ecl_read_from_cstring("(defpackage :wros-guest (:use :cl) (:shadow :read)"
                                  " (:export :connect :poll :disconnect :size :byte-at :read))"));
#define REGISTER(symbol, fn, arity) ecl_def_c_function(ecl_read_from_cstring("WROS-GUEST:" symbol), (cl_objectfn_fixed)fn, arity)
    REGISTER("CONNECT", guest_connect, 2);
    REGISTER("POLL", guest_poll, 0);
    REGISTER("DISCONNECT", guest_disconnect, 0);
    REGISTER("SIZE", guest_size, 0);
    REGISTER("BYTE-AT", guest_byte, 1);
    REGISTER("READ", guest_read, 3);
#undef REGISTER
}
