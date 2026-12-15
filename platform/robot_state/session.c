#include "session.h"
#include "guest.h"
#include "projection.h"
#include "projection_profiles.h"

/* Threaded clients use their runtime's initialized Wasm TLS. Threads must
   not concurrently own a single device endpoint. */
#ifdef __wasm_atomics__
#define WROS_LOCAL _Thread_local
#else
#define WROS_LOCAL
#endif

enum phase { CLOSED, CONNECTING, READY, RECEIVING, DELIVERED, FAILED, CLOSING };
static WROS_LOCAL struct {
    wros_state_session transport;
    uint32_t profile, frame_bytes;
    enum phase phase;
} client;

int32_t wros_guest_connect(uint32_t profile, uint32_t frame_bytes) {
    if (!wros_profile_kind(profile) || frame_bytes > WROS_STATE_MAX_BYTES + 1u) return 22;
    if (client.phase == CLOSED) {
#ifdef WROS_GUEST_WORKSPACE
        /* Supplied by the module builder using WROS_STATE_DEFINE_MEMORY or
           WROS_STATE_DEFINE_SHARED_MEMORY. Never take a caller-supplied pointer. */
        const wros_state_memory *workspace = WROS_GUEST_WORKSPACE();
        if (!workspace || wros_state_bind_memory(&client.transport, workspace)) return 22;
#endif
        client.profile = profile;
        client.frame_bytes = frame_bytes;
        client.phase = CONNECTING;
    } else if (client.phase != CONNECTING || profile != client.profile || frame_bytes != client.frame_bytes) {
        return 22;
    }
    int status = wros_state_connect(&client.transport, profile, "joint-state", 11);
    if (!status) client.phase = READY;
    else if (status != 11) client.phase = client.transport.cap ? FAILED : CLOSED;
    return status;
}

int32_t wros_guest_poll(void) {
    if (client.phase != READY && client.phase != DELIVERED && client.phase != RECEIVING) return 22;
    client.phase = RECEIVING;
    wros_state_session *s = &client.transport;
    int status = wros_state_receive(s, WROS_STATE_NO_DEADLINE_NS, client.frame_bytes);
    if (status == 11) return status;
    client.phase = FAILED;
    if (status) return status;
    /* Validate the entire frame, even for callers requesting only its length. */
    if (wros_state_read(s->body, s->total - 1, client.profile, WROS_KIND, 0, 0)
        != (double)wros_profile_kind(client.profile)) return 22;
    client.phase = DELIVERED;
    return 0;
}

int32_t wros_guest_disconnect(void) {
    if (client.phase == CLOSED) return 0;
    client.phase = CLOSING;
    wros_state_session *s = &client.transport;
    int status = s->cap ? wros_state_disconnect(s) : 0;
    if (!status) {
        s->token = 0;
        s->workspace.copy = NULL;
        client.profile = client.frame_bytes = 0;
        client.phase = CLOSED;
    }
    return status;
}

int32_t wros_guest_size(void) {
    return client.phase == DELIVERED ? (int32_t)(client.transport.total - 1) : 0;
}

int32_t wros_guest_byte(uint32_t index) {
    if (index >= (uint32_t)wros_guest_size()) return -1;
    return client.transport.body[index];
}

double wros_guest_read(uint32_t field, uint32_t index, uint32_t byte_index) {
    return wros_state_read(client.transport.body, (uint32_t)wros_guest_size(),
                           client.profile, field, index, byte_index);
}
