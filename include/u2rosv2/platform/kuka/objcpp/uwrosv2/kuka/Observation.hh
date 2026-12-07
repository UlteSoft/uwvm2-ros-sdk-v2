#ifndef UWROSV2_OBJCPP_KUKA_OBSERVATION_HH
#define UWROSV2_OBJCPP_KUKA_OBSERVATION_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/kuka/observation.hpp>
@interface UWRObsKukaCpp : UWRObject
+ (uint32_t)ready;
@end
@implementation UWRObsKukaCpp
+ (uint32_t)ready { return 1u; }
@end
#endif
