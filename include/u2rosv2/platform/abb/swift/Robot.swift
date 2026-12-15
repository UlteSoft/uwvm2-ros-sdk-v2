// Complete abb RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Swift bindings.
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

public let wrosExtensionModule: StaticString = "uwvm_ros_v2.platform_extension.abb.v1"
public let wrosDefaultVersion: UInt32 = 1280
public let wrosDefaultProfileId: UInt32 = 66756009
public let wrosProfileCount: UInt32 = 2
public let wrosWireTypeCount: UInt32 = 3
public let wrosOfficialRecordCount: UInt32 = 139
public let wrosOfficialConstantCount: UInt32 = 127
public let wrosRouteCount: UInt32 = 6
public let wrosFeedbackRouteCount: UInt32 = 2
public let wrosCommandRouteCount: UInt32 = 4
public let wrosRtOpCount: UInt32 = 0
public let wrosNativeMethodCount: UInt32 = 508
public let WROS_PROFILE_ABB_ROBOT_DRIVER_0_5_0: UInt32 = 66756009
public let WROS_PROFILE_ABB_ROS2_1_0_0: UInt32 = 1147717684
public let WROS_WIRE_TYPE_ABB_RAPID_MSGS_POS: UInt32 = 1
public let WROS_WIRE_TYPE_ABB_RAPID_MSGS_ORIENT: UInt32 = 2
public let WROS_WIRE_TYPE_ABB_RAPID_MSGS_POSE: UInt32 = 3
public let WROS_CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_UNDEFINED: Int32 = 1
public let WROS_CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_ERROR: Int32 = 2
public let WROS_CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_STOPPED: Int32 = 3
public let WROS_CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_RUNNING: Int32 = 4
public let WROS_CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_MOTORS_UNDEFINED: Int32 = 1
public let WROS_CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_MOTORS_ON: Int32 = 2
public let WROS_CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_MOTORS_OFF: Int32 = 3
public let WROS_CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_RAPID_UNDEFINED: Int32 = 1
public let WROS_CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_RAPID_STOPPED: Int32 = 2
public let WROS_CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_RAPID_RUNNING: Int32 = 3
public let WROS_CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_UNKNOWN: Int32 = 1
public let WROS_CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_IDLE: Int32 = 2
public let WROS_CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_INITIALIZE: Int32 = 3
public let WROS_CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_RUN_RAPID_ROUTINE: Int32 = 4
public let WROS_CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_RUN_EGM_ROUTINE: Int32 = 5
public let WROS_CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_UNKNOWN: Int32 = 1
public let WROS_CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_NONE: Int32 = 2
public let WROS_CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_RUN_JOINT: Int32 = 3
public let WROS_CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_RUN_POSE: Int32 = 4
public let WROS_CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_STOP: Int32 = 5
public let WROS_CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_START_STREAM: Int32 = 6
public let WROS_CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_STOP_STREAM: Int32 = 7
public let WROS_CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_UNKNOWN: Int32 = 1
public let WROS_CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_NONE: Int32 = 2
public let WROS_CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_INITIALIZE: Int32 = 3
public let WROS_CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_CALIBRATE: Int32 = 4
public let WROS_CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_MOVE_TO: Int32 = 5
public let WROS_CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_GRIP_IN: Int32 = 6
public let WROS_CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_GRIP_OUT: Int32 = 7
public let WROS_CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_ON_1: Int32 = 8
public let WROS_CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_ON_2: Int32 = 9
public let WROS_CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_OFF_1: Int32 = 10
public let WROS_CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_OFF_2: Int32 = 11
public let WROS_CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_ON_1: Int32 = 12
public let WROS_CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_ON_2: Int32 = 13
public let WROS_CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_OFF_1: Int32 = 14
public let WROS_CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_OFF_2: Int32 = 15
public let WROS_CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_UNKNOWN: Int32 = 1
public let WROS_CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_READY: Int32 = 2
public let WROS_CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_STOPPED: Int32 = 3
public let WROS_CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_STARTED: Int32 = 4
public let WROS_CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_UNINITIALIZED: Int32 = 5
public let WROS_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SUCCESS: StaticString = ""
public let WROS_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SUCCESS: Int32 = 1
public let WROS_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_FAILED: StaticString = "Service failed (e.g. timeout or resource not found, see the DEBUG log for details)"
public let WROS_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_FAILED: Int32 = 2
public let WROS_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SERVER_IS_BUSY: StaticString = "Server is busy"
public let WROS_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SERVER_IS_BUSY: Int32 = 1001
public let WROS_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_FILENAME: StaticString = "Filename is empty"
public let WROS_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_FILENAME: Int32 = 2001
public let WROS_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_SIGNAL_NAME: StaticString = "Signal name is empty"
public let WROS_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_SIGNAL_NAME: Int32 = 2002
public let WROS_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_RAPID_TASK_NAME: StaticString = "RAPID task name is empty"
public let WROS_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_RAPID_TASK_NAME: Int32 = 2003
public let WROS_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_RAPID_MODULE_NAME: StaticString = "RAPID module name is empty"
public let WROS_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_RAPID_MODULE_NAME: Int32 = 2004
public let WROS_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_RAPID_SYMBOL_NAME: StaticString = "RAPID symbol name is empty"
public let WROS_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_RAPID_SYMBOL_NAME: Int32 = 2005
public let WROS_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_NOT_IN_AUTO_MODE: StaticString = "Robot controller is not in AUTO mode"
public let WROS_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_NOT_IN_AUTO_MODE: Int32 = 3001
public let WROS_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_MOTORS_ARE_OFF: StaticString = "Motors are off"
public let WROS_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_MOTORS_ARE_OFF: Int32 = 3002
public let WROS_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_MOTORS_ARE_ON: StaticString = "Motors are on"
public let WROS_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_MOTORS_ARE_ON: Int32 = 3003
public let WROS_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RAPID_NOT_STOPPED: StaticString = "RAPID has not been stopped"
public let WROS_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_RAPID_NOT_STOPPED: Int32 = 3004
public let WROS_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RAPID_NOT_RUNNING: StaticString = "RAPID is not running"
public let WROS_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_RAPID_NOT_RUNNING: Int32 = 3005
public let WROS_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SM_RUNTIME_STATES_MISSING: StaticString = "No runtime states received for any StateMachine Add-In instance"
public let WROS_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SM_RUNTIME_STATES_MISSING: Int32 = 4001
public let WROS_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SM_UNKNOWN_RAPID_TASK: StaticString = "RAPID task not found among known StateMachine Add-In instances"
public let WROS_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SM_UNKNOWN_RAPID_TASK: Int32 = 4002
public let WROS_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SM_UNINITIALIZED: StaticString = "StateMachine Add-In instance has not been initialized"
public let WROS_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SM_UNINITIALIZED: Int32 = 4003
public let WROS_CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_UNDEFINED: Int32 = 0
public let WROS_CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_NONE: Int32 = 1
public let WROS_CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_TCP_ROBOT: Int32 = 2
public let WROS_CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_ROBOT: Int32 = 3
public let WROS_CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_SINGLE: Int32 = 4
public let WROS_CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_MODE_DEACTIVATED: Int32 = 0
public let WROS_CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_MODE_ACTIVATED: Int32 = 1
public let WROS_CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_UNKNOWN: Int32 = 1
public let WROS_CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_READY: Int32 = 2
public let WROS_CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_STOPPED: Int32 = 3
public let WROS_CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_STARTED: Int32 = 4
public let WROS_CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_UNINITIALIZED: Int32 = 5
public let WROS_CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_UNDEFINED: Int32 = 0
public let WROS_CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_COMMAND: Int32 = 1
public let WROS_CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_DATA: Int32 = 2
public let WROS_CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_CORRECTION: Int32 = 3
public let WROS_CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_PATH_CORRECTION: Int32 = 4
public let WROS_CONST_ABB_PROTO_ABB_EGM_EGMMOTORSTATE_MOTORSTATETYPE_MOTORS_UNDEFINED: Int32 = 0
public let WROS_CONST_ABB_PROTO_ABB_EGM_EGMMOTORSTATE_MOTORSTATETYPE_MOTORS_ON: Int32 = 1
public let WROS_CONST_ABB_PROTO_ABB_EGM_EGMMOTORSTATE_MOTORSTATETYPE_MOTORS_OFF: Int32 = 2
public let WROS_CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_UNDEFINED: Int32 = 0
public let WROS_CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_ERROR: Int32 = 1
public let WROS_CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_STOPPED: Int32 = 2
public let WROS_CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_RUNNING: Int32 = 3
public let WROS_CONST_ABB_PROTO_ABB_EGM_EGMRAPIDCTRLEXECSTATE_RAPIDCTRLEXECSTATETYPE_RAPID_UNDEFINED: Int32 = 0
public let WROS_CONST_ABB_PROTO_ABB_EGM_EGMRAPIDCTRLEXECSTATE_RAPIDCTRLEXECSTATETYPE_RAPID_STOPPED: Int32 = 1
public let WROS_CONST_ABB_PROTO_ABB_EGM_EGMRAPIDCTRLEXECSTATE_RAPIDCTRLEXECSTATETYPE_RAPID_RUNNING: Int32 = 2
public let WROS_CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_MESSAGETYPE_UNDEFINED: Int32 = 0
public let WROS_CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_MESSAGETYPE_DATA: Int32 = 1
public let WROS_CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_UNKNOWN: Int32 = 0
public let WROS_CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_6_10_AND_NEWER: Int32 = 1
public let WROS_CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_BETWEEN_6_AND_6_06_03: Int32 = 2
public let WROS_CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_BETWEEN_6_07_AND_6_09_02: Int32 = 3
public let WROS_CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_EGMVERSION_EGM_UNKNOWN: Int32 = 0
public let WROS_CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_EGMVERSION_EGM_1_0: Int32 = 1
public let WROS_CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_EGMVERSION_EGM_1_1: Int32 = 2
public let WROS_CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_UNDEFINED: Int32 = 0
public let WROS_CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_ERROR: Int32 = 1
public let WROS_CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_STOPPED: Int32 = 2
public let WROS_CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_RUNNING: Int32 = 3
public let WROS_CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_MOTORSTATE_MOTORS_UNDEFINED: Int32 = 0
public let WROS_CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_MOTORSTATE_MOTORS_ON: Int32 = 1
public let WROS_CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_MOTORSTATE_MOTORS_OFF: Int32 = 2
public let WROS_CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_RAPIDEXECUTIONSTATE_RAPID_UNDEFINED: Int32 = 0
public let WROS_CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_RAPIDEXECUTIONSTATE_RAPID_STOPPED: Int32 = 1
public let WROS_CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_RAPIDEXECUTIONSTATE_RAPID_RUNNING: Int32 = 2
public let WROS_CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_UNDEFINED: Int32 = 0
public let WROS_CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_NORMAL: Int32 = 1
public let WROS_CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_RAMP_DOWN: Int32 = 2
public let WROS_CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_STATIC_GOAL: Int32 = 3
public let WROS_CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_SUBSTATE_NONE: Int32 = 0
public let WROS_CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_SUBSTATE_RUNNING: Int32 = 1
public let WROS_CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_SUBSTATE_FINISHED: Int32 = 2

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
public let wrosMujocoNq: Int32 = 6
public let wrosMujocoNv: Int32 = 6
public let wrosMujocoNu: Int32 = 0
public let wrosMujocoDirectSteps: Int32 = 128
public let wrosFirstNativeMethod: StaticString = "Channel::getMechanicalUnitGroupName"
public let ABB_RWS_OPMODE_INIT: Int32 = 0
public let ABB_RWS_OPMODE_AUTO: Int32 = 1
public let ABB_RWS_OPMODE_MANUAL_REDUCED: Int32 = 2
public let ABB_EGM_STATE_STOPPED: Int32 = 0
public let ABB_EGM_STATE_RUNNING: Int32 = 2
public let ABB_MOTORS_OFF: Int32 = 0
public let ABB_MOTORS_ON: Int32 = 1
public let ABB_RAPID_EXEC_RUNNING: Int32 = 1

