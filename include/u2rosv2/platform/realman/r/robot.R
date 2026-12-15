# Complete GNU R robot interface, ObservationRecord, DriverEnvelope, and RobotClient for realman.
if (!exists("wros_project_bytes", inherits = TRUE)) sys.source("uwrosv2/platform/realman/observation.R", envir = environment())
wros_extension_module <- "uwvm_ros_v2.platform_extension.realman.v1"
wros_default_version <- 131584
wros_default_profile_id <- 1788676199
wros_has_profile <- TRUE
wros_has_rt <- FALSE
wros_profile_count <- 1L
wros_wire_type_count <- 1L
wros_official_record_count <- 18L
wros_official_constant_count <- 13L
wros_route_count <- 3L
wros_route_sample_count <- 3L
wros_feedback_route_count <- 1L
wros_command_route_count <- 2L
wros_rt_op_count <- 0L
wros_native_method_count <- 16L
wros_operations <- c(
  "realman.version", "realman.profile", "realman.wire.decode", "realman.wire.encode",
  "realman.feedback.submit", "realman.feedback.take", "realman.command.submit", "realman.command.result"
)
wros_profiles <- list(
  PROFILE_RM_ROS2_2_2_0 = 1788676199
)
wros_wire_types <- list(
  WIRE_TYPE_RM_ROS_INTERFACES_JOINTERRORCODE = 1
)
wros_official_constants <- list(
  CONST_RM_ROS_INTERFACES_MSG_JOINTERRORCODE_DOF_RM65 = 6L, CONST_RM_ROS_INTERFACES_MSG_JOINTERRORCODE_DOF_RM75 = 7L, CONST_RM_ROS_INTERFACES_MSG_MOVEJ_MAX_SPEED_PCT = 100L, CONST_RM_ROS_INTERFACES_MSG_GRIPPERPICK_GRIPPER_PICK_FORCE = 350L,
  CONST_RM_ROS_INTERFACES_MSG_HANDPOSTURE_POSTURE_OPEN = 1L, CONST_RM_ROS_INTERFACES_MSG_HANDPOSTURE_POSTURE_GRASP = 2L, CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_2 = 2L, CONST_RM_ROS_INTERFACES_MSG_STOP_EMERGENCY_HALT = 1L,
  CONST_RM_ROS_INTERFACES_MSG_MOVEJ_DEFAULT_SPEED_PCT = 20L, CONST_RM_ROS_INTERFACES_MSG_GRIPPERPICK_GRIPPER_DEFAULT_SPEED = 500L, CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_5 = 5L, CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_10 = 10L,
  CONST_RM_ROS_INTERFACES_MSG_STOP_SOFT_STOP = 0L
)
wros_official_records <- c(
  "rm_ros_interfaces/Jointerrorcode", "rm_ros_interfaces/msg/Jointerrorcode", "rm_ros_interfaces/msg/Movej", "rm_ros_interfaces/msg/Movel",
  "rm_ros_interfaces/msg/Movec", "rm_ros_interfaces/msg/Jointpos", "rm_ros_interfaces/msg/Gripperpick", "rm_ros_interfaces/msg/Gripperset",
  "rm_ros_interfaces/msg/Handposture", "rm_ros_interfaces/msg/Sixforce", "rm_ros_interfaces/msg/Armcurrentstate", "rm_ros_interfaces/msg/Setrealtimepush",
  "rm_ros_interfaces/msg/Stop", "rm_ros_interfaces/msg/Jointspeed", "rm_ros_interfaces/msg/Cartepos", "rm_ros_interfaces/msg/Liftstate",
  "rm_ros_interfaces/srv/Getarmstate_Request", "rm_ros_interfaces/srv/Getarmstate_Response"
)
wros_routes <- c(
  "/realman/read", "/realman/call", "/realman/publish"
)
wros_feedback_routes <- c(
  "/realman/read"
)
wros_command_routes <- c(
  "/realman/call", "/realman/publish"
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
  list(name = "joint_error", num = 0L, idx = 1L, off = 11L, w = 2L, big = FALSE, sample = c(2L, 1L)),
  list(name = "dof", num = 1L, idx = 0L, off = 13L, w = 1L, big = FALSE, sample = c(2L))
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
      if (!is.null(transport)) transport("realman.version") else wros_default_version
    },
    profile = function() {
      if (!wros_has_profile) 0L
      else if (!is.null(transport)) transport("realman.profile") else wros_default_profile_id
    },
    encode_wire = function(tid, payload, big = FALSE) {
      if (!is.null(transport)) transport("realman.wire.encode", tid, big, memory_index, payload) else list(status = 0L, bytes = payload)
    },
    decode_wire = function(tid, wire, rmw = FALSE) {
      if (!is.null(transport)) transport("realman.wire.decode", tid, rmw, memory_index, wire) else list(status = 0L, bytes = wire)
    },
    feedback_submit = function(req) {
      if (!is.null(transport)) transport("realman.feedback.submit", capability, memory_index, req) else list(status = 0L, bytes = req)
    },
    feedback_take = function(req) {
      if (!is.null(transport)) transport("realman.feedback.take", capability, memory_index, req) else list(status = 0L, bytes = integer(0))
    },
    command_submit = function(req) {
      if (!is.null(transport)) transport("realman.command.submit", capability, memory_index, req) else list(status = 0L, bytes = req)
    },
    command_result = function(req) {
      if (!is.null(transport)) transport("realman.command.result", capability, memory_index, req) else list(status = 0L, bytes = integer(0))
    },
    submit_command_seq = function(seq, payload) {
      env <- wros_encode_command_envelope(seq, payload)
      if (is.null(env)) return(list(status = 22L, bytes = integer(0)))
      if (!is.null(transport)) transport("realman.command.submit", capability, memory_index, env) else list(status = 0L, bytes = env)
    },
    submit_feedback_seq = function(seq, payload) {
      env <- wros_encode_command_envelope(seq, payload)
      if (is.null(env)) return(list(status = 22L, bytes = integer(0)))
      if (!is.null(transport)) transport("realman.feedback.submit", capability, memory_index, env) else list(status = 0L, bytes = env)
    },
    encode_observation_wire = function(rec, tid = 0L, big = FALSE) {
      raw <- wros_encode_observation(rec)
      if (is.null(raw)) return(list(status = 22L, bytes = integer(0)))
      if (!is.null(transport)) transport("realman.wire.encode", tid, big, memory_index, raw) else list(status = 0L, bytes = raw)
    }
  )
}

