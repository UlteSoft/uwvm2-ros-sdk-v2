// Complete trossen RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Swift bindings.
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

public let wrosExtensionModule: StaticString = "uwvm_ros_v2.platform_extension.trossen.v1"
public let wrosDefaultVersion: UInt32 = 65536
public let wrosDefaultProfileId: UInt32 = 2513120984
public let wrosProfileCount: UInt32 = 2
public let wrosWireTypeCount: UInt32 = 1
public let wrosOfficialRecordCount: UInt32 = 19
public let wrosOfficialConstantCount: UInt32 = 13
public let wrosRouteCount: UInt32 = 6
public let wrosFeedbackRouteCount: UInt32 = 2
public let wrosCommandRouteCount: UInt32 = 4
public let wrosRtOpCount: UInt32 = 0
public let wrosNativeMethodCount: UInt32 = 16
public let WROS_PROFILE_INTERBOTIX_ROS2_2_0_0: UInt32 = 3548952230
public let WROS_PROFILE_INTERBOTIX_1_0_0: UInt32 = 2513120984
public let WROS_WIRE_TYPE_INTERBOTIX_XS_MSGS_JOINTTEMPS: UInt32 = 1
public let WROS_CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_POSITION: Int32 = 0
public let WROS_CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_EXT_POSITION: Int32 = 1
public let WROS_CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_VELOCITY: Int32 = 2
public let WROS_CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_PWM: Int32 = 3
public let WROS_CONST_INTERBOTIX_XS_MSGS_SRV_TORQUEENABLE_CMD_TYPE_GROUP: Int32 = 0
public let WROS_CONST_INTERBOTIX_XS_MSGS_SRV_TORQUEENABLE_CMD_TYPE_SINGLE: Int32 = 1
public let WROS_CONST_INTERBOTIX_XS_MSGS_MSG_JOINTTEMPS_SHUTDOWN_TEMP_C: Int32 = 80
public let WROS_CONST_INTERBOTIX_XS_MSGS_MSG_JOINTSINGLECOMMAND_GRIPPER_DEFAULT_PWM: Int32 = 250
public let WROS_CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_CURRENT: Int32 = 4
public let WROS_CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_CURRENT_POS: Int32 = 5
public let WROS_CONST_INTERBOTIX_XS_MSGS_MSG_JOINTTEMPS_WARN_TEMP_C: Int32 = 70
public let WROS_CONST_INTERBOTIX_XS_MSGS_MSG_JOINTSINGLECOMMAND_GRIPPER_MIN_PWM: Int32 = 150
public let WROS_CONST_INTERBOTIX_XS_MSGS_MSG_JOINTSINGLECOMMAND_GRIPPER_MAX_PWM: Int32 = 350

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
public let wrosFirstNativeMethod: StaticString = "InterbotixManipulatorXS::start_robot"
public let INTERBOTIX_OP_POSITION: Int32 = 0
public let INTERBOTIX_OP_EXT_POSITION: Int32 = 1
public let INTERBOTIX_OP_VELOCITY: Int32 = 2
public let INTERBOTIX_OP_PWM: Int32 = 3
public let INTERBOTIX_TORQUE_ON: Int32 = 1
public let INTERBOTIX_TORQUE_OFF: Int32 = 0
public let INTERBOTIX_GRIPPER_RELEASE: Int32 = 0
public let INTERBOTIX_GRIPPER_GRASP: Int32 = 1

@frozen public struct InterbotixOperatingModeCmd {
    public static let magic: Int32 = 1464999425
    public var cmdTargetType: Int32
    public var operatingMode: Int32
    public var torqueEnableBit: Int32
    public var profileVelMs: Int32
    public var profileAccMs: Int32
    public init(cmdTargetType: Int32, operatingMode: Int32, torqueEnableBit: Int32, profileVelMs: Int32, profileAccMs: Int32) {
        self.cmdTargetType = cmdTargetType
        self.operatingMode = operatingMode
        self.torqueEnableBit = torqueEnableBit
        self.profileVelMs = profileVelMs
        self.profileAccMs = profileAccMs
    }
    public static func sample() -> InterbotixOperatingModeCmd {
        return InterbotixOperatingModeCmd(cmdTargetType: 0, operatingMode: 0, torqueEnableBit: 1, profileVelMs: 1200, profileAccMs: 300)
    }
    public func validate() -> Bool {
        if cmdTargetType < 0 || cmdTargetType > 2 { return false }
        if operatingMode < 0 || operatingMode > 5 { return false }
        if torqueEnableBit < 0 || torqueEnableBit > 1 { return false }
        if profileVelMs < 0 || profileVelMs > 10000 { return false }
        if profileAccMs < 0 || profileAccMs > 5000 { return false }
        return true
    }
}

@frozen public struct InterbotixJointGroupCmd {
    public static let magic: Int32 = 1464999426
    public var groupIdx: Int32
    public var jointIdx: Int32
    public var angleMrad: Int32
    public var movingTimeMs: Int32
    public var accelTimeMs: Int32
    public init(groupIdx: Int32, jointIdx: Int32, angleMrad: Int32, movingTimeMs: Int32, accelTimeMs: Int32) {
        self.groupIdx = groupIdx
        self.jointIdx = jointIdx
        self.angleMrad = angleMrad
        self.movingTimeMs = movingTimeMs
        self.accelTimeMs = accelTimeMs
    }
    public static func sample() -> InterbotixJointGroupCmd {
        return InterbotixJointGroupCmd(groupIdx: 0, jointIdx: 1, angleMrad: 520, movingTimeMs: 1500, accelTimeMs: 300)
    }
    public func validate() -> Bool {
        if groupIdx < 0 || groupIdx > 4 { return false }
        if jointIdx < 0 || jointIdx > 5 { return false }
        if angleMrad < -3142 || angleMrad > 3142 { return false }
        if movingTimeMs < 10 || movingTimeMs > 30000 { return false }
        if accelTimeMs < 0 || accelTimeMs > 10000 { return false }
        return true
    }
}

