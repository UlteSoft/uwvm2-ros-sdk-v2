// Complete abb Objective-C example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/abb/Robot.h>

void _start(void) {
    // Step 1: Allocate runtime-managed observation instance.
    UWRObsAbb *obsObj = [UWRObsAbb create];
    if (!obsObj || [UWRObsAbb sampleSize] != 12u) __builtin_trap();
    // Step 2: Check host extension version and active profile.
    if ([UWRRobotAbb hostVersion] != [UWRRobotAbb defaultVersion]) __builtin_trap();
    if ([UWRRobotAbb hostProfile] != [UWRRobotAbb defaultProfileId]) __builtin_trap();
    // Step 3: Verify observation decode/encode round-trip, DriverEnvelope, wire transcoding, parity & AGP\1.
    if ([UWRRobotAbb verifyObservationRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotAbb verifyDriverEnvelope] != 1) __builtin_trap();
    if ([UWRRobotAbb verifyWireRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotAbb wireTypeCount] != 3u || [UWRRobotAbb officialRecordCount] != 139u || [UWRRobotAbb routeCount] != 6u) __builtin_trap();
    if ([UWRRobotAbb hasOfficialRecord:"std_msgs/Header"] != 1) __builtin_trap();
    if ([UWRRobotAbb hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoAbb hasNativeMethod:"Channel::getMechanicalUnitGroupName"] != 1 || [UWRMujocoAbb hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotAbb verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRMujocoAbb verifyProtocol] != 1 || [UWRMujocoAbb submitBytes] != 288u) __builtin_trap();
    if ([UWRAbbRwsStateMachineClient validateSample] != 1 || [UWRAbbRwsStateMachineClient setAutoMotorsAndRapidDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRAbbEgmGuidanceClient validateSample] != 1 || [UWRAbbEgmGuidanceClient sendEgmJointReferenceDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRAbbRapidIoClient validateSample] != 1 || [UWRAbbRapidIoClient writeSignalAndSymbolDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRAbbControllerMonitorClient validateSample] != 1 || [UWRAbbControllerMonitorClient monitorControllerStateDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
