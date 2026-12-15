// Complete ros2 Objective-C example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/ros2/Robot.h>

void _start(void) {
    // Step 1: Allocate runtime-managed observation instance.
    UWRObsRos2 *obsObj = [UWRObsRos2 create];
    if (!obsObj || [UWRObsRos2 sampleSize] != 12u) __builtin_trap();
    // Step 2: Check host extension version and active profile.
    if ([UWRRobotRos2 hostVersion] != [UWRRobotRos2 defaultVersion]) __builtin_trap();
    if ([UWRRobotRos2 hostProfile] != [UWRRobotRos2 defaultProfileId]) __builtin_trap();
    // Step 3: Verify observation decode/encode round-trip, DriverEnvelope, wire transcoding, parity & AGP\1.
    if ([UWRRobotRos2 verifyObservationRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotRos2 verifyDriverEnvelope] != 1) __builtin_trap();
    if ([UWRRobotRos2 verifyWireRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotRos2 wireTypeCount] != 6u || [UWRRobotRos2 officialRecordCount] != 21u || [UWRRobotRos2 routeCount] != 17u) __builtin_trap();
    if ([UWRRobotRos2 hasOfficialRecord:"builtin_interfaces/Duration"] != 1) __builtin_trap();
    if ([UWRRobotRos2 hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoRos2 hasNativeMethod:"rclcpp::Node::create_publisher"] != 1 || [UWRMujocoRos2 hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotRos2 verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRMujocoRos2 verifyProtocol] != 1 || [UWRMujocoRos2 submitBytes] != 288u) __builtin_trap();
    if ([UWRRos2LifecycleNodeClient validateSample] != 1 || [UWRRos2LifecycleNodeClient triggerLifecycleTransitionDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRRos2QosPublisherClient validateSample] != 1 || [UWRRos2QosPublisherClient publishWithQosProfileDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRRos2ActionServiceClient validateSample] != 1 || [UWRRos2ActionServiceClient sendGoalOrCancelActionDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRRos2ExecutorTelemetryClient validateSample] != 1 || [UWRRos2ExecutorTelemetryClient readDurationAndQosMetricsDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
