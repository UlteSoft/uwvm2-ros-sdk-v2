// Complete ros1 Objective-C++ example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/ros1/Robot.hh>

extern "C" void _start(void) {
    UWRObsRos1Cpp *obsObj = [UWRObsRos1Cpp create];
    if (!obsObj || [UWRObsRos1Cpp ready] != 1u) __builtin_trap();
    if ([UWRRobotRos1Cpp hostVersion] != [UWRRobotRos1Cpp defaultVersion]) __builtin_trap();
    if ([UWRRobotRos1Cpp hostProfile] != [UWRRobotRos1Cpp defaultProfileId]) __builtin_trap();
    if ([UWRRobotRos1Cpp wireTypeCount] != 1u || [UWRRobotRos1Cpp officialRecordCount] != 20u || [UWRRobotRos1Cpp routeCount] != 3u) __builtin_trap();
    if ([UWRRobotRos1Cpp hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoRos1Cpp hasNativeMethod:"ros::init"] != 1 || [UWRMujocoRos1Cpp hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotRos1Cpp verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRRobotRos1Cpp verifyAll] != 1 || [UWRMujocoRos1Cpp verifyProtocol] != 1 || [UWRMujocoRos1Cpp submitBytes] != 288u) __builtin_trap();
    if ([UWRRos1NodeHandleClientCpp validateRoundTrip] != 1 || [UWRRos1NodeHandleClientCpp initNodeHandleAndRateDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRRos1TopicPublisherClientCpp validateRoundTrip] != 1 || [UWRRos1TopicPublisherClientCpp publishRos1MessageDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRRos1ServiceActionClientCpp validateRoundTrip] != 1 || [UWRRos1ServiceActionClientCpp callServiceOrActionGoalDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRRos1GraphTelemetryClientCpp validateRoundTrip] != 1 || [UWRRos1GraphTelemetryClientCpp decodeRos1TimeAndStatsDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
