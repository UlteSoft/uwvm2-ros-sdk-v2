#ifndef UWROSV2_OBJC_LIMX_OBSERVATION_H
#define UWROSV2_OBJC_LIMX_OBSERVATION_H
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/limx/observation.h>
static const uint8_t uwrosv2_limx_sample_frame[] = {
    0x0c, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x05, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0xe4, 0x3f, 0x05, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61,
    0x6d, 0x65
};
static inline size_t uwrosv2_limx_encode_sample(uint8_t *dst, size_t cap) {
    if (!dst || cap < sizeof uwrosv2_limx_sample_frame) return 0;
    memcpy(dst, uwrosv2_limx_sample_frame, sizeof uwrosv2_limx_sample_frame);
    return sizeof uwrosv2_limx_sample_frame;
}
@interface UWRObsLimx : UWRObject
+ (size_t)sampleSize;
@end
@implementation UWRObsLimx
+ (size_t)sampleSize { return sizeof uwrosv2_limx_sample_frame; }
@end
#endif
