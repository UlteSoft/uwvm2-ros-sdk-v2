#include "EXTERN.h"
#include "perl.h"
#include "XSUB.h"
#include "../../../../../platform/robot_state/session.h"
static uint32_t word(pTHX_ SV *arg) {
    if (!looks_like_number(arg)) croak("expected uint32");
    NV n = SvNV(arg);
    if (!(n >= 0 && n <= UINT32_MAX) || (NV)(uint32_t)n != n) croak("expected uint32");
    return (uint32_t)n;
}
static XS(xs_connect) {
    dXSARGS;
    if (items != 2) croak("wrong argument count");
    XSRETURN_IV(wros_guest_connect(word(aTHX_ ST(0)), word(aTHX_ ST(1))));
}
static XS(xs_poll) {
    dXSARGS;
    if (items != 0) croak("wrong argument count");
    XSRETURN_IV(wros_guest_poll());
}
static XS(xs_disconnect) {
    dXSARGS;
    if (items != 0) croak("wrong argument count");
    XSRETURN_IV(wros_guest_disconnect());
}
static XS(xs_size) {
    dXSARGS;
    if (items != 0) croak("wrong argument count");
    XSRETURN_IV(wros_guest_size());
}
static XS(xs_byte) {
    dXSARGS;
    if (items != 1) croak("wrong argument count");
    XSRETURN_IV(wros_guest_byte(word(aTHX_ ST(0))));
}
static XS(xs_read) {
    dXSARGS;
    if (items != 3) croak("wrong argument count");
    XSRETURN_NV(wros_guest_read(word(aTHX_ ST(0)), word(aTHX_ ST(1)), word(aTHX_ ST(2))));
}
XS(boot_WrosGuest) {
    dXSARGS;
    (void)items;
    newXS("WrosGuest::connect", xs_connect, __FILE__);
    newXS("WrosGuest::poll", xs_poll, __FILE__);
    newXS("WrosGuest::disconnect", xs_disconnect, __FILE__);
    newXS("WrosGuest::size", xs_size, __FILE__);
    newXS("WrosGuest::byte_at", xs_byte, __FILE__);
    newXS("WrosGuest::read", xs_read, __FILE__);
    XSRETURN_YES;
}
