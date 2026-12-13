// Complete ros Objective-C example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/ros/Robot.h>

void _start(void) {
    // Step 1: Allocate runtime-managed observation instance.
    UWRObsRos *obsObj = [UWRObsRos create];
    if (!obsObj || [UWRObsRos sampleSize] != 36u) __builtin_trap();
    // Step 2: Check host extension version and active profile.
    if ([UWRRobotRos hostVersion] != [UWRRobotRos defaultVersion]) __builtin_trap();
    if ([UWRRobotRos hostProfile] != [UWRRobotRos defaultProfileId]) __builtin_trap();
    // Step 3: Verify observation decode/encode round-trip, DriverEnvelope, wire transcoding, parity & AGP\1.
    if ([UWRRobotRos verifyObservationRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotRos verifyDriverEnvelope] != 1) __builtin_trap();
    if ([UWRRobotRos verifyWireRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotRos wireTypeCount] != 1u || [UWRRobotRos officialRecordCount] != 16u || [UWRRobotRos routeCount] != 6u) __builtin_trap();
    if ([UWRRobotRos hasOfficialRecord:"geometry_msgs/Quaternion"] != 1) __builtin_trap();
    if ([UWRRobotRos hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoRos hasNativeMethod:"BridgeFactory::create_bridge"] != 1 || [UWRMujocoRos hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotRos verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRMujocoRos verifyProtocol] != 1 || [UWRMujocoRos submitBytes] != 288u) __builtin_trap();
    if ([UWRRosBridgeLifecycleClient validateSample] != 1 || [UWRRosBridgeLifecycleClient configureBridgeDirectionDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRRosTf2TransformClient validateSample] != 1 || [UWRRosTf2TransformClient broadcastTransformQuaternionDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRRosRelayChannelClient validateSample] != 1 || [UWRRosRelayChannelClient transcodeAndRelayTopicDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRRosBridgeTelemetryClient validateSample] != 1 || [UWRRosBridgeTelemetryClient decodeBridgeHealthDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
