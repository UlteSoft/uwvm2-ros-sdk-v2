module UwRosV2.PlatformRobot
open System
open System.Runtime.InteropServices

let extensionModule = "uwvm_ros_v2.platform_extension.kinova.v1"
let defaultVersion = 518u
let defaultProfileId = 1530776326u
let hasProfile = true
let hasRt = false
let bigEndianCdrFlag = 1UL <<< 32
let rmwBufferFlag = 1UL <<< 33
let profileCount = 55
let wireTypeCount = 55
let officialRecordCount = 55
let officialConstantCount = 22
let routeCount = 11489
let routeSampleCount = 16
let feedbackRouteCount = 1921
let commandRouteCount = 9568
let rtOpCount = 0
let nativeMethodCount = 601
let PROFILE_JACO_1_0_0_1_0_0 = 996754363u
let PROFILE_JACO_1_0_1_1_0_1 = 4252020531u
let PROFILE_JACO_INDIGO_0_0_1 = 2517841796u
let PROFILE_JACO_JACO_0_0_1_0_0_1 = 1537690239u
let PROFILE_JACO_KINETIC_0_0_1 = 1110659435u
let PROFILE_JACO_MELODIC_0_0_1 = 2070572997u
let PROFILE_JACO_NOETIC_0_0_1 = 1004187800u
let PROFILE_JACO_V1_1_0_1_1_0 = 2626538407u
let PROFILE_JACO_V1_1_1_1_1_1 = 3778592903u
let PROFILE_JACO_V1_2_1_1_2_1 = 237490063u
let PROFILE_KORTEX_2_0_0 = 1316056010u
let PROFILE_KORTEX_2_1_0 = 894343729u
let PROFILE_KORTEX_2_2_0 = 2764038676u
let PROFILE_KORTEX_2_3_0 = 2342326395u
let PROFILE_KORTEX_2_5_0 = 161479101u
let PROFILE_KORTEX_2_6_0 = 3631379712u
let PROFILE_KORTEX_2_7_0 = 3762116711u
let PROFILE_KORTEX_2_8_0 = 3618856002u
let PROFILE_KORTEX_3_2_0 = 654712647u
let PROFILE_KORTEX_3_3_0 = 544764000u
let PROFILE_KORTEX_3_4_0 = 4250127377u
let PROFILE_LINK6_HUMBLE_1_0_0 = 1324670092u
let PROFILE_LINK6_JAZZY_1_0_0 = 1330559455u
let PROFILE_MOVO_KINETIC_1_0_0 = 1002977135u
let PROFILE_MOVO_MASTER_1_0_0 = 551253184u
let PROFILE_MOVO_V1_0_0_1_0_0 = 395688067u
let PROFILE_MOVO_V1_1_0_1_1_0 = 1701847651u
let PROFILE_ROS1_1_1_4_1_1_4 = 2728073951u
let PROFILE_ROS1_KINETIC_2_2_2 = 233354514u
let PROFILE_ROS1_MELODIC_2_2_2 = 3908212288u
let PROFILE_ROS1_NOETIC_2_2_2 = 1737363909u
let PROFILE_ROS1_V1_1_6_1_1_6 = 1224086875u
let PROFILE_ROS1_V2_0_0_2_0_0 = 2412909835u
let PROFILE_ROS1_V2_1_0_2_1_0 = 3121615379u
let PROFILE_ROS1_V2_1_1_2_1_1 = 1120935907u
let PROFILE_ROS1_V2_2_0_2_2_0 = 523281883u
let PROFILE_ROS1_V2_2_1_2_2_1 = 1445346019u
let PROFILE_ROS1_V2_2_2_2_2_2 = 3150080011u
let PROFILE_ROS1_V2_3_0_2_3_0 = 3458421539u
let PROFILE_ROS1_V2_5_2_2_5_2 = 3913900867u
let PROFILE_ROS2_0_1_0_0_1_0 = 1953192282u
let PROFILE_ROS2_0_2_0_0_2_0 = 2493831218u
let PROFILE_ROS2_0_2_1_0_2_1 = 532909482u
let PROFILE_ROS2_0_2_2_0_2_2 = 1078484162u
let PROFILE_ROS2_0_2_3_0_2_3 = 3236675610u
let PROFILE_ROS2_0_2_4_0_2_4 = 3299391026u
let PROFILE_ROS2_0_2_5_0_2_5 = 462246282u
let PROFILE_ROS2_0_2_6_0_2_6 = 1379672706u
let PROFILE_ROS2_04_24_2023_FREEZE_0_1_0 = 957899054u
let PROFILE_ROS2_HUMBLE_0_2_3 = 3128152166u
let PROFILE_ROS2_JAZZY_0_2_6 = 1530776326u
let PROFILE_ROS2_MAIN_0_2_5 = 826630046u
let PROFILE_VISION1_1_1_4_1_1_4 = 3432281237u
let PROFILE_VISION1_MASTER_1_0_0 = 2160365658u
let PROFILE_VISION2_ROS2_1_0_0 = 1004327165u
let WIRE_TYPE_EXAMPLE_INTERFACES_MSG_BOOL = 73513993u
let WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = 120001644u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = 190631043u
let WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE = 233314272u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489u
let WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_SENDGOAL_REQUEST = 384301588u
let WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND = 386927652u
let WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL = 406361709u
let WIRE_TYPE_STD_MSGS_MSG_FLOAT64 = 429464344u
let WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE = 444847766u
let WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE = 504552599u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = 674125851u
let WIRE_TYPE_EXAMPLE_INTERFACES_SRV_TRIGGER_RESPONSE = 676667939u
let WIRE_TYPE_EXAMPLE_INTERFACES_SRV_TRIGGER_REQUEST = 828386813u
let WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = 856739846u
let WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_GETRESULT_RESPONSE = 966192562u
let WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = 1082430533u
let WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = 1127843338u
let WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY = 1303890382u
let WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = 1385888647u
let WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = 1468727807u
let WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_RESULT = 1954551322u
let WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION = 2007778622u
let WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = 2062206021u
let WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = 2076999440u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = 2078656193u
let WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT = 2159287147u
let WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST = 2164356777u
let WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = 2170580265u
let WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK = 2443909577u
let WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST = 2478991880u
let WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST = 2481692989u
let WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE = 2612483939u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = 2709551861u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210u
let WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673u
let WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE = 2793640100u
let WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_GETRESULT_REQUEST = 2795060334u
let WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008u
let WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_GOAL = 2875813468u
let WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = 2975255862u
let WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_FEEDBACKMESSAGE = 2989102479u
let WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_FEEDBACK = 3026667480u
let WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT = 3073711352u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = 3490289368u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987u
let WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_SENDGOAL_RESPONSE = 3604609272u
let WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = 3610239674u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = 3637406015u
let WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = 3690838273u
let WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = 3732943991u
let WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = 4013926049u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = 4103457345u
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