wros_domain_dof <- 7L
wros_domain_control_hz <- 500L
wros_domain_enums <- list(
  REALMAN_ARM_DISABLED = 0L, REALMAN_ARM_ENABLED = 1L, REALMAN_MOVE_JOINT = 1L, REALMAN_MOVE_CANFD = 2L, REALMAN_GRIPPER_RELEASE = 0L, REALMAN_GRIPPER_PICK = 1L, REALMAN_COLLISION_STAGE_2 = 2L, REALMAN_ERR_NONE = 0L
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
wros_realman_arm_enable_cmd_sample <- function() list(arm_enable_bit = 1L, clear_err_bit = 1L, collision_stage = 3L, work_frame_idx = 0L, tool_frame_idx = 1L)
wros_realman_arm_enable_cmd_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$arm_enable_bit, 0L, 1L)) return(FALSE)
  if (!wros_is_int_in(r$clear_err_bit, 0L, 1L)) return(FALSE)
  if (!wros_is_int_in(r$collision_stage, 0L, 8L)) return(FALSE)
  if (!wros_is_int_in(r$work_frame_idx, 0L, 10L)) return(FALSE)
  if (!wros_is_int_in(r$tool_frame_idx, 0L, 10L)) return(FALSE)
  TRUE
}
wros_realman_arm_enable_cmd_encode <- function(r) {
  if (!wros_realman_arm_enable_cmd_validate(r)) return(NULL)
  c(wros_write_i32_le(1464998145), wros_write_i32_le(r$arm_enable_bit), wros_write_i32_le(r$clear_err_bit), wros_write_i32_le(r$collision_stage), wros_write_i32_le(r$work_frame_idx), wros_write_i32_le(r$tool_frame_idx))
}
wros_realman_arm_enable_cmd_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464998145L) return(NULL)
  r <- list(arm_enable_bit = wros_read_i32_le(b, 5L), clear_err_bit = wros_read_i32_le(b, 9L), collision_stage = wros_read_i32_le(b, 13L), work_frame_idx = wros_read_i32_le(b, 17L), tool_frame_idx = wros_read_i32_le(b, 21L))
  if (wros_realman_arm_enable_cmd_validate(r)) r else NULL
}
RealmanArmEnableCmd <- list(sample = wros_realman_arm_enable_cmd_sample, validate = wros_realman_arm_enable_cmd_validate, encode = wros_realman_arm_enable_cmd_encode, decode = wros_realman_arm_enable_cmd_decode)
wros_realman_move_j_servo_cmd_sample <- function() list(cmd_kind_code = 2L, joint_idx = 2L, angle_mdeg = 45000L, speed_pct = 40L, follow_flag_bit = 1L)
wros_realman_move_j_servo_cmd_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$cmd_kind_code, 1L, 3L)) return(FALSE)
  if (!wros_is_int_in(r$joint_idx, 0L, 6L)) return(FALSE)
  if (!wros_is_int_in(r$angle_mdeg, -360000L, 360000L)) return(FALSE)
  if (!wros_is_int_in(r$speed_pct, 1L, 100L)) return(FALSE)
  if (!wros_is_int_in(r$follow_flag_bit, 0L, 1L)) return(FALSE)
  TRUE
}
wros_realman_move_j_servo_cmd_encode <- function(r) {
  if (!wros_realman_move_j_servo_cmd_validate(r)) return(NULL)
  c(wros_write_i32_le(1464998146), wros_write_i32_le(r$cmd_kind_code), wros_write_i32_le(r$joint_idx), wros_write_i32_le(r$angle_mdeg), wros_write_i32_le(r$speed_pct), wros_write_i32_le(r$follow_flag_bit))
}
wros_realman_move_j_servo_cmd_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464998146L) return(NULL)
  r <- list(cmd_kind_code = wros_read_i32_le(b, 5L), joint_idx = wros_read_i32_le(b, 9L), angle_mdeg = wros_read_i32_le(b, 13L), speed_pct = wros_read_i32_le(b, 17L), follow_flag_bit = wros_read_i32_le(b, 21L))
  if (wros_realman_move_j_servo_cmd_validate(r)) r else NULL
}
RealmanMoveJServoCmd <- list(sample = wros_realman_move_j_servo_cmd_sample, validate = wros_realman_move_j_servo_cmd_validate, encode = wros_realman_move_j_servo_cmd_encode, decode = wros_realman_move_j_servo_cmd_decode)
wros_realman_force_gripper_cmd_sample <- function() list(effector_op_code = 1L, gripper_speed_u16 = 500L, gripper_force_u16 = 350L, force_zero_bit = 1L, hand_posture_idx = 2L)
wros_realman_force_gripper_cmd_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$effector_op_code, 0L, 3L)) return(FALSE)
  if (!wros_is_int_in(r$gripper_speed_u16, 1L, 1000L)) return(FALSE)
  if (!wros_is_int_in(r$gripper_force_u16, 50L, 1000L)) return(FALSE)
  if (!wros_is_int_in(r$force_zero_bit, 0L, 1L)) return(FALSE)
  if (!wros_is_int_in(r$hand_posture_idx, 0L, 40L)) return(FALSE)
  TRUE
}
wros_realman_force_gripper_cmd_encode <- function(r) {
  if (!wros_realman_force_gripper_cmd_validate(r)) return(NULL)
  c(wros_write_i32_le(1464998147), wros_write_i32_le(r$effector_op_code), wros_write_i32_le(r$gripper_speed_u16), wros_write_i32_le(r$gripper_force_u16), wros_write_i32_le(r$force_zero_bit), wros_write_i32_le(r$hand_posture_idx))
}
wros_realman_force_gripper_cmd_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464998147L) return(NULL)
  r <- list(effector_op_code = wros_read_i32_le(b, 5L), gripper_speed_u16 = wros_read_i32_le(b, 9L), gripper_force_u16 = wros_read_i32_le(b, 13L), force_zero_bit = wros_read_i32_le(b, 17L), hand_posture_idx = wros_read_i32_le(b, 21L))
  if (wros_realman_force_gripper_cmd_validate(r)) r else NULL
}
RealmanForceGripperCmd <- list(sample = wros_realman_force_gripper_cmd_sample, validate = wros_realman_force_gripper_cmd_validate, encode = wros_realman_force_gripper_cmd_encode, decode = wros_realman_force_gripper_cmd_decode)
wros_realman_arm_telemetry_sample <- function() list(arm_err_code = 0L, joint_err_mask = 0L, meas_angle_mdeg = 44990L, joint_current_ma = 1600L, force_fz_mn = 2400L)
wros_realman_arm_telemetry_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$arm_err_code, 0L, 65535L)) return(FALSE)
  if (!wros_is_int_in(r$joint_err_mask, 0L, 255L)) return(FALSE)
  if (!wros_is_int_in(r$meas_angle_mdeg, -360000L, 360000L)) return(FALSE)
  if (!wros_is_int_in(r$joint_current_ma, -20000L, 20000L)) return(FALSE)
  if (!wros_is_int_in(r$force_fz_mn, -200000L, 200000L)) return(FALSE)
  TRUE
}
wros_realman_arm_telemetry_encode <- function(r) {
  if (!wros_realman_arm_telemetry_validate(r)) return(NULL)
  c(wros_write_i32_le(1464998148), wros_write_i32_le(r$arm_err_code), wros_write_i32_le(r$joint_err_mask), wros_write_i32_le(r$meas_angle_mdeg), wros_write_i32_le(r$joint_current_ma), wros_write_i32_le(r$force_fz_mn))
}
wros_realman_arm_telemetry_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464998148L) return(NULL)
  r <- list(arm_err_code = wros_read_i32_le(b, 5L), joint_err_mask = wros_read_i32_le(b, 9L), meas_angle_mdeg = wros_read_i32_le(b, 13L), joint_current_ma = wros_read_i32_le(b, 17L), force_fz_mn = wros_read_i32_le(b, 21L))
  if (wros_realman_arm_telemetry_validate(r)) r else NULL
}
RealmanArmTelemetry <- list(sample = wros_realman_arm_telemetry_sample, validate = wros_realman_arm_telemetry_validate, encode = wros_realman_arm_telemetry_encode, decode = wros_realman_arm_telemetry_decode)
wros_new_realman_arm_state_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$set_arm_power_and_collision <- function(cmd) {
    w <- wros_realman_arm_enable_cmd_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_command_seq(cur, w)
  }
  out
}
RealmanArmStateClient <- wros_new_realman_arm_state_client
wros_new_realman_canfd_move_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$send_movej_canfd <- function(cmd) {
    w <- wros_realman_move_j_servo_cmd_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_command_seq(cur, w)
  }
  out
}
RealmanCanfdMoveClient <- wros_new_realman_canfd_move_client
wros_new_realman_force_gripper_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$pick_gripper_and_zero_force <- function(cmd) {
    w <- wros_realman_force_gripper_cmd_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_command_seq(cur, w)
  }
  out
}
RealmanForceGripperClient <- wros_new_realman_force_gripper_client
wros_new_realman_realtime_telemetry_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$decode_joint_error_and_state <- function(cmd) {
    w <- wros_realman_arm_telemetry_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_feedback_seq(cur, w)
  }
  out
}
RealmanRealtimeTelemetryClient <- wros_new_realman_realtime_telemetry_client
wros_mujoco_submit_bytes <- 288L
wros_mujoco_result_bytes <- 40L
wros_mujoco_status_out_of_range <- 13L
wros_mujoco_nq <- 6L
wros_mujoco_nv <- 6L
wros_mujoco_nu <- 0L
wros_mujoco_direct_steps <- 128L
wros_native_method_chunks <- c(
  ',RM_Arm::rm_create_robot_arm,RM_Arm::rm_get_arm_software_info,RM_Arm::rm_movej,RM_Arm::rm_movel,RM_Arm::rm_movec,RM_Arm::rm_movej_canfd,RM_Arm::rm_movep_canfd,RM_Arm::rm_set_arm_stop,RM_Arm::rm_clear_system_err,RM_Arm::rm_set_gripper_pick,RM_Arm::rm_set_gripper_position,RM_Arm::rm_set_hand_posture,RM_Arm::rm_get_joint_err_flag,RM_Arm::rm_get_force_data,RM_Arm::rm_zero_force_data,RM_Arm::rm_set_collision_stage,'
)
wros_native_group_chunks <- c(
  ',rm_ros_interfaces,rm_driver,rm_control,'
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
