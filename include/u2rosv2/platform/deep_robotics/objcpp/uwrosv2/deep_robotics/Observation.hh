#ifndef UWROSV2_OBJCPP_DEEP_ROBOTICS_OBSERVATION_HH
#define UWROSV2_OBJCPP_DEEP_ROBOTICS_OBSERVATION_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/deep_robotics/observation.hpp>
@interface UWRObsDeepRoboticsCpp : UWRObject
+ (uint32_t)ready;
@end
@implementation UWRObsDeepRoboticsCpp
+ (uint32_t)ready { return 1u; }
@end
#endif
