// Complete nvidia-groot Objective-C++ example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/nvidia_groot/Robot.hh>

extern "C" void _start(void) {
    UWRObsNvidiaGrootCpp *obsObj = [UWRObsNvidiaGrootCpp create];
    if (!obsObj || [UWRObsNvidiaGrootCpp ready] != 1u) __builtin_trap();
    if ([UWRRobotNvidiaGrootCpp hostVersion] != [UWRRobotNvidiaGrootCpp defaultVersion]) __builtin_trap();
    if ([UWRRobotNvidiaGrootCpp hostProfile] != [UWRRobotNvidiaGrootCpp defaultProfileId]) __builtin_trap();
    if ([UWRRobotNvidiaGrootCpp wireTypeCount] != 1u || [UWRRobotNvidiaGrootCpp officialRecordCount] != 18u || [UWRRobotNvidiaGrootCpp routeCount] != 3u) __builtin_trap();
    if ([UWRRobotNvidiaGrootCpp hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoNvidiaGrootCpp hasNativeMethod:"Gr00tPolicy::load_from_pretrained"] != 1 || [UWRMujocoNvidiaGrootCpp hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotNvidiaGrootCpp verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRRobotNvidiaGrootCpp verifyAll] != 1 || [UWRMujocoNvidiaGrootCpp verifyProtocol] != 1 || [UWRMujocoNvidiaGrootCpp submitBytes] != 288u) __builtin_trap();
    if ([UWRGrootPolicyLifecycleClientCpp validateRoundTrip] != 1 || [UWRGrootPolicyLifecycleClientCpp loadAndWarmupPolicyDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRGrootActionChunkClientCpp validateRoundTrip] != 1 || [UWRGrootActionChunkClientCpp validateAndDispatchActionChunkDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRGrootObservationTokenClientCpp validateRoundTrip] != 1 || [UWRGrootObservationTokenClientCpp encodeMultiModalObservationDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRGrootInferenceTelemetryClientCpp validateRoundTrip] != 1 || [UWRGrootInferenceTelemetryClientCpp monitorPolicyLatencyDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
