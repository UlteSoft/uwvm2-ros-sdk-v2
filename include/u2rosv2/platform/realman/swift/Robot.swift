// Complete realman RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Swift bindings.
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

public let wrosExtensionModule: StaticString = "uwvm_ros_v2.platform_extension.realman.v1"
public let wrosDefaultVersion: UInt32 = 131584
public let wrosDefaultProfileId: UInt32 = 1788676199
public let wrosProfileCount: UInt32 = 1
public let wrosWireTypeCount: UInt32 = 1
public let wrosOfficialRecordCount: UInt32 = 18
public let wrosOfficialConstantCount: UInt32 = 13
public let wrosRouteCount: UInt32 = 3
public let wrosFeedbackRouteCount: UInt32 = 1
public let wrosCommandRouteCount: UInt32 = 2
public let wrosRtOpCount: UInt32 = 0
public let wrosNativeMethodCount: UInt32 = 16
public let WROS_PROFILE_RM_ROS2_2_2_0: UInt32 = 1788676199
public let WROS_WIRE_TYPE_RM_ROS_INTERFACES_JOINTERRORCODE: UInt32 = 1
public let WROS_CONST_RM_ROS_INTERFACES_MSG_JOINTERRORCODE_DOF_RM65: Int32 = 6
public let WROS_CONST_RM_ROS_INTERFACES_MSG_JOINTERRORCODE_DOF_RM75: Int32 = 7
public let WROS_CONST_RM_ROS_INTERFACES_MSG_MOVEJ_MAX_SPEED_PCT: Int32 = 100
public let WROS_CONST_RM_ROS_INTERFACES_MSG_GRIPPERPICK_GRIPPER_PICK_FORCE: Int32 = 350
public let WROS_CONST_RM_ROS_INTERFACES_MSG_HANDPOSTURE_POSTURE_OPEN: Int32 = 1
public let WROS_CONST_RM_ROS_INTERFACES_MSG_HANDPOSTURE_POSTURE_GRASP: Int32 = 2
public let WROS_CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_2: Int32 = 2
public let WROS_CONST_RM_ROS_INTERFACES_MSG_STOP_EMERGENCY_HALT: Int32 = 1
public let WROS_CONST_RM_ROS_INTERFACES_MSG_MOVEJ_DEFAULT_SPEED_PCT: Int32 = 20
public let WROS_CONST_RM_ROS_INTERFACES_MSG_GRIPPERPICK_GRIPPER_DEFAULT_SPEED: Int32 = 500
public let WROS_CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_5: Int32 = 5
public let WROS_CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_10: Int32 = 10
public let WROS_CONST_RM_ROS_INTERFACES_MSG_STOP_SOFT_STOP: Int32 = 0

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
public let wrosDomainDof: UInt32 = 7
public let wrosDomainControlHz: UInt32 = 500
public let wrosMujocoSubmitBytes: Int = 288
public let wrosMujocoResultBytes: Int = 40
public let wrosMujocoStatusOutOfRange: UInt64 = 13
public let wrosMujocoNq: Int32 = 6
public let wrosMujocoNv: Int32 = 6
public let wrosMujocoNu: Int32 = 0
public let wrosMujocoDirectSteps: Int32 = 128
public let wrosFirstNativeMethod: StaticString = "RM_Arm::rm_create_robot_arm"
public let REALMAN_ARM_DISABLED: Int32 = 0
public let REALMAN_ARM_ENABLED: Int32 = 1
public let REALMAN_MOVE_JOINT: Int32 = 1
public let REALMAN_MOVE_CANFD: Int32 = 2
public let REALMAN_GRIPPER_RELEASE: Int32 = 0
public let REALMAN_GRIPPER_PICK: Int32 = 1
public let REALMAN_COLLISION_STAGE_2: Int32 = 2
public let REALMAN_ERR_NONE: Int32 = 0

