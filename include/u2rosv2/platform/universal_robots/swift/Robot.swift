// Complete universal_robots RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Swift bindings.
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

public let wrosExtensionModule: StaticString = "uwvm_ros_v2.platform_extension.universal_robots.v1"
public let wrosDefaultVersion: UInt32 = 459520
public let wrosDefaultProfileId: UInt32 = 3501097133
public let wrosProfileCount: UInt32 = 1
public let wrosWireTypeCount: UInt32 = 3
public let wrosOfficialRecordCount: UInt32 = 96
public let wrosOfficialConstantCount: UInt32 = 114
public let wrosRouteCount: UInt32 = 3
public let wrosFeedbackRouteCount: UInt32 = 1
public let wrosCommandRouteCount: UInt32 = 2
public let wrosRtOpCount: UInt32 = 0
public let wrosNativeMethodCount: UInt32 = 16
public let WROS_PROFILE_UR_ROS2_7_3_0: UInt32 = 3501097133
public let WROS_WIRE_TYPE_UR_DASHBOARD_MSGS_SAFETYSTATUS: UInt32 = 1
public let WROS_WIRE_TYPE_UR_DASHBOARD_MSGS_ROBOTMODE: UInt32 = 2
public let WROS_WIRE_TYPE_UR_DASHBOARD_MSGS_PROGRAMSTATE: UInt32 = 3
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_OPERATIONALMODE_MANUAL: StaticString = "MANUAL"
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_OPERATIONALMODE_AUTOMATIC: StaticString = "AUTOMATIC"
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMINFORMATION_PROGRAM_STATE_DRAFT: StaticString = "DRAFT"
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMINFORMATION_PROGRAM_STATE_FINAL: StaticString = "FINAL"
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_STOPPED: StaticString = "STOPPED"
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_PLAYING: StaticString = "PLAYING"
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_PAUSED: StaticString = "PAUSED"
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_NO_CONTROLLER: Int32 = -1
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_DISCONNECTED: Int32 = 0
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_CONFIRM_SAFETY: Int32 = 1
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_BOOTING: Int32 = 2
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_POWER_OFF: Int32 = 3
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_POWER_ON: Int32 = 4
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_IDLE: Int32 = 5
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_BACKDRIVE: Int32 = 6
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_RUNNING: Int32 = 7
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_UPDATING_FIRMWARE: Int32 = 8
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_NORMAL: Int32 = 1
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_REDUCED: Int32 = 2
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_PROTECTIVE_STOP: Int32 = 3
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_RECOVERY: Int32 = 4
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SAFEGUARD_STOP: Int32 = 5
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SYSTEM_EMERGENCY_STOP: Int32 = 6
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_ROBOT_EMERGENCY_STOP: Int32 = 7
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_VIOLATION: Int32 = 8
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_FAULT: Int32 = 9
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_VALIDATE_JOINT_ID: Int32 = 10
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_UNDEFINED_SAFETY_MODE: Int32 = 11
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_AUTOMATIC_MODE_SAFEGUARD_STOP: Int32 = 12
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SYSTEM_THREE_POSITION_ENABLING_STOP: Int32 = 13
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_NORMAL: Int32 = 1
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_REDUCED: Int32 = 2
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROTECTIVE_STOP: Int32 = 3
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_RECOVERY: Int32 = 4
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SAFEGUARD_STOP: Int32 = 5
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SYSTEM_EMERGENCY_STOP: Int32 = 6
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_ROBOT_EMERGENCY_STOP: Int32 = 7
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_VIOLATION: Int32 = 8
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_FAULT: Int32 = 9
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_VALIDATE_JOINT_ID: Int32 = 10
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_UNDEFINED_SAFETY_MODE: Int32 = 11
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_AUTOMATIC_MODE_SAFEGUARD_STOP: Int32 = 12
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SYSTEM_THREE_POSITION_ENABLING_STOP: Int32 = 13
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_TP_THREE_POSITION_ENABLING_STOP: Int32 = 14
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IMMI_EMERGENCY_STOP: Int32 = 15
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IMMI_SAFEGUARD_STOP: Int32 = 16
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_WAITING_FOR_PARAMETERS: Int32 = 17
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_AUTOMATIC_MODE_SAFEGUARD_STOP: Int32 = 18
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_SAFEGUARD_STOP: Int32 = 19
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_EMERGENCY_STOP: Int32 = 20
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SAFETY_API_SAFEGUARD_STOP: Int32 = 22
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IO_PLANE_STOP: Int32 = 23
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_PROGRAMMER: StaticString = "PROGRAMMER"
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_OPERATOR: StaticString = "OPERATOR"
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_NONE: StaticString = "NONE"
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_LOCKED: StaticString = "LOCKED"
public let WROS_CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_RESTRICTED: StaticString = "RESTRICTED"
public let WROS_CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_CONTROLLER: StaticString = "controller"
public let WROS_CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_SOFTWARE: StaticString = "software"
public let WROS_CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_SYSTEM: StaticString = "system"
public let WROS_CONST_UR_MSGS_MSG_ANALOG_CURRENT: Int32 = 0
public let WROS_CONST_UR_MSGS_MSG_ANALOG_VOLTAGE: Int32 = 1
public let WROS_CONST_UR_MSGS_MSG_TOOLDATAMSG_ANALOG_INPUT_RANGE_CURRENT: Int32 = 0
public let WROS_CONST_UR_MSGS_MSG_TOOLDATAMSG_ANALOG_INPUT_RANGE_VOLTAGE: Int32 = 1
public let WROS_CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_BOOTLOADER_MODE: Int32 = 249
public let WROS_CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_RUNNING_MODE: Int32 = 253
public let WROS_CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_IDLE_MODE: Int32 = 255
public let WROS_CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_TCP_TO_ORIGIN: Int32 = 1
public let WROS_CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_NO_TRANSFORM: Int32 = 2
public let WROS_CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_TCP_VELOCITY_TO_X_Y: Int32 = 3
public let WROS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_AOUT0: Int32 = 0
public let WROS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_AOUT1: Int32 = 1
public let WROS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT0: Int32 = 0
public let WROS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT1: Int32 = 1
public let WROS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT2: Int32 = 2
public let WROS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT3: Int32 = 3
public let WROS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT4: Int32 = 4
public let WROS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT5: Int32 = 5
public let WROS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT6: Int32 = 6
public let WROS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT7: Int32 = 7
public let WROS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT0: Int32 = 8
public let WROS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT1: Int32 = 9
public let WROS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT2: Int32 = 10
public let WROS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT3: Int32 = 11
public let WROS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT4: Int32 = 12
public let WROS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT5: Int32 = 13
public let WROS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT6: Int32 = 14
public let WROS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT7: Int32 = 15
public let WROS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_DOUT0: Int32 = 16
public let WROS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_DOUT1: Int32 = 17
public let WROS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT0: Int32 = 18
public let WROS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT1: Int32 = 19
public let WROS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT2: Int32 = 20
public let WROS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT3: Int32 = 21
public let WROS_CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_DIGITAL_OUT: Int32 = 1
public let WROS_CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_FLAG: Int32 = 2
public let WROS_CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_ANALOG_OUT: Int32 = 3
public let WROS_CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_TOOL_VOLTAGE: Int32 = 4
public let WROS_CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_TOOL_VOLTAGE_T2: Int32 = 5
public let WROS_CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_OFF: Int32 = 0
public let WROS_CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_ON: Int32 = 1
public let WROS_CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_0V: Int32 = 0
public let WROS_CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_12V: Int32 = 12
public let WROS_CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_24V: Int32 = 24
public let WROS_CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_48V: Int32 = 48
public let WROS_CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_GOAL_TOOL_CONTACT: Int32 = 0
public let WROS_CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_SUCCESSFUL: Int32 = 0
public let WROS_CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_INVALID_GOAL: Int32 = -1
public let WROS_CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_INVALID_JOINTS: Int32 = -2
public let WROS_CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_OLD_HEADER_TIMESTAMP: Int32 = -3
public let WROS_CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_PATH_TOLERANCE_VIOLATED: Int32 = -4
public let WROS_CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_GOAL_TOLERANCE_VIOLATED: Int32 = -5
public let WROS_CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_TRIGGERED: Int32 = 0
public let WROS_CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_NOT_TRIGGERED: Int32 = 1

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
public let wrosDomainControlHz: UInt32 = 500
public let wrosMujocoSubmitBytes: Int = 288
public let wrosMujocoResultBytes: Int = 40
public let wrosMujocoStatusOutOfRange: UInt64 = 13
public let wrosMujocoNq: Int32 = 6
public let wrosMujocoNv: Int32 = 6
public let wrosMujocoNu: Int32 = 6
public let wrosMujocoDirectSteps: Int32 = 128
public let wrosFirstNativeMethod: StaticString = "RTDEControlInterface::moveJ"
public let UR_MODE_POWER_OFF: Int32 = 3
public let UR_MODE_IDLE: Int32 = 5
public let UR_MODE_RUNNING: Int32 = 7
public let UR_SAFETY_NORMAL: Int32 = 1
public let UR_SAFETY_PROTECTIVE_STOP: Int32 = 3
public let UR_PROG_STOPPED: Int32 = 0
public let UR_PROG_PLAYING: Int32 = 1
public let UR_TOOL_VOLTAGE_24V: Int32 = 24