@frozen public struct AbbRwsStateCmd {
    public static let magic: Int32 = 1464992001
    public var opModeCode: Int32
    public var motorsState: Int32
    public var rapidExecFlag: Int32
    public var smAddinState: Int32
    public var mechUnitIdx: Int32
    public init(opModeCode: Int32, motorsState: Int32, rapidExecFlag: Int32, smAddinState: Int32, mechUnitIdx: Int32) {
        self.opModeCode = opModeCode
        self.motorsState = motorsState
        self.rapidExecFlag = rapidExecFlag
        self.smAddinState = smAddinState
        self.mechUnitIdx = mechUnitIdx
    }
    public static func sample() -> AbbRwsStateCmd {
        return AbbRwsStateCmd(opModeCode: 1, motorsState: 1, rapidExecFlag: 1, smAddinState: 2, mechUnitIdx: 0)
    }
    public func validate() -> Bool {
        if opModeCode < 0 || opModeCode > 4 { return false }
        if motorsState < 0 || motorsState > 2 { return false }
        if rapidExecFlag < 0 || rapidExecFlag > 1 { return false }
        if smAddinState < 0 || smAddinState > 8 { return false }
        if mechUnitIdx < 0 || mechUnitIdx > 7 { return false }
        return true
    }
}

@frozen public struct AbbEgmJointCmd {
    public static let magic: Int32 = 1464992002
    public var egmChannelIdx: Int32
    public var axisIndex: Int32
    public var jointTargetMdeg: Int32
    public var speedRefMdegS: Int32
    public var condMinMs: Int32
    public init(egmChannelIdx: Int32, axisIndex: Int32, jointTargetMdeg: Int32, speedRefMdegS: Int32, condMinMs: Int32) {
        self.egmChannelIdx = egmChannelIdx
        self.axisIndex = axisIndex
        self.jointTargetMdeg = jointTargetMdeg
        self.speedRefMdegS = speedRefMdegS
        self.condMinMs = condMinMs
    }
    public static func sample() -> AbbEgmJointCmd {
        return AbbEgmJointCmd(egmChannelIdx: 0, axisIndex: 2, jointTargetMdeg: 45000, speedRefMdegS: 25000, condMinMs: 200)
    }
    public func validate() -> Bool {
        if egmChannelIdx < 0 || egmChannelIdx > 3 { return false }
        if axisIndex < 0 || axisIndex > 5 { return false }
        if jointTargetMdeg < -180000 || jointTargetMdeg > 180000 { return false }
        if speedRefMdegS < -120000 || speedRefMdegS > 120000 { return false }
        if condMinMs < 1 || condMinMs > 5000 { return false }
        return true
    }
}

