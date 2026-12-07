#ifndef UWROSV2_OBJCPP_DOBOT_OBSERVATION_HH
#define UWROSV2_OBJCPP_DOBOT_OBSERVATION_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/dobot/observation.hpp>
@interface UWRObsDobotCpp : UWRObject
+ (uint32_t)ready;
@end
@implementation UWRObsDobotCpp
+ (uint32_t)ready { return 1u; }
@end
#endif
