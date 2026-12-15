# Complete GNU R robot interface, ObservationRecord, DriverEnvelope, and RobotClient for deep_robotics.
if (!exists("wros_project_bytes", inherits = TRUE)) sys.source("uwrosv2/platform/deep_robotics/observation.R", envir = environment())
wros_extension_module <- "uwvm_ros_v2.platform_extension.deep_robotics.v1"
wros_default_version <- 65792
wros_default_profile_id <- 247606524
wros_has_profile <- TRUE
wros_has_rt <- FALSE
wros_profile_count <- 21L
wros_wire_type_count <- 44L
wros_official_record_count <- 44L
wros_official_constant_count <- 14L
wros_route_count <- 435L
wros_route_sample_count <- 16L
wros_feedback_route_count <- 197L
wros_command_route_count <- 238L
wros_rt_op_count <- 0L
wros_native_method_count <- 16L
wros_operations <- c(
  "deep_robotics.version", "deep_robotics.profile", "deep_robotics.wire.decode", "deep_robotics.wire.encode",
  "deep_robotics.feedback.submit", "deep_robotics.feedback.take", "deep_robotics.command.submit", "deep_robotics.command.result"
)
wros_profiles <- list(
  PROFILE_DR02_MONITOR_1_0_0 = 1560655757, PROFILE_DR02_PRO_SIM_1_2_0 = 4030549708, PROFILE_DR02_PRO_1_4_0 = 2278995488, PROFILE_DR02_STD_SIM_1_2_0 = 4005795130,
  PROFILE_DR02_STD_1_3_0 = 2332643467, PROFILE_DRDDS_1_1_0 = 247606524, PROFILE_LITE3_TRANSFER_0_0_0 = 3410881450, PROFILE_LITE3_UDP_0_1_0 = 2832499959,
  PROFILE_LITE3_1_3_0 = 3602970516, PROFILE_M20_MONITOR_1_0_0 = 2963382702, PROFILE_M20_PRO_1_4_1 = 2960084068, PROFILE_M20_1_4_1 = 1139889934,
  PROFILE_M20S_MONITOR_1_0_0 = 3213968151, PROFILE_M20S_1_4_1 = 13283751, PROFILE_ROBOTSERVER_SDK_MONITOR_0_1_0 = 749285645, PROFILE_S10_MONITOR_1_0_0 = 3586260183,
  PROFILE_S10_PIPER_1_0_0 = 1476170863, PROFILE_S10_1_4_1 = 422194407, PROFILE_X30_MONITOR_3_0_26 = 4011931858, PROFILE_X30_ROS1_4_0_0 = 3741754872,
  PROFILE_X30_UDP_2_2_90 = 83968907
)
wros_wire_types <- list(
  WIRE_TYPE_DRDDS_MSG_JOINTSDATACMD = 6503542, WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_RESPONSE = 88451506, WIRE_TYPE_DRDDS_MSG_NAVSAT = 320355540, WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489,
  WIRE_TYPE_DRDDS_SRV_STDSRVINT32_RESPONSE = 455343043, WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHT = 500446598, WIRE_TYPE_DRDDS_MSG_BATTERYDATAVALUE = 898730677, WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685,
  WIRE_TYPE_DRDDS_MSG_FAULTEVENTARRAY = 1169682312, WIRE_TYPE_STD_MSGS_MSG_STRING = 1195749121, WIRE_TYPE_SENSOR_MSGS_MSG_IMU = 1719955074, WIRE_TYPE_DRDDS_MSG_IMUDATA = 1833565664,
  WIRE_TYPE_DRDDS_MSG_MOTIONINFO = 2075917733, WIRE_TYPE_DRDDS_MSG_GAITVALUE = 2079150903, WIRE_TYPE_DRDDS_MSG_STDMSGINT32 = 2207489839, WIRE_TYPE_DRDDS_MSG_NAVCMDVALUE = 2261145161,
  WIRE_TYPE_DRDDS_MSG_JOINTSCMD = 2305776406, WIRE_TYPE_DRDDS_MSG_IMUDATAVALUE = 2431855057, WIRE_TYPE_DRDDS_MSG_JOINTS = 2447685958, WIRE_TYPE_DRDDS_MSG_STEERVALUE = 2508219293,
  WIRE_TYPE_DRDDS_MSG_JOINTDATACMD = 2528055727, WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673, WIRE_TYPE_DRDDS_MSG_JOINTSDATA = 2828764262, WIRE_TYPE_DRDDS_MSG_STEER = 2889427812,
  WIRE_TYPE_DRDDS_MSG_STDMSGFLOAT32 = 2891988608, WIRE_TYPE_DRDDS_MSG_BATTERYDATA = 2960186268, WIRE_TYPE_DRDDS_MSG_MOTIONINFOVALUE = 2985065866, WIRE_TYPE_DRDDS_MSG_MOTIONSTATEVALUE = 3040727479,
  WIRE_TYPE_DRDDS_MSG_NAVSATVALUE = 3047259309, WIRE_TYPE_DRDDS_MSG_JOINTCMDVALUE = 3090543092, WIRE_TYPE_DRDDS_MSG_JOINTDATA = 3199845825, WIRE_TYPE_DRDDS_MSG_STDSTATUS = 3224625190,
  WIRE_TYPE_DRDDS_MSG_JOINTVALUE = 3412194622, WIRE_TYPE_DRDDS_MSG_NAVCMD = 3535129880, WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987, WIRE_TYPE_DRDDS_MSG_FAULTEVENT = 3551257139,
  WIRE_TYPE_DRDDS_MSG_JOINTSDATACMDVALUE = 3644397911, WIRE_TYPE_DRDDS_MSG_GAIT = 3723199382, WIRE_TYPE_DRDDS_MSG_METATYPE = 3852858626, WIRE_TYPE_DRDDS_MSG_MOTIONSTATE = 3862930198,
  WIRE_TYPE_DRDDS_SRV_STDSRVINT32_REQUEST = 3865500445, WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHTVALUE = 3920556359, WIRE_TYPE_DRDDS_MSG_JOINTSDATAVALUE = 4030343271, WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_REQUEST = 4082438254
)
wros_official_constants <- list(
  CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ALERT = 6L, CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_CRITICAL = 5L, CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_DEBUG = 0L, CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_EMERG = 7L,
  CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ERROR = 4L, CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_INFO = 1L, CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_NOTICE = 2L, CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_WARN = 3L,
  CONST_DRDDS_MSG_FAULTEVENT_TYPE_START = 1L, CONST_DRDDS_MSG_FAULTEVENT_TYPE_STOP = 2L, CONST_DRDDS_MSG_GAIT_GAIT_TROT = 1L, CONST_DRDDS_MSG_GAIT_GAIT_PRONK = 2L,
  CONST_DRDDS_MSG_ROBOTSTATE_MODE_STAND = 1L, CONST_DRDDS_MSG_ROBOTSTATE_MODE_DAMPING = 0L
)
wros_official_records <- c(
  "builtin_interfaces/msg/Time", "drdds/msg/BatteryData", "drdds/msg/BatteryDataValue", "drdds/msg/FaultEvent",
  "drdds/msg/FaultEventArray", "drdds/msg/Gait", "drdds/msg/GaitValue", "drdds/msg/ImuData",
  "drdds/msg/ImuDataValue", "drdds/msg/JointCmdValue", "drdds/msg/JointData", "drdds/msg/JointDataCmd",
  "drdds/msg/JointValue", "drdds/msg/Joints", "drdds/msg/JointsCmd", "drdds/msg/JointsData",
  "drdds/msg/JointsDataCmd", "drdds/msg/JointsDataCmdValue", "drdds/msg/JointsDataValue", "drdds/msg/LedStatusLight",
  "drdds/msg/LedStatusLightValue", "drdds/msg/MetaType", "drdds/msg/MotionInfo", "drdds/msg/MotionInfoValue",
  "drdds/msg/MotionState", "drdds/msg/MotionStateValue", "drdds/msg/NavCmd", "drdds/msg/NavCmdValue",
  "drdds/msg/NavSat", "drdds/msg/NavSatValue", "drdds/msg/StdMsgFloat32", "drdds/msg/StdMsgInt32",
  "drdds/msg/StdStatus", "drdds/msg/Steer", "drdds/msg/SteerValue", "drdds/srv/StdSrvInt32_Request",
  "drdds/srv/StdSrvInt32_Response", "drdds/srv/StdSrvString_Request", "drdds/srv/StdSrvString_Response", "geometry_msgs/msg/Quaternion",
  "geometry_msgs/msg/Vector3", "sensor_msgs/msg/Imu", "std_msgs/msg/Header", "std_msgs/msg/String"
)
wros_routes <- c(
  "/monitor/3145729/15728640", "/monitor/3145730/15728640", "/monitor/3145828/15728640", "/monitor/3145855/15728640",
  "/IMU_DATA_BASE", "/IMU_DATA_HEAD", "/monitor/3145730/4194305", "/DEVELOPER_MODE",
  "/site_bind/drdds/srv/StdSrvInt32", "/DEVELOPER_MODE", "/site_bind/drdds/srv/StdSrvInt32", "/monitor/3145729/1048578",
  "/monitor/3145729/2097154", "/monitor/3145729/3145730", "/monitor/3145730/4194306", "/monitor/3145828/5"
)
wros_feedback_routes <- c(
  "/monitor/3145729/15728640", "/monitor/3145730/15728640", "/monitor/3145828/15728640", "/monitor/3145855/15728640",
  "/IMU_DATA_BASE", "/IMU_DATA_HEAD"
)
wros_command_routes <- c(
  "/monitor/3145730/4194305", "/DEVELOPER_MODE", "/site_bind/drdds/srv/StdSrvInt32", "/monitor/3145729/1048578",
  "/monitor/3145729/2097154", "/monitor/3145729/3145730", "/monitor/3145730/4194306", "/monitor/3145828/5"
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
  list(name = "roll", num = 0L, idx = 0L, off = 5L, w = 4L, big = FALSE, sample = c(0L, 0L, 128L, 62L)),
  list(name = "yaw", num = 2L, idx = 0L, off = 13L, w = 4L, big = FALSE, sample = c(0L, 0L, 64L, 191L)),
  list(name = "omega_z", num = 5L, idx = 0L, off = 25L, w = 4L, big = FALSE, sample = c(0L, 0L, 192L, 63L)),
  list(name = "acc_z", num = 8L, idx = 0L, off = 37L, w = 4L, big = FALSE, sample = c(0L, 0L, 24L, 65L))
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
      if (!is.null(transport)) transport("deep_robotics.version") else wros_default_version
    },
    profile = function() {
      if (!wros_has_profile) 0L
      else if (!is.null(transport)) transport("deep_robotics.profile") else wros_default_profile_id
    },
    encode_wire = function(tid, payload, big = FALSE) {
      if (!is.null(transport)) transport("deep_robotics.wire.encode", tid, big, memory_index, payload) else list(status = 0L, bytes = payload)
    },
    decode_wire = function(tid, wire, rmw = FALSE) {
      if (!is.null(transport)) transport("deep_robotics.wire.decode", tid, rmw, memory_index, wire) else list(status = 0L, bytes = wire)
    },
    feedback_submit = function(req) {
      if (!is.null(transport)) transport("deep_robotics.feedback.submit", capability, memory_index, req) else list(status = 0L, bytes = req)
    },
    feedback_take = function(req) {
      if (!is.null(transport)) transport("deep_robotics.feedback.take", capability, memory_index, req) else list(status = 0L, bytes = integer(0))
    },
    command_submit = function(req) {
      if (!is.null(transport)) transport("deep_robotics.command.submit", capability, memory_index, req) else list(status = 0L, bytes = req)
    },
    command_result = function(req) {
      if (!is.null(transport)) transport("deep_robotics.command.result", capability, memory_index, req) else list(status = 0L, bytes = integer(0))
    },
    submit_command_seq = function(seq, payload) {
      env <- wros_encode_command_envelope(seq, payload)
      if (is.null(env)) return(list(status = 22L, bytes = integer(0)))
      if (!is.null(transport)) transport("deep_robotics.command.submit", capability, memory_index, env) else list(status = 0L, bytes = env)
    },
    submit_feedback_seq = function(seq, payload) {
      env <- wros_encode_command_envelope(seq, payload)
      if (is.null(env)) return(list(status = 22L, bytes = integer(0)))
      if (!is.null(transport)) transport("deep_robotics.feedback.submit", capability, memory_index, env) else list(status = 0L, bytes = env)
    },
    encode_observation_wire = function(rec, tid = 0L, big = FALSE) {
      raw <- wros_encode_observation(rec)
      if (is.null(raw)) return(list(status = 22L, bytes = integer(0)))
      if (!is.null(transport)) transport("deep_robotics.wire.encode", tid, big, memory_index, raw) else list(status = 0L, bytes = raw)
    }
  )
}

