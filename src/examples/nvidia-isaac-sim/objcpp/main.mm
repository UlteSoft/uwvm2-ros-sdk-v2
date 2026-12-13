// Complete nvidia-isaac-sim Objective-C++ example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/nvidia_isaac_sim/Robot.hh>

extern "C" void _start(void) {
    UWRObsNvidiaIsaacSimCpp *obsObj = [UWRObsNvidiaIsaacSimCpp create];
    if (!obsObj || [UWRObsNvidiaIsaacSimCpp ready] != 1u) __builtin_trap();
    if ([UWRRobotNvidiaIsaacSimCpp hostVersion] != [UWRRobotNvidiaIsaacSimCpp defaultVersion]) __builtin_trap();
    if ([UWRRobotNvidiaIsaacSimCpp hostProfile] != [UWRRobotNvidiaIsaacSimCpp defaultProfileId]) __builtin_trap();
    if ([UWRRobotNvidiaIsaacSimCpp wireTypeCount] != 1u || [UWRRobotNvidiaIsaacSimCpp officialRecordCount] != 19u || [UWRRobotNvidiaIsaacSimCpp routeCount] != 3u) __builtin_trap();
    if ([UWRRobotNvidiaIsaacSimCpp hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoNvidiaIsaacSimCpp hasNativeMethod:"SimulationContext::play"] != 1 || [UWRMujocoNvidiaIsaacSimCpp hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotNvidiaIsaacSimCpp verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRRobotNvidiaIsaacSimCpp verifyAll] != 1 || [UWRMujocoNvidiaIsaacSimCpp verifyProtocol] != 1 || [UWRMujocoNvidiaIsaacSimCpp submitBytes] != 288u) __builtin_trap();
    if ([UWRIsaacSimTimelineClientCpp validateRoundTrip] != 1 || [UWRIsaacSimTimelineClientCpp setSimulationTimelineDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRIsaacSimArticulationClientCpp validateRoundTrip] != 1 || [UWRIsaacSimArticulationClientCpp commandArticulationJointsDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRIsaacSimSensorCaptureClientCpp validateRoundTrip] != 1 || [UWRIsaacSimSensorCaptureClientCpp configureRtxSensorRigDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRIsaacSimPhysicsTelemetryClientCpp validateRoundTrip] != 1 || [UWRIsaacSimPhysicsTelemetryClientCpp decodeSimClockTelemetryDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
