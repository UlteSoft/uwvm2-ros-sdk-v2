#ifndef UWROSV2_OBJC_UFACTORY_OBSERVATION_H
#define UWROSV2_OBJC_UFACTORY_OBSERVATION_H
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/ufactory/observation.h>
static const uint8_t uwrosv2_ufactory_sample_frame[] = {
    0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xa0, 0x3f,
    0x00, 0x00, 0x60, 0x40
};
static inline size_t uwrosv2_ufactory_encode_sample(uint8_t *dst, size_t cap) {
    if (!dst || cap < sizeof uwrosv2_ufactory_sample_frame) return 0;
    memcpy(dst, uwrosv2_ufactory_sample_frame, sizeof uwrosv2_ufactory_sample_frame);
    return sizeof uwrosv2_ufactory_sample_frame;
}
@interface UWRObsUfactory : UWRObject
+ (size_t)sampleSize;
@end
@implementation UWRObsUfactory
+ (size_t)sampleSize { return sizeof uwrosv2_ufactory_sample_frame; }
@end
#endif
