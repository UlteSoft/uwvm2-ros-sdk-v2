#ifndef UWROSV2_OBJCPP_AGILEX_OBSERVATION_HH
#define UWROSV2_OBJCPP_AGILEX_OBSERVATION_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/agilex/observation.hpp>
@interface UWRObsAgilexCpp : UWRObject
+ (uint32_t)ready;
@end
@implementation UWRObsAgilexCpp
+ (uint32_t)ready { return 1u; }
@end
#endif
