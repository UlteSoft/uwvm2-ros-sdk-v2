// Complete boston_dynamics Objective-C++ example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/boston_dynamics/Robot.hh>

extern "C" void _start(void) {
    UWRObsBostonDynamicsCpp *obsObj = [UWRObsBostonDynamicsCpp create];
    if (!obsObj || [UWRObsBostonDynamicsCpp ready] != 1u) __builtin_trap();
    if ([UWRRobotBostonDynamicsCpp hostVersion] != [UWRRobotBostonDynamicsCpp defaultVersion]) __builtin_trap();
    if ([UWRRobotBostonDynamicsCpp hostProfile] != [UWRRobotBostonDynamicsCpp defaultProfileId]) __builtin_trap();
    if ([UWRRobotBostonDynamicsCpp wireTypeCount] != 1319u || [UWRRobotBostonDynamicsCpp officialRecordCount] != 1319u || [UWRRobotBostonDynamicsCpp routeCount] != 599u) __builtin_trap();
    if ([UWRRobotBostonDynamicsCpp hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoBostonDynamicsCpp hasNativeMethod:"LeaseClient::AcquireLease"] != 1 || [UWRMujocoBostonDynamicsCpp hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotBostonDynamicsCpp verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRRobotBostonDynamicsCpp verifyAll] != 1 || [UWRMujocoBostonDynamicsCpp verifyProtocol] != 1 || [UWRMujocoBostonDynamicsCpp submitBytes] != 288u) __builtin_trap();
    if ([UWRSpotLeasePowerClientCpp validateRoundTrip] != 1 || [UWRSpotLeasePowerClientCpp acquireLeaseAndPowerOnDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRSpotMobilityCommandClientCpp validateRoundTrip] != 1 || [UWRSpotMobilityCommandClientCpp sendSe2VelocityCommandDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRSpotArmGripperClientCpp validateRoundTrip] != 1 || [UWRSpotArmGripperClientCpp commandArmClawGripperDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRSpotStateMetricsClientCpp validateRoundTrip] != 1 || [UWRSpotStateMetricsClientCpp pollRobotStateAndCloudDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
