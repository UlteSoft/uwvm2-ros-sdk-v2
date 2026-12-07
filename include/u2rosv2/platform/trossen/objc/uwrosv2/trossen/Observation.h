#ifndef UWROSV2_OBJC_TROSSEN_OBSERVATION_H
#define UWROSV2_OBJC_TROSSEN_OBSERVATION_H
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/trossen/observation.h>
static const uint8_t uwrosv2_trossen_sample_frame[] = {
    0x02, 0x00, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00, 0x6a, 0x6f, 0x69, 0x6e,
    0x74, 0x30, 0x06, 0x00, 0x00, 0x00, 0x6a, 0x6f, 0x69, 0x6e, 0x74, 0x31,
    0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x29, 0x00, 0x00, 0x00
};
static inline size_t uwrosv2_trossen_encode_sample(uint8_t *dst, size_t cap) {
    if (!dst || cap < sizeof uwrosv2_trossen_sample_frame) return 0;
    memcpy(dst, uwrosv2_trossen_sample_frame, sizeof uwrosv2_trossen_sample_frame);
    return sizeof uwrosv2_trossen_sample_frame;
}
@interface UWRObsTrossen : UWRObject
+ (size_t)sampleSize;
@end
@implementation UWRObsTrossen
+ (size_t)sampleSize { return sizeof uwrosv2_trossen_sample_frame; }
@end
#endif
