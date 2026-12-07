#ifndef UWROSV2_OBJCPP_BOOSTER_OBSERVATION_HH
#define UWROSV2_OBJCPP_BOOSTER_OBSERVATION_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/booster/observation.hpp>
@interface UWRObsBoosterCpp : UWRObject
+ (uint32_t)ready;
@end
@implementation UWRObsBoosterCpp
+ (uint32_t)ready { return 1u; }
@end
#endif
