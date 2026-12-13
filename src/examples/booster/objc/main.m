// Complete booster Objective-C example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/booster/Robot.h>

void _start(void) {
    // Step 1: Allocate runtime-managed observation instance.
    UWRObsBooster *obsObj = [UWRObsBooster create];
    if (!obsObj || [UWRObsBooster sampleSize] != 40u) __builtin_trap();
    // Step 2: Check host extension version and active profile.
    if ([UWRRobotBooster hostVersion] != [UWRRobotBooster defaultVersion]) __builtin_trap();
    if ([UWRRobotBooster hostProfile] != [UWRRobotBooster defaultProfileId]) __builtin_trap();
    // Step 3: Verify observation decode/encode round-trip, DriverEnvelope, wire transcoding, parity & AGP\1.
    if ([UWRRobotBooster verifyObservationRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotBooster verifyDriverEnvelope] != 1) __builtin_trap();
    if ([UWRRobotBooster verifyWireRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotBooster wireTypeCount] != 44u || [UWRRobotBooster officialRecordCount] != 44u || [UWRRobotBooster routeCount] != 256u) __builtin_trap();
    if ([UWRRobotBooster hasOfficialRecord:"booster_interface/msg/BoosterApiReqMsg"] != 1) __builtin_trap();
    if ([UWRRobotBooster hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoBooster hasNativeMethod:"B1LocoClient::Init"] != 1 || [UWRMujocoBooster hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotBooster verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRMujocoBooster verifyProtocol] != 1 || [UWRMujocoBooster submitBytes] != 288u) __builtin_trap();
    if ([UWRBoosterLocoModeClient validateSample] != 1 || [UWRBoosterLocoModeClient changeLocomotionModeDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRBoosterLowMotorClient validateSample] != 1 || [UWRBoosterLowMotorClient publishLowLevelMotorCmdDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRBoosterHeadHandAuxClient validateSample] != 1 || [UWRBoosterHeadHandAuxClient rotateHeadAndControlHandDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRBoosterDiagTelemetryClient validateSample] != 1 || [UWRBoosterDiagTelemetryClient decodeImuAndMotorDiagDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
