// Complete elephant Objective-C example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/elephant/Robot.h>

void _start(void) {
    // Step 1: Allocate runtime-managed observation instance.
    UWRObsElephant *obsObj = [UWRObsElephant create];
    if (!obsObj || [UWRObsElephant sampleSize] != 3u) __builtin_trap();
    // Step 2: Check host extension version and active profile.
    if ([UWRRobotElephant hostVersion] != [UWRRobotElephant defaultVersion]) __builtin_trap();
    if ([UWRRobotElephant hostProfile] != [UWRRobotElephant defaultProfileId]) __builtin_trap();
    // Step 3: Verify observation decode/encode round-trip, DriverEnvelope, wire transcoding, parity & AGP\1.
    if ([UWRRobotElephant verifyObservationRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotElephant verifyDriverEnvelope] != 1) __builtin_trap();
    if ([UWRRobotElephant verifyWireRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotElephant wireTypeCount] != 196u || [UWRRobotElephant officialRecordCount] != 196u || [UWRRobotElephant routeCount] != 12161u) __builtin_trap();
    if ([UWRRobotElephant hasOfficialRecord:"action_msgs/msg/GoalInfo"] != 1) __builtin_trap();
    if ([UWRRobotElephant hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoElephant hasNativeMethod:"ChassisControl/close"] != 1 || [UWRMujocoElephant hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotElephant verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRMujocoElephant verifyProtocol] != 1 || [UWRMujocoElephant submitBytes] != 288u) __builtin_trap();
    if ([UWRMyCobotPowerServoClient validateSample] != 1 || [UWRMyCobotPowerServoClient powerOnAndEnableFreshModeDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRMyCobotJointAnglesClient validateSample] != 1 || [UWRMyCobotJointAnglesClient sendJointAnglesDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRMyCobotGripperPumpClient validateSample] != 1 || [UWRMyCobotGripperPumpClient controlGripperAndPumpDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRMyCobotStatusTelemetryClient validateSample] != 1 || [UWRMyCobotStatusTelemetryClient decodePumpAndServoStateDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
