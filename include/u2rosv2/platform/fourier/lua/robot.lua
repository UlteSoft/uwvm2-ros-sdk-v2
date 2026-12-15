-- Complete Lua 5.4 robot interface, ObservationRecord, DriverEnvelope, and RobotClient for fourier.
local obs = require("uwrosv2/platform/fourier/observation")
local M = {}
M.EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.fourier.v1"
M.DEFAULT_VERSION = 262401
M.DEFAULT_PROFILE_ID = 2370013281
M.HAS_PROFILE = true
M.HAS_RT = false
M.BIG_ENDIAN_CDR_FLAG = 1 << 32
M.RMW_BUFFER_FLAG = 1 << 33
M.PROFILE_COUNT = 107
M.WIRE_TYPE_COUNT = 45
M.OFFICIAL_RECORD_COUNT = 45
M.OFFICIAL_CONSTANT_COUNT = 13
M.ROUTE_COUNT = 7172
M.ROUTE_SAMPLE_COUNT = 16
M.FEEDBACK_ROUTE_COUNT = 229
M.COMMAND_ROUTE_COUNT = 6943
M.RT_OP_COUNT = 0
M.NATIVE_METHOD_COUNT = 16
M.OPERATIONS = {
    "fourier.version", "fourier.profile", "fourier.wire.decode", "fourier.wire.encode",
    "fourier.feedback.submit", "fourier.feedback.take", "fourier.command.submit", "fourier.command.result"
}
M.PROFILES = {
    PROFILE_AURORA_CLIENT_0_1_1 = 2892376631,
    PROFILE_AURORA_CLIENT_0_1_8 = 2741378060,
    PROFILE_AURORA_1_3_0 = 2011830247,
    PROFILE_AURORA_1_3_0_MAIN = 2376261751,
    PROFILE_AURORA_4_0_6 = 3978289731,
    PROFILE_AURORA_4_0_6_INTEGRATION = 4240708892,
    PROFILE_AURORA_4_1_0 = 2353235662,
    PROFILE_AURORA_4_1_1 = 2370013281,
    PROFILE_AURORA_4_1_1_PREMERGE = 3803469215,
    PROFILE_DEXHAND_0_2_2 = 2943553531,
    PROFILE_DEXHAND_0_2_4 = 3044219245,
    PROFILE_DHX_0_0_2 = 1420821209,
    PROFILE_DYNALINK_GR1_0_0_0 = 1436029982,
    PROFILE_DYNALINK_GR2_0_0_0 = 1218649427,
    PROFILE_DYNALINK_M4_0_0_0 = 1017925311,
    PROFILE_DYNALINK_N1_4_0_0 = 3786196247,
    PROFILE_FSA_CPP_2_0_0_2 = 1514622335,
    PROFILE_FSA_CPP_3_0_0_15 = 411255628,
    PROFILE_FSA_0_1_1 = 578879137,
    PROFILE_FSA_0_2_4 = 3668693491,
    PROFILE_FSA_0_2_6 = 3702248729,
    PROFILE_FSA_0_2_7 = 3685471110,
    PROFILE_FSA_0_2_8 = 3870024919,
    PROFILE_FSA_0_2_9 = 3853247300,
    PROFILE_FSA_0_3_1 = 4174293867,
    PROFILE_FSA_0_3_10 = 139968577,
    PROFILE_FSA_0_3_11 = 123190958,
    PROFILE_FSA_0_3_12 = 106413339,
    PROFILE_FSA_0_3_13 = 89635720,
    PROFILE_FSA_0_3_14 = 207079053,
    PROFILE_FSA_0_3_15 = 190301434,
    PROFILE_FSA_0_3_16 = 173523815,
    PROFILE_FSA_0_3_17 = 156746196,
    PROFILE_FSA_0_3_2 = 4191071486,
    PROFILE_FSA_0_3_3 = 4207849105,
    PROFILE_FSA_0_3_6 = 4258181962,
    PROFILE_FSA_0_3_7 = 4274959581,
    PROFILE_FSA_0_3_8 = 4023295296,
    PROFILE_FSA_0_3_9 = 4040072915,
    PROFILE_GRX_CLIENT_0_1_0 = 2637727115,
    PROFILE_GRX_CLIENT_0_1_1 = 2620949496,
    PROFILE_GRX_CLIENT_0_1_1_RC_3 = 3537502543,
    PROFILE_GRX_CLIENT_0_1_1_RC_6 = 3453614448,
    PROFILE_GRX_CLIENT_0_1_2 = 2671282353,
    PROFILE_GRX_CLIENT_0_1_3 = 2654504734,
    PROFILE_GRX_CLIENT_0_1_4 = 2704837591,
    PROFILE_GRX_CLIENT_0_1_5 = 2688059972,
    PROFILE_GRX_CLIENT_0_2_0_DEVEL = 2570195493,
    PROFILE_GRX_CLIENT_0_2_0_MAIN = 4250951320,
    PROFILE_GRX_CLIENT_0_2_0A1 = 2055065136,
    PROFILE_GRX_CLIENT_0_2_0A3 = 2088620374,
    PROFILE_GRX_CLIENT_0_2_0A4 = 2138953231,
    PROFILE_GRX_CLIENT_0_2_0A5 = 2122175612,
    PROFILE_GRX_CLIENT_0_2_0A6 = 2172508469,
    PROFILE_GRX_CLIENT_0_2_0A7 = 2155730850,
    PROFILE_GRX_CLIENT_0_2_0A8 = 2206063707,
    PROFILE_GRX_DDS_0_1_0B0 = 89502285,
    PROFILE_GRX_DDS_0_1_2B0 = 3666791687,
    PROFILE_GRX_DDS_0_1_3B0 = 3818782136,
    PROFILE_GRX_DDS_0_1_4B0 = 1216222561,
    PROFILE_GRX_DDS_0_1_5B0 = 3795812666,
    PROFILE_GRX_DDS_0_1_6B0 = 2645976731,
    PROFILE_GRX_DDS_0_1_7B0 = 660877708,
    PROFILE_GRX_DDS_0_1_8B0 = 2353285429,
    PROFILE_GRX_DDS_0_1_9B0 = 627565646,
    PROFILE_GRX_DDS_0_2_1A0 = 2549930728,
    PROFILE_GRX_DDS_0_2_2A0 = 1206630649,
    PROFILE_GRX_DDS_0_2_3A0 = 986543986,
    PROFILE_GRX_DDS_0_2_3B0 = 885731177,
    PROFILE_GRX_DDS_0_2_4A0 = 1643297115,
    PROFILE_GRX_DDS_0_2_4B0 = 3488290752,
    PROFILE_GRX_DDS_0_2_5_DEV1 = 3026990059,
    PROFILE_GRX_DDS_0_2_5B0 = 1178422479,
    PROFILE_GRX_DDS_0_2_6_DEV1 = 3331445604,
    PROFILE_GRX_DDS_0_2_6_DEV2 = 3381778461,
    PROFILE_GRX_DDS_0_2_6B0 = 2328258414,
    PROFILE_GRX_DDS_0_2_7A0 = 2007358942,
    PROFILE_GRX_DDS_0_2_7B0 = 1906546133,
    PROFILE_GRX_DDS_0_2_8_DEV1 = 962966290,
    PROFILE_GRX_DDS_0_2_8A0 = 2622535367,
    PROFILE_GRX_DDS_0_2_8B0 = 172561708,
    PROFILE_GRX_DEPLOY_0_0_0 = 1209231448,
    PROFILE_NOETIC_0_0_0 = 2478883527,
    PROFILE_NOETIC_0_0_0_FEATURE_STAND = 3090560993,
    PROFILE_ROCS_1_1_3 = 2261680913,
    PROFILE_ROCS_1_1_4 = 2278458532,
    PROFILE_ROCS_1_2_0 = 341653109,
    PROFILE_ROCS_1_2_1 = 324875490,
    PROFILE_ROCS_1_2_2 = 308097871,
    PROFILE_ROCS_1_2_3 = 291320252,
    PROFILE_ROCS_1_2_4 = 274542633,
    PROFILE_ROCS_1_2_6 = 240987395,
    PROFILE_ROCS_1_2_7 = 224209776,
    PROFILE_ROCS_1_2_8 = 475874061,
    PROFILE_ROCS_1_3_0 = 2910900622,
    PROFILE_ROCS_1_3_1 = 2927678241,
    PROFILE_ROCS_1_3_10 = 3318498243,
    PROFILE_ROCS_1_3_11 = 3301720624,
    PROFILE_ROCS_1_3_2 = 2877345384,
    PROFILE_ROCS_1_3_3 = 2894123003,
    PROFILE_ROCS_1_3_4 = 2978011098,
    PROFILE_ROCS_1_3_5 = 2994788717,
    PROFILE_ROCS_1_3_6 = 2944455860,
    PROFILE_ROCS_1_3_7 = 2961233479,
    PROFILE_ROCS_1_3_8 = 2776679670,
    PROFILE_ROCS_1_3_9 = 2793457289,
    PROFILE_WEBOTS_0_0_1 = 2437704512,
}
M.WIRE_TYPES = {
    WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE_RESULT = 55612778,
    WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND = 266683178,
    WIRE_TYPE_FOURIER_AURORA_MSG_LEASERESULT = 291363906,
    WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES_RESULT = 330320585,
    WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODEENTRY = 365132990,
    WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND_RESULT = 439292324,
    WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTMATCHSTATUS = 533032029,
    WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND_RESULT = 576723152,
    WIRE_TYPE_FOURIER_AURORA_MSG_MESSAGEHEADER = 769455799,
    WIRE_TYPE_FOURIER_BRIDGE_MSG_RESULT = 869664793,
    WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE_RESULT = 995209720,
    WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA = 1180376929,
    WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES = 1188020143,
    WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANSTATEENTRY = 1201726192,
    WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA = 1260248895,
    WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE = 1520577427,
    WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND = 1602578552,
    WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE = 1616528380,
    WIRE_TYPE_FOURIER_AURORA_MSG_ROBOTINFO = 1764886989,
    WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLLERPARAM = 1799113704,
    WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA_RESULT = 1983510070,
    WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATEENTRY = 2112844464,
    WIRE_TYPE_FOURIER_AURORA_MSG_STATEINFO = 2245434116,
    WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE = 2283311854,
    WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPSTATE = 2375212114,
    WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANCOMMAND = 2486149816,
    WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE = 2565791024,
    WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND_RESULT = 2728161305,
    WIRE_TYPE_FOURIER_AURORA_MSG_OPERATIONRESULT = 2734410941,
    WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND = 2788916863,
    WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE_RESULT = 2954359500,
    WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND = 3088926404,
    WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA_RESULT = 3236017369,
    WIRE_TYPE_FOURIER_AURORA_MSG_GROUPOVERRIDEPARAM = 3236428031,
    WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTSTATUS = 3326552388,
    WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND_RESULT = 3355762774,
    WIRE_TYPE_FOURIER_AURORA_MSG_CONNECTIONOPTIONS = 3577675531,
    WIRE_TYPE_FOURIER_AURORA_MSG_LEASEOPTION = 3627151910,
    WIRE_TYPE_FOURIER_AURORA_MSG_AUTHORITYRESOURCESTATUS = 4017605162,
    WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE_RESULT = 4069950077,
    WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA_RESULT = 4158059459,
    WIRE_TYPE_FOURIER_AURORA_MSG_JOINTCOMMAND = 4186617398,
    WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPCOMMAND = 4189478350,
    WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA = 4255332106,
    WIRE_TYPE_FOURIER_BRIDGE_MSG_ARGUMENTS = 4294830324,
}
M.OFFICIAL_CONSTANTS = {
    CONST_FOURIER_FSMSTATE_PASSIVE = 0,
    CONST_FOURIER_FSMSTATE_PD_STAND = 1,
    CONST_FOURIER_FSMSTATE_WALK = 2,
    CONST_FOURIER_FSMSTATE_RL_LOCOMOTION = 10,
    CONST_FOURIER_UPPERBODYMODE_IDLE = 0,
    CONST_FOURIER_UPPERBODYMODE_ACTUATED = 1,
    CONST_FOURIER_HANDSIDE_LEFT = 0,
    CONST_FOURIER_HANDSIDE_RIGHT = 1,
    CONST_FOURIER_CONTROLMODE_TORQUE = 0,
    CONST_FOURIER_CONTROLMODE_VELOCITY = 1,
    CONST_FOURIER_CONTROLMODE_POSITION = 2,
    CONST_FOURIER_CONTROLMODE_PD_IMPEDANCE = 3,
    CONST_FOURIER_AURORASTATUS_OK = 0,
}
M.OFFICIAL_RECORDS = {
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
}
M.ROUTES = {
    "/aurora_state", "/base_data_pub", "/contact_data_pub", "/dds/aurora_state",
    "/dds/base_data_pub", "/dds/contact_data_pub", "/fourier_aurora_client/AuroraClient/get_base_data", "/fourier_aurora_client/AuroraClient/get_cartesian_state",
    "/fourier_aurora_client/AuroraClient/get_contact_data", "/fourier_aurora_client/AuroraClient/get_fsm_state", "/fourier_aurora_client/AuroraClient/get_group_state", "/fourier_aurora_client/AuroraClient/close",
    "/fourier_aurora_client/AuroraClient/set_fsm_state", "/fourier_aurora_client/AuroraClient/set_joint_positions", "/fourier_aurora_client/AuroraClient/set_motor_cfg", "/fourier_aurora_client/AuroraClient/set_stand_pose"
}
M.RT_OPERATIONS = {
}
local REC_SET = {}; for _, v in ipairs(M.OFFICIAL_RECORDS) do REC_SET[v] = true end
local RTE_SET = {}; for _, v in ipairs(M.ROUTES) do RTE_SET[v] = true end
local ROUTE_ROLES = {
    ["/aurora_state"] = 'feedback',
    ["/base_data_pub"] = 'feedback',
    ["/contact_data_pub"] = 'feedback',
    ["/dds/aurora_state"] = 'feedback',
    ["/dds/base_data_pub"] = 'feedback',
    ["/dds/contact_data_pub"] = 'feedback',
    ["/fourier_aurora_client/AuroraClient/get_base_data"] = 'command',
    ["/fourier_aurora_client/AuroraClient/get_cartesian_state"] = 'command',
    ["/fourier_aurora_client/AuroraClient/get_contact_data"] = 'command',
    ["/fourier_aurora_client/AuroraClient/get_fsm_state"] = 'command',
    ["/fourier_aurora_client/AuroraClient/get_group_state"] = 'command',
    ["/fourier_aurora_client/AuroraClient/close"] = 'command',
    ["/fourier_aurora_client/AuroraClient/set_fsm_state"] = 'command',
    ["/fourier_aurora_client/AuroraClient/set_joint_positions"] = 'command',
    ["/fourier_aurora_client/AuroraClient/set_motor_cfg"] = 'command',
    ["/fourier_aurora_client/AuroraClient/set_stand_pose"] = 'command',
}
local function _is_fin_int(v) return type(v) == 'number' and v == v and v ~= math.huge and v ~= -math.huge and math.floor(v) == v end
local function _is_u64_val(v) return _is_fin_int(v) and v >= 0 and ((math.type and math.type(v) == 'integer') or v <= 9007199254740991) end
local function _is_byte_tbl(t, n) if type(t) ~= 'table' or #t < n then return false end for i = 1, n do local x = t[i]; if not _is_fin_int(x) or x < 0 or x > 255 then return false end end return true end
function M.has_official_record(name) return type(name) == 'string' and REC_SET[name] == true end
function M.has_route(endpoint) return type(endpoint) == 'string' and RTE_SET[endpoint] == true end
function M.route_role(endpoint) if type(endpoint) ~= 'string' then return nil end return ROUTE_ROLES[endpoint] end
function M.rt_op_name(type_id) if not _is_fin_int(type_id) then return nil end return M.RT_OPERATIONS[type_id] end
function M.agp_page_count(total_len, page_cap)
    if not _is_u64_val(total_len) or total_len <= 0 or not _is_fin_int(page_cap) or page_cap <= 0 or page_cap > 4294967295 then return 0 end
    local tl, pc = math.tointeger and math.tointeger(total_len), math.tointeger and math.tointeger(page_cap)
    if tl and pc then return ((tl - 1) // pc) + 1 end
    return math.floor((total_len - 1) / page_cap) + 1
end
function M.agp_encode_page(flags, total_len, page_offset, payload)
    if not _is_fin_int(flags) or flags < 0 or flags > 4294967295 then return nil end
    if not _is_u64_val(total_len) or not _is_fin_int(page_offset) or page_offset < 0 or page_offset > 4294967295 then return nil end
    if payload ~= nil and not _is_byte_tbl(payload, #payload) then return nil end
    local pay = payload or {}
    local plen = #pay
    if plen > 4294967295 or page_offset + plen > total_len then return nil end
    local out = {0x41, 0x47, 0x50, 0x01}
    local f = flags; for i = 1, 4 do local b = f % 256; out[4 + i] = b; f = math.floor((f - b) / 256) end
    local tl = total_len; for i = 1, 8 do local b = tl % 256; out[8 + i] = b; tl = math.floor((tl - b) / 256) end
    local o = page_offset; for i = 1, 4 do local b = o % 256; out[16 + i] = b; o = math.floor((o - b) / 256) end
    local pl = plen; for i = 1, 4 do local b = pl % 256; out[20 + i] = b; pl = math.floor((pl - b) / 256) end
    for i = 1, plen do out[24 + i] = pay[i] end
    return out
end
function M.agp_decode_page(frame)
    if not _is_byte_tbl(frame, 24) or not _is_byte_tbl(frame, #frame) or frame[1] ~= 0x41 or frame[2] ~= 0x47 or frame[3] ~= 0x50 or frame[4] ~= 0x01 then return nil end
    local function u32(base)
        local s, m = 0, 1
        for i = 0, 3 do s = s + frame[base + i] * m; m = m * 256 end
        return s
    end
    local fl, off, pl = u32(5), u32(17), u32(21)
    local tl, m = 0, 1
    for i = 0, 7 do tl = tl + frame[9 + i] * m; m = m * 256 end
    if (24 + pl) ~= #frame or (off + pl) > tl then return nil end
    local pay = {}
    for i = 25, #frame do pay[i - 24] = frame[i] end
    return { flags = fl, total_len = tl, page_offset = off, page_len = pl, payload = pay }
end
M.SAMPLE_FRAME = { 74, 190, 197, 47, 23, 237, 209, 31, 0, 0, 0, 1, 0, 0, 0, 6, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 191, 192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 208, 0, 0, 0, 0, 0, 0, 63, 232, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 }

local function copy_array(arr)
    local t = {}
    for i = 1, #arr do t[i] = arr[i] end
    return t
end

local RECORD_FIELDS = {
    { name = "timestamp", num = 0, idx = 0, off = 9, w = 8, big = true, sample = { 6, 0, 0, 0, 1, 0, 0, 0 } },
    { name = "q", num = 2, idx = 1, off = 29, w = 8, big = true, sample = { 0, 0, 0, 0, 0, 0, 192, 191 } },
    { name = "q_dot", num = 3, idx = 1, off = 45, w = 8, big = true, sample = { 0, 0, 0, 0, 0, 0, 224, 63 } },
    { name = "lf_touch", num = 7, idx = 0, off = 133, w = 8, big = true, sample = { 0, 0, 0, 0, 0, 0, 208, 63 } },
    { name = "rf_touch", num = 8, idx = 0, off = 141, w = 8, big = true, sample = { 0, 0, 0, 0, 0, 0, 232, 63 } },
}

function M.sample_observation()
    local rec = {}
    for _, f in ipairs(RECORD_FIELDS) do
        rec[f.name] = copy_array(f.sample)
    end
    return rec
end

function M.decode_observation(data)
    if type(data) ~= 'table' then return nil end
    local rec = { _wire = copy_array(data), _positions = {} }
    for _, f in ipairs(RECORD_FIELDS) do
        local loc = {}
        local b = obs.project_bytes(data, #data, 2, f.num, f.idx, loc)
        if not b then return nil end
        rec[f.name] = b
        rec._positions[f.name] = loc
    end
    return rec
end

function M.encode_observation(rec)
    if type(rec) ~= 'table' then return nil end
    local out = copy_array(rec._wire or M.SAMPLE_FRAME)
    for _, f in ipairs(RECORD_FIELDS) do
        local val = rec[f.name]
        local loc = rec._positions and rec._positions[f.name] or f
        if type(val) ~= 'table' or #val ~= f.w then return nil end
        for k = 1, f.w do
            local src_idx = loc.big and (f.w - k + 1) or k
            out[loc.off + k - 1] = val[src_idx] & 0xff
        end
    end
    return out
end

function M.encode_command_envelope(seq, payload)
    if not _is_u64_val(seq) then return nil end
    if payload ~= nil and not _is_byte_tbl(payload, #payload) then return nil end
    local out = {}
    local s = seq
    for i = 1, 8 do
        local b = s % 256
        out[i] = b
        s = math.floor((s - b) / 256)
    end
    if payload then
        for i = 1, #payload do out[8 + i] = payload[i] end
    end
    return out
end

function M.decode_feedback_envelope(frame)
    if not _is_byte_tbl(frame, 8) or not _is_byte_tbl(frame, #frame) then return nil, nil end
    local seq, p = 0, 1
    for i = 1, 8 do
        seq = seq + frame[i] * p
        p = p * 256
    end
    local payload = {}
    for i = 9, #frame do payload[i - 8] = frame[i] end
    return seq, payload
end

function M.new_client(memory_index, capability, transport)
    local self = {
        memory_index = memory_index or 0,
        capability = capability or 0,
        transport = transport,
    }
    function self:version()
        if self.transport then return self.transport("fourier.version") end
        return M.DEFAULT_VERSION
    end
    function self:profile()
        if not M.HAS_PROFILE then return 0 end
        if self.transport then return self.transport("fourier.profile") end
        return M.DEFAULT_PROFILE_ID
    end
    function self:encode_wire(type_id, payload, big_endian)
        if self.transport then
            local sel = type_id | (big_endian and M.BIG_ENDIAN_CDR_FLAG or 0)
            return self.transport("fourier.wire.encode", sel, self.memory_index, payload)
        end
        return 0, copy_array(payload)
    end
    function self:decode_wire(type_id, wire, rmw_buffer)
        if self.transport then
            local sel = type_id | (rmw_buffer and M.RMW_BUFFER_FLAG or 0)
            return self.transport("fourier.wire.decode", sel, self.memory_index, wire)
        end
        return 0, copy_array(wire)
    end
    function self:feedback_submit(req)
        if self.transport then return self.transport("fourier.feedback.submit", self.capability, self.memory_index, req) end
        return 0, copy_array(req)
    end
    function self:feedback_take(req)
        if self.transport then return self.transport("fourier.feedback.take", self.capability, self.memory_index, req) end
        return 0, {}
    end
    function self:command_submit(req)
        if self.transport then return self.transport("fourier.command.submit", self.capability, self.memory_index, req) end
        return 0, copy_array(req)
    end
    function self:command_result(req)
        if self.transport then return self.transport("fourier.command.result", self.capability, self.memory_index, req) end
        return 0, {}
    end
    function self:submit_command_seq(seq, payload)
        local env = M.encode_command_envelope(seq, payload)
        if not env then return 22, {} end
        return self:command_submit(env)
    end
    function self:submit_feedback_seq(seq, payload)
        local env = M.encode_command_envelope(seq, payload)
        if not env then return 22, {} end
        return self:feedback_submit(env)
    end
    function self:encode_observation_wire(rec, type_id, big_endian)
        local raw = M.encode_observation(rec)
        if not raw then return 22, {} end
        return self:encode_wire(type_id or 0, raw, big_endian)
    end
    function self:decode_observation(data) return M.decode_observation(data) end
    function self:encode_observation(rec) return M.encode_observation(rec) end
    return self
end

M.DOMAIN_DOF = 32
M.DOMAIN_CONTROL_HZ = 500
M.DOMAIN_ENUMS = {
    FOURIER_FSM_PASSIVE = 0,
    FOURIER_FSM_STAND_UP = 1,
    FOURIER_FSM_WALK = 2,
    FOURIER_FSM_RL_CONTROL = 10,
    FOURIER_PD_LOW_LEVEL = 1,
    FOURIER_HAND_LEFT = 0,
    FOURIER_HAND_RIGHT = 1,
    FOURIER_UPPER_ACTIVE = 1,
}
local function read_i32_le(b, off)
    local u = (b[off] or 0) + ((b[off + 1] or 0) * 256) + ((b[off + 2] or 0) * 65536) + ((b[off + 3] or 0) * 16777216)
    if u >= 2147483648 then return u - 4294967296 end
    return u
end
local function push_i32_le(out, v)
    local u = v < 0 and (v + 4294967296) or v
    for i = 0, 3 do out[#out + 1] = math.floor(u / (256 ^ i)) % 256 end
end
local function is_finite_int(v)
    return type(v) == 'number' and v == v and v ~= math.huge and v ~= -math.huge and math.floor(v) == v
end
local function is_int_in(v, lo, hi)
    return is_finite_int(v) and v >= lo and v <= hi
end
local function is_u64_num(v)
    return is_finite_int(v) and v >= 0 and ((math.type and math.type(v) == 'integer') or v <= 9007199254740991)
end
local function is_bytes_min(b, n)
    if type(b) ~= 'table' or #b < n then return false end
    for i = 1, n do if not is_int_in(b[i], 0, 255) then return false end end
    return true
end
local function is_bytes24(b)
    return type(b) == 'table' and #b == 24 and is_bytes_min(b, 24)
end
function M.fourier_fsm_state_cmd_sample()
    return { fsm_state_code = 2, upper_mode_code = 1, vx_cmd_mm_s = 500, vyaw_mrad_s = 0, safety_stand_bit = 1 }
end
function M.fourier_fsm_state_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.fsm_state_code, 0, 12) then return false end
    if not is_int_in(r.upper_mode_code, 0, 4) then return false end
    if not is_int_in(r.vx_cmd_mm_s, -1500, 2000) then return false end
    if not is_int_in(r.vyaw_mrad_s, -1500, 1500) then return false end
    if not is_int_in(r.safety_stand_bit, 0, 1) then return false end
    return true
end
function M.fourier_fsm_state_cmd_encode(r)
    if not M.fourier_fsm_state_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464995073)
    push_i32_le(out, r.fsm_state_code)
    push_i32_le(out, r.upper_mode_code)
    push_i32_le(out, r.vx_cmd_mm_s)
    push_i32_le(out, r.vyaw_mrad_s)
    push_i32_le(out, r.safety_stand_bit)
    return out
end
function M.fourier_fsm_state_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464995073 then return nil end
    local r = { fsm_state_code = read_i32_le(b, 5), upper_mode_code = read_i32_le(b, 9), vx_cmd_mm_s = read_i32_le(b, 13), vyaw_mrad_s = read_i32_le(b, 17), safety_stand_bit = read_i32_le(b, 21) }
    if M.fourier_fsm_state_cmd_validate(r) then return r end
    return nil
end
M.FourierFsmStateCmd = { sample = M.fourier_fsm_state_cmd_sample, validate = M.fourier_fsm_state_cmd_validate, encode = M.fourier_fsm_state_cmd_encode, decode = M.fourier_fsm_state_cmd_decode }
function M.fourier_whole_body_pd_cmd_sample()
    return { body_segment_code = 0, joint_index = 5, q_des_mrad = 250, dq_des_mrad_s = 400, kp_gain_milli = 120000 }
end
function M.fourier_whole_body_pd_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.body_segment_code, 0, 4) then return false end
    if not is_int_in(r.joint_index, 0, 31) then return false end
    if not is_int_in(r.q_des_mrad, -3142, 3142) then return false end
    if not is_int_in(r.dq_des_mrad_s, -8000, 8000) then return false end
    if not is_int_in(r.kp_gain_milli, 0, 600000) then return false end
    return true
end
function M.fourier_whole_body_pd_cmd_encode(r)
    if not M.fourier_whole_body_pd_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464995074)
    push_i32_le(out, r.body_segment_code)
    push_i32_le(out, r.joint_index)
    push_i32_le(out, r.q_des_mrad)
    push_i32_le(out, r.dq_des_mrad_s)
    push_i32_le(out, r.kp_gain_milli)
    return out
end
function M.fourier_whole_body_pd_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464995074 then return nil end
    local r = { body_segment_code = read_i32_le(b, 5), joint_index = read_i32_le(b, 9), q_des_mrad = read_i32_le(b, 13), dq_des_mrad_s = read_i32_le(b, 17), kp_gain_milli = read_i32_le(b, 21) }
    if M.fourier_whole_body_pd_cmd_validate(r) then return r end
    return nil
end
M.FourierWholeBodyPdCmd = { sample = M.fourier_whole_body_pd_cmd_sample, validate = M.fourier_whole_body_pd_cmd_validate, encode = M.fourier_whole_body_pd_cmd_encode, decode = M.fourier_whole_body_pd_cmd_decode }
function M.fourier_dex_hand_cmd_sample()
    return { hand_side_code = 1, finger_idx = 0, angle_permille = 650, force_cap_mn = 6000, speed_permille = 500 }
end
function M.fourier_dex_hand_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.hand_side_code, 0, 1) then return false end
    if not is_int_in(r.finger_idx, 0, 5) then return false end
    if not is_int_in(r.angle_permille, 0, 1000) then return false end
    if not is_int_in(r.force_cap_mn, 200, 20000) then return false end
    if not is_int_in(r.speed_permille, 10, 1000) then return false end
    return true
end
function M.fourier_dex_hand_cmd_encode(r)
    if not M.fourier_dex_hand_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464995075)
    push_i32_le(out, r.hand_side_code)
    push_i32_le(out, r.finger_idx)
    push_i32_le(out, r.angle_permille)
    push_i32_le(out, r.force_cap_mn)
    push_i32_le(out, r.speed_permille)
    return out
end
function M.fourier_dex_hand_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464995075 then return nil end
    local r = { hand_side_code = read_i32_le(b, 5), finger_idx = read_i32_le(b, 9), angle_permille = read_i32_le(b, 13), force_cap_mn = read_i32_le(b, 17), speed_permille = read_i32_le(b, 21) }
    if M.fourier_dex_hand_cmd_validate(r) then return r end
    return nil
end
M.FourierDexHandCmd = { sample = M.fourier_dex_hand_cmd_sample, validate = M.fourier_dex_hand_cmd_validate, encode = M.fourier_dex_hand_cmd_encode, decode = M.fourier_dex_hand_cmd_decode }
function M.fourier_aurora_telemetry_sample()
    return { fsm_state_code = 2, base_vx_mm_s = 495, joint_q_mrad = 248, imu_pitch_mrad = 15, batt_soc_pct = 91 }
end
function M.fourier_aurora_telemetry_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.fsm_state_code, 0, 12) then return false end
    if not is_int_in(r.base_vx_mm_s, -2000, 2500) then return false end
    if not is_int_in(r.joint_q_mrad, -3142, 3142) then return false end
    if not is_int_in(r.imu_pitch_mrad, -1570, 1570) then return false end
    if not is_int_in(r.batt_soc_pct, 0, 100) then return false end
    return true
