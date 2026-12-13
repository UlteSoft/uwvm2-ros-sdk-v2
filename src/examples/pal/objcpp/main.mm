// Complete pal Objective-C++ example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/pal/Robot.hh>

extern "C" void _start(void) {
    UWRObsPalCpp *obsObj = [UWRObsPalCpp create];
    if (!obsObj || [UWRObsPalCpp ready] != 1u) __builtin_trap();
    if ([UWRRobotPalCpp hostVersion] != [UWRRobotPalCpp defaultVersion]) __builtin_trap();
    if ([UWRRobotPalCpp hostProfile] != [UWRRobotPalCpp defaultProfileId]) __builtin_trap();
    if ([UWRRobotPalCpp wireTypeCount] != 1u || [UWRRobotPalCpp officialRecordCount] != 18u || [UWRRobotPalCpp routeCount] != 6u) __builtin_trap();
    if ([UWRRobotPalCpp hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoPalCpp hasNativeMethod:"PlayMotionClient::sendGoal"] != 1 || [UWRMujocoPalCpp hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotPalCpp verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRRobotPalCpp verifyAll] != 1 || [UWRMujocoPalCpp verifyProtocol] != 1 || [UWRMujocoPalCpp submitBytes] != 288u) __builtin_trap();
    if ([UWRPalMotionManagerClientCpp validateRoundTrip] != 1 || [UWRPalMotionManagerClientCpp executePlayMotionPresetDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRPalWholeBodyTrajClientCpp validateRoundTrip] != 1 || [UWRPalWholeBodyTrajClientCpp sendTorsoAndArmGoalDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRPalGripperTtsClientCpp validateRoundTrip] != 1 || [UWRPalGripperTtsClientCpp commandGripperAndTtsDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRPalDiagnosticsClientCpp validateRoundTrip] != 1 || [UWRPalDiagnosticsClientCpp readBatteryAndDiagnosticsDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
