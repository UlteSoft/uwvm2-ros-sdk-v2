#ifndef UWROSV2_OBJCPP_NVIDIA_OBSERVATION_HH
#define UWROSV2_OBJCPP_NVIDIA_OBSERVATION_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/nvidia/observation.hpp>
@interface UWRObsNvidiaCpp : UWRObject
+ (uint32_t)ready;
@end
@implementation UWRObsNvidiaCpp
+ (uint32_t)ready { return 1u; }
@end
#endif