end
function M.fourier_aurora_telemetry_encode(r)
    if not M.fourier_aurora_telemetry_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464995076)
    push_i32_le(out, r.fsm_state_code)
    push_i32_le(out, r.base_vx_mm_s)
    push_i32_le(out, r.joint_q_mrad)
    push_i32_le(out, r.imu_pitch_mrad)
    push_i32_le(out, r.batt_soc_pct)
    return out
end
function M.fourier_aurora_telemetry_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464995076 then return nil end
    local r = { fsm_state_code = read_i32_le(b, 5), base_vx_mm_s = read_i32_le(b, 9), joint_q_mrad = read_i32_le(b, 13), imu_pitch_mrad = read_i32_le(b, 17), batt_soc_pct = read_i32_le(b, 21) }
    if M.fourier_aurora_telemetry_validate(r) then return r end
    return nil
end
M.FourierAuroraTelemetry = { sample = M.fourier_aurora_telemetry_sample, validate = M.fourier_aurora_telemetry_validate, encode = M.fourier_aurora_telemetry_encode, decode = M.fourier_aurora_telemetry_decode }
function M.new_fourier_fsm_lifecycle_client(client)
    local s = { client = client, next_seq = 1 }
    function s:set_aurora_fsm_state(cmd)
        local wire = M.fourier_fsm_state_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.FourierFsmLifecycleClient = M.new_fourier_fsm_lifecycle_client