@frozen public struct AbbRapidIoCmd {
    public static let magic: Int32 = 1464992003
    public var signalPortIdx: Int32
    public var digitalOutVal: Int32
    public var analogMvOut: Int32
    public var rapidTaskIdx: Int32
    public var symbolTagId: Int32
    public init(signalPortIdx: Int32, digitalOutVal: Int32, analogMvOut: Int32, rapidTaskIdx: Int32, symbolTagId: Int32) {
        self.signalPortIdx = signalPortIdx
        self.digitalOutVal = digitalOutVal
        self.analogMvOut = analogMvOut
        self.rapidTaskIdx = rapidTaskIdx
        self.symbolTagId = symbolTagId
    }
    public static func sample() -> AbbRapidIoCmd {
        return AbbRapidIoCmd(signalPortIdx: 4, digitalOutVal: 1, analogMvOut: 5000, rapidTaskIdx: 0, symbolTagId: 101)
    }
    public func validate() -> Bool {
        if signalPortIdx < 0 || signalPortIdx > 63 { return false }
        if digitalOutVal < 0 || digitalOutVal > 1 { return false }
        if analogMvOut < -10000 || analogMvOut > 10000 { return false }
        if rapidTaskIdx < 0 || rapidTaskIdx > 7 { return false }
        if symbolTagId < 1 || symbolTagId > 99999 { return false }
        return true
    }
}

