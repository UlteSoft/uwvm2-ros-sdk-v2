// Complete abb Objective-C++ example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/abb/Robot.hh>

extern "C" void _start(void) {
    UWRObsAbbCpp *obsObj = [UWRObsAbbCpp create];
    if (!obsObj || [UWRObsAbbCpp ready] != 1u) __builtin_trap();
    if ([UWRRobotAbbCpp hostVersion] != [UWRRobotAbbCpp defaultVersion]) __builtin_trap();
    if ([UWRRobotAbbCpp hostProfile] != [UWRRobotAbbCpp defaultProfileId]) __builtin_trap();
    if ([UWRRobotAbbCpp wireTypeCount] != 3u || [UWRRobotAbbCpp officialRecordCount] != 139u || [UWRRobotAbbCpp routeCount] != 6u) __builtin_trap();
    if ([UWRRobotAbbCpp hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoAbbCpp hasNativeMethod:"Channel::getMechanicalUnitGroupName"] != 1 || [UWRMujocoAbbCpp hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotAbbCpp verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRRobotAbbCpp verifyAll] != 1 || [UWRMujocoAbbCpp verifyProtocol] != 1 || [UWRMujocoAbbCpp submitBytes] != 288u) __builtin_trap();
    if ([UWRAbbRwsStateMachineClientCpp validateRoundTrip] != 1 || [UWRAbbRwsStateMachineClientCpp setAutoMotorsAndRapidDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRAbbEgmGuidanceClientCpp validateRoundTrip] != 1 || [UWRAbbEgmGuidanceClientCpp sendEgmJointReferenceDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRAbbRapidIoClientCpp validateRoundTrip] != 1 || [UWRAbbRapidIoClientCpp writeSignalAndSymbolDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRAbbControllerMonitorClientCpp validateRoundTrip] != 1 || [UWRAbbControllerMonitorClientCpp monitorControllerStateDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