function M.new_fourier_whole_body_pd_client(client)
    local s = { client = client, next_seq = 1 }
    function s:set_joint_pd_command(cmd)
        local wire = M.fourier_whole_body_pd_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.FourierWholeBodyPdClient = M.new_fourier_whole_body_pd_client
function M.new_fourier_dex_hand_client(client)
    local s = { client = client, next_seq = 1 }
    function s:set_dex_hand_fingers(cmd)
        local wire = M.fourier_dex_hand_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.FourierDexHandClient = M.new_fourier_dex_hand_client
function M.new_fourier_aurora_telemetry_client(client)
    local s = { client = client, next_seq = 1 }
    function s:decode_aurora_state(cmd)
        local wire = M.fourier_aurora_telemetry_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_feedback_seq(seq, wire)
    end
    return s
end
M.FourierAuroraTelemetryClient = M.new_fourier_aurora_telemetry_client
M.MUJOCO_SUBMIT_BYTES = 288
M.MUJOCO_RESULT_BYTES = 40
M.MUJOCO_STATUS_OUT_OF_RANGE = 13
M.MUJOCO_NQ = 30
M.MUJOCO_NV = 29
M.MUJOCO_NU = 23
M.MUJOCO_DIRECT_STEPS = 128
local _NATIVE_METHOD_CHUNKS = {
    ',AuroraClient::Init,AuroraClient::SetFsmState,AuroraClient::GetFsmState,AuroraClient::SetVelocityCommand,AuroraClient::SetJointPosition,AuroraClient::SetJointPd,AuroraClient::SetUpperBodyMode,AuroraClient::GetJointPosition,AuroraClient::GetJointVelocity,AuroraClient::GetJointEffort,AuroraClient::GetBaseRpy,AuroraClient::GetBaseOmega,AuroraClient::SetDexHand,AuroraClient::GetDexHandState,AuroraClient::Close,AuroraClient::GetBatteryState,',
}
local _NATIVE_GROUP_CHUNKS = {
    ',fourier_aurora,lcm_wire,',
}
function M.has_native_method(name)
    if type(name) ~= 'string' or #name == 0 or string.find(name, ',', 1, true) ~= nil then return false end
    local needle = ',' .. name .. ','
    for i = 1, #_NATIVE_METHOD_CHUNKS do
        if string.find(_NATIVE_METHOD_CHUNKS[i], needle, 1, true) ~= nil then return true end
    end
    return false
