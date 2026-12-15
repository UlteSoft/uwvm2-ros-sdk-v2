# Complete GNU R robot interface, ObservationRecord, DriverEnvelope, and RobotClient for agilex.
if (!exists("wros_project_bytes", inherits = TRUE)) sys.source("uwrosv2/platform/agilex/observation.R", envir = environment())
wros_extension_module <- "uwvm_ros_v2.platform_extension.agilex.v1"
wros_default_version <- 771
wros_default_profile_id <- 3566125322
wros_has_profile <- TRUE
wros_has_rt <- FALSE
wros_profile_count <- 14L
wros_wire_type_count <- 20L
wros_official_record_count <- 20L
wros_official_constant_count <- 14L
wros_route_count <- 89L
wros_route_sample_count <- 16L
wros_feedback_route_count <- 66L
wros_command_route_count <- 23L
wros_rt_op_count <- 0L
wros_native_method_count <- 16L
wros_operations <- c(
  "agilex.version", "agilex.profile", "agilex.wire.decode", "agilex.wire.encode",
  "agilex.feedback.submit", "agilex.feedback.take", "agilex.command.submit", "agilex.command.result"
)
wros_profiles <- list(
  PROFILE_BUNKER_ROS2_0_1_0 = 4088204024, PROFILE_BUNKER_ROS_0_3_3 = 1158266563, PROFILE_HUNTER_ROS2_0_0_0 = 602953770, PROFILE_HUNTER_ROS_0_0_0 = 2556491372,
  PROFILE_LIMO_ROS2_0_0_1 = 1803409470, PROFILE_LIMO_ROS_0_0_0 = 2011160489, PROFILE_RANGER_ROS2_0_0_1 = 3843848140, PROFILE_RANGER_ROS_0_1_0 = 1994716960,
  PROFILE_SCOUT_MINI_OMNI_ROS_0_3_3 = 3115481864, PROFILE_SCOUT_ROS2_0_1_0 = 2966649747, PROFILE_SCOUT_ROS_0_3_3 = 3566125322, PROFILE_TITAN_ROS_0_1_0 = 371417601,
  PROFILE_TRACER_ROS2_0_1_0 = 3984242740, PROFILE_TRACER_ROS_0_0_0 = 1704217659
)
wros_wire_types <- list(
  WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489, WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTBMSSTATUS = 756478153, WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685, WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = 1403995258,
  WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTSTATUS = 1545351409, WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = 1571244019, WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE = 1872740098, WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTLIGHTSTATE = 1904982770,
  WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY = 1939916691, WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE = 2430634955, WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210, WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673,
  WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTMOTORSTATE = 3246500489, WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTLIGHTCMD = 3284720527, WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987, WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE = 3617021779,
  WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013, WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED = 3741478445, WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTDRIVERSTATE = 3772078606, WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTRSSTATUS = 4263365726
)
wros_official_constants <- list(
  CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_BREATH = 2L, CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CONST_OFF = 0L, CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CONST_ON = 1L, CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CUSTOM = 3L,
  CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_LIGHT_ID_FRONT = 0L, CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_LIGHT_ID_REAR = 1L, CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_FRONT_LEFT = 1L, CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_FRONT_RIGHT = 0L,
  CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_REAR_LEFT = 3L, CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_REAR_RIGHT = 2L, CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_BASE_STATE_NORMAL = 0L, CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_BASE_STATE_ESTOP = 1L,
  CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_CONTROL_MODE_RC = 0L, CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_CONTROL_MODE_CAN = 1L
)
wros_official_records <- c(
  "builtin_interfaces/msg/Time", "geometry_msgs/msg/Point", "geometry_msgs/msg/Pose", "geometry_msgs/msg/PoseWithCovariance",
  "geometry_msgs/msg/Quaternion", "geometry_msgs/msg/Transform", "geometry_msgs/msg/TransformStamped", "geometry_msgs/msg/Twist",
  "geometry_msgs/msg/TwistWithCovariance", "geometry_msgs/msg/Vector3", "nav_msgs/msg/Odometry", "scout_msgs/msg/ScoutBmsStatus",
  "scout_msgs/msg/ScoutDriverState", "scout_msgs/msg/ScoutLightCmd", "scout_msgs/msg/ScoutLightState", "scout_msgs/msg/ScoutMotorState",
  "scout_msgs/msg/ScoutRsStatus", "scout_msgs/msg/ScoutStatus", "std_msgs/msg/Header", "tf2_msgs/msg/TFMessage"
)
wros_routes <- c(
  "/bunker_rc_state", "/bunker_status", "/odom", "/tf",
  "/bms_status_msg", "/bunker_status", "/reset_odom_integrator", "/ranger_light_control",
  "/scout_light_control", "/light_control", "/scout_light_control", "/cmd_vel",
  "/cmd_vel", "/cmd_vel", "/cmd_vel", "/cmd_vel"
)
wros_feedback_routes <- c(
  "/bunker_rc_state", "/bunker_status", "/odom", "/tf",
  "/bms_status_msg"
)
wros_command_routes <- c(
  "/reset_odom_integrator", "/ranger_light_control", "/scout_light_control", "/light_control",
  "/cmd_vel"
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
  list(name = "soc", num = 0L, idx = 0L, off = 1L, w = 8L, big = FALSE, sample = c(0L, 0L, 0L, 0L, 0L, 96L, 82L, 64L)),
  list(name = "battery_voltage", num = 2L, idx = 0L, off = 17L, w = 8L, big = FALSE, sample = c(0L, 0L, 0L, 0L, 0L, 32L, 72L, 64L)),
  list(name = "battery_current", num = 3L, idx = 0L, off = 25L, w = 8L, big = FALSE, sample = c(0L, 0L, 0L, 0L, 0L, 0L, 248L, 191L)),
  list(name = "alarm_status_1", num = 5L, idx = 0L, off = 41L, w = 1L, big = FALSE, sample = c(2L))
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
      if (!is.null(transport)) transport("agilex.version") else wros_default_version
    },
    profile = function() {
      if (!wros_has_profile) 0L
      else if (!is.null(transport)) transport("agilex.profile") else wros_default_profile_id
    },
    encode_wire = function(tid, payload, big = FALSE) {
      if (!is.null(transport)) transport("agilex.wire.encode", tid, big, memory_index, payload) else list(status = 0L, bytes = payload)
    },
    decode_wire = function(tid, wire, rmw = FALSE) {
      if (!is.null(transport)) transport("agilex.wire.decode", tid, rmw, memory_index, wire) else list(status = 0L, bytes = wire)
    },
    feedback_submit = function(req) {
      if (!is.null(transport)) transport("agilex.feedback.submit", capability, memory_index, req) else list(status = 0L, bytes = req)
    },
    feedback_take = function(req) {
      if (!is.null(transport)) transport("agilex.feedback.take", capability, memory_index, req) else list(status = 0L, bytes = integer(0))
    },
    command_submit = function(req) {
      if (!is.null(transport)) transport("agilex.command.submit", capability, memory_index, req) else list(status = 0L, bytes = req)
    },
    command_result = function(req) {
      if (!is.null(transport)) transport("agilex.command.result", capability, memory_index, req) else list(status = 0L, bytes = integer(0))
    },
    submit_command_seq = function(seq, payload) {
      env <- wros_encode_command_envelope(seq, payload)
      if (is.null(env)) return(list(status = 22L, bytes = integer(0)))
      if (!is.null(transport)) transport("agilex.command.submit", capability, memory_index, env) else list(status = 0L, bytes = env)
    },
    submit_feedback_seq = function(seq, payload) {
      env <- wros_encode_command_envelope(seq, payload)
      if (is.null(env)) return(list(status = 22L, bytes = integer(0)))
      if (!is.null(transport)) transport("agilex.feedback.submit", capability, memory_index, env) else list(status = 0L, bytes = env)
    },
    encode_observation_wire = function(rec, tid = 0L, big = FALSE) {
      raw <- wros_encode_observation(rec)
      if (is.null(raw)) return(list(status = 22L, bytes = integer(0)))
      if (!is.null(transport)) transport("agilex.wire.encode", tid, big, memory_index, raw) else list(status = 0L, bytes = raw)
    }
  )
}