@frozen public struct UrDashboardModeCmd {
    public static let magic: Int32 = 1465000449
    public var dashboardOpCode: Int32
    public var robotModeTarget: Int32
    public var safetyResetBit: Int32
    public var programSlotId: Int32
    public var speedSliderPct: Int32
    public init(dashboardOpCode: Int32, robotModeTarget: Int32, safetyResetBit: Int32, programSlotId: Int32, speedSliderPct: Int32) {
        self.dashboardOpCode = dashboardOpCode
        self.robotModeTarget = robotModeTarget
        self.safetyResetBit = safetyResetBit
        self.programSlotId = programSlotId
        self.speedSliderPct = speedSliderPct
    }
    public static func sample() -> UrDashboardModeCmd {
        return UrDashboardModeCmd(dashboardOpCode: 1, robotModeTarget: 7, safetyResetBit: 1, programSlotId: 12, speedSliderPct: 80)
    }
    public func validate() -> Bool {
        if dashboardOpCode < 0 || dashboardOpCode > 8 { return false }
        if robotModeTarget < 0 || robotModeTarget > 8 { return false }
        if safetyResetBit < 0 || safetyResetBit > 1 { return false }
        if programSlotId < 0 || programSlotId > 1024 { return false }
        if speedSliderPct < 1 || speedSliderPct > 100 { return false }
        return true
    }
}

