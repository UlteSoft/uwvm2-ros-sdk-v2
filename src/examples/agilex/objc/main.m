// Complete agilex Objective-C example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/agilex/Robot.h>

void _start(void) {
    // Step 1: Allocate runtime-managed observation instance.
    UWRObsAgilex *obsObj = [UWRObsAgilex create];
    if (!obsObj || [UWRObsAgilex sampleSize] != 44u) __builtin_trap();
    // Step 2: Check host extension version and active profile.
    if ([UWRRobotAgilex hostVersion] != [UWRRobotAgilex defaultVersion]) __builtin_trap();
    if ([UWRRobotAgilex hostProfile] != [UWRRobotAgilex defaultProfileId]) __builtin_trap();
    // Step 3: Verify observation decode/encode round-trip, DriverEnvelope, wire transcoding, parity & AGP\1.
    if ([UWRRobotAgilex verifyObservationRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotAgilex verifyDriverEnvelope] != 1) __builtin_trap();
    if ([UWRRobotAgilex verifyWireRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotAgilex wireTypeCount] != 20u || [UWRRobotAgilex officialRecordCount] != 20u || [UWRRobotAgilex routeCount] != 89u) __builtin_trap();
    if ([UWRRobotAgilex hasOfficialRecord:"builtin_interfaces/msg/Time"] != 1) __builtin_trap();
    if ([UWRRobotAgilex hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoAgilex hasNativeMethod:"ScoutBase::Connect"] != 1 || [UWRMujocoAgilex hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotAgilex verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRMujocoAgilex verifyProtocol] != 1 || [UWRMujocoAgilex submitBytes] != 288u) __builtin_trap();
    if ([UWRAgilexChassisModeClient validateSample] != 1 || [UWRAgilexChassisModeClient enableCanControlModeDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRAgilexMobilityArmClient validateSample] != 1 || [UWRAgilexMobilityArmClient sendMotionTwistOrJointDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRAgilexPiperGripperClient validateSample] != 1 || [UWRAgilexPiperGripperClient setGripperAndLightsDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRAgilexPlatformTelemetryClient validateSample] != 1 || [UWRAgilexPlatformTelemetryClient decodeBmsAndMotionDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
