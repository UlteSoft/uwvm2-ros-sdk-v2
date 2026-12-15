// Complete kinova RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Swift bindings.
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

public let wrosExtensionModule: StaticString = "uwvm_ros_v2.platform_extension.kinova.v1"
public let wrosDefaultVersion: UInt32 = 518
public let wrosDefaultProfileId: UInt32 = 1530776326
public let wrosProfileCount: UInt32 = 55
public let wrosWireTypeCount: UInt32 = 55
public let wrosOfficialRecordCount: UInt32 = 55
public let wrosOfficialConstantCount: UInt32 = 22
public let wrosRouteCount: UInt32 = 11489
public let wrosFeedbackRouteCount: UInt32 = 1921
public let wrosCommandRouteCount: UInt32 = 9568
public let wrosRtOpCount: UInt32 = 0
public let wrosNativeMethodCount: UInt32 = 622
public let WROS_PROFILE_JACO_1_0_0_1_0_0: UInt32 = 996754363
public let WROS_PROFILE_JACO_1_0_1_1_0_1: UInt32 = 4252020531
public let WROS_PROFILE_JACO_INDIGO_0_0_1: UInt32 = 2517841796
public let WROS_PROFILE_JACO_JACO_0_0_1_0_0_1: UInt32 = 1537690239
public let WROS_PROFILE_JACO_KINETIC_0_0_1: UInt32 = 1110659435
public let WROS_PROFILE_JACO_MELODIC_0_0_1: UInt32 = 2070572997
public let WROS_PROFILE_JACO_NOETIC_0_0_1: UInt32 = 1004187800
public let WROS_PROFILE_JACO_V1_1_0_1_1_0: UInt32 = 2626538407
public let WROS_PROFILE_JACO_V1_1_1_1_1_1: UInt32 = 3778592903
public let WROS_PROFILE_JACO_V1_2_1_1_2_1: UInt32 = 237490063
public let WROS_PROFILE_KORTEX_2_0_0: UInt32 = 1316056010
public let WROS_PROFILE_KORTEX_2_1_0: UInt32 = 894343729
public let WROS_PROFILE_KORTEX_2_2_0: UInt32 = 2764038676
public let WROS_PROFILE_KORTEX_2_3_0: UInt32 = 2342326395
public let WROS_PROFILE_KORTEX_2_5_0: UInt32 = 161479101
public let WROS_PROFILE_KORTEX_2_6_0: UInt32 = 3631379712
public let WROS_PROFILE_KORTEX_2_7_0: UInt32 = 3762116711
public let WROS_PROFILE_KORTEX_2_8_0: UInt32 = 3618856002
public let WROS_PROFILE_KORTEX_3_2_0: UInt32 = 654712647
public let WROS_PROFILE_KORTEX_3_3_0: UInt32 = 544764000
public let WROS_PROFILE_KORTEX_3_4_0: UInt32 = 4250127377
public let WROS_PROFILE_LINK6_HUMBLE_1_0_0: UInt32 = 1324670092
public let WROS_PROFILE_LINK6_JAZZY_1_0_0: UInt32 = 1330559455
public let WROS_PROFILE_MOVO_KINETIC_1_0_0: UInt32 = 1002977135
public let WROS_PROFILE_MOVO_MASTER_1_0_0: UInt32 = 551253184
public let WROS_PROFILE_MOVO_V1_0_0_1_0_0: UInt32 = 395688067
public let WROS_PROFILE_MOVO_V1_1_0_1_1_0: UInt32 = 1701847651
public let WROS_PROFILE_ROS1_1_1_4_1_1_4: UInt32 = 2728073951
public let WROS_PROFILE_ROS1_KINETIC_2_2_2: UInt32 = 233354514
public let WROS_PROFILE_ROS1_MELODIC_2_2_2: UInt32 = 3908212288
public let WROS_PROFILE_ROS1_NOETIC_2_2_2: UInt32 = 1737363909
public let WROS_PROFILE_ROS1_V1_1_6_1_1_6: UInt32 = 1224086875
public let WROS_PROFILE_ROS1_V2_0_0_2_0_0: UInt32 = 2412909835
public let WROS_PROFILE_ROS1_V2_1_0_2_1_0: UInt32 = 3121615379
public let WROS_PROFILE_ROS1_V2_1_1_2_1_1: UInt32 = 1120935907
public let WROS_PROFILE_ROS1_V2_2_0_2_2_0: UInt32 = 523281883
public let WROS_PROFILE_ROS1_V2_2_1_2_2_1: UInt32 = 1445346019
public let WROS_PROFILE_ROS1_V2_2_2_2_2_2: UInt32 = 3150080011
public let WROS_PROFILE_ROS1_V2_3_0_2_3_0: UInt32 = 3458421539
public let WROS_PROFILE_ROS1_V2_5_2_2_5_2: UInt32 = 3913900867
public let WROS_PROFILE_ROS2_0_1_0_0_1_0: UInt32 = 1953192282
public let WROS_PROFILE_ROS2_0_2_0_0_2_0: UInt32 = 2493831218
public let WROS_PROFILE_ROS2_0_2_1_0_2_1: UInt32 = 532909482
public let WROS_PROFILE_ROS2_0_2_2_0_2_2: UInt32 = 1078484162
public let WROS_PROFILE_ROS2_0_2_3_0_2_3: UInt32 = 3236675610
public let WROS_PROFILE_ROS2_0_2_4_0_2_4: UInt32 = 3299391026
public let WROS_PROFILE_ROS2_0_2_5_0_2_5: UInt32 = 462246282
public let WROS_PROFILE_ROS2_0_2_6_0_2_6: UInt32 = 1379672706
public let WROS_PROFILE_ROS2_04_24_2023_FREEZE_0_1_0: UInt32 = 957899054
public let WROS_PROFILE_ROS2_HUMBLE_0_2_3: UInt32 = 3128152166
public let WROS_PROFILE_ROS2_JAZZY_0_2_6: UInt32 = 1530776326
public let WROS_PROFILE_ROS2_MAIN_0_2_5: UInt32 = 826630046
public let WROS_PROFILE_VISION1_1_1_4_1_1_4: UInt32 = 3432281237
public let WROS_PROFILE_VISION1_MASTER_1_0_0: UInt32 = 2160365658
public let WROS_PROFILE_VISION2_ROS2_1_0_0: UInt32 = 1004327165
public let WROS_WIRE_TYPE_EXAMPLE_INTERFACES_MSG_BOOL: UInt32 = 73513993
public let WROS_WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS: UInt32 = 120001644
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT: UInt32 = 190631043
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE: UInt32 = 233314272
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: UInt32 = 330273489
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_SENDGOAL_REQUEST: UInt32 = 384301588
public let WROS_WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND: UInt32 = 386927652
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL: UInt32 = 406361709
public let WROS_WIRE_TYPE_STD_MSGS_MSG_FLOAT64: UInt32 = 429464344
public let WROS_WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE: UInt32 = 444847766
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE: UInt32 = 504552599
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE: UInt32 = 674125851
public let WROS_WIRE_TYPE_EXAMPLE_INTERFACES_SRV_TRIGGER_RESPONSE: UInt32 = 676667939
public let WROS_WIRE_TYPE_EXAMPLE_INTERFACES_SRV_TRIGGER_REQUEST: UInt32 = 828386813
public let WROS_WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE: UInt32 = 856739846
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_GETRESULT_RESPONSE: UInt32 = 966192562
public let WROS_WIRE_TYPE_STD_MSGS_MSG_HEADER: UInt32 = 1051438685
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST: UInt32 = 1082430533
public let WROS_WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE: UInt32 = 1127843338
public let WROS_WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY: UInt32 = 1303890382
public let WROS_WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE: UInt32 = 1385888647
public let WROS_WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY: UInt32 = 1468727807
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_RESULT: UInt32 = 1954551322
public let WROS_WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION: UInt32 = 2007778622
public let WROS_WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT: UInt32 = 2062206021
public let WROS_WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION: UInt32 = 2076999440
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST: UInt32 = 2078656193
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT: UInt32 = 2159287147
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST: UInt32 = 2164356777
public let WROS_WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY: UInt32 = 2170580265
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK: UInt32 = 2443909577
public let WROS_WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST: UInt32 = 2478991880
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST: UInt32 = 2481692989
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE: UInt32 = 2612483939
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL: UInt32 = 2709551861
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST: UInt32 = 2728878210
public let WROS_WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: UInt32 = 2749373673
public let WROS_WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE: UInt32 = 2793640100
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_GETRESULT_REQUEST: UInt32 = 2795060334
public let WROS_WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE: UInt32 = 2818941008
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_GOAL: UInt32 = 2875813468
public let WROS_WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST: UInt32 = 2975255862
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_FEEDBACKMESSAGE: UInt32 = 2989102479
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_FEEDBACK: UInt32 = 3026667480
public let WROS_WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT: UInt32 = 3073711352
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE: UInt32 = 3490289368
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: UInt32 = 3542516987
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_SENDGOAL_RESPONSE: UInt32 = 3604609272
public let WROS_WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO: UInt32 = 3610239674
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM: UInt32 = 3634546013
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE: UInt32 = 3637406015
public let WROS_WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY: UInt32 = 3690838273
public let WROS_WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT: UInt32 = 3732943991
public let WROS_WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID: UInt32 = 4013926049
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK: UInt32 = 4103457345
public let WROS_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED: Int32 = 6
public let WROS_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED: Int32 = 1
public let WROS_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED: Int32 = 5
public let WROS_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING: Int32 = 3
public let WROS_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING: Int32 = 2
public let WROS_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED: Int32 = 4
public let WROS_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN: Int32 = 0
public let WROS_CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED: Int32 = 3
public let WROS_CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE: Int32 = 0
public let WROS_CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED: Int32 = 1
public let WROS_CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID: Int32 = 2
public let WROS_CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED: Int32 = -5
public let WROS_CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL: Int32 = -1
public let WROS_CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS: Int32 = -2
public let WROS_CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP: Int32 = -3
public let WROS_CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED: Int32 = -4
public let WROS_CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL: Int32 = 0
public let WROS_CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION: Int32 = 5
public let WROS_CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION: Int32 = 4
public let WROS_CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS: Int32 = 1
public let WROS_CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS: Int32 = 2
public let WROS_CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS: Int32 = 3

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
public let wrosDomainControlHz: UInt32 = 1000
public let wrosMujocoSubmitBytes: Int = 288
public let wrosMujocoResultBytes: Int = 40
public let wrosMujocoStatusOutOfRange: UInt64 = 13
public let wrosMujocoNq: Int32 = 7
public let wrosMujocoNv: Int32 = 7
public let wrosMujocoNu: Int32 = 7
public let wrosMujocoDirectSteps: Int32 = 128
public let wrosFirstNativeMethod: StaticString = "ethcomm.Ethernet_Communication_BroadcastSendPacket"
public let KORTEX_SERVO_SINGLE_LEVEL: Int32 = 2
public let KORTEX_SERVO_LOW_LEVEL: Int32 = 3
public let KORTEX_ARM_READY: Int32 = 3
public let KORTEX_FAULT_CLEAR: Int32 = 1
public let KORTEX_CTRL_POSITION: Int32 = 1
public let KORTEX_CTRL_TORQUE: Int32 = 3
public let KORTEX_GRIPPER_POSITION: Int32 = 3
public let KORTEX_TOOL_TWIST: Int32 = 2

