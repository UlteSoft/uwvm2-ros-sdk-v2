// Complete universal_robots Objective-C++ example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/universal_robots/Robot.hh>

extern "C" void _start(void) {
    UWRObsUniversalRobotsCpp *obsObj = [UWRObsUniversalRobotsCpp create];
    if (!obsObj || [UWRObsUniversalRobotsCpp ready] != 1u) __builtin_trap();
    if ([UWRRobotUniversalRobotsCpp hostVersion] != [UWRRobotUniversalRobotsCpp defaultVersion]) __builtin_trap();
    if ([UWRRobotUniversalRobotsCpp hostProfile] != [UWRRobotUniversalRobotsCpp defaultProfileId]) __builtin_trap();
    if ([UWRRobotUniversalRobotsCpp wireTypeCount] != 3u || [UWRRobotUniversalRobotsCpp officialRecordCount] != 96u || [UWRRobotUniversalRobotsCpp routeCount] != 3u) __builtin_trap();
    if ([UWRRobotUniversalRobotsCpp hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoUniversalRobotsCpp hasNativeMethod:"RTDEControlInterface::moveJ"] != 1 || [UWRMujocoUniversalRobotsCpp hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotUniversalRobotsCpp verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRRobotUniversalRobotsCpp verifyAll] != 1 || [UWRMujocoUniversalRobotsCpp verifyProtocol] != 1 || [UWRMujocoUniversalRobotsCpp submitBytes] != 288u) __builtin_trap();
    if ([UWRUrDashboardClientCpp validateRoundTrip] != 1 || [UWRUrDashboardClientCpp powerOnAndReleaseBrakesDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRUrRtdeControlClientCpp validateRoundTrip] != 1 || [UWRUrRtdeControlClientCpp sendRtdeServoJDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRUrToolIoClientCpp validateRoundTrip] != 1 || [UWRUrToolIoClientCpp setToolVoltageAndPayloadDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRUrRtdeReceiveClientCpp validateRoundTrip] != 1 || [UWRUrRtdeReceiveClientCpp readRtdeAndSafetyStatusDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
