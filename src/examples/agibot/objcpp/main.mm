// Complete agibot Objective-C++ example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/agibot/Robot.hh>

extern "C" void _start(void) {
    UWRObsAgibotCpp *obsObj = [UWRObsAgibotCpp create];
    if (!obsObj || [UWRObsAgibotCpp ready] != 1u) __builtin_trap();
    if ([UWRRobotAgibotCpp hostVersion] != [UWRRobotAgibotCpp defaultVersion]) __builtin_trap();
    if ([UWRRobotAgibotCpp hostProfile] != 0u) __builtin_trap();
    if ([UWRRobotAgibotCpp wireTypeCount] != 133u || [UWRRobotAgibotCpp officialRecordCount] != 133u || [UWRRobotAgibotCpp routeCount] != 358u) __builtin_trap();
    if ([UWRRobotAgibotCpp hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoAgibotCpp hasNativeMethod:"AimdkClient::GetMcAction"] != 1 || [UWRMujocoAgibotCpp hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotAgibotCpp verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRRobotAgibotCpp verifyAll] != 1 || [UWRMujocoAgibotCpp verifyProtocol] != 1 || [UWRMujocoAgibotCpp submitBytes] != 288u) __builtin_trap();
    if ([UWRAimdkLifecycleClientCpp validateRoundTrip] != 1 || [UWRAimdkLifecycleClientCpp transitionMcActionDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRAimdkWholeBodyMotionClientCpp validateRoundTrip] != 1 || [UWRAimdkWholeBodyMotionClientCpp publishWholeBodyJointsDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRAimdkDexHandEffectorClientCpp validateRoundTrip] != 1 || [UWRAimdkDexHandEffectorClientCpp setDexHandGraspDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRAimdkSystemTelemetryClientCpp validateRoundTrip] != 1 || [UWRAimdkSystemTelemetryClientCpp decodeSystemTelemetryDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
