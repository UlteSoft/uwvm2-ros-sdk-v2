// Complete ubtech Objective-C++ example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/ubtech/Robot.hh>

extern "C" void _start(void) {
    UWRObsUbtechCpp *obsObj = [UWRObsUbtechCpp create];
    if (!obsObj || [UWRObsUbtechCpp ready] != 1u) __builtin_trap();
    if ([UWRRobotUbtechCpp hostVersion] != [UWRRobotUbtechCpp defaultVersion]) __builtin_trap();
    if ([UWRRobotUbtechCpp hostProfile] != [UWRRobotUbtechCpp defaultProfileId]) __builtin_trap();
    if ([UWRRobotUbtechCpp wireTypeCount] != 1u || [UWRRobotUbtechCpp officialRecordCount] != 18u || [UWRRobotUbtechCpp routeCount] != 3u) __builtin_trap();
    if ([UWRRobotUbtechCpp hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoUbtechCpp hasNativeMethod:"WalkerSdk::Connect"] != 1 || [UWRMujocoUbtechCpp hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotUbtechCpp verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRRobotUbtechCpp verifyAll] != 1 || [UWRMujocoUbtechCpp verifyProtocol] != 1 || [UWRMujocoUbtechCpp submitBytes] != 288u) __builtin_trap();
    if ([UWRWalkerGaitLifecycleClientCpp validateRoundTrip] != 1 || [UWRWalkerGaitLifecycleClientCpp switchWalkerGaitModeDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRWalkerLimbMotionClientCpp validateRoundTrip] != 1 || [UWRWalkerLimbMotionClientCpp publishLimbJointTargetDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRWalkerHandGraspClientCpp validateRoundTrip] != 1 || [UWRWalkerHandGraspClientCpp executeGraspCandidateDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRWalkerHumanoidTelemetryClientCpp validateRoundTrip] != 1 || [UWRWalkerHumanoidTelemetryClientCpp decodeWalkerTelemetryDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
