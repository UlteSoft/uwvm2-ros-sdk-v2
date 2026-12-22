/* Freestanding C and C++ Wasm client. Standalone pointers use memory 0. Indexed calls retain all address bits. */
#pragma once
#include "observations.h"
#include "memory.h"
#if !defined(__wasm__)
#error "guest.h targets Wasm. Include robot_state.h for the portable decoder."
#endif

/* Read-only snapshots may wait until data, cancellation or disconnect. */
#define WROS_STATE_NO_DEADLINE_NS UINT64_C(0x7fffffffffffffff)
#define WROS_STATE_NS "uwvm_ros_v2.platform_extension.robot_state.v1"
#define WROS_STATE_IMPORT(ns, field) __attribute__((import_module(ns), import_name(field)))
#ifdef __cplusplus
extern "C" {
#endif
WROS_STATE_IMPORT(WROS_STATE_NS, "profile") uint32_t wros_state_profile(void);
WROS_STATE_IMPORT(WROS_STATE_NS, "version") uint32_t wros_state_version(void);
WROS_STATE_IMPORT("uwvm_ros_v2", "capability.open")
int wros_state_cap(uint32_t, uint64_t, uint64_t, uint64_t);
#define WROS_STATE_FN(ns, field, symbol) WROS_STATE_IMPORT(ns, field) \
    int symbol(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t)
WROS_STATE_FN("uwvm_ros_v2", "driver.connect", wros_state_attach);
WROS_STATE_FN("uwvm_ros_v2", "driver.disconnect", wros_state_detach);
WROS_STATE_FN(WROS_STATE_NS, "feedback.submit", wros_state_submit);
WROS_STATE_FN(WROS_STATE_NS, "feedback.take", wros_state_take);
WROS_STATE_FN(WROS_STATE_NS, "wire.encode", wros_state_wire_encode);
WROS_STATE_FN(WROS_STATE_NS, "wire.decode", wros_state_wire_decode);
#ifdef WROS_STATE_STEADY_CLOCK
WROS_STATE_FN("uwvm_ros_v2", "clock.create", wros_state_clock_create);
WROS_STATE_FN("uwvm_ros_v2", "clock.read", wros_state_clock_read);
#endif
#undef WROS_STATE_FN
#ifdef __cplusplus
}
#endif
#undef WROS_STATE_IMPORT

/* A null workspace uses ordinary C pointers. Indexed callers can pass
   their own offsets directly or stage through a bound secondary region. */
