# Complete GNU R robot interface, ObservationRecord, DriverEnvelope, and RobotClient for kinova.
if (!exists("wros_project_bytes", inherits = TRUE)) sys.source("uwrosv2/platform/kinova/observation.R", envir = environment())
wros_extension_module <- "uwvm_ros_v2.platform_extension.kinova.v1"
wros_default_version <- 518
wros_default_profile_id <- 1530776326
wros_has_profile <- TRUE
wros_has_rt <- FALSE
wros_profile_count <- 55L
wros_wire_type_count <- 55L
wros_official_record_count <- 55L
wros_official_constant_count <- 22L
wros_route_count <- 11489L
wros_route_sample_count <- 16L
wros_feedback_route_count <- 1921L
wros_command_route_count <- 9568L
wros_rt_op_count <- 0L
wros_native_method_count <- 622L
wros_operations <- c(
  "kinova.version", "kinova.profile", "kinova.wire.decode", "kinova.wire.encode",
  "kinova.feedback.submit", "kinova.feedback.take", "kinova.command.submit", "kinova.command.result"
)
wros_profiles <- list(
  PROFILE_JACO_1_0_0_1_0_0 = 996754363, PROFILE_JACO_1_0_1_1_0_1 = 4252020531, PROFILE_JACO_INDIGO_0_0_1 = 2517841796, PROFILE_JACO_JACO_0_0_1_0_0_1 = 1537690239,
  PROFILE_JACO_KINETIC_0_0_1 = 1110659435, PROFILE_JACO_MELODIC_0_0_1 = 2070572997, PROFILE_JACO_NOETIC_0_0_1 = 1004187800, PROFILE_JACO_V1_1_0_1_1_0 = 2626538407,
  PROFILE_JACO_V1_1_1_1_1_1 = 3778592903, PROFILE_JACO_V1_2_1_1_2_1 = 237490063, PROFILE_KORTEX_2_0_0 = 1316056010, PROFILE_KORTEX_2_1_0 = 894343729,
  PROFILE_KORTEX_2_2_0 = 2764038676, PROFILE_KORTEX_2_3_0 = 2342326395, PROFILE_KORTEX_2_5_0 = 161479101, PROFILE_KORTEX_2_6_0 = 3631379712,
  PROFILE_KORTEX_2_7_0 = 3762116711, PROFILE_KORTEX_2_8_0 = 3618856002, PROFILE_KORTEX_3_2_0 = 654712647, PROFILE_KORTEX_3_3_0 = 544764000,
  PROFILE_KORTEX_3_4_0 = 4250127377, PROFILE_LINK6_HUMBLE_1_0_0 = 1324670092, PROFILE_LINK6_JAZZY_1_0_0 = 1330559455, PROFILE_MOVO_KINETIC_1_0_0 = 1002977135,
  PROFILE_MOVO_MASTER_1_0_0 = 551253184, PROFILE_MOVO_V1_0_0_1_0_0 = 395688067, PROFILE_MOVO_V1_1_0_1_1_0 = 1701847651, PROFILE_ROS1_1_1_4_1_1_4 = 2728073951,
  PROFILE_ROS1_KINETIC_2_2_2 = 233354514, PROFILE_ROS1_MELODIC_2_2_2 = 3908212288, PROFILE_ROS1_NOETIC_2_2_2 = 1737363909, PROFILE_ROS1_V1_1_6_1_1_6 = 1224086875,
  PROFILE_ROS1_V2_0_0_2_0_0 = 2412909835, PROFILE_ROS1_V2_1_0_2_1_0 = 3121615379, PROFILE_ROS1_V2_1_1_2_1_1 = 1120935907, PROFILE_ROS1_V2_2_0_2_2_0 = 523281883,
  PROFILE_ROS1_V2_2_1_2_2_1 = 1445346019, PROFILE_ROS1_V2_2_2_2_2_2 = 3150080011, PROFILE_ROS1_V2_3_0_2_3_0 = 3458421539, PROFILE_ROS1_V2_5_2_2_5_2 = 3913900867,
  PROFILE_ROS2_0_1_0_0_1_0 = 1953192282, PROFILE_ROS2_0_2_0_0_2_0 = 2493831218, PROFILE_ROS2_0_2_1_0_2_1 = 532909482, PROFILE_ROS2_0_2_2_0_2_2 = 1078484162,
  PROFILE_ROS2_0_2_3_0_2_3 = 3236675610, PROFILE_ROS2_0_2_4_0_2_4 = 3299391026, PROFILE_ROS2_0_2_5_0_2_5 = 462246282, PROFILE_ROS2_0_2_6_0_2_6 = 1379672706,
  PROFILE_ROS2_04_24_2023_FREEZE_0_1_0 = 957899054, PROFILE_ROS2_HUMBLE_0_2_3 = 3128152166, PROFILE_ROS2_JAZZY_0_2_6 = 1530776326, PROFILE_ROS2_MAIN_0_2_5 = 826630046,
  PROFILE_VISION1_1_1_4_1_1_4 = 3432281237, PROFILE_VISION1_MASTER_1_0_0 = 2160365658, PROFILE_VISION2_ROS2_1_0_0 = 1004327165
)
wros_wire_types <- list(
  WIRE_TYPE_EXAMPLE_INTERFACES_MSG_BOOL = 73513993, WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = 120001644, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = 190631043, WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE = 233314272,
  WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489, WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_SENDGOAL_REQUEST = 384301588, WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND = 386927652, WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL = 406361709,
  WIRE_TYPE_STD_MSGS_MSG_FLOAT64 = 429464344, WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE = 444847766, WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE = 504552599, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = 674125851,
  WIRE_TYPE_EXAMPLE_INTERFACES_SRV_TRIGGER_RESPONSE = 676667939, WIRE_TYPE_EXAMPLE_INTERFACES_SRV_TRIGGER_REQUEST = 828386813, WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = 856739846, WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_GETRESULT_RESPONSE = 966192562,
  WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = 1082430533, WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = 1127843338, WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY = 1303890382,
  WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = 1385888647, WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = 1468727807, WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_RESULT = 1954551322, WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION = 2007778622,
  WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = 2062206021, WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = 2076999440, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = 2078656193, WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT = 2159287147,
  WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST = 2164356777, WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = 2170580265, WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK = 2443909577, WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST = 2478991880,
  WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST = 2481692989, WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE = 2612483939, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = 2709551861, WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210,
  WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673, WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE = 2793640100, WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_GETRESULT_REQUEST = 2795060334, WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008,
  WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_GOAL = 2875813468, WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = 2975255862, WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_FEEDBACKMESSAGE = 2989102479, WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_FEEDBACK = 3026667480,
  WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT = 3073711352, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = 3490289368, WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987, WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_SENDGOAL_RESPONSE = 3604609272,
  WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = 3610239674, WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = 3637406015, WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = 3690838273,
  WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = 3732943991, WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = 4013926049, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = 4103457345
)
wros_official_constants <- list(
  CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED = 6L, CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED = 1L, CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED = 5L, CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING = 3L,
  CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING = 2L, CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED = 4L, CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN = 0L, CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED = 3L,
  CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE = 0L, CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED = 1L, CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID = 2L, CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED = -5L,
  CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL = -1L, CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS = -2L, CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP = -3L, CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED = -4L,
  CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL = 0L, CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION = 5L, CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION = 4L, CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS = 1L,
  CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS = 2L, CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS = 3L
)
wros_official_records <- c(
  "action_msgs/msg/GoalInfo", "action_msgs/msg/GoalStatus", "action_msgs/msg/GoalStatusArray", "action_msgs/srv/CancelGoal_Request",
  "action_msgs/srv/CancelGoal_Response", "builtin_interfaces/msg/Duration", "builtin_interfaces/msg/Time", "control_msgs/action/FollowJointTrajectory_Feedback",
  "control_msgs/action/FollowJointTrajectory_FeedbackMessage", "control_msgs/action/FollowJointTrajectory_GetResult_Request", "control_msgs/action/FollowJointTrajectory_GetResult_Response", "control_msgs/action/FollowJointTrajectory_Goal",
  "control_msgs/action/FollowJointTrajectory_Result", "control_msgs/action/FollowJointTrajectory_SendGoal_Request", "control_msgs/action/FollowJointTrajectory_SendGoal_Response", "control_msgs/action/GripperCommand_Feedback",
  "control_msgs/action/GripperCommand_FeedbackMessage", "control_msgs/action/GripperCommand_GetResult_Request", "control_msgs/action/GripperCommand_GetResult_Response", "control_msgs/action/GripperCommand_Goal",
  "control_msgs/action/GripperCommand_Result", "control_msgs/action/GripperCommand_SendGoal_Request", "control_msgs/action/GripperCommand_SendGoal_Response", "control_msgs/action/ParallelGripperCommand_Feedback",
  "control_msgs/action/ParallelGripperCommand_FeedbackMessage", "control_msgs/action/ParallelGripperCommand_GetResult_Request", "control_msgs/action/ParallelGripperCommand_GetResult_Response", "control_msgs/action/ParallelGripperCommand_Goal",
  "control_msgs/action/ParallelGripperCommand_Result", "control_msgs/action/ParallelGripperCommand_SendGoal_Request", "control_msgs/action/ParallelGripperCommand_SendGoal_Response", "control_msgs/msg/GripperCommand",
  "control_msgs/msg/JointComponentTolerance", "control_msgs/msg/JointTolerance", "control_msgs/msg/JointTrajectoryControllerState", "control_msgs/srv/QueryTrajectoryState_Request",
  "control_msgs/srv/QueryTrajectoryState_Response", "example_interfaces/msg/Bool", "example_interfaces/srv/Trigger_Request", "example_interfaces/srv/Trigger_Response",
  "geometry_msgs/msg/Quaternion", "geometry_msgs/msg/Transform", "geometry_msgs/msg/Twist", "geometry_msgs/msg/Vector3",
  "sensor_msgs/msg/JointState", "std_msgs/msg/Float64", "std_msgs/msg/Float64MultiArray", "std_msgs/msg/Header",
  "std_msgs/msg/MultiArrayDimension", "std_msgs/msg/MultiArrayLayout", "trajectory_msgs/msg/JointTrajectory", "trajectory_msgs/msg/JointTrajectoryPoint",
  "trajectory_msgs/msg/MultiDOFJointTrajectory", "trajectory_msgs/msg/MultiDOFJointTrajectoryPoint", "unique_identifier_msgs/msg/UUID"
)
wros_routes <- c(
  "/arm_joint_angles/feedback", "/arm_joint_angles/result", "/arm_joint_angles/status", "/arm_pose/feedback",
  "/arm_pose/result", "/arm_pose/status", "/classic/comm/GetDeviceCount", "/classic/comm/GetDevices",
  "/classic/usbcommand/GetAPIVersion", "/classic/usbcommand/GetActualTrajectoryInfo", "/classic/usbcommand/GetActuatorAcceleration", "/classic/comm/CloseCommunication",
  "/classic/comm/InitCommunication", "/classic/comm/ScanForNewDevice", "/classic/comm/SendPacket", "/classic/comm/SetActiveDevice"
)
wros_feedback_routes <- c(
  "/arm_joint_angles/feedback", "/arm_joint_angles/result", "/arm_joint_angles/status", "/arm_pose/feedback",
  "/arm_pose/result", "/arm_pose/status"
)
wros_command_routes <- c(
  "/classic/comm/GetDeviceCount", "/classic/comm/GetDevices", "/classic/usbcommand/GetAPIVersion", "/classic/usbcommand/GetActualTrajectoryInfo",
  "/classic/usbcommand/GetActuatorAcceleration", "/classic/comm/CloseCommunication", "/classic/comm/InitCommunication", "/classic/comm/ScanForNewDevice",
  "/classic/comm/SendPacket", "/classic/comm/SetActiveDevice"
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
  list(name = "feedback_id_identifier", num = 0L, idx = 0L, off = 1L, w = 4L, big = FALSE, sample = c(210L, 4L, 0L, 0L)),
  list(name = "jitter_comm", num = 2L, idx = 0L, off = 9L, w = 4L, big = FALSE, sample = c(150L, 0L, 0L, 0L)),
  list(name = "voltage", num = 7L, idx = 0L, off = 29L, w = 4L, big = FALSE, sample = c(0L, 0L, 62L, 66L)),
  list(name = "temperature_motor", num = 8L, idx = 0L, off = 33L, w = 4L, big = FALSE, sample = c(0L, 0L, 41L, 66L))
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
    v <- wros_project_bytes(data, n, 0L, f$num, f$idx, loc)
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
      if (!is.null(transport)) transport("kinova.version") else wros_default_version
    },
    profile = function() {
      if (!wros_has_profile) 0L
      else if (!is.null(transport)) transport("kinova.profile") else wros_default_profile_id
    },
    encode_wire = function(tid, payload, big = FALSE) {
      if (!is.null(transport)) transport("kinova.wire.encode", tid, big, memory_index, payload) else list(status = 0L, bytes = payload)
    },
    decode_wire = function(tid, wire, rmw = FALSE) {
      if (!is.null(transport)) transport("kinova.wire.decode", tid, rmw, memory_index, wire) else list(status = 0L, bytes = wire)
    },
    feedback_submit = function(req) {
      if (!is.null(transport)) transport("kinova.feedback.submit", capability, memory_index, req) else list(status = 0L, bytes = req)
    },
    feedback_take = function(req) {
      if (!is.null(transport)) transport("kinova.feedback.take", capability, memory_index, req) else list(status = 0L, bytes = integer(0))
    },
    command_submit = function(req) {
      if (!is.null(transport)) transport("kinova.command.submit", capability, memory_index, req) else list(status = 0L, bytes = req)
    },
    command_result = function(req) {
      if (!is.null(transport)) transport("kinova.command.result", capability, memory_index, req) else list(status = 0L, bytes = integer(0))
    },
    submit_command_seq = function(seq, payload) {
      env <- wros_encode_command_envelope(seq, payload)
      if (is.null(env)) return(list(status = 22L, bytes = integer(0)))
      if (!is.null(transport)) transport("kinova.command.submit", capability, memory_index, env) else list(status = 0L, bytes = env)
    },
    submit_feedback_seq = function(seq, payload) {
      env <- wros_encode_command_envelope(seq, payload)
      if (is.null(env)) return(list(status = 22L, bytes = integer(0)))
      if (!is.null(transport)) transport("kinova.feedback.submit", capability, memory_index, env) else list(status = 0L, bytes = env)
    },
    encode_observation_wire = function(rec, tid = 0L, big = FALSE) {
      raw <- wros_encode_observation(rec)
      if (is.null(raw)) return(list(status = 22L, bytes = integer(0)))
      if (!is.null(transport)) transport("kinova.wire.encode", tid, big, memory_index, raw) else list(status = 0L, bytes = raw)
    }
  )
}

