//! Complete fourier Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.

pub const extension_module = "uwvm_ros_v2.platform_extension.fourier.v1";
pub const default_version: u32 = 262401;
pub const default_profile_id: u32 = 2370013281;
pub const has_profile: bool = true;
pub const has_rt: bool = false;
pub const big_endian_cdr_flag: u64 = 1 << 32;
pub const rmw_buffer_flag: u64 = 1 << 33;
pub const wire_type_count: usize = 45;
pub const profile_count: usize = 107;
pub const official_record_count: usize = 45;
pub const official_constant_count: usize = 13;
pub const route_count: usize = 7172;
pub const route_sample_count: usize = 16;
pub const feedback_route_count: usize = 229;
pub const command_route_count: usize = 6943;
pub const rt_op_count: usize = 0;
pub const native_method_count: usize = 16;

pub const profiles = struct {
    pub const PROFILE_AURORA_CLIENT_0_1_1: u32 = 2892376631;
    pub const PROFILE_AURORA_CLIENT_0_1_8: u32 = 2741378060;
    pub const PROFILE_AURORA_1_3_0: u32 = 2011830247;
    pub const PROFILE_AURORA_1_3_0_MAIN: u32 = 2376261751;
    pub const PROFILE_AURORA_4_0_6: u32 = 3978289731;
    pub const PROFILE_AURORA_4_0_6_INTEGRATION: u32 = 4240708892;
    pub const PROFILE_AURORA_4_1_0: u32 = 2353235662;
    pub const PROFILE_AURORA_4_1_1: u32 = 2370013281;
    pub const PROFILE_AURORA_4_1_1_PREMERGE: u32 = 3803469215;
    pub const PROFILE_DEXHAND_0_2_2: u32 = 2943553531;
    pub const PROFILE_DEXHAND_0_2_4: u32 = 3044219245;
    pub const PROFILE_DHX_0_0_2: u32 = 1420821209;
    pub const PROFILE_DYNALINK_GR1_0_0_0: u32 = 1436029982;
    pub const PROFILE_DYNALINK_GR2_0_0_0: u32 = 1218649427;
    pub const PROFILE_DYNALINK_M4_0_0_0: u32 = 1017925311;
    pub const PROFILE_DYNALINK_N1_4_0_0: u32 = 3786196247;
    pub const PROFILE_FSA_CPP_2_0_0_2: u32 = 1514622335;
    pub const PROFILE_FSA_CPP_3_0_0_15: u32 = 411255628;
    pub const PROFILE_FSA_0_1_1: u32 = 578879137;
    pub const PROFILE_FSA_0_2_4: u32 = 3668693491;
    pub const PROFILE_FSA_0_2_6: u32 = 3702248729;
    pub const PROFILE_FSA_0_2_7: u32 = 3685471110;
    pub const PROFILE_FSA_0_2_8: u32 = 3870024919;
    pub const PROFILE_FSA_0_2_9: u32 = 3853247300;
    pub const PROFILE_FSA_0_3_1: u32 = 4174293867;
    pub const PROFILE_FSA_0_3_10: u32 = 139968577;
    pub const PROFILE_FSA_0_3_11: u32 = 123190958;
    pub const PROFILE_FSA_0_3_12: u32 = 106413339;
    pub const PROFILE_FSA_0_3_13: u32 = 89635720;
    pub const PROFILE_FSA_0_3_14: u32 = 207079053;
    pub const PROFILE_FSA_0_3_15: u32 = 190301434;
    pub const PROFILE_FSA_0_3_16: u32 = 173523815;
    pub const PROFILE_FSA_0_3_17: u32 = 156746196;
    pub const PROFILE_FSA_0_3_2: u32 = 4191071486;
    pub const PROFILE_FSA_0_3_3: u32 = 4207849105;
    pub const PROFILE_FSA_0_3_6: u32 = 4258181962;
    pub const PROFILE_FSA_0_3_7: u32 = 4274959581;
    pub const PROFILE_FSA_0_3_8: u32 = 4023295296;
    pub const PROFILE_FSA_0_3_9: u32 = 4040072915;
    pub const PROFILE_GRX_CLIENT_0_1_0: u32 = 2637727115;
    pub const PROFILE_GRX_CLIENT_0_1_1: u32 = 2620949496;
    pub const PROFILE_GRX_CLIENT_0_1_1_RC_3: u32 = 3537502543;
    pub const PROFILE_GRX_CLIENT_0_1_1_RC_6: u32 = 3453614448;
    pub const PROFILE_GRX_CLIENT_0_1_2: u32 = 2671282353;
    pub const PROFILE_GRX_CLIENT_0_1_3: u32 = 2654504734;
    pub const PROFILE_GRX_CLIENT_0_1_4: u32 = 2704837591;
    pub const PROFILE_GRX_CLIENT_0_1_5: u32 = 2688059972;
    pub const PROFILE_GRX_CLIENT_0_2_0_DEVEL: u32 = 2570195493;
    pub const PROFILE_GRX_CLIENT_0_2_0_MAIN: u32 = 4250951320;
    pub const PROFILE_GRX_CLIENT_0_2_0A1: u32 = 2055065136;
    pub const PROFILE_GRX_CLIENT_0_2_0A3: u32 = 2088620374;
    pub const PROFILE_GRX_CLIENT_0_2_0A4: u32 = 2138953231;
    pub const PROFILE_GRX_CLIENT_0_2_0A5: u32 = 2122175612;
    pub const PROFILE_GRX_CLIENT_0_2_0A6: u32 = 2172508469;
    pub const PROFILE_GRX_CLIENT_0_2_0A7: u32 = 2155730850;
    pub const PROFILE_GRX_CLIENT_0_2_0A8: u32 = 2206063707;
    pub const PROFILE_GRX_DDS_0_1_0B0: u32 = 89502285;
    pub const PROFILE_GRX_DDS_0_1_2B0: u32 = 3666791687;
    pub const PROFILE_GRX_DDS_0_1_3B0: u32 = 3818782136;
    pub const PROFILE_GRX_DDS_0_1_4B0: u32 = 1216222561;
    pub const PROFILE_GRX_DDS_0_1_5B0: u32 = 3795812666;
    pub const PROFILE_GRX_DDS_0_1_6B0: u32 = 2645976731;
    pub const PROFILE_GRX_DDS_0_1_7B0: u32 = 660877708;
    pub const PROFILE_GRX_DDS_0_1_8B0: u32 = 2353285429;
    pub const PROFILE_GRX_DDS_0_1_9B0: u32 = 627565646;
    pub const PROFILE_GRX_DDS_0_2_1A0: u32 = 2549930728;
    pub const PROFILE_GRX_DDS_0_2_2A0: u32 = 1206630649;
    pub const PROFILE_GRX_DDS_0_2_3A0: u32 = 986543986;
    pub const PROFILE_GRX_DDS_0_2_3B0: u32 = 885731177;
    pub const PROFILE_GRX_DDS_0_2_4A0: u32 = 1643297115;
    pub const PROFILE_GRX_DDS_0_2_4B0: u32 = 3488290752;
    pub const PROFILE_GRX_DDS_0_2_5_DEV1: u32 = 3026990059;
    pub const PROFILE_GRX_DDS_0_2_5B0: u32 = 1178422479;
    pub const PROFILE_GRX_DDS_0_2_6_DEV1: u32 = 3331445604;
    pub const PROFILE_GRX_DDS_0_2_6_DEV2: u32 = 3381778461;
    pub const PROFILE_GRX_DDS_0_2_6B0: u32 = 2328258414;
    pub const PROFILE_GRX_DDS_0_2_7A0: u32 = 2007358942;
    pub const PROFILE_GRX_DDS_0_2_7B0: u32 = 1906546133;
    pub const PROFILE_GRX_DDS_0_2_8_DEV1: u32 = 962966290;
    pub const PROFILE_GRX_DDS_0_2_8A0: u32 = 2622535367;
    pub const PROFILE_GRX_DDS_0_2_8B0: u32 = 172561708;
    pub const PROFILE_GRX_DEPLOY_0_0_0: u32 = 1209231448;
    pub const PROFILE_NOETIC_0_0_0: u32 = 2478883527;
    pub const PROFILE_NOETIC_0_0_0_FEATURE_STAND: u32 = 3090560993;
    pub const PROFILE_ROCS_1_1_3: u32 = 2261680913;
    pub const PROFILE_ROCS_1_1_4: u32 = 2278458532;
    pub const PROFILE_ROCS_1_2_0: u32 = 341653109;
    pub const PROFILE_ROCS_1_2_1: u32 = 324875490;
    pub const PROFILE_ROCS_1_2_2: u32 = 308097871;
    pub const PROFILE_ROCS_1_2_3: u32 = 291320252;
    pub const PROFILE_ROCS_1_2_4: u32 = 274542633;
    pub const PROFILE_ROCS_1_2_6: u32 = 240987395;
    pub const PROFILE_ROCS_1_2_7: u32 = 224209776;
    pub const PROFILE_ROCS_1_2_8: u32 = 475874061;
    pub const PROFILE_ROCS_1_3_0: u32 = 2910900622;
    pub const PROFILE_ROCS_1_3_1: u32 = 2927678241;
    pub const PROFILE_ROCS_1_3_10: u32 = 3318498243;
    pub const PROFILE_ROCS_1_3_11: u32 = 3301720624;
    pub const PROFILE_ROCS_1_3_2: u32 = 2877345384;
    pub const PROFILE_ROCS_1_3_3: u32 = 2894123003;
    pub const PROFILE_ROCS_1_3_4: u32 = 2978011098;
    pub const PROFILE_ROCS_1_3_5: u32 = 2994788717;
    pub const PROFILE_ROCS_1_3_6: u32 = 2944455860;
    pub const PROFILE_ROCS_1_3_7: u32 = 2961233479;
    pub const PROFILE_ROCS_1_3_8: u32 = 2776679670;
    pub const PROFILE_ROCS_1_3_9: u32 = 2793457289;
    pub const PROFILE_WEBOTS_0_0_1: u32 = 2437704512;
};