@frozen public struct UrRtdeServoJCmd {
    public static let magic: Int32 = 1465000450
    public var axisIndex: Int32
    public var qDesMrad: Int32
    public var dqDesMradS: Int32
    public var lookaheadMs: Int32
    public var gainP: Int32
    public init(axisIndex: Int32, qDesMrad: Int32, dqDesMradS: Int32, lookaheadMs: Int32, gainP: Int32) {
        self.axisIndex = axisIndex
        self.qDesMrad = qDesMrad
        self.dqDesMradS = dqDesMradS
        self.lookaheadMs = lookaheadMs
        self.gainP = gainP
    }
    public static func sample() -> UrRtdeServoJCmd {
        return UrRtdeServoJCmd(axisIndex: 2, qDesMrad: 1570, dqDesMradS: 900, lookaheadMs: 100, gainP: 300)
    }
    public func validate() -> Bool {
        if axisIndex < 0 || axisIndex > 5 { return false }
        if qDesMrad < -6283 || qDesMrad > 6283 { return false }
        if dqDesMradS < -3300 || dqDesMradS > 3300 { return false }
        if lookaheadMs < 30 || lookaheadMs > 200 { return false }
        if gainP < 100 || gainP > 2000 { return false }
        return true
    }
}

@frozen public struct UrToolIoPayloadCmd {
    public static let magic: Int32 = 1465000451
    public var toolVoltageV: Int32
    public var doutPinIdx: Int32
    public var doutLevelBit: Int32
    public var payloadMassG: Int32
    public var aoutPermille: Int32
    public init(toolVoltageV: Int32, doutPinIdx: Int32, doutLevelBit: Int32, payloadMassG: Int32, aoutPermille: Int32) {
        self.toolVoltageV = toolVoltageV
        self.doutPinIdx = doutPinIdx
        self.doutLevelBit = doutLevelBit
        self.payloadMassG = payloadMassG
        self.aoutPermille = aoutPermille
    }
    public static func sample() -> UrToolIoPayloadCmd {
        return UrToolIoPayloadCmd(toolVoltageV: 24, doutPinIdx: 2, doutLevelBit: 1, payloadMassG: 1250, aoutPermille: 500)
    }
    public func validate() -> Bool {
        if toolVoltageV < 0 || toolVoltageV > 24 { return false }
        if doutPinIdx < 0 || doutPinIdx > 17 { return false }
        if doutLevelBit < 0 || doutLevelBit > 1 { return false }
        if payloadMassG < 0 || payloadMassG > 20000 { return false }
        if aoutPermille < 0 || aoutPermille > 1000 { return false }
        return true
    }
}

