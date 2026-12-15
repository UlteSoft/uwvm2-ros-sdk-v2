module UwRosV2.PlatformRobot
open System
open System.Runtime.InteropServices

let extensionModule = "uwvm_ros_v2.platform_extension.flexiv.v1"
let defaultVersion = 131328u
let defaultProfileId = 4005340290u
let hasProfile = true
let hasRt = false
let bigEndianCdrFlag = 1UL <<< 32
let rmwBufferFlag = 1UL <<< 33
let profileCount = 38
let wireTypeCount = 80
let officialRecordCount = 80
let officialConstantCount = 34
let routeCount = 4915
let routeSampleCount = 16
let feedbackRouteCount = 977
let commandRouteCount = 3938
let rtOpCount = 0
let nativeMethodCount = 55
let PROFILE_FOXY_HEAD_0_9_0 = 1266375369u
let PROFILE_FOXY_0_6_0 = 1190304571u
let PROFILE_FOXY_0_6_1 = 1173526952u
let PROFILE_FOXY_0_7_0 = 1612016852u
let PROFILE_FOXY_0_8_0 = 3464912213u
let PROFILE_FOXY_0_9_0 = 3886624494u
let PROFILE_HUMBLE_V1_HEAD_1_9_4 = 1920793017u
let PROFILE_HUMBLE_0_10_0 = 2516920271u
let PROFILE_HUMBLE_0_8_0 = 1324895238u
let PROFILE_HUMBLE_0_9_1 = 3570721210u
let PROFILE_HUMBLE_1_4_0 = 1633839325u
let PROFILE_HUMBLE_1_5_0 = 1508325206u
let PROFILE_HUMBLE_1_5_1 = 1525102825u
let PROFILE_HUMBLE_1_6_0 = 3066256519u
let PROFILE_HUMBLE_1_7_0 = 2956307872u
let PROFILE_HUMBLE_1_8_0 = 353748297u
let PROFILE_HUMBLE_1_9_0 = 775460578u
let PROFILE_HUMBLE_1_9_1 = 792238197u
let PROFILE_HUMBLE_1_9_3 = 758682959u
let PROFILE_HUMBLE_1_9_4 = 708350102u
let PROFILE_HUMBLE_2_0_0 = 3154917560u
let PROFILE_HUMBLE_2_1_0 = 585670047u
let PROFILE_JAZZY_V1_HEAD_1_9_4 = 2661580080u
let PROFILE_JAZZY_1_8_0 = 3577699592u
let PROFILE_JAZZY_1_9_0 = 998109487u
let PROFILE_JAZZY_1_9_1 = 981331868u
let PROFILE_JAZZY_1_9_3 = 1014887106u
let PROFILE_JAZZY_1_9_4 = 930999011u
let PROFILE_JAZZY_2_0_0 = 1436092777u
let PROFILE_JAZZY_2_1_0 = 4005340290u
let PROFILE_LYRICAL_V1_HEAD_1_9_4 = 84290u
let PROFILE_LYRICAL_1_9_4 = 373838385u
let PROFILE_MAIN_HEAD_0_10_0 = 284276998u
let PROFILE_NOETIC_0_10_0 = 3574946932u
let PROFILE_NOETIC_0_6_1 = 1762553342u
let PROFILE_NOETIC_0_7_0 = 53611178u
let PROFILE_NOETIC_0_8_0 = 2634148287u
let PROFILE_NOETIC_0_9_0 = 3055860568u
let WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = 120001644u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = 190631043u
let WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_SENDGOAL_RESPONSE = 197772519u
let WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE = 233314272u
let WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_FEEDBACKMESSAGE = 278190254u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489u
let WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND = 386927652u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED = 400168000u
let WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL = 406361709u
let WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE = 444847766u
let WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE = 504552599u
let WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GETRESULT_REQUEST = 584285883u
let WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_SENDGOAL_REQUEST = 619031929u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = 674125851u
let WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = 856739846u
let WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_RESULT = 946705105u
let WIRE_TYPE_FLEXIV_RDK_SRV_INVOKE_REQUEST = 953873090u
let WIRE_TYPE_FLEXIV_RDK_MSG_JOINTTORQUECOMMAND = 962767339u
let WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = 1082430533u
let WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = 1127843338u
let WIRE_TYPE_FLEXIV_RDK_MSG_ROBOTSTATE = 1358283133u
let WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = 1385888647u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = 1403995258u
let WIRE_TYPE_FLEXIV_MSGS_MSG_ROBOTSTATES = 1457557399u
let WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = 1468727807u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = 1571244019u
let WIRE_TYPE_FLEXIV_RDK_MSG_CARTESIANCOMMAND = 1733319775u
let WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GETRESULT_RESPONSE = 1788634425u
let WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GETRESULT_REQUEST = 1797818901u
let WIRE_TYPE_FLEXIV_RDK_MSG_JOINTPOSITIONCOMMANDS = 1860562381u
let WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_RESULT = 1896446479u
let WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = 2062206021u
let WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = 2076999440u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = 2078656193u
let WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT = 2159287147u
let WIRE_TYPE_FLEXIV_RDK_MSG_ROBOTSTATES = 2162092298u
let WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST = 2164356777u
let WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = 2170580265u
let WIRE_TYPE_FLEXIV_MSGS_MSG_MODE = 2190926896u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH = 2294980202u
let WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_FEEDBACKMESSAGE = 2338475580u
let WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK = 2443909577u
let WIRE_TYPE_FLEXIV_RDK_MSG_JOINTPOSITIONCOMMAND = 2454548332u
let WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST = 2478991880u
let WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST = 2481692989u
let WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE = 2612483939u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = 2709551861u
let WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GETRESULT_RESPONSE = 2710083051u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210u
let WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673u
let WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_SENDGOAL_RESPONSE = 2792403301u
let WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE = 2793640100u
let WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GOAL = 2814043129u
let WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED = 2848275800u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED = 2868157576u
let WIRE_TYPE_STD_MSGS_MSG_BOOL = 2889004680u
let WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_FEEDBACK = 2896592893u
let WIRE_TYPE_FLEXIV_MSGS_MSG_JOINTPOSVEL = 2917857312u
let WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = 2975255862u
let WIRE_TYPE_FLEXIV_MSGS_MSG_DIGITAL = 3018271517u
let WIRE_TYPE_FLEXIV_RDK_SRV_INVOKE_RESPONSE = 3423280686u
let WIRE_TYPE_FLEXIV_RDK_MSG_CARTESIANCOMMANDS = 3481344324u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = 3490289368u
let WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GOAL = 3495628699u
let WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE = 3505427558u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987u
let WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = 3610239674u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = 3637406015u
let WIRE_TYPE_FLEXIV_MSGS_MSG_GPIOSTATES = 3644633318u
let WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = 3690838273u
let WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = 3732943991u
let WIRE_TYPE_FLEXIV_RDK_MSG_JOINTTORQUECOMMANDS = 3998284360u
let WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = 4013926049u
let WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_FEEDBACK = 4103074159u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = 4103457345u
let WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_SENDGOAL_REQUEST = 4120596831u
let WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST = 4123542794u
let CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED = 6
let CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED = 1
let CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED = 5
let CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING = 3
let CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING = 2
let CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED = 4
let CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN = 0
let CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED = 3
let CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE = 0
let CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED = 1
let CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID = 2
let CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED = -5
let CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL = -1
let CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS = -2
let CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP = -3
let CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED = -4
let CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL = 0
let CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION = 5
let CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION = 4
let CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS = 1
let CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS = 2
let CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS = 3
let CONST_FLEXIV_MSGS_MSG_MODE_MODE_IDLE = 0
let CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_CARTESIAN_MOTION_FORCE = 9
let CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_JOINT_IMPEDANCE = 3
let CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_JOINT_POSITION = 5
let CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_PLAN_EXECUTION = 6
let CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_PRIMITIVE_EXECUTION = 7
let CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_SUPER_PRIMITIVE = 10
let CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_CARTESIAN_MOTION_FORCE = 8
let CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_IMPEDANCE = 2
let CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_POSITION = 4
let CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_TORQUE = 1
let CONST_FLEXIV_MSGS_MSG_MODE_MODE_UNKNOWN = -1

