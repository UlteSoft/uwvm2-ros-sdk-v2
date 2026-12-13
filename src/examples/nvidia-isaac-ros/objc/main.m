// Complete nvidia-isaac-ros Objective-C example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/nvidia_isaac_ros/Robot.h>

void _start(void) {
    // Step 1: Allocate runtime-managed observation instance.
    UWRObsNvidiaIsaacRos *obsObj = [UWRObsNvidiaIsaacRos create];
    if (!obsObj || [UWRObsNvidiaIsaacRos sampleSize] != 20u) __builtin_trap();
    // Step 2: Check host extension version and active profile.
    if ([UWRRobotNvidiaIsaacRos hostVersion] != [UWRRobotNvidiaIsaacRos defaultVersion]) __builtin_trap();
    if ([UWRRobotNvidiaIsaacRos hostProfile] != [UWRRobotNvidiaIsaacRos defaultProfileId]) __builtin_trap();
    // Step 3: Verify observation decode/encode round-trip, DriverEnvelope, wire transcoding, parity & AGP\1.
    if ([UWRRobotNvidiaIsaacRos verifyObservationRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotNvidiaIsaacRos verifyDriverEnvelope] != 1) __builtin_trap();
    if ([UWRRobotNvidiaIsaacRos verifyWireRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotNvidiaIsaacRos wireTypeCount] != 1u || [UWRRobotNvidiaIsaacRos officialRecordCount] != 18u || [UWRRobotNvidiaIsaacRos routeCount] != 3u) __builtin_trap();
    if ([UWRRobotNvidiaIsaacRos hasOfficialRecord:"isaac_ros_tensor_list_interfaces/TensorShape"] != 1) __builtin_trap();
    if ([UWRRobotNvidiaIsaacRos hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoNvidiaIsaacRos hasNativeMethod:"NitrosNode::onConfigure"] != 1 || [UWRMujocoNvidiaIsaacRos hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotNvidiaIsaacRos verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRMujocoNvidiaIsaacRos verifyProtocol] != 1 || [UWRMujocoNvidiaIsaacRos submitBytes] != 288u) __builtin_trap();
    if ([UWRNitrosGraphLifecycleClient validateSample] != 1 || [UWRNitrosGraphLifecycleClient activateNitrosPipelineDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRVisualSlamTrackingClient validateSample] != 1 || [UWRVisualSlamTrackingClient runVisualSlamResetDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRNvbloxReconstructionClient validateSample] != 1 || [UWRNvbloxReconstructionClient updateNvbloxEsdfSliceDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRNitrosPerfTelemetryClient validateSample] != 1 || [UWRNitrosPerfTelemetryClient decodeTensorAndSlamMetricsDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
