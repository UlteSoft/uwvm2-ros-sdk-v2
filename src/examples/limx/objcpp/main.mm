// Complete limx Objective-C++ example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/limx/Robot.hh>

extern "C" void _start(void) {
    UWRObsLimxCpp *obsObj = [UWRObsLimxCpp create];
    if (!obsObj || [UWRObsLimxCpp ready] != 1u) __builtin_trap();
    if ([UWRRobotLimxCpp hostVersion] != [UWRRobotLimxCpp defaultVersion]) __builtin_trap();
    if ([UWRRobotLimxCpp hostProfile] != [UWRRobotLimxCpp defaultProfileId]) __builtin_trap();
    if ([UWRRobotLimxCpp wireTypeCount] != 1u || [UWRRobotLimxCpp officialRecordCount] != 18u || [UWRRobotLimxCpp routeCount] != 6u) __builtin_trap();
    if ([UWRRobotLimxCpp hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoLimxCpp hasNativeMethod:"PointFoot::getInstance"] != 1 || [UWRMujocoLimxCpp hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotLimxCpp verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRRobotLimxCpp verifyAll] != 1 || [UWRMujocoLimxCpp verifyProtocol] != 1 || [UWRMujocoLimxCpp submitBytes] != 288u) __builtin_trap();
    if ([UWRLimxStandLifecycleClientCpp validateRoundTrip] != 1 || [UWRLimxStandLifecycleClientCpp switchLocomotionModeDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRLimxLowLevelMotorClientCpp validateRoundTrip] != 1 || [UWRLimxLowLevelMotorClientCpp publishRobotCmdDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRLimxImuCalibrationClientCpp validateRoundTrip] != 1 || [UWRLimxImuCalibrationClientCpp triggerPerceptionAndCalibDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRLimxDiagnosticTelemetryClientCpp validateRoundTrip] != 1 || [UWRLimxDiagnosticTelemetryClientCpp decodeHeightAndDiagDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
