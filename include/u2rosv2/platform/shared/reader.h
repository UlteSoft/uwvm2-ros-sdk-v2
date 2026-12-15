/* Bounds-checked reader for platform observation fields. All offsets are relative
 * to the encoded body, so CDR alignment does not include its four-byte header. */
#ifndef UWROSV2_OBSERVATION_READER_H
#define UWROSV2_OBSERVATION_READER_H
#include <stdint.h>
#include <stddef.h>
#if defined(__has_include)
# if __has_include(<string.h>)
#  include <string.h>
# else
#  define UWROSV2_OBS_NEED_MEMCPY 1
# endif
#elif defined(__STDC_HOSTED__) && __STDC_HOSTED__
# include <string.h>
#else
# define UWROSV2_OBS_NEED_MEMCPY 1
#endif
#ifdef UWROSV2_OBS_NEED_MEMCPY
static inline void *uwrosv2_obs_memcpy(void *dst, const void *src, size_t n) {
    return __builtin_memcpy(dst, src, n);
}
# ifndef memcpy
#  define memcpy uwrosv2_obs_memcpy
# endif
#endif

#if defined(__cplusplus) && __cplusplus >= 201103L
# define UWROSV2_OBS_NOEXCEPT noexcept
#elif defined(__cplusplus)
# define UWROSV2_OBS_NOEXCEPT throw()
#else
# define UWROSV2_OBS_NOEXCEPT
#endif

enum { UWROSV2_OBS_PACKED, UWROSV2_OBS_CDR, UWROSV2_OBS_FOURIER, UWROSV2_OBS_QUATERNION };
enum { UWROSV2_OBS_NUMBER, UWROSV2_OBS_BOOL, UWROSV2_OBS_MOTOR_COUNT };
typedef struct {
    uint8_t width; /* zero is a counted string */
    int16_t repeat; /* positive fixed size, 0 sequence, -1 saved count, <-1 remaining groups */
    uint8_t kind;
} uwrosv2_obs_field;
typedef struct {
    const uint8_t *body;
    size_t size, offset;
    int cdr, big;
} uwrosv2_obs_cursor;

static inline uint64_t uwrosv2_obs_word(const uint8_t *p, unsigned width, int big) UWROSV2_OBS_NOEXCEPT {
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    if (width == 1u) {
        return (uint64_t)p[0];
    }
    if (width == 2u) {
        uint16_t v = 0;
        memcpy(&v, p, 2u);
        return (uint64_t)(big ? __builtin_bswap16(v) : v);
    }
    if (width == 4u) {
        uint32_t v = 0;
        memcpy(&v, p, 4u);
        return (uint64_t)(big ? __builtin_bswap32(v) : v);
    }
    if (width == 8u) {
        uint64_t v = 0;
        memcpy(&v, p, 8u);
        return big ? __builtin_bswap64(v) : v;
    }
#endif
    uint64_t result = 0;
    for (unsigned i = 0; i < width; ++i)
        result |= (uint64_t)p[big ? width - 1u - i : i] << (8u * i);
    return result;
}

typedef struct {
    size_t wanted;
    size_t index;
} uwrosv2_obs_reading_req;

static inline int uwrosv2_obs_take(uwrosv2_obs_cursor *r, size_t count, unsigned width,
                                   const uint8_t **data) UWROSV2_OBS_NOEXCEPT {
    size_t padding = r->cdr ? (((size_t)width - (r->offset & ((size_t)width - 1u))) & ((size_t)width - 1u)) : 0u;
    if (padding > r->size - r->offset) return 0;
    r->offset += padding;
    if (count > (r->size - r->offset) / width) return 0;
    *data = r->body + r->offset;
    r->offset += count * width;
    return 1;
}

static inline int uwrosv2_obs_count(uwrosv2_obs_cursor *r, size_t *count) UWROSV2_OBS_NOEXCEPT {
    const uint8_t *word;
    if (!uwrosv2_obs_take(r, 1, 4, &word)) return 0;
    *count = (size_t)uwrosv2_obs_word(word, 4, r->big);
    return 1;
}

