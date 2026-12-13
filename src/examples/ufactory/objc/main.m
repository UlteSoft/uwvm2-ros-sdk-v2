// Complete ufactory Objective-C example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/ufactory/Robot.h>

void _start(void) {
    // Step 1: Allocate runtime-managed observation instance.
    UWRObsUfactory *obsObj = [UWRObsUfactory create];
    if (!obsObj || [UWRObsUfactory sampleSize] != 16u) __builtin_trap();
    // Step 2: Check host extension version and active profile.
    if ([UWRRobotUfactory hostVersion] != [UWRRobotUfactory defaultVersion]) __builtin_trap();
    if ([UWRRobotUfactory hostProfile] != [UWRRobotUfactory defaultProfileId]) __builtin_trap();
    // Step 3: Verify observation decode/encode round-trip, DriverEnvelope, wire transcoding, parity & AGP\1.
    if ([UWRRobotUfactory verifyObservationRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotUfactory verifyDriverEnvelope] != 1) __builtin_trap();
    if ([UWRRobotUfactory verifyWireRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotUfactory wireTypeCount] != 1u || [UWRRobotUfactory officialRecordCount] != 20u || [UWRRobotUfactory routeCount] != 6u) __builtin_trap();
    if ([UWRRobotUfactory hasOfficialRecord:"xarm_msgs/IOState"] != 1) __builtin_trap();
    if ([UWRRobotUfactory hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoUfactory hasNativeMethod:"XArmAPI::motion_enable"] != 1 || [UWRMujocoUfactory hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotUfactory verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRMujocoUfactory verifyProtocol] != 1 || [UWRMujocoUfactory submitBytes] != 288u) __builtin_trap();
    if ([UWRXArmMotionStateClient validateSample] != 1 || [UWRXArmMotionStateClient enableAndConfigureModeDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRXArmServoMotionClient validateSample] != 1 || [UWRXArmServoMotionClient sendServoJointSetpointDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRXArmGripperCioClient validateSample] != 1 || [UWRXArmGripperCioClient controlGripperAndGpioDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRXArmRealtimeTelemetryClient validateSample] != 1 || [UWRXArmRealtimeTelemetryClient decodeIoAndErrorStateDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
