// Complete fourier Objective-C++ example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/fourier/Robot.hh>

extern "C" void _start(void) {
    UWRObsFourierCpp *obsObj = [UWRObsFourierCpp create];
    if (!obsObj || [UWRObsFourierCpp ready] != 1u) __builtin_trap();
    if ([UWRRobotFourierCpp hostVersion] != [UWRRobotFourierCpp defaultVersion]) __builtin_trap();
    if ([UWRRobotFourierCpp hostProfile] != [UWRRobotFourierCpp defaultProfileId]) __builtin_trap();
    if ([UWRRobotFourierCpp wireTypeCount] != 45u || [UWRRobotFourierCpp officialRecordCount] != 45u || [UWRRobotFourierCpp routeCount] != 7172u) __builtin_trap();
    if ([UWRRobotFourierCpp hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoFourierCpp hasNativeMethod:"AuroraClient::Init"] != 1 || [UWRMujocoFourierCpp hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotFourierCpp verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRRobotFourierCpp verifyAll] != 1 || [UWRMujocoFourierCpp verifyProtocol] != 1 || [UWRMujocoFourierCpp submitBytes] != 288u) __builtin_trap();
    if ([UWRFourierFsmLifecycleClientCpp validateRoundTrip] != 1 || [UWRFourierFsmLifecycleClientCpp setAuroraFsmStateDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRFourierWholeBodyPdClientCpp validateRoundTrip] != 1 || [UWRFourierWholeBodyPdClientCpp setJointPdCommandDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRFourierDexHandClientCpp validateRoundTrip] != 1 || [UWRFourierDexHandClientCpp setDexHandFingersDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRFourierAuroraTelemetryClientCpp validateRoundTrip] != 1 || [UWRFourierAuroraTelemetryClientCpp decodeAuroraStateDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
