#ifndef UWROSV2_OBJCPP_ROS_OBSERVATION_HH
#define UWROSV2_OBJCPP_ROS_OBSERVATION_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/ros/observation.hpp>
@interface UWRObsRosCpp : UWRObject
+ (uint32_t)ready;
@end
@implementation UWRObsRosCpp
+ (uint32_t)ready { return 1u; }
@end
#endif
