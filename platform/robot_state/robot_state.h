/* WRS1 guest accessors. Pass the body returned by wire.decode for the selected profile. */
#pragma once
#include <float.h>
#include <stddef.h>
#include <stdint.h>
#include "profiles.h"

#define WROS_STATE_MAX_BYTES 15380u
#define WROS_STATE_VELOCITY 1u
#define WROS_STATE_EFFORT 2u
#if DBL_MANT_DIG != 53 || DBL_MAX_EXP != 1024
#error "WRS1 requires IEEE binary64"
#endif

typedef struct {
    const uint8_t *name; /* a span, not NUL terminated */
    unsigned name_size;
    double position, velocity, effort;
} wros_state_joint;

typedef struct {
    const uint8_t *next;
    uint64_t stamp_ns;
    unsigned remaining, flags;
} wros_state_reader;

static inline uint64_t wros_state_load(const uint8_t *in, unsigned size) {
    uint64_t bits = 0;
    for (unsigned i = 0; i < size; ++i) bits |= (uint64_t)in[i] << (8 * i);
    return bits;
}

static inline double wros_state_f64(const uint8_t *in) {
    uint64_t bits = wros_state_load(in, 8);
    double out;
    for (unsigned i = 0; i < 8; ++i)
        ((unsigned char *)&out)[i] = ((const unsigned char *)&bits)[i];
    return out;
}

/* Validate the entire representation before exposing any value. The VM also
   enforces the registered model layout at the attachment and codec boundaries. */
static inline int wros_state_open(wros_state_reader *out, uint32_t profile,
                                  const uint8_t *data, size_t size) {
    if (!out || !data || !profile || size < 20 || size > WROS_STATE_MAX_BYTES ||
        wros_state_load(data, 4) != UINT32_C(0x31535257) || wros_state_load(data + 4, 4) != profile) return 0;
    unsigned count = (unsigned)wros_state_load(data + 16, 2);
    unsigned flags = (unsigned)wros_state_load(data + 18, 2);
    if (!count || count > 128 || flags > 3) return 0;
    unsigned width = 8 * (1 + (flags & 1) + (flags >> 1));
    const uint8_t *last = NULL;
    unsigned len = 0;
    size_t off = 20;
    for (unsigned i = 0; i < count; ++i) {
        if (off == size) return 0;
        unsigned n = data[off++];
        if (!n || n > 95 || size - off < n + width) return 0;
        const uint8_t *name = data + off;
        for (unsigned j = 0; j < n; ++j) {
            unsigned c = name[j];
            if (!((c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || (c >= '0' && c <= '9') ||
                  c == '_' || c == '-' || c == '.' || c == '/')) return 0;
        }
        if (last) {
            unsigned j = 0;
            while (j < n && j < len && name[j] == last[j]) ++j;
            if (j == n || (j < len && last[j] > name[j])) return 0;
        }
        last = name;
        len = n;
        off += n;
        for (unsigned j = 0; j < width; j += 8)
            if ((wros_state_load(data + off + j + 6, 2) & 0x7ff0) == 0x7ff0) return 0;
        off += width;
    }
    if (off != size) return 0;
    out->next = data + 20;
    out->stamp_ns = wros_state_load(data + 8, 8);
    out->remaining = count;
    out->flags = flags;
    return 1;
}

static inline int wros_state_next(wros_state_reader *r, wros_state_joint *joint) {
    if (!r || !joint || !r->remaining) return 0;
    joint->name_size = *r->next++;
    joint->name = r->next;
    r->next += joint->name_size;
    joint->position = wros_state_f64(r->next);
    r->next += 8;
    joint->velocity = joint->effort = 0;
    if (r->flags & WROS_STATE_VELOCITY) { joint->velocity = wros_state_f64(r->next); r->next += 8; }
    if (r->flags & WROS_STATE_EFFORT) { joint->effort = wros_state_f64(r->next); r->next += 8; }
    --r->remaining;
    return 1;
}