pub const wire_types = struct {
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE_RESULT: u32 = 55612778;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND: u32 = 266683178;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_LEASERESULT: u32 = 291363906;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES_RESULT: u32 = 330320585;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODEENTRY: u32 = 365132990;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND_RESULT: u32 = 439292324;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTMATCHSTATUS: u32 = 533032029;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND_RESULT: u32 = 576723152;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_MESSAGEHEADER: u32 = 769455799;
    pub const WIRE_TYPE_FOURIER_BRIDGE_MSG_RESULT: u32 = 869664793;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE_RESULT: u32 = 995209720;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA: u32 = 1180376929;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES: u32 = 1188020143;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANSTATEENTRY: u32 = 1201726192;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA: u32 = 1260248895;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE: u32 = 1520577427;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND: u32 = 1602578552;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE: u32 = 1616528380;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_ROBOTINFO: u32 = 1764886989;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLLERPARAM: u32 = 1799113704;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA_RESULT: u32 = 1983510070;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATEENTRY: u32 = 2112844464;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_STATEINFO: u32 = 2245434116;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE: u32 = 2283311854;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPSTATE: u32 = 2375212114;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANCOMMAND: u32 = 2486149816;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE: u32 = 2565791024;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND_RESULT: u32 = 2728161305;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_OPERATIONRESULT: u32 = 2734410941;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND: u32 = 2788916863;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE_RESULT: u32 = 2954359500;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND: u32 = 3088926404;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA_RESULT: u32 = 3236017369;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_GROUPOVERRIDEPARAM: u32 = 3236428031;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTSTATUS: u32 = 3326552388;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND_RESULT: u32 = 3355762774;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_CONNECTIONOPTIONS: u32 = 3577675531;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_LEASEOPTION: u32 = 3627151910;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_AUTHORITYRESOURCESTATUS: u32 = 4017605162;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE_RESULT: u32 = 4069950077;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA_RESULT: u32 = 4158059459;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_JOINTCOMMAND: u32 = 4186617398;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPCOMMAND: u32 = 4189478350;
    pub const WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA: u32 = 4255332106;
    pub const WIRE_TYPE_FOURIER_BRIDGE_MSG_ARGUMENTS: u32 = 4294830324;
};

pub const official_constants = struct {
    pub const CONST_FOURIER_FSMSTATE_PASSIVE: i32 = 0;
    pub const CONST_FOURIER_FSMSTATE_PD_STAND: i32 = 1;
    pub const CONST_FOURIER_FSMSTATE_WALK: i32 = 2;
    pub const CONST_FOURIER_FSMSTATE_RL_LOCOMOTION: i32 = 10;
    pub const CONST_FOURIER_UPPERBODYMODE_IDLE: i32 = 0;
    pub const CONST_FOURIER_UPPERBODYMODE_ACTUATED: i32 = 1;
    pub const CONST_FOURIER_HANDSIDE_LEFT: i32 = 0;
    pub const CONST_FOURIER_HANDSIDE_RIGHT: i32 = 1;
    pub const CONST_FOURIER_CONTROLMODE_TORQUE: i32 = 0;
    pub const CONST_FOURIER_CONTROLMODE_VELOCITY: i32 = 1;
    pub const CONST_FOURIER_CONTROLMODE_POSITION: i32 = 2;
    pub const CONST_FOURIER_CONTROLMODE_PD_IMPEDANCE: i32 = 3;
    pub const CONST_FOURIER_AURORASTATUS_OK: i32 = 0;
};

