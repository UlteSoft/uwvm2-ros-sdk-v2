// Complete clearpath Objective-C example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/clearpath/Robot.h>

void _start(void) {
    // Step 1: Allocate runtime-managed observation instance.
    UWRObsClearpath *obsObj = [UWRObsClearpath create];
    if (!obsObj || [UWRObsClearpath sampleSize] != 1u) __builtin_trap();
    // Step 2: Check host extension version and active profile.
    if ([UWRRobotClearpath hostVersion] != [UWRRobotClearpath defaultVersion]) __builtin_trap();
    if ([UWRRobotClearpath hostProfile] != [UWRRobotClearpath defaultProfileId]) __builtin_trap();
    // Step 3: Verify observation decode/encode round-trip, DriverEnvelope, wire transcoding, parity & AGP\1.
    if ([UWRRobotClearpath verifyObservationRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotClearpath verifyDriverEnvelope] != 1) __builtin_trap();
    if ([UWRRobotClearpath verifyWireRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotClearpath wireTypeCount] != 96u || [UWRRobotClearpath officialRecordCount] != 96u || [UWRRobotClearpath routeCount] != 1240u) __builtin_trap();
    if ([UWRRobotClearpath hasOfficialRecord:"action_msgs/msg/GoalInfo"] != 1) __builtin_trap();
    if ([UWRRobotClearpath hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoClearpath hasNativeMethod:"PlatformController::SetStopStatus"] != 1 || [UWRMujocoClearpath hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotClearpath verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRMujocoClearpath verifyProtocol] != 1 || [UWRMujocoClearpath submitBytes] != 288u) __builtin_trap();
    if ([UWRClearpathPlatformModeClient validateSample] != 1 || [UWRClearpathPlatformModeClient configureSafetyAndDriveModeDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRClearpathDriveMotionClient validateSample] != 1 || [UWRClearpathDriveMotionClient publishVelocityTwistDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRClearpathDockLightingClient validateSample] != 1 || [UWRClearpathDockLightingClient triggerDockAndLightsDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRClearpathBmsTelemetryClient validateSample] != 1 || [UWRClearpathBmsTelemetryClient decodeDockAndBatteryDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