wros_domain_dof <- 12L
wros_domain_control_hz <- 1000L
wros_domain_enums <- list(
  DR_MODE_PASSIVE = 0L, DR_MODE_STAND_UP = 1L, DR_MODE_TROT = 2L, DR_MODE_JOINT_RT = 4L, DR_GAIT_NORMAL = 0L, DR_GAIT_STAIRS = 1L, DR_PAYLOAD_POWER_ON = 1L, DR_IMU_NOMINAL = 0L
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
wros_deep_robotics_gait_mode_cmd_sample <- function() list(robot_mode_code = 2L, gait_type_code = 1L, body_height_mm = 320L, stand_enable_bit = 1L, watchdog_ms = 100L)
wros_deep_robotics_gait_mode_cmd_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$robot_mode_code, 0L, 6L)) return(FALSE)
  if (!wros_is_int_in(r$gait_type_code, 0L, 4L)) return(FALSE)
  if (!wros_is_int_in(r$body_height_mm, 180L, 480L)) return(FALSE)
  if (!wros_is_int_in(r$stand_enable_bit, 0L, 1L)) return(FALSE)
  if (!wros_is_int_in(r$watchdog_ms, 10L, 2000L)) return(FALSE)
  TRUE
}
wros_deep_robotics_gait_mode_cmd_encode <- function(r) {
  if (!wros_deep_robotics_gait_mode_cmd_validate(r)) return(NULL)
  c(wros_write_i32_le(1464993537), wros_write_i32_le(r$robot_mode_code), wros_write_i32_le(r$gait_type_code), wros_write_i32_le(r$body_height_mm), wros_write_i32_le(r$stand_enable_bit), wros_write_i32_le(r$watchdog_ms))
}
wros_deep_robotics_gait_mode_cmd_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464993537L) return(NULL)
  r <- list(robot_mode_code = wros_read_i32_le(b, 5L), gait_type_code = wros_read_i32_le(b, 9L), body_height_mm = wros_read_i32_le(b, 13L), stand_enable_bit = wros_read_i32_le(b, 17L), watchdog_ms = wros_read_i32_le(b, 21L))
  if (wros_deep_robotics_gait_mode_cmd_validate(r)) r else NULL
}
DeepRoboticsGaitModeCmd <- list(sample = wros_deep_robotics_gait_mode_cmd_sample, validate = wros_deep_robotics_gait_mode_cmd_validate, encode = wros_deep_robotics_gait_mode_cmd_encode, decode = wros_deep_robotics_gait_mode_cmd_decode)
wros_deep_robotics_joint_torque_cmd_sample <- function() list(leg_index = 0L, joint_index = 2L, pos_q_mrad = -780L, vel_dq_mrad_s = 1500L, torque_ff_mnm = 12000L)
wros_deep_robotics_joint_torque_cmd_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$leg_index, 0L, 3L)) return(FALSE)
  if (!wros_is_int_in(r$joint_index, 0L, 11L)) return(FALSE)
  if (!wros_is_int_in(r$pos_q_mrad, -3142L, 3142L)) return(FALSE)
  if (!wros_is_int_in(r$vel_dq_mrad_s, -12000L, 12000L)) return(FALSE)
  if (!wros_is_int_in(r$torque_ff_mnm, -80000L, 80000L)) return(FALSE)
  TRUE
}
wros_deep_robotics_joint_torque_cmd_encode <- function(r) {
  if (!wros_deep_robotics_joint_torque_cmd_validate(r)) return(NULL)
  c(wros_write_i32_le(1464993538), wros_write_i32_le(r$leg_index), wros_write_i32_le(r$joint_index), wros_write_i32_le(r$pos_q_mrad), wros_write_i32_le(r$vel_dq_mrad_s), wros_write_i32_le(r$torque_ff_mnm))
}
wros_deep_robotics_joint_torque_cmd_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464993538L) return(NULL)
  r <- list(leg_index = wros_read_i32_le(b, 5L), joint_index = wros_read_i32_le(b, 9L), pos_q_mrad = wros_read_i32_le(b, 13L), vel_dq_mrad_s = wros_read_i32_le(b, 17L), torque_ff_mnm = wros_read_i32_le(b, 21L))
  if (wros_deep_robotics_joint_torque_cmd_validate(r)) r else NULL
}
DeepRoboticsJointTorqueCmd <- list(sample = wros_deep_robotics_joint_torque_cmd_sample, validate = wros_deep_robotics_joint_torque_cmd_validate, encode = wros_deep_robotics_joint_torque_cmd_encode, decode = wros_deep_robotics_joint_torque_cmd_decode)
wros_deep_robotics_payload_io_cmd_sample <- function() list(payload_rail_bit = 1L, lidar_power_bit = 1L, headlight_pct = 75L, gait_step_height_mm = 90L, aux_port_idx = 1L)
wros_deep_robotics_payload_io_cmd_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$payload_rail_bit, 0L, 1L)) return(FALSE)
  if (!wros_is_int_in(r$lidar_power_bit, 0L, 1L)) return(FALSE)
  if (!wros_is_int_in(r$headlight_pct, 0L, 100L)) return(FALSE)
  if (!wros_is_int_in(r$gait_step_height_mm, 20L, 180L)) return(FALSE)
  if (!wros_is_int_in(r$aux_port_idx, 0L, 7L)) return(FALSE)
  TRUE
}
wros_deep_robotics_payload_io_cmd_encode <- function(r) {
  if (!wros_deep_robotics_payload_io_cmd_validate(r)) return(NULL)
  c(wros_write_i32_le(1464993539), wros_write_i32_le(r$payload_rail_bit), wros_write_i32_le(r$lidar_power_bit), wros_write_i32_le(r$headlight_pct), wros_write_i32_le(r$gait_step_height_mm), wros_write_i32_le(r$aux_port_idx))
}
wros_deep_robotics_payload_io_cmd_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464993539L) return(NULL)
  r <- list(payload_rail_bit = wros_read_i32_le(b, 5L), lidar_power_bit = wros_read_i32_le(b, 9L), headlight_pct = wros_read_i32_le(b, 13L), gait_step_height_mm = wros_read_i32_le(b, 17L), aux_port_idx = wros_read_i32_le(b, 21L))
  if (wros_deep_robotics_payload_io_cmd_validate(r)) r else NULL
}
DeepRoboticsPayloadIoCmd <- list(sample = wros_deep_robotics_payload_io_cmd_sample, validate = wros_deep_robotics_payload_io_cmd_validate, encode = wros_deep_robotics_payload_io_cmd_encode, decode = wros_deep_robotics_payload_io_cmd_decode)
wros_deep_robotics_state_telemetry_sample <- function() list(robot_mode_code = 2L, imu_roll_mrad = 8L, foot_contact_mask = 10L, batt_voltage_mv = 49500L, joint_temp_mc = 43000L)
wros_deep_robotics_state_telemetry_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$robot_mode_code, 0L, 6L)) return(FALSE)
  if (!wros_is_int_in(r$imu_roll_mrad, -1570L, 1570L)) return(FALSE)
  if (!wros_is_int_in(r$foot_contact_mask, 0L, 15L)) return(FALSE)
  if (!wros_is_int_in(r$batt_voltage_mv, 36000L, 58800L)) return(FALSE)
  if (!wros_is_int_in(r$joint_temp_mc, -10000L, 95000L)) return(FALSE)
  TRUE
}
wros_deep_robotics_state_telemetry_encode <- function(r) {
  if (!wros_deep_robotics_state_telemetry_validate(r)) return(NULL)
  c(wros_write_i32_le(1464993540), wros_write_i32_le(r$robot_mode_code), wros_write_i32_le(r$imu_roll_mrad), wros_write_i32_le(r$foot_contact_mask), wros_write_i32_le(r$batt_voltage_mv), wros_write_i32_le(r$joint_temp_mc))
}
wros_deep_robotics_state_telemetry_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464993540L) return(NULL)
  r <- list(robot_mode_code = wros_read_i32_le(b, 5L), imu_roll_mrad = wros_read_i32_le(b, 9L), foot_contact_mask = wros_read_i32_le(b, 13L), batt_voltage_mv = wros_read_i32_le(b, 17L), joint_temp_mc = wros_read_i32_le(b, 21L))
  if (wros_deep_robotics_state_telemetry_validate(r)) r else NULL
}
DeepRoboticsStateTelemetry <- list(sample = wros_deep_robotics_state_telemetry_sample, validate = wros_deep_robotics_state_telemetry_validate, encode = wros_deep_robotics_state_telemetry_encode, decode = wros_deep_robotics_state_telemetry_decode)
wros_new_deep_robotics_gait_mode_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$set_locomotion_gait <- function(cmd) {
    w <- wros_deep_robotics_gait_mode_cmd_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_command_seq(cur, w)
  }
  out
}
DeepRoboticsGaitModeClient <- wros_new_deep_robotics_gait_mode_client
wros_new_deep_robotics_joint_torque_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$send_leg_joint_command <- function(cmd) {
    w <- wros_deep_robotics_joint_torque_cmd_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_command_seq(cur, w)
  }
  out
}
DeepRoboticsJointTorqueClient <- wros_new_deep_robotics_joint_torque_client
wros_new_deep_robotics_payload_io_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$configure_payload_rails <- function(cmd) {
    w <- wros_deep_robotics_payload_io_cmd_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_command_seq(cur, w)
  }
  out
}
DeepRoboticsPayloadIoClient <- wros_new_deep_robotics_payload_io_client
wros_new_deep_robotics_state_telemetry_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$decode_imu_and_contact <- function(cmd) {
    w <- wros_deep_robotics_state_telemetry_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_feedback_seq(cur, w)
  }
  out
}
DeepRoboticsStateTelemetryClient <- wros_new_deep_robotics_state_telemetry_client
wros_mujoco_submit_bytes <- 288L
wros_mujoco_result_bytes <- 40L
wros_mujoco_status_out_of_range <- 13L
wros_mujoco_nq <- 19L
wros_mujoco_nv <- 18L
wros_mujoco_nu <- 12L
wros_mujoco_direct_steps <- 128L
wros_native_method_chunks <- c(
  ',Sender::SendCmd,Sender::RobotCtl,Sender::AllJointBackZero,Receiver::GetRobotData,Receiver::GetImuData,Receiver::GetJointData,ParseCommand::SetGait,ParseCommand::SendMove,ParseCommand::StandUp,ParseCommand::LieDown,ParseCommand::TriggerDamping,ParseCommand::SetPayloadPower,ParseCommand::YawTurn,ParseCommand::RollPitch,Receiver::GetBatteryData,Receiver::GetFaultEvents,'
)
wros_native_group_chunks <- c(
  ',drdds,dr_sdk,'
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
