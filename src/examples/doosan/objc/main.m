// Complete doosan Objective-C example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/doosan/Robot.h>

void _start(void) {
    // Step 1: Allocate runtime-managed observation instance.
    UWRObsDoosan *obsObj = [UWRObsDoosan create];
    if (!obsObj || [UWRObsDoosan sampleSize] != 42u) __builtin_trap();
    // Step 2: Check host extension version and active profile.
    if ([UWRRobotDoosan hostVersion] != [UWRRobotDoosan defaultVersion]) __builtin_trap();
    if ([UWRRobotDoosan hostProfile] != [UWRRobotDoosan defaultProfileId]) __builtin_trap();
    // Step 3: Verify observation decode/encode round-trip, DriverEnvelope, wire transcoding, parity & AGP\1.
    if ([UWRRobotDoosan verifyObservationRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotDoosan verifyDriverEnvelope] != 1) __builtin_trap();
    if ([UWRRobotDoosan verifyWireRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotDoosan wireTypeCount] != 356u || [UWRRobotDoosan officialRecordCount] != 356u || [UWRRobotDoosan routeCount] != 3854u) __builtin_trap();
    if ([UWRRobotDoosan hasOfficialRecord:"action_msgs/msg/GoalInfo"] != 1) __builtin_trap();
    if ([UWRRobotDoosan hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoDoosan hasNativeMethod:"c/CheckNewFlange"] != 1 || [UWRMujocoDoosan hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotDoosan verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRMujocoDoosan verifyProtocol] != 1 || [UWRMujocoDoosan submitBytes] != 288u) __builtin_trap();
    if ([UWRDoosanAccessControlClient validateSample] != 1 || [UWRDoosanAccessControlClient requestAccessAndModeDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRDoosanRtMotionClient validateSample] != 1 || [UWRDoosanRtMotionClient sendRtServoJointDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRDoosanForceComplianceClient validateSample] != 1 || [UWRDoosanForceComplianceClient configureTaskComplianceDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRDoosanMonitoringTelemetryClient validateSample] != 1 || [UWRDoosanMonitoringTelemetryClient pollMonitoringAndAlarmDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
