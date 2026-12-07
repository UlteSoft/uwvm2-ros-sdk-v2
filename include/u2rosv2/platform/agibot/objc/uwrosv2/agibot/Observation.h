#ifndef UWROSV2_OBJC_AGIBOT_OBSERVATION_H
#define UWROSV2_OBJC_AGIBOT_OBSERVATION_H
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/agibot/observation.h>
static const uint8_t uwrosv2_agibot_sample_frame[] = {
    0x00, 0x01, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d,
    0x65, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0xe0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xd0, 0xbf,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xfc, 0x3f, 0x01, 0x01
};
static inline size_t uwrosv2_agibot_encode_sample(uint8_t *dst, size_t cap) {
    if (!dst || cap < sizeof uwrosv2_agibot_sample_frame) return 0;
    memcpy(dst, uwrosv2_agibot_sample_frame, sizeof uwrosv2_agibot_sample_frame);
    return sizeof uwrosv2_agibot_sample_frame;
}
@interface UWRObsAgibot : UWRObject
+ (size_t)sampleSize;
@end
@implementation UWRObsAgibot
+ (size_t)sampleSize { return sizeof uwrosv2_agibot_sample_frame; }
@end
#endif
