#ifndef UWROSV2_OBJCPP_UNIVERSAL_ROBOTS_OBSERVATION_HH
#define UWROSV2_OBJCPP_UNIVERSAL_ROBOTS_OBSERVATION_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/universal_robots/observation.hpp>
@interface UWRObsUniversalRobotsCpp : UWRObject
+ (uint32_t)ready;
@end
@implementation UWRObsUniversalRobotsCpp
+ (uint32_t)ready { return 1u; }
@end
#endif
