// Complete ros1 Objective-C example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/ros1/Robot.h>

void _start(void) {
    // Step 1: Allocate runtime-managed observation instance.
    UWRObsRos1 *obsObj = [UWRObsRos1 create];
    if (!obsObj || [UWRObsRos1 sampleSize] != 8u) __builtin_trap();
    // Step 2: Check host extension version and active profile.
    if ([UWRRobotRos1 hostVersion] != [UWRRobotRos1 defaultVersion]) __builtin_trap();
    if ([UWRRobotRos1 hostProfile] != [UWRRobotRos1 defaultProfileId]) __builtin_trap();
    // Step 3: Verify observation decode/encode round-trip, DriverEnvelope, wire transcoding, parity & AGP\1.
    if ([UWRRobotRos1 verifyObservationRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotRos1 verifyDriverEnvelope] != 1) __builtin_trap();
    if ([UWRRobotRos1 verifyWireRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotRos1 wireTypeCount] != 1u || [UWRRobotRos1 officialRecordCount] != 20u || [UWRRobotRos1 routeCount] != 3u) __builtin_trap();
    if ([UWRRobotRos1 hasOfficialRecord:"std_msgs/Time"] != 1) __builtin_trap();
    if ([UWRRobotRos1 hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoRos1 hasNativeMethod:"ros::init"] != 1 || [UWRMujocoRos1 hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotRos1 verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRMujocoRos1 verifyProtocol] != 1 || [UWRMujocoRos1 submitBytes] != 288u) __builtin_trap();
    if ([UWRRos1NodeHandleClient validateSample] != 1 || [UWRRos1NodeHandleClient initNodeHandleAndRateDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRRos1TopicPublisherClient validateSample] != 1 || [UWRRos1TopicPublisherClient publishRos1MessageDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRRos1ServiceActionClient validateSample] != 1 || [UWRRos1ServiceActionClient callServiceOrActionGoalDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRRos1GraphTelemetryClient validateSample] != 1 || [UWRRos1GraphTelemetryClient decodeRos1TimeAndStatsDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
