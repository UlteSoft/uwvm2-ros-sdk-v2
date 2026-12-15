// Complete ufactory RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Swift bindings.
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

public let wrosExtensionModule: StaticString = "uwvm_ros_v2.platform_extension.ufactory.v1"
public let wrosDefaultVersion: UInt32 = 65536
public let wrosDefaultProfileId: UInt32 = 740312003
public let wrosProfileCount: UInt32 = 2
public let wrosWireTypeCount: UInt32 = 1
public let wrosOfficialRecordCount: UInt32 = 20
public let wrosOfficialConstantCount: UInt32 = 13
public let wrosRouteCount: UInt32 = 6
public let wrosFeedbackRouteCount: UInt32 = 2
public let wrosCommandRouteCount: UInt32 = 4
public let wrosRtOpCount: UInt32 = 0
public let wrosNativeMethodCount: UInt32 = 16
public let WROS_PROFILE_XARM_ROS2_2_0_0: UInt32 = 2924500240
public let WROS_PROFILE_XARM_ROS_1_0_0: UInt32 = 740312003
public let WROS_WIRE_TYPE_XARM_MSGS_IOSTATE: UInt32 = 1
public let WROS_CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_POS_TRAJ: Int32 = 0
public let WROS_CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_SERVO_J: Int32 = 1
public let WROS_CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_TEACH_J: Int32 = 2
public let WROS_CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_CART_VEL: Int32 = 5
public let WROS_CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_SPORT: Int32 = 1
public let WROS_CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_READY: Int32 = 2
public let WROS_CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_STOP: Int32 = 4
public let WROS_CONST_XARM_MSGS_MSG_IOSTATE_DIGITAL_PORT_COUNT: Int32 = 8
public let WROS_CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_PAUSE: Int32 = 3
public let WROS_CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_SYS_ERROR: Int32 = 5
public let WROS_CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_CART_LINEAR: Int32 = 4
public let WROS_CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_JOG: Int32 = 6
public let WROS_CONST_XARM_MSGS_MSG_IOSTATE_CGPIO_INPUT_COUNT: Int32 = 16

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
public let wrosDomainControlHz: UInt32 = 250
public let wrosMujocoSubmitBytes: Int = 288
public let wrosMujocoResultBytes: Int = 40
public let wrosMujocoStatusOutOfRange: UInt64 = 13
public let wrosMujocoNq: Int32 = 6
public let wrosMujocoNv: Int32 = 6
public let wrosMujocoNu: Int32 = 6
public let wrosMujocoDirectSteps: Int32 = 128
public let wrosFirstNativeMethod: StaticString = "XArmAPI::motion_enable"
public let XARM_MODE_POS_TRAJ: Int32 = 0
public let XARM_MODE_SERVO_J: Int32 = 1
public let XARM_MODE_JOINT_TEACH: Int32 = 2
public let XARM_MODE_CART_VEL: Int32 = 5
public let XARM_STATE_SPORT: Int32 = 1
public let XARM_STATE_READY: Int32 = 2
public let XARM_STATE_STOP: Int32 = 4
public let XARM_ERR_NONE: Int32 = 0

@frozen public struct XArmAxisStateModeCmd {
    public static let magic: Int32 = 1464999937
    public var motionEnableBit: Int32
    public var ctrlModeCode: Int32
    public var robotStateReq: Int32
    public var cleanErrorBit: Int32
    public var axisDofCnt: Int32
    public init(motionEnableBit: Int32, ctrlModeCode: Int32, robotStateReq: Int32, cleanErrorBit: Int32, axisDofCnt: Int32) {
        self.motionEnableBit = motionEnableBit
        self.ctrlModeCode = ctrlModeCode
        self.robotStateReq = robotStateReq
        self.cleanErrorBit = cleanErrorBit
        self.axisDofCnt = axisDofCnt
    }
    public static func sample() -> XArmAxisStateModeCmd {
        return XArmAxisStateModeCmd(motionEnableBit: 1, ctrlModeCode: 1, robotStateReq: 0, cleanErrorBit: 1, axisDofCnt: 7)
    }
    public func validate() -> Bool {
        if motionEnableBit < 0 || motionEnableBit > 1 { return false }
        if ctrlModeCode < 0 || ctrlModeCode > 7 { return false }
        if robotStateReq < 0 || robotStateReq > 5 { return false }
        if cleanErrorBit < 0 || cleanErrorBit > 1 { return false }
        if axisDofCnt < 5 || axisDofCnt > 7 { return false }
        return true
    }
}

@frozen public struct XArmServoJointCmd {
    public static let magic: Int32 = 1464999938
    public var servoStreamBit: Int32
    public var axisIndex: Int32
    public var angleMdeg: Int32
    public var speedMdegS: Int32
    public var accMdegS2: Int32
    public init(servoStreamBit: Int32, axisIndex: Int32, angleMdeg: Int32, speedMdegS: Int32, accMdegS2: Int32) {
        self.servoStreamBit = servoStreamBit
        self.axisIndex = axisIndex
        self.angleMdeg = angleMdeg
        self.speedMdegS = speedMdegS
        self.accMdegS2 = accMdegS2
    }
    public static func sample() -> XArmServoJointCmd {
        return XArmServoJointCmd(servoStreamBit: 1, axisIndex: 2, angleMdeg: 45000, speedMdegS: 30000, accMdegS2: 60000)
    }
    public func validate() -> Bool {
        if servoStreamBit < 0 || servoStreamBit > 1 { return false }
        if axisIndex < 0 || axisIndex > 6 { return false }
        if angleMdeg < -360000 || angleMdeg > 360000 { return false }
        if speedMdegS < 100 || speedMdegS > 180000 { return false }
        if accMdegS2 < 100 || accMdegS2 > 500000 { return false }
        return true
    }
}

