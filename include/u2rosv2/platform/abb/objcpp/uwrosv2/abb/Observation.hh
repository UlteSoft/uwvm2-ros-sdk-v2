#ifndef UWROSV2_OBJCPP_ABB_OBSERVATION_HH
#define UWROSV2_OBJCPP_ABB_OBSERVATION_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/abb/observation.hpp>
@interface UWRObsAbbCpp : UWRObject
+ (uint32_t)ready;
@end
@implementation UWRObsAbbCpp
+ (uint32_t)ready { return 1u; }
@end
#endif
