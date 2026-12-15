# Complete flexiv Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.
import wros_platform_obs

const ExtensionModule* = "uwvm_ros_v2.platform_extension.flexiv.v1"
const DefaultVersion* = 131328'u32
const DefaultProfileId* = 4005340290'u32
const HasProfile* = true
const HasRt* = false
const BigEndianCdrFlag* = 1'u64 shl 32
const RmwBufferFlag* = 1'u64 shl 33
const WireTypeCount* = 80
const ProfileCount* = 38
const OfficialRecordCount* = 80
const OfficialConstantCount* = 34
const RouteCount* = 4915
const RouteSampleCount* = 16
const FeedbackRouteCount* = 977
const CommandRouteCount* = 3938
const RtOpCount* = 0
const NativeMethodCount* = 55

const PROFILE_FOXY_HEAD_0_9_0* = 1266375369'u32
const PROFILE_FOXY_0_6_0* = 1190304571'u32
const PROFILE_FOXY_0_6_1* = 1173526952'u32
const PROFILE_FOXY_0_7_0* = 1612016852'u32
const PROFILE_FOXY_0_8_0* = 3464912213'u32
const PROFILE_FOXY_0_9_0* = 3886624494'u32
const PROFILE_HUMBLE_V1_HEAD_1_9_4* = 1920793017'u32
const PROFILE_HUMBLE_0_10_0* = 2516920271'u32
const PROFILE_HUMBLE_0_8_0* = 1324895238'u32
const PROFILE_HUMBLE_0_9_1* = 3570721210'u32
const PROFILE_HUMBLE_1_4_0* = 1633839325'u32
const PROFILE_HUMBLE_1_5_0* = 1508325206'u32
const PROFILE_HUMBLE_1_5_1* = 1525102825'u32
const PROFILE_HUMBLE_1_6_0* = 3066256519'u32
const PROFILE_HUMBLE_1_7_0* = 2956307872'u32
const PROFILE_HUMBLE_1_8_0* = 353748297'u32
const PROFILE_HUMBLE_1_9_0* = 775460578'u32
const PROFILE_HUMBLE_1_9_1* = 792238197'u32
const PROFILE_HUMBLE_1_9_3* = 758682959'u32
const PROFILE_HUMBLE_1_9_4* = 708350102'u32
const PROFILE_HUMBLE_2_0_0* = 3154917560'u32
const PROFILE_HUMBLE_2_1_0* = 585670047'u32
const PROFILE_JAZZY_V1_HEAD_1_9_4* = 2661580080'u32
const PROFILE_JAZZY_1_8_0* = 3577699592'u32
const PROFILE_JAZZY_1_9_0* = 998109487'u32
const PROFILE_JAZZY_1_9_1* = 981331868'u32
const PROFILE_JAZZY_1_9_3* = 1014887106'u32
const PROFILE_JAZZY_1_9_4* = 930999011'u32
const PROFILE_JAZZY_2_0_0* = 1436092777'u32
const PROFILE_JAZZY_2_1_0* = 4005340290'u32
const PROFILE_LYRICAL_V1_HEAD_1_9_4* = 84290'u32
const PROFILE_LYRICAL_1_9_4* = 373838385'u32
const PROFILE_MAIN_HEAD_0_10_0* = 284276998'u32
const PROFILE_NOETIC_0_10_0* = 3574946932'u32
const PROFILE_NOETIC_0_6_1* = 1762553342'u32
const PROFILE_NOETIC_0_7_0* = 53611178'u32
const PROFILE_NOETIC_0_8_0* = 2634148287'u32
const PROFILE_NOETIC_0_9_0* = 3055860568'u32
const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS* = 120001644'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT* = 190631043'u32
const WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_SENDGOAL_RESPONSE* = 197772519'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE* = 233314272'u32
const WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_FEEDBACKMESSAGE* = 278190254'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3* = 330273489'u32
const WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND* = 386927652'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED* = 400168000'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL* = 406361709'u32
const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE* = 444847766'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE* = 504552599'u32
const WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GETRESULT_REQUEST* = 584285883'u32
const WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_SENDGOAL_REQUEST* = 619031929'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE* = 674125851'u32
const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE* = 856739846'u32
const WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_RESULT* = 946705105'u32
const WIRE_TYPE_FLEXIV_RDK_SRV_INVOKE_REQUEST* = 953873090'u32
const WIRE_TYPE_FLEXIV_RDK_MSG_JOINTTORQUECOMMAND* = 962767339'u32
const WIRE_TYPE_STD_MSGS_MSG_HEADER* = 1051438685'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST* = 1082430533'u32
const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE* = 1127843338'u32
const WIRE_TYPE_FLEXIV_RDK_MSG_ROBOTSTATE* = 1358283133'u32
const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE* = 1385888647'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE* = 1403995258'u32
const WIRE_TYPE_FLEXIV_MSGS_MSG_ROBOTSTATES* = 1457557399'u32
const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY* = 1468727807'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT* = 1571244019'u32
const WIRE_TYPE_FLEXIV_RDK_MSG_CARTESIANCOMMAND* = 1733319775'u32
const WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GETRESULT_RESPONSE* = 1788634425'u32
const WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GETRESULT_REQUEST* = 1797818901'u32
const WIRE_TYPE_FLEXIV_RDK_MSG_JOINTPOSITIONCOMMANDS* = 1860562381'u32
const WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_RESULT* = 1896446479'u32
const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT* = 2062206021'u32
const WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION* = 2076999440'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST* = 2078656193'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT* = 2159287147'u32
const WIRE_TYPE_FLEXIV_RDK_MSG_ROBOTSTATES* = 2162092298'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST* = 2164356777'u32
const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY* = 2170580265'u32
const WIRE_TYPE_FLEXIV_MSGS_MSG_MODE* = 2190926896'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH* = 2294980202'u32
const WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_FEEDBACKMESSAGE* = 2338475580'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK* = 2443909577'u32
const WIRE_TYPE_FLEXIV_RDK_MSG_JOINTPOSITIONCOMMAND* = 2454548332'u32
const WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST* = 2478991880'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST* = 2481692989'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE* = 2612483939'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL* = 2709551861'u32
const WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GETRESULT_RESPONSE* = 2710083051'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST* = 2728878210'u32
const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME* = 2749373673'u32
const WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_SENDGOAL_RESPONSE* = 2792403301'u32
const WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE* = 2793640100'u32
const WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GOAL* = 2814043129'u32
const WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE* = 2818941008'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED* = 2848275800'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED* = 2868157576'u32
const WIRE_TYPE_STD_MSGS_MSG_BOOL* = 2889004680'u32
const WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_FEEDBACK* = 2896592893'u32
const WIRE_TYPE_FLEXIV_MSGS_MSG_JOINTPOSVEL* = 2917857312'u32
const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST* = 2975255862'u32
const WIRE_TYPE_FLEXIV_MSGS_MSG_DIGITAL* = 3018271517'u32
const WIRE_TYPE_FLEXIV_RDK_SRV_INVOKE_RESPONSE* = 3423280686'u32
const WIRE_TYPE_FLEXIV_RDK_MSG_CARTESIANCOMMANDS* = 3481344324'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE* = 3490289368'u32
const WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GOAL* = 3495628699'u32
const WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE* = 3505427558'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION* = 3542516987'u32
const WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO* = 3610239674'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM* = 3634546013'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE* = 3637406015'u32
const WIRE_TYPE_FLEXIV_MSGS_MSG_GPIOSTATES* = 3644633318'u32
const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY* = 3690838273'u32
const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT* = 3732943991'u32
const WIRE_TYPE_FLEXIV_RDK_MSG_JOINTTORQUECOMMANDS* = 3998284360'u32
const WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID* = 4013926049'u32
const WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_FEEDBACK* = 4103074159'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK* = 4103457345'u32
const WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_SENDGOAL_REQUEST* = 4120596831'u32
const WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST* = 4123542794'u32
const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED* = 6'i32
const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED* = 1'i32
const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED* = 5'i32
const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING* = 3'i32
const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING* = 2'i32
const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED* = 4'i32
const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN* = 0'i32
const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED* = 3'i32
const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE* = 0'i32
const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED* = 1'i32
const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID* = 2'i32
const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED* = -5'i32
const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL* = -1'i32
const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS* = -2'i32
const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP* = -3'i32
const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED* = -4'i32
const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL* = 0'i32
const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION* = 5'i32
const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION* = 4'i32
const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS* = 1'i32
const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS* = 2'i32
const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS* = 3'i32
const CONST_FLEXIV_MSGS_MSG_MODE_MODE_IDLE* = 0'i32
const CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_CARTESIAN_MOTION_FORCE* = 9'i32
const CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_JOINT_IMPEDANCE* = 3'i32
const CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_JOINT_POSITION* = 5'i32
const CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_PLAN_EXECUTION* = 6'i32
const CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_PRIMITIVE_EXECUTION* = 7'i32
const CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_SUPER_PRIMITIVE* = 10'i32
const CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_CARTESIAN_MOTION_FORCE* = 8'i32
const CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_IMPEDANCE* = 2'i32
const CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_POSITION* = 4'i32
const CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_TORQUE* = 1'i32
const CONST_FLEXIV_MSGS_MSG_MODE_MODE_UNKNOWN* = -1'i32

