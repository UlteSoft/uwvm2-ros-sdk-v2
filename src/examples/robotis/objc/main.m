// Complete robotis Objective-C example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/robotis/Robot.h>

void _start(void) {
    // Step 1: Allocate runtime-managed observation instance.
    UWRObsRobotis *obsObj = [UWRObsRobotis create];
    if (!obsObj || [UWRObsRobotis sampleSize] != 49u) __builtin_trap();
    // Step 2: Check host extension version and active profile.
    if ([UWRRobotRobotis hostVersion] != [UWRRobotRobotis defaultVersion]) __builtin_trap();
    if ([UWRRobotRobotis hostProfile] != [UWRRobotRobotis defaultProfileId]) __builtin_trap();
    // Step 3: Verify observation decode/encode round-trip, DriverEnvelope, wire transcoding, parity & AGP\1.
    if ([UWRRobotRobotis verifyObservationRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotRobotis verifyDriverEnvelope] != 1) __builtin_trap();
    if ([UWRRobotRobotis verifyWireRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotRobotis wireTypeCount] != 1u || [UWRRobotRobotis officialRecordCount] != 18u || [UWRRobotRobotis routeCount] != 6u) __builtin_trap();
    if ([UWRRobotRobotis hasOfficialRecord:"turtlebot3_msgs/SensorState"] != 1) __builtin_trap();
    if ([UWRRobotRobotis hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoRobotis hasNativeMethod:"PortHandler::openPort"] != 1 || [UWRMujocoRobotis hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotRobotis verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRMujocoRobotis verifyProtocol] != 1 || [UWRMujocoRobotis submitBytes] != 288u) __builtin_trap();
    if ([UWRDynamixelTorqueModeClient validateSample] != 1 || [UWRDynamixelTorqueModeClient setOperatingModeAndTorqueDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRDynamixelSyncWriteClient validateSample] != 1 || [UWRDynamixelSyncWriteClient groupSyncWriteGoalPositionsDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRDynamixelControlTableClient validateSample] != 1 || [UWRDynamixelControlTableClient writeControlTableRegisterDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRDynamixelBusTelemetryClient validateSample] != 1 || [UWRDynamixelBusTelemetryClient decodeTurtleBot3SensorStateDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
