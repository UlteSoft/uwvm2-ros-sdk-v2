// Complete agibot Objective-C example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/agibot/Robot.h>

void _start(void) {
    // Step 1: Allocate runtime-managed observation instance.
    UWRObsAgibot *obsObj = [UWRObsAgibot create];
    if (!obsObj || [UWRObsAgibot sampleSize] != 46u) __builtin_trap();
    // Step 2: Check host extension version and active profile.
    if ([UWRRobotAgibot hostVersion] != [UWRRobotAgibot defaultVersion]) __builtin_trap();
    if ([UWRRobotAgibot hostProfile] != 0u) __builtin_trap();
    // Step 3: Verify observation decode/encode round-trip, DriverEnvelope, wire transcoding, parity & AGP\1.
    if ([UWRRobotAgibot verifyObservationRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotAgibot verifyDriverEnvelope] != 1) __builtin_trap();
    if ([UWRRobotAgibot verifyWireRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotAgibot wireTypeCount] != 133u || [UWRRobotAgibot officialRecordCount] != 133u || [UWRRobotAgibot routeCount] != 358u) __builtin_trap();
    if ([UWRRobotAgibot hasOfficialRecord:"aimdk_msgs/msg/AgentProperties"] != 1) __builtin_trap();
    if ([UWRRobotAgibot hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoAgibot hasNativeMethod:"AimdkClient::GetMcAction"] != 1 || [UWRMujocoAgibot hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotAgibot verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRMujocoAgibot verifyProtocol] != 1 || [UWRMujocoAgibot submitBytes] != 288u) __builtin_trap();
    if ([UWRAimdkLifecycleClient validateSample] != 1 || [UWRAimdkLifecycleClient transitionMcActionDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRAimdkWholeBodyMotionClient validateSample] != 1 || [UWRAimdkWholeBodyMotionClient publishWholeBodyJointsDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRAimdkDexHandEffectorClient validateSample] != 1 || [UWRAimdkDexHandEffectorClient setDexHandGraspDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRAimdkSystemTelemetryClient validateSample] != 1 || [UWRAimdkSystemTelemetryClient decodeSystemTelemetryDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