@frozen public struct UrRtdeReceiveTelemetry {
    public static let magic: Int32 = 1465000452
    public var robotModeCode: Int32
    public var safetyModeCode: Int32
    public var programRunning: Int32
    public var actualQMrad: Int32
    public var speedScalingPct: Int32
    public init(robotModeCode: Int32, safetyModeCode: Int32, programRunning: Int32, actualQMrad: Int32, speedScalingPct: Int32) {
        self.robotModeCode = robotModeCode
        self.safetyModeCode = safetyModeCode
        self.programRunning = programRunning
        self.actualQMrad = actualQMrad
        self.speedScalingPct = speedScalingPct
    }
    public static func sample() -> UrRtdeReceiveTelemetry {
        return UrRtdeReceiveTelemetry(robotModeCode: 7, safetyModeCode: 1, programRunning: 1, actualQMrad: 1569, speedScalingPct: 80)
    }
    public func validate() -> Bool {
        if robotModeCode < 0 || robotModeCode > 8 { return false }
        if safetyModeCode < 1 || safetyModeCode > 11 { return false }
        if programRunning < 0 || programRunning > 1 { return false }
        if actualQMrad < -6283 || actualQMrad > 6283 { return false }
        if speedScalingPct < 0 || speedScalingPct > 100 { return false }
        return true
    }
}

@_extern(c, "wros_plat_ur_dashboard_client_power_on_and_release_brakes")
private func raw_wros_plat_ur_dashboard_client_power_on_and_release_brakes(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct UrDashboardClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func powerOnAndReleaseBrakes(_ cmd: UrDashboardModeCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.dashboardOpCode, cmd.robotModeTarget, cmd.safetyResetBit, cmd.programSlotId, cmd.speedSliderPct)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_ur_dashboard_client_power_on_and_release_brakes(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func powerOnAndReleaseBrakes(_ cmd: UrDashboardModeCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return powerOnAndReleaseBrakes(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_ur_rtde_control_client_send_rtde_servo_j")
private func raw_wros_plat_ur_rtde_control_client_send_rtde_servo_j(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct UrRtdeControlClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func sendRtdeServoJ(_ cmd: UrRtdeServoJCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.axisIndex, cmd.qDesMrad, cmd.dqDesMradS, cmd.lookaheadMs, cmd.gainP)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_ur_rtde_control_client_send_rtde_servo_j(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func sendRtdeServoJ(_ cmd: UrRtdeServoJCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return sendRtdeServoJ(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_ur_tool_io_client_set_tool_voltage_and_payload")
private func raw_wros_plat_ur_tool_io_client_set_tool_voltage_and_payload(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct UrToolIoClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func setToolVoltageAndPayload(_ cmd: UrToolIoPayloadCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.toolVoltageV, cmd.doutPinIdx, cmd.doutLevelBit, cmd.payloadMassG, cmd.aoutPermille)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_ur_tool_io_client_set_tool_voltage_and_payload(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func setToolVoltageAndPayload(_ cmd: UrToolIoPayloadCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return setToolVoltageAndPayload(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_ur_rtde_receive_client_read_rtde_and_safety_status")
private func raw_wros_plat_ur_rtde_receive_client_read_rtde_and_safety_status(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct UrRtdeReceiveClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func readRtdeAndSafetyStatus(_ cmd: UrRtdeReceiveTelemetry, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.robotModeCode, cmd.safetyModeCode, cmd.programRunning, cmd.actualQMrad, cmd.speedScalingPct)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_ur_rtde_receive_client_read_rtde_and_safety_status(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func readRtdeAndSafetyStatus(_ cmd: UrRtdeReceiveTelemetry, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return readRtdeAndSafetyStatus(cmd, dst: dst, written: &wr)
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