@frozen public struct AbbEgmControllerTelemetry {
    public static let magic: Int32 = 1464992004
    public var ctrlModeCode: Int32
    public var egmUtilPct: Int32
    public var axisPosMdeg: Int32
    public var axisVelMdegS: Int32
    public var motorsOnBit: Int32
    public init(ctrlModeCode: Int32, egmUtilPct: Int32, axisPosMdeg: Int32, axisVelMdegS: Int32, motorsOnBit: Int32) {
        self.ctrlModeCode = ctrlModeCode
        self.egmUtilPct = egmUtilPct
        self.axisPosMdeg = axisPosMdeg
        self.axisVelMdegS = axisVelMdegS
        self.motorsOnBit = motorsOnBit
    }
    public static func sample() -> AbbEgmControllerTelemetry {
        return AbbEgmControllerTelemetry(ctrlModeCode: 1, egmUtilPct: 73, axisPosMdeg: 44950, axisVelMdegS: 12000, motorsOnBit: 1)
    }
    public func validate() -> Bool {
        if ctrlModeCode < 0 || ctrlModeCode > 4 { return false }
        if egmUtilPct < 0 || egmUtilPct > 100 { return false }
        if axisPosMdeg < -180000 || axisPosMdeg > 180000 { return false }
        if axisVelMdegS < -120000 || axisVelMdegS > 120000 { return false }
        if motorsOnBit < 0 || motorsOnBit > 1 { return false }
        return true
    }
}

