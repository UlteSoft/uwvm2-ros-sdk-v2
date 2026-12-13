// Complete unitree Objective-C example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/unitree/Robot.h>

void _start(void) {
    // Step 1: Allocate runtime-managed observation instance.
    UWRObsUnitree *obsObj = [UWRObsUnitree create];
    if (!obsObj || [UWRObsUnitree sampleSize] != 48u) __builtin_trap();
    // Step 2: Check host extension version and active profile.
    if ([UWRRobotUnitree hostVersion] != [UWRRobotUnitree defaultVersion]) __builtin_trap();
    if ([UWRRobotUnitree hostProfile] != [UWRRobotUnitree defaultProfileId]) __builtin_trap();
    // Step 3: Verify observation decode/encode round-trip, DriverEnvelope, wire transcoding, parity & AGP\1.
    if ([UWRRobotUnitree verifyObservationRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotUnitree verifyDriverEnvelope] != 1) __builtin_trap();
    if ([UWRRobotUnitree verifyWireRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotUnitree wireTypeCount] != 3u || [UWRRobotUnitree officialRecordCount] != 43u || [UWRRobotUnitree routeCount] != 3u) __builtin_trap();
    if ([UWRRobotUnitree hasOfficialRecord:"unitree_api/msg/Request"] != 1) __builtin_trap();
    if ([UWRRobotUnitree hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoUnitree hasNativeMethod:"SportClient::Init"] != 1 || [UWRMujocoUnitree hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotUnitree verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRMujocoUnitree verifyProtocol] != 1 || [UWRMujocoUnitree submitBytes] != 288u) __builtin_trap();
    if ([UWRUnitreeSportClient validateSample] != 1 || [UWRUnitreeSportClient callSportApiCommandDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRUnitreeLowLevelMotorClient validateSample] != 1 || [UWRUnitreeLowLevelMotorClient publishLowCmdMotorDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRUnitreeVuiObstacleClient validateSample] != 1 || [UWRUnitreeVuiObstacleClient configureVuiAndAvoidanceDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRUnitreeBmsTelemetryClient validateSample] != 1 || [UWRUnitreeBmsTelemetryClient decodeBmsAndSportStateDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
