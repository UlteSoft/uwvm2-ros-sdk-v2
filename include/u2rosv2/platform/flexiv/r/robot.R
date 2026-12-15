# Complete GNU R robot interface, ObservationRecord, DriverEnvelope, and RobotClient for flexiv.
if (!exists("wros_project_bytes", inherits = TRUE)) sys.source("uwrosv2/platform/flexiv/observation.R", envir = environment())
wros_extension_module <- "uwvm_ros_v2.platform_extension.flexiv.v1"
wros_default_version <- 131328
wros_default_profile_id <- 4005340290
wros_has_profile <- TRUE
wros_has_rt <- FALSE
wros_profile_count <- 38L
wros_wire_type_count <- 80L
wros_official_record_count <- 80L
wros_official_constant_count <- 34L
wros_route_count <- 4915L
wros_route_sample_count <- 16L
wros_feedback_route_count <- 977L
wros_command_route_count <- 3938L
wros_rt_op_count <- 0L
wros_native_method_count <- 55L
wros_operations <- c(
  "flexiv.version", "flexiv.profile", "flexiv.wire.decode", "flexiv.wire.encode",
  "flexiv.feedback.submit", "flexiv.feedback.take", "flexiv.command.submit", "flexiv.command.result"
)
wros_profiles <- list(
  PROFILE_FOXY_HEAD_0_9_0 = 1266375369, PROFILE_FOXY_0_6_0 = 1190304571, PROFILE_FOXY_0_6_1 = 1173526952, PROFILE_FOXY_0_7_0 = 1612016852,
  PROFILE_FOXY_0_8_0 = 3464912213, PROFILE_FOXY_0_9_0 = 3886624494, PROFILE_HUMBLE_V1_HEAD_1_9_4 = 1920793017, PROFILE_HUMBLE_0_10_0 = 2516920271,
  PROFILE_HUMBLE_0_8_0 = 1324895238, PROFILE_HUMBLE_0_9_1 = 3570721210, PROFILE_HUMBLE_1_4_0 = 1633839325, PROFILE_HUMBLE_1_5_0 = 1508325206,
  PROFILE_HUMBLE_1_5_1 = 1525102825, PROFILE_HUMBLE_1_6_0 = 3066256519, PROFILE_HUMBLE_1_7_0 = 2956307872, PROFILE_HUMBLE_1_8_0 = 353748297,
  PROFILE_HUMBLE_1_9_0 = 775460578, PROFILE_HUMBLE_1_9_1 = 792238197, PROFILE_HUMBLE_1_9_3 = 758682959, PROFILE_HUMBLE_1_9_4 = 708350102,
  PROFILE_HUMBLE_2_0_0 = 3154917560, PROFILE_HUMBLE_2_1_0 = 585670047, PROFILE_JAZZY_V1_HEAD_1_9_4 = 2661580080, PROFILE_JAZZY_1_8_0 = 3577699592,
  PROFILE_JAZZY_1_9_0 = 998109487, PROFILE_JAZZY_1_9_1 = 981331868, PROFILE_JAZZY_1_9_3 = 1014887106, PROFILE_JAZZY_1_9_4 = 930999011,
  PROFILE_JAZZY_2_0_0 = 1436092777, PROFILE_JAZZY_2_1_0 = 4005340290, PROFILE_LYRICAL_V1_HEAD_1_9_4 = 84290, PROFILE_LYRICAL_1_9_4 = 373838385,
  PROFILE_MAIN_HEAD_0_10_0 = 284276998, PROFILE_NOETIC_0_10_0 = 3574946932, PROFILE_NOETIC_0_6_1 = 1762553342, PROFILE_NOETIC_0_7_0 = 53611178,
  PROFILE_NOETIC_0_8_0 = 2634148287, PROFILE_NOETIC_0_9_0 = 3055860568
)
wros_wire_types <- list(
  WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = 120001644, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = 190631043, WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_SENDGOAL_RESPONSE = 197772519, WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE = 233314272,
  WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_FEEDBACKMESSAGE = 278190254, WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489, WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND = 386927652, WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED = 400168000,
  WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL = 406361709, WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE = 444847766, WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE = 504552599, WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GETRESULT_REQUEST = 584285883,
  WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_SENDGOAL_REQUEST = 619031929, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = 674125851, WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = 856739846, WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_RESULT = 946705105,
  WIRE_TYPE_FLEXIV_RDK_SRV_INVOKE_REQUEST = 953873090, WIRE_TYPE_FLEXIV_RDK_MSG_JOINTTORQUECOMMAND = 962767339, WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = 1082430533,
  WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = 1127843338, WIRE_TYPE_FLEXIV_RDK_MSG_ROBOTSTATE = 1358283133, WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = 1385888647, WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = 1403995258,
  WIRE_TYPE_FLEXIV_MSGS_MSG_ROBOTSTATES = 1457557399, WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = 1468727807, WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = 1571244019, WIRE_TYPE_FLEXIV_RDK_MSG_CARTESIANCOMMAND = 1733319775,
  WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GETRESULT_RESPONSE = 1788634425, WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GETRESULT_REQUEST = 1797818901, WIRE_TYPE_FLEXIV_RDK_MSG_JOINTPOSITIONCOMMANDS = 1860562381, WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_RESULT = 1896446479,
  WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = 2062206021, WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = 2076999440, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = 2078656193, WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT = 2159287147,
  WIRE_TYPE_FLEXIV_RDK_MSG_ROBOTSTATES = 2162092298, WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST = 2164356777, WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = 2170580265, WIRE_TYPE_FLEXIV_MSGS_MSG_MODE = 2190926896,
  WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH = 2294980202, WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_FEEDBACKMESSAGE = 2338475580, WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK = 2443909577, WIRE_TYPE_FLEXIV_RDK_MSG_JOINTPOSITIONCOMMAND = 2454548332,
  WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST = 2478991880, WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST = 2481692989, WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE = 2612483939, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = 2709551861,
  WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GETRESULT_RESPONSE = 2710083051, WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210, WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673, WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_SENDGOAL_RESPONSE = 2792403301,
  WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE = 2793640100, WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GOAL = 2814043129, WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008, WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED = 2848275800,
  WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED = 2868157576, WIRE_TYPE_STD_MSGS_MSG_BOOL = 2889004680, WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_FEEDBACK = 2896592893, WIRE_TYPE_FLEXIV_MSGS_MSG_JOINTPOSVEL = 2917857312,
  WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = 2975255862, WIRE_TYPE_FLEXIV_MSGS_MSG_DIGITAL = 3018271517, WIRE_TYPE_FLEXIV_RDK_SRV_INVOKE_RESPONSE = 3423280686, WIRE_TYPE_FLEXIV_RDK_MSG_CARTESIANCOMMANDS = 3481344324,
  WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = 3490289368, WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GOAL = 3495628699, WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE = 3505427558, WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987,
  WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = 3610239674, WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = 3637406015, WIRE_TYPE_FLEXIV_MSGS_MSG_GPIOSTATES = 3644633318,
  WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = 3690838273, WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = 3732943991, WIRE_TYPE_FLEXIV_RDK_MSG_JOINTTORQUECOMMANDS = 3998284360, WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = 4013926049,
  WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_FEEDBACK = 4103074159, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = 4103457345, WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_SENDGOAL_REQUEST = 4120596831, WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST = 4123542794
)
wros_official_constants <- list(
  CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED = 6L, CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED = 1L, CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED = 5L, CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING = 3L,
  CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING = 2L, CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED = 4L, CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN = 0L, CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED = 3L,
  CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE = 0L, CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED = 1L, CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID = 2L, CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED = -5L,
  CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL = -1L, CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS = -2L, CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP = -3L, CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED = -4L,
  CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL = 0L, CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION = 5L, CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION = 4L, CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS = 1L,
  CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS = 2L, CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS = 3L, CONST_FLEXIV_MSGS_MSG_MODE_MODE_IDLE = 0L, CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_CARTESIAN_MOTION_FORCE = 9L,
  CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_JOINT_IMPEDANCE = 3L, CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_JOINT_POSITION = 5L, CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_PLAN_EXECUTION = 6L, CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_PRIMITIVE_EXECUTION = 7L,
  CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_SUPER_PRIMITIVE = 10L, CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_CARTESIAN_MOTION_FORCE = 8L, CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_IMPEDANCE = 2L, CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_POSITION = 4L,
  CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_TORQUE = 1L, CONST_FLEXIV_MSGS_MSG_MODE_MODE_UNKNOWN = -1L
)
wros_official_records <- c(
  "action_msgs/msg/GoalInfo", "action_msgs/msg/GoalStatus", "action_msgs/msg/GoalStatusArray", "action_msgs/srv/CancelGoal_Request",
  "action_msgs/srv/CancelGoal_Response", "builtin_interfaces/msg/Duration", "builtin_interfaces/msg/Time", "control_msgs/action/FollowJointTrajectory_Feedback",
  "control_msgs/action/FollowJointTrajectory_FeedbackMessage", "control_msgs/action/FollowJointTrajectory_GetResult_Request", "control_msgs/action/FollowJointTrajectory_GetResult_Response", "control_msgs/action/FollowJointTrajectory_Goal",
  "control_msgs/action/FollowJointTrajectory_Result", "control_msgs/action/FollowJointTrajectory_SendGoal_Request", "control_msgs/action/FollowJointTrajectory_SendGoal_Response", "control_msgs/action/GripperCommand_Feedback",
  "control_msgs/action/GripperCommand_FeedbackMessage", "control_msgs/action/GripperCommand_GetResult_Request", "control_msgs/action/GripperCommand_GetResult_Response", "control_msgs/action/GripperCommand_Goal",
  "control_msgs/action/GripperCommand_Result", "control_msgs/action/GripperCommand_SendGoal_Request", "control_msgs/action/GripperCommand_SendGoal_Response", "control_msgs/msg/GripperCommand",
  "control_msgs/msg/JointComponentTolerance", "control_msgs/msg/JointTolerance", "control_msgs/msg/JointTrajectoryControllerState", "control_msgs/srv/QueryTrajectoryState_Request",
  "control_msgs/srv/QueryTrajectoryState_Response", "flexiv_msgs/action/Grasp_Feedback", "flexiv_msgs/action/Grasp_FeedbackMessage", "flexiv_msgs/action/Grasp_GetResult_Request",
  "flexiv_msgs/action/Grasp_GetResult_Response", "flexiv_msgs/action/Grasp_Goal", "flexiv_msgs/action/Grasp_Result", "flexiv_msgs/action/Grasp_SendGoal_Request",
  "flexiv_msgs/action/Grasp_SendGoal_Response", "flexiv_msgs/action/Move_Feedback", "flexiv_msgs/action/Move_FeedbackMessage", "flexiv_msgs/action/Move_GetResult_Request",
  "flexiv_msgs/action/Move_GetResult_Response", "flexiv_msgs/action/Move_Goal", "flexiv_msgs/action/Move_Result", "flexiv_msgs/action/Move_SendGoal_Request",
  "flexiv_msgs/action/Move_SendGoal_Response", "flexiv_msgs/msg/Digital", "flexiv_msgs/msg/GPIOStates", "flexiv_msgs/msg/JointPosVel",
  "flexiv_msgs/msg/Mode", "flexiv_msgs/msg/RobotStates", "flexiv_rdk/msg/CartesianCommand", "flexiv_rdk/msg/CartesianCommands",
  "flexiv_rdk/msg/JointPositionCommand", "flexiv_rdk/msg/JointPositionCommands", "flexiv_rdk/msg/JointTorqueCommand", "flexiv_rdk/msg/JointTorqueCommands",
  "flexiv_rdk/msg/RobotState", "flexiv_rdk/msg/RobotStates", "flexiv_rdk/srv/Invoke_Request", "flexiv_rdk/srv/Invoke_Response",
  "geometry_msgs/msg/Point", "geometry_msgs/msg/Pose", "geometry_msgs/msg/PoseStamped", "geometry_msgs/msg/Quaternion",
  "geometry_msgs/msg/Transform", "geometry_msgs/msg/Twist", "geometry_msgs/msg/TwistStamped", "geometry_msgs/msg/Vector3",
  "geometry_msgs/msg/Wrench", "geometry_msgs/msg/WrenchStamped", "sensor_msgs/msg/JointState", "std_msgs/msg/Bool",
  "std_msgs/msg/Header", "std_srvs/srv/Trigger_Request", "std_srvs/srv/Trigger_Response", "trajectory_msgs/msg/JointTrajectory",
  "trajectory_msgs/msg/JointTrajectoryPoint", "trajectory_msgs/msg/MultiDOFJointTrajectory", "trajectory_msgs/msg/MultiDOFJointTrajectoryPoint", "unique_identifier_msgs/msg/UUID"
)
wros_routes <- c(
  "/dynamic_joint_states", "/external_wrench_in_base_broadcaster/external_wrench_in_base", "/external_wrench_in_tcp_broadcaster/external_wrench_in_tcp", "/force_torque_sensor_broadcaster/wrench",
  "/joint_states", "/rdk/getRobotStates", "/rizon_arm_controller/follow_joint_trajectory/_action/get_result", "/rizon_arm_controller/follow_joint_trajectory/_action/get_result",
  "/rizon_arm_controller/follow_joint_trajectory/_action/get_result", "/rizon_arm_controller/follow_joint_trajectory/_action/get_result", "/rizon_arm_controller/follow_joint_trajectory/_action/get_result", "/rdk/Gripper/getGripperStates",
  "/rdk/Gripper/grasp", "/rdk/Gripper/move", "/rdk/Gripper/stop", "/rdk/Model/getCoriolisForce"
)
wros_feedback_routes <- c(
  "/dynamic_joint_states", "/external_wrench_in_base_broadcaster/external_wrench_in_base", "/external_wrench_in_tcp_broadcaster/external_wrench_in_tcp", "/force_torque_sensor_broadcaster/wrench",
  "/joint_states", "/rdk/getRobotStates"
)
wros_command_routes <- c(
  "/rizon_arm_controller/follow_joint_trajectory/_action/get_result", "/rdk/Gripper/getGripperStates", "/rdk/Gripper/grasp", "/rdk/Gripper/move",
  "/rdk/Gripper/stop", "/rdk/Model/getCoriolisForce"
)
wros_rt_operations <- list(
)
.wros_make_set_env <- function(keys) { e <- new.env(hash = TRUE, parent = emptyenv()); for (k in keys) assign(k, TRUE, envir = e); e }
.wros_official_records_env <- .wros_make_set_env(wros_official_records)
.wros_routes_env <- .wros_make_set_env(wros_routes)
.wros_route_roles_env <- new.env(hash = TRUE, parent = emptyenv())
for (.k in wros_feedback_routes) assign(.k, 'feedback', envir = .wros_route_roles_env)
for (.k in wros_command_routes) assign(.k, 'command', envir = .wros_route_roles_env)
.wros_rt_op_env <- new.env(hash = TRUE, parent = emptyenv())
for (.nm in names(wros_rt_operations)) assign(.nm, wros_rt_operations[[.nm]], envir = .wros_rt_op_env)
.wros_key_ok <- function(x) is.character(x) && length(x) == 1L && !is.na(x) && nzchar(x)
.wros_plat_is_int <- function(v) is.numeric(v) && length(v) == 1L && !is.na(v) && is.finite(v) && v == trunc(v)
.wros_plat_is_u64 <- function(v) .wros_plat_is_int(v) && v >= 0 && v <= 9007199254740991
.wros_plat_is_bytes <- function(b, min_len) { if (length(b) < min_len) return(FALSE); if (is.raw(b)) return(TRUE); is.numeric(b) && !is.logical(b) && all(!is.na(b) & is.finite(b) & b == trunc(b) & b >= 0 & b <= 255) }
wros_has_official_record <- function(name) if (.wros_key_ok(name)) exists(name, envir = .wros_official_records_env, inherits = FALSE) else FALSE
wros_has_route <- function(endpoint) if (.wros_key_ok(endpoint)) exists(endpoint, envir = .wros_routes_env, inherits = FALSE) else FALSE
wros_route_role <- function(endpoint) if (.wros_key_ok(endpoint)) get0(endpoint, envir = .wros_route_roles_env, inherits = FALSE, ifnotfound = NULL) else NULL
wros_agp_page_count <- function(total_len, page_cap) { if (!.wros_plat_is_u64(total_len) || total_len <= 0 || !.wros_plat_is_int(page_cap) || page_cap <= 0 || page_cap > 4294967295) return(0L); q <- trunc((as.numeric(total_len) - 1) / as.numeric(page_cap)) + 1; if (q <= 2147483647) as.integer(q) else q }
wros_rt_op_name <- function(type_id) { if (!.wros_plat_is_int(type_id)) return(NULL); get0(as.character(type_id), envir = .wros_rt_op_env, inherits = FALSE, ifnotfound = NULL) }
wros_agp_encode_page <- function(flags, total_len, page_offset, payload) {
  if (!.wros_plat_is_int(flags) || flags < 0 || flags > 4294967295 || !.wros_plat_is_u64(total_len) || !.wros_plat_is_int(page_offset) || page_offset < 0 || page_offset > 4294967295) return(NULL)
  if (!is.null(payload) && !.wros_plat_is_bytes(payload, 0L)) return(NULL)
  plen <- if (is.null(payload)) 0L else length(payload)
  if (as.numeric(page_offset) + as.numeric(plen) > as.numeric(total_len)) return(NULL)
  out <- integer(24L + plen)
  out[1] <- 65L; out[2] <- 71L; out[3] <- 80L; out[4] <- 1L
  v <- as.numeric(flags); for (i in 1:4) { out[4L + i] <- as.integer(v %% 256); v <- floor(v / 256) }
  v <- as.numeric(total_len); for (i in 1:8) { out[8L + i] <- as.integer(v %% 256); v <- floor(v / 256) }
  v <- as.numeric(page_offset); for (i in 1:4) { out[16L + i] <- as.integer(v %% 256); v <- floor(v / 256) }
  v <- as.numeric(plen); for (i in 1:4) { out[20L + i] <- as.integer(v %% 256); v <- floor(v / 256) }
  if (plen > 0L) out[25L:(24L + plen)] <- as.integer(payload)
  out
}
wros_agp_decode_page <- function(frame) {
  if (!.wros_plat_is_bytes(frame, 24L) || as.integer(frame[1]) != 65L || as.integer(frame[2]) != 71L || as.integer(frame[3]) != 80L || as.integer(frame[4]) != 1L) return(NULL)
  u32 <- function(idx) {
    s <- 0; m <- 1
    for (i in 0:3) { s <- s + as.numeric(frame[idx + i]) * m; m <- m * 256 }
    s
  }
  fl <- u32(5L); off <- u32(17L); pl <- u32(21L)
  tl <- 0; m <- 1; for (i in 0:7) { tl <- tl + as.numeric(frame[9L + i]) * m; m <- m * 256 }
  if ((24 + pl) != length(frame) || (off + pl) > tl) return(NULL)
  pay <- if (length(frame) > 24L) as.integer(frame[25L:length(frame)]) else integer(0)
  list(flags = fl, total_len = tl, page_offset = off, page_len = pl, payload = pay)
}
wros_record_fields <- list(
  list(name = "pin", num = 0L, idx = 0L, off = 5L, w = 1L, big = FALSE, sample = c(6L)),
  list(name = "state", num = 1L, idx = 0L, off = 6L, w = 1L, big = FALSE, sample = c(1L))
)

