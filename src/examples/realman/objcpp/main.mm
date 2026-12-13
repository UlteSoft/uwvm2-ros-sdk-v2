// Complete realman Objective-C++ example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/realman/Robot.hh>

extern "C" void _start(void) {
    UWRObsRealmanCpp *obsObj = [UWRObsRealmanCpp create];
    if (!obsObj || [UWRObsRealmanCpp ready] != 1u) __builtin_trap();
    if ([UWRRobotRealmanCpp hostVersion] != [UWRRobotRealmanCpp defaultVersion]) __builtin_trap();
    if ([UWRRobotRealmanCpp hostProfile] != [UWRRobotRealmanCpp defaultProfileId]) __builtin_trap();
    if ([UWRRobotRealmanCpp wireTypeCount] != 1u || [UWRRobotRealmanCpp officialRecordCount] != 18u || [UWRRobotRealmanCpp routeCount] != 3u) __builtin_trap();
    if ([UWRRobotRealmanCpp hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoRealmanCpp hasNativeMethod:"RM_Arm::rm_create_robot_arm"] != 1 || [UWRMujocoRealmanCpp hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotRealmanCpp verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRRobotRealmanCpp verifyAll] != 1 || [UWRMujocoRealmanCpp verifyProtocol] != 1 || [UWRMujocoRealmanCpp submitBytes] != 288u) __builtin_trap();
    if ([UWRRealmanArmStateClientCpp validateRoundTrip] != 1 || [UWRRealmanArmStateClientCpp setArmPowerAndCollisionDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRRealmanCanfdMoveClientCpp validateRoundTrip] != 1 || [UWRRealmanCanfdMoveClientCpp sendMovejCanfdDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRRealmanForceGripperClientCpp validateRoundTrip] != 1 || [UWRRealmanForceGripperClientCpp pickGripperAndZeroForceDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRRealmanRealtimeTelemetryClientCpp validateRoundTrip] != 1 || [UWRRealmanRealtimeTelemetryClientCpp decodeJointErrorAndStateDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
