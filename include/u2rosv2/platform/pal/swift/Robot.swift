// Complete pal RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Swift bindings.
@_extern(c, "wros_plat_version")
public func wrosPlatformVersion() -> UInt32
@_extern(c, "wros_plat_profile")
public func wrosPlatformProfile() -> UInt32
@_extern(c, "wros_plat_agp_page_count")
public func wrosAgpPageCount(_ totalLen: UInt64, _ pageCap: UInt32) -> UInt64
@_extern(c, "wros_plat_recode_observation")
public func wrosRecodeObservation(_ src: UnsafeRawPointer, _ size: UInt,
    _ dst: UnsafeMutableRawPointer, _ capacity: UInt, _ reading: Int32, _ bits: UInt64) -> UInt
@_extern(c, "wros_plat_verify_robot")
public func wrosVerifyRobotClient() -> Int32
@_extern(c, "wros_plat_verify_agp")
public func wrosVerifyAgp() -> Int32
@_extern(c, "wros_plat_verify_parity")
public func wrosVerifyParity() -> Int32

public let wrosExtensionModule: StaticString = "uwvm_ros_v2.platform_extension.pal.v1"
public let wrosDefaultVersion: UInt32 = 3840
public let wrosDefaultProfileId: UInt32 = 3372065317
public let wrosProfileCount: UInt32 = 2
public let wrosWireTypeCount: UInt32 = 1
public let wrosOfficialRecordCount: UInt32 = 18
public let wrosOfficialConstantCount: UInt32 = 13
public let wrosRouteCount: UInt32 = 6
public let wrosFeedbackRouteCount: UInt32 = 2
public let wrosCommandRouteCount: UInt32 = 4
public let wrosRtOpCount: UInt32 = 0
public let wrosNativeMethodCount: UInt32 = 16
public let WROS_PROFILE_PAL_MSGS_0_15_0: UInt32 = 3372065317
public let WROS_PROFILE_PAL_MSGS_ROS2_2_0_0: UInt32 = 3179888030
public let WROS_WIRE_TYPE_PAL_DEVICE_MSGS_BATTERYSTATE: UInt32 = 1
public let WROS_CONST_PAL_DEVICE_MSGS_BATTERYSTATE_FULL: Int32 = 5
public let WROS_CONST_PAL_DEVICE_MSGS_BATTERYSTATE_HIGH: Int32 = 4
public let WROS_CONST_PAL_DEVICE_MSGS_BATTERYSTATE_MEDIUM: Int32 = 3
public let WROS_CONST_PAL_DEVICE_MSGS_BATTERYSTATE_LOW: Int32 = 2
public let WROS_CONST_PAL_DEVICE_MSGS_BATTERYSTATE_CRITICAL_LOW: Int32 = 1
public let WROS_CONST_PLAY_MOTION_MSGS_ACTION_PLAYMOTION_RESULT_SUCCEEDED: Int32 = 1
public let WROS_CONST_PLAY_MOTION_MSGS_ACTION_PLAYMOTION_RESULT_MOTION_NOT_FOUND: Int32 = -1
public let WROS_CONST_PAL_INTERACTION_MSGS_ACTION_TTS_GOAL_MAX_RATE: Int32 = 100
public let WROS_CONST_PAL_DEVICE_MSGS_BATTERYSTATE_UNKNOWN: Int32 = 0
public let WROS_CONST_PLAY_MOTION_MSGS_ACTION_PLAYMOTION_RESULT_TIMED_OUT: Int32 = -2
public let WROS_CONST_PLAY_MOTION_MSGS_ACTION_PLAYMOTION_RESULT_IN_COLLISION: Int32 = -3
public let WROS_CONST_PAL_INTERACTION_MSGS_ACTION_TTS_GOAL_MIN_RATE: Int32 = 10
public let WROS_CONST_PAL_CONTROL_MSGS_MSG_ACTUATORCURRENTLIMIT_TIAGO_ARM_DOF: Int32 = 7

