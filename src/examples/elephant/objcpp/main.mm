// Complete elephant Objective-C++ example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/elephant/Robot.hh>

extern "C" void _start(void) {
    UWRObsElephantCpp *obsObj = [UWRObsElephantCpp create];
    if (!obsObj || [UWRObsElephantCpp ready] != 1u) __builtin_trap();
    if ([UWRRobotElephantCpp hostVersion] != [UWRRobotElephantCpp defaultVersion]) __builtin_trap();
    if ([UWRRobotElephantCpp hostProfile] != [UWRRobotElephantCpp defaultProfileId]) __builtin_trap();
    if ([UWRRobotElephantCpp wireTypeCount] != 196u || [UWRRobotElephantCpp officialRecordCount] != 196u || [UWRRobotElephantCpp routeCount] != 12161u) __builtin_trap();
    if ([UWRRobotElephantCpp hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoElephantCpp hasNativeMethod:"ChassisControl/close"] != 1 || [UWRMujocoElephantCpp hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotElephantCpp verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRRobotElephantCpp verifyAll] != 1 || [UWRMujocoElephantCpp verifyProtocol] != 1 || [UWRMujocoElephantCpp submitBytes] != 288u) __builtin_trap();
    if ([UWRMyCobotPowerServoClientCpp validateRoundTrip] != 1 || [UWRMyCobotPowerServoClientCpp powerOnAndEnableFreshModeDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRMyCobotJointAnglesClientCpp validateRoundTrip] != 1 || [UWRMyCobotJointAnglesClientCpp sendJointAnglesDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRMyCobotGripperPumpClientCpp validateRoundTrip] != 1 || [UWRMyCobotGripperPumpClientCpp controlGripperAndPumpDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRMyCobotStatusTelemetryClientCpp validateRoundTrip] != 1 || [UWRMyCobotStatusTelemetryClientCpp decodePumpAndServoStateDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
