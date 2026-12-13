// Complete nvidia-isaac-ros Objective-C++ example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/nvidia_isaac_ros/Robot.hh>

extern "C" void _start(void) {
    UWRObsNvidiaIsaacRosCpp *obsObj = [UWRObsNvidiaIsaacRosCpp create];
    if (!obsObj || [UWRObsNvidiaIsaacRosCpp ready] != 1u) __builtin_trap();
    if ([UWRRobotNvidiaIsaacRosCpp hostVersion] != [UWRRobotNvidiaIsaacRosCpp defaultVersion]) __builtin_trap();
    if ([UWRRobotNvidiaIsaacRosCpp hostProfile] != [UWRRobotNvidiaIsaacRosCpp defaultProfileId]) __builtin_trap();
    if ([UWRRobotNvidiaIsaacRosCpp wireTypeCount] != 1u || [UWRRobotNvidiaIsaacRosCpp officialRecordCount] != 18u || [UWRRobotNvidiaIsaacRosCpp routeCount] != 3u) __builtin_trap();
    if ([UWRRobotNvidiaIsaacRosCpp hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoNvidiaIsaacRosCpp hasNativeMethod:"NitrosNode::onConfigure"] != 1 || [UWRMujocoNvidiaIsaacRosCpp hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotNvidiaIsaacRosCpp verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRRobotNvidiaIsaacRosCpp verifyAll] != 1 || [UWRMujocoNvidiaIsaacRosCpp verifyProtocol] != 1 || [UWRMujocoNvidiaIsaacRosCpp submitBytes] != 288u) __builtin_trap();
    if ([UWRNitrosGraphLifecycleClientCpp validateRoundTrip] != 1 || [UWRNitrosGraphLifecycleClientCpp activateNitrosPipelineDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRVisualSlamTrackingClientCpp validateRoundTrip] != 1 || [UWRVisualSlamTrackingClientCpp runVisualSlamResetDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRNvbloxReconstructionClientCpp validateRoundTrip] != 1 || [UWRNvbloxReconstructionClientCpp updateNvbloxEsdfSliceDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRNitrosPerfTelemetryClientCpp validateRoundTrip] != 1 || [UWRNitrosPerfTelemetryClientCpp decodeTensorAndSlamMetricsDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
