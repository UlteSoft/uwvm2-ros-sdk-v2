#ifndef UWROSV2_OBJC_ROBOTIS_OBSERVATION_H
#define UWROSV2_OBJC_ROBOTIS_OBSERVATION_H
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/robotis/observation.h>
static const uint8_t uwrosv2_robotis_sample_frame[] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x05, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x03, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x97, 0xff, 0xff, 0xff, 0x2c, 0x01, 0x00, 0x00, 0x00, 0x00, 0x44,
    0x41
};
static inline size_t uwrosv2_robotis_encode_sample(uint8_t *dst, size_t cap) {
    if (!dst || cap < sizeof uwrosv2_robotis_sample_frame) return 0;
    memcpy(dst, uwrosv2_robotis_sample_frame, sizeof uwrosv2_robotis_sample_frame);
    return sizeof uwrosv2_robotis_sample_frame;
}
@interface UWRObsRobotis : UWRObject
+ (size_t)sampleSize;
@end
@implementation UWRObsRobotis
+ (size_t)sampleSize { return sizeof uwrosv2_robotis_sample_frame; }
@end
#endif
