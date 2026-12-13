// Complete leju Objective-C++ example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/leju/Robot.hh>

extern "C" void _start(void) {
    UWRObsLejuCpp *obsObj = [UWRObsLejuCpp create];
    if (!obsObj || [UWRObsLejuCpp ready] != 1u) __builtin_trap();
    if ([UWRRobotLejuCpp hostVersion] != [UWRRobotLejuCpp defaultVersion]) __builtin_trap();
    if ([UWRRobotLejuCpp hostProfile] != [UWRRobotLejuCpp defaultProfileId]) __builtin_trap();
    if ([UWRRobotLejuCpp wireTypeCount] != 1u || [UWRRobotLejuCpp officialRecordCount] != 17u || [UWRRobotLejuCpp routeCount] != 6u) __builtin_trap();
    if ([UWRRobotLejuCpp hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoLejuCpp hasNativeMethod:"KuavoRobot::init"] != 1 || [UWRMujocoLejuCpp hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotLejuCpp verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRRobotLejuCpp verifyAll] != 1 || [UWRMujocoLejuCpp verifyProtocol] != 1 || [UWRMujocoLejuCpp submitBytes] != 288u) __builtin_trap();
    if ([UWRKuavoPhaseLifecycleClientCpp validateRoundTrip] != 1 || [UWRKuavoPhaseLifecycleClientCpp changeGaitPhaseAndArmModeDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRKuavoWholeBodyMotionClientCpp validateRoundTrip] != 1 || [UWRKuavoWholeBodyMotionClientCpp publishWholeBodyCmdDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRKuavoDexHandHeadClientCpp validateRoundTrip] != 1 || [UWRKuavoDexHandHeadClientCpp controlDexHandAndHeadDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRKuavoHumanoidTelemetryClientCpp validateRoundTrip] != 1 || [UWRKuavoHumanoidTelemetryClientCpp readBatteryAndSensorsDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