static inline int uwrosv2_obs_valid_utf8(const uint8_t *s, size_t n, int forbid_nul) UWROSV2_OBS_NOEXCEPT {
    size_t i = 0u;
    while (i + 8u <= n) {
        uint64_t w = 0u;
        memcpy(&w, s + i, 8u);
        if (w & UINT64_C(0x8080808080808080)) break;
        if (forbid_nul && (~(w + UINT64_C(0x7f7f7f7f7f7f7f7f)) & UINT64_C(0x8080808080808080))) return 0;
        i += 8u;
    }
    while (i < n) {
        uint8_t b0 = s[i];
        if (b0 < 0x80u) {
            if (forbid_nul && b0 == 0u) return 0;
            i += 1u; continue;
        }
        if (b0 >= 0xc2u && b0 <= 0xdfu) {
            if (i + 2u > n || (s[i + 1u] & 0xc0u) != 0x80u) return 0;
            i += 2u; continue;
        }
        if (b0 >= 0xe0u && b0 <= 0xefu) {
            if (i + 3u > n) return 0;
            uint8_t b1 = s[i + 1u], b2 = s[i + 2u];
            if ((b1 & 0xc0u) != 0x80u || (b2 & 0xc0u) != 0x80u) return 0;
            if ((b0 == 0xe0u && b1 < 0xa0u) || (b0 == 0xedu && b1 > 0x9fu)) return 0;
            i += 3u; continue;
        }
        if (b0 >= 0xf0u && b0 <= 0xf4u) {
            if (i + 4u > n) return 0;
            uint8_t b1 = s[i + 1u], b2 = s[i + 2u], b3 = s[i + 3u];
            if ((b1 & 0xc0u) != 0x80u || (b2 & 0xc0u) != 0x80u || (b3 & 0xc0u) != 0x80u) return 0;
            if ((b0 == 0xf0u && b1 < 0x90u) || (b0 == 0xf4u && b1 > 0x8fu)) return 0;
            i += 4u; continue;
        }
        return 0;
    }
    return 1;
}

static inline int uwrosv2_obs_strings(uwrosv2_obs_cursor *r, size_t count) UWROSV2_OBS_NOEXCEPT {
    if (count > (r->size - r->offset) / 4u) return 0;
    for (size_t i = 0; i < count; ++i) {
        size_t length;
        const uint8_t *bytes;
        if (!uwrosv2_obs_count(r, &length) || !uwrosv2_obs_take(r, length, 1, &bytes)) return 0;
        if (r->cdr) {
            if (!length || bytes[length - 1] || !uwrosv2_obs_valid_utf8(bytes, length - 1u, 1)) return 0;
        } else if (!uwrosv2_obs_valid_utf8(bytes, length, 0)) {
            return 0;
        }
    }
    return 1;
}

