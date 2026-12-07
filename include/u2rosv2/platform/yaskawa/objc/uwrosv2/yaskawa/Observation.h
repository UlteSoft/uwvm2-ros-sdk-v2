#ifndef UWROSV2_OBJC_YASKAWA_OBSERVATION_H
#define UWROSV2_OBJC_YASKAWA_OBSERVATION_H
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/yaskawa/observation.h>
static const uint8_t uwrosv2_yaskawa_sample_frame[] = {
    0x00, 0x01, 0x00, 0x00, 0x03, 0x04, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00,
    0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00, 0xfe, 0xff, 0xff, 0xff,
    0xff, 0xff, 0xff, 0xff, 0xe8, 0x03, 0x00, 0x00
};
static inline size_t uwrosv2_yaskawa_encode_sample(uint8_t *dst, size_t cap) {
    if (!dst || cap < sizeof uwrosv2_yaskawa_sample_frame) return 0;
    memcpy(dst, uwrosv2_yaskawa_sample_frame, sizeof uwrosv2_yaskawa_sample_frame);
    return sizeof uwrosv2_yaskawa_sample_frame;
}
@interface UWRObsYaskawa : UWRObject
+ (size_t)sampleSize;
@end
@implementation UWRObsYaskawa
+ (size_t)sampleSize { return sizeof uwrosv2_yaskawa_sample_frame; }
@end
#endif
