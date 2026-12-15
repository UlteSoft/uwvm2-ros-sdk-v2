# Complete GNU R robot interface, ObservationRecord, DriverEnvelope, and RobotClient for robotis.
if (!exists("wros_project_bytes", inherits = TRUE)) sys.source("uwrosv2/platform/robotis/observation.R", envir = environment())
wros_extension_module <- "uwvm_ros_v2.platform_extension.robotis.v1"
wros_default_version <- 66054
wros_default_profile_id <- 169880558
wros_has_profile <- TRUE
wros_has_rt <- FALSE
wros_profile_count <- 2L
wros_wire_type_count <- 1L
wros_official_record_count <- 18L
wros_official_constant_count <- 16L
wros_route_count <- 6L
wros_route_sample_count <- 6L
wros_feedback_route_count <- 2L
wros_command_route_count <- 4L
wros_rt_op_count <- 0L
wros_native_method_count <- 16L
wros_operations <- c(
  "robotis.version", "robotis.profile", "robotis.wire.decode", "robotis.wire.encode",
  "robotis.feedback.submit", "robotis.feedback.take", "robotis.command.submit", "robotis.command.result"
)
wros_profiles <- list(
  PROFILE_TURTLEBOT3_ROS2_2_2_6 = 2017983292, PROFILE_TURTLEBOT3_1_2_6 = 169880558
)
wros_wire_types <- list(
  WIRE_TYPE_TURTLEBOT3_MSGS_SENSORSTATE = 1
)
wros_official_constants <- list(
  CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUMPER_FORWARD = 1L, CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUMPER_BACKWARD = 2L, CONST_TURTLEBOT3_MSGS_SENSORSTATE_CLIFF = 1L, CONST_TURTLEBOT3_MSGS_SENSORSTATE_SONAR = 1L,
  CONST_TURTLEBOT3_MSGS_SENSORSTATE_ILLUMINATION = 1L, CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUTTON0 = 1L, CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUTTON1 = 2L, CONST_TURTLEBOT3_MSGS_SENSORSTATE_ERROR_LEFT_MOTOR = 1L,
  CONST_TURTLEBOT3_MSGS_SENSORSTATE_ERROR_RIGHT_MOTOR = 2L, CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_ON = 1L, CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_OFF = 2L, CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_DISABLE = 0L,
  CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_ENABLE = 1L, CONST_DYNAMIXEL_SDK_PROTOCOL_VERSION_2_0 = 2L, CONST_DYNAMIXEL_SDK_COMM_SUCCESS = 0L, CONST_DYNAMIXEL_SDK_COMM_TX_FAIL = -1001L
)
wros_official_records <- c(
  "turtlebot3_msgs/SensorState", "turtlebot3_msgs/msg/SensorState", "turtlebot3_msgs/msg/Sound", "turtlebot3_msgs/msg/VersionInfo",
  "turtlebot3_msgs/srv/Sound_Request", "turtlebot3_msgs/srv/Sound_Response", "dynamixel_sdk_custom_interfaces/msg/SetPosition", "dynamixel_sdk_custom_interfaces/srv/GetPosition_Request",
  "dynamixel_sdk_custom_interfaces/srv/GetPosition_Response", "dynamixel_workbench_msgs/msg/DynamixelState", "dynamixel_workbench_msgs/msg/DynamixelStateList", "dynamixel_workbench_msgs/srv/DynamixelCommand_Request",
  "dynamixel_workbench_msgs/srv/DynamixelCommand_Response", "dynamixel_workbench_msgs/msg/XM", "dynamixel_workbench_msgs/srv/GetDynamixelInfo_Request", "dynamixel_workbench_msgs/srv/GetDynamixelInfo_Response",
  "turtlebot3_msgs/srv/TakePanorama_Request", "turtlebot3_msgs/srv/TakePanorama_Response"
)
wros_routes <- c(
  "/robotis/read", "/robotis/read", "/robotis/call", "/robotis/call",
  "/robotis/publish", "/robotis/publish"
)
wros_feedback_routes <- c(
  "/robotis/read"
)
wros_command_routes <- c(
  "/robotis/call", "/robotis/publish"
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
  list(name = "bumper", num = 4L, idx = 0L, off = 22L, w = 1L, big = FALSE, sample = c(3L)),
  list(name = "left_encoder", num = 11L, idx = 0L, off = 38L, w = 4L, big = FALSE, sample = c(151L, 255L, 255L, 255L)),
  list(name = "right_encoder", num = 12L, idx = 0L, off = 42L, w = 4L, big = FALSE, sample = c(44L, 1L, 0L, 0L)),
  list(name = "battery", num = 13L, idx = 0L, off = 46L, w = 4L, big = FALSE, sample = c(0L, 0L, 68L, 65L))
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
      if (!is.null(transport)) transport("robotis.version") else wros_default_version
    },
    profile = function() {
      if (!wros_has_profile) 0L
      else if (!is.null(transport)) transport("robotis.profile") else wros_default_profile_id
    },
    encode_wire = function(tid, payload, big = FALSE) {
      if (!is.null(transport)) transport("robotis.wire.encode", tid, big, memory_index, payload) else list(status = 0L, bytes = payload)
    },
    decode_wire = function(tid, wire, rmw = FALSE) {
      if (!is.null(transport)) transport("robotis.wire.decode", tid, rmw, memory_index, wire) else list(status = 0L, bytes = wire)
    },
    feedback_submit = function(req) {
      if (!is.null(transport)) transport("robotis.feedback.submit", capability, memory_index, req) else list(status = 0L, bytes = req)
    },
    feedback_take = function(req) {
      if (!is.null(transport)) transport("robotis.feedback.take", capability, memory_index, req) else list(status = 0L, bytes = integer(0))
    },
    command_submit = function(req) {
      if (!is.null(transport)) transport("robotis.command.submit", capability, memory_index, req) else list(status = 0L, bytes = req)
    },
    command_result = function(req) {
      if (!is.null(transport)) transport("robotis.command.result", capability, memory_index, req) else list(status = 0L, bytes = integer(0))
    },
    submit_command_seq = function(seq, payload) {
      env <- wros_encode_command_envelope(seq, payload)
      if (is.null(env)) return(list(status = 22L, bytes = integer(0)))
      if (!is.null(transport)) transport("robotis.command.submit", capability, memory_index, env) else list(status = 0L, bytes = env)
    },
    submit_feedback_seq = function(seq, payload) {
      env <- wros_encode_command_envelope(seq, payload)
      if (is.null(env)) return(list(status = 22L, bytes = integer(0)))
      if (!is.null(transport)) transport("robotis.feedback.submit", capability, memory_index, env) else list(status = 0L, bytes = env)
    },
    encode_observation_wire = function(rec, tid = 0L, big = FALSE) {
      raw <- wros_encode_observation(rec)
      if (is.null(raw)) return(list(status = 22L, bytes = integer(0)))
      if (!is.null(transport)) transport("robotis.wire.encode", tid, big, memory_index, raw) else list(status = 0L, bytes = raw)
    }
  )
}

