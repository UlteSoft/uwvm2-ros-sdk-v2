// Complete agilex Objective-C++ example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/agilex/Robot.hh>

extern "C" void _start(void) {
    UWRObsAgilexCpp *obsObj = [UWRObsAgilexCpp create];
    if (!obsObj || [UWRObsAgilexCpp ready] != 1u) __builtin_trap();
    if ([UWRRobotAgilexCpp hostVersion] != [UWRRobotAgilexCpp defaultVersion]) __builtin_trap();
    if ([UWRRobotAgilexCpp hostProfile] != [UWRRobotAgilexCpp defaultProfileId]) __builtin_trap();
    if ([UWRRobotAgilexCpp wireTypeCount] != 20u || [UWRRobotAgilexCpp officialRecordCount] != 20u || [UWRRobotAgilexCpp routeCount] != 89u) __builtin_trap();
    if ([UWRRobotAgilexCpp hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoAgilexCpp hasNativeMethod:"ScoutBase::Connect"] != 1 || [UWRMujocoAgilexCpp hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotAgilexCpp verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRRobotAgilexCpp verifyAll] != 1 || [UWRMujocoAgilexCpp verifyProtocol] != 1 || [UWRMujocoAgilexCpp submitBytes] != 288u) __builtin_trap();
    if ([UWRAgilexChassisModeClientCpp validateRoundTrip] != 1 || [UWRAgilexChassisModeClientCpp enableCanControlModeDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRAgilexMobilityArmClientCpp validateRoundTrip] != 1 || [UWRAgilexMobilityArmClientCpp sendMotionTwistOrJointDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRAgilexPiperGripperClientCpp validateRoundTrip] != 1 || [UWRAgilexPiperGripperClientCpp setGripperAndLightsDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRAgilexPlatformTelemetryClientCpp validateRoundTrip] != 1 || [UWRAgilexPlatformTelemetryClientCpp decodeBmsAndMotionDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
