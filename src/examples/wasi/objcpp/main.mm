// Complete wasi Objective-C++ example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/wasi/Robot.hh>

extern "C" void _start(void) {
    UWRObsWasiCpp *obsObj = [UWRObsWasiCpp create];
    if (!obsObj || [UWRObsWasiCpp ready] != 1u) __builtin_trap();
    if ([UWRRobotWasiCpp hostVersion] != [UWRRobotWasiCpp defaultVersion]) __builtin_trap();
    if ([UWRRobotWasiCpp hostProfile] != [UWRRobotWasiCpp defaultProfileId]) __builtin_trap();
    if ([UWRRobotWasiCpp wireTypeCount] != 1u || [UWRRobotWasiCpp officialRecordCount] != 18u || [UWRRobotWasiCpp routeCount] != 3u) __builtin_trap();
    if ([UWRRobotWasiCpp hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoWasiCpp hasNativeMethod:"wasi::args_get"] != 1 || [UWRMujocoWasiCpp hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotWasiCpp verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRRobotWasiCpp verifyAll] != 1 || [UWRMujocoWasiCpp verifyProtocol] != 1 || [UWRMujocoWasiCpp submitBytes] != 288u) __builtin_trap();
    if ([UWRWasiCapabilityGrantClientCpp validateRoundTrip] != 1 || [UWRWasiCapabilityGrantClientCpp verifyPreopenFdStatDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRWasiDescriptorIoClientCpp validateRoundTrip] != 1 || [UWRWasiDescriptorIoClientCpp executeBoundedFdIoDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRWasiClockPollClientCpp validateRoundTrip] != 1 || [UWRWasiClockPollClientCpp sampleClockAndPollDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRWasiFdStatTelemetryClientCpp validateRoundTrip] != 1 || [UWRWasiFdStatTelemetryClientCpp decodeFdStatStructDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
