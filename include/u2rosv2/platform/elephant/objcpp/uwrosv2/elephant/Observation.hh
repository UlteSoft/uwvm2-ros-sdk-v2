#ifndef UWROSV2_OBJCPP_ELEPHANT_OBSERVATION_HH
#define UWROSV2_OBJCPP_ELEPHANT_OBSERVATION_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/elephant/observation.hpp>
@interface UWRObsElephantCpp : UWRObject
+ (uint32_t)ready;
@end
@implementation UWRObsElephantCpp
+ (uint32_t)ready { return 1u; }
@end
#endif