@_extern(c, "wros_plat_dom_dof")
public func wrosDomainDofQuery() -> UInt32
@_extern(c, "wros_plat_dom_control_hz")
public func wrosDomainControlHzQuery() -> UInt32
@_extern(c, "wros_plat_verify_domain_workflow")
public func wrosVerifyDomainWorkflow() -> Int32
@_extern(c, "wros_plat_has_first_native_method")
public func wrosHasFirstNativeMethod() -> Int32
@_extern(c, "wros_plat_has_native_method_n")
private func raw_wros_has_native_method_n(_ name: UnsafePointer<UInt8>, _ n: Int) -> Int32
@_extern(c, "wros_plat_has_native_group_n")
private func raw_wros_has_native_group_n(_ name: UnsafePointer<UInt8>, _ n: Int) -> Int32
@_extern(c, "wros_plat_mujoco_admit_target_mrad")
public func wrosMujocoAdmitTargetMrad(_ angleMrad: Int32) -> Int32
@_extern(c, "wros_plat_mujoco_compute_pd_milli")
public func wrosMujocoComputePdMilli(_ targetMrad: Int32, _ qposMrad: Int32, _ qvelMradS: Int32) -> Int32
@_extern(c, "wros_plat_mujoco_encode_driver_submit")
public func wrosMujocoEncodeDriverSubmit(_ seq: UInt64, _ deadlineNs: UInt64, _ angleMrad: Int32, _ out: UnsafeMutablePointer<UInt8>, _ cap: Int) -> Int
@_extern(c, "wros_plat_mujoco_decode_driver_result")
public func wrosMujocoDecodeDriverResult(_ frame: UnsafePointer<UInt8>, _ len: Int, _ statusOut: UnsafeMutablePointer<UInt64>, _ bodyLenOut: UnsafeMutablePointer<UInt64>, _ seqOut: UnsafeMutablePointer<UInt64>) -> Int32
@_extern(c, "wros_plat_verify_mujoco_protocol")
public func wrosVerifyMujocoProtocol() -> Int32
public func wrosHasNativeMethod(_ name: StaticString) -> Bool { raw_wros_has_native_method_n(name.utf8Start, name.utf8CodeUnitCount) != 0 }
public func wrosHasNativeGroup(_ name: StaticString) -> Bool { raw_wros_has_native_group_n(name.utf8Start, name.utf8CodeUnitCount) != 0 }
public let wrosDomainDof: UInt32 = 14
public let wrosDomainControlHz: UInt32 = 200
public let wrosMujocoSubmitBytes: Int = 288
public let wrosMujocoResultBytes: Int = 40
public let wrosMujocoStatusOutOfRange: UInt64 = 13
public let wrosMujocoNq: Int32 = 29
public let wrosMujocoNv: Int32 = 28
public let wrosMujocoNu: Int32 = 14
public let wrosMujocoDirectSteps: Int32 = 128
public let wrosFirstNativeMethod: StaticString = "PlayMotionClient::sendGoal"
public let PAL_CHARGE_FULL: Int32 = 5
public let PAL_CHARGE_HIGH: Int32 = 4
public let PAL_CHARGE_MEDIUM: Int32 = 3
public let PAL_CHARGE_LOW: Int32 = 2
public let PAL_MOTION_STOPPED: Int32 = 0
public let PAL_MOTION_ACTIVE: Int32 = 2
public let PAL_GRIPPER_OPEN: Int32 = 1
public let PAL_TTS_EN: Int32 = 1

@frozen public struct PalPlayMotionModeCmd {
    public static let magic: Int32 = 1464997889
    public var motionPresetCode: Int32
    public var skipPlanningBit: Int32
    public var controllerSlotIdx: Int32
    public var activateCtrlBit: Int32
    public var watchdogMs: Int32
    public init(motionPresetCode: Int32, skipPlanningBit: Int32, controllerSlotIdx: Int32, activateCtrlBit: Int32, watchdogMs: Int32) {
        self.motionPresetCode = motionPresetCode
        self.skipPlanningBit = skipPlanningBit
        self.controllerSlotIdx = controllerSlotIdx
        self.activateCtrlBit = activateCtrlBit
        self.watchdogMs = watchdogMs
    }
    public static func sample() -> PalPlayMotionModeCmd {
        return PalPlayMotionModeCmd(motionPresetCode: 2, skipPlanningBit: 0, controllerSlotIdx: 1, activateCtrlBit: 1, watchdogMs: 250)
    }
    public func validate() -> Bool {
        if motionPresetCode < 0 || motionPresetCode > 12 { return false }
        if skipPlanningBit < 0 || skipPlanningBit > 1 { return false }
        if controllerSlotIdx < 0 || controllerSlotIdx > 7 { return false }
        if activateCtrlBit < 0 || activateCtrlBit > 1 { return false }
        if watchdogMs < 20 || watchdogMs > 5000 { return false }
        return true
    }
}

