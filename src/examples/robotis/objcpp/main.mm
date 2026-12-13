// Complete robotis Objective-C++ example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/robotis/Robot.hh>

extern "C" void _start(void) {
    UWRObsRobotisCpp *obsObj = [UWRObsRobotisCpp create];
    if (!obsObj || [UWRObsRobotisCpp ready] != 1u) __builtin_trap();
    if ([UWRRobotRobotisCpp hostVersion] != [UWRRobotRobotisCpp defaultVersion]) __builtin_trap();
    if ([UWRRobotRobotisCpp hostProfile] != [UWRRobotRobotisCpp defaultProfileId]) __builtin_trap();
    if ([UWRRobotRobotisCpp wireTypeCount] != 1u || [UWRRobotRobotisCpp officialRecordCount] != 18u || [UWRRobotRobotisCpp routeCount] != 6u) __builtin_trap();
    if ([UWRRobotRobotisCpp hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoRobotisCpp hasNativeMethod:"PortHandler::openPort"] != 1 || [UWRMujocoRobotisCpp hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotRobotisCpp verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRRobotRobotisCpp verifyAll] != 1 || [UWRMujocoRobotisCpp verifyProtocol] != 1 || [UWRMujocoRobotisCpp submitBytes] != 288u) __builtin_trap();
    if ([UWRDynamixelTorqueModeClientCpp validateRoundTrip] != 1 || [UWRDynamixelTorqueModeClientCpp setOperatingModeAndTorqueDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRDynamixelSyncWriteClientCpp validateRoundTrip] != 1 || [UWRDynamixelSyncWriteClientCpp groupSyncWriteGoalPositionsDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRDynamixelControlTableClientCpp validateRoundTrip] != 1 || [UWRDynamixelControlTableClientCpp writeControlTableRegisterDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRDynamixelBusTelemetryClientCpp validateRoundTrip] != 1 || [UWRDynamixelBusTelemetryClientCpp decodeTurtleBot3SensorStateDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
