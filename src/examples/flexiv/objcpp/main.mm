// Complete flexiv Objective-C++ example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/flexiv/Robot.hh>

extern "C" void _start(void) {
    UWRObsFlexivCpp *obsObj = [UWRObsFlexivCpp create];
    if (!obsObj || [UWRObsFlexivCpp ready] != 1u) __builtin_trap();
    if ([UWRRobotFlexivCpp hostVersion] != [UWRRobotFlexivCpp defaultVersion]) __builtin_trap();
    if ([UWRRobotFlexivCpp hostProfile] != [UWRRobotFlexivCpp defaultProfileId]) __builtin_trap();
    if ([UWRRobotFlexivCpp wireTypeCount] != 80u || [UWRRobotFlexivCpp officialRecordCount] != 80u || [UWRRobotFlexivCpp routeCount] != 4915u) __builtin_trap();
    if ([UWRRobotFlexivCpp hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoFlexivCpp hasNativeMethod:"Gripper.getGripperStates"] != 1 || [UWRMujocoFlexivCpp hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotFlexivCpp verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRRobotFlexivCpp verifyAll] != 1 || [UWRMujocoFlexivCpp verifyProtocol] != 1 || [UWRMujocoFlexivCpp submitBytes] != 288u) __builtin_trap();
    if ([UWRFlexivModeLifecycleClientCpp validateRoundTrip] != 1 || [UWRFlexivModeLifecycleClientCpp enableAndSetRdkModeDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRFlexivRtTorqueMotionClientCpp validateRoundTrip] != 1 || [UWRFlexivRtTorqueMotionClientCpp streamJointTorqueCommandDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRFlexivCartesianGripperClientCpp validateRoundTrip] != 1 || [UWRFlexivCartesianGripperClientCpp setCartesianStiffnessAndGripperDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRFlexivRobotStatesClientCpp validateRoundTrip] != 1 || [UWRFlexivRobotStatesClientCpp decodeRobotStatesAndDigitalIoDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
