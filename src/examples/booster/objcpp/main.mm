// Complete booster Objective-C++ example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/booster/Robot.hh>

extern "C" void _start(void) {
    UWRObsBoosterCpp *obsObj = [UWRObsBoosterCpp create];
    if (!obsObj || [UWRObsBoosterCpp ready] != 1u) __builtin_trap();
    if ([UWRRobotBoosterCpp hostVersion] != [UWRRobotBoosterCpp defaultVersion]) __builtin_trap();
    if ([UWRRobotBoosterCpp hostProfile] != [UWRRobotBoosterCpp defaultProfileId]) __builtin_trap();
    if ([UWRRobotBoosterCpp wireTypeCount] != 44u || [UWRRobotBoosterCpp officialRecordCount] != 44u || [UWRRobotBoosterCpp routeCount] != 256u) __builtin_trap();
    if ([UWRRobotBoosterCpp hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoBoosterCpp hasNativeMethod:"B1LocoClient::Init"] != 1 || [UWRMujocoBoosterCpp hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotBoosterCpp verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRRobotBoosterCpp verifyAll] != 1 || [UWRMujocoBoosterCpp verifyProtocol] != 1 || [UWRMujocoBoosterCpp submitBytes] != 288u) __builtin_trap();
    if ([UWRBoosterLocoModeClientCpp validateRoundTrip] != 1 || [UWRBoosterLocoModeClientCpp changeLocomotionModeDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRBoosterLowMotorClientCpp validateRoundTrip] != 1 || [UWRBoosterLowMotorClientCpp publishLowLevelMotorCmdDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRBoosterHeadHandAuxClientCpp validateRoundTrip] != 1 || [UWRBoosterHeadHandAuxClientCpp rotateHeadAndControlHandDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRBoosterDiagTelemetryClientCpp validateRoundTrip] != 1 || [UWRBoosterDiagTelemetryClientCpp decodeImuAndMotorDiagDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
