// Complete limx Objective-C example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/limx/Robot.h>

void _start(void) {
    // Step 1: Allocate runtime-managed observation instance.
    UWRObsLimx *obsObj = [UWRObsLimx create];
    if (!obsObj || [UWRObsLimx sampleSize] != 38u) __builtin_trap();
    // Step 2: Check host extension version and active profile.
    if ([UWRRobotLimx hostVersion] != [UWRRobotLimx defaultVersion]) __builtin_trap();
    if ([UWRRobotLimx hostProfile] != [UWRRobotLimx defaultProfileId]) __builtin_trap();
    // Step 3: Verify observation decode/encode round-trip, DriverEnvelope, wire transcoding, parity & AGP\1.
    if ([UWRRobotLimx verifyObservationRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotLimx verifyDriverEnvelope] != 1) __builtin_trap();
    if ([UWRRobotLimx verifyWireRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotLimx wireTypeCount] != 1u || [UWRRobotLimx officialRecordCount] != 18u || [UWRRobotLimx routeCount] != 6u) __builtin_trap();
    if ([UWRRobotLimx hasOfficialRecord:"limxsdk::msg::perception_msgs::HeightEstimateResult"] != 1) __builtin_trap();
    if ([UWRRobotLimx hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoLimx hasNativeMethod:"PointFoot::getInstance"] != 1 || [UWRMujocoLimx hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotLimx verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRMujocoLimx verifyProtocol] != 1 || [UWRMujocoLimx submitBytes] != 288u) __builtin_trap();
    if ([UWRLimxStandLifecycleClient validateSample] != 1 || [UWRLimxStandLifecycleClient switchLocomotionModeDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRLimxLowLevelMotorClient validateSample] != 1 || [UWRLimxLowLevelMotorClient publishRobotCmdDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRLimxImuCalibrationClient validateSample] != 1 || [UWRLimxImuCalibrationClient triggerPerceptionAndCalibDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRLimxDiagnosticTelemetryClient validateSample] != 1 || [UWRLimxDiagnosticTelemetryClient decodeHeightAndDiagDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
