// Complete nvidia-isaac-sim Objective-C example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/nvidia_isaac_sim/Robot.h>

void _start(void) {
    // Step 1: Allocate runtime-managed observation instance.
    UWRObsNvidiaIsaacSim *obsObj = [UWRObsNvidiaIsaacSim create];
    if (!obsObj || [UWRObsNvidiaIsaacSim sampleSize] != 12u) __builtin_trap();
    // Step 2: Check host extension version and active profile.
    if ([UWRRobotNvidiaIsaacSim hostVersion] != [UWRRobotNvidiaIsaacSim defaultVersion]) __builtin_trap();
    if ([UWRRobotNvidiaIsaacSim hostProfile] != [UWRRobotNvidiaIsaacSim defaultProfileId]) __builtin_trap();
    // Step 3: Verify observation decode/encode round-trip, DriverEnvelope, wire transcoding, parity & AGP\1.
    if ([UWRRobotNvidiaIsaacSim verifyObservationRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotNvidiaIsaacSim verifyDriverEnvelope] != 1) __builtin_trap();
    if ([UWRRobotNvidiaIsaacSim verifyWireRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotNvidiaIsaacSim wireTypeCount] != 1u || [UWRRobotNvidiaIsaacSim officialRecordCount] != 19u || [UWRRobotNvidiaIsaacSim routeCount] != 3u) __builtin_trap();
    if ([UWRRobotNvidiaIsaacSim hasOfficialRecord:"rosgraph_msgs/Clock"] != 1) __builtin_trap();
    if ([UWRRobotNvidiaIsaacSim hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoNvidiaIsaacSim hasNativeMethod:"SimulationContext::play"] != 1 || [UWRMujocoNvidiaIsaacSim hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotNvidiaIsaacSim verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRMujocoNvidiaIsaacSim verifyProtocol] != 1 || [UWRMujocoNvidiaIsaacSim submitBytes] != 288u) __builtin_trap();
    if ([UWRIsaacSimTimelineClient validateSample] != 1 || [UWRIsaacSimTimelineClient setSimulationTimelineDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRIsaacSimArticulationClient validateSample] != 1 || [UWRIsaacSimArticulationClient commandArticulationJointsDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRIsaacSimSensorCaptureClient validateSample] != 1 || [UWRIsaacSimSensorCaptureClient configureRtxSensorRigDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRIsaacSimPhysicsTelemetryClient validateSample] != 1 || [UWRIsaacSimPhysicsTelemetryClient decodeSimClockTelemetryDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
