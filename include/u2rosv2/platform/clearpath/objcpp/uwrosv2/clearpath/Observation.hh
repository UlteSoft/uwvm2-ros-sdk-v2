#ifndef UWROSV2_OBJCPP_CLEARPATH_OBSERVATION_HH
#define UWROSV2_OBJCPP_CLEARPATH_OBSERVATION_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/clearpath/observation.hpp>
@interface UWRObsClearpathCpp : UWRObject
+ (uint32_t)ready;
@end
@implementation UWRObsClearpathCpp
+ (uint32_t)ready { return 1u; }
@end
#endif
