// Complete realman Objective-C example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/realman/Robot.h>

void _start(void) {
    // Step 1: Allocate runtime-managed observation instance.
    UWRObsRealman *obsObj = [UWRObsRealman create];
    if (!obsObj || [UWRObsRealman sampleSize] != 13u) __builtin_trap();
    // Step 2: Check host extension version and active profile.
    if ([UWRRobotRealman hostVersion] != [UWRRobotRealman defaultVersion]) __builtin_trap();
    if ([UWRRobotRealman hostProfile] != [UWRRobotRealman defaultProfileId]) __builtin_trap();
    // Step 3: Verify observation decode/encode round-trip, DriverEnvelope, wire transcoding, parity & AGP\1.
    if ([UWRRobotRealman verifyObservationRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotRealman verifyDriverEnvelope] != 1) __builtin_trap();
    if ([UWRRobotRealman verifyWireRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotRealman wireTypeCount] != 1u || [UWRRobotRealman officialRecordCount] != 18u || [UWRRobotRealman routeCount] != 3u) __builtin_trap();
    if ([UWRRobotRealman hasOfficialRecord:"rm_ros_interfaces/Jointerrorcode"] != 1) __builtin_trap();
    if ([UWRRobotRealman hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoRealman hasNativeMethod:"RM_Arm::rm_create_robot_arm"] != 1 || [UWRMujocoRealman hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotRealman verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRMujocoRealman verifyProtocol] != 1 || [UWRMujocoRealman submitBytes] != 288u) __builtin_trap();
    if ([UWRRealmanArmStateClient validateSample] != 1 || [UWRRealmanArmStateClient setArmPowerAndCollisionDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRRealmanCanfdMoveClient validateSample] != 1 || [UWRRealmanCanfdMoveClient sendMovejCanfdDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRRealmanForceGripperClient validateSample] != 1 || [UWRRealmanForceGripperClient pickGripperAndZeroForceDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRRealmanRealtimeTelemetryClient validateSample] != 1 || [UWRRealmanRealtimeTelemetryClient decodeJointErrorAndStateDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
