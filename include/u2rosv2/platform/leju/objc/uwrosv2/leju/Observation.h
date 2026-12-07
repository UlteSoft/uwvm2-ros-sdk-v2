#ifndef UWROSV2_OBJC_LEJU_OBSERVATION_H
#define UWROSV2_OBJC_LEJU_OBSERVATION_H
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/leju/observation.h>
static const uint8_t uwrosv2_leju_sample_frame[] = {
    0x00, 0x6e, 0xbe, 0x00, 0x00, 0xcc, 0xf7, 0xff, 0xff, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x41, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0xfd, 0xff, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static inline size_t uwrosv2_leju_encode_sample(uint8_t *dst, size_t cap) {
    if (!dst || cap < sizeof uwrosv2_leju_sample_frame) return 0;
    memcpy(dst, uwrosv2_leju_sample_frame, sizeof uwrosv2_leju_sample_frame);
    return sizeof uwrosv2_leju_sample_frame;
}
@interface UWRObsLeju : UWRObject
+ (size_t)sampleSize;
@end
@implementation UWRObsLeju
+ (size_t)sampleSize { return sizeof uwrosv2_leju_sample_frame; }
@end
#endif
