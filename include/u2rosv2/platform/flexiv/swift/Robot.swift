// Complete flexiv RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Swift bindings.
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

public let wrosExtensionModule: StaticString = "uwvm_ros_v2.platform_extension.flexiv.v1"
public let wrosDefaultVersion: UInt32 = 131328
public let wrosDefaultProfileId: UInt32 = 4005340290
public let wrosProfileCount: UInt32 = 38
public let wrosWireTypeCount: UInt32 = 80
public let wrosOfficialRecordCount: UInt32 = 80
public let wrosOfficialConstantCount: UInt32 = 34
public let wrosRouteCount: UInt32 = 4915
public let wrosFeedbackRouteCount: UInt32 = 977
public let wrosCommandRouteCount: UInt32 = 3938
public let wrosRtOpCount: UInt32 = 0
public let wrosNativeMethodCount: UInt32 = 55
public let WROS_PROFILE_FOXY_HEAD_0_9_0: UInt32 = 1266375369
public let WROS_PROFILE_FOXY_0_6_0: UInt32 = 1190304571
public let WROS_PROFILE_FOXY_0_6_1: UInt32 = 1173526952
public let WROS_PROFILE_FOXY_0_7_0: UInt32 = 1612016852
public let WROS_PROFILE_FOXY_0_8_0: UInt32 = 3464912213
public let WROS_PROFILE_FOXY_0_9_0: UInt32 = 3886624494
public let WROS_PROFILE_HUMBLE_V1_HEAD_1_9_4: UInt32 = 1920793017
public let WROS_PROFILE_HUMBLE_0_10_0: UInt32 = 2516920271
public let WROS_PROFILE_HUMBLE_0_8_0: UInt32 = 1324895238
public let WROS_PROFILE_HUMBLE_0_9_1: UInt32 = 3570721210
public let WROS_PROFILE_HUMBLE_1_4_0: UInt32 = 1633839325
public let WROS_PROFILE_HUMBLE_1_5_0: UInt32 = 1508325206
public let WROS_PROFILE_HUMBLE_1_5_1: UInt32 = 1525102825
public let WROS_PROFILE_HUMBLE_1_6_0: UInt32 = 3066256519
public let WROS_PROFILE_HUMBLE_1_7_0: UInt32 = 2956307872
public let WROS_PROFILE_HUMBLE_1_8_0: UInt32 = 353748297
public let WROS_PROFILE_HUMBLE_1_9_0: UInt32 = 775460578
public let WROS_PROFILE_HUMBLE_1_9_1: UInt32 = 792238197
public let WROS_PROFILE_HUMBLE_1_9_3: UInt32 = 758682959
public let WROS_PROFILE_HUMBLE_1_9_4: UInt32 = 708350102
public let WROS_PROFILE_HUMBLE_2_0_0: UInt32 = 3154917560
public let WROS_PROFILE_HUMBLE_2_1_0: UInt32 = 585670047
public let WROS_PROFILE_JAZZY_V1_HEAD_1_9_4: UInt32 = 2661580080
public let WROS_PROFILE_JAZZY_1_8_0: UInt32 = 3577699592
public let WROS_PROFILE_JAZZY_1_9_0: UInt32 = 998109487
public let WROS_PROFILE_JAZZY_1_9_1: UInt32 = 981331868
public let WROS_PROFILE_JAZZY_1_9_3: UInt32 = 1014887106
public let WROS_PROFILE_JAZZY_1_9_4: UInt32 = 930999011
public let WROS_PROFILE_JAZZY_2_0_0: UInt32 = 1436092777
public let WROS_PROFILE_JAZZY_2_1_0: UInt32 = 4005340290
public let WROS_PROFILE_LYRICAL_V1_HEAD_1_9_4: UInt32 = 84290
public let WROS_PROFILE_LYRICAL_1_9_4: UInt32 = 373838385
public let WROS_PROFILE_MAIN_HEAD_0_10_0: UInt32 = 284276998
public let WROS_PROFILE_NOETIC_0_10_0: UInt32 = 3574946932
public let WROS_PROFILE_NOETIC_0_6_1: UInt32 = 1762553342
public let WROS_PROFILE_NOETIC_0_7_0: UInt32 = 53611178
public let WROS_PROFILE_NOETIC_0_8_0: UInt32 = 2634148287
public let WROS_PROFILE_NOETIC_0_9_0: UInt32 = 3055860568
public let WROS_WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS: UInt32 = 120001644
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT: UInt32 = 190631043
public let WROS_WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_SENDGOAL_RESPONSE: UInt32 = 197772519
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE: UInt32 = 233314272
public let WROS_WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_FEEDBACKMESSAGE: UInt32 = 278190254
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: UInt32 = 330273489
public let WROS_WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND: UInt32 = 386927652
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED: UInt32 = 400168000
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL: UInt32 = 406361709
public let WROS_WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE: UInt32 = 444847766
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE: UInt32 = 504552599
public let WROS_WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GETRESULT_REQUEST: UInt32 = 584285883
public let WROS_WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_SENDGOAL_REQUEST: UInt32 = 619031929
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE: UInt32 = 674125851
public let WROS_WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE: UInt32 = 856739846
public let WROS_WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_RESULT: UInt32 = 946705105
public let WROS_WIRE_TYPE_FLEXIV_RDK_SRV_INVOKE_REQUEST: UInt32 = 953873090
public let WROS_WIRE_TYPE_FLEXIV_RDK_MSG_JOINTTORQUECOMMAND: UInt32 = 962767339
public let WROS_WIRE_TYPE_STD_MSGS_MSG_HEADER: UInt32 = 1051438685
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST: UInt32 = 1082430533
public let WROS_WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE: UInt32 = 1127843338
public let WROS_WIRE_TYPE_FLEXIV_RDK_MSG_ROBOTSTATE: UInt32 = 1358283133
public let WROS_WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE: UInt32 = 1385888647
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE: UInt32 = 1403995258
public let WROS_WIRE_TYPE_FLEXIV_MSGS_MSG_ROBOTSTATES: UInt32 = 1457557399
public let WROS_WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY: UInt32 = 1468727807
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT: UInt32 = 1571244019
public let WROS_WIRE_TYPE_FLEXIV_RDK_MSG_CARTESIANCOMMAND: UInt32 = 1733319775
public let WROS_WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GETRESULT_RESPONSE: UInt32 = 1788634425
public let WROS_WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GETRESULT_REQUEST: UInt32 = 1797818901
public let WROS_WIRE_TYPE_FLEXIV_RDK_MSG_JOINTPOSITIONCOMMANDS: UInt32 = 1860562381
public let WROS_WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_RESULT: UInt32 = 1896446479
public let WROS_WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT: UInt32 = 2062206021
public let WROS_WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION: UInt32 = 2076999440
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST: UInt32 = 2078656193
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT: UInt32 = 2159287147
public let WROS_WIRE_TYPE_FLEXIV_RDK_MSG_ROBOTSTATES: UInt32 = 2162092298
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST: UInt32 = 2164356777
public let WROS_WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY: UInt32 = 2170580265
public let WROS_WIRE_TYPE_FLEXIV_MSGS_MSG_MODE: UInt32 = 2190926896
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH: UInt32 = 2294980202
public let WROS_WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_FEEDBACKMESSAGE: UInt32 = 2338475580
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK: UInt32 = 2443909577
public let WROS_WIRE_TYPE_FLEXIV_RDK_MSG_JOINTPOSITIONCOMMAND: UInt32 = 2454548332
public let WROS_WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST: UInt32 = 2478991880
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST: UInt32 = 2481692989
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE: UInt32 = 2612483939
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL: UInt32 = 2709551861
public let WROS_WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GETRESULT_RESPONSE: UInt32 = 2710083051
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST: UInt32 = 2728878210
public let WROS_WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: UInt32 = 2749373673
public let WROS_WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_SENDGOAL_RESPONSE: UInt32 = 2792403301
public let WROS_WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE: UInt32 = 2793640100
public let WROS_WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GOAL: UInt32 = 2814043129
public let WROS_WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE: UInt32 = 2818941008
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED: UInt32 = 2848275800
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED: UInt32 = 2868157576
public let WROS_WIRE_TYPE_STD_MSGS_MSG_BOOL: UInt32 = 2889004680
public let WROS_WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_FEEDBACK: UInt32 = 2896592893
public let WROS_WIRE_TYPE_FLEXIV_MSGS_MSG_JOINTPOSVEL: UInt32 = 2917857312
public let WROS_WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST: UInt32 = 2975255862
public let WROS_WIRE_TYPE_FLEXIV_MSGS_MSG_DIGITAL: UInt32 = 3018271517
public let WROS_WIRE_TYPE_FLEXIV_RDK_SRV_INVOKE_RESPONSE: UInt32 = 3423280686
public let WROS_WIRE_TYPE_FLEXIV_RDK_MSG_CARTESIANCOMMANDS: UInt32 = 3481344324
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE: UInt32 = 3490289368
public let WROS_WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GOAL: UInt32 = 3495628699
public let WROS_WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE: UInt32 = 3505427558
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: UInt32 = 3542516987
public let WROS_WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO: UInt32 = 3610239674
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM: UInt32 = 3634546013
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE: UInt32 = 3637406015
public let WROS_WIRE_TYPE_FLEXIV_MSGS_MSG_GPIOSTATES: UInt32 = 3644633318
public let WROS_WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY: UInt32 = 3690838273
public let WROS_WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT: UInt32 = 3732943991
public let WROS_WIRE_TYPE_FLEXIV_RDK_MSG_JOINTTORQUECOMMANDS: UInt32 = 3998284360
public let WROS_WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID: UInt32 = 4013926049
public let WROS_WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_FEEDBACK: UInt32 = 4103074159
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK: UInt32 = 4103457345
public let WROS_WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_SENDGOAL_REQUEST: UInt32 = 4120596831
public let WROS_WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST: UInt32 = 4123542794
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
public let WROS_CONST_FLEXIV_MSGS_MSG_MODE_MODE_IDLE: Int32 = 0
public let WROS_CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_CARTESIAN_MOTION_FORCE: Int32 = 9
public let WROS_CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_JOINT_IMPEDANCE: Int32 = 3
public let WROS_CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_JOINT_POSITION: Int32 = 5
public let WROS_CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_PLAN_EXECUTION: Int32 = 6
public let WROS_CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_PRIMITIVE_EXECUTION: Int32 = 7
public let WROS_CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_SUPER_PRIMITIVE: Int32 = 10
public let WROS_CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_CARTESIAN_MOTION_FORCE: Int32 = 8
public let WROS_CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_IMPEDANCE: Int32 = 2
public let WROS_CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_POSITION: Int32 = 4
public let WROS_CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_TORQUE: Int32 = 1
public let WROS_CONST_FLEXIV_MSGS_MSG_MODE_MODE_UNKNOWN: Int32 = -1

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
public let wrosFirstNativeMethod: StaticString = "Gripper.getGripperStates"
public let FLEXIV_MODE_IDLE: Int32 = 0
public let FLEXIV_MODE_RT_JOINT_POSITION: Int32 = 1
public let FLEXIV_MODE_RT_JOINT_TORQUE: Int32 = 2
public let FLEXIV_MODE_NRT_CARTESIAN: Int32 = 4
public let FLEXIV_MODE_NRT_PLAN_EXEC: Int32 = 5
public let FLEXIV_GRIPPER_MOVE: Int32 = 1
public let FLEXIV_GRIPPER_GRASP: Int32 = 2
public let FLEXIV_FAULT_NONE: Int32 = 0

