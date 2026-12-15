/* Test-only transport for the WABT wasm2c translation of session.wasm.
   It has no device access. Use one instance per process. */
#include "generated.h"
#include "../../../platform/robot_state/session.h"
#include <assert.h>
#include <string.h>
#include <stdlib.h>
#define COMMON w2c_uwvm__ros__v2
#define STATE w2c_uwvm__ros__v20x2Eplatform__extension0x2Erobot__state0x2Ev1
#define ARGS u64 key, u32 mem, u64 in, u64 n, u64 out, u64 cap, u64 used
#define CHECK() assert(key == 42 && !mem && cap >= 128)
static w2c_session guest;
static int started, attached;
#ifdef WROS_SESSION_FIXTURE_MAIN
static int pause_connect, pause_submit, pause_take, pause_close, wrong_page, invalid_record;
static unsigned submissions, opens;
#define RESUME_ONCE(flag) do { if (flag) { (flag) = 0; return 11; } } while (0)
#else
#define RESUME_ONCE(flag) ((void)0)
#endif
static u64 request[6];
static const unsigned char packet[] = {
    0,87,82,74,49,251,79,136,237,253,255,255,255,8,0,0,0,1,0,5,0,4,0,0,0,
    98,97,115,101,1,113,0,0,0,0,0,0,4,64,0,0,0,0,0,0,244,191
};
static unsigned char *ptr(u64 pos, u64 len) {
    wasm_rt_memory_t *m = w2c_session_memory(&guest);
    assert(pos <= m->size && len <= m->size - pos);
    return m->data + pos;
}
static void store(u64 dst, u64 value) { memcpy(ptr(dst, 8), &value, 8); }
u32 w2c_uwvm__ros__v20x2Eplatform__extension0x2Erobot__state0x2Ev1_profile(struct STATE *s) { return 3985133563u; }
u32 w2c_uwvm__ros__v20x2Eplatform__extension0x2Erobot__state0x2Ev1_version(struct STATE *s) { return 65536; }
u32 w2c_uwvm__ros__v2_capability0x2Eopen(struct COMMON *s, u32 mem, u64 in, u64 n, u64 out) {
    assert(!mem && n == 11 && !memcmp(ptr(in,n),"joint-state",11));
#ifdef WROS_SESSION_FIXTURE_MAIN
    ++opens;
#endif
    store(out,42);
    return 0;
}
u32 w2c_uwvm__ros__v2_driver0x2Econnect(struct COMMON *s, ARGS) {
    CHECK();
    assert(!n && !attached);
    RESUME_ONCE(pause_connect);
    attached = 1;
    store(used,0);
    return 0;
}
u32 w2c_uwvm__ros__v2_driver0x2Edisconnect(struct COMMON *s, ARGS) {
    CHECK();
    assert(!n && attached);
    RESUME_ONCE(pause_close);
    attached = 0;
    store(used,0);
    return 0;
}
u32 w2c_uwvm__ros__v20x2Eplatform__extension0x2Erobot__state0x2Ev1_feedback0x2Esubmit(struct STATE *s, ARGS) {
    CHECK();
    assert(attached && (n == 24 || n == 48));
    RESUME_ONCE(pause_submit);
#ifdef WROS_SESSION_FIXTURE_MAIN
    ++submissions;
#endif
    memcpy(request,ptr(in,n),n);
    assert(request[0] && request[1] == INT64_MAX && request[2] == n-24);
    store(used,0);
    return 0;
}
u32 w2c_uwvm__ros__v20x2Eplatform__extension0x2Erobot__state0x2Ev1_feedback0x2Etake(struct STATE *s, ARGS) {
    CHECK();
    assert(attached && n == 8 && !memcmp(ptr(in,n),request,8));
    RESUME_ONCE(pause_take);
    u32 off = request[2] ? (u32)request[5] : 0;
    assert(off < sizeof(packet));
    u32 len = sizeof(packet)-off;
    if (request[2]) {
        assert(request[4] && request[3] == (off ? 0x301504741ULL : 0x201504741ULL));
        if (len > 32) len = 32;
        store(out+16,0x0501504741ULL);
        store(out+24,request[4]);
        store(out+32,((u64)sizeof(packet)<<32) | off);
    }
    store(out,0);
    store(out+8,len+request[2]);
    memcpy(ptr(out+16+request[2],len),packet+off,len);
#ifdef WROS_SESSION_FIXTURE_MAIN
    if (wrong_page && request[2]) store(out+24,request[4]+1);
    if (invalid_record && !off) *ptr(out+17+request[2],1) = 0;
#endif
    store(used,16+request[2]+len);
    return 0;
}
int32_t wros_guest_connect(uint32_t p,uint32_t n) {
    if (!started) {
        wasm_rt_init();
        wasm2c_session_instantiate(&guest,NULL,NULL);
        started = 1;
    }
    return w2c_session_wros_guest_connect(&guest,p,n);
}
int32_t wros_guest_poll(void) { return started ? w2c_session_wros_guest_poll(&guest) : 22; }
int32_t wros_guest_disconnect(void) { return started ? w2c_session_wros_guest_disconnect(&guest) : 0; }
int32_t wros_guest_size(void) { return started ? w2c_session_wros_guest_size(&guest) : 0; }
int32_t wros_guest_byte(uint32_t i) { return started ? (int32_t)w2c_session_wros_guest_byte(&guest,i) : -1; }
double wros_guest_read(uint32_t f,uint32_t i,uint32_t j) {
    return started ? w2c_session_wros_guest_read(&guest,f,i,j) : __builtin_nan("");
}