end
function M.has_native_group(name)
    if type(name) ~= 'string' or #name == 0 or string.find(name, ',', 1, true) ~= nil then return false end
    local needle = ',' .. name .. ','
    for i = 1, #_NATIVE_GROUP_CHUNKS do
        if string.find(_NATIVE_GROUP_CHUNKS[i], needle, 1, true) ~= nil then return true end
    end
    return false
end
local _MUJOCO_SUBMIT_TEMPLATE_288 = {
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    8, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    1, 0, 0, 0, 0, 0, 0, 0, 19, 0, 0, 0, 0, 0, 0, 0,
    115, 105, 109, 117, 108, 97, 116, 105, 111, 110, 46, 112, 111, 115, 105, 116,
    105, 111, 110, 32, 0, 0, 0, 0, 0, 0, 0, 36, 174, 149, 136, 66,
    81, 32, 232, 249, 128, 106, 124, 177, 103, 119, 153, 177, 76, 231, 217, 21,
    232, 47, 195, 59, 126, 246, 177, 105, 126, 188, 196, 25, 0, 0, 0, 0,
    0, 0, 0, 115, 105, 109, 117, 108, 97, 116, 105, 111, 110, 46, 114, 97,
    100, 105, 97, 110, 46, 108, 111, 103, 105, 99, 97, 108, 32, 0, 0, 0,
    0, 0, 0, 0, 221, 100, 142, 193, 224, 11, 176, 172, 99, 68, 14, 33,
    34, 201, 227, 220, 155, 233, 230, 53, 255, 59, 178, 247, 124, 138, 69, 58,
    32, 4, 170, 36, 16, 0, 0, 0, 0, 0, 0, 0, 115, 105, 109, 117,
    108, 97, 116, 105, 111, 110, 46, 106, 111, 105, 110, 116, 4, 0, 0, 0,
    0, 0, 0, 0, 108, 101, 54, 52, 8, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
}
local function wros_write_u64_le_1(out, off1, v)
    local cur = v
    for i = 0, 7 do
        local b = cur % 256
        out[off1 + i] = b
        cur = math.floor((cur - b) / 256)
    end