@frozen public struct FlexivOperationalModeCmd {
    public static let magic: Int32 = 1464994817
    public var rdkModeCode: Int32
    public var enableDriveBit: Int32
    public var clearFaultBit: Int32
    public var planIndexId: Int32
    public var watchdogMs: Int32
    public init(rdkModeCode: Int32, enableDriveBit: Int32, clearFaultBit: Int32, planIndexId: Int32, watchdogMs: Int32) {
        self.rdkModeCode = rdkModeCode
        self.enableDriveBit = enableDriveBit
        self.clearFaultBit = clearFaultBit
        self.planIndexId = planIndexId
        self.watchdogMs = watchdogMs
    }
    public static func sample() -> FlexivOperationalModeCmd {
        return FlexivOperationalModeCmd(rdkModeCode: 2, enableDriveBit: 1, clearFaultBit: 1, planIndexId: 0, watchdogMs: 100)
    }
    public func validate() -> Bool {
        if rdkModeCode < 0 || rdkModeCode > 7 { return false }
        if enableDriveBit < 0 || enableDriveBit > 1 { return false }
        if clearFaultBit < 0 || clearFaultBit > 1 { return false }
        if planIndexId < 0 || planIndexId > 255 { return false }
        if watchdogMs < 1 || watchdogMs > 2000 { return false }
        return true
    }
}

