#include <mruby.h>
#include <mruby/class.h>
#include "../../../../../platform/robot_state/session.h"
_Static_assert(sizeof(mrb_float) >= sizeof(double), "robot_state requires double-precision mruby");
static uint32_t word(mrb_state *mrb, mrb_float n) {
    if (!(n >= 0 && n <= UINT32_MAX) || (uint32_t)n != n) mrb_raise(mrb, E_RANGE_ERROR, "expected uint32");
    return (uint32_t)n;
}
static mrb_value guest_connect(mrb_state *mrb, mrb_value self) {
    (void)self;
    mrb_float profile, frame_bytes;
    mrb_get_args(mrb, "ff", &profile, &frame_bytes);
    return mrb_int_value(mrb, wros_guest_connect(word(mrb, profile), word(mrb, frame_bytes)));
}
static mrb_value guest_poll(mrb_state *mrb, mrb_value self) {
    (void)self;
    return mrb_int_value(mrb, wros_guest_poll());
}
static mrb_value guest_disconnect(mrb_state *mrb, mrb_value self) {
    (void)self;
    return mrb_int_value(mrb, wros_guest_disconnect());
}
static mrb_value guest_size(mrb_state *mrb, mrb_value self) {
    (void)self;
    return mrb_int_value(mrb, wros_guest_size());
}
static mrb_value guest_byte(mrb_state *mrb, mrb_value self) {
    (void)self;
    mrb_float index;
    mrb_get_args(mrb, "f", &index);
    return mrb_int_value(mrb, wros_guest_byte(word(mrb, index)));
}
static mrb_value guest_read(mrb_state *mrb, mrb_value self) {
    (void)self;
    mrb_float field, index, octet;
    mrb_get_args(mrb, "fff", &field, &index, &octet);
    return mrb_float_value(mrb, wros_guest_read(word(mrb, field), word(mrb, index), word(mrb, octet)));
}
void wros_guest_init(mrb_state *mrb) {
    struct RClass *mod = mrb_define_module(mrb, "WrosGuest");
    mrb_define_module_function(mrb, mod, "connect", guest_connect, MRB_ARGS_REQ(2));
    mrb_define_module_function(mrb, mod, "poll", guest_poll, MRB_ARGS_REQ(0));
    mrb_define_module_function(mrb, mod, "disconnect", guest_disconnect, MRB_ARGS_REQ(0));
    mrb_define_module_function(mrb, mod, "size", guest_size, MRB_ARGS_REQ(0));
    mrb_define_module_function(mrb, mod, "byte_at", guest_byte, MRB_ARGS_REQ(1));
    mrb_define_module_function(mrb, mod, "read", guest_read, MRB_ARGS_REQ(3));
}