let private officialRecordChunk (idx: int) : string =
    match idx with
    | 0 -> ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/action/GripperCommand_Feedback,control_msgs/action/GripperCommand_FeedbackMessage,control_msgs/action/GripperCommand_GetResult_Request,control_msgs/action/GripperCommand_GetResult_Response,control_msgs/action/GripperCommand_Goal,control_msgs/action/GripperCommand_Result,control_msgs/action/GripperCommand_SendGoal_Request,control_msgs/action/GripperCommand_SendGoal_Response,control_msgs/action/ParallelGripperCommand_Feedback,control_msgs/action/ParallelGripperCommand_FeedbackMessage,control_msgs/action/ParallelGripperCommand_GetResult_Request,control_msgs/action/ParallelGripperCommand_GetResult_Response,control_msgs/action/ParallelGripperCommand_Goal,control_msgs/action/ParallelGripperCommand_Result,control_msgs/action/ParallelGripperCommand_SendGoal_Request,control_msgs/action/ParallelGripperCommand_SendGoal_Response,control_msgs/msg/GripperCommand,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,control_msgs/msg/JointTrajectoryControllerState,control_msgs/srv/QueryTrajectoryState_Request,control_msgs/srv/QueryTrajectoryState_Response,example_interfaces/msg/Bool,"
    | 1 -> ",example_interfaces/srv/Trigger_Request,example_interfaces/srv/Trigger_Response,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/Vector3,sensor_msgs/msg/JointState,std_msgs/msg/Float64,std_msgs/msg/Float64MultiArray,std_msgs/msg/Header,std_msgs/msg/MultiArrayDimension,std_msgs/msg/MultiArrayLayout,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,"
    | _ -> ""

let private routeChunk (idx: int) : string =
    match idx with
    | 0 -> ",/arm_joint_angles/feedback,/arm_joint_angles/result,/arm_joint_angles/status,/arm_pose/feedback,/arm_pose/result,/arm_pose/status,/classic/comm/GetDeviceCount,/classic/comm/GetDevices,/classic/usbcommand/GetAPIVersion,/classic/usbcommand/GetActualTrajectoryInfo,/classic/usbcommand/GetActuatorAcceleration,/classic/comm/CloseCommunication,/classic/comm/InitCommunication,/classic/comm/ScanForNewDevice,/classic/comm/SendPacket,/classic/comm/SetActiveDevice,"
    | _ -> ""

let private feedbackRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/arm_joint_angles/feedback,/arm_joint_angles/result,/arm_joint_angles/status,/arm_pose/feedback,/arm_pose/result,/arm_pose/status,"
    | _ -> ""

let private commandRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/classic/comm/GetDeviceCount,/classic/comm/GetDevices,/classic/usbcommand/GetAPIVersion,/classic/usbcommand/GetActualTrajectoryInfo,/classic/usbcommand/GetActuatorAcceleration,/classic/comm/CloseCommunication,/classic/comm/InitCommunication,/classic/comm/ScanForNewDevice,/classic/comm/SendPacket,/classic/comm/SetActiveDevice,"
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

