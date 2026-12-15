// Complete yaskawa RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Swift bindings.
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

public let wrosExtensionModule: StaticString = "uwvm_ros_v2.platform_extension.yaskawa.v1"
public let wrosDefaultVersion: UInt32 = 512
public let wrosDefaultProfileId: UInt32 = 2733954916
public let wrosProfileCount: UInt32 = 1
public let wrosWireTypeCount: UInt32 = 1
public let wrosOfficialRecordCount: UInt32 = 19
public let wrosOfficialConstantCount: UInt32 = 13
public let wrosRouteCount: UInt32 = 3
public let wrosFeedbackRouteCount: UInt32 = 1
public let wrosCommandRouteCount: UInt32 = 2
public let wrosRtOpCount: UInt32 = 0
public let wrosNativeMethodCount: UInt32 = 16
public let WROS_PROFILE_MOTOROS2_0_2_0: UInt32 = 2733954916
public let WROS_WIRE_TYPE_MOTOROS2_INTERFACES_ERRORINFO: UInt32 = 1
public let WROS_CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_READY: Int32 = 0
public let WROS_CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_UNSPECIFIED: Int32 = 1
public let WROS_CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_ALARM: Int32 = 2
public let WROS_CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_HOLD: Int32 = 4
public let WROS_CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_SUCCESS: Int32 = 0
public let WROS_CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_BUSY: Int32 = 1
public let WROS_CONST_MOTOROS2_INTERFACES_MSG_ERRORINFO_ERR_NOT_IN_REMOTE: Int32 = 1027
public let WROS_CONST_MOTOROS2_INTERFACES_SRV_STARTTRAJMODE_RESULT_OK: Int32 = 0
public let WROS_CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_ESTOP: Int32 = 8
public let WROS_CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_SERVO_OFF: Int32 = 16
public let WROS_CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_INVALID_DATA: Int32 = 2
public let WROS_CONST_MOTOROS2_INTERFACES_MSG_ERRORINFO_ERR_INVALID_FRAME: Int32 = 1028
public let WROS_CONST_MOTOROS2_INTERFACES_SRV_STARTTRAJMODE_RESULT_NOT_READY: Int32 = 1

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
public let wrosDomainControlHz: UInt32 = 250
public let wrosMujocoSubmitBytes: Int = 288
public let wrosMujocoResultBytes: Int = 40
public let wrosMujocoStatusOutOfRange: UInt64 = 13
public let wrosMujocoNq: Int32 = 7
public let wrosMujocoNv: Int32 = 7
public let wrosMujocoNu: Int32 = 0
public let wrosMujocoDirectSteps: Int32 = 128
public let wrosFirstNativeMethod: StaticString = "MotoRos2::Init"
public let MOTOROS2_READY_CODE: Int32 = 0
public let MOTOROS2_SERVOS_ON: Int32 = 1
public let MOTOROS2_TRAJ_ACTIVE: Int32 = 1
public let MOTOROS2_TRAJ_ABORT: Int32 = 2
public let MOTOROS2_ERR_NOT_READY: Int32 = 1027
public let MOTOROS2_IO_INPUT: Int32 = 0
public let MOTOROS2_IO_OUTPUT: Int32 = 1
public let MOTOROS2_GROUP_R1: Int32 = 0

@frozen public struct MotoRos2TrajModeCmd {
    public static let magic: Int32 = 1465000961
    public var trajModeOp: Int32
    public var servoEnableBit: Int32
    public var motionGroupIdx: Int32
    public var clearAlarmBit: Int32
    public var watchdogMs: Int32
    public init(trajModeOp: Int32, servoEnableBit: Int32, motionGroupIdx: Int32, clearAlarmBit: Int32, watchdogMs: Int32) {
        self.trajModeOp = trajModeOp
        self.servoEnableBit = servoEnableBit
        self.motionGroupIdx = motionGroupIdx
        self.clearAlarmBit = clearAlarmBit
        self.watchdogMs = watchdogMs
    }
    public static func sample() -> MotoRos2TrajModeCmd {
        return MotoRos2TrajModeCmd(trajModeOp: 1, servoEnableBit: 1, motionGroupIdx: 0, clearAlarmBit: 1, watchdogMs: 100)
    }
    public func validate() -> Bool {
        if trajModeOp < 0 || trajModeOp > 3 { return false }
        if servoEnableBit < 0 || servoEnableBit > 1 { return false }
        if motionGroupIdx < 0 || motionGroupIdx > 3 { return false }
        if clearAlarmBit < 0 || clearAlarmBit > 1 { return false }
        if watchdogMs < 10 || watchdogMs > 5000 { return false }
        return true
    }
}

@frozen public struct MotoRos2JointTrajPtCmd {
    public static let magic: Int32 = 1465000962
    public var groupIdx: Int32
    public var jointIdx: Int32
    public var posMrad: Int32
    public var velMradS: Int32
    public var timeFromStartMs: Int32
    public init(groupIdx: Int32, jointIdx: Int32, posMrad: Int32, velMradS: Int32, timeFromStartMs: Int32) {
        self.groupIdx = groupIdx
        self.jointIdx = jointIdx
        self.posMrad = posMrad
        self.velMradS = velMradS
        self.timeFromStartMs = timeFromStartMs
    }
    public static func sample() -> MotoRos2JointTrajPtCmd {
        return MotoRos2JointTrajPtCmd(groupIdx: 0, jointIdx: 2, posMrad: 523, velMradS: 800, timeFromStartMs: 40)
    }
    public func validate() -> Bool {
        if groupIdx < 0 || groupIdx > 3 { return false }
        if jointIdx < 0 || jointIdx > 5 { return false }
        if posMrad < -3142 || posMrad > 3142 { return false }
        if velMradS < -4000 || velMradS > 4000 { return false }
        if timeFromStartMs < 4 || timeFromStartMs > 30000 { return false }
        return true
    }
}