static inline int uwrosv2_obs_project_batch_at(const uint8_t *data, size_t size, unsigned format,
                                            const uwrosv2_obs_field *layout, size_t fields,
                                            const uwrosv2_obs_reading_req *reqs,
                                            uint64_t *results, size_t req_count, size_t *positions) UWROSV2_OBS_NOEXCEPT {
    if (!data || !layout || (req_count && (!reqs || !results))) return 0;
    int cdr = format == UWROSV2_OBS_CDR || (format == UWROSV2_OBS_QUATERNION && size != 32);
    int big = format == UWROSV2_OBS_FOURIER;
    size_t prefix = 0, tail = 0;
    if (cdr) {
        if (size < 4 || data[0] || data[1] > 1 || data[2] || data[3] > 3) return 0;
        big = !data[1];
        prefix = 4;
        tail = data[3];
    } else if (format == UWROSV2_OBS_FOURIER) {
        const uint64_t fingerprint = ((uint64_t)0x4abec52fu << 32) | 0x17edd11fu;
        if (size < 8 || uwrosv2_obs_word(data, 8, 1) != fingerprint) return 0;
        prefix = 8;
    }
    int is_sorted = 1;
    for (size_t q = 1; q < req_count; ++q) {
        if (reqs[q].wanted < reqs[q - 1u].wanted) { is_sorted = 0; break; }
    }
    uwrosv2_obs_cursor r = {data + prefix, size - prefix, 0, cdr, big};
    size_t saved = 0, found_total = 0, q_cursor = 0;
    for (size_t j = 0; j < fields; ++j) {
        const uwrosv2_obs_field *f = layout + j;
        const uint8_t *elements;
        size_t count;
        if (f->width != 0u && f->width != 1u && f->width != 2u && f->width != 4u && f->width != 8u) return 0;
        if (f->repeat > 0) count = (size_t)f->repeat;
        else if (f->repeat == 0) {
            if (!uwrosv2_obs_count(&r, &count)) return 0;
        } else if (f->repeat == -1) count = saved;
        else {
            if (f->width == 0u || f->repeat == INT16_MIN) return 0;
            size_t stride = (size_t)(-1 - (int)f->repeat) * (size_t)f->width;
            if (stride == 0u || (r.size - r.offset) % stride) return 0;
            count = (r.size - r.offset) / (size_t)f->width;
        }
        if (!f->width) {
            if (!uwrosv2_obs_strings(&r, count)) return 0;
            continue;
        }
        if (!count) continue;
        if (!uwrosv2_obs_take(&r, count, f->width, &elements)) return 0;
        if (f->kind == UWROSV2_OBS_MOTOR_COUNT) {
            if (f->width != 4u) return 0;
            saved = (size_t)uwrosv2_obs_word(elements, 4, big);
            if (saved > INT32_MAX) return 0;
        } else if (f->kind == UWROSV2_OBS_BOOL) {
            size_t total_bytes = count * (size_t)f->width;
            for (size_t k = 0; k < total_bytes; ++k) if (elements[k] > 1) return 0;
        }
        if (is_sorted) {
            while (q_cursor < req_count && reqs[q_cursor].wanted < j) ++q_cursor;
            while (q_cursor < req_count && reqs[q_cursor].wanted == j) {
                if (reqs[q_cursor].index < count) {
                    results[q_cursor] = uwrosv2_obs_word(elements + reqs[q_cursor].index * (size_t)f->width, f->width, big);
                    if (positions) positions[q_cursor] = (size_t)(elements - data) + reqs[q_cursor].index * (size_t)f->width;
                    ++found_total;
                }
                ++q_cursor;
            }
        } else {
            for (size_t q = 0; q < req_count; ++q) {
                if (reqs[q].wanted == j && reqs[q].index < count) {
                    results[q] = uwrosv2_obs_word(elements + reqs[q].index * (size_t)f->width, f->width, big);
                    if (positions) positions[q] = (size_t)(elements - data) + reqs[q].index * (size_t)f->width;
                    ++found_total;
                }
            }
        }
    }
    size_t left = r.size - r.offset;
    if (found_total != req_count || left != tail || (tail && tail != ((4u - (r.offset & 3u)) & 3u))) return 0;
    return 1;
}

static inline int uwrosv2_obs_project_batch(const uint8_t *data, size_t size, unsigned format,
                                            const uwrosv2_obs_field *layout, size_t fields,
                                            const uwrosv2_obs_reading_req *reqs,
                                            uint64_t *results, size_t req_count) UWROSV2_OBS_NOEXCEPT {
    return uwrosv2_obs_project_batch_at(data, size, format, layout, fields, reqs, results, req_count, NULL);
}

static inline int uwrosv2_obs_project(const uint8_t *data, size_t size, unsigned format,
                                      const uwrosv2_obs_field *layout, size_t fields,
                                      size_t wanted, size_t index, uint64_t *result) UWROSV2_OBS_NOEXCEPT {
    if (!result) return 0;
    const uwrosv2_obs_reading_req req = {wanted, index};
    return uwrosv2_obs_project_batch(data, size, format, layout, fields, &req, result, 1u);
}
#endif
