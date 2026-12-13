// Complete deep_robotics Objective-C example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/deep_robotics/Robot.h>

void _start(void) {
    // Step 1: Allocate runtime-managed observation instance.
    UWRObsDeepRobotics *obsObj = [UWRObsDeepRobotics create];
    if (!obsObj || [UWRObsDeepRobotics sampleSize] != 40u) __builtin_trap();
    // Step 2: Check host extension version and active profile.
    if ([UWRRobotDeepRobotics hostVersion] != [UWRRobotDeepRobotics defaultVersion]) __builtin_trap();
    if ([UWRRobotDeepRobotics hostProfile] != [UWRRobotDeepRobotics defaultProfileId]) __builtin_trap();
    // Step 3: Verify observation decode/encode round-trip, DriverEnvelope, wire transcoding, parity & AGP\1.
    if ([UWRRobotDeepRobotics verifyObservationRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotDeepRobotics verifyDriverEnvelope] != 1) __builtin_trap();
    if ([UWRRobotDeepRobotics verifyWireRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotDeepRobotics wireTypeCount] != 44u || [UWRRobotDeepRobotics officialRecordCount] != 44u || [UWRRobotDeepRobotics routeCount] != 435u) __builtin_trap();
    if ([UWRRobotDeepRobotics hasOfficialRecord:"builtin_interfaces/msg/Time"] != 1) __builtin_trap();
    if ([UWRRobotDeepRobotics hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoDeepRobotics hasNativeMethod:"Sender::SendCmd"] != 1 || [UWRMujocoDeepRobotics hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotDeepRobotics verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRMujocoDeepRobotics verifyProtocol] != 1 || [UWRMujocoDeepRobotics submitBytes] != 288u) __builtin_trap();
    if ([UWRDeepRoboticsGaitModeClient validateSample] != 1 || [UWRDeepRoboticsGaitModeClient setLocomotionGaitDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRDeepRoboticsJointTorqueClient validateSample] != 1 || [UWRDeepRoboticsJointTorqueClient sendLegJointCommandDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRDeepRoboticsPayloadIoClient validateSample] != 1 || [UWRDeepRoboticsPayloadIoClient configurePayloadRailsDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRDeepRoboticsStateTelemetryClient validateSample] != 1 || [UWRDeepRoboticsStateTelemetryClient decodeImuAndContactDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
