#ifndef UWROSV2_OBJCPP_UNITREE_OBSERVATION_HH
#define UWROSV2_OBJCPP_UNITREE_OBSERVATION_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/unitree/observation.hpp>
@interface UWRObsUnitreeCpp : UWRObject
+ (uint32_t)ready;
@end
@implementation UWRObsUnitreeCpp
+ (uint32_t)ready { return 1u; }
@end
#endif
