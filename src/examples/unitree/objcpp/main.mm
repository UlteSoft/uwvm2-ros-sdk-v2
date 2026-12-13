// Complete unitree Objective-C++ example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/unitree/Robot.hh>

extern "C" void _start(void) {
    UWRObsUnitreeCpp *obsObj = [UWRObsUnitreeCpp create];
    if (!obsObj || [UWRObsUnitreeCpp ready] != 1u) __builtin_trap();
    if ([UWRRobotUnitreeCpp hostVersion] != [UWRRobotUnitreeCpp defaultVersion]) __builtin_trap();
    if ([UWRRobotUnitreeCpp hostProfile] != [UWRRobotUnitreeCpp defaultProfileId]) __builtin_trap();
    if ([UWRRobotUnitreeCpp wireTypeCount] != 3u || [UWRRobotUnitreeCpp officialRecordCount] != 43u || [UWRRobotUnitreeCpp routeCount] != 3u) __builtin_trap();
    if ([UWRRobotUnitreeCpp hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoUnitreeCpp hasNativeMethod:"SportClient::Init"] != 1 || [UWRMujocoUnitreeCpp hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotUnitreeCpp verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRRobotUnitreeCpp verifyAll] != 1 || [UWRMujocoUnitreeCpp verifyProtocol] != 1 || [UWRMujocoUnitreeCpp submitBytes] != 288u) __builtin_trap();
    if ([UWRUnitreeSportClientCpp validateRoundTrip] != 1 || [UWRUnitreeSportClientCpp callSportApiCommandDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRUnitreeLowLevelMotorClientCpp validateRoundTrip] != 1 || [UWRUnitreeLowLevelMotorClientCpp publishLowCmdMotorDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRUnitreeVuiObstacleClientCpp validateRoundTrip] != 1 || [UWRUnitreeVuiObstacleClientCpp configureVuiAndAvoidanceDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRUnitreeBmsTelemetryClientCpp validateRoundTrip] != 1 || [UWRUnitreeBmsTelemetryClientCpp decodeBmsAndSportStateDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