wros_domain_dof <- 6L
wros_domain_control_hz <- 250L
wros_domain_enums <- list(
  DXL_TORQUE_DISABLE = 0L, DXL_TORQUE_ENABLE = 1L, DXL_MODE_CURRENT = 0L, DXL_MODE_VELOCITY = 1L, DXL_MODE_POSITION = 3L, DXL_MODE_EXT_POSITION = 4L, TB3_BUMPER_NONE = 0L, DXL_COMM_SUCCESS = 0L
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
wros_dynamixel_operating_mode_cmd_sample <- function() list(dxl_motor_id = 1L, operating_mode = 3L, torque_enable_bit = 1L, protocol_ver = 2L, baudrate_code = 3L)
wros_dynamixel_operating_mode_cmd_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$dxl_motor_id, 1L, 252L)) return(FALSE)
  if (!wros_is_int_in(r$operating_mode, 0L, 16L)) return(FALSE)
  if (!wros_is_int_in(r$torque_enable_bit, 0L, 1L)) return(FALSE)
  if (!wros_is_int_in(r$protocol_ver, 1L, 2L)) return(FALSE)
  if (!wros_is_int_in(r$baudrate_code, 0L, 7L)) return(FALSE)
  TRUE
}
wros_dynamixel_operating_mode_cmd_encode <- function(r) {
  if (!wros_dynamixel_operating_mode_cmd_validate(r)) return(NULL)
  c(wros_write_i32_le(1464998401), wros_write_i32_le(r$dxl_motor_id), wros_write_i32_le(r$operating_mode), wros_write_i32_le(r$torque_enable_bit), wros_write_i32_le(r$protocol_ver), wros_write_i32_le(r$baudrate_code))
}
wros_dynamixel_operating_mode_cmd_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464998401L) return(NULL)
  r <- list(dxl_motor_id = wros_read_i32_le(b, 5L), operating_mode = wros_read_i32_le(b, 9L), torque_enable_bit = wros_read_i32_le(b, 13L), protocol_ver = wros_read_i32_le(b, 17L), baudrate_code = wros_read_i32_le(b, 21L))
  if (wros_dynamixel_operating_mode_cmd_validate(r)) r else NULL
}
DynamixelOperatingModeCmd <- list(sample = wros_dynamixel_operating_mode_cmd_sample, validate = wros_dynamixel_operating_mode_cmd_validate, encode = wros_dynamixel_operating_mode_cmd_encode, decode = wros_dynamixel_operating_mode_cmd_decode)
wros_dynamixel_sync_goal_cmd_sample <- function() list(servo_count = 4L, target_motor_id = 2L, goal_tick_pos = 2048L, profile_vel_ticks = 150L, goal_current_ma = 600L)
wros_dynamixel_sync_goal_cmd_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$servo_count, 1L, 12L)) return(FALSE)
  if (!wros_is_int_in(r$target_motor_id, 1L, 252L)) return(FALSE)
  if (!wros_is_int_in(r$goal_tick_pos, -1048575L, 1048575L)) return(FALSE)
  if (!wros_is_int_in(r$profile_vel_ticks, 0L, 32767L)) return(FALSE)
  if (!wros_is_int_in(r$goal_current_ma, -5000L, 5000L)) return(FALSE)
  TRUE
}
wros_dynamixel_sync_goal_cmd_encode <- function(r) {
  if (!wros_dynamixel_sync_goal_cmd_validate(r)) return(NULL)
  c(wros_write_i32_le(1464998402), wros_write_i32_le(r$servo_count), wros_write_i32_le(r$target_motor_id), wros_write_i32_le(r$goal_tick_pos), wros_write_i32_le(r$profile_vel_ticks), wros_write_i32_le(r$goal_current_ma))
}
wros_dynamixel_sync_goal_cmd_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464998402L) return(NULL)
  r <- list(servo_count = wros_read_i32_le(b, 5L), target_motor_id = wros_read_i32_le(b, 9L), goal_tick_pos = wros_read_i32_le(b, 13L), profile_vel_ticks = wros_read_i32_le(b, 17L), goal_current_ma = wros_read_i32_le(b, 21L))
  if (wros_dynamixel_sync_goal_cmd_validate(r)) r else NULL
}
DynamixelSyncGoalCmd <- list(sample = wros_dynamixel_sync_goal_cmd_sample, validate = wros_dynamixel_sync_goal_cmd_validate, encode = wros_dynamixel_sync_goal_cmd_encode, decode = wros_dynamixel_sync_goal_cmd_decode)
wros_dynamixel_register_io_cmd_sample <- function() list(reg_addr = 116L, reg_width_bytes = 4L, reg_val = 2048L, tb3_sound_id = 1L, led_status_bit = 1L)
wros_dynamixel_register_io_cmd_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$reg_addr, 0L, 650L)) return(FALSE)
  if (!wros_is_int_in(r$reg_width_bytes, 1L, 4L)) return(FALSE)
  if (!wros_is_int_in(r$reg_val, -1000000L, 1000000L)) return(FALSE)
  if (!wros_is_int_in(r$tb3_sound_id, 0L, 6L)) return(FALSE)
  if (!wros_is_int_in(r$led_status_bit, 0L, 1L)) return(FALSE)
  TRUE
}
wros_dynamixel_register_io_cmd_encode <- function(r) {
  if (!wros_dynamixel_register_io_cmd_validate(r)) return(NULL)
  c(wros_write_i32_le(1464998403), wros_write_i32_le(r$reg_addr), wros_write_i32_le(r$reg_width_bytes), wros_write_i32_le(r$reg_val), wros_write_i32_le(r$tb3_sound_id), wros_write_i32_le(r$led_status_bit))
}
wros_dynamixel_register_io_cmd_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464998403L) return(NULL)
  r <- list(reg_addr = wros_read_i32_le(b, 5L), reg_width_bytes = wros_read_i32_le(b, 9L), reg_val = wros_read_i32_le(b, 13L), tb3_sound_id = wros_read_i32_le(b, 17L), led_status_bit = wros_read_i32_le(b, 21L))
  if (wros_dynamixel_register_io_cmd_validate(r)) r else NULL
}
DynamixelRegisterIoCmd <- list(sample = wros_dynamixel_register_io_cmd_sample, validate = wros_dynamixel_register_io_cmd_validate, encode = wros_dynamixel_register_io_cmd_encode, decode = wros_dynamixel_register_io_cmd_decode)
wros_dynamixel_bus_telemetry_sample <- function() list(bumper_state_mask = 0L, batt_voltage_mv = 11800L, left_enc_ticks = 4096L, right_enc_ticks = 4100L, hw_err_status = 0L)
wros_dynamixel_bus_telemetry_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$bumper_state_mask, 0L, 15L)) return(FALSE)
  if (!wros_is_int_in(r$batt_voltage_mv, 9500L, 13200L)) return(FALSE)
  if (!wros_is_int_in(r$left_enc_ticks, -10000000L, 10000000L)) return(FALSE)
  if (!wros_is_int_in(r$right_enc_ticks, -10000000L, 10000000L)) return(FALSE)
  if (!wros_is_int_in(r$hw_err_status, 0L, 255L)) return(FALSE)
  TRUE
}
wros_dynamixel_bus_telemetry_encode <- function(r) {
  if (!wros_dynamixel_bus_telemetry_validate(r)) return(NULL)
  c(wros_write_i32_le(1464998404), wros_write_i32_le(r$bumper_state_mask), wros_write_i32_le(r$batt_voltage_mv), wros_write_i32_le(r$left_enc_ticks), wros_write_i32_le(r$right_enc_ticks), wros_write_i32_le(r$hw_err_status))
}
wros_dynamixel_bus_telemetry_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464998404L) return(NULL)
  r <- list(bumper_state_mask = wros_read_i32_le(b, 5L), batt_voltage_mv = wros_read_i32_le(b, 9L), left_enc_ticks = wros_read_i32_le(b, 13L), right_enc_ticks = wros_read_i32_le(b, 17L), hw_err_status = wros_read_i32_le(b, 21L))
  if (wros_dynamixel_bus_telemetry_validate(r)) r else NULL
}
DynamixelBusTelemetry <- list(sample = wros_dynamixel_bus_telemetry_sample, validate = wros_dynamixel_bus_telemetry_validate, encode = wros_dynamixel_bus_telemetry_encode, decode = wros_dynamixel_bus_telemetry_decode)
wros_new_dynamixel_torque_mode_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$set_operating_mode_and_torque <- function(cmd) {
    w <- wros_dynamixel_operating_mode_cmd_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_command_seq(cur, w)
  }
  out
}
DynamixelTorqueModeClient <- wros_new_dynamixel_torque_mode_client
wros_new_dynamixel_sync_write_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$group_sync_write_goal_positions <- function(cmd) {
    w <- wros_dynamixel_sync_goal_cmd_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_command_seq(cur, w)
  }
  out
}
DynamixelSyncWriteClient <- wros_new_dynamixel_sync_write_client
wros_new_dynamixel_control_table_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$write_control_table_register <- function(cmd) {
    w <- wros_dynamixel_register_io_cmd_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_command_seq(cur, w)
  }
  out
}
DynamixelControlTableClient <- wros_new_dynamixel_control_table_client
wros_new_dynamixel_bus_telemetry_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$decode_turtle_bot3_sensor_state <- function(cmd) {
    w <- wros_dynamixel_bus_telemetry_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_feedback_seq(cur, w)
  }
  out
}
DynamixelBusTelemetryClient <- wros_new_dynamixel_bus_telemetry_client
wros_mujoco_submit_bytes <- 288L
wros_mujoco_result_bytes <- 40L
wros_mujoco_status_out_of_range <- 13L
wros_mujoco_nq <- 27L
wros_mujoco_nv <- 26L
wros_mujoco_nu <- 20L
wros_mujoco_direct_steps <- 128L
wros_native_method_chunks <- c(
  ',PortHandler::openPort,PortHandler::setBaudRate,PacketHandler::ping,PacketHandler::write1ByteTxRx,PacketHandler::write4ByteTxRx,PacketHandler::read4ByteTxRx,GroupSyncWrite::addParam,GroupSyncWrite::txPacket,GroupSyncRead::txRxPacket,GroupBulkWrite::txPacket,GroupBulkRead::txRxPacket,TurtleBot3::drive,TurtleBot3::setSound,TurtleBot3::getSensorState,PortHandler::closePort,PacketHandler::getRxPacketError,'
)
wros_native_group_chunks <- c(
  ',dynamixel_sdk,turtlebot3_msgs,dynamixel_workbench_msgs,'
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