const OfficialRecordChunks = [
  ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/action/GripperCommand_Feedback,control_msgs/action/GripperCommand_FeedbackMessage,control_msgs/action/GripperCommand_GetResult_Request,control_msgs/action/GripperCommand_GetResult_Response,control_msgs/action/GripperCommand_Goal,control_msgs/action/GripperCommand_Result,control_msgs/action/GripperCommand_SendGoal_Request,control_msgs/action/GripperCommand_SendGoal_Response,control_msgs/msg/GripperCommand,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,control_msgs/msg/JointTrajectoryControllerState,control_msgs/srv/QueryTrajectoryState_Request,control_msgs/srv/QueryTrajectoryState_Response,flexiv_msgs/action/Grasp_Feedback,flexiv_msgs/action/Grasp_FeedbackMessage,flexiv_msgs/action/Grasp_GetResult_Request,flexiv_msgs/action/Grasp_GetResult_Response,flexiv_msgs/action/Grasp_Goal,flexiv_msgs/action/Grasp_Result,flexiv_msgs/action/Grasp_SendGoal_Request,flexiv_msgs/action/Grasp_SendGoal_Response,flexiv_msgs/action/Move_Feedback,flexiv_msgs/action/Move_FeedbackMessage,flexiv_msgs/action/Move_GetResult_Request,flexiv_msgs/action/Move_GetResult_Response,flexiv_msgs/action/Move_Goal,",
  ",flexiv_msgs/action/Move_Result,flexiv_msgs/action/Move_SendGoal_Request,flexiv_msgs/action/Move_SendGoal_Response,flexiv_msgs/msg/Digital,flexiv_msgs/msg/GPIOStates,flexiv_msgs/msg/JointPosVel,flexiv_msgs/msg/Mode,flexiv_msgs/msg/RobotStates,flexiv_rdk/msg/CartesianCommand,flexiv_rdk/msg/CartesianCommands,flexiv_rdk/msg/JointPositionCommand,flexiv_rdk/msg/JointPositionCommands,flexiv_rdk/msg/JointTorqueCommand,flexiv_rdk/msg/JointTorqueCommands,flexiv_rdk/msg/RobotState,flexiv_rdk/msg/RobotStates,flexiv_rdk/srv/Invoke_Request,flexiv_rdk/srv/Invoke_Response,geometry_msgs/msg/Point,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseStamped,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistStamped,geometry_msgs/msg/Vector3,geometry_msgs/msg/Wrench,geometry_msgs/msg/WrenchStamped,sensor_msgs/msg/JointState,std_msgs/msg/Bool,std_msgs/msg/Header,std_srvs/srv/Trigger_Request,std_srvs/srv/Trigger_Response,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,",
]
const RouteChunks = [
  ",/dynamic_joint_states,/external_wrench_in_base_broadcaster/external_wrench_in_base,/external_wrench_in_tcp_broadcaster/external_wrench_in_tcp,/force_torque_sensor_broadcaster/wrench,/joint_states,/rdk/getRobotStates,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rdk/Gripper/getGripperStates,/rdk/Gripper/grasp,/rdk/Gripper/move,/rdk/Gripper/stop,/rdk/Model/getCoriolisForce,",
]
const FeedbackRouteChunks = [
  ",/dynamic_joint_states,/external_wrench_in_base_broadcaster/external_wrench_in_base,/external_wrench_in_tcp_broadcaster/external_wrench_in_tcp,/force_torque_sensor_broadcaster/wrench,/joint_states,/rdk/getRobotStates,",
]
const CommandRouteChunks = [
  ",/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rdk/Gripper/getGripperStates,/rdk/Gripper/grasp,/rdk/Gripper/move,/rdk/Gripper/stop,/rdk/Model/getCoriolisForce,",
]

