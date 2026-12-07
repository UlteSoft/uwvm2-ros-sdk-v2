#ifndef UWROSV2_OBJCPP_FLEXIV_OBSERVATION_HH
#define UWROSV2_OBJCPP_FLEXIV_OBSERVATION_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/flexiv/observation.hpp>
@interface UWRObsFlexivCpp : UWRObject
+ (uint32_t)ready;
@end
@implementation UWRObsFlexivCpp
+ (uint32_t)ready { return 1u; }
@end
#endif
