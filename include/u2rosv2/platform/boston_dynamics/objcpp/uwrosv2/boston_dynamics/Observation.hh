#ifndef UWROSV2_OBJCPP_BOSTON_DYNAMICS_OBSERVATION_HH
#define UWROSV2_OBJCPP_BOSTON_DYNAMICS_OBSERVATION_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/boston_dynamics/observation.hpp>
@interface UWRObsBostonDynamicsCpp : UWRObject
+ (uint32_t)ready;
@end
@implementation UWRObsBostonDynamicsCpp
+ (uint32_t)ready { return 1u; }
@end
#endif