wros_sample_observation <- function() {
  rec <- list()
  for (f in wros_record_fields) rec[[f$name]] <- f$sample
  rec
}

wros_decode_observation <- function(data) {
  if (is.null(data)) return(NULL)
  n <- length(data)
  rec <- list()
  attr(rec, "wire") <- as.integer(data)
  for (f in wros_record_fields) {
    loc <- new.env(parent = emptyenv())
    v <- wros_project_bytes(data, n, 1L, f$num, f$idx, loc)
    if (is.null(v)) return(NULL)
    rec[[f$name]] <- v
    attr(rec, "positions")[[f$name]] <- as.list(loc)
  }
  rec
}

wros_encode_observation <- function(rec) {
  if (!is.list(rec)) return(NULL)
  out <- attr(rec, "wire"); if (is.null(out)) out <- as.integer(wros_sample_frame)
  for (f in wros_record_fields) {
    v <- rec[[f$name]]
    if (is.null(v) || length(v) != f$w) return(NULL)
    loc <- attr(rec, "positions")[[f$name]]; if (is.null(loc)) loc <- f
    for (k in seq_len(f$w)) {
      si <- if (loc$big) (f$w - k + 1L) else k
      out[loc$off + k - 1L] <- as.integer(v[si])
    }
  }
  out
}

