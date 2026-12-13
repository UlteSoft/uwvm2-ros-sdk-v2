// Complete yaskawa Objective-C++ example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/yaskawa/Robot.hh>

extern "C" void _start(void) {
    UWRObsYaskawaCpp *obsObj = [UWRObsYaskawaCpp create];
    if (!obsObj || [UWRObsYaskawaCpp ready] != 1u) __builtin_trap();
    if ([UWRRobotYaskawaCpp hostVersion] != [UWRRobotYaskawaCpp defaultVersion]) __builtin_trap();
    if ([UWRRobotYaskawaCpp hostProfile] != [UWRRobotYaskawaCpp defaultProfileId]) __builtin_trap();
    if ([UWRRobotYaskawaCpp wireTypeCount] != 1u || [UWRRobotYaskawaCpp officialRecordCount] != 19u || [UWRRobotYaskawaCpp routeCount] != 3u) __builtin_trap();
    if ([UWRRobotYaskawaCpp hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoYaskawaCpp hasNativeMethod:"MotoRos2::Init"] != 1 || [UWRMujocoYaskawaCpp hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotYaskawaCpp verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRRobotYaskawaCpp verifyAll] != 1 || [UWRMujocoYaskawaCpp verifyProtocol] != 1 || [UWRMujocoYaskawaCpp submitBytes] != 288u) __builtin_trap();
    if ([UWRMotoRos2ServoModeClientCpp validateRoundTrip] != 1 || [UWRMotoRos2ServoModeClientCpp startTrajectoryModeDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRMotoRos2TrajQueueClientCpp validateRoundTrip] != 1 || [UWRMotoRos2TrajQueueClientCpp sendJointTrajectoryPointDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRMotoRos2IoRegisterClientCpp validateRoundTrip] != 1 || [UWRMotoRos2IoRegisterClientCpp writeSingleIoAddressDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRMotoRos2StatusTelemetryClientCpp validateRoundTrip] != 1 || [UWRMotoRos2StatusTelemetryClientCpp decodeErrorInfoAndStatusDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