@frozen public struct MotoRos2SingleIoCmd {
    public static let magic: Int32 = 1465000963
    public var ioWriteBit: Int32
    public var ioAddress: Int32
    public var ioByteVal: Int32
    public var groupIoWidth: Int32
    public var registerVal: Int32
    public init(ioWriteBit: Int32, ioAddress: Int32, ioByteVal: Int32, groupIoWidth: Int32, registerVal: Int32) {
        self.ioWriteBit = ioWriteBit
        self.ioAddress = ioAddress
        self.ioByteVal = ioByteVal
        self.groupIoWidth = groupIoWidth
        self.registerVal = registerVal
    }
    public static func sample() -> MotoRos2SingleIoCmd {
        return MotoRos2SingleIoCmd(ioWriteBit: 1, ioAddress: 1001, ioByteVal: 1, groupIoWidth: 8, registerVal: 42)
    }
    public func validate() -> Bool {
        if ioWriteBit < 0 || ioWriteBit > 1 { return false }
        if ioAddress < 1 || ioAddress > 4096 { return false }
        if ioByteVal < 0 || ioByteVal > 255 { return false }
        if groupIoWidth < 1 || groupIoWidth > 16 { return false }
        if registerVal < 0 || registerVal > 65535 { return false }
        return true
    }
}

@frozen public struct MotoRos2ControllerTelemetry {
    public static let magic: Int32 = 1465000964
    public var motionReadyBit: Int32
    public var errorCode: Int32
    public var servosOnBit: Int32
    public var measQMrad: Int32
    public var teachPendantMode: Int32
    public init(motionReadyBit: Int32, errorCode: Int32, servosOnBit: Int32, measQMrad: Int32, teachPendantMode: Int32) {
        self.motionReadyBit = motionReadyBit
        self.errorCode = errorCode
        self.servosOnBit = servosOnBit
        self.measQMrad = measQMrad
        self.teachPendantMode = teachPendantMode
    }
    public static func sample() -> MotoRos2ControllerTelemetry {
        return MotoRos2ControllerTelemetry(motionReadyBit: 1, errorCode: 1027, servosOnBit: 1, measQMrad: 522, teachPendantMode: 2)
    }
    public func validate() -> Bool {
        if motionReadyBit < 0 || motionReadyBit > 1 { return false }
        if errorCode < 0 || errorCode > 9999 { return false }
        if servosOnBit < 0 || servosOnBit > 1 { return false }
        if measQMrad < -3142 || measQMrad > 3142 { return false }
        if teachPendantMode < 0 || teachPendantMode > 2 { return false }
        return true
    }
}

@_extern(c, "wros_plat_moto_ros2_servo_mode_client_start_trajectory_mode")
private func raw_wros_plat_moto_ros2_servo_mode_client_start_trajectory_mode(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct MotoRos2ServoModeClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func startTrajectoryMode(_ cmd: MotoRos2TrajModeCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.trajModeOp, cmd.servoEnableBit, cmd.motionGroupIdx, cmd.clearAlarmBit, cmd.watchdogMs)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_moto_ros2_servo_mode_client_start_trajectory_mode(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func startTrajectoryMode(_ cmd: MotoRos2TrajModeCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return startTrajectoryMode(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_moto_ros2_traj_queue_client_send_joint_trajectory_point")
private func raw_wros_plat_moto_ros2_traj_queue_client_send_joint_trajectory_point(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct MotoRos2TrajQueueClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func sendJointTrajectoryPoint(_ cmd: MotoRos2JointTrajPtCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.groupIdx, cmd.jointIdx, cmd.posMrad, cmd.velMradS, cmd.timeFromStartMs)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_moto_ros2_traj_queue_client_send_joint_trajectory_point(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func sendJointTrajectoryPoint(_ cmd: MotoRos2JointTrajPtCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return sendJointTrajectoryPoint(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_moto_ros2_io_register_client_write_single_io_address")
private func raw_wros_plat_moto_ros2_io_register_client_write_single_io_address(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct MotoRos2IoRegisterClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func writeSingleIoAddress(_ cmd: MotoRos2SingleIoCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.ioWriteBit, cmd.ioAddress, cmd.ioByteVal, cmd.groupIoWidth, cmd.registerVal)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_moto_ros2_io_register_client_write_single_io_address(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func writeSingleIoAddress(_ cmd: MotoRos2SingleIoCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return writeSingleIoAddress(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_moto_ros2_status_telemetry_client_decode_error_info_and_status")
private func raw_wros_plat_moto_ros2_status_telemetry_client_decode_error_info_and_status(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct MotoRos2StatusTelemetryClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func decodeErrorInfoAndStatus(_ cmd: MotoRos2ControllerTelemetry, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.motionReadyBit, cmd.errorCode, cmd.servosOnBit, cmd.measQMrad, cmd.teachPendantMode)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_moto_ros2_status_telemetry_client_decode_error_info_and_status(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func decodeErrorInfoAndStatus(_ cmd: MotoRos2ControllerTelemetry, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return decodeErrorInfoAndStatus(cmd, dst: dst, written: &wr)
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
