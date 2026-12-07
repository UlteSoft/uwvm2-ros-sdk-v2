#ifndef UWROSV2_OBJCPP_WASI_OBSERVATION_HH
#define UWROSV2_OBJCPP_WASI_OBSERVATION_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/wasi/observation.hpp>
@interface UWRObsWasiCpp : UWRObject
+ (uint32_t)ready;
@end
@implementation UWRObsWasiCpp
+ (uint32_t)ready { return 1u; }
@end
#endif
