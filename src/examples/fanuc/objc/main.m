// Complete fanuc Objective-C example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/fanuc/Robot.h>

void _start(void) {
    // Step 1: Allocate runtime-managed observation instance.
    UWRObsFanuc *obsObj = [UWRObsFanuc create];
    if (!obsObj || [UWRObsFanuc sampleSize] != 32u) __builtin_trap();
    // Step 2: Check host extension version and active profile.
    if ([UWRRobotFanuc hostVersion] != [UWRRobotFanuc defaultVersion]) __builtin_trap();
    if ([UWRRobotFanuc hostProfile] != [UWRRobotFanuc defaultProfileId]) __builtin_trap();
    // Step 3: Verify observation decode/encode round-trip, DriverEnvelope, wire transcoding, parity & AGP\1.
    if ([UWRRobotFanuc verifyObservationRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotFanuc verifyDriverEnvelope] != 1) __builtin_trap();
    if ([UWRRobotFanuc verifyWireRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotFanuc wireTypeCount] != 151u || [UWRRobotFanuc officialRecordCount] != 151u || [UWRRobotFanuc routeCount] != 1274u) __builtin_trap();
    if ([UWRRobotFanuc hasOfficialRecord:"action_msgs/msg/GoalInfo"] != 1) __builtin_trap();
    if ([UWRRobotFanuc hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoFanuc hasNativeMethod:"fanuc_stream/msg/CommandPacket"] != 1 || [UWRMujocoFanuc hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotFanuc verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRMujocoFanuc verifyProtocol] != 1 || [UWRMujocoFanuc submitBytes] != 288u) __builtin_trap();
    if ([UWRFanucRmiControllerClient validateSample] != 1 || [UWRFanucRmiControllerClient initializeRmiAndStartStreamDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRFanucStreamMotionClient validateSample] != 1 || [UWRFanucStreamMotionClient sendStreamJointCommandDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRFanucToolIoRegisterClient validateSample] != 1 || [UWRFanucToolIoRegisterClient writeRegisterOrDoutDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRFanucStreamStatusClient validateSample] != 1 || [UWRFanucStreamStatusClient readForceAndStreamStatusDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
