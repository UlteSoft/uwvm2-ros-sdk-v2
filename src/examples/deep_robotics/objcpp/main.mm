// Complete deep_robotics Objective-C++ example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/deep_robotics/Robot.hh>

extern "C" void _start(void) {
    UWRObsDeepRoboticsCpp *obsObj = [UWRObsDeepRoboticsCpp create];
    if (!obsObj || [UWRObsDeepRoboticsCpp ready] != 1u) __builtin_trap();
    if ([UWRRobotDeepRoboticsCpp hostVersion] != [UWRRobotDeepRoboticsCpp defaultVersion]) __builtin_trap();
    if ([UWRRobotDeepRoboticsCpp hostProfile] != [UWRRobotDeepRoboticsCpp defaultProfileId]) __builtin_trap();
    if ([UWRRobotDeepRoboticsCpp wireTypeCount] != 44u || [UWRRobotDeepRoboticsCpp officialRecordCount] != 44u || [UWRRobotDeepRoboticsCpp routeCount] != 435u) __builtin_trap();
    if ([UWRRobotDeepRoboticsCpp hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoDeepRoboticsCpp hasNativeMethod:"Sender::SendCmd"] != 1 || [UWRMujocoDeepRoboticsCpp hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotDeepRoboticsCpp verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRRobotDeepRoboticsCpp verifyAll] != 1 || [UWRMujocoDeepRoboticsCpp verifyProtocol] != 1 || [UWRMujocoDeepRoboticsCpp submitBytes] != 288u) __builtin_trap();
    if ([UWRDeepRoboticsGaitModeClientCpp validateRoundTrip] != 1 || [UWRDeepRoboticsGaitModeClientCpp setLocomotionGaitDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRDeepRoboticsJointTorqueClientCpp validateRoundTrip] != 1 || [UWRDeepRoboticsJointTorqueClientCpp sendLegJointCommandDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRDeepRoboticsPayloadIoClientCpp validateRoundTrip] != 1 || [UWRDeepRoboticsPayloadIoClientCpp configurePayloadRailsDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRDeepRoboticsStateTelemetryClientCpp validateRoundTrip] != 1 || [UWRDeepRoboticsStateTelemetryClientCpp decodeImuAndContactDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
