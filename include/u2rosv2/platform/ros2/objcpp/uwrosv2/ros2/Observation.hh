#ifndef UWROSV2_OBJCPP_ROS2_OBSERVATION_HH
#define UWROSV2_OBJCPP_ROS2_OBSERVATION_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/ros2/observation.hpp>
@interface UWRObsRos2Cpp : UWRObject
+ (uint32_t)ready;
@end
@implementation UWRObsRos2Cpp
+ (uint32_t)ready { return 1u; }
@end
#endif
