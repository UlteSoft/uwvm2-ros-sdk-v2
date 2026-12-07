#ifndef UWROSV2_OBJCPP_DOOSAN_OBSERVATION_HH
#define UWROSV2_OBJCPP_DOOSAN_OBSERVATION_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/doosan/observation.hpp>
@interface UWRObsDoosanCpp : UWRObject
+ (uint32_t)ready;
@end
@implementation UWRObsDoosanCpp
+ (uint32_t)ready { return 1u; }
@end
#endif