let private officialRecordChunk (idx: int) : string =
    match idx with
    | 0 -> ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/action/GripperCommand_Feedback,control_msgs/action/GripperCommand_FeedbackMessage,control_msgs/action/GripperCommand_GetResult_Request,control_msgs/action/GripperCommand_GetResult_Response,control_msgs/action/GripperCommand_Goal,control_msgs/action/GripperCommand_Result,control_msgs/action/GripperCommand_SendGoal_Request,control_msgs/action/GripperCommand_SendGoal_Response,control_msgs/msg/GripperCommand,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,control_msgs/msg/JointTrajectoryControllerState,control_msgs/srv/QueryTrajectoryState_Request,control_msgs/srv/QueryTrajectoryState_Response,flexiv_msgs/action/Grasp_Feedback,flexiv_msgs/action/Grasp_FeedbackMessage,flexiv_msgs/action/Grasp_GetResult_Request,flexiv_msgs/action/Grasp_GetResult_Response,flexiv_msgs/action/Grasp_Goal,flexiv_msgs/action/Grasp_Result,flexiv_msgs/action/Grasp_SendGoal_Request,flexiv_msgs/action/Grasp_SendGoal_Response,flexiv_msgs/action/Move_Feedback,flexiv_msgs/action/Move_FeedbackMessage,flexiv_msgs/action/Move_GetResult_Request,flexiv_msgs/action/Move_GetResult_Response,flexiv_msgs/action/Move_Goal,"
    | 1 -> ",flexiv_msgs/action/Move_Result,flexiv_msgs/action/Move_SendGoal_Request,flexiv_msgs/action/Move_SendGoal_Response,flexiv_msgs/msg/Digital,flexiv_msgs/msg/GPIOStates,flexiv_msgs/msg/JointPosVel,flexiv_msgs/msg/Mode,flexiv_msgs/msg/RobotStates,flexiv_rdk/msg/CartesianCommand,flexiv_rdk/msg/CartesianCommands,flexiv_rdk/msg/JointPositionCommand,flexiv_rdk/msg/JointPositionCommands,flexiv_rdk/msg/JointTorqueCommand,flexiv_rdk/msg/JointTorqueCommands,flexiv_rdk/msg/RobotState,flexiv_rdk/msg/RobotStates,flexiv_rdk/srv/Invoke_Request,flexiv_rdk/srv/Invoke_Response,geometry_msgs/msg/Point,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseStamped,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistStamped,geometry_msgs/msg/Vector3,geometry_msgs/msg/Wrench,geometry_msgs/msg/WrenchStamped,sensor_msgs/msg/JointState,std_msgs/msg/Bool,std_msgs/msg/Header,std_srvs/srv/Trigger_Request,std_srvs/srv/Trigger_Response,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,"
    | _ -> ""

