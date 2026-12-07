#ifndef UWROSV2_OBJCPP_AGIBOT_OBSERVATION_HH
#define UWROSV2_OBJCPP_AGIBOT_OBSERVATION_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/agibot/observation.hpp>
@interface UWRObsAgibotCpp : UWRObject
+ (uint32_t)ready;
@end
@implementation UWRObsAgibotCpp
+ (uint32_t)ready { return 1u; }
@end
#endif
