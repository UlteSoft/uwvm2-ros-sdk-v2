/* QuickJS interpreter support for the same scalar API as a linked Wasm guest. */
#pragma once
#include "../../../../../platform/robot_state/session.h"

static const struct {
    const char *name;
    int arity;
} state_methods[] = {
    {"wros_guest_connect", 2}, {"wros_guest_poll", 0}, {"wros_guest_disconnect", 0},
    {"wros_guest_size", 0}, {"wros_guest_byte", 1}, {"wros_guest_read", 3},
};

static JSValue invoke_state(JSContext *ctx, JSValueConst self, int argc, JSValueConst *argv, int op) {
    (void)self;
    uint32_t input[3] = {0};
    if ((unsigned)op >= sizeof(state_methods) / sizeof(*state_methods) || argc != state_methods[op].arity)
        return JS_ThrowTypeError(ctx, "invalid robot state call");
    for (int i = 0; i < argc; ++i) {
        double value;
        if (!JS_IsNumber(argv[i]) || JS_ToFloat64(ctx, &value, argv[i]) < 0 ||
            !(value >= 0 && value <= UINT32_MAX) || (uint32_t)value != value)
            return JS_ThrowRangeError(ctx, "expected uint32");
        input[i] = (uint32_t)value;
    }
    switch (op) {
        case 0: return JS_NewInt32(ctx, wros_guest_connect(input[0], input[1]));
        case 1: return JS_NewInt32(ctx, wros_guest_poll());
        case 2: return JS_NewInt32(ctx, wros_guest_disconnect());
        case 3: return JS_NewInt32(ctx, wros_guest_size());
        case 4: return JS_NewInt32(ctx, wros_guest_byte(input[0]));
        default: return JS_NewFloat64(ctx, wros_guest_read(input[0], input[1], input[2]));
    }
}
