// Complete fanuc Objective-C++ example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/fanuc/Robot.hh>

extern "C" void _start(void) {
    UWRObsFanucCpp *obsObj = [UWRObsFanucCpp create];
    if (!obsObj || [UWRObsFanucCpp ready] != 1u) __builtin_trap();
    if ([UWRRobotFanucCpp hostVersion] != [UWRRobotFanucCpp defaultVersion]) __builtin_trap();
    if ([UWRRobotFanucCpp hostProfile] != [UWRRobotFanucCpp defaultProfileId]) __builtin_trap();
    if ([UWRRobotFanucCpp wireTypeCount] != 151u || [UWRRobotFanucCpp officialRecordCount] != 151u || [UWRRobotFanucCpp routeCount] != 1274u) __builtin_trap();
    if ([UWRRobotFanucCpp hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoFanucCpp hasNativeMethod:"fanuc_stream/msg/CommandPacket"] != 1 || [UWRMujocoFanucCpp hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotFanucCpp verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRRobotFanucCpp verifyAll] != 1 || [UWRMujocoFanucCpp verifyProtocol] != 1 || [UWRMujocoFanucCpp submitBytes] != 288u) __builtin_trap();
    if ([UWRFanucRmiControllerClientCpp validateRoundTrip] != 1 || [UWRFanucRmiControllerClientCpp initializeRmiAndStartStreamDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRFanucStreamMotionClientCpp validateRoundTrip] != 1 || [UWRFanucStreamMotionClientCpp sendStreamJointCommandDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRFanucToolIoRegisterClientCpp validateRoundTrip] != 1 || [UWRFanucToolIoRegisterClientCpp writeRegisterOrDoutDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRFanucStreamStatusClientCpp validateRoundTrip] != 1 || [UWRFanucStreamStatusClientCpp readForceAndStreamStatusDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
