// Complete agilex RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Swift bindings.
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

public let wrosExtensionModule: StaticString = "uwvm_ros_v2.platform_extension.agilex.v1"
public let wrosDefaultVersion: UInt32 = 771
public let wrosDefaultProfileId: UInt32 = 3566125322
public let wrosProfileCount: UInt32 = 14
public let wrosWireTypeCount: UInt32 = 20
public let wrosOfficialRecordCount: UInt32 = 20
public let wrosOfficialConstantCount: UInt32 = 14
public let wrosRouteCount: UInt32 = 89
public let wrosFeedbackRouteCount: UInt32 = 66
public let wrosCommandRouteCount: UInt32 = 23
public let wrosRtOpCount: UInt32 = 0
public let wrosNativeMethodCount: UInt32 = 16
public let WROS_PROFILE_BUNKER_ROS2_0_1_0: UInt32 = 4088204024
public let WROS_PROFILE_BUNKER_ROS_0_3_3: UInt32 = 1158266563
public let WROS_PROFILE_HUNTER_ROS2_0_0_0: UInt32 = 602953770
public let WROS_PROFILE_HUNTER_ROS_0_0_0: UInt32 = 2556491372
public let WROS_PROFILE_LIMO_ROS2_0_0_1: UInt32 = 1803409470
public let WROS_PROFILE_LIMO_ROS_0_0_0: UInt32 = 2011160489
public let WROS_PROFILE_RANGER_ROS2_0_0_1: UInt32 = 3843848140
public let WROS_PROFILE_RANGER_ROS_0_1_0: UInt32 = 1994716960
public let WROS_PROFILE_SCOUT_MINI_OMNI_ROS_0_3_3: UInt32 = 3115481864
public let WROS_PROFILE_SCOUT_ROS2_0_1_0: UInt32 = 2966649747
public let WROS_PROFILE_SCOUT_ROS_0_3_3: UInt32 = 3566125322
public let WROS_PROFILE_TITAN_ROS_0_1_0: UInt32 = 371417601
public let WROS_PROFILE_TRACER_ROS2_0_1_0: UInt32 = 3984242740
public let WROS_PROFILE_TRACER_ROS_0_0_0: UInt32 = 1704217659
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: UInt32 = 330273489
public let WROS_WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTBMSSTATUS: UInt32 = 756478153
public let WROS_WIRE_TYPE_STD_MSGS_MSG_HEADER: UInt32 = 1051438685
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE: UInt32 = 1403995258
public let WROS_WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTSTATUS: UInt32 = 1545351409
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT: UInt32 = 1571244019
public let WROS_WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE: UInt32 = 1872740098
public let WROS_WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTLIGHTSTATE: UInt32 = 1904982770
public let WROS_WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY: UInt32 = 1939916691
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE: UInt32 = 2430634955
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST: UInt32 = 2728878210
public let WROS_WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: UInt32 = 2749373673
public let WROS_WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTMOTORSTATE: UInt32 = 3246500489
public let WROS_WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTLIGHTCMD: UInt32 = 3284720527
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: UInt32 = 3542516987
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE: UInt32 = 3617021779
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM: UInt32 = 3634546013
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED: UInt32 = 3741478445
public let WROS_WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTDRIVERSTATE: UInt32 = 3772078606
public let WROS_WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTRSSTATUS: UInt32 = 4263365726
public let WROS_CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_BREATH: Int32 = 2
public let WROS_CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CONST_OFF: Int32 = 0
public let WROS_CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CONST_ON: Int32 = 1
public let WROS_CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CUSTOM: Int32 = 3
public let WROS_CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_LIGHT_ID_FRONT: Int32 = 0
public let WROS_CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_LIGHT_ID_REAR: Int32 = 1
public let WROS_CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_FRONT_LEFT: Int32 = 1
public let WROS_CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_FRONT_RIGHT: Int32 = 0
public let WROS_CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_REAR_LEFT: Int32 = 3
public let WROS_CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_REAR_RIGHT: Int32 = 2
public let WROS_CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_BASE_STATE_NORMAL: Int32 = 0
public let WROS_CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_BASE_STATE_ESTOP: Int32 = 1
public let WROS_CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_CONTROL_MODE_RC: Int32 = 0
public let WROS_CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_CONTROL_MODE_CAN: Int32 = 1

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
public let wrosDomainDof: UInt32 = 6
public let wrosDomainControlHz: UInt32 = 200
public let wrosMujocoSubmitBytes: Int = 288
public let wrosMujocoResultBytes: Int = 40
public let wrosMujocoStatusOutOfRange: UInt64 = 13
public let wrosMujocoNq: Int32 = 8
public let wrosMujocoNv: Int32 = 8
public let wrosMujocoNu: Int32 = 7
public let wrosMujocoDirectSteps: Int32 = 128
public let wrosFirstNativeMethod: StaticString = "ScoutBase::Connect"
public let AGILEX_CTRL_IDLE: Int32 = 0
public let AGILEX_CTRL_CAN: Int32 = 1
public let AGILEX_CTRL_RC: Int32 = 2
public let AGILEX_LIGHT_CONST_ON: Int32 = 1
public let AGILEX_LIGHT_BREATH: Int32 = 2
public let AGILEX_PARK_OFF: Int32 = 0
public let AGILEX_PARK_ON: Int32 = 1
public let AGILEX_GRIPPER_ENABLE: Int32 = 1

