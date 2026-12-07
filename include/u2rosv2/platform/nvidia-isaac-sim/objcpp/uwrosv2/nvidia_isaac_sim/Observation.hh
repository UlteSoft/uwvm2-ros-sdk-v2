#ifndef UWROSV2_OBJCPP_NVIDIA_ISAAC_SIM_OBSERVATION_HH
#define UWROSV2_OBJCPP_NVIDIA_ISAAC_SIM_OBSERVATION_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/nvidia_isaac_sim/observation.hpp>
@interface UWRObsNvidiaIsaacSimCpp : UWRObject
+ (uint32_t)ready;
@end
@implementation UWRObsNvidiaIsaacSimCpp
+ (uint32_t)ready { return 1u; }
@end
#endif