#ifdef WROS_SESSION_FIXTURE_MAIN
#ifdef NDEBUG
#error The lifecycle test requires assertions.
#endif
#include <math.h>
#include <stdio.h>

static void no_frame(void) {
    assert(wros_guest_size() == 0);
    assert(wros_guest_byte(0) == -1);
    assert(isnan(wros_guest_read(2,0,0)));
}

int main(void) {
    const uint32_t profile = 3985133563u;
    assert(wros_guest_poll() == 22 && !wros_guest_disconnect());
    assert(wros_guest_connect(0,128) == 22 && !opens);
    assert(wros_guest_connect(profile,UINT32_MAX) == 22 && !opens);
    pause_connect = 1;
    assert(wros_guest_connect(profile,128) == 11 && opens == 1);
    assert(wros_guest_poll() == 22 && wros_guest_connect(profile,127) == 22);
    assert(!wros_guest_connect(profile,128) && opens == 1);
    assert(wros_guest_connect(profile,128) == 22);
    pause_submit = pause_take = 1;
    assert(wros_guest_poll() == 11 && !submissions);
    assert(wros_guest_poll() == 11 && submissions == 1);
    assert(wros_guest_poll() == 11 && submissions == 1);
    no_frame();
    assert(!wros_guest_poll() && submissions == 2);
    assert(wros_guest_size() == (int32_t)sizeof(packet)-1);
    assert(wros_guest_byte(0) == 'W' && wros_guest_byte(sizeof(packet)-1) == -1);
    assert(wros_guest_byte(UINT32_MAX) == -1);
    assert(wros_guest_read(2,0,0) == 2.5);
    assert(wros_guest_poll() == 11);
    no_frame();
    assert(!wros_guest_poll() && submissions == 4);
    pause_close = 1;
    assert(wros_guest_disconnect() == 11);
    no_frame();
    assert(wros_guest_poll() == 22 && !wros_guest_disconnect() && !wros_guest_disconnect());
    assert(!attached);

    assert(!wros_guest_connect(profile,0));
    assert(!wros_guest_poll() && wros_guest_read(2,0,0) == 2.5);
    invalid_record = 1;
    assert(wros_guest_poll() == 22);
    no_frame();
    assert(wros_guest_poll() == 22 && !wros_guest_disconnect());
    invalid_record = 0;

    assert(!wros_guest_connect(profile,sizeof(packet)-1));
    assert(wros_guest_poll() == 22);
    no_frame();
    assert(!wros_guest_disconnect());
    wrong_page = 1;
    assert(!wros_guest_connect(profile,128));
    assert(wros_guest_poll() == 22);
    no_frame();
    assert(!wros_guest_disconnect());
    wrong_page = 0;

    assert(!wros_guest_connect(profile,sizeof(packet)));
    assert(wros_guest_poll() == 11 && !wros_guest_disconnect());
    no_frame();
    assert(!wros_guest_connect(profile,sizeof(packet)));
    assert(wros_guest_poll() == 11 && !wros_guest_poll());
    assert(!wros_guest_disconnect() && !attached && opens == 6);
    puts("Guest lifecycle PASS");
    return 0;
}
#endif
