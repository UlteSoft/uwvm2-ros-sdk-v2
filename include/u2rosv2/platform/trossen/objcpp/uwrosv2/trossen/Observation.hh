#ifndef UWROSV2_OBJCPP_TROSSEN_OBSERVATION_HH
#define UWROSV2_OBJCPP_TROSSEN_OBSERVATION_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/trossen/observation.hpp>
@interface UWRObsTrossenCpp : UWRObject
+ (uint32_t)ready;
@end
@implementation UWRObsTrossenCpp
+ (uint32_t)ready { return 1u; }
@end
#endif
