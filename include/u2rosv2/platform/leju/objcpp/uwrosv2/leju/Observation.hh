#ifndef UWROSV2_OBJCPP_LEJU_OBSERVATION_HH
#define UWROSV2_OBJCPP_LEJU_OBSERVATION_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/leju/observation.hpp>
@interface UWRObsLejuCpp : UWRObject
+ (uint32_t)ready;
@end
@implementation UWRObsLejuCpp
+ (uint32_t)ready { return 1u; }
@end
#endif