const official_record_chunks = [_][]const u8{
    ",fourier_aurora/msg/AuroraState,fourier_aurora/msg/AuroraState_Result,fourier_aurora/msg/AuthorityResourceStatus,fourier_aurora/msg/BaseData,fourier_aurora/msg/BaseData_Result,fourier_aurora/msg/CartesianCommand,fourier_aurora/msg/CartesianStateEntry,fourier_aurora/msg/ConnectionOptions,fourier_aurora/msg/ContactData,fourier_aurora/msg/ContactData_Result,fourier_aurora/msg/ControlGroupCommand,fourier_aurora/msg/ControlGroupCommand_Result,fourier_aurora/msg/ControlGroupState,fourier_aurora/msg/ControlGroupStateEntry,fourier_aurora/msg/ControlGroupState_Result,fourier_aurora/msg/ControllerParam,fourier_aurora/msg/EndpointMatchStatus,fourier_aurora/msg/EndpointStatus,fourier_aurora/msg/ErrorCodeEntry,fourier_aurora/msg/ErrorCodes,fourier_aurora/msg/ErrorCodes_Result,fourier_aurora/msg/EstimatorData,fourier_aurora/msg/EstimatorData_Result,fourier_aurora/msg/GroupOverrideParam,fourier_aurora/msg/JointCommand,fourier_aurora/msg/LeaseOption,fourier_aurora/msg/LeaseResult,fourier_aurora/msg/MessageHeader,fourier_aurora/msg/MotionCommand,fourier_aurora/msg/MotionCommand_Result,fourier_aurora/msg/MotionState,fourier_aurora/msg/MotionState_Result,fourier_aurora/msg/MotorConfigurationCommand,fourier_aurora/msg/MotorConfigurationCommand_Result,fourier_aurora/msg/MotorConfigurationGroupCommand,fourier_aurora/msg/MotorConfigurationGroupState,fourier_aurora/msg/MotorConfigurationState,fourier_aurora/msg/MotorConfigurationState_Result,fourier_aurora/msg/OperationResult,fourier_aurora/msg/RobotInfo,fourier_aurora/msg/StateInfo,fourier_aurora/msg/SubControllerCommand,fourier_aurora/msg/SubControllerCommand_Result,fourier_bridge/msg/Arguments,fourier_bridge/msg/Result,",
};
const route_chunks = [_][]const u8{
    ",/aurora_state,/base_data_pub,/contact_data_pub,/dds/aurora_state,/dds/base_data_pub,/dds/contact_data_pub,/fourier_aurora_client/AuroraClient/get_base_data,/fourier_aurora_client/AuroraClient/get_cartesian_state,/fourier_aurora_client/AuroraClient/get_contact_data,/fourier_aurora_client/AuroraClient/get_fsm_state,/fourier_aurora_client/AuroraClient/get_group_state,/fourier_aurora_client/AuroraClient/close,/fourier_aurora_client/AuroraClient/set_fsm_state,/fourier_aurora_client/AuroraClient/set_joint_positions,/fourier_aurora_client/AuroraClient/set_motor_cfg,/fourier_aurora_client/AuroraClient/set_stand_pose,",
};
const feedback_route_chunks = [_][]const u8{
    ",/aurora_state,/base_data_pub,/contact_data_pub,/dds/aurora_state,/dds/base_data_pub,/dds/contact_data_pub,",
};
const command_route_chunks = [_][]const u8{
    ",/fourier_aurora_client/AuroraClient/get_base_data,/fourier_aurora_client/AuroraClient/get_cartesian_state,/fourier_aurora_client/AuroraClient/get_contact_data,/fourier_aurora_client/AuroraClient/get_fsm_state,/fourier_aurora_client/AuroraClient/get_group_state,/fourier_aurora_client/AuroraClient/close,/fourier_aurora_client/AuroraClient/set_fsm_state,/fourier_aurora_client/AuroraClient/set_joint_positions,/fourier_aurora_client/AuroraClient/set_motor_cfg,/fourier_aurora_client/AuroraClient/set_stand_pose,",
};

fn chunkContains(chunks: []const []const u8, name: []const u8) bool {
    if (name.len == 0 or std.mem.indexOfScalar(u8, name, ',') != null) return false;
    for (chunks) |ch| {
        if (ch.len < name.len + 2) continue;
        const limit = ch.len - name.len - 1;
        var pos: usize = 0;
        while (pos < limit) {
            const rel = std.mem.indexOfScalar(u8, ch[pos..limit], ',') orelse break;
            const idx = pos + rel;
            if (std.mem.eql(u8, ch[idx + 1 .. idx + 1 + name.len], name) and ch[idx + 1 + name.len] == ',') return true;
            pos = idx + 1;
        }
    }
    return false;
}

pub fn hasOfficialRecord(name: []const u8) bool { return chunkContains(&official_record_chunks, name); }
pub fn hasRoute(endpoint: []const u8) bool { return chunkContains(&route_chunks, endpoint); }
pub fn routeRole(endpoint: []const u8) ?[]const u8 {
    if (chunkContains(&feedback_route_chunks, endpoint)) return "feedback";
    if (chunkContains(&command_route_chunks, endpoint)) return "command";
    return null;
}
pub fn agpPageCount(total_len: u64, page_cap: u32) u64 {
    if (total_len == 0 or page_cap == 0) return 0;
    const cap: u64 = @intCast(page_cap);
    return (total_len - 1) / cap + 1;
}

pub fn rtOpName(type_id: u32) ?[]const u8 {
    _ = type_id; return null;
}

pub const AgpPage = struct {
    pub const header_len: usize = 24;
    flags: u32,
    total_len: u64,
    page_offset: u32,
    page_len: u32,
    payload: []const u8,

    pub fn encode(flags: u32, total_len: u64, page_offset: u32, payload: []const u8, out: []u8) ?usize {
        if (@as(u64, payload.len) > 0xffffffff) return null;
        if (@as(u64, page_offset) + @as(u64, payload.len) > total_len) return null;
        if (@as(u64, out.len) < 24 + @as(u64, payload.len)) return null;
        const need: usize = 24 + payload.len;
        out[0] = 0x41; out[1] = 0x47; out[2] = 0x50; out[3] = 0x01;
        std.mem.writeInt(u32, out[4..8], flags, .little);
        std.mem.writeInt(u64, out[8..16], total_len, .little);
        std.mem.writeInt(u32, out[16..20], page_offset, .little);
        std.mem.writeInt(u32, out[20..24], @intCast(payload.len), .little);
        if (payload.len > 0) @memcpy(out[24..need], payload);
        return need;
    }

    pub fn decode(frame: []const u8) ?AgpPage {
        if (frame.len < 24 or frame[0] != 0x41 or frame[1] != 0x47 or frame[2] != 0x50 or frame[3] != 0x01) return null;
        const flags = std.mem.readInt(u32, frame[4..8], .little);
        const total_len = std.mem.readInt(u64, frame[8..16], .little);
        const off = std.mem.readInt(u32, frame[16..20], .little);
        const plen = std.mem.readInt(u32, frame[20..24], .little);
        if (24 + @as(u64, plen) != @as(u64, frame.len)) return null;
        if (@as(u64, off) + @as(u64, plen) > total_len) return null;
        return .{ .flags = flags, .total_len = total_len, .page_offset = off, .page_len = plen, .payload = frame[24..] };
    }
};

