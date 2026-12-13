// Complete yaskawa Objective-C example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/yaskawa/Robot.h>

void _start(void) {
    // Step 1: Allocate runtime-managed observation instance.
    UWRObsYaskawa *obsObj = [UWRObsYaskawa create];
    if (!obsObj || [UWRObsYaskawa sampleSize] != 32u) __builtin_trap();
    // Step 2: Check host extension version and active profile.
    if ([UWRRobotYaskawa hostVersion] != [UWRRobotYaskawa defaultVersion]) __builtin_trap();
    if ([UWRRobotYaskawa hostProfile] != [UWRRobotYaskawa defaultProfileId]) __builtin_trap();
    // Step 3: Verify observation decode/encode round-trip, DriverEnvelope, wire transcoding, parity & AGP\1.
    if ([UWRRobotYaskawa verifyObservationRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotYaskawa verifyDriverEnvelope] != 1) __builtin_trap();
    if ([UWRRobotYaskawa verifyWireRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotYaskawa wireTypeCount] != 1u || [UWRRobotYaskawa officialRecordCount] != 19u || [UWRRobotYaskawa routeCount] != 3u) __builtin_trap();
    if ([UWRRobotYaskawa hasOfficialRecord:"motoros2_interfaces/ErrorInfo"] != 1) __builtin_trap();
    if ([UWRRobotYaskawa hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoYaskawa hasNativeMethod:"MotoRos2::Init"] != 1 || [UWRMujocoYaskawa hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotYaskawa verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRMujocoYaskawa verifyProtocol] != 1 || [UWRMujocoYaskawa submitBytes] != 288u) __builtin_trap();
    if ([UWRMotoRos2ServoModeClient validateSample] != 1 || [UWRMotoRos2ServoModeClient startTrajectoryModeDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRMotoRos2TrajQueueClient validateSample] != 1 || [UWRMotoRos2TrajQueueClient sendJointTrajectoryPointDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRMotoRos2IoRegisterClient validateSample] != 1 || [UWRMotoRos2IoRegisterClient writeSingleIoAddressDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRMotoRos2StatusTelemetryClient validateSample] != 1 || [UWRMotoRos2StatusTelemetryClient decodeErrorInfoAndStatusDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