@frozen public struct KortexServoingModeCmd {
    public static let magic: Int32 = 1464995841
    public var servoingModeCode: Int32
    public var ctrlModeCode: Int32
    public var clearFaultsBit: Int32
    public var brakeEngageBit: Int32
    public var sessionId: Int32
    public init(servoingModeCode: Int32, ctrlModeCode: Int32, clearFaultsBit: Int32, brakeEngageBit: Int32, sessionId: Int32) {
        self.servoingModeCode = servoingModeCode
        self.ctrlModeCode = ctrlModeCode
        self.clearFaultsBit = clearFaultsBit
        self.brakeEngageBit = brakeEngageBit
        self.sessionId = sessionId
    }
    public static func sample() -> KortexServoingModeCmd {
        return KortexServoingModeCmd(servoingModeCode: 3, ctrlModeCode: 1, clearFaultsBit: 1, brakeEngageBit: 0, sessionId: 100)
    }
    public func validate() -> Bool {
        if servoingModeCode < 0 || servoingModeCode > 4 { return false }
        if ctrlModeCode < 0 || ctrlModeCode > 4 { return false }
        if clearFaultsBit < 0 || clearFaultsBit > 1 { return false }
        if brakeEngageBit < 0 || brakeEngageBit > 1 { return false }
        if sessionId < 1 || sessionId > 99999 { return false }
        return true
    }
}

