// Complete nvidia-groot Objective-C example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/nvidia_groot/Robot.h>

void _start(void) {
    // Step 1: Allocate runtime-managed observation instance.
    UWRObsNvidiaGroot *obsObj = [UWRObsNvidiaGroot create];
    if (!obsObj || [UWRObsNvidiaGroot sampleSize] != 68u) __builtin_trap();
    // Step 2: Check host extension version and active profile.
    if ([UWRRobotNvidiaGroot hostVersion] != [UWRRobotNvidiaGroot defaultVersion]) __builtin_trap();
    if ([UWRRobotNvidiaGroot hostProfile] != [UWRRobotNvidiaGroot defaultProfileId]) __builtin_trap();
    // Step 3: Verify observation decode/encode round-trip, DriverEnvelope, wire transcoding, parity & AGP\1.
    if ([UWRRobotNvidiaGroot verifyObservationRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotNvidiaGroot verifyDriverEnvelope] != 1) __builtin_trap();
    if ([UWRRobotNvidiaGroot verifyWireRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotNvidiaGroot wireTypeCount] != 1u || [UWRRobotNvidiaGroot officialRecordCount] != 18u || [UWRRobotNvidiaGroot routeCount] != 3u) __builtin_trap();
    if ([UWRRobotNvidiaGroot hasOfficialRecord:"DROID observation.state"] != 1) __builtin_trap();
    if ([UWRRobotNvidiaGroot hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoNvidiaGroot hasNativeMethod:"Gr00tPolicy::load_from_pretrained"] != 1 || [UWRMujocoNvidiaGroot hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotNvidiaGroot verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRMujocoNvidiaGroot verifyProtocol] != 1 || [UWRMujocoNvidiaGroot submitBytes] != 288u) __builtin_trap();
    if ([UWRGrootPolicyLifecycleClient validateSample] != 1 || [UWRGrootPolicyLifecycleClient loadAndWarmupPolicyDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRGrootActionChunkClient validateSample] != 1 || [UWRGrootActionChunkClient validateAndDispatchActionChunkDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRGrootObservationTokenClient validateSample] != 1 || [UWRGrootObservationTokenClient encodeMultiModalObservationDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRGrootInferenceTelemetryClient validateSample] != 1 || [UWRGrootInferenceTelemetryClient monitorPolicyLatencyDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