wros_domain_dof <- 6L
wros_domain_control_hz <- 200L
wros_domain_enums <- list(
  AGILEX_CTRL_IDLE = 0L, AGILEX_CTRL_CAN = 1L, AGILEX_CTRL_RC = 2L, AGILEX_LIGHT_CONST_ON = 1L, AGILEX_LIGHT_BREATH = 2L, AGILEX_PARK_OFF = 0L, AGILEX_PARK_ON = 1L, AGILEX_GRIPPER_ENABLE = 1L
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
wros_agilex_chassis_mode_cmd_sample <- function() list(ctrl_mode_code = 1L, park_brake_flag = 0L, can_bus_idx = 0L, base_state_req = 1L, watchdog_ms = 100L)
wros_agilex_chassis_mode_cmd_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$ctrl_mode_code, 0L, 3L)) return(FALSE)
  if (!wros_is_int_in(r$park_brake_flag, 0L, 1L)) return(FALSE)
  if (!wros_is_int_in(r$can_bus_idx, 0L, 3L)) return(FALSE)
  if (!wros_is_int_in(r$base_state_req, 0L, 4L)) return(FALSE)
  if (!wros_is_int_in(r$watchdog_ms, 20L, 2000L)) return(FALSE)
  TRUE
}
wros_agilex_chassis_mode_cmd_encode <- function(r) {
  if (!wros_agilex_chassis_mode_cmd_validate(r)) return(NULL)
  c(wros_write_i32_le(1464992513), wros_write_i32_le(r$ctrl_mode_code), wros_write_i32_le(r$park_brake_flag), wros_write_i32_le(r$can_bus_idx), wros_write_i32_le(r$base_state_req), wros_write_i32_le(r$watchdog_ms))
}
wros_agilex_chassis_mode_cmd_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464992513L) return(NULL)
  r <- list(ctrl_mode_code = wros_read_i32_le(b, 5L), park_brake_flag = wros_read_i32_le(b, 9L), can_bus_idx = wros_read_i32_le(b, 13L), base_state_req = wros_read_i32_le(b, 17L), watchdog_ms = wros_read_i32_le(b, 21L))
  if (wros_agilex_chassis_mode_cmd_validate(r)) r else NULL
}
AgilexChassisModeCmd <- list(sample = wros_agilex_chassis_mode_cmd_sample, validate = wros_agilex_chassis_mode_cmd_validate, encode = wros_agilex_chassis_mode_cmd_encode, decode = wros_agilex_chassis_mode_cmd_decode)
wros_agilex_twist_arm_cmd_sample <- function() list(drive_mode_code = 1L, arm_joint_idx = 0L, linear_x_mm_s = 600L, angular_z_mrad_s = 300L, joint_pos_mrad = 420L)
wros_agilex_twist_arm_cmd_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$drive_mode_code, 0L, 3L)) return(FALSE)
  if (!wros_is_int_in(r$arm_joint_idx, 0L, 5L)) return(FALSE)
  if (!wros_is_int_in(r$linear_x_mm_s, -3000L, 3000L)) return(FALSE)
  if (!wros_is_int_in(r$angular_z_mrad_s, -2500L, 2500L)) return(FALSE)
  if (!wros_is_int_in(r$joint_pos_mrad, -3142L, 3142L)) return(FALSE)
  TRUE
}
wros_agilex_twist_arm_cmd_encode <- function(r) {
  if (!wros_agilex_twist_arm_cmd_validate(r)) return(NULL)
  c(wros_write_i32_le(1464992514), wros_write_i32_le(r$drive_mode_code), wros_write_i32_le(r$arm_joint_idx), wros_write_i32_le(r$linear_x_mm_s), wros_write_i32_le(r$angular_z_mrad_s), wros_write_i32_le(r$joint_pos_mrad))
}
wros_agilex_twist_arm_cmd_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464992514L) return(NULL)
  r <- list(drive_mode_code = wros_read_i32_le(b, 5L), arm_joint_idx = wros_read_i32_le(b, 9L), linear_x_mm_s = wros_read_i32_le(b, 13L), angular_z_mrad_s = wros_read_i32_le(b, 17L), joint_pos_mrad = wros_read_i32_le(b, 21L))
  if (wros_agilex_twist_arm_cmd_validate(r)) r else NULL
}
AgilexTwistArmCmd <- list(sample = wros_agilex_twist_arm_cmd_sample, validate = wros_agilex_twist_arm_cmd_validate, encode = wros_agilex_twist_arm_cmd_encode, decode = wros_agilex_twist_arm_cmd_decode)
wros_agilex_piper_gripper_cmd_sample <- function() list(gripper_enable_flag = 1L, stroke_um = 35000L, effort_mn = 15000L, light_mode_code = 1L, light_pct = 80L)
wros_agilex_piper_gripper_cmd_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$gripper_enable_flag, 0L, 1L)) return(FALSE)
  if (!wros_is_int_in(r$stroke_um, 0L, 70000L)) return(FALSE)
  if (!wros_is_int_in(r$effort_mn, 500L, 50000L)) return(FALSE)
  if (!wros_is_int_in(r$light_mode_code, 0L, 3L)) return(FALSE)
  if (!wros_is_int_in(r$light_pct, 0L, 100L)) return(FALSE)
  TRUE
}
wros_agilex_piper_gripper_cmd_encode <- function(r) {
  if (!wros_agilex_piper_gripper_cmd_validate(r)) return(NULL)
  c(wros_write_i32_le(1464992515), wros_write_i32_le(r$gripper_enable_flag), wros_write_i32_le(r$stroke_um), wros_write_i32_le(r$effort_mn), wros_write_i32_le(r$light_mode_code), wros_write_i32_le(r$light_pct))
}
wros_agilex_piper_gripper_cmd_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464992515L) return(NULL)
  r <- list(gripper_enable_flag = wros_read_i32_le(b, 5L), stroke_um = wros_read_i32_le(b, 9L), effort_mn = wros_read_i32_le(b, 13L), light_mode_code = wros_read_i32_le(b, 17L), light_pct = wros_read_i32_le(b, 21L))
  if (wros_agilex_piper_gripper_cmd_validate(r)) r else NULL
}
AgilexPiperGripperCmd <- list(sample = wros_agilex_piper_gripper_cmd_sample, validate = wros_agilex_piper_gripper_cmd_validate, encode = wros_agilex_piper_gripper_cmd_encode, decode = wros_agilex_piper_gripper_cmd_decode)
wros_agilex_platform_telemetry_sample <- function() list(ctrl_mode_code = 1L, bms_voltage_mv = 26400L, bms_current_ma = 3200L, meas_vel_mm_s = 595L, fault_code_word = 0L)
wros_agilex_platform_telemetry_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$ctrl_mode_code, 0L, 3L)) return(FALSE)
  if (!wros_is_int_in(r$bms_voltage_mv, 20000L, 30500L)) return(FALSE)
  if (!wros_is_int_in(r$bms_current_ma, -50000L, 50000L)) return(FALSE)
  if (!wros_is_int_in(r$meas_vel_mm_s, -3000L, 3000L)) return(FALSE)
  if (!wros_is_int_in(r$fault_code_word, 0L, 65535L)) return(FALSE)
  TRUE
}
wros_agilex_platform_telemetry_encode <- function(r) {
  if (!wros_agilex_platform_telemetry_validate(r)) return(NULL)
  c(wros_write_i32_le(1464992516), wros_write_i32_le(r$ctrl_mode_code), wros_write_i32_le(r$bms_voltage_mv), wros_write_i32_le(r$bms_current_ma), wros_write_i32_le(r$meas_vel_mm_s), wros_write_i32_le(r$fault_code_word))
}
wros_agilex_platform_telemetry_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464992516L) return(NULL)
  r <- list(ctrl_mode_code = wros_read_i32_le(b, 5L), bms_voltage_mv = wros_read_i32_le(b, 9L), bms_current_ma = wros_read_i32_le(b, 13L), meas_vel_mm_s = wros_read_i32_le(b, 17L), fault_code_word = wros_read_i32_le(b, 21L))
  if (wros_agilex_platform_telemetry_validate(r)) r else NULL
}
AgilexPlatformTelemetry <- list(sample = wros_agilex_platform_telemetry_sample, validate = wros_agilex_platform_telemetry_validate, encode = wros_agilex_platform_telemetry_encode, decode = wros_agilex_platform_telemetry_decode)
wros_new_agilex_chassis_mode_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$enable_can_control_mode <- function(cmd) {
    w <- wros_agilex_chassis_mode_cmd_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_command_seq(cur, w)
  }
  out
}
AgilexChassisModeClient <- wros_new_agilex_chassis_mode_client
wros_new_agilex_mobility_arm_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$send_motion_twist_or_joint <- function(cmd) {
    w <- wros_agilex_twist_arm_cmd_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_command_seq(cur, w)
  }
  out
}
AgilexMobilityArmClient <- wros_new_agilex_mobility_arm_client
wros_new_agilex_piper_gripper_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$set_gripper_and_lights <- function(cmd) {
    w <- wros_agilex_piper_gripper_cmd_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_command_seq(cur, w)
  }
  out
}
AgilexPiperGripperClient <- wros_new_agilex_piper_gripper_client
wros_new_agilex_platform_telemetry_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$decode_bms_and_motion <- function(cmd) {
    w <- wros_agilex_platform_telemetry_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_feedback_seq(cur, w)
  }
  out
}
AgilexPlatformTelemetryClient <- wros_new_agilex_platform_telemetry_client
wros_mujoco_submit_bytes <- 288L
wros_mujoco_result_bytes <- 40L
wros_mujoco_status_out_of_range <- 13L
wros_mujoco_nq <- 8L
wros_mujoco_nv <- 8L
wros_mujoco_nu <- 7L
wros_mujoco_direct_steps <- 128L
wros_native_method_chunks <- c(
  ',ScoutBase::Connect,ScoutBase::EnableCommandedMode,ScoutBase::SetMotionCommand,ScoutBase::SetLightCommand,ScoutBase::GetRobotState,ScoutBase::GetActuatorState,ScoutBase::GetBmsStatus,ScoutBase::ResetErrorStatus,PiperInterface::EnableArm,PiperInterface::DisableArm,PiperInterface::JointCtrl,PiperInterface::EndPoseCtrl,PiperInterface::GripperCtrl,PiperInterface::EmergencyStop,PiperInterface::GetArmStatus,PiperInterface::GetJointFeedback,'
)
wros_native_group_chunks <- c(
  ',scout_msgs,piper_msgs,ugv_sdk,'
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
