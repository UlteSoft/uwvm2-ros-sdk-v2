#ifndef UWROSV2_OBJC_UNIVERSAL_ROBOTS_OBSERVATION_H
#define UWROSV2_OBJC_UNIVERSAL_ROBOTS_OBSERVATION_H
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/universal_robots/observation.h>
static const uint8_t uwrosv2_universal_robots_sample_frame[] = {
    0x00, 0x01, 0x00, 0x00, 0x03
};
static inline size_t uwrosv2_universal_robots_encode_sample(uint8_t *dst, size_t cap) {
    if (!dst || cap < sizeof uwrosv2_universal_robots_sample_frame) return 0;
    memcpy(dst, uwrosv2_universal_robots_sample_frame, sizeof uwrosv2_universal_robots_sample_frame);
    return sizeof uwrosv2_universal_robots_sample_frame;
}
@interface UWRObsUniversalRobots : UWRObject
+ (size_t)sampleSize;
@end
@implementation UWRObsUniversalRobots
+ (size_t)sampleSize { return sizeof uwrosv2_universal_robots_sample_frame; }
@end
#endif