@frozen public struct FlexivRtJointTorqueCmd {
    public static let magic: Int32 = 1464994818
    public var controlModeCode: Int32
    public var axisIndex: Int32
    public var posQMrad: Int32
    public var torqueMnm: Int32
    public var maxVelMradS: Int32
    public init(controlModeCode: Int32, axisIndex: Int32, posQMrad: Int32, torqueMnm: Int32, maxVelMradS: Int32) {
        self.controlModeCode = controlModeCode
        self.axisIndex = axisIndex
        self.posQMrad = posQMrad
        self.torqueMnm = torqueMnm
        self.maxVelMradS = maxVelMradS
    }
    public static func sample() -> FlexivRtJointTorqueCmd {
        return FlexivRtJointTorqueCmd(controlModeCode: 2, axisIndex: 3, posQMrad: 400, torqueMnm: 6500, maxVelMradS: 1500)
    }
    public func validate() -> Bool {
        if controlModeCode < 1 || controlModeCode > 3 { return false }
        if axisIndex < 0 || axisIndex > 6 { return false }
        if posQMrad < -3142 || posQMrad > 3142 { return false }
        if torqueMnm < -120000 || torqueMnm > 120000 { return false }
        if maxVelMradS < 50 || maxVelMradS > 4000 { return false }
        return true
    }
}

