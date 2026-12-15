// Complete robotis RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Swift bindings.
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

public let wrosExtensionModule: StaticString = "uwvm_ros_v2.platform_extension.robotis.v1"
public let wrosDefaultVersion: UInt32 = 66054
public let wrosDefaultProfileId: UInt32 = 169880558
public let wrosProfileCount: UInt32 = 2
public let wrosWireTypeCount: UInt32 = 1
public let wrosOfficialRecordCount: UInt32 = 18
public let wrosOfficialConstantCount: UInt32 = 16
public let wrosRouteCount: UInt32 = 6
public let wrosFeedbackRouteCount: UInt32 = 2
public let wrosCommandRouteCount: UInt32 = 4
public let wrosRtOpCount: UInt32 = 0
public let wrosNativeMethodCount: UInt32 = 16
public let WROS_PROFILE_TURTLEBOT3_ROS2_2_2_6: UInt32 = 2017983292
public let WROS_PROFILE_TURTLEBOT3_1_2_6: UInt32 = 169880558
public let WROS_WIRE_TYPE_TURTLEBOT3_MSGS_SENSORSTATE: UInt32 = 1
public let WROS_CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUMPER_FORWARD: Int32 = 1
public let WROS_CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUMPER_BACKWARD: Int32 = 2
public let WROS_CONST_TURTLEBOT3_MSGS_SENSORSTATE_CLIFF: Int32 = 1
public let WROS_CONST_TURTLEBOT3_MSGS_SENSORSTATE_SONAR: Int32 = 1
public let WROS_CONST_TURTLEBOT3_MSGS_SENSORSTATE_ILLUMINATION: Int32 = 1
public let WROS_CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUTTON0: Int32 = 1
public let WROS_CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUTTON1: Int32 = 2
public let WROS_CONST_TURTLEBOT3_MSGS_SENSORSTATE_ERROR_LEFT_MOTOR: Int32 = 1
public let WROS_CONST_TURTLEBOT3_MSGS_SENSORSTATE_ERROR_RIGHT_MOTOR: Int32 = 2
public let WROS_CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_ON: Int32 = 1
public let WROS_CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_OFF: Int32 = 2
public let WROS_CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_DISABLE: Int32 = 0
public let WROS_CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_ENABLE: Int32 = 1
public let WROS_CONST_DYNAMIXEL_SDK_PROTOCOL_VERSION_2_0: Int32 = 2
public let WROS_CONST_DYNAMIXEL_SDK_COMM_SUCCESS: Int32 = 0
public let WROS_CONST_DYNAMIXEL_SDK_COMM_TX_FAIL: Int32 = -1001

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
public let wrosMujocoNq: Int32 = 27
public let wrosMujocoNv: Int32 = 26
public let wrosMujocoNu: Int32 = 20
public let wrosMujocoDirectSteps: Int32 = 128
public let wrosFirstNativeMethod: StaticString = "PortHandler::openPort"
public let DXL_TORQUE_DISABLE: Int32 = 0
public let DXL_TORQUE_ENABLE: Int32 = 1
public let DXL_MODE_CURRENT: Int32 = 0
public let DXL_MODE_VELOCITY: Int32 = 1
public let DXL_MODE_POSITION: Int32 = 3
public let DXL_MODE_EXT_POSITION: Int32 = 4
public let TB3_BUMPER_NONE: Int32 = 0
public let DXL_COMM_SUCCESS: Int32 = 0

@frozen public struct DynamixelOperatingModeCmd {
    public static let magic: Int32 = 1464998401
    public var dxlMotorId: Int32
    public var operatingMode: Int32
    public var torqueEnableBit: Int32
    public var protocolVer: Int32
    public var baudrateCode: Int32
    public init(dxlMotorId: Int32, operatingMode: Int32, torqueEnableBit: Int32, protocolVer: Int32, baudrateCode: Int32) {
        self.dxlMotorId = dxlMotorId
        self.operatingMode = operatingMode
        self.torqueEnableBit = torqueEnableBit
        self.protocolVer = protocolVer
        self.baudrateCode = baudrateCode
    }
    public static func sample() -> DynamixelOperatingModeCmd {
        return DynamixelOperatingModeCmd(dxlMotorId: 1, operatingMode: 3, torqueEnableBit: 1, protocolVer: 2, baudrateCode: 3)
    }
    public func validate() -> Bool {
        if dxlMotorId < 1 || dxlMotorId > 252 { return false }
        if operatingMode < 0 || operatingMode > 16 { return false }
        if torqueEnableBit < 0 || torqueEnableBit > 1 { return false }
        if protocolVer < 1 || protocolVer > 2 { return false }
        if baudrateCode < 0 || baudrateCode > 7 { return false }
        return true
    }
}

@frozen public struct DynamixelSyncGoalCmd {
    public static let magic: Int32 = 1464998402
    public var servoCount: Int32
    public var targetMotorId: Int32
    public var goalTickPos: Int32
    public var profileVelTicks: Int32
    public var goalCurrentMa: Int32
    public init(servoCount: Int32, targetMotorId: Int32, goalTickPos: Int32, profileVelTicks: Int32, goalCurrentMa: Int32) {
        self.servoCount = servoCount
        self.targetMotorId = targetMotorId
        self.goalTickPos = goalTickPos
        self.profileVelTicks = profileVelTicks
        self.goalCurrentMa = goalCurrentMa
    }
    public static func sample() -> DynamixelSyncGoalCmd {
        return DynamixelSyncGoalCmd(servoCount: 4, targetMotorId: 2, goalTickPos: 2048, profileVelTicks: 150, goalCurrentMa: 600)
    }
    public func validate() -> Bool {
        if servoCount < 1 || servoCount > 12 { return false }
        if targetMotorId < 1 || targetMotorId > 252 { return false }
        if goalTickPos < -1048575 || goalTickPos > 1048575 { return false }
        if profileVelTicks < 0 || profileVelTicks > 32767 { return false }
        if goalCurrentMa < -5000 || goalCurrentMa > 5000 { return false }
        return true
    }
}

