#ifndef UWROSV2_OBJC_DOOSAN_OBSERVATION_H
#define UWROSV2_OBJC_DOOSAN_OBSERVATION_H
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/doosan/observation.h>
static const uint8_t uwrosv2_doosan_sample_frame[] = {
    0x02, 0x00, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00, 0xf9, 0xff, 0xff, 0xff,
    0x06, 0x00, 0x00, 0x00, 0x6a, 0x6f, 0x69, 0x6e, 0x74, 0x30, 0x06, 0x00,
    0x00, 0x00, 0x6a, 0x6f, 0x69, 0x6e, 0x74, 0x31, 0x06, 0x00, 0x00, 0x00,
    0x6a, 0x6f, 0x69, 0x6e, 0x74, 0x32
};
static inline size_t uwrosv2_doosan_encode_sample(uint8_t *dst, size_t cap) {
    if (!dst || cap < sizeof uwrosv2_doosan_sample_frame) return 0;
    memcpy(dst, uwrosv2_doosan_sample_frame, sizeof uwrosv2_doosan_sample_frame);
    return sizeof uwrosv2_doosan_sample_frame;
}
@interface UWRObsDoosan : UWRObject
+ (size_t)sampleSize;
@end
@implementation UWRObsDoosan
+ (size_t)sampleSize { return sizeof uwrosv2_doosan_sample_frame; }
@end
#endif
