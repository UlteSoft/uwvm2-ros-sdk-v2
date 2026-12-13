// Complete pal Objective-C example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/pal/Robot.h>

void _start(void) {
    // Step 1: Allocate runtime-managed observation instance.
    UWRObsPal *obsObj = [UWRObsPal create];
    if (!obsObj || [UWRObsPal sampleSize] != 5u) __builtin_trap();
    // Step 2: Check host extension version and active profile.
    if ([UWRRobotPal hostVersion] != [UWRRobotPal defaultVersion]) __builtin_trap();
    if ([UWRRobotPal hostProfile] != [UWRRobotPal defaultProfileId]) __builtin_trap();
    // Step 3: Verify observation decode/encode round-trip, DriverEnvelope, wire transcoding, parity & AGP\1.
    if ([UWRRobotPal verifyObservationRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotPal verifyDriverEnvelope] != 1) __builtin_trap();
    if ([UWRRobotPal verifyWireRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotPal wireTypeCount] != 1u || [UWRRobotPal officialRecordCount] != 18u || [UWRRobotPal routeCount] != 6u) __builtin_trap();
    if ([UWRRobotPal hasOfficialRecord:"pal_device_msgs/BatteryState"] != 1) __builtin_trap();
    if ([UWRRobotPal hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoPal hasNativeMethod:"PlayMotionClient::sendGoal"] != 1 || [UWRMujocoPal hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotPal verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRMujocoPal verifyProtocol] != 1 || [UWRMujocoPal submitBytes] != 288u) __builtin_trap();
    if ([UWRPalMotionManagerClient validateSample] != 1 || [UWRPalMotionManagerClient executePlayMotionPresetDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRPalWholeBodyTrajClient validateSample] != 1 || [UWRPalWholeBodyTrajClient sendTorsoAndArmGoalDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRPalGripperTtsClient validateSample] != 1 || [UWRPalGripperTtsClient commandGripperAndTtsDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRPalDiagnosticsClient validateSample] != 1 || [UWRPalDiagnosticsClient readBatteryAndDiagnosticsDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