@_extern(c, "wros_plat_abb_rws_state_machine_client_set_auto_motors_and_rapid")
private func raw_wros_plat_abb_rws_state_machine_client_set_auto_motors_and_rapid(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct AbbRwsStateMachineClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func setAutoMotorsAndRapid(_ cmd: AbbRwsStateCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.opModeCode, cmd.motorsState, cmd.rapidExecFlag, cmd.smAddinState, cmd.mechUnitIdx)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_abb_rws_state_machine_client_set_auto_motors_and_rapid(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func setAutoMotorsAndRapid(_ cmd: AbbRwsStateCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return setAutoMotorsAndRapid(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_abb_egm_guidance_client_send_egm_joint_reference")
private func raw_wros_plat_abb_egm_guidance_client_send_egm_joint_reference(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct AbbEgmGuidanceClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func sendEgmJointReference(_ cmd: AbbEgmJointCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.egmChannelIdx, cmd.axisIndex, cmd.jointTargetMdeg, cmd.speedRefMdegS, cmd.condMinMs)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_abb_egm_guidance_client_send_egm_joint_reference(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func sendEgmJointReference(_ cmd: AbbEgmJointCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return sendEgmJointReference(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_abb_rapid_io_client_write_signal_and_symbol")
private func raw_wros_plat_abb_rapid_io_client_write_signal_and_symbol(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct AbbRapidIoClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func writeSignalAndSymbol(_ cmd: AbbRapidIoCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.signalPortIdx, cmd.digitalOutVal, cmd.analogMvOut, cmd.rapidTaskIdx, cmd.symbolTagId)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_abb_rapid_io_client_write_signal_and_symbol(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func writeSignalAndSymbol(_ cmd: AbbRapidIoCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return writeSignalAndSymbol(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_abb_controller_monitor_client_monitor_controller_state")
private func raw_wros_plat_abb_controller_monitor_client_monitor_controller_state(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct AbbControllerMonitorClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func monitorControllerState(_ cmd: AbbEgmControllerTelemetry, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.ctrlModeCode, cmd.egmUtilPct, cmd.axisPosMdeg, cmd.axisVelMdegS, cmd.motorsOnBit)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_abb_controller_monitor_client_monitor_controller_state(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func monitorControllerState(_ cmd: AbbEgmControllerTelemetry, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return monitorControllerState(cmd, dst: dst, written: &wr)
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