@frozen public struct PalWholeBodyJointCmd {
    public static let magic: Int32 = 1464997890
    public var groupIdx: Int32
    public var jointIdx: Int32
    public var torsoLiftMm: Int32
    public var armQMrad: Int32
    public var baseVxMmS: Int32
    public init(groupIdx: Int32, jointIdx: Int32, torsoLiftMm: Int32, armQMrad: Int32, baseVxMmS: Int32) {
        self.groupIdx = groupIdx
        self.jointIdx = jointIdx
        self.torsoLiftMm = torsoLiftMm
        self.armQMrad = armQMrad
        self.baseVxMmS = baseVxMmS
    }
    public static func sample() -> PalWholeBodyJointCmd {
        return PalWholeBodyJointCmd(groupIdx: 1, jointIdx: 3, torsoLiftMm: 200, armQMrad: 650, baseVxMmS: 300)
    }
    public func validate() -> Bool {
        if groupIdx < 0 || groupIdx > 3 { return false }
        if jointIdx < 0 || jointIdx > 13 { return false }
        if torsoLiftMm < 0 || torsoLiftMm > 350 { return false }
        if armQMrad < -2749 || armQMrad > 2749 { return false }
        if baseVxMmS < -1000 || baseVxMmS > 1000 { return false }
        return true
    }
}

@frozen public struct PalGripperSpeechCmd {
    public static let magic: Int32 = 1464997891
    public var gripperOpCode: Int32
    public var fingerGapUm: Int32
    public var effortMn: Int32
    public var ttsPhraseId: Int32
    public var headTiltMrad: Int32
    public init(gripperOpCode: Int32, fingerGapUm: Int32, effortMn: Int32, ttsPhraseId: Int32, headTiltMrad: Int32) {
        self.gripperOpCode = gripperOpCode
        self.fingerGapUm = fingerGapUm
        self.effortMn = effortMn
        self.ttsPhraseId = ttsPhraseId
        self.headTiltMrad = headTiltMrad
    }
    public static func sample() -> PalGripperSpeechCmd {
        return PalGripperSpeechCmd(gripperOpCode: 1, fingerGapUm: 45000, effortMn: 18000, ttsPhraseId: 12, headTiltMrad: -200)
    }
    public func validate() -> Bool {
        if gripperOpCode < 0 || gripperOpCode > 2 { return false }
        if fingerGapUm < 0 || fingerGapUm > 90000 { return false }
        if effortMn < 500 || effortMn > 45000 { return false }
        if ttsPhraseId < 0 || ttsPhraseId > 1024 { return false }
        if headTiltMrad < -980 || headTiltMrad > 790 { return false }
        return true
    }
}

@frozen public struct PalControllerTelemetry {
    public static let magic: Int32 = 1464997892
    public var chargeLevelCode: Int32
    public var battVoltageMv: Int32
    public var torsoMeasMm: Int32
    public var armMeasMrad: Int32
    public var estopActiveBit: Int32
    public init(chargeLevelCode: Int32, battVoltageMv: Int32, torsoMeasMm: Int32, armMeasMrad: Int32, estopActiveBit: Int32) {
        self.chargeLevelCode = chargeLevelCode
        self.battVoltageMv = battVoltageMv
        self.torsoMeasMm = torsoMeasMm
        self.armMeasMrad = armMeasMrad
        self.estopActiveBit = estopActiveBit
    }
    public static func sample() -> PalControllerTelemetry {
        return PalControllerTelemetry(chargeLevelCode: 4, battVoltageMv: 25200, torsoMeasMm: 199, armMeasMrad: 648, estopActiveBit: 0)
    }
    public func validate() -> Bool {
        if chargeLevelCode < 0 || chargeLevelCode > 5 { return false }
        if battVoltageMv < 21000 || battVoltageMv > 29400 { return false }
        if torsoMeasMm < 0 || torsoMeasMm > 350 { return false }
        if armMeasMrad < -2749 || armMeasMrad > 2749 { return false }
        if estopActiveBit < 0 || estopActiveBit > 1 { return false }
        return true
    }
}

