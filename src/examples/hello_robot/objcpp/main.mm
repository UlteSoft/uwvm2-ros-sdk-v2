// Complete hello_robot Objective-C++ example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/hello_robot/Robot.hh>

extern "C" void _start(void) {
    UWRObsHelloRobotCpp *obsObj = [UWRObsHelloRobotCpp create];
    if (!obsObj || [UWRObsHelloRobotCpp ready] != 1u) __builtin_trap();
    if ([UWRRobotHelloRobotCpp hostVersion] != [UWRRobotHelloRobotCpp defaultVersion]) __builtin_trap();
    if ([UWRRobotHelloRobotCpp hostProfile] != [UWRRobotHelloRobotCpp defaultProfileId]) __builtin_trap();
    if ([UWRRobotHelloRobotCpp wireTypeCount] != 120u || [UWRRobotHelloRobotCpp officialRecordCount] != 120u || [UWRRobotHelloRobotCpp routeCount] != 9280u) __builtin_trap();
    if ([UWRRobotHelloRobotCpp hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoHelloRobotCpp hasNativeMethod:"AbstractRobotClient.at_goal"] != 1 || [UWRMujocoHelloRobotCpp hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotHelloRobotCpp verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRRobotHelloRobotCpp verifyAll] != 1 || [UWRMujocoHelloRobotCpp verifyProtocol] != 1 || [UWRMujocoHelloRobotCpp submitBytes] != 288u) __builtin_trap();
    if ([UWRStretchHomingModeClientCpp validateRoundTrip] != 1 || [UWRStretchHomingModeClientCpp homeAndSetRunstopDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRStretchBaseLiftArmClientCpp validateRoundTrip] != 1 || [UWRStretchBaseLiftArmClientCpp moveBaseLiftAndArmDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRStretchWristGripperHeadClientCpp validateRoundTrip] != 1 || [UWRStretchWristGripperHeadClientCpp setDexWristAndGripperDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRStretchTelemetryClientCpp validateRoundTrip] != 1 || [UWRStretchTelemetryClientCpp unpackWaccStatusDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
