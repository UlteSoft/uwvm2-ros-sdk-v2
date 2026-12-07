#ifndef UWROSV2_OBJC_BOSTON_DYNAMICS_OBSERVATION_H
#define UWROSV2_OBJC_BOSTON_DYNAMICS_OBSERVATION_H
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/boston_dynamics/observation.h>
static const uint8_t uwrosv2_boston_dynamics_sample_frame[] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0xbf, 0x00, 0x00, 0xa0, 0x3f, 0x00, 0x00, 0x40, 0x3f
};
static inline size_t uwrosv2_boston_dynamics_encode_sample(uint8_t *dst, size_t cap) {
    if (!dst || cap < sizeof uwrosv2_boston_dynamics_sample_frame) return 0;
    memcpy(dst, uwrosv2_boston_dynamics_sample_frame, sizeof uwrosv2_boston_dynamics_sample_frame);
    return sizeof uwrosv2_boston_dynamics_sample_frame;
}
@interface UWRObsBostonDynamics : UWRObject
+ (size_t)sampleSize;
@end
@implementation UWRObsBostonDynamics
+ (size_t)sampleSize { return sizeof uwrosv2_boston_dynamics_sample_frame; }
@end
#endif
