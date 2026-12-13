// Complete leju Objective-C example testing ObservationRecord, DriverEnvelope, and RobotClient.
#include <uwrosv2/leju/Robot.h>

void _start(void) {
    // Step 1: Allocate runtime-managed observation instance.
    UWRObsLeju *obsObj = [UWRObsLeju create];
    if (!obsObj || [UWRObsLeju sampleSize] != 44u) __builtin_trap();
    // Step 2: Check host extension version and active profile.
    if ([UWRRobotLeju hostVersion] != [UWRRobotLeju defaultVersion]) __builtin_trap();
    if ([UWRRobotLeju hostProfile] != [UWRRobotLeju defaultProfileId]) __builtin_trap();
    // Step 3: Verify observation decode/encode round-trip, DriverEnvelope, wire transcoding, parity & AGP\1.
    if ([UWRRobotLeju verifyObservationRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotLeju verifyDriverEnvelope] != 1) __builtin_trap();
    if ([UWRRobotLeju verifyWireRoundTrip] != 1) __builtin_trap();
    if ([UWRRobotLeju wireTypeCount] != 1u || [UWRRobotLeju officialRecordCount] != 17u || [UWRRobotLeju routeCount] != 6u) __builtin_trap();
    if ([UWRRobotLeju hasOfficialRecord:"kuavo_msgs/BatteryInfo"] != 1) __builtin_trap();
    if ([UWRRobotLeju hasOfficialRecord:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRMujocoLeju hasNativeMethod:"KuavoRobot::init"] != 1 || [UWRMujocoLeju hasNativeMethod:"__wros_nonexistent__"] != 0) __builtin_trap();
    if ([UWRRobotLeju verifyAgpPaging] != 1) __builtin_trap();
    if ([UWRMujocoLeju verifyProtocol] != 1 || [UWRMujocoLeju submitBytes] != 288u) __builtin_trap();
    if ([UWRKuavoPhaseLifecycleClient validateSample] != 1 || [UWRKuavoPhaseLifecycleClient changeGaitPhaseAndArmModeDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRKuavoWholeBodyMotionClient validateSample] != 1 || [UWRKuavoWholeBodyMotionClient publishWholeBodyCmdDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRKuavoDexHandHeadClient validateSample] != 1 || [UWRKuavoDexHandHeadClient controlDexHandAndHeadDefault:UINT64_C(0)] == 0u) __builtin_trap();
    if ([UWRKuavoHumanoidTelemetryClient validateSample] != 1 || [UWRKuavoHumanoidTelemetryClient readBatteryAndSensorsDefault:UINT64_C(0)] == 0u) __builtin_trap();
    [obsObj dispose];
}
