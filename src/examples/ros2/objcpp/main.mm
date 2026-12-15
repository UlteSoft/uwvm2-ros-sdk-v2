// Complete ros2 Objective-C++ example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/ros2/Robot.hh>

extern "C" void _start(void) {
    UWRObsRos2Cpp *obsObj = [UWRObsRos2Cpp create];
    if (!obsObj || [UWRObsRos2Cpp ready] != 1u) __builtin_trap();
    if ([UWRRobotRos2Cpp hostVersion] != [UWRRobotRos2Cpp defaultVersion]) __builtin_trap();
    if ([UWRRobotRos2Cpp hostProfile] != [UWRRobotRos2Cpp defaultProfileId]) __builtin_trap();
    if ([UWRRobotRos2Cpp wireTypeCount] != 6u || [UWRRobotRos2Cpp officialRecordCount] != 21u || [UWRRobotRos2Cpp routeCount] != 17u) __builtin_trap();
    if ([UWRRobotRos2Cpp hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoRos2Cpp hasNativeMethod:"rclcpp::Node::create_publisher"] != 1 || [UWRMujocoRos2Cpp hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotRos2Cpp verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRRobotRos2Cpp verifyAll] != 1 || [UWRMujocoRos2Cpp verifyProtocol] != 1 || [UWRMujocoRos2Cpp submitBytes] != 288u) __builtin_trap();
    if ([UWRRos2LifecycleNodeClientCpp validateRoundTrip] != 1 || [UWRRos2LifecycleNodeClientCpp triggerLifecycleTransitionDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRRos2QosPublisherClientCpp validateRoundTrip] != 1 || [UWRRos2QosPublisherClientCpp publishWithQosProfileDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRRos2ActionServiceClientCpp validateRoundTrip] != 1 || [UWRRos2ActionServiceClientCpp sendGoalOrCancelActionDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRRos2ExecutorTelemetryClientCpp validateRoundTrip] != 1 || [UWRRos2ExecutorTelemetryClientCpp readDurationAndQosMetricsDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