@_extern(c, "wros_plat_pal_motion_manager_client_execute_play_motion_preset")
private func raw_wros_plat_pal_motion_manager_client_execute_play_motion_preset(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct PalMotionManagerClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func executePlayMotionPreset(_ cmd: PalPlayMotionModeCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.motionPresetCode, cmd.skipPlanningBit, cmd.controllerSlotIdx, cmd.activateCtrlBit, cmd.watchdogMs)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_pal_motion_manager_client_execute_play_motion_preset(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func executePlayMotionPreset(_ cmd: PalPlayMotionModeCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return executePlayMotionPreset(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_pal_whole_body_traj_client_send_torso_and_arm_goal")
private func raw_wros_plat_pal_whole_body_traj_client_send_torso_and_arm_goal(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct PalWholeBodyTrajClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func sendTorsoAndArmGoal(_ cmd: PalWholeBodyJointCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.groupIdx, cmd.jointIdx, cmd.torsoLiftMm, cmd.armQMrad, cmd.baseVxMmS)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_pal_whole_body_traj_client_send_torso_and_arm_goal(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func sendTorsoAndArmGoal(_ cmd: PalWholeBodyJointCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return sendTorsoAndArmGoal(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_pal_gripper_tts_client_command_gripper_and_tts")
private func raw_wros_plat_pal_gripper_tts_client_command_gripper_and_tts(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct PalGripperTtsClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func commandGripperAndTts(_ cmd: PalGripperSpeechCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.gripperOpCode, cmd.fingerGapUm, cmd.effortMn, cmd.ttsPhraseId, cmd.headTiltMrad)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_pal_gripper_tts_client_command_gripper_and_tts(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func commandGripperAndTts(_ cmd: PalGripperSpeechCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return commandGripperAndTts(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_pal_diagnostics_client_read_battery_and_diagnostics")
private func raw_wros_plat_pal_diagnostics_client_read_battery_and_diagnostics(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct PalDiagnosticsClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func readBatteryAndDiagnostics(_ cmd: PalControllerTelemetry, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.chargeLevelCode, cmd.battVoltageMv, cmd.torsoMeasMm, cmd.armMeasMrad, cmd.estopActiveBit)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_pal_diagnostics_client_read_battery_and_diagnostics(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func readBatteryAndDiagnostics(_ cmd: PalControllerTelemetry, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return readBatteryAndDiagnostics(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_encode_at")
public func wros_plat_encode_at(_ key: UInt64, _ memory: UInt32, _ req: UInt64, _ n: UInt64,
    _ dst: UInt64, _ capacity: UInt64, _ written: UInt64) -> UInt32
@_extern(c, "wros_plat_decode_at")
public func wros_plat_decode_at(_ key: UInt64, _ memory: UInt32, _ req: UInt64, _ n: UInt64,
    _ dst: UInt64, _ capacity: UInt64, _ written: UInt64) -> UInt32
@_extern(c, "wros_plat_feedback_submit_at")
public func wros_plat_feedback_submit_at(_ key: UInt64, _ memory: UInt32, _ req: UInt64, _ n: UInt64,
    _ dst: UInt64, _ capacity: UInt64, _ written: UInt64) -> UInt32
@_extern(c, "wros_plat_feedback_take_at")
public func wros_plat_feedback_take_at(_ key: UInt64, _ memory: UInt32, _ req: UInt64, _ n: UInt64,
    _ dst: UInt64, _ capacity: UInt64, _ written: UInt64) -> UInt32
@_extern(c, "wros_plat_command_submit_at")
public func wros_plat_command_submit_at(_ key: UInt64, _ memory: UInt32, _ req: UInt64, _ n: UInt64,
    _ dst: UInt64, _ capacity: UInt64, _ written: UInt64) -> UInt32
@_extern(c, "wros_plat_command_result_at")
public func wros_plat_command_result_at(_ key: UInt64, _ memory: UInt32, _ req: UInt64, _ n: UInt64,
    _ dst: UInt64, _ capacity: UInt64, _ written: UInt64) -> UInt32
