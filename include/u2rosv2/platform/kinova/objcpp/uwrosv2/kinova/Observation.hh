#ifndef UWROSV2_OBJCPP_KINOVA_OBSERVATION_HH
#define UWROSV2_OBJCPP_KINOVA_OBSERVATION_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/kinova/observation.hpp>
@interface UWRObsKinovaCpp : UWRObject
+ (uint32_t)ready;
@end
@implementation UWRObsKinovaCpp
+ (uint32_t)ready { return 1u; }
@end
#endif
