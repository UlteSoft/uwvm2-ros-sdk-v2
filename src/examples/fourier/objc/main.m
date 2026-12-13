// Complete fourier Objective-C example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/fourier/Robot.h>

void _start(void) {
    // Step 1: Allocate runtime-managed observation instance.
    UWRObsFourier *obsObj = [UWRObsFourier create];
    if (!obsObj || [UWRObsFourier sampleSize] != 196u) __builtin_trap();
    // Step 2: Check host extension version and active profile.
    if ([UWRRobotFourier hostVersion] != [UWRRobotFourier defaultVersion]) __builtin_trap();
    if ([UWRRobotFourier hostProfile] != [UWRRobotFourier defaultProfileId]) __builtin_trap();
    // Step 3: Verify observation decode/encode round-trip, DriverEnvelope, wire transcoding, parity & AGP\1.
    if ([UWRRobotFourier verifyObservationRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotFourier verifyDriverEnvelope] != 1) __builtin_trap();
    if ([UWRRobotFourier verifyWireRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotFourier wireTypeCount] != 45u || [UWRRobotFourier officialRecordCount] != 45u || [UWRRobotFourier routeCount] != 7172u) __builtin_trap();
    if ([UWRRobotFourier hasOfficialRecord:"fourier_aurora/msg/AuroraState"] != 1) __builtin_trap();
    if ([UWRRobotFourier hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoFourier hasNativeMethod:"AuroraClient::Init"] != 1 || [UWRMujocoFourier hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotFourier verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRMujocoFourier verifyProtocol] != 1 || [UWRMujocoFourier submitBytes] != 288u) __builtin_trap();
    if ([UWRFourierFsmLifecycleClient validateSample] != 1 || [UWRFourierFsmLifecycleClient setAuroraFsmStateDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRFourierWholeBodyPdClient validateSample] != 1 || [UWRFourierWholeBodyPdClient setJointPdCommandDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRFourierDexHandClient validateSample] != 1 || [UWRFourierDexHandClient setDexHandFingersDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRFourierAuroraTelemetryClient validateSample] != 1 || [UWRFourierAuroraTelemetryClient decodeAuroraStateDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
