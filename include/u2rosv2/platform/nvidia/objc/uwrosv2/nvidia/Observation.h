#ifndef UWROSV2_OBJC_NVIDIA_OBSERVATION_H
#define UWROSV2_OBJC_NVIDIA_OBSERVATION_H
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/nvidia/observation.h>
static const uint8_t uwrosv2_nvidia_sample_frame[] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x06, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00,
    0x78, 0x56, 0x34, 0x12, 0xb1, 0xcb, 0x74, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x05, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00
};
static inline size_t uwrosv2_nvidia_encode_sample(uint8_t *dst, size_t cap) {
    if (!dst || cap < sizeof uwrosv2_nvidia_sample_frame) return 0;
    memcpy(dst, uwrosv2_nvidia_sample_frame, sizeof uwrosv2_nvidia_sample_frame);
    return sizeof uwrosv2_nvidia_sample_frame;
}
@interface UWRObsNvidia : UWRObject
+ (size_t)sampleSize;
@end
@implementation UWRObsNvidia
+ (size_t)sampleSize { return sizeof uwrosv2_nvidia_sample_frame; }
@end
#endif
