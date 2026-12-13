// Complete nvidia Objective-C++ example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/nvidia/Robot.hh>

extern "C" void _start(void) {
    UWRObsNvidiaCpp *obsObj = [UWRObsNvidiaCpp create];
    if (!obsObj || [UWRObsNvidiaCpp ready] != 1u) __builtin_trap();
    if ([UWRRobotNvidiaCpp hostVersion] != [UWRRobotNvidiaCpp defaultVersion]) __builtin_trap();
    if ([UWRRobotNvidiaCpp hostProfile] != [UWRRobotNvidiaCpp defaultProfileId]) __builtin_trap();
    if ([UWRRobotNvidiaCpp wireTypeCount] != 1u || [UWRRobotNvidiaCpp officialRecordCount] != 19u || [UWRRobotNvidiaCpp routeCount] != 3u) __builtin_trap();
    if ([UWRRobotNvidiaCpp hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoNvidiaCpp hasNativeMethod:"NovaNode::OnConfigure"] != 1 || [UWRMujocoNvidiaCpp hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotNvidiaCpp verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRRobotNvidiaCpp verifyAll] != 1 || [UWRMujocoNvidiaCpp verifyProtocol] != 1 || [UWRMujocoNvidiaCpp submitBytes] != 288u) __builtin_trap();
    if ([UWRNovaSystemLifecycleClientCpp validateRoundTrip] != 1 || [UWRNovaSystemLifecycleClientCpp activateNovaManagerDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRNovaOdometryNavClientCpp validateRoundTrip] != 1 || [UWRNovaOdometryNavClientCpp sendCarterTwistCommandDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRNovaHawkSensorSyncClientCpp validateRoundTrip] != 1 || [UWRNovaHawkSensorSyncClientCpp configureHawkPtpSyncDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRNovaHealthTelemetryClientCpp validateRoundTrip] != 1 || [UWRNovaHealthTelemetryClientCpp decodeEncoderTicksDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
