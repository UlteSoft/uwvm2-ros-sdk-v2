// Complete ubtech Objective-C example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/ubtech/Robot.h>

void _start(void) {
    // Step 1: Allocate runtime-managed observation instance.
    UWRObsUbtech *obsObj = [UWRObsUbtech create];
    if (!obsObj || [UWRObsUbtech sampleSize] != 126u) __builtin_trap();
    // Step 2: Check host extension version and active profile.
    if ([UWRRobotUbtech hostVersion] != [UWRRobotUbtech defaultVersion]) __builtin_trap();
    if ([UWRRobotUbtech hostProfile] != [UWRRobotUbtech defaultProfileId]) __builtin_trap();
    // Step 3: Verify observation decode/encode round-trip, DriverEnvelope, wire transcoding, parity & AGP\1.
    if ([UWRRobotUbtech verifyObservationRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotUbtech verifyDriverEnvelope] != 1) __builtin_trap();
    if ([UWRRobotUbtech verifyWireRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotUbtech wireTypeCount] != 1u || [UWRRobotUbtech officialRecordCount] != 18u || [UWRRobotUbtech routeCount] != 3u) __builtin_trap();
    if ([UWRRobotUbtech hasOfficialRecord:"grab_demo_msgs/GraspCandidate"] != 1) __builtin_trap();
    if ([UWRRobotUbtech hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoUbtech hasNativeMethod:"WalkerSdk::Connect"] != 1 || [UWRMujocoUbtech hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotUbtech verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRMujocoUbtech verifyProtocol] != 1 || [UWRMujocoUbtech submitBytes] != 288u) __builtin_trap();
    if ([UWRWalkerGaitLifecycleClient validateSample] != 1 || [UWRWalkerGaitLifecycleClient switchWalkerGaitModeDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRWalkerLimbMotionClient validateSample] != 1 || [UWRWalkerLimbMotionClient publishLimbJointTargetDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRWalkerHandGraspClient validateSample] != 1 || [UWRWalkerHandGraspClient executeGraspCandidateDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRWalkerHumanoidTelemetryClient validateSample] != 1 || [UWRWalkerHumanoidTelemetryClient decodeWalkerTelemetryDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
