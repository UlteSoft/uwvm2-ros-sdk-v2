// Complete ufactory Objective-C++ example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/ufactory/Robot.hh>

extern "C" void _start(void) {
    UWRObsUfactoryCpp *obsObj = [UWRObsUfactoryCpp create];
    if (!obsObj || [UWRObsUfactoryCpp ready] != 1u) __builtin_trap();
    if ([UWRRobotUfactoryCpp hostVersion] != [UWRRobotUfactoryCpp defaultVersion]) __builtin_trap();
    if ([UWRRobotUfactoryCpp hostProfile] != [UWRRobotUfactoryCpp defaultProfileId]) __builtin_trap();
    if ([UWRRobotUfactoryCpp wireTypeCount] != 1u || [UWRRobotUfactoryCpp officialRecordCount] != 20u || [UWRRobotUfactoryCpp routeCount] != 6u) __builtin_trap();
    if ([UWRRobotUfactoryCpp hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoUfactoryCpp hasNativeMethod:"XArmAPI::motion_enable"] != 1 || [UWRMujocoUfactoryCpp hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotUfactoryCpp verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRRobotUfactoryCpp verifyAll] != 1 || [UWRMujocoUfactoryCpp verifyProtocol] != 1 || [UWRMujocoUfactoryCpp submitBytes] != 288u) __builtin_trap();
    if ([UWRXArmMotionStateClientCpp validateRoundTrip] != 1 || [UWRXArmMotionStateClientCpp enableAndConfigureModeDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRXArmServoMotionClientCpp validateRoundTrip] != 1 || [UWRXArmServoMotionClientCpp sendServoJointSetpointDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRXArmGripperCioClientCpp validateRoundTrip] != 1 || [UWRXArmGripperCioClientCpp controlGripperAndGpioDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRXArmRealtimeTelemetryClientCpp validateRoundTrip] != 1 || [UWRXArmRealtimeTelemetryClientCpp decodeIoAndErrorStateDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