wros_encode_command_envelope <- function(seq, payload) {
  if (!.wros_plat_is_u64(seq) || (!is.null(payload) && !.wros_plat_is_bytes(payload, 0L))) return(NULL)
  plen <- if (is.null(payload)) 0L else length(payload)
  out <- integer(8L + plen)
  s <- as.numeric(seq)
  for (i in 1:8) {
    out[i] <- as.integer(s %% 256)
    s <- floor(s / 256)
  }
  if (plen > 0L) out[9:(8L + plen)] <- as.integer(payload)
  out
}

wros_decode_feedback_envelope <- function(frame) {
  if (!.wros_plat_is_bytes(frame, 8L)) return(NULL)
  seq <- 0
  mul <- 1
  for (i in 1:8) {
    seq <- seq + as.numeric(frame[i]) * mul
    mul <- mul * 256
  }
  payload <- if (length(frame) > 8L) as.integer(frame[9:length(frame)]) else integer(0)
  list(sequence = seq, payload = payload)
}

wros_robot_client <- function(memory_index = 0L, capability = 0, transport = NULL) {
  list(
    memory_index = memory_index,
    capability = capability,
    version = function() {
      if (!is.null(transport)) transport("flexiv.version") else wros_default_version
    },
    profile = function() {
      if (!wros_has_profile) 0L
      else if (!is.null(transport)) transport("flexiv.profile") else wros_default_profile_id
    },
    encode_wire = function(tid, payload, big = FALSE) {
      if (!is.null(transport)) transport("flexiv.wire.encode", tid, big, memory_index, payload) else list(status = 0L, bytes = payload)
    },
    decode_wire = function(tid, wire, rmw = FALSE) {
      if (!is.null(transport)) transport("flexiv.wire.decode", tid, rmw, memory_index, wire) else list(status = 0L, bytes = wire)
    },
    feedback_submit = function(req) {
      if (!is.null(transport)) transport("flexiv.feedback.submit", capability, memory_index, req) else list(status = 0L, bytes = req)
    },
    feedback_take = function(req) {
      if (!is.null(transport)) transport("flexiv.feedback.take", capability, memory_index, req) else list(status = 0L, bytes = integer(0))
    },
    command_submit = function(req) {
      if (!is.null(transport)) transport("flexiv.command.submit", capability, memory_index, req) else list(status = 0L, bytes = req)
    },
    command_result = function(req) {
      if (!is.null(transport)) transport("flexiv.command.result", capability, memory_index, req) else list(status = 0L, bytes = integer(0))
    },
    submit_command_seq = function(seq, payload) {
      env <- wros_encode_command_envelope(seq, payload)
      if (is.null(env)) return(list(status = 22L, bytes = integer(0)))
      if (!is.null(transport)) transport("flexiv.command.submit", capability, memory_index, env) else list(status = 0L, bytes = env)
    },
    submit_feedback_seq = function(seq, payload) {
      env <- wros_encode_command_envelope(seq, payload)
      if (is.null(env)) return(list(status = 22L, bytes = integer(0)))
      if (!is.null(transport)) transport("flexiv.feedback.submit", capability, memory_index, env) else list(status = 0L, bytes = env)
    },
    encode_observation_wire = function(rec, tid = 0L, big = FALSE) {
      raw <- wros_encode_observation(rec)
      if (is.null(raw)) return(list(status = 22L, bytes = integer(0)))
      if (!is.null(transport)) transport("flexiv.wire.encode", tid, big, memory_index, raw) else list(status = 0L, bytes = raw)
    }
  )
}

