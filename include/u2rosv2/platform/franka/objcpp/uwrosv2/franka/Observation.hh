#ifndef UWROSV2_OBJCPP_FRANKA_OBSERVATION_HH
#define UWROSV2_OBJCPP_FRANKA_OBSERVATION_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/franka/observation.hpp>
@interface UWRObsFrankaCpp : UWRObject
+ (uint32_t)ready;
@end
@implementation UWRObsFrankaCpp
+ (uint32_t)ready { return 1u; }
@end
#endif
