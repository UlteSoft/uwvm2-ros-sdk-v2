#ifndef UWROSV2_OBJC_PAL_OBSERVATION_H
#define UWROSV2_OBJC_PAL_OBSERVATION_H
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/pal/observation.h>
static const uint8_t uwrosv2_pal_sample_frame[] = {
    0x03, 0x00, 0x00, 0x87, 0x42
};
static inline size_t uwrosv2_pal_encode_sample(uint8_t *dst, size_t cap) {
    if (!dst || cap < sizeof uwrosv2_pal_sample_frame) return 0;
    memcpy(dst, uwrosv2_pal_sample_frame, sizeof uwrosv2_pal_sample_frame);
    return sizeof uwrosv2_pal_sample_frame;
}
@interface UWRObsPal : UWRObject
+ (size_t)sampleSize;
@end
@implementation UWRObsPal
+ (size_t)sampleSize { return sizeof uwrosv2_pal_sample_frame; }
@end
#endif
