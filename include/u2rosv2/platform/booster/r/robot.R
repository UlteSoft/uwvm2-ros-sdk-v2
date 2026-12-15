# Complete GNU R robot interface, ObservationRecord, DriverEnvelope, and RobotClient for booster.
if (!exists("wros_project_bytes", inherits = TRUE)) sys.source("uwrosv2/platform/booster/observation.R", envir = environment())
wros_extension_module <- "uwvm_ros_v2.platform_extension.booster.v1"
wros_default_version <- 0
wros_default_profile_id <- 1381128135
wros_has_profile <- TRUE
wros_has_rt <- FALSE
wros_profile_count <- 3L
wros_wire_type_count <- 44L
wros_official_record_count <- 44L
wros_official_constant_count <- 22L
wros_route_count <- 256L
wros_route_sample_count <- 16L
wros_feedback_route_count <- 77L
wros_command_route_count <- 179L
wros_rt_op_count <- 0L
wros_native_method_count <- 16L
wros_operations <- c(
  "booster.version", "booster.profile", "booster.wire.decode", "booster.wire.encode",
  "booster.feedback.submit", "booster.feedback.take", "booster.command.submit", "booster.command.result"
)
wros_profiles <- list(
  PROFILE_DDS_0_1_0 = 2156572553, PROFILE_ROBOCUP_0_0_0 = 3719475107, PROFILE_ROS2_0_0_0 = 1381128135
)
wros_wire_types <- list(
  WIRE_TYPE_BOOSTER_INTERFACE_MSG_ODOMETER = 133884411, WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE = 232456162, WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489, WIRE_TYPE_BOOSTER_INTERFACE_MSG_ROBOTSTATESMSG = 921379441,
  WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685, WIRE_TYPE_BOOSTER_INTERFACE_SRV_AGENTSERVICE_RESPONSE = 1212298560, WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO = 1264000006, WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDCOMMAND = 1328383740,
  WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = 1403995258, WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2 = 1505041768, WIRE_TYPE_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG = 1539807115, WIRE_TYPE_BOOSTER_INTERFACE_MSG_MOTORSTATE = 1566055396,
  WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = 1571244019, WIRE_TYPE_BOOSTER_INTERFACE_MSG_LOWCMD = 1574650312, WIRE_TYPE_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE = 1590628540, WIRE_TYPE_SENSOR_MSGS_MSG_IMU = 1719955074,
  WIRE_TYPE_BOOSTER_INTERFACE_MSG_MOTORCMD = 1741710169, WIRE_TYPE_BOOSTER_INTERFACE_MSG_BOOSTERAPIRESPMSG = 1759816953, WIRE_TYPE_BOOSTER_INTERFACE_MSG_ROBOTREPLAYTRAJID = 1794595277, WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE = 1872740098,
  WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDACTIONSTATUS = 1896550415, WIRE_TYPE_BOOSTER_INTERFACE_MSG_REMOTECONTROLLERSTATE = 1912194301, WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY = 1939916691, WIRE_TYPE_BOOSTER_INTERFACE_MSG_PRONEBODYCONTROLSTATUS = 2035415419,
  WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST = 2356305858, WIRE_TYPE_BOOSTER_INTERFACE_SRV_AGENTSERVICE_REQUEST = 2423911084, WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE = 2430634955, WIRE_TYPE_BOOSTER_INTERFACE_MSG_BOOSTERAPIREQMSG = 2625770875,
  WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210, WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673, WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008, WIRE_TYPE_BOOSTER_INTERFACE_SRV_RPCSERVICE_REQUEST = 2949663358,
  WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDDDSMSG = 3202059037, WIRE_TYPE_BOOSTER_INTERFACE_MSG_IMUSTATE = 3345205692, WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDPARAM = 3398891788, WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD = 3512663715,
  WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987, WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE = 3617021779, WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013, WIRE_TYPE_BOOSTER_INTERFACE_MSG_LOWSTATE = 3714408117,
  WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED = 3741478445, WIRE_TYPE_BOOSTER_INTERFACE_MSG_SUBTITLE = 3785134926, WIRE_TYPE_BOOSTER_INTERFACE_SRV_RPCSERVICE_RESPONSE = 3951959874, WIRE_TYPE_BOOSTER_INTERFACE_MSG_RAWBYTESMSG = 4207518768
)
wros_official_constants <- list(
  CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_DOUBLE_CLICK = 1L, CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_END = 1L, CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_HOLD = 0L, CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_START = 1L,
  CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_PRESS_DOWN = 0L, CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_PRESS_UP = 1L, CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_SINGLE_CLICK = 0L, CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_TRIPLE_CLICK = 0L,
  CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_HAS_FALLEN = 2L, CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_FALLING = 1L, CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_GETTING_UP = 3L, CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_READY = 0L,
  CONST_BOOSTER_INTERFACE_MSG_LOWCMD_CMD_TYPE_PARALLEL = 0L, CONST_BOOSTER_INTERFACE_MSG_LOWCMD_CMD_TYPE_SERIAL = 1L, CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32 = 7L, CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64 = 8L,
  CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16 = 3L, CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32 = 5L, CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8 = 1L, CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16 = 4L,
  CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32 = 6L, CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8 = 2L
)
wros_official_records <- c(
  "booster_interface/msg/BoosterApiReqMsg", "booster_interface/msg/BoosterApiRespMsg", "booster_interface/msg/ButtonEventMsg", "booster_interface/msg/FallDownState",
  "booster_interface/msg/HandActionStatus", "booster_interface/msg/HandCommand", "booster_interface/msg/HandDdsMsg", "booster_interface/msg/HandParam",
  "booster_interface/msg/ImuState", "booster_interface/msg/LowCmd", "booster_interface/msg/LowState", "booster_interface/msg/MotorCmd",
  "booster_interface/msg/MotorState", "booster_interface/msg/Odometer", "booster_interface/msg/ProneBodyControlStatus", "booster_interface/msg/RawBytesMsg",
  "booster_interface/msg/RemoteControllerState", "booster_interface/msg/RobotReplayTrajID", "booster_interface/msg/RobotStatesMsg", "booster_interface/msg/Subtitle",
  "booster_interface/srv/AgentService_Request", "booster_interface/srv/AgentService_Response", "booster_interface/srv/RpcService_Request", "booster_interface/srv/RpcService_Response",
  "builtin_interfaces/msg/Time", "geometry_msgs/msg/Point", "geometry_msgs/msg/Pose", "geometry_msgs/msg/PoseWithCovariance",
  "geometry_msgs/msg/Quaternion", "geometry_msgs/msg/Transform", "geometry_msgs/msg/TransformStamped", "geometry_msgs/msg/Twist",
  "geometry_msgs/msg/TwistWithCovariance", "geometry_msgs/msg/Vector3", "nav_msgs/msg/Odometry", "sensor_msgs/msg/CameraInfo",
  "sensor_msgs/msg/Image", "sensor_msgs/msg/Imu", "sensor_msgs/msg/JointState", "sensor_msgs/msg/PointCloud2",
  "sensor_msgs/msg/PointField", "sensor_msgs/msg/RegionOfInterest", "std_msgs/msg/Header", "tf2_msgs/msg/TFMessage"
)
wros_routes <- c(
  "/ai_subtitle", "/battery_state", "/booster/audio/bluetooth_events", "/booster/audio/errors",
  "/booster/audio/events", "/booster/audio/progress", "/CameraApiTopic", "/HandEyeCalibApiTopic",
  "/HandEyeCalibApiTopic", "/HandEyeCalibApiTopic", "/LightControlApiTopic", "/HandEyeCalibApiTopic",
  "/HandEyeCalibApiTopic", "/booster_rpc_service", "/booster_rpc_service", "/booster_rpc_service"
)
wros_feedback_routes <- c(
  "/ai_subtitle", "/battery_state", "/booster/audio/bluetooth_events", "/booster/audio/errors",
  "/booster/audio/events", "/booster/audio/progress"
)
wros_command_routes <- c(
  "/CameraApiTopic", "/HandEyeCalibApiTopic", "/LightControlApiTopic", "/booster_rpc_service"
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
  list(name = "rpy", num = 0L, idx = 1L, off = 9L, w = 4L, big = FALSE, sample = c(0L, 0L, 128L, 62L)),
  list(name = "gyro", num = 1L, idx = 1L, off = 21L, w = 4L, big = FALSE, sample = c(0L, 0L, 192L, 191L)),
  list(name = "acc", num = 2L, idx = 1L, off = 33L, w = 4L, big = FALSE, sample = c(0L, 0L, 28L, 65L))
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
      if (!is.null(transport)) transport("booster.version") else wros_default_version
    },
    profile = function() {
      if (!wros_has_profile) 0L
      else if (!is.null(transport)) transport("booster.profile") else wros_default_profile_id
    },
    encode_wire = function(tid, payload, big = FALSE) {
      if (!is.null(transport)) transport("booster.wire.encode", tid, big, memory_index, payload) else list(status = 0L, bytes = payload)
    },
    decode_wire = function(tid, wire, rmw = FALSE) {
      if (!is.null(transport)) transport("booster.wire.decode", tid, rmw, memory_index, wire) else list(status = 0L, bytes = wire)
    },
    feedback_submit = function(req) {
      if (!is.null(transport)) transport("booster.feedback.submit", capability, memory_index, req) else list(status = 0L, bytes = req)
    },
    feedback_take = function(req) {
      if (!is.null(transport)) transport("booster.feedback.take", capability, memory_index, req) else list(status = 0L, bytes = integer(0))
    },
    command_submit = function(req) {
      if (!is.null(transport)) transport("booster.command.submit", capability, memory_index, req) else list(status = 0L, bytes = req)
    },
    command_result = function(req) {
      if (!is.null(transport)) transport("booster.command.result", capability, memory_index, req) else list(status = 0L, bytes = integer(0))
    },
    submit_command_seq = function(seq, payload) {
      env <- wros_encode_command_envelope(seq, payload)
      if (is.null(env)) return(list(status = 22L, bytes = integer(0)))
      if (!is.null(transport)) transport("booster.command.submit", capability, memory_index, env) else list(status = 0L, bytes = env)
    },
    submit_feedback_seq = function(seq, payload) {
      env <- wros_encode_command_envelope(seq, payload)
      if (is.null(env)) return(list(status = 22L, bytes = integer(0)))
      if (!is.null(transport)) transport("booster.feedback.submit", capability, memory_index, env) else list(status = 0L, bytes = env)
    },
    encode_observation_wire = function(rec, tid = 0L, big = FALSE) {
      raw <- wros_encode_observation(rec)
      if (is.null(raw)) return(list(status = 22L, bytes = integer(0)))
      if (!is.null(transport)) transport("booster.wire.encode", tid, big, memory_index, raw) else list(status = 0L, bytes = raw)
    }
  )
}