wros_domain_dof <- 7L
wros_domain_control_hz <- 1000L
wros_domain_enums <- list(
  KORTEX_SERVO_SINGLE_LEVEL = 2L, KORTEX_SERVO_LOW_LEVEL = 3L, KORTEX_ARM_READY = 3L, KORTEX_FAULT_CLEAR = 1L, KORTEX_CTRL_POSITION = 1L, KORTEX_CTRL_TORQUE = 3L, KORTEX_GRIPPER_POSITION = 3L, KORTEX_TOOL_TWIST = 2L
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
wros_kortex_servoing_mode_cmd_sample <- function() list(servoing_mode_code = 3L, ctrl_mode_code = 1L, clear_faults_bit = 1L, brake_engage_bit = 0L, session_id = 100L)
wros_kortex_servoing_mode_cmd_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$servoing_mode_code, 0L, 4L)) return(FALSE)
  if (!wros_is_int_in(r$ctrl_mode_code, 0L, 4L)) return(FALSE)
  if (!wros_is_int_in(r$clear_faults_bit, 0L, 1L)) return(FALSE)
  if (!wros_is_int_in(r$brake_engage_bit, 0L, 1L)) return(FALSE)
  if (!wros_is_int_in(r$session_id, 1L, 99999L)) return(FALSE)
  TRUE
}
wros_kortex_servoing_mode_cmd_encode <- function(r) {
  if (!wros_kortex_servoing_mode_cmd_validate(r)) return(NULL)
  c(wros_write_i32_le(1464995841), wros_write_i32_le(r$servoing_mode_code), wros_write_i32_le(r$ctrl_mode_code), wros_write_i32_le(r$clear_faults_bit), wros_write_i32_le(r$brake_engage_bit), wros_write_i32_le(r$session_id))
}
wros_kortex_servoing_mode_cmd_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464995841L) return(NULL)
  r <- list(servoing_mode_code = wros_read_i32_le(b, 5L), ctrl_mode_code = wros_read_i32_le(b, 9L), clear_faults_bit = wros_read_i32_le(b, 13L), brake_engage_bit = wros_read_i32_le(b, 17L), session_id = wros_read_i32_le(b, 21L))
  if (wros_kortex_servoing_mode_cmd_validate(r)) r else NULL
}
KortexServoingModeCmd <- list(sample = wros_kortex_servoing_mode_cmd_sample, validate = wros_kortex_servoing_mode_cmd_validate, encode = wros_kortex_servoing_mode_cmd_encode, decode = wros_kortex_servoing_mode_cmd_decode)
wros_kortex_cyclic_actuator_cmd_sample <- function() list(actuator_idx = 2L, cmd_flags = 1L, position_mdeg = 90000L, velocity_mdeg_s = 12000L, torque_mnm = 4200L)
wros_kortex_cyclic_actuator_cmd_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$actuator_idx, 0L, 6L)) return(FALSE)
  if (!wros_is_int_in(r$cmd_flags, 0L, 15L)) return(FALSE)
  if (!wros_is_int_in(r$position_mdeg, 0L, 360000L)) return(FALSE)
  if (!wros_is_int_in(r$velocity_mdeg_s, -80000L, 80000L)) return(FALSE)
  if (!wros_is_int_in(r$torque_mnm, -50000L, 50000L)) return(FALSE)
  TRUE
}
wros_kortex_cyclic_actuator_cmd_encode <- function(r) {
  if (!wros_kortex_cyclic_actuator_cmd_validate(r)) return(NULL)
  c(wros_write_i32_le(1464995842), wros_write_i32_le(r$actuator_idx), wros_write_i32_le(r$cmd_flags), wros_write_i32_le(r$position_mdeg), wros_write_i32_le(r$velocity_mdeg_s), wros_write_i32_le(r$torque_mnm))
}
wros_kortex_cyclic_actuator_cmd_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464995842L) return(NULL)
  r <- list(actuator_idx = wros_read_i32_le(b, 5L), cmd_flags = wros_read_i32_le(b, 9L), position_mdeg = wros_read_i32_le(b, 13L), velocity_mdeg_s = wros_read_i32_le(b, 17L), torque_mnm = wros_read_i32_le(b, 21L))
  if (wros_kortex_cyclic_actuator_cmd_validate(r)) r else NULL
}
KortexCyclicActuatorCmd <- list(sample = wros_kortex_cyclic_actuator_cmd_sample, validate = wros_kortex_cyclic_actuator_cmd_validate, encode = wros_kortex_cyclic_actuator_cmd_encode, decode = wros_kortex_cyclic_actuator_cmd_decode)
wros_kortex_gripper_finger_cmd_sample <- function() list(gripper_mode_code = 3L, finger_id = 0L, position_permille = 480L, speed_permille = 500L, force_permille = 350L)
wros_kortex_gripper_finger_cmd_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$gripper_mode_code, 1L, 3L)) return(FALSE)
  if (!wros_is_int_in(r$finger_id, 0L, 1L)) return(FALSE)
  if (!wros_is_int_in(r$position_permille, 0L, 1000L)) return(FALSE)
  if (!wros_is_int_in(r$speed_permille, 0L, 1000L)) return(FALSE)
  if (!wros_is_int_in(r$force_permille, 0L, 1000L)) return(FALSE)
  TRUE
}
wros_kortex_gripper_finger_cmd_encode <- function(r) {
  if (!wros_kortex_gripper_finger_cmd_validate(r)) return(NULL)
  c(wros_write_i32_le(1464995843), wros_write_i32_le(r$gripper_mode_code), wros_write_i32_le(r$finger_id), wros_write_i32_le(r$position_permille), wros_write_i32_le(r$speed_permille), wros_write_i32_le(r$force_permille))
}
wros_kortex_gripper_finger_cmd_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464995843L) return(NULL)
  r <- list(gripper_mode_code = wros_read_i32_le(b, 5L), finger_id = wros_read_i32_le(b, 9L), position_permille = wros_read_i32_le(b, 13L), speed_permille = wros_read_i32_le(b, 17L), force_permille = wros_read_i32_le(b, 21L))
  if (wros_kortex_gripper_finger_cmd_validate(r)) r else NULL
}
KortexGripperFingerCmd <- list(sample = wros_kortex_gripper_finger_cmd_sample, validate = wros_kortex_gripper_finger_cmd_validate, encode = wros_kortex_gripper_finger_cmd_encode, decode = wros_kortex_gripper_finger_cmd_decode)
wros_kortex_cyclic_telemetry_sample <- function() list(arm_state_code = 3L, bus_voltage_mv = 24100L, actuator_pos_mdeg = 89980L, motor_current_ma = 1450L, fault_bank_a = 0L)
wros_kortex_cyclic_telemetry_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$arm_state_code, 0L, 8L)) return(FALSE)
  if (!wros_is_int_in(r$bus_voltage_mv, 18000L, 29000L)) return(FALSE)
  if (!wros_is_int_in(r$actuator_pos_mdeg, 0L, 360000L)) return(FALSE)
  if (!wros_is_int_in(r$motor_current_ma, -10000L, 10000L)) return(FALSE)
  if (!wros_is_int_in(r$fault_bank_a, 0L, 65535L)) return(FALSE)
  TRUE
}
wros_kortex_cyclic_telemetry_encode <- function(r) {
  if (!wros_kortex_cyclic_telemetry_validate(r)) return(NULL)
  c(wros_write_i32_le(1464995844), wros_write_i32_le(r$arm_state_code), wros_write_i32_le(r$bus_voltage_mv), wros_write_i32_le(r$actuator_pos_mdeg), wros_write_i32_le(r$motor_current_ma), wros_write_i32_le(r$fault_bank_a))
}
wros_kortex_cyclic_telemetry_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464995844L) return(NULL)
  r <- list(arm_state_code = wros_read_i32_le(b, 5L), bus_voltage_mv = wros_read_i32_le(b, 9L), actuator_pos_mdeg = wros_read_i32_le(b, 13L), motor_current_ma = wros_read_i32_le(b, 17L), fault_bank_a = wros_read_i32_le(b, 21L))
  if (wros_kortex_cyclic_telemetry_validate(r)) r else NULL
}
KortexCyclicTelemetry <- list(sample = wros_kortex_cyclic_telemetry_sample, validate = wros_kortex_cyclic_telemetry_validate, encode = wros_kortex_cyclic_telemetry_encode, decode = wros_kortex_cyclic_telemetry_decode)
wros_new_kortex_base_config_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$configure_servoing_and_faults <- function(cmd) {
    w <- wros_kortex_servoing_mode_cmd_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_command_seq(cur, w)
  }
  out
}
KortexBaseConfigClient <- wros_new_kortex_base_config_client
wros_new_kortex_base_cyclic_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$refresh_cyclic_actuator_cmd <- function(cmd) {
    w <- wros_kortex_cyclic_actuator_cmd_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_command_seq(cur, w)
  }
  out
}
KortexBaseCyclicClient <- wros_new_kortex_base_cyclic_client
wros_new_kortex_gripper_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$send_gripper_command <- function(cmd) {
    w <- wros_kortex_gripper_finger_cmd_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_command_seq(cur, w)
  }
  out
}
KortexGripperClient <- wros_new_kortex_gripper_client
wros_new_kortex_feedback_telemetry_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$decode_actuator_cyclic_feedback <- function(cmd) {
    w <- wros_kortex_cyclic_telemetry_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_feedback_seq(cur, w)
  }
  out
}
KortexFeedbackTelemetryClient <- wros_new_kortex_feedback_telemetry_client
wros_mujoco_submit_bytes <- 288L
wros_mujoco_result_bytes <- 40L
wros_mujoco_status_out_of_range <- 13L
wros_mujoco_nq <- 7L
wros_mujoco_nv <- 7L
wros_mujoco_nu <- 7L
wros_mujoco_direct_steps <- 128L
wros_native_method_chunks <- c(
  ',ethcomm.Ethernet_Communication_BroadcastSendPacket,ethcomm.Ethernet_Communication_CloseCommunication,ethcomm.Ethernet_Communication_GetActiveDevice,ethcomm.Ethernet_Communication_GetDeviceCount,ethcomm.Ethernet_Communication_GetDevices,ethcomm.Ethernet_Communication_InitCommunication,ethcomm.Ethernet_Communication_InitCommunicationEthernet,ethcomm.Ethernet_Communication_InitDataStructures,ethcomm.Ethernet_Communication_OpenRS485_Activate,ethcomm.Ethernet_Communication_OpenRS485_Read,ethcomm.Ethernet_Communication_OpenRS485_Write,ethcomm.Ethernet_Communication_ScanForNewDevice,ethcomm.Ethernet_Communication_SendPacket,ethcomm.Ethernet_Communication_SendPacketList,ethcomm.Ethernet_Communication_SetActiveDevice,ethcommand.Ethernet_ActivateCollisionAutomaticAvoidance,ethcommand.Ethernet_ActivateExtraProtectionPinchingWrist,ethcommand.Ethernet_ActivateSingularityAutomaticAvoidance,ethcommand.Ethernet_ClearErrorLog,ethcommand.Ethernet_CloseAPI,ethcommand.Ethernet_EraseAllProtectionZones,ethcommand.Ethernet_EraseAllTrajectories,ethcommand.Ethernet_GetAPIVersion,ethcommand.Ethernet_GetActualTrajectoryInfo,ethcommand.Ethernet_GetActuatorAcceleration,ethcommand.Ethernet_GetActuatorsPosition,ethcommand.Ethernet_GetAllRobotIdentity,ethcommand.Ethernet_GetAngularCommand,ethcommand.Ethernet_GetAngularCurrent,ethcommand.Ethernet_GetAngularCurrentMotor,ethcommand.Ethernet_GetAngularForce,ethcommand.Ethernet_GetAngularForceGravityFree,ethcommand.Ethernet_GetAngularPosition,ethcommand.Ethernet_GetAngularTorqueCommand,ethcommand.Ethernet_GetAngularTorqueGravityEstimation,ethcommand.Ethernet_GetAngularVelocity,ethcommand.Ethernet_GetCartesianCommand,ethcommand.Ethernet_GetCartesianForce,ethcommand.Ethernet_GetCartesianPosition,ethcommand.Ethernet_GetClientConfigurations,',
  ',ethcommand.Ethernet_GetCodeVersion,ethcommand.Ethernet_GetCommandVelocity,ethcommand.Ethernet_GetControlMapping,ethcommand.Ethernet_GetControlType,ethcommand.Ethernet_GetDevValue,ethcommand.Ethernet_GetDevices,ethcommand.Ethernet_GetEndEffectorOffset,ethcommand.Ethernet_GetEthernetConfiguration,ethcommand.Ethernet_GetForcesInfo,ethcommand.Ethernet_GetGeneralInformations,ethcommand.Ethernet_GetGlobalTrajectoryInfo,ethcommand.Ethernet_GetGripperStatus,ethcommand.Ethernet_GetJoystickValue,ethcommand.Ethernet_GetPeripheralInventory,ethcommand.Ethernet_GetPositionCurrentActuators,ethcommand.Ethernet_GetProtectionZone,ethcommand.Ethernet_GetQuickStatus,ethcommand.Ethernet_GetRobotIdentity,ethcommand.Ethernet_GetSensorsInfo,ethcommand.Ethernet_GetSingularityVector,ethcommand.Ethernet_GetSpasmFilterValues,ethcommand.Ethernet_GetSystemError,ethcommand.Ethernet_GetSystemErrorCount,ethcommand.Ethernet_GetTrajectoryTorqueMode,'
)
wros_native_group_chunks <- c(
  ',kinova_classic,kinova_cyclic,vendor_native,'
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
