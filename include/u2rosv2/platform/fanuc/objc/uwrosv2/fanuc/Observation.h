#ifndef UWROSV2_OBJC_FANUC_OBSERVATION_H
#define UWROSV2_OBJC_FANUC_OBSERVATION_H
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/fanuc/observation.h>
static const uint8_t uwrosv2_fanuc_sample_frame[] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x20, 0xc0, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x04, 0x41, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0xbe, 0x02, 0x00, 0x00, 0x00
};
static inline size_t uwrosv2_fanuc_encode_sample(uint8_t *dst, size_t cap) {
    if (!dst || cap < sizeof uwrosv2_fanuc_sample_frame) return 0;
    memcpy(dst, uwrosv2_fanuc_sample_frame, sizeof uwrosv2_fanuc_sample_frame);
    return sizeof uwrosv2_fanuc_sample_frame;
}
@interface UWRObsFanuc : UWRObject
+ (size_t)sampleSize;
@end
@implementation UWRObsFanuc
+ (size_t)sampleSize { return sizeof uwrosv2_fanuc_sample_frame; }
@end
#endif
