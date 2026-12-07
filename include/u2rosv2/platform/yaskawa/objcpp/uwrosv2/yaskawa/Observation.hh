#ifndef UWROSV2_OBJCPP_YASKAWA_OBSERVATION_HH
#define UWROSV2_OBJCPP_YASKAWA_OBSERVATION_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/yaskawa/observation.hpp>
@interface UWRObsYaskawaCpp : UWRObject
+ (uint32_t)ready;
@end
@implementation UWRObsYaskawaCpp
+ (uint32_t)ready { return 1u; }
@end
#endif
