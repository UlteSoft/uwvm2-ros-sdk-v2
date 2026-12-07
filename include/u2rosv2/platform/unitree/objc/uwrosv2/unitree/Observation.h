#ifndef UWROSV2_OBJC_UNITREE_OBSERVATION_H
#define UWROSV2_OBJC_UNITREE_OBSERVATION_H
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/unitree/observation.h>
static const uint8_t uwrosv2_unitree_sample_frame[] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x55, 0x1e, 0xfb, 0xff, 0xff,
    0x2a, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x8c, 0x0f, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static inline size_t uwrosv2_unitree_encode_sample(uint8_t *dst, size_t cap) {
    if (!dst || cap < sizeof uwrosv2_unitree_sample_frame) return 0;
    memcpy(dst, uwrosv2_unitree_sample_frame, sizeof uwrosv2_unitree_sample_frame);
    return sizeof uwrosv2_unitree_sample_frame;
}
@interface UWRObsUnitree : UWRObject
+ (size_t)sampleSize;
@end
@implementation UWRObsUnitree
+ (size_t)sampleSize { return sizeof uwrosv2_unitree_sample_frame; }
@end
#endif
