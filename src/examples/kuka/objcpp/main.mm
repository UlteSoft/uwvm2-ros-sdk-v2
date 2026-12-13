// Complete kuka Objective-C++ example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/kuka/Robot.hh>

extern "C" void _start(void) {
    UWRObsKukaCpp *obsObj = [UWRObsKukaCpp create];
    if (!obsObj || [UWRObsKukaCpp ready] != 1u) __builtin_trap();
    if ([UWRRobotKukaCpp hostVersion] != [UWRRobotKukaCpp defaultVersion]) __builtin_trap();
    if ([UWRRobotKukaCpp hostProfile] != [UWRRobotKukaCpp defaultProfileId]) __builtin_trap();
    if ([UWRRobotKukaCpp wireTypeCount] != 67u || [UWRRobotKukaCpp officialRecordCount] != 67u || [UWRRobotKukaCpp routeCount] != 3575u) __builtin_trap();
    if ([UWRRobotKukaCpp hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoKukaCpp hasNativeMethod:"kuka.fri.CartesianVector"] != 1 || [UWRMujocoKukaCpp hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotKukaCpp verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRRobotKukaCpp verifyAll] != 1 || [UWRMujocoKukaCpp verifyProtocol] != 1 || [UWRMujocoKukaCpp submitBytes] != 288u) __builtin_trap();
    if ([UWRKukaFriSessionClientCpp validateRoundTrip] != 1 || [UWRKukaFriSessionClientCpp configureFriSessionModeDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRKukaFriJointOverlayClientCpp validateRoundTrip] != 1 || [UWRKukaFriJointOverlayClientCpp sendFriJointImpedanceCmdDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRKukaRsiCartesianIoClientCpp validateRoundTrip] != 1 || [UWRKukaRsiCartesianIoClientCpp sendRsiCartesianCorrDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRKukaFriMonitorClientCpp validateRoundTrip] != 1 || [UWRKukaFriMonitorClientCpp readKssAndFriTelemetryDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
