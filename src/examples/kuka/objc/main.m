// Complete kuka Objective-C example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/kuka/Robot.h>

void _start(void) {
    // Step 1: Allocate runtime-managed observation instance.
    UWRObsKuka *obsObj = [UWRObsKuka create];
    if (!obsObj || [UWRObsKuka sampleSize] != 13u) __builtin_trap();
    // Step 2: Check host extension version and active profile.
    if ([UWRRobotKuka hostVersion] != [UWRRobotKuka defaultVersion]) __builtin_trap();
    if ([UWRRobotKuka hostProfile] != [UWRRobotKuka defaultProfileId]) __builtin_trap();
    // Step 3: Verify observation decode/encode round-trip, DriverEnvelope, wire transcoding, parity & AGP\1.
    if ([UWRRobotKuka verifyObservationRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotKuka verifyDriverEnvelope] != 1) __builtin_trap();
    if ([UWRRobotKuka verifyWireRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotKuka wireTypeCount] != 67u || [UWRRobotKuka officialRecordCount] != 67u || [UWRRobotKuka routeCount] != 3575u) __builtin_trap();
    if ([UWRRobotKuka hasOfficialRecord:"action_msgs/msg/GoalInfo"] != 1) __builtin_trap();
    if ([UWRRobotKuka hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoKuka hasNativeMethod:"kuka.fri.CartesianVector"] != 1 || [UWRMujocoKuka hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotKuka verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRMujocoKuka verifyProtocol] != 1 || [UWRMujocoKuka submitBytes] != 288u) __builtin_trap();
    if ([UWRKukaFriSessionClient validateSample] != 1 || [UWRKukaFriSessionClient configureFriSessionModeDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRKukaFriJointOverlayClient validateSample] != 1 || [UWRKukaFriJointOverlayClient sendFriJointImpedanceCmdDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRKukaRsiCartesianIoClient validateSample] != 1 || [UWRKukaRsiCartesianIoClient sendRsiCartesianCorrDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRKukaFriMonitorClient validateSample] != 1 || [UWRKukaFriMonitorClient readKssAndFriTelemetryDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
