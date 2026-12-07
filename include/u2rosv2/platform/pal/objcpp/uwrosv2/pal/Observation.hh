#ifndef UWROSV2_OBJCPP_PAL_OBSERVATION_HH
#define UWROSV2_OBJCPP_PAL_OBSERVATION_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/pal/observation.hpp>
@interface UWRObsPalCpp : UWRObject
+ (uint32_t)ready;
@end
@implementation UWRObsPalCpp
+ (uint32_t)ready { return 1u; }
@end
#endif
