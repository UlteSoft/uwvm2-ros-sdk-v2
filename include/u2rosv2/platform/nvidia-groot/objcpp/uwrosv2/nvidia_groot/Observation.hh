#ifndef UWROSV2_OBJCPP_NVIDIA_GROOT_OBSERVATION_HH
#define UWROSV2_OBJCPP_NVIDIA_GROOT_OBSERVATION_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/nvidia_groot/observation.hpp>
@interface UWRObsNvidiaGrootCpp : UWRObject
+ (uint32_t)ready;
@end
@implementation UWRObsNvidiaGrootCpp
+ (uint32_t)ready { return 1u; }
@end
#endif