@frozen public struct AgilexChassisModeCmd {
    public static let magic: Int32 = 1464992513
    public var ctrlModeCode: Int32
    public var parkBrakeFlag: Int32
    public var canBusIdx: Int32
    public var baseStateReq: Int32
    public var watchdogMs: Int32
    public init(ctrlModeCode: Int32, parkBrakeFlag: Int32, canBusIdx: Int32, baseStateReq: Int32, watchdogMs: Int32) {
        self.ctrlModeCode = ctrlModeCode
        self.parkBrakeFlag = parkBrakeFlag
        self.canBusIdx = canBusIdx
        self.baseStateReq = baseStateReq
        self.watchdogMs = watchdogMs
    }
    public static func sample() -> AgilexChassisModeCmd {
        return AgilexChassisModeCmd(ctrlModeCode: 1, parkBrakeFlag: 0, canBusIdx: 0, baseStateReq: 1, watchdogMs: 100)
    }
    public func validate() -> Bool {
        if ctrlModeCode < 0 || ctrlModeCode > 3 { return false }
        if parkBrakeFlag < 0 || parkBrakeFlag > 1 { return false }
        if canBusIdx < 0 || canBusIdx > 3 { return false }
        if baseStateReq < 0 || baseStateReq > 4 { return false }
        if watchdogMs < 20 || watchdogMs > 2000 { return false }
        return true
    }
}

@frozen public struct AgilexTwistArmCmd {
    public static let magic: Int32 = 1464992514
    public var driveModeCode: Int32
    public var armJointIdx: Int32
    public var linearXMmS: Int32
    public var angularZMradS: Int32
    public var jointPosMrad: Int32
    public init(driveModeCode: Int32, armJointIdx: Int32, linearXMmS: Int32, angularZMradS: Int32, jointPosMrad: Int32) {
        self.driveModeCode = driveModeCode
        self.armJointIdx = armJointIdx
        self.linearXMmS = linearXMmS
        self.angularZMradS = angularZMradS
        self.jointPosMrad = jointPosMrad
    }
    public static func sample() -> AgilexTwistArmCmd {
        return AgilexTwistArmCmd(driveModeCode: 1, armJointIdx: 0, linearXMmS: 600, angularZMradS: 300, jointPosMrad: 420)
    }
    public func validate() -> Bool {
        if driveModeCode < 0 || driveModeCode > 3 { return false }
        if armJointIdx < 0 || armJointIdx > 5 { return false }
        if linearXMmS < -3000 || linearXMmS > 3000 { return false }
        if angularZMradS < -2500 || angularZMradS > 2500 { return false }
        if jointPosMrad < -3142 || jointPosMrad > 3142 { return false }
        return true
    }
}

@frozen public struct AgilexPiperGripperCmd {
    public static let magic: Int32 = 1464992515
    public var gripperEnableFlag: Int32
    public var strokeUm: Int32
    public var effortMn: Int32
    public var lightModeCode: Int32
    public var lightPct: Int32
    public init(gripperEnableFlag: Int32, strokeUm: Int32, effortMn: Int32, lightModeCode: Int32, lightPct: Int32) {
        self.gripperEnableFlag = gripperEnableFlag
        self.strokeUm = strokeUm
        self.effortMn = effortMn
        self.lightModeCode = lightModeCode
        self.lightPct = lightPct
    }
    public static func sample() -> AgilexPiperGripperCmd {
        return AgilexPiperGripperCmd(gripperEnableFlag: 1, strokeUm: 35000, effortMn: 15000, lightModeCode: 1, lightPct: 80)
    }
    public func validate() -> Bool {
        if gripperEnableFlag < 0 || gripperEnableFlag > 1 { return false }
        if strokeUm < 0 || strokeUm > 70000 { return false }
        if effortMn < 500 || effortMn > 50000 { return false }
        if lightModeCode < 0 || lightModeCode > 3 { return false }
        if lightPct < 0 || lightPct > 100 { return false }
        return true
    }
}