#define WROS_STATE_RECORD_API(fn) \
static inline int fn##_at(uint64_t key, wros_state_record r) { \
    return fn(key, r.index, r.input, r.size, r.output, r.capacity, r.length); \
} \
static inline int fn##_using(const wros_state_memory *m, uint64_t key, const void *input, size_t size, \
                              void *output, size_t capacity, uint64_t *used) { \
    wros_state_record r; \
    if (wros_state_prepare(m, input, size, output, capacity, used, &r)) return 22; \
    return wros_state_finish(m, &r, output, used, fn##_at(key, r)); \
}

WROS_STATE_RECORD_API(wros_state_attach)
WROS_STATE_RECORD_API(wros_state_detach)
WROS_STATE_RECORD_API(wros_state_submit)
WROS_STATE_RECORD_API(wros_state_take)
WROS_STATE_RECORD_API(wros_state_wire_encode)
WROS_STATE_RECORD_API(wros_state_wire_decode)
#ifdef WROS_STATE_STEADY_CLOCK
WROS_STATE_RECORD_API(wros_state_clock_create)
WROS_STATE_RECORD_API(wros_state_clock_read)
#endif
#undef WROS_STATE_RECORD_API

static inline int wros_state_open_alias(const wros_state_memory *m, const char *name, size_t n, uint64_t *cap) {
    if (!name || !cap || !n || n > 255) return 22;
    if (!m) return wros_state_cap(WROS_STATE_POINTER_MEMORY, (uintptr_t)name, n, (uintptr_t)cap);
    wros_state_record r;
    if (wros_state_prepare(m, name, n, NULL, 0, cap, &r)) return 22;
    int status = wros_state_cap(r.index, r.input, n, r.length);
    if (!status) m->copy(r.length, cap, 8, 0);
    return status;
}

#ifdef WROS_STATE_STEADY_CLOCK
/* Use the deployment's separately granted steady clock. Zero-initialize once
   per module. On EAGAIN, resume the poll with the original absolute deadline. */
typedef struct {
    uint64_t cap, handle;
    const wros_state_memory *memory;
} wros_state_clock;

static inline int wros_state_deadline(wros_state_clock *clock, uint64_t duration_ns, uint64_t *until) {
    if (!clock || !until || !duration_ns) return 22;
    if (!clock->cap) {
        int status = wros_state_open_alias(clock->memory, "steady", 6, &clock->cap);
        if (status) return status;
    }
    uint64_t used = 0;
    if (!clock->handle) {
        uint64_t steady = 0;
        int status = wros_state_clock_create_using(clock->memory, clock->cap, &steady, 8,
                                                  &clock->handle, 8, &used);
        if (status) return status;
        if (used != 8 || !clock->handle) return 22;
    }
    uint64_t sample[4];
    int status = wros_state_clock_read_using(clock->memory, clock->cap, &clock->handle, 8,
                                             sample, sizeof sample, &used);
    if (status) return status;
    if (used < 8 || duration_ns >= WROS_STATE_NO_DEADLINE_NS || sample[0] >= WROS_STATE_NO_DEADLINE_NS - duration_ns) return 22;
    *until = sample[0] + duration_ns;
    return 0;
}
#endif

/* Use the wire type constant for the bound profile. The VM checks the
   complete layout, even when the caller only requests the required size. */
#define WROS_STATE_CODEC(direction) \
static inline int wros_state_##direction##_in(const wros_state_memory *m, uint32_t type, const void *input, \
                                              size_t size, void *output, size_t capacity, uint64_t *used) { \
    if (!input || !size || size > WROS_STATE_MAX_BYTES || (!output && capacity) || !used) return 22; \
    return wros_state_wire_##direction##_using(m, type, input, size, output, capacity, used); \
} \
static inline int wros_state_##direction(uint32_t type, const void *input, size_t size, \
                                         void *output, size_t capacity, uint64_t *used) { \
    return wros_state_##direction##_in(NULL, type, input, size, output, capacity, used); \
}
WROS_STATE_CODEC(encode)
WROS_STATE_CODEC(decode)
#undef WROS_STATE_CODEC

/* Zero-initialize once per attachment. Keep alive until disconnect. A call
   returning 11 may be resumed on the next poll. Other errors end the transfer. */
typedef struct {
    uint64_t cap, sequence, deadline, token, used;
    uint32_t profile, budget, offset, total;
    unsigned pending;
    wros_state_memory workspace; /* snapshot at bind time */
    uint64_t request[6];
    uint64_t response[514];
    const uint8_t *body;
    uint8_t frame[WROS_STATE_MAX_BYTES + 1];
} wros_state_session;

#define WROS_STATE_CALL(s, fn, in, n) fn##_using(wros_state_workspace(s), (s)->cap, (in), (n), \
    (s)->response, sizeof((s)->response), &(s)->used)

static inline const wros_state_memory *wros_state_workspace(const wros_state_session *s) {
    return s->workspace.copy ? &s->workspace : NULL;
}

/* Bind before connect. Reserve the selected region until disconnect. */
static inline int wros_state_bind_memory(wros_state_session *s, const wros_state_memory *m) {
    if (!s || s->cap || s->pending || s->deadline ||
        (m && (!m->index || !m->copy || m->bytes < 8 + sizeof(s->request) + sizeof(s->response)))) return 22;
    if (m) s->workspace = *m;
    else s->workspace.copy = NULL;
    return 0;
}

static inline int wros_state_connect(wros_state_session *s, uint32_t profile, const char *alias, size_t n) {
    if (!s || !alias || !n || !profile || profile != wros_state_profile() ||
        wros_state_version() != UINT32_C(0x10000)) return 22;
    if (!s->cap) {
        int result = wros_state_open_alias(wros_state_workspace(s), alias, n, &s->cap);
        if (result) return result;
        s->profile = profile;
    }
    return WROS_STATE_CALL(s, wros_state_attach, 0, 0);
}

/* A zero frame budget selects one packet. Otherwise use AGP pages, with one
   strictly increasing token and one absolute monotonic deadline per snapshot.
   The returned joint spans remain valid until the next read. */
