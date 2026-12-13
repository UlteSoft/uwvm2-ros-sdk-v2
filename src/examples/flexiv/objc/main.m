// Complete flexiv Objective-C example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/flexiv/Robot.h>

void _start(void) {
    // Step 1: Allocate runtime-managed observation instance.
    UWRObsFlexiv *obsObj = [UWRObsFlexiv create];
    if (!obsObj || [UWRObsFlexiv sampleSize] != 6u) __builtin_trap();
    // Step 2: Check host extension version and active profile.
    if ([UWRRobotFlexiv hostVersion] != [UWRRobotFlexiv defaultVersion]) __builtin_trap();
    if ([UWRRobotFlexiv hostProfile] != [UWRRobotFlexiv defaultProfileId]) __builtin_trap();
    // Step 3: Verify observation decode/encode round-trip, DriverEnvelope, wire transcoding, parity & AGP\1.
    if ([UWRRobotFlexiv verifyObservationRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotFlexiv verifyDriverEnvelope] != 1) __builtin_trap();
    if ([UWRRobotFlexiv verifyWireRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotFlexiv wireTypeCount] != 80u || [UWRRobotFlexiv officialRecordCount] != 80u || [UWRRobotFlexiv routeCount] != 4915u) __builtin_trap();
    if ([UWRRobotFlexiv hasOfficialRecord:"action_msgs/msg/GoalInfo"] != 1) __builtin_trap();
    if ([UWRRobotFlexiv hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoFlexiv hasNativeMethod:"Gripper.getGripperStates"] != 1 || [UWRMujocoFlexiv hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotFlexiv verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRMujocoFlexiv verifyProtocol] != 1 || [UWRMujocoFlexiv submitBytes] != 288u) __builtin_trap();
    if ([UWRFlexivModeLifecycleClient validateSample] != 1 || [UWRFlexivModeLifecycleClient enableAndSetRdkModeDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRFlexivRtTorqueMotionClient validateSample] != 1 || [UWRFlexivRtTorqueMotionClient streamJointTorqueCommandDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRFlexivCartesianGripperClient validateSample] != 1 || [UWRFlexivCartesianGripperClient setCartesianStiffnessAndGripperDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRFlexivRobotStatesClient validateSample] != 1 || [UWRFlexivRobotStatesClient decodeRobotStatesAndDigitalIoDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