let private routeChunk (idx: int) : string =
    match idx with
    | 0 -> ",/dynamic_joint_states,/external_wrench_in_base_broadcaster/external_wrench_in_base,/external_wrench_in_tcp_broadcaster/external_wrench_in_tcp,/force_torque_sensor_broadcaster/wrench,/joint_states,/rdk/getRobotStates,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rdk/Gripper/getGripperStates,/rdk/Gripper/grasp,/rdk/Gripper/move,/rdk/Gripper/stop,/rdk/Model/getCoriolisForce,"
    | _ -> ""

let private feedbackRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/dynamic_joint_states,/external_wrench_in_base_broadcaster/external_wrench_in_base,/external_wrench_in_tcp_broadcaster/external_wrench_in_tcp,/force_torque_sensor_broadcaster/wrench,/joint_states,/rdk/getRobotStates,"
    | _ -> ""

let private commandRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rdk/Gripper/getGripperStates,/rdk/Gripper/grasp,/rdk/Gripper/move,/rdk/Gripper/stop,/rdk/Model/getCoriolisForce,"
    | _ -> ""

let hasOfficialRecord (name: string) : bool =
    if String.IsNullOrEmpty(name) || name.Contains(",") then false else
    let needle = "," + name + ","
    let rec loop i = if i >= 2 then false elif (officialRecordChunk i).Contains(needle) then true else loop (i + 1)
    loop 0

let hasRoute (endpoint: string) : bool =
    if String.IsNullOrEmpty(endpoint) || endpoint.Contains(",") then false else
    let needle = "," + endpoint + ","
    let rec loop i = if i >= 1 then false elif (routeChunk i).Contains(needle) then true else loop (i + 1)
    loop 0

let routeRole (endpoint: string) : string option =
    if String.IsNullOrEmpty(endpoint) || endpoint.Contains(",") then None else
    let needle = "," + endpoint + ","
    let rec loopFb i = if i >= 1 then false elif (feedbackRouteChunk i).Contains(needle) then true else loopFb (i + 1)
    let rec loopCmd i = if i >= 1 then false elif (commandRouteChunk i).Contains(needle) then true else loopCmd (i + 1)
    if loopFb 0 then Some "feedback" elif loopCmd 0 then Some "command" else None

let agpPageCount (totalLen: uint64) (pageCap: uint32) : uint64 =
    if totalLen = 0UL || pageCap = 0u then 0UL else
    let c = uint64 pageCap
    (totalLen - 1UL) / c + 1UL

let rtOpName (typeId: uint32) : string option =
    None

type AgpPage = { Flags: uint32; TotalLen: uint64; PageOffset: uint32; PageLen: uint32; Payload: byte array }

let encodeAgpPage (flags: uint32) (totalLen: uint64) (pageOffset: uint32) (payload: byte array) (dst: byte array) : int =
    let plen = if isNull payload then 0 else payload.Length
    if (uint64 pageOffset) + (uint64 plen) > totalLen || isNull dst || dst.Length < 24 + plen then -1 else
    dst.[0] <- 0x41uy; dst.[1] <- 0x47uy; dst.[2] <- 0x50uy; dst.[3] <- 0x01uy
    for i = 0 to 3 do dst.[4 + i] <- byte ((flags >>> (i * 8)) &&& 0xffu)
    for i = 0 to 7 do dst.[8 + i] <- byte ((totalLen >>> (i * 8)) &&& 0xffUL)
    for i = 0 to 3 do dst.[16 + i] <- byte ((pageOffset >>> (i * 8)) &&& 0xffu)
    let plU = uint32 plen
    for i = 0 to 3 do dst.[20 + i] <- byte ((plU >>> (i * 8)) &&& 0xffu)
    if plen > 0 then Array.Copy(payload, 0, dst, 24, plen)
    24 + plen

