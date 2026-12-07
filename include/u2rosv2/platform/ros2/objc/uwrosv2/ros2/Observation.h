#ifndef UWROSV2_OBJC_ROS2_OBSERVATION_H
#define UWROSV2_OBJC_ROS2_OBSERVATION_H
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/ros2/observation.h>
static const uint8_t uwrosv2_ros2_sample_frame[] = {
    0x00, 0x01, 0x00, 0x00, 0xfe, 0xff, 0xff, 0xff, 0x00, 0xa3, 0xe1, 0x11
};
static inline size_t uwrosv2_ros2_encode_sample(uint8_t *dst, size_t cap) {
    if (!dst || cap < sizeof uwrosv2_ros2_sample_frame) return 0;
    memcpy(dst, uwrosv2_ros2_sample_frame, sizeof uwrosv2_ros2_sample_frame);
    return sizeof uwrosv2_ros2_sample_frame;
}
@interface UWRObsRos2 : UWRObject
+ (size_t)sampleSize;
@end
@implementation UWRObsRos2
+ (size_t)sampleSize { return sizeof uwrosv2_ros2_sample_frame; }
@end
#endif
