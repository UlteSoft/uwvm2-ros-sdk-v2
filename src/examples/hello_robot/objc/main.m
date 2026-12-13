// Complete hello_robot Objective-C example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/hello_robot/Robot.h>

void _start(void) {
    // Step 1: Allocate runtime-managed observation instance.
    UWRObsHelloRobot *obsObj = [UWRObsHelloRobot create];
    if (!obsObj || [UWRObsHelloRobot sampleSize] != 34u) __builtin_trap();
    // Step 2: Check host extension version and active profile.
    if ([UWRRobotHelloRobot hostVersion] != [UWRRobotHelloRobot defaultVersion]) __builtin_trap();
    if ([UWRRobotHelloRobot hostProfile] != [UWRRobotHelloRobot defaultProfileId]) __builtin_trap();
    // Step 3: Verify observation decode/encode round-trip, DriverEnvelope, wire transcoding, parity & AGP\1.
    if ([UWRRobotHelloRobot verifyObservationRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotHelloRobot verifyDriverEnvelope] != 1) __builtin_trap();
    if ([UWRRobotHelloRobot verifyWireRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotHelloRobot wireTypeCount] != 120u || [UWRRobotHelloRobot officialRecordCount] != 120u || [UWRRobotHelloRobot routeCount] != 9280u) __builtin_trap();
    if ([UWRRobotHelloRobot hasOfficialRecord:"action_msgs/msg/GoalInfo"] != 1) __builtin_trap();
    if ([UWRRobotHelloRobot hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoHelloRobot hasNativeMethod:"AbstractRobotClient.at_goal"] != 1 || [UWRMujocoHelloRobot hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotHelloRobot verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRMujocoHelloRobot verifyProtocol] != 1 || [UWRMujocoHelloRobot submitBytes] != 288u) __builtin_trap();
    if ([UWRStretchHomingModeClient validateSample] != 1 || [UWRStretchHomingModeClient homeAndSetRunstopDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRStretchBaseLiftArmClient validateSample] != 1 || [UWRStretchBaseLiftArmClient moveBaseLiftAndArmDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRStretchWristGripperHeadClient validateSample] != 1 || [UWRStretchWristGripperHeadClient setDexWristAndGripperDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRStretchTelemetryClient validateSample] != 1 || [UWRStretchTelemetryClient unpackWaccStatusDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