static inline int wros_state_receive(wros_state_session *s, uint64_t deadline_ns, uint32_t frame_bytes) {
    if (!s || !s->cap || !deadline_ns || deadline_ns > WROS_STATE_NO_DEADLINE_NS || frame_bytes > sizeof(s->frame)) return 22;
    if (!s->deadline) {
        if (s->token == UINT64_MAX) return 22;
        ++s->token;
        s->deadline = deadline_ns;
        s->budget = frame_bytes;
        s->offset = s->total = 0;
    }
    if (deadline_ns != s->deadline || frame_bytes != s->budget) return 22;
    if (!s->pending) {
        if (s->sequence == UINT64_MAX) return 22;
        s->request[0] = s->sequence + 1;
        s->request[1] = s->deadline;
        s->request[2] = frame_bytes ? 24 : 0;
        if (frame_bytes) {
            s->request[3] = UINT64_C(0x01504741) | ((uint64_t)(s->offset ? 3 : 2) << 32);
            s->request[4] = s->token;
            s->request[5] = s->offset | ((uint64_t)s->total << 32);
        }
        int code = WROS_STATE_CALL(s, wros_state_submit, s->request, 24 + s->request[2]);
        if (code) return code;
        ++s->sequence;
        s->pending = 1;
    }
    int code = WROS_STATE_CALL(s, wros_state_take, &s->sequence, 8);
    if (code) return code;
    s->pending = 0;
    if (s->used < 16 || s->response[0] || !s->response[1] || s->response[1] > 4096 ||
        s->used != 16 + s->response[1]) return 22;
    uint32_t size = (uint32_t)s->response[1];
    const uint8_t *data = (const uint8_t *)(s->response + 2);
    if (frame_bytes) {
        if (size <= 24 || s->response[2] != UINT64_C(0x0501504741) ||
            s->response[3] != s->token || (uint32_t)s->response[4] != s->offset) return 22;
        uint32_t total = (uint32_t)(s->response[4] >> 32);
        if (total > frame_bytes || total <= s->offset || (s->total && total != s->total)) return 22;
        s->total = total;
        data += 24;
        size -= 24;
        if (size > s->total - s->offset) return 22;
        uint8_t *dst = s->frame + s->offset;
        /* Both arrays belong to the session's C memory. A selected workspace
           has already been read through its qualified copy function. */
#if defined(__wasm_bulk_memory_opt__) && defined(__wasm_bulk_memory__)
        __builtin_memcpy(dst, data, size);
#else
        for (uint32_t i = 0; i < size; ++i) dst[i] = data[i];
#endif
        s->offset += size;
        if (s->offset < s->total) return 11;
        data = s->frame;
    } else {
        s->total = size;
    }
    s->deadline = 0;
    if (s->total < 9 || data[0] || wros_state_load(data + 5, 4) != s->profile) return 22;
    s->body = data + 1;
    return 0;
}

static inline int wros_state_poll(wros_state_session *s, uint64_t deadline_ns, uint32_t frame_bytes,
                                  wros_state_reader *reader) {
    if (!reader) return 22;
    int code = wros_state_receive(s, deadline_ns, frame_bytes);
    if (code) return code;
    return wros_state_open(reader, s->profile, s->body, s->total - 1) ? 0 : 22;
}

static inline int wros_ros_poll(wros_state_session *s, uint64_t deadline_ns, uint32_t frame_bytes,
                                wros_ros_joint_state *reader) {
    if (!reader) return 22;
    int code = wros_state_receive(s, deadline_ns, frame_bytes);
    if (code) return code;
    return wros_ros_open(reader, s->profile, s->body, s->total - 1) ? 0 : 22;
}

static inline int wros_digit_poll(wros_state_session *s, uint64_t deadline_ns, uint32_t frame_bytes,
                                  wros_digit_state *reader) {
    if (!reader) return 22;
    int code = wros_state_receive(s, deadline_ns, frame_bytes);
    if (code) return code;
    return wros_digit_open(reader, s->body, s->total - 1) ? 0 : 22;
}

static inline int wros_state_disconnect(wros_state_session *s) {
    if (!s || !s->cap) return 22;
    int code = WROS_STATE_CALL(s, wros_state_detach, 0, 0);
    if (!code) {
        s->cap = s->deadline = s->sequence = 0;
        s->offset = s->total = s->pending = 0;
        s->body = NULL;
    }
    return code;
}
#undef WROS_STATE_CALL
