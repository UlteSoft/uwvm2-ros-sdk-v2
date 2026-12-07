#ifndef UWROSV2_OBJCPP_ROBOTIS_OBSERVATION_HH
#define UWROSV2_OBJCPP_ROBOTIS_OBSERVATION_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/robotis/observation.hpp>
@interface UWRObsRobotisCpp : UWRObject
+ (uint32_t)ready;
@end
@implementation UWRObsRobotisCpp
+ (uint32_t)ready { return 1u; }
@end
#endif
