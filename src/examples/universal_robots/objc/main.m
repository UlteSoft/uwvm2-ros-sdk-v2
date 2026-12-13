// Complete universal_robots Objective-C example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/universal_robots/Robot.h>

void _start(void) {
    // Step 1: Allocate runtime-managed observation instance.
    UWRObsUniversalRobots *obsObj = [UWRObsUniversalRobots create];
    if (!obsObj || [UWRObsUniversalRobots sampleSize] != 5u) __builtin_trap();
    // Step 2: Check host extension version and active profile.
    if ([UWRRobotUniversalRobots hostVersion] != [UWRRobotUniversalRobots defaultVersion]) __builtin_trap();
    if ([UWRRobotUniversalRobots hostProfile] != [UWRRobotUniversalRobots defaultProfileId]) __builtin_trap();
    // Step 3: Verify observation decode/encode round-trip, DriverEnvelope, wire transcoding, parity & AGP\1.
    if ([UWRRobotUniversalRobots verifyObservationRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotUniversalRobots verifyDriverEnvelope] != 1) __builtin_trap();
    if ([UWRRobotUniversalRobots verifyWireRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotUniversalRobots wireTypeCount] != 3u || [UWRRobotUniversalRobots officialRecordCount] != 96u || [UWRRobotUniversalRobots routeCount] != 3u) __builtin_trap();
    if ([UWRRobotUniversalRobots hasOfficialRecord:"ur_dashboard_msgs/msg/OperationalMode"] != 1) __builtin_trap();
    if ([UWRRobotUniversalRobots hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoUniversalRobots hasNativeMethod:"RTDEControlInterface::moveJ"] != 1 || [UWRMujocoUniversalRobots hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotUniversalRobots verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRMujocoUniversalRobots verifyProtocol] != 1 || [UWRMujocoUniversalRobots submitBytes] != 288u) __builtin_trap();
    if ([UWRUrDashboardClient validateSample] != 1 || [UWRUrDashboardClient powerOnAndReleaseBrakesDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRUrRtdeControlClient validateSample] != 1 || [UWRUrRtdeControlClient sendRtdeServoJDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRUrToolIoClient validateSample] != 1 || [UWRUrToolIoClient setToolVoltageAndPayloadDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRUrRtdeReceiveClient validateSample] != 1 || [UWRUrRtdeReceiveClient readRtdeAndSafetyStatusDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
