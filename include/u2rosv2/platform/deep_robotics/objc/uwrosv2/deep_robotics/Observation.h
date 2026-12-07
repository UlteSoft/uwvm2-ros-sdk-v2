#ifndef UWROSV2_OBJC_DEEP_ROBOTICS_OBSERVATION_H
#define UWROSV2_OBJC_DEEP_ROBOTICS_OBSERVATION_H
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/deep_robotics/observation.h>
static const uint8_t uwrosv2_deep_robotics_sample_frame[] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x80, 0x3e, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x40, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0xc0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x18, 0x41
};
static inline size_t uwrosv2_deep_robotics_encode_sample(uint8_t *dst, size_t cap) {
    if (!dst || cap < sizeof uwrosv2_deep_robotics_sample_frame) return 0;
    memcpy(dst, uwrosv2_deep_robotics_sample_frame, sizeof uwrosv2_deep_robotics_sample_frame);
    return sizeof uwrosv2_deep_robotics_sample_frame;
}
@interface UWRObsDeepRobotics : UWRObject
+ (size_t)sampleSize;
@end
@implementation UWRObsDeepRobotics
+ (size_t)sampleSize { return sizeof uwrosv2_deep_robotics_sample_frame; }
@end
#endif
