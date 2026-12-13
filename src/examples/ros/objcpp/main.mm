// Complete ros Objective-C++ example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/ros/Robot.hh>

extern "C" void _start(void) {
    UWRObsRosCpp *obsObj = [UWRObsRosCpp create];
    if (!obsObj || [UWRObsRosCpp ready] != 1u) __builtin_trap();
    if ([UWRRobotRosCpp hostVersion] != [UWRRobotRosCpp defaultVersion]) __builtin_trap();
    if ([UWRRobotRosCpp hostProfile] != [UWRRobotRosCpp defaultProfileId]) __builtin_trap();
    if ([UWRRobotRosCpp wireTypeCount] != 1u || [UWRRobotRosCpp officialRecordCount] != 16u || [UWRRobotRosCpp routeCount] != 6u) __builtin_trap();
    if ([UWRRobotRosCpp hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoRosCpp hasNativeMethod:"BridgeFactory::create_bridge"] != 1 || [UWRMujocoRosCpp hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotRosCpp verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRRobotRosCpp verifyAll] != 1 || [UWRMujocoRosCpp verifyProtocol] != 1 || [UWRMujocoRosCpp submitBytes] != 288u) __builtin_trap();
    if ([UWRRosBridgeLifecycleClientCpp validateRoundTrip] != 1 || [UWRRosBridgeLifecycleClientCpp configureBridgeDirectionDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRRosTf2TransformClientCpp validateRoundTrip] != 1 || [UWRRosTf2TransformClientCpp broadcastTransformQuaternionDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRRosRelayChannelClientCpp validateRoundTrip] != 1 || [UWRRosRelayChannelClientCpp transcodeAndRelayTopicDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRRosBridgeTelemetryClientCpp validateRoundTrip] != 1 || [UWRRosBridgeTelemetryClientCpp decodeBridgeHealthDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