end
local function wros_read_u64_le_1(b, off1)
    local r = 0
    local p = 1
    for i = 0, 7 do
        r = r + (b[off1 + i] or 0) * p
        p = p * 256
    end
    return r
end
local function wros_mrad_f64_le_bytes(angle_mrad)
    if angle_mrad == 0 then return {0, 0, 0, 0, 0, 0, 0, 0} end
    local sign = angle_mrad < 0 and 1 or 0
    local n = angle_mrad < 0 and -angle_mrad or angle_mrad
    local d = 1000
    local e = 0
    while n >= d * 2 do d = d * 2; e = e + 1 end
    while n < d do n = n * 2; e = e - 1 end
    n = n - d
    local hi20 = 0
    for _i = 1, 20 do n = n * 2; hi20 = hi20 * 2; if n >= d then hi20 = hi20 + 1; n = n - d end end
    local mid16 = 0
    for _i = 1, 16 do n = n * 2; mid16 = mid16 * 2; if n >= d then mid16 = mid16 + 1; n = n - d end end
    local lo16 = 0
    for _i = 1, 16 do n = n * 2; lo16 = lo16 * 2; if n >= d then lo16 = lo16 + 1; n = n - d end end
    if n * 2 > d or (n * 2 == d and (lo16 % 2) == 1) then
        lo16 = lo16 + 1
        if lo16 == 65536 then
            lo16 = 0; mid16 = mid16 + 1
            if mid16 == 65536 then mid16 = 0; hi20 = hi20 + 1; if hi20 == 1048576 then hi20 = 0; e = e + 1 end end
        end
    end
    local hi20_hi4 = math.floor(hi20 / 65536)
    local b45 = hi20 % 65536
    local b67 = (sign * 2048 + (e + 1023)) * 16 + hi20_hi4
    return { lo16 % 256, math.floor(lo16 / 256) % 256, mid16 % 256, math.floor(mid16 / 256) % 256, b45 % 256, math.floor(b45 / 256) % 256, b67 % 256, math.floor(b67 / 256) % 256 }