pub const ext = struct {
    pub extern "uwvm_ros_v2.platform_extension.fourier.v1" fn version() u32;
    pub extern "uwvm_ros_v2.platform_extension.fourier.v1" fn profile() u32;
    pub extern "uwvm_ros_v2.platform_extension.fourier.v1" fn @"wire.decode"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.fourier.v1" fn @"wire.encode"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub const decode = @"wire.decode";
    pub const encode = @"wire.encode";
    pub extern "uwvm_ros_v2.platform_extension.fourier.v1" fn @"feedback.submit"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.fourier.v1" fn @"feedback.take"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.fourier.v1" fn @"command.submit"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.fourier.v1" fn @"command.result"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub const feedbackSubmit = @"feedback.submit";
    pub const feedbackTake = @"feedback.take";
    pub const commandSubmit = @"command.submit";
    pub const commandResult = @"command.result";
};

const Field = struct { w: u8, r: i16, k: u8 };
const layout = [_]Field{ .{ .w = 8, .r = 1, .k = 0 }, .{ .w = 4, .r = 1, .k = 2 }, .{ .w = 8, .r = -1, .k = 0 }, .{ .w = 8, .r = -1, .k = 0 }, .{ .w = 8, .r = 3, .k = 0 }, .{ .w = 8, .r = 3, .k = 0 }, .{ .w = 8, .r = 4, .k = 0 }, .{ .w = 8, .r = 1, .k = 0 }, .{ .w = 8, .r = 1, .k = 0 }, .{ .w = 8, .r = 3, .k = 0 }, .{ .w = 8, .r = 3, .k = 0 } };
pub const sample_frame = [_]u8{ 0x4a, 0xbe, 0xc5, 0x2f, 0x17, 0xed, 0xd1, 0x1f, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xc0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xe0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xd0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xe8, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00 };

fn word(b: []const u8, w: usize, big_e: bool) u64 {
    const end: std.builtin.Endian = if (big_e) .big else .little;
    return switch (w) {
        1 => b[0],
        2 => std.mem.readInt(u16, b[0..2], end),
        4 => std.mem.readInt(u32, b[0..4], end),
        8 => std.mem.readInt(u64, b[0..8], end),
        else => blk: {
            var res: u64 = 0;
            var i: usize = 0;
            while (i < w) : (i += 1) {
                const byte = b[if (big_e) w - 1 - i else i];
                res |= (@as(u64, byte) << @intCast(8 * i));
            }
            break :blk res;
        },
    };
}

fn obsValidUtf8(s: []const u8, forbid_nul: bool) bool {
    var i: usize = 0;
    while (i + 8 <= s.len) {
        const w = @as(*align(1) const u64, @ptrCast(s[i..][0..8])).*; 
        if ((w & 0x8080808080808080) != 0) break;
        if (forbid_nul and ((~(w +% 0x7f7f7f7f7f7f7f7f) & 0x8080808080808080) != 0)) return false;
        i += 8;
    }
    while (i < s.len) {
        const b = s[i];
        if (b < 0x80) {
            if (forbid_nul and b == 0) return false;
            i += 1;
        } else if (b >= 0xc2 and b <= 0xdf) {
            if (i + 2 > s.len or (s[i + 1] & 0xc0) != 0x80) return false;
            i += 2;
        } else if (b >= 0xe0 and b <= 0xef) {
            if (i + 3 > s.len) return false;
            const b1 = s[i + 1];
            if ((b1 & 0xc0) != 0x80 or (s[i + 2] & 0xc0) != 0x80) return false;
            if ((b == 0xe0 and b1 < 0xa0) or (b == 0xed and b1 >= 0xa0)) return false;
            i += 3;
        } else if (b >= 0xf0 and b <= 0xf4) {
            if (i + 4 > s.len) return false;
            const b1 = s[i + 1];
            if ((b1 & 0xc0) != 0x80 or (s[i + 2] & 0xc0) != 0x80 or (s[i + 3] & 0xc0) != 0x80) return false;
            if ((b == 0xf0 and b1 < 0x90) or (b == 0xf4 and b1 > 0x8f)) return false;
            i += 4;
        } else return false;
    }
    return true;
}

fn projectBatch(data: []const u8, fmt: u8, reqs: []const [2]usize, results: []u64, positions: ?[]usize) bool {
    if (results.len < reqs.len) return false;
    const cdr = (fmt == 1) or (fmt == 3 and data.len != 32);
    var big_e = (fmt == 2);
    var prefix: usize = 0;
    var tail: usize = 0;
    if (cdr) {
        if (data.len < 4 or data[0] != 0 or data[1] > 1 or data[2] != 0 or data[3] > 3) return false;
        big_e = (data[1] == 0);
        prefix = 4;
        tail = data[3];
    } else if (fmt == 2) {
        if (data.len < 8 or word(data[0..8], 8, true) != 0x4abec52f17edd11f) return false;
        prefix = 8;
    }
    const body = data[prefix..];
    var off: usize = 0;
    var saved: usize = 0;
    var found_total: usize = 0;
    for (layout, 0..) |f, j| {
        if (f.w != 0 and f.w != 1 and f.w != 2 and f.w != 4 and f.w != 8) return false;
        var count: usize = 0;
        if (f.r > 0) { count = @intCast(f.r); }
        else if (f.r == 0) {
            const pad = if (cdr) (0 -% off) & 3 else 0;
            if (pad > body.len - off) return false;
            off += pad;
            if (4 > body.len - off) return false;
            const cu = word(body[off..off+4], 4, big_e);
            if (cu > 0x7fffffff) return false;
            count = @intCast(cu);
            off += 4;
        } else if (f.r == -1) { count = saved; }
        else {
            if (f.w == 0 or f.r == -32768) return false;
            const stride: usize = @as(usize, @intCast(-1 - @as(i32, f.r))) * f.w;
            if (stride == 0 or (body.len - off) % stride != 0) return false;
            count = (body.len - off) / f.w;
        }
        if (f.w == 0) {
            var s: usize = 0;
            while (s < count) : (s += 1) {
                const pad = if (cdr) (0 -% off) & 3 else 0;
                if (pad > body.len - off) return false;
                off += pad;
                if (4 > body.len - off) return false;
                const slen_u = word(body[off..off+4], 4, big_e);
                off += 4;
                if (slen_u > body.len - off) return false;
                const slen: usize = @intCast(slen_u);
                if (cdr) {
                    if (slen == 0 or body[off + slen - 1] != 0) return false;
                    if (!obsValidUtf8(body[off .. off + slen - 1], true)) return false;
                } else if (!obsValidUtf8(body[off .. off + slen], false)) return false;
                off += slen;
            }
            continue;
        }
        if (count == 0) continue;
        const pad = if (cdr) (0 -% off) & (f.w - 1) else 0;
        if (pad > body.len - off) return false;
        off += pad;
        if (count > (body.len - off) / f.w) return false;
        const elems = body[off .. off + count * f.w];
        off += count * f.w;
        if (f.k == 2) {
            if (f.w != 4) return false;
            const c = word(elems[0..4], 4, big_e);
            if (c > 0x7fffffff) return false;
            saved = @intCast(c);
        } else if (f.k == 1) {
            for (elems) |eb| { if (eb > 1) return false; }
        }
        for (reqs, 0..) |req, q| {
            if (req[0] == j and req[1] < count) {
                results[q] = word(elems[req[1] * f.w .. req[1] * f.w + f.w], f.w, big_e);
                if (positions) |pos| pos[q] = prefix + off - elems.len + req[1] * f.w;
                found_total += 1;
            }
        }
    }
    const left = body.len - off;
    const exp_tail = (0 -% off) & 3;
    if (found_total != reqs.len or left != tail or (tail != 0 and tail != exp_tail)) return false;
    return true;
}

