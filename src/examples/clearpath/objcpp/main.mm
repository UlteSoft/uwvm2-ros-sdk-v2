// Complete clearpath Objective-C++ example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/clearpath/Robot.hh>

extern "C" void _start(void) {
    UWRObsClearpathCpp *obsObj = [UWRObsClearpathCpp create];
    if (!obsObj || [UWRObsClearpathCpp ready] != 1u) __builtin_trap();
    if ([UWRRobotClearpathCpp hostVersion] != [UWRRobotClearpathCpp defaultVersion]) __builtin_trap();
    if ([UWRRobotClearpathCpp hostProfile] != [UWRRobotClearpathCpp defaultProfileId]) __builtin_trap();
    if ([UWRRobotClearpathCpp wireTypeCount] != 96u || [UWRRobotClearpathCpp officialRecordCount] != 96u || [UWRRobotClearpathCpp routeCount] != 1240u) __builtin_trap();
    if ([UWRRobotClearpathCpp hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoClearpathCpp hasNativeMethod:"PlatformController::SetStopStatus"] != 1 || [UWRMujocoClearpathCpp hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotClearpathCpp verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRRobotClearpathCpp verifyAll] != 1 || [UWRMujocoClearpathCpp verifyProtocol] != 1 || [UWRMujocoClearpathCpp submitBytes] != 288u) __builtin_trap();
    if ([UWRClearpathPlatformModeClientCpp validateRoundTrip] != 1 || [UWRClearpathPlatformModeClientCpp configureSafetyAndDriveModeDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRClearpathDriveMotionClientCpp validateRoundTrip] != 1 || [UWRClearpathDriveMotionClientCpp publishVelocityTwistDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRClearpathDockLightingClientCpp validateRoundTrip] != 1 || [UWRClearpathDockLightingClientCpp triggerDockAndLightsDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRClearpathBmsTelemetryClientCpp validateRoundTrip] != 1 || [UWRClearpathBmsTelemetryClientCpp decodeDockAndBatteryDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
