// Complete boston_dynamics Objective-C example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/boston_dynamics/Robot.h>

void _start(void) {
    // Step 1: Allocate runtime-managed observation instance.
    UWRObsBostonDynamics *obsObj = [UWRObsBostonDynamics create];
    if (!obsObj || [UWRObsBostonDynamics sampleSize] != 24u) __builtin_trap();
    // Step 2: Check host extension version and active profile.
    if ([UWRRobotBostonDynamics hostVersion] != [UWRRobotBostonDynamics defaultVersion]) __builtin_trap();
    if ([UWRRobotBostonDynamics hostProfile] != [UWRRobotBostonDynamics defaultProfileId]) __builtin_trap();
    // Step 3: Verify observation decode/encode round-trip, DriverEnvelope, wire transcoding, parity & AGP\1.
    if ([UWRRobotBostonDynamics verifyObservationRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotBostonDynamics verifyDriverEnvelope] != 1) __builtin_trap();
    if ([UWRRobotBostonDynamics verifyWireRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotBostonDynamics wireTypeCount] != 1371u || [UWRRobotBostonDynamics officialRecordCount] != 1319u || [UWRRobotBostonDynamics routeCount] != 866u) __builtin_trap();
    if ([UWRRobotBostonDynamics hasOfficialRecord:"bosdyn.api.AcquireDataRequest"] != 1) __builtin_trap();
    if ([UWRRobotBostonDynamics hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoBostonDynamics hasNativeMethod:"LeaseClient::AcquireLease"] != 1 || [UWRMujocoBostonDynamics hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotBostonDynamics verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRMujocoBostonDynamics verifyProtocol] != 1 || [UWRMujocoBostonDynamics submitBytes] != 288u) __builtin_trap();
    if ([UWRSpotLeasePowerClient validateSample] != 1 || [UWRSpotLeasePowerClient acquireLeaseAndPowerOnDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRSpotMobilityCommandClient validateSample] != 1 || [UWRSpotMobilityCommandClient sendSe2VelocityCommandDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRSpotArmGripperClient validateSample] != 1 || [UWRSpotArmGripperClient commandArmClawGripperDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRSpotStateMetricsClient validateSample] != 1 || [UWRSpotStateMetricsClient pollRobotStateAndCloudDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