@frozen public struct FlexivCartesianImpedanceCmd {
    public static let magic: Int32 = 1464994819
    public var gripperOpCode: Int32
    public var widthUm: Int32
    public var forceLimitMn: Int32
    public var transStiffNM: Int32
    public var doPortMask: Int32
    public init(gripperOpCode: Int32, widthUm: Int32, forceLimitMn: Int32, transStiffNM: Int32, doPortMask: Int32) {
        self.gripperOpCode = gripperOpCode
        self.widthUm = widthUm
        self.forceLimitMn = forceLimitMn
        self.transStiffNM = transStiffNM
        self.doPortMask = doPortMask
    }
    public static func sample() -> FlexivCartesianImpedanceCmd {
        return FlexivCartesianImpedanceCmd(gripperOpCode: 2, widthUm: 42000, forceLimitMn: 25000, transStiffNM: 2500, doPortMask: 1)
    }
    public func validate() -> Bool {
        if gripperOpCode < 0 || gripperOpCode > 3 { return false }
        if widthUm < 0 || widthUm > 100000 { return false }
        if forceLimitMn < 1000 || forceLimitMn > 60000 { return false }
        if transStiffNM < 100 || transStiffNM > 10000 { return false }
        if doPortMask < 0 || doPortMask > 65535 { return false }
        return true
    }
}

