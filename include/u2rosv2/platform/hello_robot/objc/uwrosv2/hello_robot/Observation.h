#ifndef UWROSV2_OBJC_HELLO_ROBOT_OBSERVATION_H
#define UWROSV2_OBJC_HELLO_ROBOT_OBSERVATION_H
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/hello_robot/observation.h>
static const uint8_t uwrosv2_hello_robot_sample_frame[] = {
    0x00, 0x00, 0x00, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x18, 0x41,
    0x88, 0xff, 0x00, 0x00, 0x00, 0x00, 0x01, 0x02, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x78, 0x56, 0x34, 0x12, 0x00, 0x00, 0x00, 0x00
};
static inline size_t uwrosv2_hello_robot_encode_sample(uint8_t *dst, size_t cap) {
    if (!dst || cap < sizeof uwrosv2_hello_robot_sample_frame) return 0;
    memcpy(dst, uwrosv2_hello_robot_sample_frame, sizeof uwrosv2_hello_robot_sample_frame);
    return sizeof uwrosv2_hello_robot_sample_frame;
}
@interface UWRObsHelloRobot : UWRObject
+ (size_t)sampleSize;
@end
@implementation UWRObsHelloRobot
+ (size_t)sampleSize { return sizeof uwrosv2_hello_robot_sample_frame; }
@end
#endif
