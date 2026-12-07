#ifndef UWROSV2_OBJC_ROS1_OBSERVATION_H
#define UWROSV2_OBJC_ROS1_OBSERVATION_H
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/ros1/observation.h>
static const uint8_t uwrosv2_ros1_sample_frame[] = {
    0x2d, 0x01, 0x00, 0x00, 0x80, 0x17, 0xb4, 0x2c
};
static inline size_t uwrosv2_ros1_encode_sample(uint8_t *dst, size_t cap) {
    if (!dst || cap < sizeof uwrosv2_ros1_sample_frame) return 0;
    memcpy(dst, uwrosv2_ros1_sample_frame, sizeof uwrosv2_ros1_sample_frame);
    return sizeof uwrosv2_ros1_sample_frame;
}
@interface UWRObsRos1 : UWRObject
+ (size_t)sampleSize;
@end
@implementation UWRObsRos1
+ (size_t)sampleSize { return sizeof uwrosv2_ros1_sample_frame; }
@end
#endif
