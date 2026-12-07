#if defined(__wasm_atomics__)
static _Thread_local void *pending;
#else
static void *pending;
#endif

void wrlua_raise(void *frame) { pending = frame; }

void wrlua_catch(void *frame) {
    if (pending == frame) pending = 0;
}

int wrlua_unwinding(void) { return pending != 0; }
