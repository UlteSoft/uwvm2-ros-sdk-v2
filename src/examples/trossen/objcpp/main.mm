// Complete trossen Objective-C++ example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/trossen/Robot.hh>

extern "C" void _start(void) {
    UWRObsTrossenCpp *obsObj = [UWRObsTrossenCpp create];
    if (!obsObj || [UWRObsTrossenCpp ready] != 1u) __builtin_trap();
    if ([UWRRobotTrossenCpp hostVersion] != [UWRRobotTrossenCpp defaultVersion]) __builtin_trap();
    if ([UWRRobotTrossenCpp hostProfile] != [UWRRobotTrossenCpp defaultProfileId]) __builtin_trap();
    if ([UWRRobotTrossenCpp wireTypeCount] != 1u || [UWRRobotTrossenCpp officialRecordCount] != 19u || [UWRRobotTrossenCpp routeCount] != 6u) __builtin_trap();
    if ([UWRRobotTrossenCpp hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoTrossenCpp hasNativeMethod:"InterbotixManipulatorXS::start_robot"] != 1 || [UWRMujocoTrossenCpp hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotTrossenCpp verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRRobotTrossenCpp verifyAll] != 1 || [UWRMujocoTrossenCpp verifyProtocol] != 1 || [UWRMujocoTrossenCpp submitBytes] != 288u) __builtin_trap();
    if ([UWRInterbotixModeConfigClientCpp validateRoundTrip] != 1 || [UWRInterbotixModeConfigClientCpp setOperatingModeAndTorqueDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRInterbotixJointGroupClientCpp validateRoundTrip] != 1 || [UWRInterbotixJointGroupClientCpp publishJointGroupCommandDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRInterbotixGripperPwmClientCpp validateRoundTrip] != 1 || [UWRInterbotixGripperPwmClientCpp actuateGripperPwmDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRInterbotixArmTelemetryClientCpp validateRoundTrip] != 1 || [UWRInterbotixArmTelemetryClientCpp readJointTempsAndLoadsDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