wros_domain_dof <- 23L
wros_domain_control_hz <- 500L
wros_domain_enums <- list(
  BOOSTER_MODE_DAMPING = 0L, BOOSTER_MODE_PREPARE = 1L, BOOSTER_MODE_WALKING = 2L, BOOSTER_MODE_CUSTOM = 3L, BOOSTER_HAND_LEFT = 0L, BOOSTER_HAND_RIGHT = 1L, BOOSTER_LED_READY = 2L, BOOSTER_SUBTITLE_EN = 1L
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
wros_booster_loco_mode_cmd_sample <- function() list(loco_mode_code = 2L, prepare_height_mm = 680L, gait_enable_bit = 1L, recover_trigger_bit = 0L, api_token_id = 2001L)
wros_booster_loco_mode_cmd_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$loco_mode_code, 0L, 5L)) return(FALSE)
  if (!wros_is_int_in(r$prepare_height_mm, 200L, 900L)) return(FALSE)
  if (!wros_is_int_in(r$gait_enable_bit, 0L, 1L)) return(FALSE)
  if (!wros_is_int_in(r$recover_trigger_bit, 0L, 1L)) return(FALSE)
  if (!wros_is_int_in(r$api_token_id, 1000L, 9999L)) return(FALSE)
  TRUE
}
wros_booster_loco_mode_cmd_encode <- function(r) {
  if (!wros_booster_loco_mode_cmd_validate(r)) return(NULL)
  c(wros_write_i32_le(1464992769), wros_write_i32_le(r$loco_mode_code), wros_write_i32_le(r$prepare_height_mm), wros_write_i32_le(r$gait_enable_bit), wros_write_i32_le(r$recover_trigger_bit), wros_write_i32_le(r$api_token_id))
}
wros_booster_loco_mode_cmd_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464992769L) return(NULL)
  r <- list(loco_mode_code = wros_read_i32_le(b, 5L), prepare_height_mm = wros_read_i32_le(b, 9L), gait_enable_bit = wros_read_i32_le(b, 13L), recover_trigger_bit = wros_read_i32_le(b, 17L), api_token_id = wros_read_i32_le(b, 21L))
  if (wros_booster_loco_mode_cmd_validate(r)) r else NULL
}
BoosterLocoModeCmd <- list(sample = wros_booster_loco_mode_cmd_sample, validate = wros_booster_loco_mode_cmd_validate, encode = wros_booster_loco_mode_cmd_encode, decode = wros_booster_loco_mode_cmd_decode)
wros_booster_low_motor_cmd_sample <- function() list(motor_slot_idx = 4L, pos_q_mrad = 350L, vel_dq_mrad_s = 900L, kp_gain_milli = 45000L, kd_gain_milli = 2500L)
wros_booster_low_motor_cmd_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$motor_slot_idx, 0L, 22L)) return(FALSE)
  if (!wros_is_int_in(r$pos_q_mrad, -3142L, 3142L)) return(FALSE)
  if (!wros_is_int_in(r$vel_dq_mrad_s, -8000L, 8000L)) return(FALSE)
  if (!wros_is_int_in(r$kp_gain_milli, 0L, 500000L)) return(FALSE)
  if (!wros_is_int_in(r$kd_gain_milli, 0L, 50000L)) return(FALSE)
  TRUE
}
wros_booster_low_motor_cmd_encode <- function(r) {
  if (!wros_booster_low_motor_cmd_validate(r)) return(NULL)
  c(wros_write_i32_le(1464992770), wros_write_i32_le(r$motor_slot_idx), wros_write_i32_le(r$pos_q_mrad), wros_write_i32_le(r$vel_dq_mrad_s), wros_write_i32_le(r$kp_gain_milli), wros_write_i32_le(r$kd_gain_milli))
}
wros_booster_low_motor_cmd_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464992770L) return(NULL)
  r <- list(motor_slot_idx = wros_read_i32_le(b, 5L), pos_q_mrad = wros_read_i32_le(b, 9L), vel_dq_mrad_s = wros_read_i32_le(b, 13L), kp_gain_milli = wros_read_i32_le(b, 17L), kd_gain_milli = wros_read_i32_le(b, 21L))
  if (wros_booster_low_motor_cmd_validate(r)) r else NULL
}
BoosterLowMotorCmd <- list(sample = wros_booster_low_motor_cmd_sample, validate = wros_booster_low_motor_cmd_validate, encode = wros_booster_low_motor_cmd_encode, decode = wros_booster_low_motor_cmd_decode)
wros_booster_head_hand_aux_cmd_sample <- function() list(hand_side_code = 0L, head_pitch_mrad = 150L, head_yaw_mrad = -100L, hand_close_permille = 500L, led_pattern_code = 2L)
wros_booster_head_hand_aux_cmd_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$hand_side_code, 0L, 1L)) return(FALSE)
  if (!wros_is_int_in(r$head_pitch_mrad, -600L, 600L)) return(FALSE)
  if (!wros_is_int_in(r$head_yaw_mrad, -1200L, 1200L)) return(FALSE)
  if (!wros_is_int_in(r$hand_close_permille, 0L, 1000L)) return(FALSE)
  if (!wros_is_int_in(r$led_pattern_code, 0L, 7L)) return(FALSE)
  TRUE
}
wros_booster_head_hand_aux_cmd_encode <- function(r) {
  if (!wros_booster_head_hand_aux_cmd_validate(r)) return(NULL)
  c(wros_write_i32_le(1464992771), wros_write_i32_le(r$hand_side_code), wros_write_i32_le(r$head_pitch_mrad), wros_write_i32_le(r$head_yaw_mrad), wros_write_i32_le(r$hand_close_permille), wros_write_i32_le(r$led_pattern_code))
}
wros_booster_head_hand_aux_cmd_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464992771L) return(NULL)
  r <- list(hand_side_code = wros_read_i32_le(b, 5L), head_pitch_mrad = wros_read_i32_le(b, 9L), head_yaw_mrad = wros_read_i32_le(b, 13L), hand_close_permille = wros_read_i32_le(b, 17L), led_pattern_code = wros_read_i32_le(b, 21L))
  if (wros_booster_head_hand_aux_cmd_validate(r)) r else NULL
}
BoosterHeadHandAuxCmd <- list(sample = wros_booster_head_hand_aux_cmd_sample, validate = wros_booster_head_hand_aux_cmd_validate, encode = wros_booster_head_hand_aux_cmd_encode, decode = wros_booster_head_hand_aux_cmd_decode)
wros_booster_diag_telemetry_sample <- function() list(loco_mode_code = 2L, imu_pitch_mrad = 12L, body_vx_mm_s = 800L, batt_soc_pct = 89L, temp_max_mc = 41200L)
wros_booster_diag_telemetry_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$loco_mode_code, 0L, 5L)) return(FALSE)
  if (!wros_is_int_in(r$imu_pitch_mrad, -1570L, 1570L)) return(FALSE)
  if (!wros_is_int_in(r$body_vx_mm_s, -2000L, 2500L)) return(FALSE)
  if (!wros_is_int_in(r$batt_soc_pct, 0L, 100L)) return(FALSE)
  if (!wros_is_int_in(r$temp_max_mc, -10000L, 95000L)) return(FALSE)
  TRUE
}
wros_booster_diag_telemetry_encode <- function(r) {
  if (!wros_booster_diag_telemetry_validate(r)) return(NULL)
  c(wros_write_i32_le(1464992772), wros_write_i32_le(r$loco_mode_code), wros_write_i32_le(r$imu_pitch_mrad), wros_write_i32_le(r$body_vx_mm_s), wros_write_i32_le(r$batt_soc_pct), wros_write_i32_le(r$temp_max_mc))
}
wros_booster_diag_telemetry_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464992772L) return(NULL)
  r <- list(loco_mode_code = wros_read_i32_le(b, 5L), imu_pitch_mrad = wros_read_i32_le(b, 9L), body_vx_mm_s = wros_read_i32_le(b, 13L), batt_soc_pct = wros_read_i32_le(b, 17L), temp_max_mc = wros_read_i32_le(b, 21L))
  if (wros_booster_diag_telemetry_validate(r)) r else NULL
}
BoosterDiagTelemetry <- list(sample = wros_booster_diag_telemetry_sample, validate = wros_booster_diag_telemetry_validate, encode = wros_booster_diag_telemetry_encode, decode = wros_booster_diag_telemetry_decode)
wros_new_booster_loco_mode_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$change_locomotion_mode <- function(cmd) {
    w <- wros_booster_loco_mode_cmd_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_command_seq(cur, w)
  }
  out
}
BoosterLocoModeClient <- wros_new_booster_loco_mode_client
wros_new_booster_low_motor_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$publish_low_level_motor_cmd <- function(cmd) {
    w <- wros_booster_low_motor_cmd_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_command_seq(cur, w)
  }
  out
}
BoosterLowMotorClient <- wros_new_booster_low_motor_client
wros_new_booster_head_hand_aux_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$rotate_head_and_control_hand <- function(cmd) {
    w <- wros_booster_head_hand_aux_cmd_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_command_seq(cur, w)
  }
  out
}
BoosterHeadHandAuxClient <- wros_new_booster_head_hand_aux_client
wros_new_booster_diag_telemetry_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$decode_imu_and_motor_diag <- function(cmd) {
    w <- wros_booster_diag_telemetry_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_feedback_seq(cur, w)
  }
  out
}
BoosterDiagTelemetryClient <- wros_new_booster_diag_telemetry_client
wros_mujoco_submit_bytes <- 288L
wros_mujoco_result_bytes <- 40L
wros_mujoco_status_out_of_range <- 13L
wros_mujoco_nq <- 30L
wros_mujoco_nv <- 29L
wros_mujoco_nu <- 23L
wros_mujoco_direct_steps <- 128L
wros_native_method_chunks <- c(
  ',B1LocoClient::Init,B1LocoClient::ChangeMode,B1LocoClient::Move,B1LocoClient::RotateHead,B1LocoClient::GetMode,B1LocoClient::ControlDexterousHand,B1LocoClient::WaveHand,B1LocoClient::Handshake,B1LocoClient::SwitchHandEndEffectorControlMode,B1LocoClient::SendApiRequest,B1LowClient::Init,B1LowClient::PublishLowCmd,B1LowClient::SubscribeLowState,B1LowClient::SubscribeImu,B1LowClient::SubscribeOdometer,B1AudioClient::SubscribeSubtitle,'
)
wros_native_group_chunks <- c(
  ',booster_interface,booster_robotics_sdk,'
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