proc wrosChunkContains(chunks: openArray[string], name: string): bool =
  if name.len == 0: return false
  for k in 0 ..< name.len:
    if name[k] == ',': return false
  for ch in chunks:
    if ch.len < name.len + 2: continue
    for pos in 0 ..< ch.len - name.len - 1:
      if ch[pos] == ',' and ch[pos + 1 + name.len] == ',':
        var ok = true
        for k in 0 ..< name.len:
          if ch[pos + 1 + k] != name[k]:
            ok = false
            break
        if ok: return true
  false

proc hasOfficialRecord*(name: string): bool = wrosChunkContains(OfficialRecordChunks, name)
proc hasRoute*(endpoint: string): bool = wrosChunkContains(RouteChunks, endpoint)
proc routeRole*(endpoint: string): string =
  if wrosChunkContains(FeedbackRouteChunks, endpoint): return "feedback"
  if wrosChunkContains(CommandRouteChunks, endpoint): return "command"
  ""
proc agpPageCount*(totalLen: uint64, pageCap: uint32): uint64 =
  if totalLen == 0'u64 or pageCap == 0'u32: return 0'u64
  let c = uint64(pageCap)
  (totalLen - 1'u64) div c + 1'u64

proc rtOpName*(typeId: uint32): string =
  ""

type AgpPage* = object
  flags*: uint32
  totalLen*: uint64
  pageOffset*: uint32
  pageLen*: uint32
  payload*: seq[byte]

proc agpEncodePage*(flags: uint32, totalLen: uint64, pageOffset: uint32, payload: openArray[byte], outBuf: var openArray[byte]): int =
  if uint64(payload.len) > 0xffffffff'u64: return 0
  if uint64(pageOffset) + uint64(payload.len) > totalLen: return 0
  if uint64(outBuf.len) < 24'u64 + uint64(payload.len): return 0
  outBuf[0] = 0x41'u8; outBuf[1] = 0x47'u8; outBuf[2] = 0x50'u8; outBuf[3] = 0x01'u8
  for i in 0 ..< 4: outBuf[4 + i] = uint8((flags shr (8 * i)) and 0xff'u32)
  for i in 0 ..< 8: outBuf[8 + i] = uint8((totalLen shr (8 * i)) and 0xff'u64)
  for i in 0 ..< 4: outBuf[16 + i] = uint8((pageOffset shr (8 * i)) and 0xff'u32)
  let plen = uint32(payload.len)
  for i in 0 ..< 4: outBuf[20 + i] = uint8((plen shr (8 * i)) and 0xff'u32)
  for i in 0 ..< payload.len: outBuf[24 + i] = payload[i]
  24 + payload.len

proc agpDecodePage*(frame: openArray[byte], pageOut: var AgpPage): bool =
  if frame.len < 24 or frame[0] != 0x41'u8 or frame[1] != 0x47'u8 or frame[2] != 0x50'u8 or frame[3] != 0x01'u8: return false
  var fl = 0'u32; var tl = 0'u64; var off = 0'u32; var pl = 0'u32
  for i in 0 ..< 4: fl = fl or (uint32(frame[4 + i]) shl (8 * i))
  for i in 0 ..< 8: tl = tl or (uint64(frame[8 + i]) shl (8 * i))
  for i in 0 ..< 4: off = off or (uint32(frame[16 + i]) shl (8 * i))
  for i in 0 ..< 4: pl = pl or (uint32(frame[20 + i]) shl (8 * i))
  if 24'u64 + uint64(pl) != uint64(frame.len): return false
  if uint64(off) + uint64(pl) > tl: return false
  var pay: seq[byte] = @[]
  for i in 24 ..< frame.len: pay.add(frame[i])
  pageOut = AgpPage(flags: fl, totalLen: tl, pageOffset: off, pageLen: pl, payload: pay)
  true

{.emit: "#include <stdint.h>".}
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.flexiv.v1"), import_name("version"))) extern uint32_t uwrosv2_nim_plat_flexiv_version(void);""".}
proc rawVersionImpl(): uint32 {.importc: "uwrosv2_nim_plat_flexiv_version", cdecl.}
proc rawVersion*(): uint32 {.cdecl.} = rawVersionImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.flexiv.v1"), import_name("profile"))) extern uint32_t uwrosv2_nim_plat_flexiv_profile(void);""".}
proc rawProfileImpl(): uint32 {.importc: "uwrosv2_nim_plat_flexiv_profile", cdecl.}
proc rawProfile*(): uint32 {.cdecl.} = rawProfileImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.flexiv.v1"), import_name("wire.encode"))) extern uint32_t uwrosv2_nim_plat_flexiv_wire_encode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawEncodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_flexiv_wire_encode", cdecl.}
proc rawEncode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawEncodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.flexiv.v1"), import_name("wire.decode"))) extern uint32_t uwrosv2_nim_plat_flexiv_wire_decode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawDecodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_flexiv_wire_decode", cdecl.}
proc rawDecode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawDecodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.flexiv.v1"), import_name("feedback.submit"))) extern uint32_t uwrosv2_nim_plat_flexiv_feedback_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_flexiv_feedback_submit", cdecl.}
proc rawFeedbackSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.flexiv.v1"), import_name("feedback.take"))) extern uint32_t uwrosv2_nim_plat_flexiv_feedback_take(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackTakeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_flexiv_feedback_take", cdecl.}
proc rawFeedbackTake*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackTakeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.flexiv.v1"), import_name("command.submit"))) extern uint32_t uwrosv2_nim_plat_flexiv_command_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_flexiv_command_submit", cdecl.}
proc rawCommandSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.flexiv.v1"), import_name("command.result"))) extern uint32_t uwrosv2_nim_plat_flexiv_command_result(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandResultImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_flexiv_command_result", cdecl.}
proc rawCommandResult*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandResultImpl(a0, a1, a2, a3, a4, a5, a6)

