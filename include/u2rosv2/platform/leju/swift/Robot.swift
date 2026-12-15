// Complete leju RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Swift bindings.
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

public let wrosExtensionModule: StaticString = "uwvm_ros_v2.platform_extension.leju.v1"
public let wrosDefaultVersion: UInt32 = 65536
public let wrosDefaultProfileId: UInt32 = 1738202912
public let wrosProfileCount: UInt32 = 2
public let wrosWireTypeCount: UInt32 = 1
public let wrosOfficialRecordCount: UInt32 = 17
public let wrosOfficialConstantCount: UInt32 = 13
public let wrosRouteCount: UInt32 = 6
public let wrosFeedbackRouteCount: UInt32 = 2
public let wrosCommandRouteCount: UInt32 = 4
public let wrosRtOpCount: UInt32 = 0
public let wrosNativeMethodCount: UInt32 = 16
public let WROS_PROFILE_KUAVO_ROS2_1_0_0: UInt32 = 3019308907
public let WROS_PROFILE_KUAVO_1_0_0: UInt32 = 1738202912
public let WROS_WIRE_TYPE_KUAVO_MSGS_BATTERYINFO: UInt32 = 1
public let WROS_CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_KEEP: Int32 = 0
public let WROS_CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_AUTO: Int32 = 1
public let WROS_CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_EXTERN: Int32 = 2
public let WROS_CONST_KUAVO_MSGS_MSG_BATTERYINFO_BATT_STATUS_DISCHARGING: Int32 = 0
public let WROS_CONST_KUAVO_MSGS_MSG_BATTERYINFO_BATT_STATUS_CHARGING: Int32 = 1
public let WROS_CONST_KUAVO_MSGS_MSG_ROBOTHANDPOSITION_HAND_LEFT: Int32 = 0
public let WROS_CONST_KUAVO_MSGS_MSG_ROBOTHANDPOSITION_HAND_RIGHT: Int32 = 1
public let WROS_CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_TROT: Int32 = 2
public let WROS_CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_STANCE: Int32 = 0
public let WROS_CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_WALK: Int32 = 1
public let WROS_CONST_KUAVO_MSGS_MSG_SENSORSDATA_KUAVO_CONTROL_HZ: Int32 = 500
public let WROS_CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_RL: Int32 = 3
public let WROS_CONST_KUAVO_MSGS_SRV_CHANGEARMCTRLMODE_RESULT_OK: Int32 = 0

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
public let wrosDomainDof: UInt32 = 28
public let wrosDomainControlHz: UInt32 = 500
public let wrosMujocoSubmitBytes: Int = 288
public let wrosMujocoResultBytes: Int = 40
public let wrosMujocoStatusOutOfRange: UInt64 = 13
public let wrosMujocoNq: Int32 = 15
public let wrosMujocoNv: Int32 = 13
public let wrosMujocoNu: Int32 = 3
public let wrosMujocoDirectSteps: Int32 = 128
public let wrosFirstNativeMethod: StaticString = "KuavoRobot::init"
public let KUAVO_PHASE_PASSIVE: Int32 = 0
public let KUAVO_PHASE_STAND: Int32 = 1
public let KUAVO_PHASE_TROT_WALK: Int32 = 2
public let KUAVO_PHASE_ARM_TRAJ: Int32 = 3
public let KUAVO_ARM_MODE_AUTO: Int32 = 2
public let KUAVO_HAND_SIDE_LEFT: Int32 = 0
public let KUAVO_HAND_SIDE_RIGHT: Int32 = 1
public let KUAVO_BMS_NORMAL: Int32 = 1