end
function M.mujoco_admit_target_mrad(angle_mrad)
    return is_int_in(angle_mrad, -1000, 1000)
end
function M.mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s)
    if not (is_finite_int(target_mrad) and is_finite_int(qpos_mrad) and is_finite_int(qvel_mrad_s)) then return nil end
    local num = 2000 * (target_mrad - qpos_mrad) - 100 * qvel_mrad_s
    local mag = math.floor((num < 0 and -num or num) / 1000)
    local q = num < 0 and (mag == 0 and 0 or -mag) or mag
    if q > 1000 then return 1000 end
    if q < -1000 then return -1000 end
    return q
end
function M.mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad)
    if not (is_u64_num(seq) and is_u64_num(deadline_ns) and M.mujoco_admit_target_mrad(angle_mrad)) then return nil end
    local out = {}
    for i = 1, 288 do out[i] = _MUJOCO_SUBMIT_TEMPLATE_288[i] end
    wros_write_u64_le_1(out, 1, seq)
    wros_write_u64_le_1(out, 9, deadline_ns)
    wros_write_u64_le_1(out, 33, seq)
    local fb = wros_mrad_f64_le_bytes(angle_mrad)
    for i = 1, 8 do out[256 + i] = fb[i] end
    wros_write_u64_le_1(out, 281, deadline_ns)
    return out
end
function M.mujoco_decode_driver_result(frame)
    if not is_bytes_min(frame, 24) then return nil end
    return { remote_status = wros_read_u64_le_1(frame, 1), body_len = wros_read_u64_le_1(frame, 9), echoed_seq = wros_read_u64_le_1(frame, 17) }
end

return M
