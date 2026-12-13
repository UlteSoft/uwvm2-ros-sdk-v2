// Complete doosan Objective-C++ example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/doosan/Robot.hh>

extern "C" void _start(void) {
    UWRObsDoosanCpp *obsObj = [UWRObsDoosanCpp create];
    if (!obsObj || [UWRObsDoosanCpp ready] != 1u) __builtin_trap();
    if ([UWRRobotDoosanCpp hostVersion] != [UWRRobotDoosanCpp defaultVersion]) __builtin_trap();
    if ([UWRRobotDoosanCpp hostProfile] != [UWRRobotDoosanCpp defaultProfileId]) __builtin_trap();
    if ([UWRRobotDoosanCpp wireTypeCount] != 356u || [UWRRobotDoosanCpp officialRecordCount] != 356u || [UWRRobotDoosanCpp routeCount] != 3854u) __builtin_trap();
    if ([UWRRobotDoosanCpp hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoDoosanCpp hasNativeMethod:"c/CheckNewFlange"] != 1 || [UWRMujocoDoosanCpp hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotDoosanCpp verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRRobotDoosanCpp verifyAll] != 1 || [UWRMujocoDoosanCpp verifyProtocol] != 1 || [UWRMujocoDoosanCpp submitBytes] != 288u) __builtin_trap();
    if ([UWRDoosanAccessControlClientCpp validateRoundTrip] != 1 || [UWRDoosanAccessControlClientCpp requestAccessAndModeDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRDoosanRtMotionClientCpp validateRoundTrip] != 1 || [UWRDoosanRtMotionClientCpp sendRtServoJointDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRDoosanForceComplianceClientCpp validateRoundTrip] != 1 || [UWRDoosanForceComplianceClientCpp configureTaskComplianceDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRDoosanMonitoringTelemetryClientCpp validateRoundTrip] != 1 || [UWRDoosanMonitoringTelemetryClientCpp pollMonitoringAndAlarmDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