@frozen public struct FlexivRobotStatesTelemetry {
    public static let magic: Int32 = 1464994820
    public var rdkModeCode: Int32
    public var faultStateBit: Int32
    public var jointQMrad: Int32
    public var extForceMn: Int32
    public var digitalInMask: Int32
    public init(rdkModeCode: Int32, faultStateBit: Int32, jointQMrad: Int32, extForceMn: Int32, digitalInMask: Int32) {
        self.rdkModeCode = rdkModeCode
        self.faultStateBit = faultStateBit
        self.jointQMrad = jointQMrad
        self.extForceMn = extForceMn
        self.digitalInMask = digitalInMask
    }
    public static func sample() -> FlexivRobotStatesTelemetry {
        return FlexivRobotStatesTelemetry(rdkModeCode: 2, faultStateBit: 0, jointQMrad: 398, extForceMn: 1250, digitalInMask: 5)
    }
    public func validate() -> Bool {
        if rdkModeCode < 0 || rdkModeCode > 7 { return false }
        if faultStateBit < 0 || faultStateBit > 1 { return false }
        if jointQMrad < -3142 || jointQMrad > 3142 { return false }
        if extForceMn < -200000 || extForceMn > 200000 { return false }
        if digitalInMask < 0 || digitalInMask > 65535 { return false }
        return true
    }
}

@_extern(c, "wros_plat_flexiv_mode_lifecycle_client_enable_and_set_rdk_mode")
private func raw_wros_plat_flexiv_mode_lifecycle_client_enable_and_set_rdk_mode(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct FlexivModeLifecycleClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func enableAndSetRdkMode(_ cmd: FlexivOperationalModeCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.rdkModeCode, cmd.enableDriveBit, cmd.clearFaultBit, cmd.planIndexId, cmd.watchdogMs)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_flexiv_mode_lifecycle_client_enable_and_set_rdk_mode(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func enableAndSetRdkMode(_ cmd: FlexivOperationalModeCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return enableAndSetRdkMode(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_flexiv_rt_torque_motion_client_stream_joint_torque_command")
private func raw_wros_plat_flexiv_rt_torque_motion_client_stream_joint_torque_command(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct FlexivRtTorqueMotionClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func streamJointTorqueCommand(_ cmd: FlexivRtJointTorqueCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.controlModeCode, cmd.axisIndex, cmd.posQMrad, cmd.torqueMnm, cmd.maxVelMradS)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_flexiv_rt_torque_motion_client_stream_joint_torque_command(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func streamJointTorqueCommand(_ cmd: FlexivRtJointTorqueCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return streamJointTorqueCommand(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_flexiv_cartesian_gripper_client_set_cartesian_stiffness_and_gripper")
private func raw_wros_plat_flexiv_cartesian_gripper_client_set_cartesian_stiffness_and_gripper(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct FlexivCartesianGripperClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func setCartesianStiffnessAndGripper(_ cmd: FlexivCartesianImpedanceCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.gripperOpCode, cmd.widthUm, cmd.forceLimitMn, cmd.transStiffNM, cmd.doPortMask)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_flexiv_cartesian_gripper_client_set_cartesian_stiffness_and_gripper(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func setCartesianStiffnessAndGripper(_ cmd: FlexivCartesianImpedanceCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return setCartesianStiffnessAndGripper(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_flexiv_robot_states_client_decode_robot_states_and_digital_io")
private func raw_wros_plat_flexiv_robot_states_client_decode_robot_states_and_digital_io(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct FlexivRobotStatesClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func decodeRobotStatesAndDigitalIo(_ cmd: FlexivRobotStatesTelemetry, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.rdkModeCode, cmd.faultStateBit, cmd.jointQMrad, cmd.extForceMn, cmd.digitalInMask)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_flexiv_robot_states_client_decode_robot_states_and_digital_io(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func decodeRobotStatesAndDigitalIo(_ cmd: FlexivRobotStatesTelemetry, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return decodeRobotStatesAndDigitalIo(cmd, dst: dst, written: &wr)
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