@frozen public struct KortexCyclicActuatorCmd {
    public static let magic: Int32 = 1464995842
    public var actuatorIdx: Int32
    public var cmdFlags: Int32
    public var positionMdeg: Int32
    public var velocityMdegS: Int32
    public var torqueMnm: Int32
    public init(actuatorIdx: Int32, cmdFlags: Int32, positionMdeg: Int32, velocityMdegS: Int32, torqueMnm: Int32) {
        self.actuatorIdx = actuatorIdx
        self.cmdFlags = cmdFlags
        self.positionMdeg = positionMdeg
        self.velocityMdegS = velocityMdegS
        self.torqueMnm = torqueMnm
    }
    public static func sample() -> KortexCyclicActuatorCmd {
        return KortexCyclicActuatorCmd(actuatorIdx: 2, cmdFlags: 1, positionMdeg: 90000, velocityMdegS: 12000, torqueMnm: 4200)
    }
    public func validate() -> Bool {
        if actuatorIdx < 0 || actuatorIdx > 6 { return false }
        if cmdFlags < 0 || cmdFlags > 15 { return false }
        if positionMdeg < 0 || positionMdeg > 360000 { return false }
        if velocityMdegS < -80000 || velocityMdegS > 80000 { return false }
        if torqueMnm < -50000 || torqueMnm > 50000 { return false }
        return true
    }
}

