// Complete dobot Objective-C++ example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/dobot/Robot.hh>

extern "C" void _start(void) {
    UWRObsDobotCpp *obsObj = [UWRObsDobotCpp create];
    if (!obsObj || [UWRObsDobotCpp ready] != 1u) __builtin_trap();
    if ([UWRRobotDobotCpp hostVersion] != [UWRRobotDobotCpp defaultVersion]) __builtin_trap();
    if ([UWRRobotDobotCpp hostProfile] != [UWRRobotDobotCpp defaultProfileId]) __builtin_trap();
    if ([UWRRobotDobotCpp wireTypeCount] != 294u || [UWRRobotDobotCpp officialRecordCount] != 294u || [UWRRobotDobotCpp routeCount] != 1206u) __builtin_trap();
    if ([UWRRobotDobotCpp hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoDobotCpp hasNativeMethod:"DobotDashboard::EnableRobot"] != 1 || [UWRMujocoDobotCpp hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotDobotCpp verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRRobotDobotCpp verifyAll] != 1 || [UWRMujocoDobotCpp verifyProtocol] != 1 || [UWRMujocoDobotCpp submitBytes] != 288u) __builtin_trap();
    if ([UWRDobotDashboardClientCpp validateRoundTrip] != 1 || [UWRDobotDashboardClientCpp enableAndClearErrorDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRDobotMotionMoveClientCpp validateRoundTrip] != 1 || [UWRDobotMotionMoveClientCpp sendMovJOrServoJDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRDobotToolIoGripperClientCpp validateRoundTrip] != 1 || [UWRDobotToolIoGripperClientCpp setToolDigitalOutputDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRDobotRealtimeTelemetryClientCpp validateRoundTrip] != 1 || [UWRDobotRealtimeTelemetryClientCpp readRobotStatusPacketDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