@frozen public struct DynamixelRegisterIoCmd {
    public static let magic: Int32 = 1464998403
    public var regAddr: Int32
    public var regWidthBytes: Int32
    public var regVal: Int32
    public var tb3SoundId: Int32
    public var ledStatusBit: Int32
    public init(regAddr: Int32, regWidthBytes: Int32, regVal: Int32, tb3SoundId: Int32, ledStatusBit: Int32) {
        self.regAddr = regAddr
        self.regWidthBytes = regWidthBytes
        self.regVal = regVal
        self.tb3SoundId = tb3SoundId
        self.ledStatusBit = ledStatusBit
    }
    public static func sample() -> DynamixelRegisterIoCmd {
        return DynamixelRegisterIoCmd(regAddr: 116, regWidthBytes: 4, regVal: 2048, tb3SoundId: 1, ledStatusBit: 1)
    }
    public func validate() -> Bool {
        if regAddr < 0 || regAddr > 650 { return false }
        if regWidthBytes < 1 || regWidthBytes > 4 { return false }
        if regVal < -1000000 || regVal > 1000000 { return false }
        if tb3SoundId < 0 || tb3SoundId > 6 { return false }
        if ledStatusBit < 0 || ledStatusBit > 1 { return false }
        return true
    }
}

@frozen public struct DynamixelBusTelemetry {
    public static let magic: Int32 = 1464998404
    public var bumperStateMask: Int32
    public var battVoltageMv: Int32
    public var leftEncTicks: Int32
    public var rightEncTicks: Int32
    public var hwErrStatus: Int32
    public init(bumperStateMask: Int32, battVoltageMv: Int32, leftEncTicks: Int32, rightEncTicks: Int32, hwErrStatus: Int32) {
        self.bumperStateMask = bumperStateMask
        self.battVoltageMv = battVoltageMv
        self.leftEncTicks = leftEncTicks
        self.rightEncTicks = rightEncTicks
        self.hwErrStatus = hwErrStatus
    }
    public static func sample() -> DynamixelBusTelemetry {
        return DynamixelBusTelemetry(bumperStateMask: 0, battVoltageMv: 11800, leftEncTicks: 4096, rightEncTicks: 4100, hwErrStatus: 0)
    }
    public func validate() -> Bool {
        if bumperStateMask < 0 || bumperStateMask > 15 { return false }
        if battVoltageMv < 9500 || battVoltageMv > 13200 { return false }
        if leftEncTicks < -10000000 || leftEncTicks > 10000000 { return false }
        if rightEncTicks < -10000000 || rightEncTicks > 10000000 { return false }
        if hwErrStatus < 0 || hwErrStatus > 255 { return false }
        return true
    }
}

@_extern(c, "wros_plat_dynamixel_torque_mode_client_set_operating_mode_and_torque")
private func raw_wros_plat_dynamixel_torque_mode_client_set_operating_mode_and_torque(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct DynamixelTorqueModeClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func setOperatingModeAndTorque(_ cmd: DynamixelOperatingModeCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.dxlMotorId, cmd.operatingMode, cmd.torqueEnableBit, cmd.protocolVer, cmd.baudrateCode)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_dynamixel_torque_mode_client_set_operating_mode_and_torque(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func setOperatingModeAndTorque(_ cmd: DynamixelOperatingModeCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return setOperatingModeAndTorque(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_dynamixel_sync_write_client_group_sync_write_goal_positions")
private func raw_wros_plat_dynamixel_sync_write_client_group_sync_write_goal_positions(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct DynamixelSyncWriteClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func groupSyncWriteGoalPositions(_ cmd: DynamixelSyncGoalCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.servoCount, cmd.targetMotorId, cmd.goalTickPos, cmd.profileVelTicks, cmd.goalCurrentMa)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_dynamixel_sync_write_client_group_sync_write_goal_positions(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func groupSyncWriteGoalPositions(_ cmd: DynamixelSyncGoalCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return groupSyncWriteGoalPositions(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_dynamixel_control_table_client_write_control_table_register")
private func raw_wros_plat_dynamixel_control_table_client_write_control_table_register(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct DynamixelControlTableClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func writeControlTableRegister(_ cmd: DynamixelRegisterIoCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.regAddr, cmd.regWidthBytes, cmd.regVal, cmd.tb3SoundId, cmd.ledStatusBit)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_dynamixel_control_table_client_write_control_table_register(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func writeControlTableRegister(_ cmd: DynamixelRegisterIoCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return writeControlTableRegister(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_dynamixel_bus_telemetry_client_decode_turtle_bot3_sensor_state")
private func raw_wros_plat_dynamixel_bus_telemetry_client_decode_turtle_bot3_sensor_state(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct DynamixelBusTelemetryClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func decodeTurtleBot3SensorState(_ cmd: DynamixelBusTelemetry, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.bumperStateMask, cmd.battVoltageMv, cmd.leftEncTicks, cmd.rightEncTicks, cmd.hwErrStatus)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_dynamixel_bus_telemetry_client_decode_turtle_bot3_sensor_state(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func decodeTurtleBot3SensorState(_ cmd: DynamixelBusTelemetry, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return decodeTurtleBot3SensorState(cmd, dst: dst, written: &wr)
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