fn project(data: []const u8, fmt: u8, wanted: usize, index: usize) ?u64 {
    var res = [_]u64{0};
    const reqs = [_][2]usize{.{ wanted, index }};
    if (!projectBatch(data, fmt, &reqs, &res, null)) return null;
    return res[0];
}

pub const ObservationRecord = struct {
    wire: [2048]u8 = @splat(0),
    positions: [5]usize = @splat(0),
    wire_len: usize = 0,
    timestamp: i64,
    q: f64,
    q_dot: f64,
    lf_touch: f64,
    rf_touch: f64,

    pub fn sample() ObservationRecord {
        return .{
            .timestamp = 4294967302,
            .q = -0.125,
            .q_dot = 0.5,
            .lf_touch = 0.25,
            .rf_touch = 0.75,
        };
    }

    pub fn decode(data: []const u8) ?ObservationRecord {
        const reqs = [_][2]usize{ .{ 0, 0 }, .{ 2, 1 }, .{ 3, 1 }, .{ 7, 0 }, .{ 8, 0 } };
        var bits: [5]u64 = undefined;
        var positions: [5]usize = undefined;
        var wire: [2048]u8 = @splat(0);
        if (data.len > wire.len) return null;
        @memcpy(wire[0..data.len], data);
        if (!projectBatch(data, 2, &reqs, &bits, &positions)) return null;
        return .{
            .wire = wire, .positions = positions, .wire_len = data.len,
            .timestamp = @as(i64, @bitCast(@as(u64, @truncate(bits[0])))),
            .q = @as(f64, @bitCast(bits[1])),
            .q_dot = @as(f64, @bitCast(bits[2])),
            .lf_touch = @as(f64, @bitCast(bits[3])),
            .rf_touch = @as(f64, @bitCast(bits[4])),
        };
    }

    pub fn encode(self: ObservationRecord, out: []u8) ?usize {
        if (self.wire_len > self.wire.len) return null;
        const frame: []const u8 = if (self.wire_len == 0) &sample_frame else self.wire[0..self.wire_len];
        if (out.len < frame.len) return null;
        @memcpy(out[0..frame.len], frame);
        const at0: usize = if (self.wire_len == 0) 8 else self.positions[0];
        if (at0 > frame.len or 8 > frame.len - at0) return null;
        std.mem.writeInt(i64, out[at0..][0..8], self.timestamp, .big);
        const at1: usize = if (self.wire_len == 0) 28 else self.positions[1];
        if (at1 > frame.len or 8 > frame.len - at1) return null;
        std.mem.writeInt(u64, out[at1..][0..8], @bitCast(self.q), .big);
        const at2: usize = if (self.wire_len == 0) 44 else self.positions[2];
        if (at2 > frame.len or 8 > frame.len - at2) return null;
        std.mem.writeInt(u64, out[at2..][0..8], @bitCast(self.q_dot), .big);
        const at3: usize = if (self.wire_len == 0) 132 else self.positions[3];
        if (at3 > frame.len or 8 > frame.len - at3) return null;
        std.mem.writeInt(u64, out[at3..][0..8], @bitCast(self.lf_touch), .big);
        const at4: usize = if (self.wire_len == 0) 140 else self.positions[4];
        if (at4 > frame.len or 8 > frame.len - at4) return null;
        std.mem.writeInt(u64, out[at4..][0..8], @bitCast(self.rf_touch), .big);
        return frame.len;
    }
};

const std = @import("std");

pub const DriverEnvelope = struct {
    pub fn encodeCommand(sequence: u64, payload: []const u8, out: []u8) ?usize {
        if (out.len < 8 or payload.len > out.len - 8) return null;
        std.mem.writeInt(u64, out[0..8], sequence, .little);
        if (payload.len > 0) @memcpy(out[8 .. 8 + payload.len], payload);
        return 8 + payload.len;
    }

    pub fn decodeFeedback(frame: []const u8) ?struct { seq: u64, payload: []const u8 } {
        if (frame.len < 8) return null;
        const seq = std.mem.readInt(u64, frame[0..8], .little);
        return .{ .seq = seq, .payload = frame[8..] };
    }
};

pub const IoResult = struct {
    status: u32,
    written: usize,
};

