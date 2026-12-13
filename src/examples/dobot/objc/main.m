// Complete dobot Objective-C example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/dobot/Robot.h>

void _start(void) {
    // Step 1: Allocate runtime-managed observation instance.
    UWRObsDobot *obsObj = [UWRObsDobot create];
    if (!obsObj || [UWRObsDobot sampleSize] != 6u) __builtin_trap();
    // Step 2: Check host extension version and active profile.
    if ([UWRRobotDobot hostVersion] != [UWRRobotDobot defaultVersion]) __builtin_trap();
    if ([UWRRobotDobot hostProfile] != [UWRRobotDobot defaultProfileId]) __builtin_trap();
    // Step 3: Verify observation decode/encode round-trip, DriverEnvelope, wire transcoding, parity & AGP\1.
    if ([UWRRobotDobot verifyObservationRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotDobot verifyDriverEnvelope] != 1) __builtin_trap();
    if ([UWRRobotDobot verifyWireRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotDobot wireTypeCount] != 294u || [UWRRobotDobot officialRecordCount] != 294u || [UWRRobotDobot routeCount] != 1206u) __builtin_trap();
    if ([UWRRobotDobot hasOfficialRecord:"action_msgs/msg/GoalInfo"] != 1) __builtin_trap();
    if ([UWRRobotDobot hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoDobot hasNativeMethod:"DobotDashboard::EnableRobot"] != 1 || [UWRMujocoDobot hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotDobot verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRMujocoDobot verifyProtocol] != 1 || [UWRMujocoDobot submitBytes] != 288u) __builtin_trap();
    if ([UWRDobotDashboardClient validateSample] != 1 || [UWRDobotDashboardClient enableAndClearErrorDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRDobotMotionMoveClient validateSample] != 1 || [UWRDobotMotionMoveClient sendMovJOrServoJDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRDobotToolIoGripperClient validateSample] != 1 || [UWRDobotToolIoGripperClient setToolDigitalOutputDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRDobotRealtimeTelemetryClient validateSample] != 1 || [UWRDobotRealtimeTelemetryClient readRobotStatusPacketDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
