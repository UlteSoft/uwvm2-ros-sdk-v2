#ifndef UWROSV2_OBJCPP_FOURIER_OBSERVATION_HH
#define UWROSV2_OBJCPP_FOURIER_OBSERVATION_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/fourier/observation.hpp>
@interface UWRObsFourierCpp : UWRObject
+ (uint32_t)ready;
@end
@implementation UWRObsFourierCpp
+ (uint32_t)ready { return 1u; }
@end
#endif
