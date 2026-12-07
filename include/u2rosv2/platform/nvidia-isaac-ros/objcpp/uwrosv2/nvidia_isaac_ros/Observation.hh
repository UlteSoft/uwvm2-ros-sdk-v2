#ifndef UWROSV2_OBJCPP_NVIDIA_ISAAC_ROS_OBSERVATION_HH
#define UWROSV2_OBJCPP_NVIDIA_ISAAC_ROS_OBSERVATION_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/nvidia_isaac_ros/observation.hpp>
@interface UWRObsNvidiaIsaacRosCpp : UWRObject
+ (uint32_t)ready;
@end
@implementation UWRObsNvidiaIsaacRosCpp
+ (uint32_t)ready { return 1u; }
@end
#endif
