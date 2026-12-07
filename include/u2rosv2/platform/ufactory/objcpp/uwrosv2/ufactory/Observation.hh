#ifndef UWROSV2_OBJCPP_UFACTORY_OBSERVATION_HH
#define UWROSV2_OBJCPP_UFACTORY_OBSERVATION_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/ufactory/observation.hpp>
@interface UWRObsUfactoryCpp : UWRObject
+ (uint32_t)ready;
@end
@implementation UWRObsUfactoryCpp
+ (uint32_t)ready { return 1u; }
@end
#endif