@frozen public struct RealmanArmEnableCmd {
    public static let magic: Int32 = 1464998145
    public var armEnableBit: Int32
    public var clearErrBit: Int32
    public var collisionStage: Int32
    public var workFrameIdx: Int32
    public var toolFrameIdx: Int32
    public init(armEnableBit: Int32, clearErrBit: Int32, collisionStage: Int32, workFrameIdx: Int32, toolFrameIdx: Int32) {
        self.armEnableBit = armEnableBit
        self.clearErrBit = clearErrBit
        self.collisionStage = collisionStage
        self.workFrameIdx = workFrameIdx
        self.toolFrameIdx = toolFrameIdx
    }
    public static func sample() -> RealmanArmEnableCmd {
        return RealmanArmEnableCmd(armEnableBit: 1, clearErrBit: 1, collisionStage: 3, workFrameIdx: 0, toolFrameIdx: 1)
    }
    public func validate() -> Bool {
        if armEnableBit < 0 || armEnableBit > 1 { return false }
        if clearErrBit < 0 || clearErrBit > 1 { return false }
        if collisionStage < 0 || collisionStage > 8 { return false }
        if workFrameIdx < 0 || workFrameIdx > 10 { return false }
        if toolFrameIdx < 0 || toolFrameIdx > 10 { return false }
        return true
    }
}

@frozen public struct RealmanMoveJServoCmd {
    public static let magic: Int32 = 1464998146
    public var cmdKindCode: Int32
    public var jointIdx: Int32
    public var angleMdeg: Int32
    public var speedPct: Int32
    public var followFlagBit: Int32
    public init(cmdKindCode: Int32, jointIdx: Int32, angleMdeg: Int32, speedPct: Int32, followFlagBit: Int32) {
        self.cmdKindCode = cmdKindCode
        self.jointIdx = jointIdx
        self.angleMdeg = angleMdeg
        self.speedPct = speedPct
        self.followFlagBit = followFlagBit
    }
    public static func sample() -> RealmanMoveJServoCmd {
        return RealmanMoveJServoCmd(cmdKindCode: 2, jointIdx: 2, angleMdeg: 45000, speedPct: 40, followFlagBit: 1)
    }
    public func validate() -> Bool {
        if cmdKindCode < 1 || cmdKindCode > 3 { return false }
        if jointIdx < 0 || jointIdx > 6 { return false }
        if angleMdeg < -360000 || angleMdeg > 360000 { return false }
        if speedPct < 1 || speedPct > 100 { return false }
        if followFlagBit < 0 || followFlagBit > 1 { return false }
        return true
    }
}

@frozen public struct RealmanForceGripperCmd {
    public static let magic: Int32 = 1464998147
    public var effectorOpCode: Int32
    public var gripperSpeedU16: Int32
    public var gripperForceU16: Int32
    public var forceZeroBit: Int32
    public var handPostureIdx: Int32
    public init(effectorOpCode: Int32, gripperSpeedU16: Int32, gripperForceU16: Int32, forceZeroBit: Int32, handPostureIdx: Int32) {
        self.effectorOpCode = effectorOpCode
        self.gripperSpeedU16 = gripperSpeedU16
        self.gripperForceU16 = gripperForceU16
        self.forceZeroBit = forceZeroBit
        self.handPostureIdx = handPostureIdx
    }
    public static func sample() -> RealmanForceGripperCmd {
        return RealmanForceGripperCmd(effectorOpCode: 1, gripperSpeedU16: 500, gripperForceU16: 350, forceZeroBit: 1, handPostureIdx: 2)
    }
    public func validate() -> Bool {
        if effectorOpCode < 0 || effectorOpCode > 3 { return false }
        if gripperSpeedU16 < 1 || gripperSpeedU16 > 1000 { return false }
        if gripperForceU16 < 50 || gripperForceU16 > 1000 { return false }
        if forceZeroBit < 0 || forceZeroBit > 1 { return false }
        if handPostureIdx < 0 || handPostureIdx > 40 { return false }
        return true
    }
}