@frozen public struct KortexGripperFingerCmd {
    public static let magic: Int32 = 1464995843
    public var gripperModeCode: Int32
    public var fingerId: Int32
    public var positionPermille: Int32
    public var speedPermille: Int32
    public var forcePermille: Int32
    public init(gripperModeCode: Int32, fingerId: Int32, positionPermille: Int32, speedPermille: Int32, forcePermille: Int32) {
        self.gripperModeCode = gripperModeCode
        self.fingerId = fingerId
        self.positionPermille = positionPermille
        self.speedPermille = speedPermille
        self.forcePermille = forcePermille
    }
    public static func sample() -> KortexGripperFingerCmd {
        return KortexGripperFingerCmd(gripperModeCode: 3, fingerId: 0, positionPermille: 480, speedPermille: 500, forcePermille: 350)
    }
    public func validate() -> Bool {
        if gripperModeCode < 1 || gripperModeCode > 3 { return false }
        if fingerId < 0 || fingerId > 1 { return false }
        if positionPermille < 0 || positionPermille > 1000 { return false }
        if speedPermille < 0 || speedPermille > 1000 { return false }
        if forcePermille < 0 || forcePermille > 1000 { return false }
        return true
    }
}

@frozen public struct KortexCyclicTelemetry {
    public static let magic: Int32 = 1464995844
    public var armStateCode: Int32
    public var busVoltageMv: Int32
    public var actuatorPosMdeg: Int32
    public var motorCurrentMa: Int32
    public var faultBankA: Int32
    public init(armStateCode: Int32, busVoltageMv: Int32, actuatorPosMdeg: Int32, motorCurrentMa: Int32, faultBankA: Int32) {
        self.armStateCode = armStateCode
        self.busVoltageMv = busVoltageMv
        self.actuatorPosMdeg = actuatorPosMdeg
        self.motorCurrentMa = motorCurrentMa
        self.faultBankA = faultBankA
    }
    public static func sample() -> KortexCyclicTelemetry {
        return KortexCyclicTelemetry(armStateCode: 3, busVoltageMv: 24100, actuatorPosMdeg: 89980, motorCurrentMa: 1450, faultBankA: 0)
    }
    public func validate() -> Bool {
        if armStateCode < 0 || armStateCode > 8 { return false }
        if busVoltageMv < 18000 || busVoltageMv > 29000 { return false }
        if actuatorPosMdeg < 0 || actuatorPosMdeg > 360000 { return false }
        if motorCurrentMa < -10000 || motorCurrentMa > 10000 { return false }
        if faultBankA < 0 || faultBankA > 65535 { return false }
        return true
    }
}

