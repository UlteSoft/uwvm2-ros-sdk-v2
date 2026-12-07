#ifndef UWROSV2_OBJCPP_HELLO_ROBOT_OBSERVATION_HH
#define UWROSV2_OBJCPP_HELLO_ROBOT_OBSERVATION_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/hello_robot/observation.hpp>
@interface UWRObsHelloRobotCpp : UWRObject
+ (uint32_t)ready;
@end
@implementation UWRObsHelloRobotCpp
+ (uint32_t)ready { return 1u; }
@end
#endif
