/* This translation unit, including upstream LZ4, is built by each selected frontend. */
#include "lz4.c"
#include <stddef.h>
#include <stdint.h>

#if PUBLISHER
#define PAYLOAD 1
#define REPLY 2
#else
#define REPLY 1
#define PAYLOAD 2
#endif
__builtin_wasm_memory_import(PAYLOAD, 64, 16, 3, 1, 2, "app.wire", "payload");
__builtin_wasm_memory_import(REPLY, 32, 0, 0, 1, 2, "app.wire", "reply");

typedef volatile uint8_t wasm64_adm16(PAYLOAD) *data_ptr;
enum { plain_size = 513, capacity = LZ4_COMPRESSBOUND(plain_size) };
struct packet {
    data_ptr data;
    uint32_t length;
    uint32_t seed;
    uint8_t bytes[capacity];
};
struct response {
    uint32_t seed;
    uint32_t checksum;
};
typedef volatile struct packet wasm64_adm16(PAYLOAD) *packet_ptr;
typedef volatile struct response wasm32(REPLY) *response_ptr;

#ifdef __cplusplus
template<class Word> static constexpr Word block_seed(Word seed) { return seed + 17; }
#else
static uint32_t block_seed(uint32_t seed) { return seed + 17; }
#endif
#ifdef __OBJC__
__attribute__((objc_root_class))
@interface BlockCodec
+ (uint32_t)blockSeed:(uint32_t)seed;
@end
@implementation BlockCodec
+ (uint32_t)blockSeed:(uint32_t)seed { return block_seed(seed); }
@end
#endif

static uint32_t input_seed(uint32_t seed) {
#ifdef __OBJC__
    return [BlockCodec blockSeed:seed];
#else
    return block_seed(seed);
#endif
}

#ifdef __cplusplus
#define ASSERT static_assert
extern "C" {
#else
#define ASSERT _Static_assert
#endif
ASSERT(sizeof(void *) * 8 == PRIMARY_BITS, "native pointer ABI");
ASSERT(sizeof(data_ptr) == 8 && sizeof(response_ptr) == 4, "wire pointer widths");
ASSERT(offsetof(struct packet, length) == 8 && offsetof(struct packet, seed) == 12 &&
       offsetof(struct packet, bytes) == 16 && sizeof(struct response) == 8, "wire field offsets");

#define EXPORT(name) __attribute__((export_name(name)))
#define CHECK(x) do { if (!(x)) __builtin_trap(); } while (0)
#define FRAME_OFFSET UINT64_C(256)
#define REPLY_OFFSET UINT32_C(128)
/* A byte value from the application's small repeating input block. */
static uint8_t sample(uint32_t i, uint32_t seed) {
    return (uint8_t)((i >> 5) + i % 9 + seed);
}

/* These are native buffers in each participant's own memory zero. */
static char plain[plain_size];
static char compressed[capacity];

#if PUBLISHER
EXPORT("publish") packet_ptr publish(uint32_t seed) {
    uint32_t input = input_seed(seed);
    for (uint32_t i = 0; i < plain_size; ++i)
        plain[i] = (char)sample(i, input);
    int size = LZ4_compress_default(plain, compressed, plain_size, capacity);
    CHECK(size > 0 && size < plain_size);
    /* Keep the fresh allocation tag (zero) and set non-tag ADM bits. */
    packet_ptr frame = __builtin_wasm_memtag_pointer_insert(
        (packet_ptr)(UINT64_C(0xffff000000000000) | FRAME_OFFSET), 0);
    frame->data = &frame->bytes[0];
    frame->length = (uint32_t)size;
    frame->seed = seed;
    for (int i = 0; i < size; ++i)
        frame->data[i] = (uint8_t)compressed[i];
    response_ptr result = (response_ptr)REPLY_OFFSET;
    result->seed = ~seed;
    result->checksum = 0;
    return frame;
}
EXPORT("finish") void finish(response_ptr result, uint32_t seed, uint32_t expected_hash) {
    CHECK((uint32_t)result == REPLY_OFFSET && result->seed == seed && result->checksum == expected_hash);
}
#else
EXPORT("consume") response_ptr consume(packet_ptr frame, uint32_t seed) {
    packet_ptr canonical = (packet_ptr)__builtin_wasm_memory_offset(frame);
    data_ptr bytes = frame->data;
    uint32_t size = frame->length;
    CHECK((uint64_t)canonical == FRAME_OFFSET && (uint64_t)frame != FRAME_OFFSET && frame == canonical);
    CHECK(frame->seed == seed && size > 0 && size < plain_size);
    /* Both pointers name the same array. Normal pointer subtraction ignores metadata. */
    data_ptr middle = &canonical->bytes[size / 2];
    CHECK(middle - bytes == (ptrdiff_t)(size / 2) && bytes - middle == -(ptrdiff_t)(size / 2));
    CHECK(&canonical->bytes[size] - bytes == (ptrdiff_t)size &&
          (uint64_t)(bytes + size) == (uint64_t)frame + offsetof(struct packet, bytes) + size);
    for (uint32_t i = 0; i < size; ++i)
        compressed[i] = (char)bytes[i];
    CHECK(LZ4_decompress_safe(compressed, plain, (int)size, plain_size) == plain_size);
    uint32_t hash = UINT32_C(2166136261);
    uint32_t input = input_seed(seed);
    for (uint32_t i = 0; i < plain_size; ++i) {
        uint8_t value = (uint8_t)plain[i];
        CHECK(value == sample(i, input));
        hash = (hash ^ value) * UINT32_C(16777619);
    }
    response_ptr result = (response_ptr)REPLY_OFFSET;
    CHECK(result->seed == ~seed && result->checksum == 0);
    result->checksum = hash;
    result->seed = seed;
    return result;
}
#endif
#ifdef __cplusplus
}
#endif