@frozen public struct XArmGripperIoCmd {
    public static let magic: Int32 = 1464999939
    public var gripperEnableBit: Int32
    public var gripperPosTicks: Int32
    public var gripperSpeedTicks: Int32
    public var tgpioDoMask: Int32
    public var cgpioDoMask: Int32
    public init(gripperEnableBit: Int32, gripperPosTicks: Int32, gripperSpeedTicks: Int32, tgpioDoMask: Int32, cgpioDoMask: Int32) {
        self.gripperEnableBit = gripperEnableBit
        self.gripperPosTicks = gripperPosTicks
        self.gripperSpeedTicks = gripperSpeedTicks
        self.tgpioDoMask = tgpioDoMask
        self.cgpioDoMask = cgpioDoMask
    }
    public static func sample() -> XArmGripperIoCmd {
        return XArmGripperIoCmd(gripperEnableBit: 1, gripperPosTicks: 450, gripperSpeedTicks: 1500, tgpioDoMask: 1, cgpioDoMask: 2)
    }
    public func validate() -> Bool {
        if gripperEnableBit < 0 || gripperEnableBit > 1 { return false }
        if gripperPosTicks < 0 || gripperPosTicks > 850 { return false }
        if gripperSpeedTicks < 100 || gripperSpeedTicks > 5000 { return false }
        if tgpioDoMask < 0 || tgpioDoMask > 3 { return false }
        if cgpioDoMask < 0 || cgpioDoMask > 255 { return false }
        return true
    }
}

@frozen public struct XArmRealtimeTelemetry {
    public static let magic: Int32 = 1464999940
    public var errCode: Int32
    public var warnCode: Int32
    public var digitalIoWord: Int32
    public var measQMdeg: Int32
    public var collisionSens: Int32
    public init(errCode: Int32, warnCode: Int32, digitalIoWord: Int32, measQMdeg: Int32, collisionSens: Int32) {
        self.errCode = errCode
        self.warnCode = warnCode
        self.digitalIoWord = digitalIoWord
        self.measQMdeg = measQMdeg
        self.collisionSens = collisionSens
    }
    public static func sample() -> XArmRealtimeTelemetry {
        return XArmRealtimeTelemetry(errCode: 0, warnCode: 0, digitalIoWord: 1, measQMdeg: 44990, collisionSens: 3)
    }
    public func validate() -> Bool {
        if errCode < 0 || errCode > 255 { return false }
        if warnCode < 0 || warnCode > 255 { return false }
        if digitalIoWord < 0 || digitalIoWord > 65535 { return false }
        if measQMdeg < -360000 || measQMdeg > 360000 { return false }
        if collisionSens < 0 || collisionSens > 5 { return false }
        return true
    }
}

@_extern(c, "wros_plat_x_arm_motion_state_client_enable_and_configure_mode")
private func raw_wros_plat_x_arm_motion_state_client_enable_and_configure_mode(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct XArmMotionStateClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func enableAndConfigureMode(_ cmd: XArmAxisStateModeCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.motionEnableBit, cmd.ctrlModeCode, cmd.robotStateReq, cmd.cleanErrorBit, cmd.axisDofCnt)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_x_arm_motion_state_client_enable_and_configure_mode(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func enableAndConfigureMode(_ cmd: XArmAxisStateModeCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return enableAndConfigureMode(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_x_arm_servo_motion_client_send_servo_joint_setpoint")
private func raw_wros_plat_x_arm_servo_motion_client_send_servo_joint_setpoint(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct XArmServoMotionClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func sendServoJointSetpoint(_ cmd: XArmServoJointCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.servoStreamBit, cmd.axisIndex, cmd.angleMdeg, cmd.speedMdegS, cmd.accMdegS2)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_x_arm_servo_motion_client_send_servo_joint_setpoint(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func sendServoJointSetpoint(_ cmd: XArmServoJointCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return sendServoJointSetpoint(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_x_arm_gripper_cio_client_control_gripper_and_gpio")
private func raw_wros_plat_x_arm_gripper_cio_client_control_gripper_and_gpio(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct XArmGripperCioClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func controlGripperAndGpio(_ cmd: XArmGripperIoCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.gripperEnableBit, cmd.gripperPosTicks, cmd.gripperSpeedTicks, cmd.tgpioDoMask, cmd.cgpioDoMask)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_x_arm_gripper_cio_client_control_gripper_and_gpio(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func controlGripperAndGpio(_ cmd: XArmGripperIoCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return controlGripperAndGpio(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_x_arm_realtime_telemetry_client_decode_io_and_error_state")
private func raw_wros_plat_x_arm_realtime_telemetry_client_decode_io_and_error_state(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct XArmRealtimeTelemetryClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func decodeIoAndErrorState(_ cmd: XArmRealtimeTelemetry, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.errCode, cmd.warnCode, cmd.digitalIoWord, cmd.measQMdeg, cmd.collisionSens)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_x_arm_realtime_telemetry_client_decode_io_and_error_state(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func decodeIoAndErrorState(_ cmd: XArmRealtimeTelemetry, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return decodeIoAndErrorState(cmd, dst: dst, written: &wr)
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
