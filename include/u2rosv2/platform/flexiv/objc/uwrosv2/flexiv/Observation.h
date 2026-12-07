#ifndef UWROSV2_OBJC_FLEXIV_OBSERVATION_H
#define UWROSV2_OBJC_FLEXIV_OBSERVATION_H
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/flexiv/observation.h>
static const uint8_t uwrosv2_flexiv_sample_frame[] = {
    0x00, 0x01, 0x00, 0x00, 0x06, 0x01
};
static inline size_t uwrosv2_flexiv_encode_sample(uint8_t *dst, size_t cap) {
    if (!dst || cap < sizeof uwrosv2_flexiv_sample_frame) return 0;
    memcpy(dst, uwrosv2_flexiv_sample_frame, sizeof uwrosv2_flexiv_sample_frame);
    return sizeof uwrosv2_flexiv_sample_frame;
}
@interface UWRObsFlexiv : UWRObject
+ (size_t)sampleSize;
@end
@implementation UWRObsFlexiv
+ (size_t)sampleSize { return sizeof uwrosv2_flexiv_sample_frame; }
@end
#endif