@_extern(c, "wros_plat_kortex_base_config_client_configure_servoing_and_faults")
private func raw_wros_plat_kortex_base_config_client_configure_servoing_and_faults(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct KortexBaseConfigClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func configureServoingAndFaults(_ cmd: KortexServoingModeCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.servoingModeCode, cmd.ctrlModeCode, cmd.clearFaultsBit, cmd.brakeEngageBit, cmd.sessionId)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_kortex_base_config_client_configure_servoing_and_faults(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func configureServoingAndFaults(_ cmd: KortexServoingModeCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return configureServoingAndFaults(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_kortex_base_cyclic_client_refresh_cyclic_actuator_cmd")
private func raw_wros_plat_kortex_base_cyclic_client_refresh_cyclic_actuator_cmd(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct KortexBaseCyclicClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func refreshCyclicActuatorCmd(_ cmd: KortexCyclicActuatorCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.actuatorIdx, cmd.cmdFlags, cmd.positionMdeg, cmd.velocityMdegS, cmd.torqueMnm)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_kortex_base_cyclic_client_refresh_cyclic_actuator_cmd(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func refreshCyclicActuatorCmd(_ cmd: KortexCyclicActuatorCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return refreshCyclicActuatorCmd(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_kortex_gripper_client_send_gripper_command")
private func raw_wros_plat_kortex_gripper_client_send_gripper_command(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct KortexGripperClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func sendGripperCommand(_ cmd: KortexGripperFingerCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.gripperModeCode, cmd.fingerId, cmd.positionPermille, cmd.speedPermille, cmd.forcePermille)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_kortex_gripper_client_send_gripper_command(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func sendGripperCommand(_ cmd: KortexGripperFingerCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return sendGripperCommand(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_kortex_feedback_telemetry_client_decode_actuator_cyclic_feedback")
private func raw_wros_plat_kortex_feedback_telemetry_client_decode_actuator_cyclic_feedback(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct KortexFeedbackTelemetryClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func decodeActuatorCyclicFeedback(_ cmd: KortexCyclicTelemetry, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.armStateCode, cmd.busVoltageMv, cmd.actuatorPosMdeg, cmd.motorCurrentMa, cmd.faultBankA)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_kortex_feedback_telemetry_client_decode_actuator_cyclic_feedback(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func decodeActuatorCyclicFeedback(_ cmd: KortexCyclicTelemetry, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return decodeActuatorCyclicFeedback(cmd, dst: dst, written: &wr)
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
