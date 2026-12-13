// Complete franka Objective-C++ example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/franka/Robot.hh>

extern "C" void _start(void) {
    UWRObsFrankaCpp *obsObj = [UWRObsFrankaCpp create];
    if (!obsObj || [UWRObsFrankaCpp ready] != 1u) __builtin_trap();
    if ([UWRRobotFrankaCpp hostVersion] != [UWRRobotFrankaCpp defaultVersion]) __builtin_trap();
    if ([UWRRobotFrankaCpp hostProfile] != [UWRRobotFrankaCpp defaultProfileId]) __builtin_trap();
    if ([UWRRobotFrankaCpp wireTypeCount] != 172u || [UWRRobotFrankaCpp officialRecordCount] != 200u || [UWRRobotFrankaCpp routeCount] != 13431u) __builtin_trap();
    if ([UWRRobotFrankaCpp hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoFrankaCpp hasNativeMethod:"franka::Torques::Torques"] != 1 || [UWRMujocoFrankaCpp hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotFrankaCpp verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRRobotFrankaCpp verifyAll] != 1 || [UWRMujocoFrankaCpp verifyProtocol] != 1 || [UWRMujocoFrankaCpp submitBytes] != 288u) __builtin_trap();
    if ([UWRFrankaModeRecoveryClientCpp validateRoundTrip] != 1 || [UWRFrankaModeRecoveryClientCpp recoverAndSetCollisionDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRFrankaArmMotionClientCpp validateRoundTrip] != 1 || [UWRFrankaArmMotionClientCpp sendRtJointCommandDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRFrankaGripperClientCpp validateRoundTrip] != 1 || [UWRFrankaGripperClientCpp executeGraspActionDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRFrankaModelTelemetryClientCpp validateRoundTrip] != 1 || [UWRFrankaModelTelemetryClientCpp decodeRobotStateAndElbowDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