type
  ObservationRecord* = object
    wire: array[9, byte]
    positions: array[2, int]
    wireSize: int
    pin*: uint8
    state*: bool
  RobotClient* = object
    memoryIndex*: uint32
    capability*: uint64

proc sampleObservation*(): ObservationRecord =
  result.pin = uint8(6)
  result.state = true

proc decodeObservation*(data: openArray[byte], recOut: var ObservationRecord): bool =
  if data.len > recOut.wire.len: return false
  recOut.wireSize = data.len
  for i in 0 ..< data.len: recOut.wire[i] = data[i]
  var v_pin: uint8
  if not read_pin(data, v_pin, addr recOut.positions[0]): return false
  recOut.pin = v_pin
  var v_state: bool
  if not read_state(data, v_state, addr recOut.positions[1]): return false
  recOut.state = v_state
  return true

proc encodeObservation*(rec: ObservationRecord, outBuf: var openArray[byte]): int =
  let size = if rec.wireSize == 0: sampleFrame.len else: rec.wireSize
  if outBuf.len < size: return 0
  for i in 0 ..< size: outBuf[i] = if rec.wireSize == 0: sampleFrame[i] else: rec.wire[i]
  let at0 = if rec.wireSize == 0: 4 else: rec.positions[0]
  outBuf[at0] = cast[uint8](rec.pin)
  let at1 = if rec.wireSize == 0: 5 else: rec.positions[1]
  outBuf[at1] = if rec.state: 1'u8 else: 0'u8
  return size

