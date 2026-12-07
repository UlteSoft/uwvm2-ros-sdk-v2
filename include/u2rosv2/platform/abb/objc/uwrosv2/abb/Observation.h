#ifndef UWROSV2_OBJC_ABB_OBSERVATION_H
#define UWROSV2_OBJC_ABB_OBSERVATION_H
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/abb/observation.h>
static const uint8_t uwrosv2_abb_sample_frame[] = {
    0x00, 0x00, 0x48, 0x41, 0x00, 0x00, 0x30, 0xc0, 0x00, 0x00, 0x00, 0x3f
};
static inline size_t uwrosv2_abb_encode_sample(uint8_t *dst, size_t cap) {
    if (!dst || cap < sizeof uwrosv2_abb_sample_frame) return 0;
    memcpy(dst, uwrosv2_abb_sample_frame, sizeof uwrosv2_abb_sample_frame);
    return sizeof uwrosv2_abb_sample_frame;
}
@interface UWRObsAbb : UWRObject
+ (size_t)sampleSize;
@end
@implementation UWRObsAbb
+ (size_t)sampleSize { return sizeof uwrosv2_abb_sample_frame; }
@end
#endif
