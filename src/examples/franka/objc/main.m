// Complete franka Objective-C example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/franka/Robot.h>

void _start(void) {
    // Step 1: Allocate runtime-managed observation instance.
    UWRObsFranka *obsObj = [UWRObsFranka create];
    if (!obsObj || [UWRObsFranka sampleSize] != 84u) __builtin_trap();
    // Step 2: Check host extension version and active profile.
    if ([UWRRobotFranka hostVersion] != [UWRRobotFranka defaultVersion]) __builtin_trap();
    if ([UWRRobotFranka hostProfile] != [UWRRobotFranka defaultProfileId]) __builtin_trap();
    // Step 3: Verify observation decode/encode round-trip, DriverEnvelope, wire transcoding, parity & AGP\1.
    if ([UWRRobotFranka verifyObservationRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotFranka verifyDriverEnvelope] != 1) __builtin_trap();
    if ([UWRRobotFranka verifyWireRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotFranka wireTypeCount] != 172u || [UWRRobotFranka officialRecordCount] != 200u || [UWRRobotFranka routeCount] != 13431u) __builtin_trap();
    if ([UWRRobotFranka hasOfficialRecord:"unique_identifier_msgs/msg/UUID"] != 1) __builtin_trap();
    if ([UWRRobotFranka hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoFranka hasNativeMethod:"franka::Torques::Torques"] != 1 || [UWRMujocoFranka hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotFranka verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRMujocoFranka verifyProtocol] != 1 || [UWRMujocoFranka submitBytes] != 288u) __builtin_trap();
    if ([UWRFrankaModeRecoveryClient validateSample] != 1 || [UWRFrankaModeRecoveryClient recoverAndSetCollisionDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRFrankaArmMotionClient validateSample] != 1 || [UWRFrankaArmMotionClient sendRtJointCommandDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRFrankaGripperClient validateSample] != 1 || [UWRFrankaGripperClient executeGraspActionDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRFrankaModelTelemetryClient validateSample] != 1 || [UWRFrankaModelTelemetryClient decodeRobotStateAndElbowDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
