// Complete kinova Objective-C++ example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/kinova/Robot.hh>

extern "C" void _start(void) {
    UWRObsKinovaCpp *obsObj = [UWRObsKinovaCpp create];
    if (!obsObj || [UWRObsKinovaCpp ready] != 1u) __builtin_trap();
    if ([UWRRobotKinovaCpp hostVersion] != [UWRRobotKinovaCpp defaultVersion]) __builtin_trap();
    if ([UWRRobotKinovaCpp hostProfile] != [UWRRobotKinovaCpp defaultProfileId]) __builtin_trap();
    if ([UWRRobotKinovaCpp wireTypeCount] != 55u || [UWRRobotKinovaCpp officialRecordCount] != 55u || [UWRRobotKinovaCpp routeCount] != 11489u) __builtin_trap();
    if ([UWRRobotKinovaCpp hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoKinovaCpp hasNativeMethod:"ethcomm.Ethernet_Communication_BroadcastSendPacket"] != 1 || [UWRMujocoKinovaCpp hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotKinovaCpp verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRRobotKinovaCpp verifyAll] != 1 || [UWRMujocoKinovaCpp verifyProtocol] != 1 || [UWRMujocoKinovaCpp submitBytes] != 288u) __builtin_trap();
    if ([UWRKortexBaseConfigClientCpp validateRoundTrip] != 1 || [UWRKortexBaseConfigClientCpp configureServoingAndFaultsDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRKortexBaseCyclicClientCpp validateRoundTrip] != 1 || [UWRKortexBaseCyclicClientCpp refreshCyclicActuatorCmdDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRKortexGripperClientCpp validateRoundTrip] != 1 || [UWRKortexGripperClientCpp sendGripperCommandDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRKortexFeedbackTelemetryClientCpp validateRoundTrip] != 1 || [UWRKortexFeedbackTelemetryClientCpp decodeActuatorCyclicFeedbackDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
