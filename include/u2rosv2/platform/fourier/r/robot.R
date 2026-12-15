# Complete GNU R robot interface, ObservationRecord, DriverEnvelope, and RobotClient for fourier.
if (!exists("wros_project_bytes", inherits = TRUE)) sys.source("uwrosv2/platform/fourier/observation.R", envir = environment())
wros_extension_module <- "uwvm_ros_v2.platform_extension.fourier.v1"
wros_default_version <- 262401
wros_default_profile_id <- 2370013281
wros_has_profile <- TRUE
wros_has_rt <- FALSE
wros_profile_count <- 107L
wros_wire_type_count <- 45L
wros_official_record_count <- 45L
wros_official_constant_count <- 13L
wros_route_count <- 7172L
wros_route_sample_count <- 16L
wros_feedback_route_count <- 229L
wros_command_route_count <- 6943L
wros_rt_op_count <- 0L
wros_native_method_count <- 16L
wros_operations <- c(
  "fourier.version", "fourier.profile", "fourier.wire.decode", "fourier.wire.encode",
  "fourier.feedback.submit", "fourier.feedback.take", "fourier.command.submit", "fourier.command.result"
)
wros_profiles <- list(
  PROFILE_AURORA_CLIENT_0_1_1 = 2892376631, PROFILE_AURORA_CLIENT_0_1_8 = 2741378060, PROFILE_AURORA_1_3_0 = 2011830247, PROFILE_AURORA_1_3_0_MAIN = 2376261751,
  PROFILE_AURORA_4_0_6 = 3978289731, PROFILE_AURORA_4_0_6_INTEGRATION = 4240708892, PROFILE_AURORA_4_1_0 = 2353235662, PROFILE_AURORA_4_1_1 = 2370013281,
  PROFILE_AURORA_4_1_1_PREMERGE = 3803469215, PROFILE_DEXHAND_0_2_2 = 2943553531, PROFILE_DEXHAND_0_2_4 = 3044219245, PROFILE_DHX_0_0_2 = 1420821209,
  PROFILE_DYNALINK_GR1_0_0_0 = 1436029982, PROFILE_DYNALINK_GR2_0_0_0 = 1218649427, PROFILE_DYNALINK_M4_0_0_0 = 1017925311, PROFILE_DYNALINK_N1_4_0_0 = 3786196247,
  PROFILE_FSA_CPP_2_0_0_2 = 1514622335, PROFILE_FSA_CPP_3_0_0_15 = 411255628, PROFILE_FSA_0_1_1 = 578879137, PROFILE_FSA_0_2_4 = 3668693491,
  PROFILE_FSA_0_2_6 = 3702248729, PROFILE_FSA_0_2_7 = 3685471110, PROFILE_FSA_0_2_8 = 3870024919, PROFILE_FSA_0_2_9 = 3853247300,
  PROFILE_FSA_0_3_1 = 4174293867, PROFILE_FSA_0_3_10 = 139968577, PROFILE_FSA_0_3_11 = 123190958, PROFILE_FSA_0_3_12 = 106413339,
  PROFILE_FSA_0_3_13 = 89635720, PROFILE_FSA_0_3_14 = 207079053, PROFILE_FSA_0_3_15 = 190301434, PROFILE_FSA_0_3_16 = 173523815,
  PROFILE_FSA_0_3_17 = 156746196, PROFILE_FSA_0_3_2 = 4191071486, PROFILE_FSA_0_3_3 = 4207849105, PROFILE_FSA_0_3_6 = 4258181962,
  PROFILE_FSA_0_3_7 = 4274959581, PROFILE_FSA_0_3_8 = 4023295296, PROFILE_FSA_0_3_9 = 4040072915, PROFILE_GRX_CLIENT_0_1_0 = 2637727115,
  PROFILE_GRX_CLIENT_0_1_1 = 2620949496, PROFILE_GRX_CLIENT_0_1_1_RC_3 = 3537502543, PROFILE_GRX_CLIENT_0_1_1_RC_6 = 3453614448, PROFILE_GRX_CLIENT_0_1_2 = 2671282353,
  PROFILE_GRX_CLIENT_0_1_3 = 2654504734, PROFILE_GRX_CLIENT_0_1_4 = 2704837591, PROFILE_GRX_CLIENT_0_1_5 = 2688059972, PROFILE_GRX_CLIENT_0_2_0_DEVEL = 2570195493,
  PROFILE_GRX_CLIENT_0_2_0_MAIN = 4250951320, PROFILE_GRX_CLIENT_0_2_0A1 = 2055065136, PROFILE_GRX_CLIENT_0_2_0A3 = 2088620374, PROFILE_GRX_CLIENT_0_2_0A4 = 2138953231,
  PROFILE_GRX_CLIENT_0_2_0A5 = 2122175612, PROFILE_GRX_CLIENT_0_2_0A6 = 2172508469, PROFILE_GRX_CLIENT_0_2_0A7 = 2155730850, PROFILE_GRX_CLIENT_0_2_0A8 = 2206063707,
  PROFILE_GRX_DDS_0_1_0B0 = 89502285, PROFILE_GRX_DDS_0_1_2B0 = 3666791687, PROFILE_GRX_DDS_0_1_3B0 = 3818782136, PROFILE_GRX_DDS_0_1_4B0 = 1216222561,
  PROFILE_GRX_DDS_0_1_5B0 = 3795812666, PROFILE_GRX_DDS_0_1_6B0 = 2645976731, PROFILE_GRX_DDS_0_1_7B0 = 660877708, PROFILE_GRX_DDS_0_1_8B0 = 2353285429,
  PROFILE_GRX_DDS_0_1_9B0 = 627565646, PROFILE_GRX_DDS_0_2_1A0 = 2549930728, PROFILE_GRX_DDS_0_2_2A0 = 1206630649, PROFILE_GRX_DDS_0_2_3A0 = 986543986,
  PROFILE_GRX_DDS_0_2_3B0 = 885731177, PROFILE_GRX_DDS_0_2_4A0 = 1643297115, PROFILE_GRX_DDS_0_2_4B0 = 3488290752, PROFILE_GRX_DDS_0_2_5_DEV1 = 3026990059,
  PROFILE_GRX_DDS_0_2_5B0 = 1178422479, PROFILE_GRX_DDS_0_2_6_DEV1 = 3331445604, PROFILE_GRX_DDS_0_2_6_DEV2 = 3381778461, PROFILE_GRX_DDS_0_2_6B0 = 2328258414,
  PROFILE_GRX_DDS_0_2_7A0 = 2007358942, PROFILE_GRX_DDS_0_2_7B0 = 1906546133, PROFILE_GRX_DDS_0_2_8_DEV1 = 962966290, PROFILE_GRX_DDS_0_2_8A0 = 2622535367,
  PROFILE_GRX_DDS_0_2_8B0 = 172561708, PROFILE_GRX_DEPLOY_0_0_0 = 1209231448, PROFILE_NOETIC_0_0_0 = 2478883527, PROFILE_NOETIC_0_0_0_FEATURE_STAND = 3090560993,
  PROFILE_ROCS_1_1_3 = 2261680913, PROFILE_ROCS_1_1_4 = 2278458532, PROFILE_ROCS_1_2_0 = 341653109, PROFILE_ROCS_1_2_1 = 324875490,
  PROFILE_ROCS_1_2_2 = 308097871, PROFILE_ROCS_1_2_3 = 291320252, PROFILE_ROCS_1_2_4 = 274542633, PROFILE_ROCS_1_2_6 = 240987395,
  PROFILE_ROCS_1_2_7 = 224209776, PROFILE_ROCS_1_2_8 = 475874061, PROFILE_ROCS_1_3_0 = 2910900622, PROFILE_ROCS_1_3_1 = 2927678241,
  PROFILE_ROCS_1_3_10 = 3318498243, PROFILE_ROCS_1_3_11 = 3301720624, PROFILE_ROCS_1_3_2 = 2877345384, PROFILE_ROCS_1_3_3 = 2894123003,
  PROFILE_ROCS_1_3_4 = 2978011098, PROFILE_ROCS_1_3_5 = 2994788717, PROFILE_ROCS_1_3_6 = 2944455860, PROFILE_ROCS_1_3_7 = 2961233479,
  PROFILE_ROCS_1_3_8 = 2776679670, PROFILE_ROCS_1_3_9 = 2793457289, PROFILE_WEBOTS_0_0_1 = 2437704512
)
wros_wire_types <- list(
  WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE_RESULT = 55612778, WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND = 266683178, WIRE_TYPE_FOURIER_AURORA_MSG_LEASERESULT = 291363906, WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES_RESULT = 330320585,
  WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODEENTRY = 365132990, WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND_RESULT = 439292324, WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTMATCHSTATUS = 533032029, WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND_RESULT = 576723152,
  WIRE_TYPE_FOURIER_AURORA_MSG_MESSAGEHEADER = 769455799, WIRE_TYPE_FOURIER_BRIDGE_MSG_RESULT = 869664793, WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE_RESULT = 995209720, WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA = 1180376929,
  WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES = 1188020143, WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANSTATEENTRY = 1201726192, WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA = 1260248895, WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE = 1520577427,
  WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND = 1602578552, WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE = 1616528380, WIRE_TYPE_FOURIER_AURORA_MSG_ROBOTINFO = 1764886989, WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLLERPARAM = 1799113704,
  WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA_RESULT = 1983510070, WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATEENTRY = 2112844464, WIRE_TYPE_FOURIER_AURORA_MSG_STATEINFO = 2245434116, WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE = 2283311854,
  WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPSTATE = 2375212114, WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANCOMMAND = 2486149816, WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE = 2565791024, WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND_RESULT = 2728161305,
  WIRE_TYPE_FOURIER_AURORA_MSG_OPERATIONRESULT = 2734410941, WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND = 2788916863, WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE_RESULT = 2954359500, WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND = 3088926404,
  WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA_RESULT = 3236017369, WIRE_TYPE_FOURIER_AURORA_MSG_GROUPOVERRIDEPARAM = 3236428031, WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTSTATUS = 3326552388, WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND_RESULT = 3355762774,
  WIRE_TYPE_FOURIER_AURORA_MSG_CONNECTIONOPTIONS = 3577675531, WIRE_TYPE_FOURIER_AURORA_MSG_LEASEOPTION = 3627151910, WIRE_TYPE_FOURIER_AURORA_MSG_AUTHORITYRESOURCESTATUS = 4017605162, WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE_RESULT = 4069950077,
  WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA_RESULT = 4158059459, WIRE_TYPE_FOURIER_AURORA_MSG_JOINTCOMMAND = 4186617398, WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPCOMMAND = 4189478350, WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA = 4255332106,
  WIRE_TYPE_FOURIER_BRIDGE_MSG_ARGUMENTS = 4294830324
)
wros_official_constants <- list(
  CONST_FOURIER_FSMSTATE_PASSIVE = 0L, CONST_FOURIER_FSMSTATE_PD_STAND = 1L, CONST_FOURIER_FSMSTATE_WALK = 2L, CONST_FOURIER_FSMSTATE_RL_LOCOMOTION = 10L,
  CONST_FOURIER_UPPERBODYMODE_IDLE = 0L, CONST_FOURIER_UPPERBODYMODE_ACTUATED = 1L, CONST_FOURIER_HANDSIDE_LEFT = 0L, CONST_FOURIER_HANDSIDE_RIGHT = 1L,
  CONST_FOURIER_CONTROLMODE_TORQUE = 0L, CONST_FOURIER_CONTROLMODE_VELOCITY = 1L, CONST_FOURIER_CONTROLMODE_POSITION = 2L, CONST_FOURIER_CONTROLMODE_PD_IMPEDANCE = 3L,
  CONST_FOURIER_AURORASTATUS_OK = 0L
)
wros_official_records <- c(
  "fourier_aurora/msg/AuroraState", "fourier_aurora/msg/AuroraState_Result", "fourier_aurora/msg/AuthorityResourceStatus", "fourier_aurora/msg/BaseData",
  "fourier_aurora/msg/BaseData_Result", "fourier_aurora/msg/CartesianCommand", "fourier_aurora/msg/CartesianStateEntry", "fourier_aurora/msg/ConnectionOptions",
  "fourier_aurora/msg/ContactData", "fourier_aurora/msg/ContactData_Result", "fourier_aurora/msg/ControlGroupCommand", "fourier_aurora/msg/ControlGroupCommand_Result",
  "fourier_aurora/msg/ControlGroupState", "fourier_aurora/msg/ControlGroupStateEntry", "fourier_aurora/msg/ControlGroupState_Result", "fourier_aurora/msg/ControllerParam",
  "fourier_aurora/msg/EndpointMatchStatus", "fourier_aurora/msg/EndpointStatus", "fourier_aurora/msg/ErrorCodeEntry", "fourier_aurora/msg/ErrorCodes",
  "fourier_aurora/msg/ErrorCodes_Result", "fourier_aurora/msg/EstimatorData", "fourier_aurora/msg/EstimatorData_Result", "fourier_aurora/msg/GroupOverrideParam",
  "fourier_aurora/msg/JointCommand", "fourier_aurora/msg/LeaseOption", "fourier_aurora/msg/LeaseResult", "fourier_aurora/msg/MessageHeader",
  "fourier_aurora/msg/MotionCommand", "fourier_aurora/msg/MotionCommand_Result", "fourier_aurora/msg/MotionState", "fourier_aurora/msg/MotionState_Result",
  "fourier_aurora/msg/MotorConfigurationCommand", "fourier_aurora/msg/MotorConfigurationCommand_Result", "fourier_aurora/msg/MotorConfigurationGroupCommand", "fourier_aurora/msg/MotorConfigurationGroupState",
  "fourier_aurora/msg/MotorConfigurationState", "fourier_aurora/msg/MotorConfigurationState_Result", "fourier_aurora/msg/OperationResult", "fourier_aurora/msg/RobotInfo",
  "fourier_aurora/msg/StateInfo", "fourier_aurora/msg/SubControllerCommand", "fourier_aurora/msg/SubControllerCommand_Result", "fourier_bridge/msg/Arguments",
  "fourier_bridge/msg/Result"
)
wros_routes <- c(
  "/aurora_state", "/base_data_pub", "/contact_data_pub", "/dds/aurora_state",
  "/dds/base_data_pub", "/dds/contact_data_pub", "/fourier_aurora_client/AuroraClient/get_base_data", "/fourier_aurora_client/AuroraClient/get_cartesian_state",
  "/fourier_aurora_client/AuroraClient/get_contact_data", "/fourier_aurora_client/AuroraClient/get_fsm_state", "/fourier_aurora_client/AuroraClient/get_group_state", "/fourier_aurora_client/AuroraClient/close",
  "/fourier_aurora_client/AuroraClient/set_fsm_state", "/fourier_aurora_client/AuroraClient/set_joint_positions", "/fourier_aurora_client/AuroraClient/set_motor_cfg", "/fourier_aurora_client/AuroraClient/set_stand_pose"
)
wros_feedback_routes <- c(
  "/aurora_state", "/base_data_pub", "/contact_data_pub", "/dds/aurora_state",
  "/dds/base_data_pub", "/dds/contact_data_pub"
)
wros_command_routes <- c(
  "/fourier_aurora_client/AuroraClient/get_base_data", "/fourier_aurora_client/AuroraClient/get_cartesian_state", "/fourier_aurora_client/AuroraClient/get_contact_data", "/fourier_aurora_client/AuroraClient/get_fsm_state",
  "/fourier_aurora_client/AuroraClient/get_group_state", "/fourier_aurora_client/AuroraClient/close", "/fourier_aurora_client/AuroraClient/set_fsm_state", "/fourier_aurora_client/AuroraClient/set_joint_positions",
  "/fourier_aurora_client/AuroraClient/set_motor_cfg", "/fourier_aurora_client/AuroraClient/set_stand_pose"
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
  list(name = "timestamp", num = 0L, idx = 0L, off = 9L, w = 8L, big = TRUE, sample = c(6L, 0L, 0L, 0L, 1L, 0L, 0L, 0L)),
  list(name = "q", num = 2L, idx = 1L, off = 29L, w = 8L, big = TRUE, sample = c(0L, 0L, 0L, 0L, 0L, 0L, 192L, 191L)),
  list(name = "q_dot", num = 3L, idx = 1L, off = 45L, w = 8L, big = TRUE, sample = c(0L, 0L, 0L, 0L, 0L, 0L, 224L, 63L)),
  list(name = "lf_touch", num = 7L, idx = 0L, off = 133L, w = 8L, big = TRUE, sample = c(0L, 0L, 0L, 0L, 0L, 0L, 208L, 63L)),
  list(name = "rf_touch", num = 8L, idx = 0L, off = 141L, w = 8L, big = TRUE, sample = c(0L, 0L, 0L, 0L, 0L, 0L, 232L, 63L))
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
    v <- wros_project_bytes(data, n, 2L, f$num, f$idx, loc)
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
      if (!is.null(transport)) transport("fourier.version") else wros_default_version
    },
    profile = function() {
      if (!wros_has_profile) 0L
      else if (!is.null(transport)) transport("fourier.profile") else wros_default_profile_id
    },
    encode_wire = function(tid, payload, big = FALSE) {
      if (!is.null(transport)) transport("fourier.wire.encode", tid, big, memory_index, payload) else list(status = 0L, bytes = payload)
    },
    decode_wire = function(tid, wire, rmw = FALSE) {
      if (!is.null(transport)) transport("fourier.wire.decode", tid, rmw, memory_index, wire) else list(status = 0L, bytes = wire)
    },
    feedback_submit = function(req) {
      if (!is.null(transport)) transport("fourier.feedback.submit", capability, memory_index, req) else list(status = 0L, bytes = req)
    },
    feedback_take = function(req) {
      if (!is.null(transport)) transport("fourier.feedback.take", capability, memory_index, req) else list(status = 0L, bytes = integer(0))
    },
    command_submit = function(req) {
      if (!is.null(transport)) transport("fourier.command.submit", capability, memory_index, req) else list(status = 0L, bytes = req)
    },
    command_result = function(req) {
      if (!is.null(transport)) transport("fourier.command.result", capability, memory_index, req) else list(status = 0L, bytes = integer(0))
    },
    submit_command_seq = function(seq, payload) {
      env <- wros_encode_command_envelope(seq, payload)
      if (is.null(env)) return(list(status = 22L, bytes = integer(0)))
      if (!is.null(transport)) transport("fourier.command.submit", capability, memory_index, env) else list(status = 0L, bytes = env)
    },
    submit_feedback_seq = function(seq, payload) {
      env <- wros_encode_command_envelope(seq, payload)
      if (is.null(env)) return(list(status = 22L, bytes = integer(0)))
      if (!is.null(transport)) transport("fourier.feedback.submit", capability, memory_index, env) else list(status = 0L, bytes = env)
    },
    encode_observation_wire = function(rec, tid = 0L, big = FALSE) {
      raw <- wros_encode_observation(rec)
      if (is.null(raw)) return(list(status = 22L, bytes = integer(0)))
      if (!is.null(transport)) transport("fourier.wire.encode", tid, big, memory_index, raw) else list(status = 0L, bytes = raw)
    }
  )
}

