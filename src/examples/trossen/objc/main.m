// Complete trossen Objective-C example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/trossen/Robot.h>

void _start(void) {
    // Step 1: Allocate runtime-managed observation instance.
    UWRObsTrossen *obsObj = [UWRObsTrossen create];
    if (!obsObj || [UWRObsTrossen sampleSize] != 36u) __builtin_trap();
    // Step 2: Check host extension version and active profile.
    if ([UWRRobotTrossen hostVersion] != [UWRRobotTrossen defaultVersion]) __builtin_trap();
    if ([UWRRobotTrossen hostProfile] != [UWRRobotTrossen defaultProfileId]) __builtin_trap();
    // Step 3: Verify observation decode/encode round-trip, DriverEnvelope, wire transcoding, parity & AGP\1.
    if ([UWRRobotTrossen verifyObservationRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotTrossen verifyDriverEnvelope] != 1) __builtin_trap();
    if ([UWRRobotTrossen verifyWireRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotTrossen wireTypeCount] != 1u || [UWRRobotTrossen officialRecordCount] != 19u || [UWRRobotTrossen routeCount] != 6u) __builtin_trap();
    if ([UWRRobotTrossen hasOfficialRecord:"interbotix_xs_msgs/JointTemps"] != 1) __builtin_trap();
    if ([UWRRobotTrossen hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoTrossen hasNativeMethod:"InterbotixManipulatorXS::start_robot"] != 1 || [UWRMujocoTrossen hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotTrossen verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRMujocoTrossen verifyProtocol] != 1 || [UWRMujocoTrossen submitBytes] != 288u) __builtin_trap();
    if ([UWRInterbotixModeConfigClient validateSample] != 1 || [UWRInterbotixModeConfigClient setOperatingModeAndTorqueDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRInterbotixJointGroupClient validateSample] != 1 || [UWRInterbotixJointGroupClient publishJointGroupCommandDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRInterbotixGripperPwmClient validateSample] != 1 || [UWRInterbotixGripperPwmClient actuateGripperPwmDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRInterbotixArmTelemetryClient validateSample] != 1 || [UWRInterbotixArmTelemetryClient readJointTempsAndLoadsDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