proc driverEncodeCommand*(sequence: uint64, payload: openArray[byte], outBuf: var openArray[byte]): int =
  if outBuf.len < 8 or payload.len > outBuf.len - 8: return 0
  for i in 0 ..< 8: outBuf[i] = uint8((sequence shr (8 * i)) and 0xff'u64)
  for i in 0 ..< payload.len: outBuf[8 + i] = payload[i]
  return 8 + payload.len

proc driverDecodeFeedback*(frame: openArray[byte], seqOut: var uint64, payloadOut: var seq[byte]): bool =
  if frame.len < 8: return false
  var sq = 0'u64
  for i in 0 ..< 8: sq = sq or (uint64(frame[i]) shl (8 * i))
  seqOut = sq
  payloadOut = @[]
  for i in 8 ..< frame.len: payloadOut.add(frame[i])
  return true

proc initRobotClient*(memoryIndex: uint32 = 0'u32, capability: uint64 = 0'u64): RobotClient =
  RobotClient(memoryIndex: memoryIndex, capability: capability)

proc version*(c: RobotClient): uint32 = rawVersion()
proc profile*(c: RobotClient): uint32 = rawProfile()

proc encodeWire*(c: RobotClient, typeId: uint32, bigEndian: bool, src: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if src.len > 0: cast[uint64](unsafeAddr src[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  let sel = uint64(typeId) or (if bigEndian: BigEndianCdrFlag else: 0'u64)
  if c.memoryIndex != 0: return 22
  rawEncode(sel, c.memoryIndex, sp, uint64(src.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc decodeWire*(c: RobotClient, typeId: uint32, rmwBuffer: bool, src: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if src.len > 0: cast[uint64](unsafeAddr src[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  let sel = uint64(typeId) or (if rmwBuffer: RmwBufferFlag else: 0'u64)
  if c.memoryIndex != 0: return 22
  rawDecode(sel, c.memoryIndex, sp, uint64(src.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc feedbackSubmit*(c: RobotClient, req: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if req.len > 0: cast[uint64](unsafeAddr req[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  if c.memoryIndex != 0: return 22
  rawFeedbackSubmit(c.capability, c.memoryIndex, sp, uint64(req.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc feedbackTake*(c: RobotClient, req: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if req.len > 0: cast[uint64](unsafeAddr req[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  if c.memoryIndex != 0: return 22
  rawFeedbackTake(c.capability, c.memoryIndex, sp, uint64(req.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc commandSubmit*(c: RobotClient, req: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if req.len > 0: cast[uint64](unsafeAddr req[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  if c.memoryIndex != 0: return 22
  rawCommandSubmit(c.capability, c.memoryIndex, sp, uint64(req.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc commandResult*(c: RobotClient, req: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if req.len > 0: cast[uint64](unsafeAddr req[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  if c.memoryIndex != 0: return 22
  rawCommandResult(c.capability, c.memoryIndex, sp, uint64(req.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc submitCommandSeq*(c: RobotClient, seq: uint64, payload: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  if payload.len > 512: return 22'u32
  var env: array[520, byte]
  let n = driverEncodeCommand(seq, payload, env)
  if n <= 0: return 22'u32
  c.commandSubmit(env[0 ..< n], dst, writtenOut)

proc submitFeedbackSeq*(c: RobotClient, seq: uint64, payload: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  if payload.len > 512: return 22'u32
  var env: array[520, byte]
  let n = driverEncodeCommand(seq, payload, env)
  if n <= 0: return 22'u32
  c.feedbackSubmit(env[0 ..< n], dst, writtenOut)

proc encodeObservationWire*(c: RobotClient, rec: ObservationRecord, typeId: uint32, bigEndian: bool, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var raw: array[9, byte]
  let n = encodeObservation(rec, raw)
  if n <= 0: return 22'u32
  c.encodeWire(typeId, bigEndian, raw[0 ..< n], dst, writtenOut)

const DomainDof* = 7
const DomainControlHz* = 1000'u32
const FLEXIV_MODE_IDLE* = 0'i32
const FLEXIV_MODE_RT_JOINT_POSITION* = 1'i32
const FLEXIV_MODE_RT_JOINT_TORQUE* = 2'i32
const FLEXIV_MODE_NRT_CARTESIAN* = 4'i32
const FLEXIV_MODE_NRT_PLAN_EXEC* = 5'i32
const FLEXIV_GRIPPER_MOVE* = 1'i32
const FLEXIV_GRIPPER_GRASP* = 2'i32
const FLEXIV_FAULT_NONE* = 0'i32

proc wrosReadI32Le(b: openArray[byte], off: int): int32 =
  let u = uint32(b[off]) or (uint32(b[off + 1]) shl 8) or (uint32(b[off + 2]) shl 16) or (uint32(b[off + 3]) shl 24)
  cast[int32](u)

proc wrosWriteI32Le(b: var openArray[byte], off: int, v: int32) =
  let u = cast[uint32](v)
  b[off] = uint8(u and 0xff'u32); b[off + 1] = uint8((u shr 8) and 0xff'u32)
  b[off + 2] = uint8((u shr 16) and 0xff'u32); b[off + 3] = uint8((u shr 24) and 0xff'u32)

type
  FlexivOperationalModeCmd* = object
    rdkModeCode*: int32
    enableDriveBit*: int32
    clearFaultBit*: int32
    planIndexId*: int32
    watchdogMs*: int32
  FlexivRtJointTorqueCmd* = object
    controlModeCode*: int32
    axisIndex*: int32
    posQMrad*: int32
    torqueMnm*: int32
    maxVelMradS*: int32
  FlexivCartesianImpedanceCmd* = object
    gripperOpCode*: int32
    widthUm*: int32
    forceLimitMn*: int32
    transStiffNM*: int32
    doPortMask*: int32
  FlexivRobotStatesTelemetry* = object
    rdkModeCode*: int32
    faultStateBit*: int32
    jointQMrad*: int32
    extForceMn*: int32
    digitalInMask*: int32
  FlexivModeLifecycleClient* = object
    client*: RobotClient
    nextSeq*: uint64
  FlexivRtTorqueMotionClient* = object
    client*: RobotClient
    nextSeq*: uint64
  FlexivCartesianGripperClient* = object
    client*: RobotClient
    nextSeq*: uint64
  FlexivRobotStatesClient* = object
    client*: RobotClient
    nextSeq*: uint64
  MujocoDriverResult* = object
    remoteStatus*: uint64
    bodyLen*: uint64
    echoedSeq*: uint64

proc sampleFlexivOperationalModeCmd*(): FlexivOperationalModeCmd =
  result.rdkModeCode = 2'i32
  result.enableDriveBit = 1'i32
  result.clearFaultBit = 1'i32
  result.planIndexId = 0'i32
  result.watchdogMs = 100'i32

proc validate*(r: FlexivOperationalModeCmd): bool =
  if r.rdkModeCode < 0'i32 or r.rdkModeCode > 7'i32: return false
  if r.enableDriveBit < 0'i32 or r.enableDriveBit > 1'i32: return false
  if r.clearFaultBit < 0'i32 or r.clearFaultBit > 1'i32: return false
  if r.planIndexId < 0'i32 or r.planIndexId > 255'i32: return false
  if r.watchdogMs < 1'i32 or r.watchdogMs > 2000'i32: return false
  true

proc encode*(r: FlexivOperationalModeCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464994817'i32)
  wrosWriteI32Le(outBuf, 4, r.rdkModeCode)
  wrosWriteI32Le(outBuf, 8, r.enableDriveBit)
  wrosWriteI32Le(outBuf, 12, r.clearFaultBit)
  wrosWriteI32Le(outBuf, 16, r.planIndexId)
  wrosWriteI32Le(outBuf, 20, r.watchdogMs)
  24

proc decodeFlexivOperationalModeCmd*(data: openArray[byte], recOut: var FlexivOperationalModeCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464994817'i32: return false
  recOut.rdkModeCode = wrosReadI32Le(data, 4)
  recOut.enableDriveBit = wrosReadI32Le(data, 8)
  recOut.clearFaultBit = wrosReadI32Le(data, 12)
  recOut.planIndexId = wrosReadI32Le(data, 16)
  recOut.watchdogMs = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleFlexivRtJointTorqueCmd*(): FlexivRtJointTorqueCmd =
  result.controlModeCode = 2'i32
  result.axisIndex = 3'i32
  result.posQMrad = 400'i32
  result.torqueMnm = 6500'i32
  result.maxVelMradS = 1500'i32

proc validate*(r: FlexivRtJointTorqueCmd): bool =
  if r.controlModeCode < 1'i32 or r.controlModeCode > 3'i32: return false
  if r.axisIndex < 0'i32 or r.axisIndex > 6'i32: return false
  if r.posQMrad < -3142'i32 or r.posQMrad > 3142'i32: return false
  if r.torqueMnm < -120000'i32 or r.torqueMnm > 120000'i32: return false
  if r.maxVelMradS < 50'i32 or r.maxVelMradS > 4000'i32: return false
  true

proc encode*(r: FlexivRtJointTorqueCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464994818'i32)
  wrosWriteI32Le(outBuf, 4, r.controlModeCode)
  wrosWriteI32Le(outBuf, 8, r.axisIndex)
  wrosWriteI32Le(outBuf, 12, r.posQMrad)
  wrosWriteI32Le(outBuf, 16, r.torqueMnm)
  wrosWriteI32Le(outBuf, 20, r.maxVelMradS)
  24

proc decodeFlexivRtJointTorqueCmd*(data: openArray[byte], recOut: var FlexivRtJointTorqueCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464994818'i32: return false
  recOut.controlModeCode = wrosReadI32Le(data, 4)
  recOut.axisIndex = wrosReadI32Le(data, 8)
  recOut.posQMrad = wrosReadI32Le(data, 12)
  recOut.torqueMnm = wrosReadI32Le(data, 16)
  recOut.maxVelMradS = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleFlexivCartesianImpedanceCmd*(): FlexivCartesianImpedanceCmd =
  result.gripperOpCode = 2'i32
  result.widthUm = 42000'i32
  result.forceLimitMn = 25000'i32
  result.transStiffNM = 2500'i32
  result.doPortMask = 1'i32

proc validate*(r: FlexivCartesianImpedanceCmd): bool =
  if r.gripperOpCode < 0'i32 or r.gripperOpCode > 3'i32: return false
  if r.widthUm < 0'i32 or r.widthUm > 100000'i32: return false
  if r.forceLimitMn < 1000'i32 or r.forceLimitMn > 60000'i32: return false
  if r.transStiffNM < 100'i32 or r.transStiffNM > 10000'i32: return false
  if r.doPortMask < 0'i32 or r.doPortMask > 65535'i32: return false
  true

proc encode*(r: FlexivCartesianImpedanceCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464994819'i32)
  wrosWriteI32Le(outBuf, 4, r.gripperOpCode)
  wrosWriteI32Le(outBuf, 8, r.widthUm)
  wrosWriteI32Le(outBuf, 12, r.forceLimitMn)
  wrosWriteI32Le(outBuf, 16, r.transStiffNM)
  wrosWriteI32Le(outBuf, 20, r.doPortMask)
  24

proc decodeFlexivCartesianImpedanceCmd*(data: openArray[byte], recOut: var FlexivCartesianImpedanceCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464994819'i32: return false
  recOut.gripperOpCode = wrosReadI32Le(data, 4)
  recOut.widthUm = wrosReadI32Le(data, 8)
  recOut.forceLimitMn = wrosReadI32Le(data, 12)
  recOut.transStiffNM = wrosReadI32Le(data, 16)
  recOut.doPortMask = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleFlexivRobotStatesTelemetry*(): FlexivRobotStatesTelemetry =
  result.rdkModeCode = 2'i32
  result.faultStateBit = 0'i32
  result.jointQMrad = 398'i32
  result.extForceMn = 1250'i32
  result.digitalInMask = 5'i32

proc validate*(r: FlexivRobotStatesTelemetry): bool =
  if r.rdkModeCode < 0'i32 or r.rdkModeCode > 7'i32: return false
  if r.faultStateBit < 0'i32 or r.faultStateBit > 1'i32: return false
  if r.jointQMrad < -3142'i32 or r.jointQMrad > 3142'i32: return false
  if r.extForceMn < -200000'i32 or r.extForceMn > 200000'i32: return false
  if r.digitalInMask < 0'i32 or r.digitalInMask > 65535'i32: return false
  true

proc encode*(r: FlexivRobotStatesTelemetry, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464994820'i32)
  wrosWriteI32Le(outBuf, 4, r.rdkModeCode)
  wrosWriteI32Le(outBuf, 8, r.faultStateBit)
  wrosWriteI32Le(outBuf, 12, r.jointQMrad)
  wrosWriteI32Le(outBuf, 16, r.extForceMn)
  wrosWriteI32Le(outBuf, 20, r.digitalInMask)
  24

proc decodeFlexivRobotStatesTelemetry*(data: openArray[byte], recOut: var FlexivRobotStatesTelemetry): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464994820'i32: return false
  recOut.rdkModeCode = wrosReadI32Le(data, 4)
  recOut.faultStateBit = wrosReadI32Le(data, 8)
  recOut.jointQMrad = wrosReadI32Le(data, 12)
  recOut.extForceMn = wrosReadI32Le(data, 16)
  recOut.digitalInMask = wrosReadI32Le(data, 20)
  recOut.validate()

proc initFlexivModeLifecycleClient*(client: RobotClient): FlexivModeLifecycleClient =
  FlexivModeLifecycleClient(client: client, nextSeq: 1'u64)

proc enableAndSetRdkMode*(s: var FlexivModeLifecycleClient, cmd: FlexivOperationalModeCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initFlexivRtTorqueMotionClient*(client: RobotClient): FlexivRtTorqueMotionClient =
  FlexivRtTorqueMotionClient(client: client, nextSeq: 1'u64)

proc streamJointTorqueCommand*(s: var FlexivRtTorqueMotionClient, cmd: FlexivRtJointTorqueCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initFlexivCartesianGripperClient*(client: RobotClient): FlexivCartesianGripperClient =
  FlexivCartesianGripperClient(client: client, nextSeq: 1'u64)

proc setCartesianStiffnessAndGripper*(s: var FlexivCartesianGripperClient, cmd: FlexivCartesianImpedanceCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initFlexivRobotStatesClient*(client: RobotClient): FlexivRobotStatesClient =
  FlexivRobotStatesClient(client: client, nextSeq: 1'u64)

proc decodeRobotStatesAndDigitalIo*(s: var FlexivRobotStatesClient, cmd: FlexivRobotStatesTelemetry, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitFeedbackSeq(seq, wire, dst, writtenOut)

const NativeMethodChunks = [
  ",Gripper.getGripperStates,Gripper.grasp,Gripper.move,Gripper.stop,Model.getCoriolisForce,Model.getCoriolisMatrix,Model.getGravityForce,Model.getJacobian,Model.getJacobianDot,Model.getMassMatrix,Model.reload,Model.update,Robot.clearFault,Robot.connect,Robot.disconnect,Robot.enable,Robot.executePlan,Robot.executePrimitive,Robot.getGlobalVariables,Robot.getMode,Robot.getPlanInfo,Robot.getPlanNameList,Robot.getPrimitiveStates,Robot.info,Robot.isBusy,Robot.isConnected,Robot.isEnablingButtonPressed,Robot.isEstopReleased,Robot.isFault,Robot.isOperational,Robot.isRecoveryState,Robot.isStopped,Robot.pausePlan,Robot.readDigitalInput,Robot.resetCartesianStiffness,Robot.resetMaxContactWrench,Robot.resetNullSpacePosture,Robot.runAutoRecovery,Robot.sendCartesianMotionForce,Robot.sendJointPosition,Robot.setCartesianStiffness,Robot.setForceControlAxis,Robot.setForceControlFrame,Robot.setGlobalVariables,Robot.setMaxContactWrench,Robot.setMode,Robot.setNullSpacePosture,Robot.setPassiveForceControl,Robot.stop,Robot.switchTcp,Robot.writeDigitalOutput,getRobotStates,streamCartesianMotionForce,streamJointPosition,streamJointTorque,",
]
const NativeGroupChunks = [
  ",flexiv_rdk,",
]
proc hasNativeMethod*(name: string): bool = wrosChunkContains(NativeMethodChunks, name)
proc hasNativeGroup*(name: string): bool = wrosChunkContains(NativeGroupChunks, name)
const MujocoSubmitBytes* = 288
const MujocoResultBytes* = 40
const MujocoStatusOutOfRange* = 13'u64
const MujocoNq* = 7
const MujocoNv* = 7
const MujocoNu* = 7
const MujocoDirectSteps* = 128
const MujocoSubmitTemplate288: array[288, byte] = [
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x08'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x13'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x73'u8, 0x69'u8, 0x6d'u8, 0x75'u8,
  0x6c'u8, 0x61'u8, 0x74'u8, 0x69'u8, 0x6f'u8, 0x6e'u8, 0x2e'u8, 0x70'u8, 0x6f'u8, 0x73'u8, 0x69'u8, 0x74'u8,
  0x69'u8, 0x6f'u8, 0x6e'u8, 0x20'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x24'u8,
  0xae'u8, 0x95'u8, 0x88'u8, 0x42'u8, 0x51'u8, 0x20'u8, 0xe8'u8, 0xf9'u8, 0x80'u8, 0x6a'u8, 0x7c'u8, 0xb1'u8,
  0x67'u8, 0x77'u8, 0x99'u8, 0xb1'u8, 0x4c'u8, 0xe7'u8, 0xd9'u8, 0x15'u8, 0xe8'u8, 0x2f'u8, 0xc3'u8, 0x3b'u8,
  0x7e'u8, 0xf6'u8, 0xb1'u8, 0x69'u8, 0x7e'u8, 0xbc'u8, 0xc4'u8, 0x19'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x73'u8, 0x69'u8, 0x6d'u8, 0x75'u8, 0x6c'u8, 0x61'u8, 0x74'u8, 0x69'u8, 0x6f'u8,
  0x6e'u8, 0x2e'u8, 0x72'u8, 0x61'u8, 0x64'u8, 0x69'u8, 0x61'u8, 0x6e'u8, 0x2e'u8, 0x6c'u8, 0x6f'u8, 0x67'u8,
  0x69'u8, 0x63'u8, 0x61'u8, 0x6c'u8, 0x20'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0xdd'u8, 0x64'u8, 0x8e'u8, 0xc1'u8, 0xe0'u8, 0x0b'u8, 0xb0'u8, 0xac'u8, 0x63'u8, 0x44'u8, 0x0e'u8, 0x21'u8,
  0x22'u8, 0xc9'u8, 0xe3'u8, 0xdc'u8, 0x9b'u8, 0xe9'u8, 0xe6'u8, 0x35'u8, 0xff'u8, 0x3b'u8, 0xb2'u8, 0xf7'u8,
  0x7c'u8, 0x8a'u8, 0x45'u8, 0x3a'u8, 0x20'u8, 0x04'u8, 0xaa'u8, 0x24'u8, 0x10'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x73'u8, 0x69'u8, 0x6d'u8, 0x75'u8, 0x6c'u8, 0x61'u8, 0x74'u8, 0x69'u8,
  0x6f'u8, 0x6e'u8, 0x2e'u8, 0x6a'u8, 0x6f'u8, 0x69'u8, 0x6e'u8, 0x74'u8, 0x04'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x6c'u8, 0x65'u8, 0x36'u8, 0x34'u8, 0x08'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8
]

proc wrosWriteU64Le(b: var openArray[byte], off: int, v: uint64) =
  for i in 0 ..< 8:
    b[off + i] = uint8((v shr (8 * i)) and 0xff'u64)

proc wrosReadU64Le(b: openArray[byte], off: int): uint64 =
  result = 0'u64
  for i in 0 ..< 8:
    result = result or (uint64(b[off + i]) shl (8 * i))

proc mujocoAdmitTargetMrad*(angleMrad: int32): bool =
  angleMrad >= -1000'i32 and angleMrad <= 1000'i32

proc mujocoComputePdMilli*(targetMrad, qposMrad, qvelMradS: int32): int32 =
  let diff = int64(targetMrad) - int64(qposMrad)
  let num = 2000'i64 * diff - 100'i64 * int64(qvelMradS)
  var q = num div 1000'i64
  if q > 1000'i64: q = 1000'i64
  if q < -1000'i64: q = -1000'i64
  int32(q)

proc mujocoEncodeDriverSubmit*(seq, deadlineNs: uint64, angleMrad: int32, outBuf: var openArray[byte]): int =
  if outBuf.len < 288 or not mujocoAdmitTargetMrad(angleMrad): return 0
  for i in 0 ..< 288: outBuf[i] = MujocoSubmitTemplate288[i]
  wrosWriteU64Le(outBuf, 0, seq)
  wrosWriteU64Le(outBuf, 8, deadlineNs)
  wrosWriteU64Le(outBuf, 32, seq)
  let ang = float64(angleMrad) / 1000.0
  let abits = cast[uint64](ang)
  wrosWriteU64Le(outBuf, 256, abits)
  wrosWriteU64Le(outBuf, 280, deadlineNs)
  288

proc mujocoDecodeDriverResult*(data: openArray[byte], resOut: var MujocoDriverResult): bool =
  if data.len < 24: return false
  resOut.remoteStatus = wrosReadU64Le(data, 0)
  resOut.bodyLen = wrosReadU64Le(data, 8)
  resOut.echoedSeq = wrosReadU64Le(data, 16)
  true
