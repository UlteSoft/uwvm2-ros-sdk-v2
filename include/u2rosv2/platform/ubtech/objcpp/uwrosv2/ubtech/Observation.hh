#ifndef UWROSV2_OBJCPP_UBTECH_OBSERVATION_HH
#define UWROSV2_OBJCPP_UBTECH_OBSERVATION_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/ubtech/observation.hpp>
@interface UWRObsUbtechCpp : UWRObject
+ (uint32_t)ready;
@end
@implementation UWRObsUbtechCpp
+ (uint32_t)ready { return 1u; }
@end
#endif