@frozen public struct AgilexPlatformTelemetry {
    public static let magic: Int32 = 1464992516
    public var ctrlModeCode: Int32
    public var bmsVoltageMv: Int32
    public var bmsCurrentMa: Int32
    public var measVelMmS: Int32
    public var faultCodeWord: Int32
    public init(ctrlModeCode: Int32, bmsVoltageMv: Int32, bmsCurrentMa: Int32, measVelMmS: Int32, faultCodeWord: Int32) {
        self.ctrlModeCode = ctrlModeCode
        self.bmsVoltageMv = bmsVoltageMv
        self.bmsCurrentMa = bmsCurrentMa
        self.measVelMmS = measVelMmS
        self.faultCodeWord = faultCodeWord
    }
    public static func sample() -> AgilexPlatformTelemetry {
        return AgilexPlatformTelemetry(ctrlModeCode: 1, bmsVoltageMv: 26400, bmsCurrentMa: 3200, measVelMmS: 595, faultCodeWord: 0)
    }
    public func validate() -> Bool {
        if ctrlModeCode < 0 || ctrlModeCode > 3 { return false }
        if bmsVoltageMv < 20000 || bmsVoltageMv > 30500 { return false }
        if bmsCurrentMa < -50000 || bmsCurrentMa > 50000 { return false }
        if measVelMmS < -3000 || measVelMmS > 3000 { return false }
        if faultCodeWord < 0 || faultCodeWord > 65535 { return false }
        return true
    }
}

@_extern(c, "wros_plat_agilex_chassis_mode_client_enable_can_control_mode")
private func raw_wros_plat_agilex_chassis_mode_client_enable_can_control_mode(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct AgilexChassisModeClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func enableCanControlMode(_ cmd: AgilexChassisModeCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.ctrlModeCode, cmd.parkBrakeFlag, cmd.canBusIdx, cmd.baseStateReq, cmd.watchdogMs)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_agilex_chassis_mode_client_enable_can_control_mode(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func enableCanControlMode(_ cmd: AgilexChassisModeCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return enableCanControlMode(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_agilex_mobility_arm_client_send_motion_twist_or_joint")
private func raw_wros_plat_agilex_mobility_arm_client_send_motion_twist_or_joint(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct AgilexMobilityArmClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func sendMotionTwistOrJoint(_ cmd: AgilexTwistArmCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.driveModeCode, cmd.armJointIdx, cmd.linearXMmS, cmd.angularZMradS, cmd.jointPosMrad)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_agilex_mobility_arm_client_send_motion_twist_or_joint(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func sendMotionTwistOrJoint(_ cmd: AgilexTwistArmCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return sendMotionTwistOrJoint(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_agilex_piper_gripper_client_set_gripper_and_lights")
private func raw_wros_plat_agilex_piper_gripper_client_set_gripper_and_lights(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct AgilexPiperGripperClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func setGripperAndLights(_ cmd: AgilexPiperGripperCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.gripperEnableFlag, cmd.strokeUm, cmd.effortMn, cmd.lightModeCode, cmd.lightPct)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_agilex_piper_gripper_client_set_gripper_and_lights(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func setGripperAndLights(_ cmd: AgilexPiperGripperCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return setGripperAndLights(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_agilex_platform_telemetry_client_decode_bms_and_motion")
private func raw_wros_plat_agilex_platform_telemetry_client_decode_bms_and_motion(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct AgilexPlatformTelemetryClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func decodeBmsAndMotion(_ cmd: AgilexPlatformTelemetry, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.ctrlModeCode, cmd.bmsVoltageMv, cmd.bmsCurrentMa, cmd.measVelMmS, cmd.faultCodeWord)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_agilex_platform_telemetry_client_decode_bms_and_motion(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func decodeBmsAndMotion(_ cmd: AgilexPlatformTelemetry, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return decodeBmsAndMotion(cmd, dst: dst, written: &wr)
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
