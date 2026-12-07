#ifndef UWROSV2_OBJC_BOOSTER_OBSERVATION_H
#define UWROSV2_OBJC_BOOSTER_OBSERVATION_H
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/booster/observation.h>
static const uint8_t uwrosv2_booster_sample_frame[] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x80, 0x3e,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xc0, 0xbf,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x1c, 0x41,
    0x00, 0x00, 0x00, 0x00
};
static inline size_t uwrosv2_booster_encode_sample(uint8_t *dst, size_t cap) {
    if (!dst || cap < sizeof uwrosv2_booster_sample_frame) return 0;
    memcpy(dst, uwrosv2_booster_sample_frame, sizeof uwrosv2_booster_sample_frame);
    return sizeof uwrosv2_booster_sample_frame;
}
@interface UWRObsBooster : UWRObject
+ (size_t)sampleSize;
@end
@implementation UWRObsBooster
+ (size_t)sampleSize { return sizeof uwrosv2_booster_sample_frame; }
@end
#endif
