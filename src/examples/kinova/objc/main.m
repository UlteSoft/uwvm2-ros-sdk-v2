// Complete kinova Objective-C example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/kinova/Robot.h>

void _start(void) {
    // Step 1: Allocate runtime-managed observation instance.
    UWRObsKinova *obsObj = [UWRObsKinova create];
    if (!obsObj || [UWRObsKinova sampleSize] != 56u) __builtin_trap();
    // Step 2: Check host extension version and active profile.
    if ([UWRRobotKinova hostVersion] != [UWRRobotKinova defaultVersion]) __builtin_trap();
    if ([UWRRobotKinova hostProfile] != [UWRRobotKinova defaultProfileId]) __builtin_trap();
    // Step 3: Verify observation decode/encode round-trip, DriverEnvelope, wire transcoding, parity & AGP\1.
    if ([UWRRobotKinova verifyObservationRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotKinova verifyDriverEnvelope] != 1) __builtin_trap();
    if ([UWRRobotKinova verifyWireRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotKinova wireTypeCount] != 55u || [UWRRobotKinova officialRecordCount] != 55u || [UWRRobotKinova routeCount] != 11489u) __builtin_trap();
    if ([UWRRobotKinova hasOfficialRecord:"action_msgs/msg/GoalInfo"] != 1) __builtin_trap();
    if ([UWRRobotKinova hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoKinova hasNativeMethod:"ethcomm.Ethernet_Communication_BroadcastSendPacket"] != 1 || [UWRMujocoKinova hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotKinova verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRMujocoKinova verifyProtocol] != 1 || [UWRMujocoKinova submitBytes] != 288u) __builtin_trap();
    if ([UWRKortexBaseConfigClient validateSample] != 1 || [UWRKortexBaseConfigClient configureServoingAndFaultsDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRKortexBaseCyclicClient validateSample] != 1 || [UWRKortexBaseCyclicClient refreshCyclicActuatorCmdDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRKortexGripperClient validateSample] != 1 || [UWRKortexGripperClient sendGripperCommandDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRKortexFeedbackTelemetryClient validateSample] != 1 || [UWRKortexFeedbackTelemetryClient decodeActuatorCyclicFeedbackDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