@frozen public struct KuavoPhaseModeCmd {
    public static let magic: Int32 = 1464996353
    public var gaitPhaseCode: Int32
    public var armCtrlMode: Int32
    public var chassisEnableBit: Int32
    public var calibZeroBit: Int32
    public var watchdogMs: Int32
    public init(gaitPhaseCode: Int32, armCtrlMode: Int32, chassisEnableBit: Int32, calibZeroBit: Int32, watchdogMs: Int32) {
        self.gaitPhaseCode = gaitPhaseCode
        self.armCtrlMode = armCtrlMode
        self.chassisEnableBit = chassisEnableBit
        self.calibZeroBit = calibZeroBit
        self.watchdogMs = watchdogMs
    }
    public static func sample() -> KuavoPhaseModeCmd {
        return KuavoPhaseModeCmd(gaitPhaseCode: 2, armCtrlMode: 2, chassisEnableBit: 1, calibZeroBit: 0, watchdogMs: 100)
    }
    public func validate() -> Bool {
        if gaitPhaseCode < 0 || gaitPhaseCode > 6 { return false }
        if armCtrlMode < 0 || armCtrlMode > 3 { return false }
        if chassisEnableBit < 0 || chassisEnableBit > 1 { return false }
        if calibZeroBit < 0 || calibZeroBit > 1 { return false }
        if watchdogMs < 10 || watchdogMs > 5000 { return false }
        return true
    }
}

@frozen public struct KuavoWholeBodyJointCmd {
    public static let magic: Int32 = 1464996354
    public var jointSlotIdx: Int32
    public var qDesMrad: Int32
    public var dqDesMradS: Int32
    public var cmdVxMmS: Int32
    public var cmdWzMradS: Int32
    public init(jointSlotIdx: Int32, qDesMrad: Int32, dqDesMradS: Int32, cmdVxMmS: Int32, cmdWzMradS: Int32) {
        self.jointSlotIdx = jointSlotIdx
        self.qDesMrad = qDesMrad
        self.dqDesMradS = dqDesMradS
        self.cmdVxMmS = cmdVxMmS
        self.cmdWzMradS = cmdWzMradS
    }
    public static func sample() -> KuavoWholeBodyJointCmd {
        return KuavoWholeBodyJointCmd(jointSlotIdx: 4, qDesMrad: 320, dqDesMradS: 600, cmdVxMmS: 450, cmdWzMradS: 0)
    }
    public func validate() -> Bool {
        if jointSlotIdx < 0 || jointSlotIdx > 27 { return false }
        if qDesMrad < -3142 || qDesMrad > 3142 { return false }
        if dqDesMradS < -8000 || dqDesMradS > 8000 { return false }
        if cmdVxMmS < -1200 || cmdVxMmS > 1500 { return false }
        if cmdWzMradS < -1200 || cmdWzMradS > 1200 { return false }
        return true
    }
}

@frozen public struct KuavoDexHandHeadCmd {
    public static let magic: Int32 = 1464996355
    public var handSideCode: Int32
    public var fingerMask: Int32
    public var graspPermille: Int32
    public var headYawMrad: Int32
    public var headPitchMrad: Int32
    public init(handSideCode: Int32, fingerMask: Int32, graspPermille: Int32, headYawMrad: Int32, headPitchMrad: Int32) {
        self.handSideCode = handSideCode
        self.fingerMask = fingerMask
        self.graspPermille = graspPermille
        self.headYawMrad = headYawMrad
        self.headPitchMrad = headPitchMrad
    }
    public static func sample() -> KuavoDexHandHeadCmd {
        return KuavoDexHandHeadCmd(handSideCode: 1, fingerMask: 31, graspPermille: 700, headYawMrad: 100, headPitchMrad: -150)
    }
    public func validate() -> Bool {
        if handSideCode < 0 || handSideCode > 1 { return false }
        if fingerMask < 0 || fingerMask > 63 { return false }
        if graspPermille < 0 || graspPermille > 1000 { return false }
        if headYawMrad < -1200 || headYawMrad > 1200 { return false }
        if headPitchMrad < -600 || headPitchMrad > 600 { return false }
        return true
    }
}

