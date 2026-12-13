// Complete nvidia Objective-C example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/nvidia/Robot.h>

void _start(void) {
    // Step 1: Allocate runtime-managed observation instance.
    UWRObsNvidia *obsObj = [UWRObsNvidia create];
    if (!obsObj || [UWRObsNvidia sampleSize] != 44u) __builtin_trap();
    // Step 2: Check host extension version and active profile.
    if ([UWRRobotNvidia hostVersion] != [UWRRobotNvidia defaultVersion]) __builtin_trap();
    if ([UWRRobotNvidia hostProfile] != [UWRRobotNvidia defaultProfileId]) __builtin_trap();
    // Step 3: Verify observation decode/encode round-trip, DriverEnvelope, wire transcoding, parity & AGP\1.
    if ([UWRRobotNvidia verifyObservationRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotNvidia verifyDriverEnvelope] != 1) __builtin_trap();
    if ([UWRRobotNvidia verifyWireRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotNvidia wireTypeCount] != 1u || [UWRRobotNvidia officialRecordCount] != 19u || [UWRRobotNvidia routeCount] != 3u) __builtin_trap();
    if ([UWRRobotNvidia hasOfficialRecord:"isaac_ros_nova_interfaces/EncoderTicks"] != 1) __builtin_trap();
    if ([UWRRobotNvidia hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoNvidia hasNativeMethod:"NovaNode::OnConfigure"] != 1 || [UWRMujocoNvidia hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotNvidia verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRMujocoNvidia verifyProtocol] != 1 || [UWRMujocoNvidia submitBytes] != 288u) __builtin_trap();
    if ([UWRNovaSystemLifecycleClient validateSample] != 1 || [UWRNovaSystemLifecycleClient activateNovaManagerDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRNovaOdometryNavClient validateSample] != 1 || [UWRNovaOdometryNavClient sendCarterTwistCommandDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRNovaHawkSensorSyncClient validateSample] != 1 || [UWRNovaHawkSensorSyncClient configureHawkPtpSyncDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRNovaHealthTelemetryClient validateSample] != 1 || [UWRNovaHealthTelemetryClient decodeEncoderTicksDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