@frozen public struct RealmanArmTelemetry {
    public static let magic: Int32 = 1464998148
    public var armErrCode: Int32
    public var jointErrMask: Int32
    public var measAngleMdeg: Int32
    public var jointCurrentMa: Int32
    public var forceFzMn: Int32
    public init(armErrCode: Int32, jointErrMask: Int32, measAngleMdeg: Int32, jointCurrentMa: Int32, forceFzMn: Int32) {
        self.armErrCode = armErrCode
        self.jointErrMask = jointErrMask
        self.measAngleMdeg = measAngleMdeg
        self.jointCurrentMa = jointCurrentMa
        self.forceFzMn = forceFzMn
    }
    public static func sample() -> RealmanArmTelemetry {
        return RealmanArmTelemetry(armErrCode: 0, jointErrMask: 0, measAngleMdeg: 44990, jointCurrentMa: 1600, forceFzMn: 2400)
    }
    public func validate() -> Bool {
        if armErrCode < 0 || armErrCode > 65535 { return false }
        if jointErrMask < 0 || jointErrMask > 255 { return false }
        if measAngleMdeg < -360000 || measAngleMdeg > 360000 { return false }
        if jointCurrentMa < -20000 || jointCurrentMa > 20000 { return false }
        if forceFzMn < -200000 || forceFzMn > 200000 { return false }
        return true
    }
}

@_extern(c, "wros_plat_realman_arm_state_client_set_arm_power_and_collision")
private func raw_wros_plat_realman_arm_state_client_set_arm_power_and_collision(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct RealmanArmStateClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func setArmPowerAndCollision(_ cmd: RealmanArmEnableCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.armEnableBit, cmd.clearErrBit, cmd.collisionStage, cmd.workFrameIdx, cmd.toolFrameIdx)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_realman_arm_state_client_set_arm_power_and_collision(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func setArmPowerAndCollision(_ cmd: RealmanArmEnableCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return setArmPowerAndCollision(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_realman_canfd_move_client_send_movej_canfd")
private func raw_wros_plat_realman_canfd_move_client_send_movej_canfd(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct RealmanCanfdMoveClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func sendMovejCanfd(_ cmd: RealmanMoveJServoCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.cmdKindCode, cmd.jointIdx, cmd.angleMdeg, cmd.speedPct, cmd.followFlagBit)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_realman_canfd_move_client_send_movej_canfd(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func sendMovejCanfd(_ cmd: RealmanMoveJServoCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return sendMovejCanfd(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_realman_force_gripper_client_pick_gripper_and_zero_force")
private func raw_wros_plat_realman_force_gripper_client_pick_gripper_and_zero_force(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct RealmanForceGripperClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func pickGripperAndZeroForce(_ cmd: RealmanForceGripperCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.effectorOpCode, cmd.gripperSpeedU16, cmd.gripperForceU16, cmd.forceZeroBit, cmd.handPostureIdx)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_realman_force_gripper_client_pick_gripper_and_zero_force(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func pickGripperAndZeroForce(_ cmd: RealmanForceGripperCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return pickGripperAndZeroForce(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_realman_realtime_telemetry_client_decode_joint_error_and_state")
private func raw_wros_plat_realman_realtime_telemetry_client_decode_joint_error_and_state(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct RealmanRealtimeTelemetryClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func decodeJointErrorAndState(_ cmd: RealmanArmTelemetry, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.armErrCode, cmd.jointErrMask, cmd.measAngleMdeg, cmd.jointCurrentMa, cmd.forceFzMn)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_realman_realtime_telemetry_client_decode_joint_error_and_state(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func decodeJointErrorAndState(_ cmd: RealmanArmTelemetry, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return decodeJointErrorAndState(cmd, dst: dst, written: &wr)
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
