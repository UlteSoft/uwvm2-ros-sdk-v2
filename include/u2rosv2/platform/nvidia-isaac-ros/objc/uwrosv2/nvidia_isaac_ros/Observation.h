#ifndef UWROSV2_OBJC_NVIDIA_ISAAC_ROS_OBSERVATION_H
#define UWROSV2_OBJC_NVIDIA_ISAAC_ROS_OBSERVATION_H
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/nvidia_isaac_ros/observation.h>
static const uint8_t uwrosv2_nvidia_isaac_ros_sample_frame[] = {
    0x00, 0x01, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x80, 0x02, 0x00, 0x00
};
static inline size_t uwrosv2_nvidia_isaac_ros_encode_sample(uint8_t *dst, size_t cap) {
    if (!dst || cap < sizeof uwrosv2_nvidia_isaac_ros_sample_frame) return 0;
    memcpy(dst, uwrosv2_nvidia_isaac_ros_sample_frame, sizeof uwrosv2_nvidia_isaac_ros_sample_frame);
    return sizeof uwrosv2_nvidia_isaac_ros_sample_frame;
}
@interface UWRObsNvidiaIsaacRos : UWRObject
+ (size_t)sampleSize;
@end
@implementation UWRObsNvidiaIsaacRos
+ (size_t)sampleSize { return sizeof uwrosv2_nvidia_isaac_ros_sample_frame; }
@end
#endif