pub const RobotClient = struct {
    memory_index: u32 = 0,
    capability: u64 = 0,

    pub fn init(memory_index: u32, capability: u64) RobotClient {
        return .{ .memory_index = memory_index, .capability = capability };
    }

    pub fn version(_: RobotClient) u32 {
        return ext.version();
    }

    pub fn profile(_: RobotClient) u32 {
        return ext.profile();
    }

    pub fn encodeWire(self: RobotClient, type_id: u32, big_endian: bool, src: []const u8, dst: []u8) !usize {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (src.len == 0) &dummy[0] else &src[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        const sel: u64 = @as(u64, type_id) | (if (big_endian) big_endian_cdr_flag else 0);
        if (self.memory_index != 0) return error.HostError;
        const st = ext.encode(sel, self.memory_index, sp, src.len, dp, dst.len, @intFromPtr(&written));
        if (st != 0) return error.HostError;
        return @intCast(written);
    }

    pub fn decodeWire(self: RobotClient, type_id: u32, rmw_buffer: bool, src: []const u8, dst: []u8) !usize {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (src.len == 0) &dummy[0] else &src[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        const sel: u64 = @as(u64, type_id) | (if (rmw_buffer) rmw_buffer_flag else 0);
        if (self.memory_index != 0) return error.HostError;
        const st = ext.decode(sel, self.memory_index, sp, src.len, dp, dst.len, @intFromPtr(&written));
        if (st != 0) return error.HostError;
        return @intCast(written);
    }

    pub fn feedbackSubmitIo(self: RobotClient, req: []const u8, dst: []u8) IoResult {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        if (self.memory_index != 0) return .{ .status = 22, .written = 0 };
        const st = ext.feedbackSubmit(self.capability, self.memory_index, sp, req.len, dp, dst.len, @intFromPtr(&written));
        return .{ .status = st, .written = @intCast(written) };
    }

    pub fn feedbackSubmit(self: RobotClient, req: []const u8, dst: []u8) !usize {
        const r = self.feedbackSubmitIo(req, dst);
        if (r.status != 0) return error.HostError;
        return r.written;
    }

    pub fn feedbackTakeIo(self: RobotClient, req: []const u8, dst: []u8) IoResult {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        if (self.memory_index != 0) return .{ .status = 22, .written = 0 };
        const st = ext.feedbackTake(self.capability, self.memory_index, sp, req.len, dp, dst.len, @intFromPtr(&written));
        return .{ .status = st, .written = @intCast(written) };
    }

    pub fn feedbackTake(self: RobotClient, req: []const u8, dst: []u8) !usize {
        const r = self.feedbackTakeIo(req, dst);
        if (r.status != 0) return error.HostError;
        return r.written;
    }

    pub fn commandSubmitIo(self: RobotClient, req: []const u8, dst: []u8) IoResult {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        if (self.memory_index != 0) return .{ .status = 22, .written = 0 };
        const st = ext.commandSubmit(self.capability, self.memory_index, sp, req.len, dp, dst.len, @intFromPtr(&written));
        return .{ .status = st, .written = @intCast(written) };
    }

    pub fn commandSubmit(self: RobotClient, req: []const u8, dst: []u8) !usize {
        const r = self.commandSubmitIo(req, dst);
        if (r.status != 0) return error.HostError;
        return r.written;
    }

    pub fn commandResultIo(self: RobotClient, req: []const u8, dst: []u8) IoResult {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        if (self.memory_index != 0) return .{ .status = 22, .written = 0 };
        const st = ext.commandResult(self.capability, self.memory_index, sp, req.len, dp, dst.len, @intFromPtr(&written));
        return .{ .status = st, .written = @intCast(written) };
    }

    pub fn commandResult(self: RobotClient, req: []const u8, dst: []u8) !usize {
        const r = self.commandResultIo(req, dst);
        if (r.status != 0) return error.HostError;
        return r.written;
    }

    pub fn submitCommandSeqIo(self: RobotClient, seq: u64, payload: []const u8, dst: []u8) IoResult {
        var env: [520]u8 = undefined;
        const n = DriverEnvelope.encodeCommand(seq, payload, &env) orelse return .{ .status = 22, .written = 0 };
        return self.commandSubmitIo(env[0..n], dst);
    }

    pub fn submitFeedbackSeqIo(self: RobotClient, seq: u64, payload: []const u8, dst: []u8) IoResult {
        var env: [520]u8 = undefined;
        const n = DriverEnvelope.encodeCommand(seq, payload, &env) orelse return .{ .status = 22, .written = 0 };
        return self.feedbackSubmitIo(env[0..n], dst);
    }

    pub fn submitCommandSeq(self: RobotClient, seq: u64, payload: []const u8, dst: []u8) !usize {
        var env: [520]u8 = undefined;
        const n = DriverEnvelope.encodeCommand(seq, payload, &env) orelse return error.InvalidInput;
        return self.commandSubmit(env[0..n], dst);
    }

    pub fn submitFeedbackSeq(self: RobotClient, seq: u64, payload: []const u8, dst: []u8) !usize {
        var env: [520]u8 = undefined;
        const n = DriverEnvelope.encodeCommand(seq, payload, &env) orelse return error.InvalidInput;
        return self.feedbackSubmit(env[0..n], dst);
    }

    pub fn encodeObservationWire(self: RobotClient, rec: ObservationRecord, type_id: u32, big_endian: bool, dst: []u8) !usize {
        var raw: [2048]u8 = undefined;
        const n = rec.encode(&raw) orelse return error.InvalidInput;
        return self.encodeWire(type_id, big_endian, raw[0..n], dst);
    }

    pub fn decodeObservation(_: RobotClient, data: []const u8) ?ObservationRecord {
        return ObservationRecord.decode(data);
    }

    pub fn encodeObservation(_: RobotClient, rec: ObservationRecord, out: []u8) ?usize {
        return rec.encode(out);
    }
};

pub const domain_dof: usize = 32;
pub const domain_control_hz: u32 = 500;
pub const domain_enums = struct {
    pub const FOURIER_FSM_PASSIVE: i32 = 0;
    pub const FOURIER_FSM_STAND_UP: i32 = 1;
    pub const FOURIER_FSM_WALK: i32 = 2;
    pub const FOURIER_FSM_RL_CONTROL: i32 = 10;
    pub const FOURIER_PD_LOW_LEVEL: i32 = 1;
    pub const FOURIER_HAND_LEFT: i32 = 0;
    pub const FOURIER_HAND_RIGHT: i32 = 1;
    pub const FOURIER_UPPER_ACTIVE: i32 = 1;
};

fn readI32Le(b: []const u8, off: usize) i32 {
    const u: u32 = @as(u32, b[off]) | (@as(u32, b[off + 1]) << 8) | (@as(u32, b[off + 2]) << 16) | (@as(u32, b[off + 3]) << 24);
    return @bitCast(u);
}
fn writeI32Le(b: []u8, off: usize, v: i32) void {
    const u: u32 = @bitCast(v);
    b[off] = @truncate(u);
    b[off + 1] = @truncate(u >> 8);
    b[off + 2] = @truncate(u >> 16);
    b[off + 3] = @truncate(u >> 24);
}

pub const FourierFsmStateCmd = struct {
    pub const magic: i32 = 1464995073;
    pub const wire_bytes: usize = 24;
    fsm_state_code: i32,
    upper_mode_code: i32,
    vx_cmd_mm_s: i32,
    vyaw_mrad_s: i32,
    safety_stand_bit: i32,

    pub fn sample() FourierFsmStateCmd {
        return .{
            .fsm_state_code = 2,
            .upper_mode_code = 1,
            .vx_cmd_mm_s = 500,
            .vyaw_mrad_s = 0,
            .safety_stand_bit = 1,
        };
    }
    pub fn invalidSample() FourierFsmStateCmd {
        return .{
            .fsm_state_code = 99,
            .upper_mode_code = 1,
            .vx_cmd_mm_s = 500,
            .vyaw_mrad_s = 0,
            .safety_stand_bit = 1,
        };
    }
    pub fn validate(self: FourierFsmStateCmd) bool {
        if (self.fsm_state_code < 0 or self.fsm_state_code > 12) return false;
        if (self.upper_mode_code < 0 or self.upper_mode_code > 4) return false;
        if (self.vx_cmd_mm_s < -1500 or self.vx_cmd_mm_s > 2000) return false;
        if (self.vyaw_mrad_s < -1500 or self.vyaw_mrad_s > 1500) return false;
        if (self.safety_stand_bit < 0 or self.safety_stand_bit > 1) return false;
        return true;
    }
    pub fn encode(self: FourierFsmStateCmd, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.fsm_state_code);
        writeI32Le(out, 8, self.upper_mode_code);
        writeI32Le(out, 12, self.vx_cmd_mm_s);
        writeI32Le(out, 16, self.vyaw_mrad_s);
        writeI32Le(out, 20, self.safety_stand_bit);
        return 24;
    }
    pub fn decode(data: []const u8) ?FourierFsmStateCmd {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = FourierFsmStateCmd{
            .fsm_state_code = readI32Le(data, 4),
            .upper_mode_code = readI32Le(data, 8),
            .vx_cmd_mm_s = readI32Le(data, 12),
            .vyaw_mrad_s = readI32Le(data, 16),
            .safety_stand_bit = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const FourierWholeBodyPdCmd = struct {
    pub const magic: i32 = 1464995074;
    pub const wire_bytes: usize = 24;
    body_segment_code: i32,
    joint_index: i32,
    q_des_mrad: i32,
    dq_des_mrad_s: i32,
    kp_gain_milli: i32,

    pub fn sample() FourierWholeBodyPdCmd {
        return .{
            .body_segment_code = 0,
            .joint_index = 5,
            .q_des_mrad = 250,
            .dq_des_mrad_s = 400,
            .kp_gain_milli = 120000,
        };
    }
    pub fn invalidSample() FourierWholeBodyPdCmd {
        return .{
            .body_segment_code = 18,
            .joint_index = 5,
            .q_des_mrad = 250,
            .dq_des_mrad_s = 400,
            .kp_gain_milli = 120000,
        };
    }
    pub fn validate(self: FourierWholeBodyPdCmd) bool {
        if (self.body_segment_code < 0 or self.body_segment_code > 4) return false;
        if (self.joint_index < 0 or self.joint_index > 31) return false;
        if (self.q_des_mrad < -3142 or self.q_des_mrad > 3142) return false;
        if (self.dq_des_mrad_s < -8000 or self.dq_des_mrad_s > 8000) return false;
        if (self.kp_gain_milli < 0 or self.kp_gain_milli > 600000) return false;
        return true;
    }
    pub fn encode(self: FourierWholeBodyPdCmd, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.body_segment_code);
        writeI32Le(out, 8, self.joint_index);
        writeI32Le(out, 12, self.q_des_mrad);
        writeI32Le(out, 16, self.dq_des_mrad_s);
        writeI32Le(out, 20, self.kp_gain_milli);
        return 24;
    }
    pub fn decode(data: []const u8) ?FourierWholeBodyPdCmd {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = FourierWholeBodyPdCmd{
            .body_segment_code = readI32Le(data, 4),
            .joint_index = readI32Le(data, 8),
            .q_des_mrad = readI32Le(data, 12),
            .dq_des_mrad_s = readI32Le(data, 16),
            .kp_gain_milli = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const FourierDexHandCmd = struct {
    pub const magic: i32 = 1464995075;
    pub const wire_bytes: usize = 24;
    hand_side_code: i32,
    finger_idx: i32,
    angle_permille: i32,
    force_cap_mn: i32,
    speed_permille: i32,

    pub fn sample() FourierDexHandCmd {
        return .{
            .hand_side_code = 1,
            .finger_idx = 0,
            .angle_permille = 650,
            .force_cap_mn = 6000,
            .speed_permille = 500,
        };
    }
    pub fn invalidSample() FourierDexHandCmd {
        return .{
            .hand_side_code = 6,
            .finger_idx = 0,
            .angle_permille = 650,
            .force_cap_mn = 6000,
            .speed_permille = 500,
        };
    }
    pub fn validate(self: FourierDexHandCmd) bool {
        if (self.hand_side_code < 0 or self.hand_side_code > 1) return false;
        if (self.finger_idx < 0 or self.finger_idx > 5) return false;
        if (self.angle_permille < 0 or self.angle_permille > 1000) return false;
        if (self.force_cap_mn < 200 or self.force_cap_mn > 20000) return false;
        if (self.speed_permille < 10 or self.speed_permille > 1000) return false;
        return true;
    }
    pub fn encode(self: FourierDexHandCmd, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.hand_side_code);
        writeI32Le(out, 8, self.finger_idx);
        writeI32Le(out, 12, self.angle_permille);
        writeI32Le(out, 16, self.force_cap_mn);
        writeI32Le(out, 20, self.speed_permille);
        return 24;
    }
    pub fn decode(data: []const u8) ?FourierDexHandCmd {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = FourierDexHandCmd{
            .hand_side_code = readI32Le(data, 4),
            .finger_idx = readI32Le(data, 8),
            .angle_permille = readI32Le(data, 12),
            .force_cap_mn = readI32Le(data, 16),
            .speed_permille = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const FourierAuroraTelemetry = struct {
    pub const magic: i32 = 1464995076;
    pub const wire_bytes: usize = 24;
    fsm_state_code: i32,
    base_vx_mm_s: i32,
    joint_q_mrad: i32,
    imu_pitch_mrad: i32,
    batt_soc_pct: i32,

    pub fn sample() FourierAuroraTelemetry {
        return .{
            .fsm_state_code = 2,
            .base_vx_mm_s = 495,
            .joint_q_mrad = 248,
            .imu_pitch_mrad = 15,
            .batt_soc_pct = 91,
        };
    }
    pub fn invalidSample() FourierAuroraTelemetry {
        return .{
            .fsm_state_code = 88,
            .base_vx_mm_s = 495,
            .joint_q_mrad = 248,
            .imu_pitch_mrad = 15,
            .batt_soc_pct = 91,
        };
    }
    pub fn validate(self: FourierAuroraTelemetry) bool {
        if (self.fsm_state_code < 0 or self.fsm_state_code > 12) return false;
        if (self.base_vx_mm_s < -2000 or self.base_vx_mm_s > 2500) return false;
        if (self.joint_q_mrad < -3142 or self.joint_q_mrad > 3142) return false;
        if (self.imu_pitch_mrad < -1570 or self.imu_pitch_mrad > 1570) return false;
        if (self.batt_soc_pct < 0 or self.batt_soc_pct > 100) return false;
        return true;
    }
    pub fn encode(self: FourierAuroraTelemetry, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.fsm_state_code);
        writeI32Le(out, 8, self.base_vx_mm_s);
        writeI32Le(out, 12, self.joint_q_mrad);
        writeI32Le(out, 16, self.imu_pitch_mrad);
        writeI32Le(out, 20, self.batt_soc_pct);
        return 24;
    }
    pub fn decode(data: []const u8) ?FourierAuroraTelemetry {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = FourierAuroraTelemetry{
            .fsm_state_code = readI32Le(data, 4),
            .base_vx_mm_s = readI32Le(data, 8),
            .joint_q_mrad = readI32Le(data, 12),
            .imu_pitch_mrad = readI32Le(data, 16),
            .batt_soc_pct = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const FourierFsmLifecycleClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) FourierFsmLifecycleClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn setAuroraFsmStateIo(self: *FourierFsmLifecycleClient, cmd: FourierFsmStateCmd, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeqIo(seq, &wire, dst);
    }
    pub fn setAuroraFsmState(self: *FourierFsmLifecycleClient, cmd: FourierFsmStateCmd, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeq(seq, &wire, dst);
    }
};

pub const FourierWholeBodyPdClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) FourierWholeBodyPdClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn setJointPdCommandIo(self: *FourierWholeBodyPdClient, cmd: FourierWholeBodyPdCmd, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeqIo(seq, &wire, dst);
    }
    pub fn setJointPdCommand(self: *FourierWholeBodyPdClient, cmd: FourierWholeBodyPdCmd, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeq(seq, &wire, dst);
    }
};

pub const FourierDexHandClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) FourierDexHandClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn setDexHandFingersIo(self: *FourierDexHandClient, cmd: FourierDexHandCmd, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeqIo(seq, &wire, dst);
    }
    pub fn setDexHandFingers(self: *FourierDexHandClient, cmd: FourierDexHandCmd, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeq(seq, &wire, dst);
    }
};

pub const FourierAuroraTelemetryClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) FourierAuroraTelemetryClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn decodeAuroraStateIo(self: *FourierAuroraTelemetryClient, cmd: FourierAuroraTelemetry, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitFeedbackSeqIo(seq, &wire, dst);
    }
    pub fn decodeAuroraState(self: *FourierAuroraTelemetryClient, cmd: FourierAuroraTelemetry, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitFeedbackSeq(seq, &wire, dst);
    }
};

const native_method_chunks = [_][]const u8{
    ",AuroraClient::Init,AuroraClient::SetFsmState,AuroraClient::GetFsmState,AuroraClient::SetVelocityCommand,AuroraClient::SetJointPosition,AuroraClient::SetJointPd,AuroraClient::SetUpperBodyMode,AuroraClient::GetJointPosition,AuroraClient::GetJointVelocity,AuroraClient::GetJointEffort,AuroraClient::GetBaseRpy,AuroraClient::GetBaseOmega,AuroraClient::SetDexHand,AuroraClient::GetDexHandState,AuroraClient::Close,AuroraClient::GetBatteryState,",
};
const native_group_chunks = [_][]const u8{
    ",fourier_aurora,lcm_wire,",
};
pub fn hasNativeMethod(name: []const u8) bool { return chunkContains(&native_method_chunks, name); }
pub fn hasNativeGroup(name: []const u8) bool { return chunkContains(&native_group_chunks, name); }
pub const native_group_count: usize = 2;
pub const mujoco_submit_bytes: usize = 288;
pub const mujoco_result_bytes: usize = 40;
pub const mujoco_status_out_of_range: u64 = 13;
pub const mujoco_model: []const u8 = "scene.xml";
pub const mujoco_joint: []const u8 = "left_hip_pitch_joint";
pub const mujoco_actuator: []const u8 = "left_hip_pitch_link";
pub const mujoco_actuation: []const u8 = "actuator";
pub const mujoco_nq: usize = 30;
pub const mujoco_nv: usize = 29;
pub const mujoco_nu: usize = 23;
pub const mujoco_direct_steps: u32 = 128;
pub const mujoco_direct_pos_urad: i64 = -82745;

const mujoco_submit_template_288 = [288]u8{
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x08, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x13, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x73, 0x69, 0x6d, 0x75, 0x6c, 0x61, 0x74, 0x69, 0x6f, 0x6e, 0x2e, 0x70, 0x6f, 0x73, 0x69, 0x74,
    0x69, 0x6f, 0x6e, 0x20, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x24, 0xae, 0x95, 0x88, 0x42,
    0x51, 0x20, 0xe8, 0xf9, 0x80, 0x6a, 0x7c, 0xb1, 0x67, 0x77, 0x99, 0xb1, 0x4c, 0xe7, 0xd9, 0x15,
    0xe8, 0x2f, 0xc3, 0x3b, 0x7e, 0xf6, 0xb1, 0x69, 0x7e, 0xbc, 0xc4, 0x19, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x73, 0x69, 0x6d, 0x75, 0x6c, 0x61, 0x74, 0x69, 0x6f, 0x6e, 0x2e, 0x72, 0x61,
    0x64, 0x69, 0x61, 0x6e, 0x2e, 0x6c, 0x6f, 0x67, 0x69, 0x63, 0x61, 0x6c, 0x20, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0xdd, 0x64, 0x8e, 0xc1, 0xe0, 0x0b, 0xb0, 0xac, 0x63, 0x44, 0x0e, 0x21,
    0x22, 0xc9, 0xe3, 0xdc, 0x9b, 0xe9, 0xe6, 0x35, 0xff, 0x3b, 0xb2, 0xf7, 0x7c, 0x8a, 0x45, 0x3a,
    0x20, 0x04, 0xaa, 0x24, 0x10, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x73, 0x69, 0x6d, 0x75,
    0x6c, 0x61, 0x74, 0x69, 0x6f, 0x6e, 0x2e, 0x6a, 0x6f, 0x69, 0x6e, 0x74, 0x04, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x6c, 0x65, 0x36, 0x34, 0x08, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};

pub fn mujocoAdmitTargetMrad(angle_mrad: i32) bool {
    return angle_mrad >= -1000 and angle_mrad <= 1000;
}

pub fn mujocoComputePdMilli(target_mrad: i32, qpos_mrad: i32, qvel_mrad_s: i32) i32 {
    const diff: i64 = @as(i64, target_mrad) - @as(i64, qpos_mrad);
    const num: i64 = 2000 * diff - 100 * @as(i64, qvel_mrad_s);
    const q: i64 = @divTrunc(num, 1000);
    if (q > 1000) return 1000;
    if (q < -1000) return -1000;
    return @intCast(q);
}

pub fn mujocoEncodeDriverSubmit(seq: u64, deadline_ns: u64, angle_mrad: i32, out: []u8) ?usize {
    if (out.len < 288 or !mujocoAdmitTargetMrad(angle_mrad)) return null;
    @memcpy(out[0..288], &mujoco_submit_template_288);
    std.mem.writeInt(u64, out[0..8], seq, .little);
    std.mem.writeInt(u64, out[8..16], deadline_ns, .little);
    std.mem.writeInt(u64, out[32..40], seq, .little);
    const abits: u64 = @bitCast(@as(f64, @floatFromInt(angle_mrad)) / 1000.0);
    std.mem.writeInt(u64, out[256..264], abits, .little);
    std.mem.writeInt(u64, out[280..288], deadline_ns, .little);
    return 288;
}

pub const MujocoDriverResult = struct {
    remote_status: u64,
    body_len: u64,
    echoed_seq: u64,
};

pub fn mujocoDecodeDriverResult(frame: []const u8) ?MujocoDriverResult {
    if (frame.len < 24) return null;
    return .{
        .remote_status = std.mem.readInt(u64, frame[0..8], .little),
        .body_len = std.mem.readInt(u64, frame[8..16], .little),
        .echoed_seq = std.mem.readInt(u64, frame[16..24], .little),
    };
}