wros_domain_dof <- 32L
wros_domain_control_hz <- 500L
wros_domain_enums <- list(
  FOURIER_FSM_PASSIVE = 0L, FOURIER_FSM_STAND_UP = 1L, FOURIER_FSM_WALK = 2L, FOURIER_FSM_RL_CONTROL = 10L, FOURIER_PD_LOW_LEVEL = 1L, FOURIER_HAND_LEFT = 0L, FOURIER_HAND_RIGHT = 1L, FOURIER_UPPER_ACTIVE = 1L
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
wros_fourier_fsm_state_cmd_sample <- function() list(fsm_state_code = 2L, upper_mode_code = 1L, vx_cmd_mm_s = 500L, vyaw_mrad_s = 0L, safety_stand_bit = 1L)
wros_fourier_fsm_state_cmd_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$fsm_state_code, 0L, 12L)) return(FALSE)
  if (!wros_is_int_in(r$upper_mode_code, 0L, 4L)) return(FALSE)
  if (!wros_is_int_in(r$vx_cmd_mm_s, -1500L, 2000L)) return(FALSE)
  if (!wros_is_int_in(r$vyaw_mrad_s, -1500L, 1500L)) return(FALSE)
  if (!wros_is_int_in(r$safety_stand_bit, 0L, 1L)) return(FALSE)
  TRUE
}
wros_fourier_fsm_state_cmd_encode <- function(r) {
  if (!wros_fourier_fsm_state_cmd_validate(r)) return(NULL)
  c(wros_write_i32_le(1464995073), wros_write_i32_le(r$fsm_state_code), wros_write_i32_le(r$upper_mode_code), wros_write_i32_le(r$vx_cmd_mm_s), wros_write_i32_le(r$vyaw_mrad_s), wros_write_i32_le(r$safety_stand_bit))
}
wros_fourier_fsm_state_cmd_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464995073L) return(NULL)
  r <- list(fsm_state_code = wros_read_i32_le(b, 5L), upper_mode_code = wros_read_i32_le(b, 9L), vx_cmd_mm_s = wros_read_i32_le(b, 13L), vyaw_mrad_s = wros_read_i32_le(b, 17L), safety_stand_bit = wros_read_i32_le(b, 21L))
  if (wros_fourier_fsm_state_cmd_validate(r)) r else NULL
}
FourierFsmStateCmd <- list(sample = wros_fourier_fsm_state_cmd_sample, validate = wros_fourier_fsm_state_cmd_validate, encode = wros_fourier_fsm_state_cmd_encode, decode = wros_fourier_fsm_state_cmd_decode)
wros_fourier_whole_body_pd_cmd_sample <- function() list(body_segment_code = 0L, joint_index = 5L, q_des_mrad = 250L, dq_des_mrad_s = 400L, kp_gain_milli = 120000L)
wros_fourier_whole_body_pd_cmd_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$body_segment_code, 0L, 4L)) return(FALSE)
  if (!wros_is_int_in(r$joint_index, 0L, 31L)) return(FALSE)
  if (!wros_is_int_in(r$q_des_mrad, -3142L, 3142L)) return(FALSE)
  if (!wros_is_int_in(r$dq_des_mrad_s, -8000L, 8000L)) return(FALSE)
  if (!wros_is_int_in(r$kp_gain_milli, 0L, 600000L)) return(FALSE)
  TRUE
}
wros_fourier_whole_body_pd_cmd_encode <- function(r) {
  if (!wros_fourier_whole_body_pd_cmd_validate(r)) return(NULL)
  c(wros_write_i32_le(1464995074), wros_write_i32_le(r$body_segment_code), wros_write_i32_le(r$joint_index), wros_write_i32_le(r$q_des_mrad), wros_write_i32_le(r$dq_des_mrad_s), wros_write_i32_le(r$kp_gain_milli))
}
wros_fourier_whole_body_pd_cmd_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464995074L) return(NULL)
  r <- list(body_segment_code = wros_read_i32_le(b, 5L), joint_index = wros_read_i32_le(b, 9L), q_des_mrad = wros_read_i32_le(b, 13L), dq_des_mrad_s = wros_read_i32_le(b, 17L), kp_gain_milli = wros_read_i32_le(b, 21L))
  if (wros_fourier_whole_body_pd_cmd_validate(r)) r else NULL
}
FourierWholeBodyPdCmd <- list(sample = wros_fourier_whole_body_pd_cmd_sample, validate = wros_fourier_whole_body_pd_cmd_validate, encode = wros_fourier_whole_body_pd_cmd_encode, decode = wros_fourier_whole_body_pd_cmd_decode)
wros_fourier_dex_hand_cmd_sample <- function() list(hand_side_code = 1L, finger_idx = 0L, angle_permille = 650L, force_cap_mn = 6000L, speed_permille = 500L)
wros_fourier_dex_hand_cmd_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$hand_side_code, 0L, 1L)) return(FALSE)
  if (!wros_is_int_in(r$finger_idx, 0L, 5L)) return(FALSE)
  if (!wros_is_int_in(r$angle_permille, 0L, 1000L)) return(FALSE)
  if (!wros_is_int_in(r$force_cap_mn, 200L, 20000L)) return(FALSE)
  if (!wros_is_int_in(r$speed_permille, 10L, 1000L)) return(FALSE)
  TRUE
}
wros_fourier_dex_hand_cmd_encode <- function(r) {
  if (!wros_fourier_dex_hand_cmd_validate(r)) return(NULL)
  c(wros_write_i32_le(1464995075), wros_write_i32_le(r$hand_side_code), wros_write_i32_le(r$finger_idx), wros_write_i32_le(r$angle_permille), wros_write_i32_le(r$force_cap_mn), wros_write_i32_le(r$speed_permille))
}
wros_fourier_dex_hand_cmd_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464995075L) return(NULL)
  r <- list(hand_side_code = wros_read_i32_le(b, 5L), finger_idx = wros_read_i32_le(b, 9L), angle_permille = wros_read_i32_le(b, 13L), force_cap_mn = wros_read_i32_le(b, 17L), speed_permille = wros_read_i32_le(b, 21L))
  if (wros_fourier_dex_hand_cmd_validate(r)) r else NULL
}
FourierDexHandCmd <- list(sample = wros_fourier_dex_hand_cmd_sample, validate = wros_fourier_dex_hand_cmd_validate, encode = wros_fourier_dex_hand_cmd_encode, decode = wros_fourier_dex_hand_cmd_decode)
wros_fourier_aurora_telemetry_sample <- function() list(fsm_state_code = 2L, base_vx_mm_s = 495L, joint_q_mrad = 248L, imu_pitch_mrad = 15L, batt_soc_pct = 91L)
wros_fourier_aurora_telemetry_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$fsm_state_code, 0L, 12L)) return(FALSE)
  if (!wros_is_int_in(r$base_vx_mm_s, -2000L, 2500L)) return(FALSE)
  if (!wros_is_int_in(r$joint_q_mrad, -3142L, 3142L)) return(FALSE)
  if (!wros_is_int_in(r$imu_pitch_mrad, -1570L, 1570L)) return(FALSE)
  if (!wros_is_int_in(r$batt_soc_pct, 0L, 100L)) return(FALSE)
  TRUE
}
wros_fourier_aurora_telemetry_encode <- function(r) {
  if (!wros_fourier_aurora_telemetry_validate(r)) return(NULL)
  c(wros_write_i32_le(1464995076), wros_write_i32_le(r$fsm_state_code), wros_write_i32_le(r$base_vx_mm_s), wros_write_i32_le(r$joint_q_mrad), wros_write_i32_le(r$imu_pitch_mrad), wros_write_i32_le(r$batt_soc_pct))
}
wros_fourier_aurora_telemetry_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464995076L) return(NULL)
  r <- list(fsm_state_code = wros_read_i32_le(b, 5L), base_vx_mm_s = wros_read_i32_le(b, 9L), joint_q_mrad = wros_read_i32_le(b, 13L), imu_pitch_mrad = wros_read_i32_le(b, 17L), batt_soc_pct = wros_read_i32_le(b, 21L))
  if (wros_fourier_aurora_telemetry_validate(r)) r else NULL
}
FourierAuroraTelemetry <- list(sample = wros_fourier_aurora_telemetry_sample, validate = wros_fourier_aurora_telemetry_validate, encode = wros_fourier_aurora_telemetry_encode, decode = wros_fourier_aurora_telemetry_decode)
wros_new_fourier_fsm_lifecycle_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$set_aurora_fsm_state <- function(cmd) {
    w <- wros_fourier_fsm_state_cmd_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_command_seq(cur, w)
  }
  out
}
FourierFsmLifecycleClient <- wros_new_fourier_fsm_lifecycle_client
wros_new_fourier_whole_body_pd_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$set_joint_pd_command <- function(cmd) {
    w <- wros_fourier_whole_body_pd_cmd_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_command_seq(cur, w)
  }
  out
}
FourierWholeBodyPdClient <- wros_new_fourier_whole_body_pd_client
wros_new_fourier_dex_hand_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$set_dex_hand_fingers <- function(cmd) {
    w <- wros_fourier_dex_hand_cmd_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_command_seq(cur, w)
  }
  out
}
FourierDexHandClient <- wros_new_fourier_dex_hand_client
wros_new_fourier_aurora_telemetry_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$decode_aurora_state <- function(cmd) {
    w <- wros_fourier_aurora_telemetry_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_feedback_seq(cur, w)
  }
  out
}
FourierAuroraTelemetryClient <- wros_new_fourier_aurora_telemetry_client
wros_mujoco_submit_bytes <- 288L
wros_mujoco_result_bytes <- 40L
wros_mujoco_status_out_of_range <- 13L
wros_mujoco_nq <- 30L
wros_mujoco_nv <- 29L
wros_mujoco_nu <- 23L
wros_mujoco_direct_steps <- 128L
wros_native_method_chunks <- c(
  ',AuroraClient::Init,AuroraClient::SetFsmState,AuroraClient::GetFsmState,AuroraClient::SetVelocityCommand,AuroraClient::SetJointPosition,AuroraClient::SetJointPd,AuroraClient::SetUpperBodyMode,AuroraClient::GetJointPosition,AuroraClient::GetJointVelocity,AuroraClient::GetJointEffort,AuroraClient::GetBaseRpy,AuroraClient::GetBaseOmega,AuroraClient::SetDexHand,AuroraClient::GetDexHandState,AuroraClient::Close,AuroraClient::GetBatteryState,'
)
wros_native_group_chunks <- c(
  ',fourier_aurora,lcm_wire,'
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