[<DllImport("wros_platform", EntryPoint = "wros_plat_kinova_version")>]
extern uint32 rawVersion()
[<DllImport("wros_platform", EntryPoint = "wros_plat_kinova_profile")>]
extern uint32 rawProfile()
[<DllImport("wros_platform", EntryPoint = "wros_plat_kinova_wire_decode")>]
extern uint32 rawDecode(uint64 typeId, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_kinova_wire_encode")>]
extern uint32 rawEncode(uint64 sel, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_kinova_feedback_submit")>]
extern uint32 rawFeedbackSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_kinova_feedback_take")>]
extern uint32 rawFeedbackTake(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_kinova_command_submit")>]
extern uint32 rawCommandSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_kinova_command_result")>]
extern uint32 rawCommandResult(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)

let domainDof = 7
let domainControlHz = 1000
let KORTEX_SERVO_SINGLE_LEVEL = 2
let KORTEX_SERVO_LOW_LEVEL = 3
let KORTEX_ARM_READY = 3
let KORTEX_FAULT_CLEAR = 1
let KORTEX_CTRL_POSITION = 1
let KORTEX_CTRL_TORQUE = 3
let KORTEX_GRIPPER_POSITION = 3
let KORTEX_TOOL_TWIST = 2

let private readI32Le (b: byte array) (off: int) : int =
    int ((uint32 b.[off]) ||| ((uint32 b.[off + 1]) <<< 8) ||| ((uint32 b.[off + 2]) <<< 16) ||| ((uint32 b.[off + 3]) <<< 24))
let private writeI32Le (b: byte array) (off: int) (v: int) : unit =
    let u = uint32 v
    b.[off] <- byte (u &&& 0xffu); b.[off + 1] <- byte ((u >>> 8) &&& 0xffu)
    b.[off + 2] <- byte ((u >>> 16) &&& 0xffu); b.[off + 3] <- byte ((u >>> 24) &&& 0xffu)

type KortexServoingModeCmd = {
    ServoingModeCode: int
    CtrlModeCode: int
    ClearFaultsBit: int
    BrakeEngageBit: int
    SessionId: int
} with
    member this.Validate() : bool =
        this.ServoingModeCode >= 0 && this.ServoingModeCode <= 4 && this.CtrlModeCode >= 0 && this.CtrlModeCode <= 4 && this.ClearFaultsBit >= 0 && this.ClearFaultsBit <= 1 && this.BrakeEngageBit >= 0 && this.BrakeEngageBit <= 1 && this.SessionId >= 1 && this.SessionId <= 99999
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464995841
        writeI32Le outBuf 4 this.ServoingModeCode
        writeI32Le outBuf 8 this.CtrlModeCode
        writeI32Le outBuf 12 this.ClearFaultsBit
        writeI32Le outBuf 16 this.BrakeEngageBit
        writeI32Le outBuf 20 this.SessionId
        24
    static member Sample() : KortexServoingModeCmd = {
        ServoingModeCode = 3
        CtrlModeCode = 1
        ClearFaultsBit = 1
        BrakeEngageBit = 0
        SessionId = 100
    }
    static member Decode(data: byte array) : KortexServoingModeCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464995841 then None else
        let r = {
            ServoingModeCode = readI32Le data 4
            CtrlModeCode = readI32Le data 8
            ClearFaultsBit = readI32Le data 12
            BrakeEngageBit = readI32Le data 16
            SessionId = readI32Le data 20
        }
        if r.Validate() then Some r else None

type KortexCyclicActuatorCmd = {
    ActuatorIdx: int
    CmdFlags: int
    PositionMdeg: int
    VelocityMdegS: int
    TorqueMnm: int
} with
    member this.Validate() : bool =
        this.ActuatorIdx >= 0 && this.ActuatorIdx <= 6 && this.CmdFlags >= 0 && this.CmdFlags <= 15 && this.PositionMdeg >= 0 && this.PositionMdeg <= 360000 && this.VelocityMdegS >= -80000 && this.VelocityMdegS <= 80000 && this.TorqueMnm >= -50000 && this.TorqueMnm <= 50000
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464995842
        writeI32Le outBuf 4 this.ActuatorIdx
        writeI32Le outBuf 8 this.CmdFlags
        writeI32Le outBuf 12 this.PositionMdeg
        writeI32Le outBuf 16 this.VelocityMdegS
        writeI32Le outBuf 20 this.TorqueMnm
        24
    static member Sample() : KortexCyclicActuatorCmd = {
        ActuatorIdx = 2
        CmdFlags = 1
        PositionMdeg = 90000
        VelocityMdegS = 12000
        TorqueMnm = 4200
    }
    static member Decode(data: byte array) : KortexCyclicActuatorCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464995842 then None else
        let r = {
            ActuatorIdx = readI32Le data 4
            CmdFlags = readI32Le data 8
            PositionMdeg = readI32Le data 12
            VelocityMdegS = readI32Le data 16
            TorqueMnm = readI32Le data 20
        }
        if r.Validate() then Some r else None

type KortexGripperFingerCmd = {
    GripperModeCode: int
    FingerId: int
    PositionPermille: int
    SpeedPermille: int
    ForcePermille: int
} with
    member this.Validate() : bool =
        this.GripperModeCode >= 1 && this.GripperModeCode <= 3 && this.FingerId >= 0 && this.FingerId <= 1 && this.PositionPermille >= 0 && this.PositionPermille <= 1000 && this.SpeedPermille >= 0 && this.SpeedPermille <= 1000 && this.ForcePermille >= 0 && this.ForcePermille <= 1000
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464995843
        writeI32Le outBuf 4 this.GripperModeCode
        writeI32Le outBuf 8 this.FingerId
        writeI32Le outBuf 12 this.PositionPermille
        writeI32Le outBuf 16 this.SpeedPermille
        writeI32Le outBuf 20 this.ForcePermille
        24
    static member Sample() : KortexGripperFingerCmd = {
        GripperModeCode = 3
        FingerId = 0
        PositionPermille = 480
        SpeedPermille = 500
        ForcePermille = 350
    }
    static member Decode(data: byte array) : KortexGripperFingerCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464995843 then None else
        let r = {
            GripperModeCode = readI32Le data 4
            FingerId = readI32Le data 8
            PositionPermille = readI32Le data 12
            SpeedPermille = readI32Le data 16
            ForcePermille = readI32Le data 20
        }
        if r.Validate() then Some r else None

type KortexCyclicTelemetry = {
    ArmStateCode: int
    BusVoltageMv: int
    ActuatorPosMdeg: int
    MotorCurrentMa: int
    FaultBankA: int
} with
    member this.Validate() : bool =
        this.ArmStateCode >= 0 && this.ArmStateCode <= 8 && this.BusVoltageMv >= 18000 && this.BusVoltageMv <= 29000 && this.ActuatorPosMdeg >= 0 && this.ActuatorPosMdeg <= 360000 && this.MotorCurrentMa >= -10000 && this.MotorCurrentMa <= 10000 && this.FaultBankA >= 0 && this.FaultBankA <= 65535
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464995844
        writeI32Le outBuf 4 this.ArmStateCode
        writeI32Le outBuf 8 this.BusVoltageMv
        writeI32Le outBuf 12 this.ActuatorPosMdeg
        writeI32Le outBuf 16 this.MotorCurrentMa
        writeI32Le outBuf 20 this.FaultBankA
        24
    static member Sample() : KortexCyclicTelemetry = {
        ArmStateCode = 3
        BusVoltageMv = 24100
        ActuatorPosMdeg = 89980
        MotorCurrentMa = 1450
        FaultBankA = 0
    }
    static member Decode(data: byte array) : KortexCyclicTelemetry option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464995844 then None else
        let r = {
            ArmStateCode = readI32Le data 4
            BusVoltageMv = readI32Le data 8
            ActuatorPosMdeg = readI32Le data 12
            MotorCurrentMa = readI32Le data 16
            FaultBankA = readI32Le data 20
        }
        if r.Validate() then Some r else None

type ObservationRecord = {
    WireFrame: byte array
    Positions: int array
    FeedbackIdIdentifier: uint32
    JitterComm: uint32
    Voltage: float32
    TemperatureMotor: float32
}

let sampleObservation () : ObservationRecord = {
    WireFrame = UwRosV2.PlatformObservation.sampleFrame
    Positions = [| 0; 8; 28; 32 |]
    FeedbackIdIdentifier = 1234u
    JitterComm = 150u
    Voltage = 47.5f
    TemperatureMotor = 42.25f
}

let decodeObservation (data: byte array) : ObservationRecord option =
    if isNull data then None else
    let data = Array.copy data
    match UwRosV2.PlatformObservation.projectAt data data.Length 0 0 0 with
    | None -> None
    | Some (b_feedback_id_identifier, at_feedback_id_identifier) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 0 2 0 with
    | None -> None
    | Some (b_jitter_comm, at_jitter_comm) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 0 7 0 with
    | None -> None
    | Some (b_voltage, at_voltage) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 0 8 0 with
    | None -> None
    | Some (b_temperature_motor, at_temperature_motor) ->
    Some {
        WireFrame = data
        Positions = [| at_feedback_id_identifier; at_jitter_comm; at_voltage; at_temperature_motor |]
        FeedbackIdIdentifier = BitConverter.ToUInt32(BitConverter.GetBytes(b_feedback_id_identifier), 0)
        JitterComm = BitConverter.ToUInt32(BitConverter.GetBytes(b_jitter_comm), 0)
        Voltage = BitConverter.ToSingle(BitConverter.GetBytes(b_voltage), 0)
        TemperatureMotor = BitConverter.ToSingle(BitConverter.GetBytes(b_temperature_motor), 0)
    }

let encodeObservation (recVal: ObservationRecord) (dst: byte array) : int =
    let baseFrame = recVal.WireFrame
    if isNull dst || dst.Length < baseFrame.Length then -1 else
    Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length)
    let at0 = recVal.Positions.[0]
    let fb_feedback_id_identifier = BitConverter.GetBytes(recVal.FeedbackIdIdentifier)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_feedback_id_identifier)
    Array.Copy(fb_feedback_id_identifier, 0, dst, at0, 4)
    let at1 = recVal.Positions.[1]
    let fb_jitter_comm = BitConverter.GetBytes(recVal.JitterComm)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_jitter_comm)
    Array.Copy(fb_jitter_comm, 0, dst, at1, 4)
    let at2 = recVal.Positions.[2]
    let fb_voltage = BitConverter.GetBytes(recVal.Voltage)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_voltage)
    Array.Copy(fb_voltage, 0, dst, at2, 4)
    let at3 = recVal.Positions.[3]
    let fb_temperature_motor = BitConverter.GetBytes(recVal.TemperatureMotor)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_temperature_motor)
    Array.Copy(fb_temperature_motor, 0, dst, at3, 4)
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

type KortexBaseConfigClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.ConfigureServoingAndFaults(cmd: KortexServoingModeCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type KortexBaseCyclicClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.RefreshCyclicActuatorCmd(cmd: KortexCyclicActuatorCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type KortexGripperClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.SendGripperCommand(cmd: KortexGripperFingerCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type KortexFeedbackTelemetryClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.DecodeActuatorCyclicFeedback(cmd: KortexCyclicTelemetry, dst: byte array) : (uint32 * int) =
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
    ",ethcomm.Ethernet_Communication_BroadcastSendPacket,ethcomm.Ethernet_Communication_CloseCommunication,ethcomm.Ethernet_Communication_GetActiveDevice,ethcomm.Ethernet_Communication_GetDeviceCount,ethcomm.Ethernet_Communication_GetDevices,ethcomm.Ethernet_Communication_InitCommunication,ethcomm.Ethernet_Communication_InitCommunicationEthernet,ethcomm.Ethernet_Communication_InitDataStructures,ethcomm.Ethernet_Communication_OpenRS485_Activate,ethcomm.Ethernet_Communication_OpenRS485_Read,ethcomm.Ethernet_Communication_OpenRS485_Write,ethcomm.Ethernet_Communication_ScanForNewDevice,ethcomm.Ethernet_Communication_SendPacket,ethcomm.Ethernet_Communication_SendPacketList,ethcomm.Ethernet_Communication_SetActiveDevice,ethcommand.Ethernet_ActivateCollisionAutomaticAvoidance,ethcommand.Ethernet_ActivateExtraProtectionPinchingWrist,ethcommand.Ethernet_ActivateSingularityAutomaticAvoidance,ethcommand.Ethernet_ClearErrorLog,ethcommand.Ethernet_CloseAPI,ethcommand.Ethernet_EraseAllProtectionZones,ethcommand.Ethernet_EraseAllTrajectories,ethcommand.Ethernet_GetAPIVersion,ethcommand.Ethernet_GetActualTrajectoryInfo,ethcommand.Ethernet_GetActuatorAcceleration,ethcommand.Ethernet_GetActuatorsPosition,ethcommand.Ethernet_GetAllRobotIdentity,ethcommand.Ethernet_GetAngularCommand,ethcommand.Ethernet_GetAngularCurrent,ethcommand.Ethernet_GetAngularCurrentMotor,ethcommand.Ethernet_GetAngularForce,ethcommand.Ethernet_GetAngularForceGravityFree,ethcommand.Ethernet_GetAngularPosition,ethcommand.Ethernet_GetAngularTorqueCommand,ethcommand.Ethernet_GetAngularTorqueGravityEstimation,ethcommand.Ethernet_GetAngularVelocity,ethcommand.Ethernet_GetCartesianCommand,ethcommand.Ethernet_GetCartesianForce,ethcommand.Ethernet_GetCartesianPosition,ethcommand.Ethernet_GetClientConfigurations,"
    ",ethcommand.Ethernet_GetCodeVersion,ethcommand.Ethernet_GetCommandVelocity,ethcommand.Ethernet_GetControlMapping,ethcommand.Ethernet_GetControlType,ethcommand.Ethernet_GetDevValue,ethcommand.Ethernet_GetDevices,ethcommand.Ethernet_GetEndEffectorOffset,ethcommand.Ethernet_GetEthernetConfiguration,ethcommand.Ethernet_GetForcesInfo,ethcommand.Ethernet_GetGeneralInformations,ethcommand.Ethernet_GetGlobalTrajectoryInfo,ethcommand.Ethernet_GetGripperStatus,ethcommand.Ethernet_GetJoystickValue,ethcommand.Ethernet_GetPeripheralInventory,ethcommand.Ethernet_GetPositionCurrentActuators,ethcommand.Ethernet_GetProtectionZone,ethcommand.Ethernet_GetQuickStatus,ethcommand.Ethernet_GetRobotIdentity,ethcommand.Ethernet_GetSensorsInfo,ethcommand.Ethernet_GetSingularityVector,ethcommand.Ethernet_GetSpasmFilterValues,ethcommand.Ethernet_GetSystemError,ethcommand.Ethernet_GetSystemErrorCount,ethcommand.Ethernet_GetTrajectoryTorqueMode,ethcommand.Ethernet_InitAPI,ethcommand.Ethernet_InitEthernetAPI,ethcommand.Ethernet_InitFingers,ethcommand.Ethernet_MoveHome,ethcommand.Ethernet_ProgramFlash,ethcommand.Ethernet_RefresDevicesList,ethcommand.Ethernet_RestoreFactoryDefault,ethcommand.Ethernet_RunGravityZEstimationSequence,ethcommand.Ethernet_RunGravityZEstimationSequence7DOF,ethcommand.Ethernet_SendAdvanceTrajectory,ethcommand.Ethernet_SendAngularTorqueCommand,ethcommand.Ethernet_SendBasicTrajectory,ethcommand.Ethernet_SendCartesianForceCommand,ethcommand.Ethernet_SendJoystickCommand,ethcommand.Ethernet_SetActiveDevice,ethcommand.Ethernet_SetActiveDeviceEthernet,ethcommand.Ethernet_SetActuatorAddress,ethcommand.Ethernet_SetActuatorMaxVelocity,ethcommand.Ethernet_SetActuatorPID,ethcommand.Ethernet_SetActuatorPIDFilter,ethcommand.Ethernet_SetAngularControl,"
    ",ethcommand.Ethernet_SetAngularInertiaDamping,ethcommand.Ethernet_SetAngularTorqueMinMax,ethcommand.Ethernet_SetCartesianControl,ethcommand.Ethernet_SetCartesianForceMinMax,ethcommand.Ethernet_SetCartesianInertiaDamping,ethcommand.Ethernet_SetClientConfigurations,ethcommand.Ethernet_SetControlMapping,ethcommand.Ethernet_SetDefaultGravityParam,ethcommand.Ethernet_SetDevValue,ethcommand.Ethernet_SetEndEffectorOffset,ethcommand.Ethernet_SetEthernetConfiguration,ethcommand.Ethernet_SetFrameType,ethcommand.Ethernet_SetGravityManualInputParam,ethcommand.Ethernet_SetGravityOptimalZParam,ethcommand.Ethernet_SetGravityPayload,ethcommand.Ethernet_SetGravityType,ethcommand.Ethernet_SetGravityVector,ethcommand.Ethernet_SetJointZero,ethcommand.Ethernet_SetLocalMACAddress,ethcommand.Ethernet_SetModel,ethcommand.Ethernet_SetPositionLimitDistance,ethcommand.Ethernet_SetProtectionZone,ethcommand.Ethernet_SetRobotConfiguration,ethcommand.Ethernet_SetSerialNumber,ethcommand.Ethernet_SetSpasmFilterValues,ethcommand.Ethernet_SetSwitchThreshold,ethcommand.Ethernet_SetTorqueActuatorDamping,ethcommand.Ethernet_SetTorqueActuatorGain,ethcommand.Ethernet_SetTorqueBrake,ethcommand.Ethernet_SetTorqueCommandMax,ethcommand.Ethernet_SetTorqueControlType,ethcommand.Ethernet_SetTorqueDampingMax,ethcommand.Ethernet_SetTorqueErrorDeadband,ethcommand.Ethernet_SetTorqueErrorResend,ethcommand.Ethernet_SetTorqueFeedCurrent,ethcommand.Ethernet_SetTorqueFeedCurrentVoltage,ethcommand.Ethernet_SetTorqueFeedFilter,ethcommand.Ethernet_SetTorqueFeedVelocity,ethcommand.Ethernet_SetTorqueFeedVelocityUnderGain,ethcommand.Ethernet_SetTorqueFilterControlEffort,ethcommand.Ethernet_SetTorqueFilterError,ethcommand.Ethernet_SetTorqueFilterMeasuredTorque,ethcommand.Ethernet_SetTorqueFilterVelocity,"
    ",ethcommand.Ethernet_SetTorqueGain,ethcommand.Ethernet_SetTorqueGainMax,ethcommand.Ethernet_SetTorqueInactivityTimeActuator,ethcommand.Ethernet_SetTorqueInactivityTimeMainController,ethcommand.Ethernet_SetTorqueInactivityType,ethcommand.Ethernet_SetTorquePositionLimitDampingGain,ethcommand.Ethernet_SetTorquePositionLimitDampingMax,ethcommand.Ethernet_SetTorquePositionLimitRepulsGain,ethcommand.Ethernet_SetTorquePositionLimitRepulsMax,ethcommand.Ethernet_SetTorqueRateLimiter,ethcommand.Ethernet_SetTorqueRobotProtection,ethcommand.Ethernet_SetTorqueSafetyFactor,ethcommand.Ethernet_SetTorqueStaticFriction,ethcommand.Ethernet_SetTorqueStaticFrictionMax,ethcommand.Ethernet_SetTorqueVelocityLimitFilter,ethcommand.Ethernet_SetTorqueVibrationController,ethcommand.Ethernet_SetTorqueZero,ethcommand.Ethernet_StartControlAPI,ethcommand.Ethernet_StartCurrentLimitation,ethcommand.Ethernet_StartForceControl,ethcommand.Ethernet_StartRedundantJointNullSpaceMotion,ethcommand.Ethernet_StopControlAPI,ethcommand.Ethernet_StopCurrentLimitation,ethcommand.Ethernet_StopForceControl,ethcommand.Ethernet_StopRedundantJointNullSpaceMotion,ethcommand.Ethernet_SwitchTrajectoryTorque,usbcomm.BroadcastSendPacket,usbcomm.CloseCommunication,usbcomm.GetActiveDevice,usbcomm.GetDeviceCount,usbcomm.GetDevices,usbcomm.InitCommunication,usbcomm.InitCommunicationEthernet,usbcomm.InitDataStructures,usbcomm.OpenRS485_Activate,usbcomm.OpenRS485_Read,usbcomm.OpenRS485_Write,usbcomm.ScanForNewDevice,usbcomm.SendPacket,usbcomm.SendPacketList,usbcomm.SetActiveDevice,usbcommand.ActivateCollisionAutomaticAvoidance,usbcommand.ActivateExtraProtectionPinchingWrist,usbcommand.ActivateSingularityAutomaticAvoidance,usbcommand.ClearErrorLog,usbcommand.CloseAPI,usbcommand.EraseAllProtectionZones,"
    ",usbcommand.EraseAllTrajectories,usbcommand.GetAPIVersion,usbcommand.GetActualTrajectoryInfo,usbcommand.GetActuatorAcceleration,usbcommand.GetActuatorsPosition,usbcommand.GetAllRobotIdentity,usbcommand.GetAngularCommand,usbcommand.GetAngularCurrent,usbcommand.GetAngularCurrentMotor,usbcommand.GetAngularForce,usbcommand.GetAngularForceGravityFree,usbcommand.GetAngularPosition,usbcommand.GetAngularTorqueCommand,usbcommand.GetAngularTorqueGravityEstimation,usbcommand.GetAngularVelocity,usbcommand.GetCartesianCommand,usbcommand.GetCartesianForce,usbcommand.GetCartesianPosition,usbcommand.GetClientConfigurations,usbcommand.GetCodeVersion,usbcommand.GetCommandVelocity,usbcommand.GetControlMapping,usbcommand.GetControlType,usbcommand.GetDevValue,usbcommand.GetDevices,usbcommand.GetEndEffectorOffset,usbcommand.GetEthernetConfiguration,usbcommand.GetForcesInfo,usbcommand.GetGeneralInformations,usbcommand.GetGlobalTrajectoryInfo,usbcommand.GetGripperStatus,usbcommand.GetJoystickValue,usbcommand.GetPeripheralInventory,usbcommand.GetPositionCurrentActuators,usbcommand.GetProtectionZone,usbcommand.GetQuickStatus,usbcommand.GetRobotIdentity,usbcommand.GetSensorsInfo,usbcommand.GetSingularityVector,usbcommand.GetSpasmFilterValues,usbcommand.GetSystemError,usbcommand.GetSystemErrorCount,usbcommand.GetTrajectoryTorqueMode,usbcommand.InitAPI,usbcommand.InitEthernetAPI,usbcommand.InitFingers,usbcommand.MoveHome,usbcommand.ProgramFlash,usbcommand.RefresDevicesList,usbcommand.RestoreFactoryDefault,usbcommand.RunGravityZEstimationSequence,usbcommand.RunGravityZEstimationSequence7DOF,usbcommand.SendAdvanceTrajectory,usbcommand.SendAngularTorqueCommand,usbcommand.SendBasicTrajectory,usbcommand.SendCartesianForceCommand,usbcommand.SendJoystickCommand,usbcommand.SetActiveDevice,"
    ",usbcommand.SetActiveDeviceEthernet,usbcommand.SetActuatorAddress,usbcommand.SetActuatorMaxVelocity,usbcommand.SetActuatorPID,usbcommand.SetActuatorPIDFilter,usbcommand.SetAngularControl,usbcommand.SetAngularInertiaDamping,usbcommand.SetAngularTorqueMinMax,usbcommand.SetCartesianControl,usbcommand.SetCartesianForceMinMax,usbcommand.SetCartesianInertiaDamping,usbcommand.SetClientConfigurations,usbcommand.SetControlMapping,usbcommand.SetDefaultGravityParam,usbcommand.SetDevValue,usbcommand.SetEndEffectorOffset,usbcommand.SetEthernetConfiguration,usbcommand.SetFrameType,usbcommand.SetGravityManualInputParam,usbcommand.SetGravityOptimalZParam,usbcommand.SetGravityPayload,usbcommand.SetGravityType,usbcommand.SetGravityVector,usbcommand.SetJointZero,usbcommand.SetLocalMACAddress,usbcommand.SetModel,usbcommand.SetPositionLimitDistance,usbcommand.SetProtectionZone,usbcommand.SetRobotConfiguration,usbcommand.SetSerialNumber,usbcommand.SetSpasmFilterValues,usbcommand.SetSwitchThreshold,usbcommand.SetTorqueActuatorDamping,usbcommand.SetTorqueActuatorGain,usbcommand.SetTorqueBrake,usbcommand.SetTorqueCommandMax,usbcommand.SetTorqueControlType,usbcommand.SetTorqueDampingMax,usbcommand.SetTorqueErrorDeadband,usbcommand.SetTorqueErrorResend,usbcommand.SetTorqueFeedCurrent,usbcommand.SetTorqueFeedCurrentVoltage,usbcommand.SetTorqueFeedFilter,usbcommand.SetTorqueFeedVelocity,usbcommand.SetTorqueFeedVelocityUnderGain,usbcommand.SetTorqueFilterControlEffort,usbcommand.SetTorqueFilterError,usbcommand.SetTorqueFilterMeasuredTorque,usbcommand.SetTorqueFilterVelocity,usbcommand.SetTorqueGain,usbcommand.SetTorqueGainMax,usbcommand.SetTorqueInactivityTimeActuator,usbcommand.SetTorqueInactivityTimeMainController,usbcommand.SetTorqueInactivityType,usbcommand.SetTorquePositionLimitDampingGain,"
    ",usbcommand.SetTorquePositionLimitDampingMax,usbcommand.SetTorquePositionLimitRepulsGain,usbcommand.SetTorquePositionLimitRepulsMax,usbcommand.SetTorqueRateLimiter,usbcommand.SetTorqueRobotProtection,usbcommand.SetTorqueSafetyFactor,usbcommand.SetTorqueStaticFriction,usbcommand.SetTorqueStaticFrictionMax,usbcommand.SetTorqueVelocityLimitFilter,usbcommand.SetTorqueVibrationController,usbcommand.SetTorqueZero,usbcommand.StartControlAPI,usbcommand.StartCurrentLimitation,usbcommand.StartForceControl,usbcommand.StartRedundantJointNullSpaceMotion,usbcommand.StopControlAPI,usbcommand.StopCurrentLimitation,usbcommand.StopForceControl,usbcommand.StopRedundantJointNullSpaceMotion,usbcommand.SwitchTrajectoryTorque,Base/ActivateRobot,Base/ApplyQuickStop,Base/ChangePassword,Base/ClearFaults,Base/ComputeForwardKinematics,Base/ComputeInverseKinematics,Base/CreateUserProfile,Base/DeactivateRobot,Base/DeleteUserProfile,Base/ExecuteAction,Base/ExecuteWaypointTrajectory,Base/ExitRecoveryState,Base/FileRead,Base/FileSystemList,Base/FileWrite,Base/GetActuatorCount,Base/GetArmState,Base/GetCurrentOperatingMode,Base/GetFirmwareBundleVersions,Base/GetHandGuidingMode,Base/GetIPv4Configuration,Base/GetIPv4Information,Base/GetLastRecordedJointAngles,Base/GetMeasuredCartesianPose,Base/GetMeasuredJointAngles,Base/GetProductConfiguration,Base/GetServoingMode,Base/GetStorageList,Base/GetTrajectoryErrorReport,Base/GetUpdatingMode,Base/OnNotificationAcknowledgeActionTopic,Base/OnNotificationActionTopic,Base/OnNotificationArmStateTopic,Base/OnNotificationConfigurationChangeTopic,Base/OnNotificationControllerTopic,Base/OnNotificationEnablingDeviceTopic,Base/OnNotificationHandGuidingModeTopic,Base/OnNotificationMotionTopic,Base/OnNotificationOperatingModeTopic,Base/OnNotificationProgramRequestTopic,"
    ",Base/OnNotificationRobotEventTopic,Base/OnNotificationServoingModeTopic,Base/OnNotificationUpdatingModeTopic,Base/PauseAction,Base/ReadAllUserProfiles,Base/ReadAllUserRoles,Base/ReadAllUsers,Base/ReadUserProfile,Base/Reboot,Base/ResumeAction,Base/SelectOperatingMode,Base/SendJointSpeedsCommand,Base/SendJointSpeedsJoystickCommand,Base/SendSelectedJointSpeedCommand,Base/SendSelectedJointSpeedJoystickCommand,Base/SendTwistCommand,Base/SendTwistJoystickCommand,Base/SetHandGuidingMode,Base/SetServoingMode,Base/SetUpdatingMode,Base/Stop,Base/StopAction,Base/Unsubscribe,Base/UpdateUserProfile,Base/ValidateWaypointList,BaseCyclic/Refresh,BaseCyclic/RefreshFeedback,ControlConfig/GetAllCollisionDetectionLimits,ControlConfig/GetAllEnergyLimits,ControlConfig/GetArmSpeedFactor,ControlConfig/GetCartesianReferenceFrame,ControlConfig/GetCollisionDetectionRangesList,ControlConfig/GetControlMode,ControlConfig/GetDesiredSpeeds,ControlConfig/GetEnergyLimitsRangesList,ControlConfig/GetGravityVector,ControlConfig/GetKinematicHardLimits,ControlConfig/GetLockedCartesianAxes,ControlConfig/GetPayloadInformation,ControlConfig/GetTcpTranslationSpeedSaturation,ControlConfig/GetToolConfiguration,ControlConfig/OnNotificationArmSpeedFactorTopic,ControlConfig/OnNotificationControlConfigurationTopic,ControlConfig/OnNotificationControlModeTopic,ControlConfig/ResetExternalWrenchFromFTSensor,ControlConfig/ResetGravityVector,ControlConfig/ResetPayloadInformation,ControlConfig/SetAllCollisionDetectionLimits,ControlConfig/SetAllEnergyLimits,ControlConfig/SetArmSpeedFactor,ControlConfig/SetCartesianReferenceFrame,ControlConfig/SetDesiredAngularTwist,ControlConfig/SetDesiredJointSpeeds,ControlConfig/SetDesiredLinearTwist,ControlConfig/SetGravityVector,ControlConfig/SetLockedCartesianAxes,"
    ",ControlConfig/SetPayloadInformation,ControlConfig/Unsubscribe,ControlConfig/ZeroExternalWrenchFromFTSensor,ControllerDevices/Unsubscribe,DeviceConfig/GetBootloaderVersion,DeviceConfig/GetDeviceType,DeviceConfig/GetFirmwareVersion,DeviceConfig/GetMACAddress,DeviceConfig/GetModelNumber,DeviceConfig/GetPartNumber,DeviceConfig/GetPartNumberRevision,DeviceConfig/GetSerialNumber,DeviceManager/ReadAllDevices,EditingContext/SetEditingContext,EditingContext/UnsetEditingContext,EventBroker/ClearAllEvents,EventBroker/ClearEvent,EventBroker/GetEvents,EventBroker/LogEvent,EventBroker/LogEvents,EventBroker/OnNotificationEventTopic,EventBroker/Unsubscribe,IndustrialIO/ClearFaults,IndustrialIO/GetAllAnalogIOInfo,IndustrialIO/GetAllDigitalInputInfo,IndustrialIO/GetAllDigitalOutputInfo,IndustrialIO/GetAnalogIOConfiguration,IndustrialIO/GetAnalogIOInfo,IndustrialIO/GetDigitalInputConfiguration,IndustrialIO/GetDigitalInputInfo,IndustrialIO/GetDigitalOutputConfiguration,IndustrialIO/GetDigitalOutputInfo,IndustrialIO/OnNotificationAnalogIOChangeTopic,IndustrialIO/OnNotificationDigitalInputChangeTopic,IndustrialIO/OnNotificationDigitalOutputChangeTopic,IndustrialIO/OnNotificationWristAnalogIOChangeTopic,IndustrialIO/SetAnalogIOConfiguration,IndustrialIO/SetAnalogValue,IndustrialIO/SetDigitalInputConfiguration,IndustrialIO/SetDigitalOutputConfiguration,IndustrialIO/SetDigitalOutputHighState,IndustrialIO/SetDigitalOutputLowState,IndustrialIO/Unsubscribe,Modbus/CloseConnection,Modbus/InitConnection,Modbus/ReadCoils,Modbus/ReadDiscreteInputs,Modbus/ReadHoldingRegisters,Modbus/ReadInputRegisters,Modbus/WriteMultipleCoils,Modbus/WriteMultipleHoldRegisters,Modbus/WriteSingleCoil,Modbus/WriteSingleHoldRegister,Plugin/GetActionTypes,Plugin/GetConfiguration,Plugin/GetConfigurationSchema,"
    ",Plugin/GetFeedback,Plugin/GetFeedbackSchema,Plugin/GetMetaData,Plugin/GetStatus,Plugin/GetVisualizers,Plugin/OnNotificationActionTopic,Plugin/OnNotificationConfigurationChangeTopic,Plugin/OnNotificationInfoChangeTopic,Plugin/OnNotificationStateTopic,Plugin/PauseAction,Plugin/ResetConfiguration,Plugin/ResumeAction,Plugin/SetConfiguration,Plugin/StartAction,Plugin/StopAction,Plugin/Unsubscribe,PluginManager/GetPluginInfo,PluginManager/GetPluginsList,PluginManager/LaunchPlugin,PluginManager/OnNotificationPluginInstallationTopic,PluginManager/OnNotificationPluginUpdatedTopic,PluginManager/ShutDownAllPlugins,PluginManager/ShutDownPlugin,PluginManager/Unsubscribe,ProgramRunner/CreateProgram,ProgramRunner/DeleteProgram,ProgramRunner/ExportProgram,ProgramRunner/GetStatus,ProgramRunner/ImportProgram,ProgramRunner/MigrateAllPrograms,ProgramRunner/MigrateProgram,ProgramRunner/OnNotificationConfigurationChangeTopic,ProgramRunner/OnNotificationExecutionEventTopic,ProgramRunner/OnNotificationStateChangeTopic,ProgramRunner/OnNotificationStatusChangeTopic,ProgramRunner/Pause,ProgramRunner/ReadAllPrograms,ProgramRunner/ReadProgram,ProgramRunner/Resume,ProgramRunner/Start,ProgramRunner/StartActions,ProgramRunner/Stop,ProgramRunner/Unsubscribe,ProgramRunner/UpdateProgram,ProgramRunner/ValidateProgram,ProtectionZone/CreateProtectionZone,ProtectionZone/DeleteProtectionZone,ProtectionZone/GetToolSphere,ProtectionZone/OnNotificationProtectionZoneChangeTopic,ProtectionZone/OnNotificationToolSphereChangeTopic,ProtectionZone/ReadAllProtectionZones,ProtectionZone/ReadProtectionZone,ProtectionZone/SetToolSphere,ProtectionZone/Unsubscribe,ProtectionZone/UpdateProtectionZone,SafetyControlUnitConfig/Unsubscribe,SafetyFunctions/GetAllElbowSpeedLimit,SafetyFunctions/GetAllJointPositionLimits,"
    ",SafetyFunctions/GetAllJointSpeedLimit,SafetyFunctions/GetAllTcpSpeedLimits,SafetyFunctions/GetElbowSpeedLimit,SafetyFunctions/GetJointPositionLimits,SafetyFunctions/GetJointSpeedLimit,SafetyFunctions/GetProtectiveStopStatus,SafetyFunctions/GetSafetyFunctionsLimits,SafetyFunctions/GetSafetyFunctionsLimitsRange,SafetyFunctions/GetSafetyFunctionsStatus,SafetyFunctions/GetSafetySystemMode,SafetyFunctions/GetTcpSpeedLimits,SafetyFunctions/OnNotificationProtectiveStopChangeTopic,SafetyFunctions/OnNotificationSafetyFunctionChangeTopic,SafetyFunctions/OnNotificationSafetyModeChangeTopic,SafetyFunctions/SetAllElbowSpeedLimit,SafetyFunctions/SetAllJointPositionLimits,SafetyFunctions/SetAllJointSpeedLimit,SafetyFunctions/SetAllTcpSpeedLimits,SafetyFunctions/SetElbowSpeedLimit,SafetyFunctions/SetJointPositionLimits,SafetyFunctions/SetJointSpeedLimit,SafetyFunctions/SetSafetySystemMode,SafetyFunctions/SetTcpSpeedLimits,SafetyFunctions/Unsubscribe,SafetyIO/GetAllSafetyIOConfiguration,SafetyIO/GetSafetyIOConfiguration,SafetyIO/GetSafetyIOStatus,SafetyIO/OnNotificationSafetyIOChangeTopic,SafetyIO/SetAllSafetyIOConfiguration,SafetyIO/SetSafetyIOConfiguration,SafetyIO/Unsubscribe,Session/AddTemporaryUserRole,Session/CloseSession,Session/CreateSession,Session/GetConnections,Session/KeepAlive,Session/RemoveTemporaryUserRole,ToolManager/CreateCustomTool,ToolManager/DeleteCustomTool,ToolManager/GetActiveToolInformationList,ToolManager/GetAllToolsInformation,ToolManager/GetToolInformation,ToolManager/OnNotificationActiveToolInformationChangedTopic,ToolManager/OnNotificationToolInformationTopic,ToolManager/SelectActiveToolList,ToolManager/Unsubscribe,ToolManager/UpdateToolInformation,ToolPlugin/GetToolFeedback,ToolPlugin/GetToolInformation,ToolPlugin/GetToolsInformation,ToolPlugin/Jog,"
    ",ToolPlugin/MoveRelative,ToolPlugin/OnNotificationToolInformationTopic,ToolPlugin/Unsubscribe,VariableManager/CreateNamespace,VariableManager/DeleteNamespace,VariableManager/DeleteVariable,VariableManager/GetAllNamespaces,VariableManager/GetAllVariableJsonSchemas,VariableManager/GetAllVariables,VariableManager/GetVariable,VariableManager/Interpolate,VariableManager/OnNotificationVariableChangeTopic,VariableManager/OnNotificationVariableJsonSchemasChangedTopic,VariableManager/SetVariable,VariableManager/Unsubscribe,WristConfigC61/ClearFaults,WristConfigC61/GetAllAnalogIOInfo,WristConfigC61/GetAllDigitalIOInfo,WristConfigC61/GetAnalogIOConfiguration,WristConfigC61/GetAnalogIOInfo,WristConfigC61/GetArmSerialNumber,WristConfigC61/GetDigitalIOConfiguration,WristConfigC61/GetDigitalIOInfo,WristConfigC61/GetPowerSupply24VState,WristConfigC61/GetRS485Configuration,WristConfigC61/SetAnalogIOConfiguration,WristConfigC61/SetAnalogValue,WristConfigC61/SetDigitalIOConfiguration,WristConfigC61/SetDigitalOutputHighState,WristConfigC61/SetDigitalOutputLowState,WristConfigC61/SetPowerSupply24VState,WristConfigC61/SetRS485Configuration,"
|]
let private nativeGroupChunks : string array = [|
    ",kinova_classic,kinova_cyclic,vendor_native,"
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
