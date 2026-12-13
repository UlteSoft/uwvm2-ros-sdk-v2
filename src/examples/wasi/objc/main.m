// Complete wasi Objective-C example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/wasi/Robot.h>

void _start(void) {
    // Step 1: Allocate runtime-managed observation instance.
    UWRObsWasi *obsObj = [UWRObsWasi create];
    if (!obsObj || [UWRObsWasi sampleSize] != 24u) __builtin_trap();
    // Step 2: Check host extension version and active profile.
    if ([UWRRobotWasi hostVersion] != [UWRRobotWasi defaultVersion]) __builtin_trap();
    if ([UWRRobotWasi hostProfile] != [UWRRobotWasi defaultProfileId]) __builtin_trap();
    // Step 3: Verify observation decode/encode round-trip, DriverEnvelope, wire transcoding, parity & AGP\1.
    if ([UWRRobotWasi verifyObservationRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotWasi verifyDriverEnvelope] != 1) __builtin_trap();
    if ([UWRRobotWasi verifyWireRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotWasi wireTypeCount] != 1u || [UWRRobotWasi officialRecordCount] != 18u || [UWRRobotWasi routeCount] != 3u) __builtin_trap();
    if ([UWRRobotWasi hasOfficialRecord:"__wasi_fdstat_t"] != 1) __builtin_trap();
    if ([UWRRobotWasi hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoWasi hasNativeMethod:"wasi::args_get"] != 1 || [UWRMujocoWasi hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotWasi verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRMujocoWasi verifyProtocol] != 1 || [UWRMujocoWasi submitBytes] != 288u) __builtin_trap();
    if ([UWRWasiCapabilityGrantClient validateSample] != 1 || [UWRWasiCapabilityGrantClient verifyPreopenFdStatDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRWasiDescriptorIoClient validateSample] != 1 || [UWRWasiDescriptorIoClient executeBoundedFdIoDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRWasiClockPollClient validateSample] != 1 || [UWRWasiClockPollClient sampleClockAndPollDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRWasiFdStatTelemetryClient validateSample] != 1 || [UWRWasiFdStatTelemetryClient decodeFdStatStructDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
