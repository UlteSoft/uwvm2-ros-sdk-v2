#ifndef UWROSV2_OBJC_ROS_OBSERVATION_H
#define UWROSV2_OBJC_ROS_OBSERVATION_H
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/ros/observation.h>
static const uint8_t uwrosv2_ros_sample_frame[] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xe0, 0x3f,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xe0, 0xbf, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0xe0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xe0, 0x3f
};
static inline size_t uwrosv2_ros_encode_sample(uint8_t *dst, size_t cap) {
    if (!dst || cap < sizeof uwrosv2_ros_sample_frame) return 0;
    memcpy(dst, uwrosv2_ros_sample_frame, sizeof uwrosv2_ros_sample_frame);
    return sizeof uwrosv2_ros_sample_frame;
}
@interface UWRObsRos : UWRObject
+ (size_t)sampleSize;
@end
@implementation UWRObsRos
+ (size_t)sampleSize { return sizeof uwrosv2_ros_sample_frame; }
@end
#endif
