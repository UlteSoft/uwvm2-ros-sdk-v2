#ifndef UWROSV2_OBJCPP_FANUC_OBSERVATION_HH
#define UWROSV2_OBJCPP_FANUC_OBSERVATION_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/fanuc/observation.hpp>
@interface UWRObsFanucCpp : UWRObject
+ (uint32_t)ready;
@end
@implementation UWRObsFanucCpp
+ (uint32_t)ready { return 1u; }
@end
#endif