@frozen public struct KuavoHumanoidTelemetry {
    public static let magic: Int32 = 1464996356
    public var gaitPhaseCode: Int32
    public var packVoltageMv: Int32
    public var battSocPct: Int32
    public var jointQMrad: Int32
    public var tempMaxMc: Int32
    public init(gaitPhaseCode: Int32, packVoltageMv: Int32, battSocPct: Int32, jointQMrad: Int32, tempMaxMc: Int32) {
        self.gaitPhaseCode = gaitPhaseCode
        self.packVoltageMv = packVoltageMv
        self.battSocPct = battSocPct
        self.jointQMrad = jointQMrad
        self.tempMaxMc = tempMaxMc
    }
    public static func sample() -> KuavoHumanoidTelemetry {
        return KuavoHumanoidTelemetry(gaitPhaseCode: 2, packVoltageMv: 51200, battSocPct: 86, jointQMrad: 318, tempMaxMc: 38500)
    }
    public func validate() -> Bool {
        if gaitPhaseCode < 0 || gaitPhaseCode > 6 { return false }
        if packVoltageMv < 38000 || packVoltageMv > 58800 { return false }
        if battSocPct < 0 || battSocPct > 100 { return false }
        if jointQMrad < -3142 || jointQMrad > 3142 { return false }
        if tempMaxMc < -10000 || tempMaxMc > 90000 { return false }
        return true
    }
}

@_extern(c, "wros_plat_kuavo_phase_lifecycle_client_change_gait_phase_and_arm_mode")
private func raw_wros_plat_kuavo_phase_lifecycle_client_change_gait_phase_and_arm_mode(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct KuavoPhaseLifecycleClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func changeGaitPhaseAndArmMode(_ cmd: KuavoPhaseModeCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.gaitPhaseCode, cmd.armCtrlMode, cmd.chassisEnableBit, cmd.calibZeroBit, cmd.watchdogMs)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_kuavo_phase_lifecycle_client_change_gait_phase_and_arm_mode(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func changeGaitPhaseAndArmMode(_ cmd: KuavoPhaseModeCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return changeGaitPhaseAndArmMode(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_kuavo_whole_body_motion_client_publish_whole_body_cmd")
private func raw_wros_plat_kuavo_whole_body_motion_client_publish_whole_body_cmd(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct KuavoWholeBodyMotionClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func publishWholeBodyCmd(_ cmd: KuavoWholeBodyJointCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.jointSlotIdx, cmd.qDesMrad, cmd.dqDesMradS, cmd.cmdVxMmS, cmd.cmdWzMradS)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_kuavo_whole_body_motion_client_publish_whole_body_cmd(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func publishWholeBodyCmd(_ cmd: KuavoWholeBodyJointCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return publishWholeBodyCmd(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_kuavo_dex_hand_head_client_control_dex_hand_and_head")
private func raw_wros_plat_kuavo_dex_hand_head_client_control_dex_hand_and_head(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct KuavoDexHandHeadClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func controlDexHandAndHead(_ cmd: KuavoDexHandHeadCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.handSideCode, cmd.fingerMask, cmd.graspPermille, cmd.headYawMrad, cmd.headPitchMrad)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_kuavo_dex_hand_head_client_control_dex_hand_and_head(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func controlDexHandAndHead(_ cmd: KuavoDexHandHeadCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return controlDexHandAndHead(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_kuavo_humanoid_telemetry_client_read_battery_and_sensors")
private func raw_wros_plat_kuavo_humanoid_telemetry_client_read_battery_and_sensors(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct KuavoHumanoidTelemetryClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func readBatteryAndSensors(_ cmd: KuavoHumanoidTelemetry, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.gaitPhaseCode, cmd.packVoltageMv, cmd.battSocPct, cmd.jointQMrad, cmd.tempMaxMc)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_kuavo_humanoid_telemetry_client_read_battery_and_sensors(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func readBatteryAndSensors(_ cmd: KuavoHumanoidTelemetry, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return readBatteryAndSensors(cmd, dst: dst, written: &wr)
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
