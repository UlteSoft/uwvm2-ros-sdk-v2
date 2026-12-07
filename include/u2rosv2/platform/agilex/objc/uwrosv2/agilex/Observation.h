#ifndef UWROSV2_OBJC_AGILEX_OBSERVATION_H
#define UWROSV2_OBJC_AGILEX_OBSERVATION_H
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/agilex/observation.h>
static const uint8_t uwrosv2_agilex_sample_frame[] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x60, 0x52, 0x40, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x20, 0x48, 0x40,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xf8, 0xbf, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00
};
static inline size_t uwrosv2_agilex_encode_sample(uint8_t *dst, size_t cap) {
    if (!dst || cap < sizeof uwrosv2_agilex_sample_frame) return 0;
    memcpy(dst, uwrosv2_agilex_sample_frame, sizeof uwrosv2_agilex_sample_frame);
    return sizeof uwrosv2_agilex_sample_frame;
}
@interface UWRObsAgilex : UWRObject
+ (size_t)sampleSize;
@end
@implementation UWRObsAgilex
+ (size_t)sampleSize { return sizeof uwrosv2_agilex_sample_frame; }
@end
#endif