wros_domain_dof <- 7L
wros_domain_control_hz <- 1000L
wros_domain_enums <- list(
  FLEXIV_MODE_IDLE = 0L, FLEXIV_MODE_RT_JOINT_POSITION = 1L, FLEXIV_MODE_RT_JOINT_TORQUE = 2L, FLEXIV_MODE_NRT_CARTESIAN = 4L, FLEXIV_MODE_NRT_PLAN_EXEC = 5L, FLEXIV_GRIPPER_MOVE = 1L, FLEXIV_GRIPPER_GRASP = 2L, FLEXIV_FAULT_NONE = 0L
)
wros_write_i32_le <- function(v) {
  u <- as.numeric(v); if (u < 0) u <- u + 4294967296
  c(as.integer(u %% 256), as.integer(floor(u / 256) %% 256), as.integer(floor(u / 65536) %% 256), as.integer(floor(u / 16777216) %% 256))
}
wros_read_i32_le <- function(b, off) {
  u <- as.numeric(b[off]) + as.numeric(b[off + 1L]) * 256 + as.numeric(b[off + 2L]) * 65536 + as.numeric(b[off + 3L]) * 16777216
  if (u >= 2147483648) u <- u - 4294967296
  as.integer(u)
}
wros_is_int_in <- function(v, lo, hi) is.numeric(v) && length(v) == 1L && !is.na(v) && is.finite(v) && v == trunc(v) && v >= lo && v <= hi
wros_is_bytes24 <- function(b) (is.raw(b) || (is.numeric(b) && all(!is.na(b) & is.finite(b) & b == trunc(b) & b >= 0 & b <= 255))) && length(b) == 24L
wros_flexiv_operational_mode_cmd_sample <- function() list(rdk_mode_code = 2L, enable_drive_bit = 1L, clear_fault_bit = 1L, plan_index_id = 0L, watchdog_ms = 100L)
wros_flexiv_operational_mode_cmd_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$rdk_mode_code, 0L, 7L)) return(FALSE)
  if (!wros_is_int_in(r$enable_drive_bit, 0L, 1L)) return(FALSE)
  if (!wros_is_int_in(r$clear_fault_bit, 0L, 1L)) return(FALSE)
  if (!wros_is_int_in(r$plan_index_id, 0L, 255L)) return(FALSE)
  if (!wros_is_int_in(r$watchdog_ms, 1L, 2000L)) return(FALSE)
  TRUE
}
wros_flexiv_operational_mode_cmd_encode <- function(r) {
  if (!wros_flexiv_operational_mode_cmd_validate(r)) return(NULL)
  c(wros_write_i32_le(1464994817), wros_write_i32_le(r$rdk_mode_code), wros_write_i32_le(r$enable_drive_bit), wros_write_i32_le(r$clear_fault_bit), wros_write_i32_le(r$plan_index_id), wros_write_i32_le(r$watchdog_ms))
}
wros_flexiv_operational_mode_cmd_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464994817L) return(NULL)
  r <- list(rdk_mode_code = wros_read_i32_le(b, 5L), enable_drive_bit = wros_read_i32_le(b, 9L), clear_fault_bit = wros_read_i32_le(b, 13L), plan_index_id = wros_read_i32_le(b, 17L), watchdog_ms = wros_read_i32_le(b, 21L))
  if (wros_flexiv_operational_mode_cmd_validate(r)) r else NULL
}
FlexivOperationalModeCmd <- list(sample = wros_flexiv_operational_mode_cmd_sample, validate = wros_flexiv_operational_mode_cmd_validate, encode = wros_flexiv_operational_mode_cmd_encode, decode = wros_flexiv_operational_mode_cmd_decode)
wros_flexiv_rt_joint_torque_cmd_sample <- function() list(control_mode_code = 2L, axis_index = 3L, pos_q_mrad = 400L, torque_mnm = 6500L, max_vel_mrad_s = 1500L)
wros_flexiv_rt_joint_torque_cmd_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$control_mode_code, 1L, 3L)) return(FALSE)
  if (!wros_is_int_in(r$axis_index, 0L, 6L)) return(FALSE)
  if (!wros_is_int_in(r$pos_q_mrad, -3142L, 3142L)) return(FALSE)
  if (!wros_is_int_in(r$torque_mnm, -120000L, 120000L)) return(FALSE)
  if (!wros_is_int_in(r$max_vel_mrad_s, 50L, 4000L)) return(FALSE)
  TRUE
}
wros_flexiv_rt_joint_torque_cmd_encode <- function(r) {
  if (!wros_flexiv_rt_joint_torque_cmd_validate(r)) return(NULL)
  c(wros_write_i32_le(1464994818), wros_write_i32_le(r$control_mode_code), wros_write_i32_le(r$axis_index), wros_write_i32_le(r$pos_q_mrad), wros_write_i32_le(r$torque_mnm), wros_write_i32_le(r$max_vel_mrad_s))
}
wros_flexiv_rt_joint_torque_cmd_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464994818L) return(NULL)
  r <- list(control_mode_code = wros_read_i32_le(b, 5L), axis_index = wros_read_i32_le(b, 9L), pos_q_mrad = wros_read_i32_le(b, 13L), torque_mnm = wros_read_i32_le(b, 17L), max_vel_mrad_s = wros_read_i32_le(b, 21L))
  if (wros_flexiv_rt_joint_torque_cmd_validate(r)) r else NULL
}
FlexivRtJointTorqueCmd <- list(sample = wros_flexiv_rt_joint_torque_cmd_sample, validate = wros_flexiv_rt_joint_torque_cmd_validate, encode = wros_flexiv_rt_joint_torque_cmd_encode, decode = wros_flexiv_rt_joint_torque_cmd_decode)
wros_flexiv_cartesian_impedance_cmd_sample <- function() list(gripper_op_code = 2L, width_um = 42000L, force_limit_mn = 25000L, trans_stiff_n_m = 2500L, do_port_mask = 1L)
wros_flexiv_cartesian_impedance_cmd_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$gripper_op_code, 0L, 3L)) return(FALSE)
  if (!wros_is_int_in(r$width_um, 0L, 100000L)) return(FALSE)
  if (!wros_is_int_in(r$force_limit_mn, 1000L, 60000L)) return(FALSE)
  if (!wros_is_int_in(r$trans_stiff_n_m, 100L, 10000L)) return(FALSE)
  if (!wros_is_int_in(r$do_port_mask, 0L, 65535L)) return(FALSE)
  TRUE
}
wros_flexiv_cartesian_impedance_cmd_encode <- function(r) {
  if (!wros_flexiv_cartesian_impedance_cmd_validate(r)) return(NULL)
  c(wros_write_i32_le(1464994819), wros_write_i32_le(r$gripper_op_code), wros_write_i32_le(r$width_um), wros_write_i32_le(r$force_limit_mn), wros_write_i32_le(r$trans_stiff_n_m), wros_write_i32_le(r$do_port_mask))
}
wros_flexiv_cartesian_impedance_cmd_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464994819L) return(NULL)
  r <- list(gripper_op_code = wros_read_i32_le(b, 5L), width_um = wros_read_i32_le(b, 9L), force_limit_mn = wros_read_i32_le(b, 13L), trans_stiff_n_m = wros_read_i32_le(b, 17L), do_port_mask = wros_read_i32_le(b, 21L))
  if (wros_flexiv_cartesian_impedance_cmd_validate(r)) r else NULL
}
FlexivCartesianImpedanceCmd <- list(sample = wros_flexiv_cartesian_impedance_cmd_sample, validate = wros_flexiv_cartesian_impedance_cmd_validate, encode = wros_flexiv_cartesian_impedance_cmd_encode, decode = wros_flexiv_cartesian_impedance_cmd_decode)
wros_flexiv_robot_states_telemetry_sample <- function() list(rdk_mode_code = 2L, fault_state_bit = 0L, joint_q_mrad = 398L, ext_force_mn = 1250L, digital_in_mask = 5L)
wros_flexiv_robot_states_telemetry_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$rdk_mode_code, 0L, 7L)) return(FALSE)
  if (!wros_is_int_in(r$fault_state_bit, 0L, 1L)) return(FALSE)
  if (!wros_is_int_in(r$joint_q_mrad, -3142L, 3142L)) return(FALSE)
  if (!wros_is_int_in(r$ext_force_mn, -200000L, 200000L)) return(FALSE)
  if (!wros_is_int_in(r$digital_in_mask, 0L, 65535L)) return(FALSE)
  TRUE
}
wros_flexiv_robot_states_telemetry_encode <- function(r) {
  if (!wros_flexiv_robot_states_telemetry_validate(r)) return(NULL)
  c(wros_write_i32_le(1464994820), wros_write_i32_le(r$rdk_mode_code), wros_write_i32_le(r$fault_state_bit), wros_write_i32_le(r$joint_q_mrad), wros_write_i32_le(r$ext_force_mn), wros_write_i32_le(r$digital_in_mask))
}
wros_flexiv_robot_states_telemetry_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464994820L) return(NULL)
  r <- list(rdk_mode_code = wros_read_i32_le(b, 5L), fault_state_bit = wros_read_i32_le(b, 9L), joint_q_mrad = wros_read_i32_le(b, 13L), ext_force_mn = wros_read_i32_le(b, 17L), digital_in_mask = wros_read_i32_le(b, 21L))
  if (wros_flexiv_robot_states_telemetry_validate(r)) r else NULL
}
FlexivRobotStatesTelemetry <- list(sample = wros_flexiv_robot_states_telemetry_sample, validate = wros_flexiv_robot_states_telemetry_validate, encode = wros_flexiv_robot_states_telemetry_encode, decode = wros_flexiv_robot_states_telemetry_decode)
wros_new_flexiv_mode_lifecycle_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$enable_and_set_rdk_mode <- function(cmd) {
    w <- wros_flexiv_operational_mode_cmd_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_command_seq(cur, w)
  }
  out
}
FlexivModeLifecycleClient <- wros_new_flexiv_mode_lifecycle_client
wros_new_flexiv_rt_torque_motion_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$stream_joint_torque_command <- function(cmd) {
    w <- wros_flexiv_rt_joint_torque_cmd_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_command_seq(cur, w)
  }
  out
}
FlexivRtTorqueMotionClient <- wros_new_flexiv_rt_torque_motion_client
wros_new_flexiv_cartesian_gripper_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$set_cartesian_stiffness_and_gripper <- function(cmd) {
    w <- wros_flexiv_cartesian_impedance_cmd_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_command_seq(cur, w)
  }
  out
}
FlexivCartesianGripperClient <- wros_new_flexiv_cartesian_gripper_client
wros_new_flexiv_robot_states_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$decode_robot_states_and_digital_io <- function(cmd) {
    w <- wros_flexiv_robot_states_telemetry_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_feedback_seq(cur, w)
  }
  out
}
FlexivRobotStatesClient <- wros_new_flexiv_robot_states_client
wros_mujoco_submit_bytes <- 288L
wros_mujoco_result_bytes <- 40L
wros_mujoco_status_out_of_range <- 13L
wros_mujoco_nq <- 7L
wros_mujoco_nv <- 7L
wros_mujoco_nu <- 7L
wros_mujoco_direct_steps <- 128L
wros_native_method_chunks <- c(
  ',Gripper.getGripperStates,Gripper.grasp,Gripper.move,Gripper.stop,Model.getCoriolisForce,Model.getCoriolisMatrix,Model.getGravityForce,Model.getJacobian,Model.getJacobianDot,Model.getMassMatrix,Model.reload,Model.update,Robot.clearFault,Robot.connect,Robot.disconnect,Robot.enable,Robot.executePlan,Robot.executePrimitive,Robot.getGlobalVariables,Robot.getMode,Robot.getPlanInfo,Robot.getPlanNameList,Robot.getPrimitiveStates,Robot.info,Robot.isBusy,Robot.isConnected,Robot.isEnablingButtonPressed,Robot.isEstopReleased,Robot.isFault,Robot.isOperational,Robot.isRecoveryState,Robot.isStopped,Robot.pausePlan,Robot.readDigitalInput,Robot.resetCartesianStiffness,Robot.resetMaxContactWrench,Robot.resetNullSpacePosture,Robot.runAutoRecovery,Robot.sendCartesianMotionForce,Robot.sendJointPosition,Robot.setCartesianStiffness,Robot.setForceControlAxis,Robot.setForceControlFrame,Robot.setGlobalVariables,Robot.setMaxContactWrench,Robot.setMode,Robot.setNullSpacePosture,Robot.setPassiveForceControl,Robot.stop,Robot.switchTcp,Robot.writeDigitalOutput,getRobotStates,streamCartesianMotionForce,streamJointPosition,streamJointTorque,'
)
wros_native_group_chunks <- c(
  ',flexiv_rdk,'
)
.wros_native_method_env <- local({ e <- new.env(hash = TRUE, parent = emptyenv()); for (ch in wros_native_method_chunks) { for (k in strsplit(ch, ',', fixed = TRUE)[[1]]) if (nzchar(k)) assign(k, TRUE, envir = e) }; e })
.wros_native_group_env <- local({ e <- new.env(hash = TRUE, parent = emptyenv()); for (ch in wros_native_group_chunks) { for (k in strsplit(ch, ',', fixed = TRUE)[[1]]) if (nzchar(k)) assign(k, TRUE, envir = e) }; e })
wros_has_native_method <- function(name) {
  if (!is.character(name) || length(name) != 1L || is.na(name) || !nzchar(name)) return(FALSE)
  exists(name, envir = .wros_native_method_env, inherits = FALSE)
}
wros_has_native_group <- function(name) {
  if (!is.character(name) || length(name) != 1L || is.na(name) || !nzchar(name)) return(FALSE)
  exists(name, envir = .wros_native_group_env, inherits = FALSE)
}
wros_mujoco_submit_template_288 <- c(
  0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L,
  8L, 1L, 0L, 0L, 0L, 0L, 0L, 0L, 1L, 0L, 0L, 0L, 0L, 0L, 0L, 0L,
  1L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 1L, 0L, 0L, 0L, 0L, 0L, 0L, 0L,
  1L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 1L, 0L, 0L, 0L, 0L, 0L, 0L, 0L,
  1L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 19L, 0L, 0L, 0L, 0L, 0L, 0L, 0L,
  115L, 105L, 109L, 117L, 108L, 97L, 116L, 105L, 111L, 110L, 46L, 112L, 111L, 115L, 105L, 116L,
  105L, 111L, 110L, 32L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 36L, 174L, 149L, 136L, 66L,
  81L, 32L, 232L, 249L, 128L, 106L, 124L, 177L, 103L, 119L, 153L, 177L, 76L, 231L, 217L, 21L,
  232L, 47L, 195L, 59L, 126L, 246L, 177L, 105L, 126L, 188L, 196L, 25L, 0L, 0L, 0L, 0L,
  0L, 0L, 0L, 115L, 105L, 109L, 117L, 108L, 97L, 116L, 105L, 111L, 110L, 46L, 114L, 97L,
  100L, 105L, 97L, 110L, 46L, 108L, 111L, 103L, 105L, 99L, 97L, 108L, 32L, 0L, 0L, 0L,
  0L, 0L, 0L, 0L, 221L, 100L, 142L, 193L, 224L, 11L, 176L, 172L, 99L, 68L, 14L, 33L,
  34L, 201L, 227L, 220L, 155L, 233L, 230L, 53L, 255L, 59L, 178L, 247L, 124L, 138L, 69L, 58L,
  32L, 4L, 170L, 36L, 16L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 115L, 105L, 109L, 117L,
  108L, 97L, 116L, 105L, 111L, 110L, 46L, 106L, 111L, 105L, 110L, 116L, 4L, 0L, 0L, 0L,
  0L, 0L, 0L, 0L, 108L, 101L, 54L, 52L, 8L, 0L, 0L, 0L, 0L, 0L, 0L, 0L,
  0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L,
  0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L
)
wros_write_u64_le_into <- function(out, off1, v) {
  cur <- as.numeric(v)
  for (i in 0:7) {
    b <- cur %% 256
    out[off1 + i] <- as.integer(b)
    cur <- floor((cur - b) / 256)
  }
  out
}
wros_read_u64_le <- function(b, off1) {
  r <- 0; p <- 1
  for (i in 0:7) { r <- r + as.numeric(b[off1 + i]) * p; p <- p * 256 }
  r
}
wros_mrad_f64_le_bytes <- function(angle_mrad) {
  a <- as.numeric(angle_mrad)
  if (a == 0) return(rep(0L, 8L))
  sign <- if (a < 0) 1 else 0
  n <- abs(a); d <- 1000; e <- 0
  while (n >= d * 2) { d <- d * 2; e <- e + 1 }
  while (n < d) { n <- n * 2; e <- e - 1 }
  n <- n - d
  hi20 <- 0; mid16 <- 0; lo16 <- 0
  for (b in 1:20) { n <- n * 2; hi20 <- hi20 * 2; if (n >= d) { hi20 <- hi20 + 1; n <- n - d } }
  for (b in 1:16) { n <- n * 2; mid16 <- mid16 * 2; if (n >= d) { mid16 <- mid16 + 1; n <- n - d } }
  for (b in 1:16) { n <- n * 2; lo16 <- lo16 * 2; if (n >= d) { lo16 <- lo16 + 1; n <- n - d } }
  if (n * 2 > d || (n * 2 == d && (lo16 %% 2) == 1)) {
    lo16 <- lo16 + 1
    if (lo16 == 65536) { lo16 <- 0; mid16 <- mid16 + 1; if (mid16 == 65536) { mid16 <- 0; hi20 <- hi20 + 1; if (hi20 == 1048576) { hi20 <- 0; e <- e + 1 } } }
  }
  hi20_hi4 <- floor(hi20 / 65536)
  b45 <- hi20 %% 65536
  b67 <- (sign * 2048 + (e + 1023)) * 16 + hi20_hi4
  as.integer(c(lo16 %% 256, floor(lo16 / 256) %% 256, mid16 %% 256, floor(mid16 / 256) %% 256, b45 %% 256, floor(b45 / 256) %% 256, b67 %% 256, floor(b67 / 256) %% 256))
}
wros_is_int <- function(v) is.numeric(v) && length(v) == 1L && !is.na(v) && is.finite(v) && v == trunc(v)
wros_is_u64 <- function(v) wros_is_int(v) && v >= 0 && v <= 9007199254740991
wros_is_bytes_min <- function(b, min_len) {
  if (length(b) < min_len) return(FALSE)
  if (is.raw(b)) return(TRUE)
  if (!is.numeric(b) || is.logical(b)) return(FALSE)
  xs <- b[seq_len(min_len)]
  all(!is.na(xs) & is.finite(xs) & xs == trunc(xs) & xs >= 0 & xs <= 255)
}
wros_mujoco_admit_target_mrad <- function(angle_mrad) wros_is_int_in(angle_mrad, -1000, 1000)
wros_mujoco_compute_pd_milli <- function(target_mrad, qpos_mrad, qvel_mrad_s) {
  if (!wros_is_int(target_mrad) || !wros_is_int(qpos_mrad) || !wros_is_int(qvel_mrad_s)) return(NULL)
  num <- 2000 * (as.numeric(target_mrad) - as.numeric(qpos_mrad)) - 100 * as.numeric(qvel_mrad_s)
  q <- trunc(num / 1000)
  if (q > 1000) return(1000L)
  if (q < -1000) return(-1000L)
  as.integer(q)
}
wros_mujoco_encode_driver_submit <- function(seq, deadline_ns, angle_mrad) {
  if (!wros_is_u64(seq) || !wros_is_u64(deadline_ns) || !wros_mujoco_admit_target_mrad(angle_mrad)) return(NULL)
  out <- wros_mujoco_submit_template_288
  out <- wros_write_u64_le_into(out, 1L, seq)
  out <- wros_write_u64_le_into(out, 9L, deadline_ns)
  out <- wros_write_u64_le_into(out, 33L, seq)
  fb <- wros_mrad_f64_le_bytes(angle_mrad)
  out[257L:264L] <- fb
  out <- wros_write_u64_le_into(out, 281L, deadline_ns)
  out
}
wros_mujoco_decode_driver_result <- function(frame) {
  if (!wros_is_bytes_min(frame, 24L)) return(NULL)
  list(remote_status = wros_read_u64_le(frame, 1L), body_len = wros_read_u64_le(frame, 9L), echoed_seq = wros_read_u64_le(frame, 17L))
}