let decodeAgpPage (frame: byte array) : AgpPage option =
    if isNull frame || frame.Length < 24 || frame.[0] <> 0x41uy || frame.[1] <> 0x47uy || frame.[2] <> 0x50uy || frame.[3] <> 0x01uy then None else
    let mutable fl = 0u
    let mutable tl = 0UL
    let mutable off = 0u
    let mutable pl = 0u
    for i = 0 to 3 do fl <- fl ||| ((uint32 frame.[4 + i]) <<< (i * 8))
    for i = 0 to 7 do tl <- tl ||| ((uint64 frame.[8 + i]) <<< (i * 8))
    for i = 0 to 3 do off <- off ||| ((uint32 frame.[16 + i]) <<< (i * 8))
    for i = 0 to 3 do pl <- pl ||| ((uint32 frame.[20 + i]) <<< (i * 8))
    if 24UL + (uint64 pl) <> (uint64 frame.Length) || (uint64 off) + (uint64 pl) > tl then None else
    let pay = Array.zeroCreate<byte> (frame.Length - 24)
    if pay.Length > 0 then Array.Copy(frame, 24, pay, 0, pay.Length)
    Some { Flags = fl; TotalLen = tl; PageOffset = off; PageLen = pl; Payload = pay }

[<DllImport("wros_platform", EntryPoint = "wros_plat_flexiv_version")>]
extern uint32 rawVersion()
[<DllImport("wros_platform", EntryPoint = "wros_plat_flexiv_profile")>]
extern uint32 rawProfile()
[<DllImport("wros_platform", EntryPoint = "wros_plat_flexiv_wire_decode")>]
extern uint32 rawDecode(uint64 typeId, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_flexiv_wire_encode")>]
extern uint32 rawEncode(uint64 sel, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_flexiv_feedback_submit")>]
extern uint32 rawFeedbackSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_flexiv_feedback_take")>]
extern uint32 rawFeedbackTake(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_flexiv_command_submit")>]
extern uint32 rawCommandSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_flexiv_command_result")>]
extern uint32 rawCommandResult(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)

let domainDof = 7
let domainControlHz = 1000
let FLEXIV_MODE_IDLE = 0
let FLEXIV_MODE_RT_JOINT_POSITION = 1
let FLEXIV_MODE_RT_JOINT_TORQUE = 2
let FLEXIV_MODE_NRT_CARTESIAN = 4
let FLEXIV_MODE_NRT_PLAN_EXEC = 5
let FLEXIV_GRIPPER_MOVE = 1
let FLEXIV_GRIPPER_GRASP = 2
let FLEXIV_FAULT_NONE = 0

let private readI32Le (b: byte array) (off: int) : int =
    int ((uint32 b.[off]) ||| ((uint32 b.[off + 1]) <<< 8) ||| ((uint32 b.[off + 2]) <<< 16) ||| ((uint32 b.[off + 3]) <<< 24))
let private writeI32Le (b: byte array) (off: int) (v: int) : unit =
    let u = uint32 v
    b.[off] <- byte (u &&& 0xffu); b.[off + 1] <- byte ((u >>> 8) &&& 0xffu)
    b.[off + 2] <- byte ((u >>> 16) &&& 0xffu); b.[off + 3] <- byte ((u >>> 24) &&& 0xffu)

type FlexivOperationalModeCmd = {
    RdkModeCode: int
    EnableDriveBit: int
    ClearFaultBit: int
    PlanIndexId: int
    WatchdogMs: int
} with
    member this.Validate() : bool =
        this.RdkModeCode >= 0 && this.RdkModeCode <= 7 && this.EnableDriveBit >= 0 && this.EnableDriveBit <= 1 && this.ClearFaultBit >= 0 && this.ClearFaultBit <= 1 && this.PlanIndexId >= 0 && this.PlanIndexId <= 255 && this.WatchdogMs >= 1 && this.WatchdogMs <= 2000
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464994817
        writeI32Le outBuf 4 this.RdkModeCode
        writeI32Le outBuf 8 this.EnableDriveBit
        writeI32Le outBuf 12 this.ClearFaultBit
        writeI32Le outBuf 16 this.PlanIndexId
        writeI32Le outBuf 20 this.WatchdogMs
        24
    static member Sample() : FlexivOperationalModeCmd = {
        RdkModeCode = 2
        EnableDriveBit = 1
        ClearFaultBit = 1
        PlanIndexId = 0
        WatchdogMs = 100
    }
    static member Decode(data: byte array) : FlexivOperationalModeCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464994817 then None else
        let r = {
            RdkModeCode = readI32Le data 4
            EnableDriveBit = readI32Le data 8
            ClearFaultBit = readI32Le data 12
            PlanIndexId = readI32Le data 16
            WatchdogMs = readI32Le data 20
        }
        if r.Validate() then Some r else None

type FlexivRtJointTorqueCmd = {
    ControlModeCode: int
    AxisIndex: int
    PosQMrad: int
    TorqueMnm: int
    MaxVelMradS: int
} with
    member this.Validate() : bool =
        this.ControlModeCode >= 1 && this.ControlModeCode <= 3 && this.AxisIndex >= 0 && this.AxisIndex <= 6 && this.PosQMrad >= -3142 && this.PosQMrad <= 3142 && this.TorqueMnm >= -120000 && this.TorqueMnm <= 120000 && this.MaxVelMradS >= 50 && this.MaxVelMradS <= 4000
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464994818
        writeI32Le outBuf 4 this.ControlModeCode
        writeI32Le outBuf 8 this.AxisIndex
        writeI32Le outBuf 12 this.PosQMrad
        writeI32Le outBuf 16 this.TorqueMnm
        writeI32Le outBuf 20 this.MaxVelMradS
        24
    static member Sample() : FlexivRtJointTorqueCmd = {
        ControlModeCode = 2
        AxisIndex = 3
        PosQMrad = 400
        TorqueMnm = 6500
        MaxVelMradS = 1500
    }
    static member Decode(data: byte array) : FlexivRtJointTorqueCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464994818 then None else
        let r = {
            ControlModeCode = readI32Le data 4
            AxisIndex = readI32Le data 8
            PosQMrad = readI32Le data 12
            TorqueMnm = readI32Le data 16
            MaxVelMradS = readI32Le data 20
        }
        if r.Validate() then Some r else None

type FlexivCartesianImpedanceCmd = {
    GripperOpCode: int
    WidthUm: int
    ForceLimitMn: int
    TransStiffNM: int
    DoPortMask: int
} with
    member this.Validate() : bool =
        this.GripperOpCode >= 0 && this.GripperOpCode <= 3 && this.WidthUm >= 0 && this.WidthUm <= 100000 && this.ForceLimitMn >= 1000 && this.ForceLimitMn <= 60000 && this.TransStiffNM >= 100 && this.TransStiffNM <= 10000 && this.DoPortMask >= 0 && this.DoPortMask <= 65535
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464994819
        writeI32Le outBuf 4 this.GripperOpCode
        writeI32Le outBuf 8 this.WidthUm
        writeI32Le outBuf 12 this.ForceLimitMn
        writeI32Le outBuf 16 this.TransStiffNM
        writeI32Le outBuf 20 this.DoPortMask
        24
    static member Sample() : FlexivCartesianImpedanceCmd = {
        GripperOpCode = 2
        WidthUm = 42000
        ForceLimitMn = 25000
        TransStiffNM = 2500
        DoPortMask = 1
    }
    static member Decode(data: byte array) : FlexivCartesianImpedanceCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464994819 then None else
        let r = {
            GripperOpCode = readI32Le data 4
            WidthUm = readI32Le data 8
            ForceLimitMn = readI32Le data 12
            TransStiffNM = readI32Le data 16
            DoPortMask = readI32Le data 20
        }
        if r.Validate() then Some r else None

type FlexivRobotStatesTelemetry = {
    RdkModeCode: int
    FaultStateBit: int
    JointQMrad: int
    ExtForceMn: int
    DigitalInMask: int
} with
    member this.Validate() : bool =
        this.RdkModeCode >= 0 && this.RdkModeCode <= 7 && this.FaultStateBit >= 0 && this.FaultStateBit <= 1 && this.JointQMrad >= -3142 && this.JointQMrad <= 3142 && this.ExtForceMn >= -200000 && this.ExtForceMn <= 200000 && this.DigitalInMask >= 0 && this.DigitalInMask <= 65535
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464994820
        writeI32Le outBuf 4 this.RdkModeCode
        writeI32Le outBuf 8 this.FaultStateBit
        writeI32Le outBuf 12 this.JointQMrad
        writeI32Le outBuf 16 this.ExtForceMn
        writeI32Le outBuf 20 this.DigitalInMask
        24
    static member Sample() : FlexivRobotStatesTelemetry = {
        RdkModeCode = 2
        FaultStateBit = 0
        JointQMrad = 398
        ExtForceMn = 1250
        DigitalInMask = 5
    }
    static member Decode(data: byte array) : FlexivRobotStatesTelemetry option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464994820 then None else
        let r = {
            RdkModeCode = readI32Le data 4
            FaultStateBit = readI32Le data 8
            JointQMrad = readI32Le data 12
            ExtForceMn = readI32Le data 16
            DigitalInMask = readI32Le data 20
        }
        if r.Validate() then Some r else None

type ObservationRecord = {
    WireFrame: byte array
    Positions: int array
    Pin: uint8
    State: bool
}

let sampleObservation () : ObservationRecord = {
    WireFrame = UwRosV2.PlatformObservation.sampleFrame
    Positions = [| 4; 5 |]
    Pin = uint8 (6)
    State = true
}

let decodeObservation (data: byte array) : ObservationRecord option =
    if isNull data then None else
    let data = Array.copy data
    match UwRosV2.PlatformObservation.projectAt data data.Length 1 0 0 with
    | None -> None
    | Some (b_pin, at_pin) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 1 1 0 with
    | None -> None
    | Some (b_state, at_state) ->
    Some {
        WireFrame = data
        Positions = [| at_pin; at_state |]
        Pin = byte (b_pin &&& 0xffUL)
        State = (b_state <> 0UL)
    }

let encodeObservation (recVal: ObservationRecord) (dst: byte array) : int =
    let baseFrame = recVal.WireFrame
    if isNull dst || dst.Length < baseFrame.Length then -1 else
    Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length)
    let at0 = recVal.Positions.[0]
    dst.[at0] <- byte recVal.Pin
    let at1 = recVal.Positions.[1]
    dst.[at1] <- (if recVal.State then 1uy else 0uy)
    baseFrame.Length

let encodeCommandEnvelope (seq: uint64) (payload: byte array) (dst: byte array) : int =
    let plen = if isNull payload then 0 else payload.Length
    if isNull dst || dst.Length < 8 + plen then -1 else
    for i = 0 to 7 do dst.[i] <- byte ((seq >>> (i * 8)) &&& 0xffUL)
    if plen > 0 then Array.Copy(payload, 0, dst, 8, plen)
    8 + plen

let decodeFeedbackEnvelope (frame: byte array) : (uint64 * byte array) option =
    if isNull frame || frame.Length < 8 then None else
    let mutable seq = 0UL
    for i = 0 to 7 do seq <- seq ||| (uint64 frame.[i] <<< (i * 8))
    let p = Array.zeroCreate<byte> (frame.Length - 8)
    if p.Length > 0 then Array.Copy(frame, 8, p, 0, p.Length)
    Some (seq, p)

let private invokeIo (memIdx: uint32) (arg0: uint64) (src: byte array) (dst: byte array) (fn: uint64 * uint32 * uint64 * uint64 * uint64 * uint64 * uint64 -> uint32) : (uint32 * int) =
    let sLen = if isNull src then 0 else src.Length
    let dLen = if isNull dst then 0 else dst.Length
    let sPtr = Marshal.AllocHGlobal(max 1 sLen)
    let dPtr = Marshal.AllocHGlobal(max 1 dLen)
    let wPtr = Marshal.AllocHGlobal(8)
    try
        if sLen > 0 then Marshal.Copy(src, 0, sPtr, sLen)
        Marshal.WriteInt64(wPtr, 0L)
        let sAddr = uint64 (sPtr.ToInt64())
        let dAddr = uint64 (dPtr.ToInt64())
        let wAddr = uint64 (wPtr.ToInt64())
        let st = if memIdx <> 0u then 22u else fn(arg0, memIdx, sAddr, uint64 sLen, dAddr, uint64 dLen, wAddr)
        let got = int (Marshal.ReadInt64(wPtr))
        if got > 0 && not (isNull dst) then Marshal.Copy(dPtr, dst, 0, min got dLen)
        (st, got)
    finally
        Marshal.FreeHGlobal(wPtr)
        Marshal.FreeHGlobal(dPtr)
        Marshal.FreeHGlobal(sPtr)

type RobotClient(memoryIndex: uint32, capability: uint64) =
    new() = RobotClient(0u, 0UL)
    member _.Version() = rawVersion()
    member _.Profile() = rawProfile()
    member _.EncodeWire(typeId: uint32, bigEndian: bool, src: byte array, dst: byte array) =
        let sel = (uint64 typeId) ||| (if bigEndian then bigEndianCdrFlag else 0UL)
        invokeIo memoryIndex sel src dst (fun (a, m, s, sl, d, dl, w) -> rawEncode(a, m, s, sl, d, dl, w))
    member _.DecodeWire(typeId: uint32, rmwBuffer: bool, src: byte array, dst: byte array) =
        let sel = (uint64 typeId) ||| (if rmwBuffer then rmwBufferFlag else 0UL)
        invokeIo memoryIndex sel src dst (fun (a, m, s, sl, d, dl, w) -> rawDecode(a, m, s, sl, d, dl, w))
    member _.FeedbackSubmit(req: byte array, dst: byte array) =
        invokeIo memoryIndex capability req dst (fun (a, m, s, sl, d, dl, w) -> rawFeedbackSubmit(a, m, s, sl, d, dl, w))
    member _.FeedbackTake(req: byte array, dst: byte array) =
        invokeIo memoryIndex capability req dst (fun (a, m, s, sl, d, dl, w) -> rawFeedbackTake(a, m, s, sl, d, dl, w))
    member _.CommandSubmit(req: byte array, dst: byte array) =
        invokeIo memoryIndex capability req dst (fun (a, m, s, sl, d, dl, w) -> rawCommandSubmit(a, m, s, sl, d, dl, w))
    member _.CommandResult(req: byte array, dst: byte array) =
        invokeIo memoryIndex capability req dst (fun (a, m, s, sl, d, dl, w) -> rawCommandResult(a, m, s, sl, d, dl, w))
    member this.SubmitCommandSeq(seq: uint64, payload: byte array, dst: byte array) =
        let plen = if isNull payload then 0 else payload.Length
        let env = Array.zeroCreate<byte> (8 + plen)
        let n = encodeCommandEnvelope seq payload env
        if n <= 0 then (22u, 0) else this.CommandSubmit(env, dst)
    member this.SubmitFeedbackSeq(seq: uint64, payload: byte array, dst: byte array) =
        let plen = if isNull payload then 0 else payload.Length
        let env = Array.zeroCreate<byte> (8 + plen)
        let n = encodeCommandEnvelope seq payload env
        if n <= 0 then (22u, 0) else this.FeedbackSubmit(env, dst)
    member this.EncodeObservationWire(recVal: ObservationRecord, typeId: uint32, bigEndian: bool, dst: byte array) =
        let raw = Array.zeroCreate<byte> recVal.WireFrame.Length
        let n = encodeObservation recVal raw
        if n <= 0 then (22u, 0) else this.EncodeWire(typeId, bigEndian, raw, dst)

type FlexivModeLifecycleClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.EnableAndSetRdkMode(cmd: FlexivOperationalModeCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type FlexivRtTorqueMotionClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.StreamJointTorqueCommand(cmd: FlexivRtJointTorqueCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type FlexivCartesianGripperClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.SetCartesianStiffnessAndGripper(cmd: FlexivCartesianImpedanceCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type FlexivRobotStatesClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.DecodeRobotStatesAndDigitalIo(cmd: FlexivRobotStatesTelemetry, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitFeedbackSeq(seq, wire, dst)

let mujocoSubmitBytes = 288
let mujocoResultBytes = 40
let mujocoStatusOutOfRange = 13UL
let mujocoNq = 7
let mujocoNv = 7
let mujocoNu = 7
let mujocoDirectSteps = 128
let private nativeMethodChunks : string array = [|
    ",Gripper.getGripperStates,Gripper.grasp,Gripper.move,Gripper.stop,Model.getCoriolisForce,Model.getCoriolisMatrix,Model.getGravityForce,Model.getJacobian,Model.getJacobianDot,Model.getMassMatrix,Model.reload,Model.update,Robot.clearFault,Robot.connect,Robot.disconnect,Robot.enable,Robot.executePlan,Robot.executePrimitive,Robot.getGlobalVariables,Robot.getMode,Robot.getPlanInfo,Robot.getPlanNameList,Robot.getPrimitiveStates,Robot.info,Robot.isBusy,Robot.isConnected,Robot.isEnablingButtonPressed,Robot.isEstopReleased,Robot.isFault,Robot.isOperational,Robot.isRecoveryState,Robot.isStopped,Robot.pausePlan,Robot.readDigitalInput,Robot.resetCartesianStiffness,Robot.resetMaxContactWrench,Robot.resetNullSpacePosture,Robot.runAutoRecovery,Robot.sendCartesianMotionForce,Robot.sendJointPosition,Robot.setCartesianStiffness,Robot.setForceControlAxis,Robot.setForceControlFrame,Robot.setGlobalVariables,Robot.setMaxContactWrench,Robot.setMode,Robot.setNullSpacePosture,Robot.setPassiveForceControl,Robot.stop,Robot.switchTcp,Robot.writeDigitalOutput,getRobotStates,streamCartesianMotionForce,streamJointPosition,streamJointTorque,"
|]
let private nativeGroupChunks : string array = [|
    ",flexiv_rdk,"
|]
let hasNativeMethod (name: string) : bool =
    if System.String.IsNullOrEmpty(name) || name.Contains(",") then false else
    let needle = "," + name + ","
    Array.exists (fun (ch: string) -> ch.Contains(needle)) nativeMethodChunks
let hasNativeGroup (name: string) : bool =
    if System.String.IsNullOrEmpty(name) || name.Contains(",") then false else
    let needle = "," + name + ","
    Array.exists (fun (ch: string) -> ch.Contains(needle)) nativeGroupChunks
let private mujocoSubmitTemplate288 : byte array = [|
    0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x08uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x13uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x73uy; 0x69uy; 0x6duy; 0x75uy; 0x6cuy; 0x61uy; 0x74uy; 0x69uy; 0x6fuy; 0x6euy; 0x2euy; 0x70uy; 0x6fuy; 0x73uy; 0x69uy; 0x74uy;
    0x69uy; 0x6fuy; 0x6euy; 0x20uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x24uy; 0xaeuy; 0x95uy; 0x88uy; 0x42uy;
    0x51uy; 0x20uy; 0xe8uy; 0xf9uy; 0x80uy; 0x6auy; 0x7cuy; 0xb1uy; 0x67uy; 0x77uy; 0x99uy; 0xb1uy; 0x4cuy; 0xe7uy; 0xd9uy; 0x15uy;
    0xe8uy; 0x2fuy; 0xc3uy; 0x3buy; 0x7euy; 0xf6uy; 0xb1uy; 0x69uy; 0x7euy; 0xbcuy; 0xc4uy; 0x19uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x00uy; 0x00uy; 0x00uy; 0x73uy; 0x69uy; 0x6duy; 0x75uy; 0x6cuy; 0x61uy; 0x74uy; 0x69uy; 0x6fuy; 0x6euy; 0x2euy; 0x72uy; 0x61uy;
    0x64uy; 0x69uy; 0x61uy; 0x6euy; 0x2euy; 0x6cuy; 0x6fuy; 0x67uy; 0x69uy; 0x63uy; 0x61uy; 0x6cuy; 0x20uy; 0x00uy; 0x00uy; 0x00uy;
    0x00uy; 0x00uy; 0x00uy; 0x00uy; 0xdduy; 0x64uy; 0x8euy; 0xc1uy; 0xe0uy; 0x0buy; 0xb0uy; 0xacuy; 0x63uy; 0x44uy; 0x0euy; 0x21uy;
    0x22uy; 0xc9uy; 0xe3uy; 0xdcuy; 0x9buy; 0xe9uy; 0xe6uy; 0x35uy; 0xffuy; 0x3buy; 0xb2uy; 0xf7uy; 0x7cuy; 0x8auy; 0x45uy; 0x3auy;
    0x20uy; 0x04uy; 0xaauy; 0x24uy; 0x10uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x73uy; 0x69uy; 0x6duy; 0x75uy;
    0x6cuy; 0x61uy; 0x74uy; 0x69uy; 0x6fuy; 0x6euy; 0x2euy; 0x6auy; 0x6fuy; 0x69uy; 0x6euy; 0x74uy; 0x04uy; 0x00uy; 0x00uy; 0x00uy;
    0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x6cuy; 0x65uy; 0x36uy; 0x34uy; 0x08uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy
|]
let private writeU64Le (b: byte array) (off: int) (v: uint64) : unit =
    for i = 0 to 7 do b.[off + i] <- byte ((v >>> (i * 8)) &&& 0xffUL)
let private readU64Le (b: byte array) (off: int) : uint64 =
    let mutable r = 0UL
    for i = 0 to 7 do r <- r ||| ((uint64 b.[off + i]) <<< (i * 8))
    r
type MujocoDriverResult = { RemoteStatus: uint64; BodyLen: uint64; EchoedSeq: uint64 }
let mujocoAdmitTargetMrad (angleMrad: int) : bool =
    angleMrad >= -1000 && angleMrad <= 1000
let mujocoComputePdMilli (targetMrad: int) (qposMrad: int) (qvelMradS: int) : int =
    let diff = int64 targetMrad - int64 qposMrad
    let num = 2000L * diff - 100L * int64 qvelMradS
    let q = num / 1000L
    if q > 1000L then 1000 elif q < -1000L then -1000 else int q
let mujocoEncodeDriverSubmit (seq: uint64) (deadlineNs: uint64) (angleMrad: int) (outBuf: byte array) : int =
    if isNull outBuf || outBuf.Length < 288 || not (mujocoAdmitTargetMrad angleMrad) then -1 else
    System.Array.Copy(mujocoSubmitTemplate288, 0, outBuf, 0, 288)
    writeU64Le outBuf 0 seq
    writeU64Le outBuf 8 deadlineNs
    writeU64Le outBuf 32 seq
    let fb = System.BitConverter.GetBytes((float angleMrad) / 1000.0)
    if not System.BitConverter.IsLittleEndian then System.Array.Reverse(fb)
    System.Array.Copy(fb, 0, outBuf, 256, 8)
    writeU64Le outBuf 280 deadlineNs
    288
let mujocoDecodeDriverResult (frame: byte array) : MujocoDriverResult option =
    if isNull frame || frame.Length < 24 then None else
    Some { RemoteStatus = readU64Le frame 0; BodyLen = readU64Le frame 8; EchoedSeq = readU64Le frame 16 }