@frozen public struct InterbotixGripperPwmCmd {
    public static let magic: Int32 = 1464999427
    public var gripperModeCode: Int32
    public var pwmCmdTicks: Int32
    public var delayMs: Int32
    public var pressurePermille: Int32
    public var sleepPoseBit: Int32
    public init(gripperModeCode: Int32, pwmCmdTicks: Int32, delayMs: Int32, pressurePermille: Int32, sleepPoseBit: Int32) {
        self.gripperModeCode = gripperModeCode
        self.pwmCmdTicks = pwmCmdTicks
        self.delayMs = delayMs
        self.pressurePermille = pressurePermille
        self.sleepPoseBit = sleepPoseBit
    }
    public static func sample() -> InterbotixGripperPwmCmd {
        return InterbotixGripperPwmCmd(gripperModeCode: 1, pwmCmdTicks: 250, delayMs: 400, pressurePermille: 550, sleepPoseBit: 0)
    }
    public func validate() -> Bool {
        if gripperModeCode < 0 || gripperModeCode > 2 { return false }
        if pwmCmdTicks < -500 || pwmCmdTicks > 500 { return false }
        if delayMs < 0 || delayMs > 5000 { return false }
        if pressurePermille < 100 || pressurePermille > 1000 { return false }
        if sleepPoseBit < 0 || sleepPoseBit > 1 { return false }
        return true
    }
}

@frozen public struct InterbotixArmTelemetry {
    public static let magic: Int32 = 1464999428
    public var jointCount: Int32
    public var waistTempC: Int32
    public var shoulderTempC: Int32
    public var measQMrad: Int32
    public var torqueEnabledBit: Int32
    public init(jointCount: Int32, waistTempC: Int32, shoulderTempC: Int32, measQMrad: Int32, torqueEnabledBit: Int32) {
        self.jointCount = jointCount
        self.waistTempC = waistTempC
        self.shoulderTempC = shoulderTempC
        self.measQMrad = measQMrad
        self.torqueEnabledBit = torqueEnabledBit
    }
    public static func sample() -> InterbotixArmTelemetry {
        return InterbotixArmTelemetry(jointCount: 6, waistTempC: 41, shoulderTempC: 43, measQMrad: 518, torqueEnabledBit: 1)
    }
    public func validate() -> Bool {
        if jointCount < 1 || jointCount > 8 { return false }
        if waistTempC < 0 || waistTempC > 85 { return false }
        if shoulderTempC < 0 || shoulderTempC > 85 { return false }
        if measQMrad < -3142 || measQMrad > 3142 { return false }
        if torqueEnabledBit < 0 || torqueEnabledBit > 1 { return false }
        return true
    }
}

@_extern(c, "wros_plat_interbotix_mode_config_client_set_operating_mode_and_torque")
private func raw_wros_plat_interbotix_mode_config_client_set_operating_mode_and_torque(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct InterbotixModeConfigClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func setOperatingModeAndTorque(_ cmd: InterbotixOperatingModeCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.cmdTargetType, cmd.operatingMode, cmd.torqueEnableBit, cmd.profileVelMs, cmd.profileAccMs)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_interbotix_mode_config_client_set_operating_mode_and_torque(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func setOperatingModeAndTorque(_ cmd: InterbotixOperatingModeCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return setOperatingModeAndTorque(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_interbotix_joint_group_client_publish_joint_group_command")
private func raw_wros_plat_interbotix_joint_group_client_publish_joint_group_command(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct InterbotixJointGroupClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func publishJointGroupCommand(_ cmd: InterbotixJointGroupCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.groupIdx, cmd.jointIdx, cmd.angleMrad, cmd.movingTimeMs, cmd.accelTimeMs)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_interbotix_joint_group_client_publish_joint_group_command(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func publishJointGroupCommand(_ cmd: InterbotixJointGroupCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return publishJointGroupCommand(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_interbotix_gripper_pwm_client_actuate_gripper_pwm")
private func raw_wros_plat_interbotix_gripper_pwm_client_actuate_gripper_pwm(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct InterbotixGripperPwmClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func actuateGripperPwm(_ cmd: InterbotixGripperPwmCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.gripperModeCode, cmd.pwmCmdTicks, cmd.delayMs, cmd.pressurePermille, cmd.sleepPoseBit)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_interbotix_gripper_pwm_client_actuate_gripper_pwm(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func actuateGripperPwm(_ cmd: InterbotixGripperPwmCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return actuateGripperPwm(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_interbotix_arm_telemetry_client_read_joint_temps_and_loads")
private func raw_wros_plat_interbotix_arm_telemetry_client_read_joint_temps_and_loads(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct InterbotixArmTelemetryClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func readJointTempsAndLoads(_ cmd: InterbotixArmTelemetry, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.jointCount, cmd.waistTempC, cmd.shoulderTempC, cmd.measQMrad, cmd.torqueEnabledBit)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_interbotix_arm_telemetry_client_read_joint_temps_and_loads(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func readJointTempsAndLoads(_ cmd: InterbotixArmTelemetry, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return readJointTempsAndLoads(cmd, dst: dst, written: &wr)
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
