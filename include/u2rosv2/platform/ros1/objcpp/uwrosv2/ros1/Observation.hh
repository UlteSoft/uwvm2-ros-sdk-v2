#ifndef UWROSV2_OBJCPP_ROS1_OBSERVATION_HH
#define UWROSV2_OBJCPP_ROS1_OBSERVATION_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/ros1/observation.hpp>
@interface UWRObsRos1Cpp : UWRObject
+ (uint32_t)ready;
@end
@implementation UWRObsRos1Cpp
+ (uint32_t)ready { return 1u; }
@end
#endif
