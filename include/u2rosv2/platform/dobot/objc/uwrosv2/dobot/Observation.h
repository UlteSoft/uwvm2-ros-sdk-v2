#ifndef UWROSV2_OBJC_DOBOT_OBSERVATION_H
#define UWROSV2_OBJC_DOBOT_OBSERVATION_H
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/dobot/observation.h>
static const uint8_t uwrosv2_dobot_sample_frame[] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x01
};
static inline size_t uwrosv2_dobot_encode_sample(uint8_t *dst, size_t cap) {
    if (!dst || cap < sizeof uwrosv2_dobot_sample_frame) return 0;
    memcpy(dst, uwrosv2_dobot_sample_frame, sizeof uwrosv2_dobot_sample_frame);
    return sizeof uwrosv2_dobot_sample_frame;
}
@interface UWRObsDobot : UWRObject
+ (size_t)sampleSize;
@end
@implementation UWRObsDobot
+ (size_t)sampleSize { return sizeof uwrosv2_dobot_sample_frame; }
@end
#endif
