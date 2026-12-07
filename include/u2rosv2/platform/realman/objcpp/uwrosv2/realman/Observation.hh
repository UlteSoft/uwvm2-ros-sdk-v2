#ifndef UWROSV2_OBJCPP_REALMAN_OBSERVATION_HH
#define UWROSV2_OBJCPP_REALMAN_OBSERVATION_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/realman/observation.hpp>
@interface UWRObsRealmanCpp : UWRObject
+ (uint32_t)ready;
@end
@implementation UWRObsRealmanCpp
+ (uint32_t)ready { return 1u; }
@end
#endif
