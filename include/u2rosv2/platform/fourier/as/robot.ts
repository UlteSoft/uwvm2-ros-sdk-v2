/** Self-contained Wasm64/WasmMTE platform bindings, ObservationRecord, DriverEnvelope, and RobotClient for fourier. */

export const EXTENSION_MODULE: string = "uwvm_ros_v2.platform_extension.fourier.v1";
export const DEFAULT_VERSION: u32 = 262401;
export const DEFAULT_PROFILE_ID: u32 = 2370013281;
export const HAS_PROFILE: bool = true;
export const HAS_RT: bool = false;
export const BIG_ENDIAN_CDR_FLAG: u64 = (<u64>1) << 32;
export const RMW_BUFFER_FLAG: u64 = (<u64>1) << 33;
export const PROFILE_COUNT: i32 = 107;
export const WIRE_TYPE_COUNT: i32 = 45;
export const OFFICIAL_RECORD_COUNT: i32 = 45;
export const OFFICIAL_CONSTANT_COUNT: i32 = 13;
export const ROUTE_COUNT: i32 = 7172;
export const ROUTE_SAMPLE_COUNT: i32 = 16;
export const FEEDBACK_ROUTE_COUNT: i32 = 229;
export const COMMAND_ROUTE_COUNT: i32 = 6943;
export const RT_OP_COUNT: i32 = 0;
export const NATIVE_METHOD_COUNT: i32 = 16;
export const PROFILE_AURORA_CLIENT_0_1_1: u32 = 2892376631;
export const PROFILE_AURORA_CLIENT_0_1_8: u32 = 2741378060;
export const PROFILE_AURORA_1_3_0: u32 = 2011830247;
export const PROFILE_AURORA_1_3_0_MAIN: u32 = 2376261751;
export const PROFILE_AURORA_4_0_6: u32 = 3978289731;
export const PROFILE_AURORA_4_0_6_INTEGRATION: u32 = 4240708892;
export const PROFILE_AURORA_4_1_0: u32 = 2353235662;
export const PROFILE_AURORA_4_1_1: u32 = 2370013281;
export const PROFILE_AURORA_4_1_1_PREMERGE: u32 = 3803469215;
export const PROFILE_DEXHAND_0_2_2: u32 = 2943553531;
export const PROFILE_DEXHAND_0_2_4: u32 = 3044219245;
export const PROFILE_DHX_0_0_2: u32 = 1420821209;
export const PROFILE_DYNALINK_GR1_0_0_0: u32 = 1436029982;
export const PROFILE_DYNALINK_GR2_0_0_0: u32 = 1218649427;
export const PROFILE_DYNALINK_M4_0_0_0: u32 = 1017925311;
export const PROFILE_DYNALINK_N1_4_0_0: u32 = 3786196247;
export const PROFILE_FSA_CPP_2_0_0_2: u32 = 1514622335;
export const PROFILE_FSA_CPP_3_0_0_15: u32 = 411255628;
export const PROFILE_FSA_0_1_1: u32 = 578879137;
export const PROFILE_FSA_0_2_4: u32 = 3668693491;
export const PROFILE_FSA_0_2_6: u32 = 3702248729;
export const PROFILE_FSA_0_2_7: u32 = 3685471110;
export const PROFILE_FSA_0_2_8: u32 = 3870024919;
export const PROFILE_FSA_0_2_9: u32 = 3853247300;
export const PROFILE_FSA_0_3_1: u32 = 4174293867;
export const PROFILE_FSA_0_3_10: u32 = 139968577;
export const PROFILE_FSA_0_3_11: u32 = 123190958;
export const PROFILE_FSA_0_3_12: u32 = 106413339;
export const PROFILE_FSA_0_3_13: u32 = 89635720;
export const PROFILE_FSA_0_3_14: u32 = 207079053;
export const PROFILE_FSA_0_3_15: u32 = 190301434;
export const PROFILE_FSA_0_3_16: u32 = 173523815;
export const PROFILE_FSA_0_3_17: u32 = 156746196;
export const PROFILE_FSA_0_3_2: u32 = 4191071486;
export const PROFILE_FSA_0_3_3: u32 = 4207849105;
export const PROFILE_FSA_0_3_6: u32 = 4258181962;
export const PROFILE_FSA_0_3_7: u32 = 4274959581;
export const PROFILE_FSA_0_3_8: u32 = 4023295296;
export const PROFILE_FSA_0_3_9: u32 = 4040072915;
export const PROFILE_GRX_CLIENT_0_1_0: u32 = 2637727115;
export const PROFILE_GRX_CLIENT_0_1_1: u32 = 2620949496;
export const PROFILE_GRX_CLIENT_0_1_1_RC_3: u32 = 3537502543;
export const PROFILE_GRX_CLIENT_0_1_1_RC_6: u32 = 3453614448;
export const PROFILE_GRX_CLIENT_0_1_2: u32 = 2671282353;
export const PROFILE_GRX_CLIENT_0_1_3: u32 = 2654504734;
export const PROFILE_GRX_CLIENT_0_1_4: u32 = 2704837591;
export const PROFILE_GRX_CLIENT_0_1_5: u32 = 2688059972;
export const PROFILE_GRX_CLIENT_0_2_0_DEVEL: u32 = 2570195493;
export const PROFILE_GRX_CLIENT_0_2_0_MAIN: u32 = 4250951320;
export const PROFILE_GRX_CLIENT_0_2_0A1: u32 = 2055065136;
export const PROFILE_GRX_CLIENT_0_2_0A3: u32 = 2088620374;
export const PROFILE_GRX_CLIENT_0_2_0A4: u32 = 2138953231;
export const PROFILE_GRX_CLIENT_0_2_0A5: u32 = 2122175612;
export const PROFILE_GRX_CLIENT_0_2_0A6: u32 = 2172508469;
export const PROFILE_GRX_CLIENT_0_2_0A7: u32 = 2155730850;
export const PROFILE_GRX_CLIENT_0_2_0A8: u32 = 2206063707;
export const PROFILE_GRX_DDS_0_1_0B0: u32 = 89502285;
export const PROFILE_GRX_DDS_0_1_2B0: u32 = 3666791687;
export const PROFILE_GRX_DDS_0_1_3B0: u32 = 3818782136;
export const PROFILE_GRX_DDS_0_1_4B0: u32 = 1216222561;
export const PROFILE_GRX_DDS_0_1_5B0: u32 = 3795812666;
export const PROFILE_GRX_DDS_0_1_6B0: u32 = 2645976731;
export const PROFILE_GRX_DDS_0_1_7B0: u32 = 660877708;
export const PROFILE_GRX_DDS_0_1_8B0: u32 = 2353285429;
export const PROFILE_GRX_DDS_0_1_9B0: u32 = 627565646;
export const PROFILE_GRX_DDS_0_2_1A0: u32 = 2549930728;
export const PROFILE_GRX_DDS_0_2_2A0: u32 = 1206630649;
export const PROFILE_GRX_DDS_0_2_3A0: u32 = 986543986;
export const PROFILE_GRX_DDS_0_2_3B0: u32 = 885731177;
export const PROFILE_GRX_DDS_0_2_4A0: u32 = 1643297115;
export const PROFILE_GRX_DDS_0_2_4B0: u32 = 3488290752;
export const PROFILE_GRX_DDS_0_2_5_DEV1: u32 = 3026990059;
export const PROFILE_GRX_DDS_0_2_5B0: u32 = 1178422479;
export const PROFILE_GRX_DDS_0_2_6_DEV1: u32 = 3331445604;
export const PROFILE_GRX_DDS_0_2_6_DEV2: u32 = 3381778461;
export const PROFILE_GRX_DDS_0_2_6B0: u32 = 2328258414;
export const PROFILE_GRX_DDS_0_2_7A0: u32 = 2007358942;
export const PROFILE_GRX_DDS_0_2_7B0: u32 = 1906546133;
export const PROFILE_GRX_DDS_0_2_8_DEV1: u32 = 962966290;
export const PROFILE_GRX_DDS_0_2_8A0: u32 = 2622535367;
export const PROFILE_GRX_DDS_0_2_8B0: u32 = 172561708;
export const PROFILE_GRX_DEPLOY_0_0_0: u32 = 1209231448;
export const PROFILE_NOETIC_0_0_0: u32 = 2478883527;
export const PROFILE_NOETIC_0_0_0_FEATURE_STAND: u32 = 3090560993;
export const PROFILE_ROCS_1_1_3: u32 = 2261680913;
export const PROFILE_ROCS_1_1_4: u32 = 2278458532;
export const PROFILE_ROCS_1_2_0: u32 = 341653109;
export const PROFILE_ROCS_1_2_1: u32 = 324875490;
export const PROFILE_ROCS_1_2_2: u32 = 308097871;
export const PROFILE_ROCS_1_2_3: u32 = 291320252;
export const PROFILE_ROCS_1_2_4: u32 = 274542633;
export const PROFILE_ROCS_1_2_6: u32 = 240987395;
export const PROFILE_ROCS_1_2_7: u32 = 224209776;
export const PROFILE_ROCS_1_2_8: u32 = 475874061;
export const PROFILE_ROCS_1_3_0: u32 = 2910900622;
export const PROFILE_ROCS_1_3_1: u32 = 2927678241;
export const PROFILE_ROCS_1_3_10: u32 = 3318498243;
export const PROFILE_ROCS_1_3_11: u32 = 3301720624;
export const PROFILE_ROCS_1_3_2: u32 = 2877345384;
export const PROFILE_ROCS_1_3_3: u32 = 2894123003;
export const PROFILE_ROCS_1_3_4: u32 = 2978011098;
export const PROFILE_ROCS_1_3_5: u32 = 2994788717;
export const PROFILE_ROCS_1_3_6: u32 = 2944455860;
export const PROFILE_ROCS_1_3_7: u32 = 2961233479;
export const PROFILE_ROCS_1_3_8: u32 = 2776679670;
export const PROFILE_ROCS_1_3_9: u32 = 2793457289;
export const PROFILE_WEBOTS_0_0_1: u32 = 2437704512;
export const WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE_RESULT: u32 = 55612778;
export const WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND: u32 = 266683178;
export const WIRE_TYPE_FOURIER_AURORA_MSG_LEASERESULT: u32 = 291363906;
export const WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES_RESULT: u32 = 330320585;
export const WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODEENTRY: u32 = 365132990;
export const WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND_RESULT: u32 = 439292324;
export const WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTMATCHSTATUS: u32 = 533032029;
export const WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND_RESULT: u32 = 576723152;
export const WIRE_TYPE_FOURIER_AURORA_MSG_MESSAGEHEADER: u32 = 769455799;
export const WIRE_TYPE_FOURIER_BRIDGE_MSG_RESULT: u32 = 869664793;
export const WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE_RESULT: u32 = 995209720;
export const WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA: u32 = 1180376929;
export const WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES: u32 = 1188020143;
export const WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANSTATEENTRY: u32 = 1201726192;
export const WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA: u32 = 1260248895;
export const WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE: u32 = 1520577427;
export const WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND: u32 = 1602578552;
export const WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE: u32 = 1616528380;
export const WIRE_TYPE_FOURIER_AURORA_MSG_ROBOTINFO: u32 = 1764886989;
export const WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLLERPARAM: u32 = 1799113704;
export const WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA_RESULT: u32 = 1983510070;
export const WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATEENTRY: u32 = 2112844464;
export const WIRE_TYPE_FOURIER_AURORA_MSG_STATEINFO: u32 = 2245434116;
export const WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE: u32 = 2283311854;
export const WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPSTATE: u32 = 2375212114;
export const WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANCOMMAND: u32 = 2486149816;
export const WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE: u32 = 2565791024;
export const WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND_RESULT: u32 = 2728161305;
export const WIRE_TYPE_FOURIER_AURORA_MSG_OPERATIONRESULT: u32 = 2734410941;
export const WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND: u32 = 2788916863;
export const WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE_RESULT: u32 = 2954359500;
export const WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND: u32 = 3088926404;
export const WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA_RESULT: u32 = 3236017369;
export const WIRE_TYPE_FOURIER_AURORA_MSG_GROUPOVERRIDEPARAM: u32 = 3236428031;
export const WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTSTATUS: u32 = 3326552388;
export const WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND_RESULT: u32 = 3355762774;
export const WIRE_TYPE_FOURIER_AURORA_MSG_CONNECTIONOPTIONS: u32 = 3577675531;
export const WIRE_TYPE_FOURIER_AURORA_MSG_LEASEOPTION: u32 = 3627151910;
export const WIRE_TYPE_FOURIER_AURORA_MSG_AUTHORITYRESOURCESTATUS: u32 = 4017605162;
export const WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE_RESULT: u32 = 4069950077;
export const WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA_RESULT: u32 = 4158059459;
export const WIRE_TYPE_FOURIER_AURORA_MSG_JOINTCOMMAND: u32 = 4186617398;
export const WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPCOMMAND: u32 = 4189478350;
export const WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA: u32 = 4255332106;
export const WIRE_TYPE_FOURIER_BRIDGE_MSG_ARGUMENTS: u32 = 4294830324;
export const CONST_FOURIER_FSMSTATE_PASSIVE: i32 = 0;
export const CONST_FOURIER_FSMSTATE_PD_STAND: i32 = 1;
export const CONST_FOURIER_FSMSTATE_WALK: i32 = 2;
export const CONST_FOURIER_FSMSTATE_RL_LOCOMOTION: i32 = 10;
export const CONST_FOURIER_UPPERBODYMODE_IDLE: i32 = 0;
export const CONST_FOURIER_UPPERBODYMODE_ACTUATED: i32 = 1;
export const CONST_FOURIER_HANDSIDE_LEFT: i32 = 0;
export const CONST_FOURIER_HANDSIDE_RIGHT: i32 = 1;
export const CONST_FOURIER_CONTROLMODE_TORQUE: i32 = 0;
export const CONST_FOURIER_CONTROLMODE_VELOCITY: i32 = 1;
export const CONST_FOURIER_CONTROLMODE_POSITION: i32 = 2;
export const CONST_FOURIER_CONTROLMODE_PD_IMPEDANCE: i32 = 3;
export const CONST_FOURIER_AURORASTATUS_OK: i32 = 0;

function officialRecordChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",fourier_aurora/msg/AuroraState,fourier_aurora/msg/AuroraState_Result,fourier_aurora/msg/AuthorityResourceStatus,fourier_aurora/msg/BaseData,fourier_aurora/msg/BaseData_Result,fourier_aurora/msg/CartesianCommand,fourier_aurora/msg/CartesianStateEntry,fourier_aurora/msg/ConnectionOptions,fourier_aurora/msg/ContactData,fourier_aurora/msg/ContactData_Result,fourier_aurora/msg/ControlGroupCommand,fourier_aurora/msg/ControlGroupCommand_Result,fourier_aurora/msg/ControlGroupState,fourier_aurora/msg/ControlGroupStateEntry,fourier_aurora/msg/ControlGroupState_Result,fourier_aurora/msg/ControllerParam,fourier_aurora/msg/EndpointMatchStatus,fourier_aurora/msg/EndpointStatus,fourier_aurora/msg/ErrorCodeEntry,fourier_aurora/msg/ErrorCodes,fourier_aurora/msg/ErrorCodes_Result,fourier_aurora/msg/EstimatorData,fourier_aurora/msg/EstimatorData_Result,fourier_aurora/msg/GroupOverrideParam,fourier_aurora/msg/JointCommand,fourier_aurora/msg/LeaseOption,fourier_aurora/msg/LeaseResult,fourier_aurora/msg/MessageHeader,fourier_aurora/msg/MotionCommand,fourier_aurora/msg/MotionCommand_Result,fourier_aurora/msg/MotionState,fourier_aurora/msg/MotionState_Result,fourier_aurora/msg/MotorConfigurationCommand,fourier_aurora/msg/MotorConfigurationCommand_Result,fourier_aurora/msg/MotorConfigurationGroupCommand,fourier_aurora/msg/MotorConfigurationGroupState,fourier_aurora/msg/MotorConfigurationState,fourier_aurora/msg/MotorConfigurationState_Result,fourier_aurora/msg/OperationResult,fourier_aurora/msg/RobotInfo,fourier_aurora/msg/StateInfo,fourier_aurora/msg/SubControllerCommand,fourier_aurora/msg/SubControllerCommand_Result,fourier_bridge/msg/Arguments,fourier_bridge/msg/Result,";
        default: return "";
    }
}
function routeChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",/aurora_state,/base_data_pub,/contact_data_pub,/dds/aurora_state,/dds/base_data_pub,/dds/contact_data_pub,/fourier_aurora_client/AuroraClient/get_base_data,/fourier_aurora_client/AuroraClient/get_cartesian_state,/fourier_aurora_client/AuroraClient/get_contact_data,/fourier_aurora_client/AuroraClient/get_fsm_state,/fourier_aurora_client/AuroraClient/get_group_state,/fourier_aurora_client/AuroraClient/close,/fourier_aurora_client/AuroraClient/set_fsm_state,/fourier_aurora_client/AuroraClient/set_joint_positions,/fourier_aurora_client/AuroraClient/set_motor_cfg,/fourier_aurora_client/AuroraClient/set_stand_pose,";
        default: return "";
    }
}
function feedbackRouteChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",/aurora_state,/base_data_pub,/contact_data_pub,/dds/aurora_state,/dds/base_data_pub,/dds/contact_data_pub,";
        default: return "";
    }
}
function commandRouteChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",/fourier_aurora_client/AuroraClient/get_base_data,/fourier_aurora_client/AuroraClient/get_cartesian_state,/fourier_aurora_client/AuroraClient/get_contact_data,/fourier_aurora_client/AuroraClient/get_fsm_state,/fourier_aurora_client/AuroraClient/get_group_state,/fourier_aurora_client/AuroraClient/close,/fourier_aurora_client/AuroraClient/set_fsm_state,/fourier_aurora_client/AuroraClient/set_joint_positions,/fourier_aurora_client/AuroraClient/set_motor_cfg,/fourier_aurora_client/AuroraClient/set_stand_pose,";
        default: return "";
    }
}
export function hasOfficialRecord(name: string): bool {
    if (name.length == 0 || name.includes(",")) return false;
    const needle = "," + name + ",";
    for (let i: i32 = 0; i < 1; ++i) if (officialRecordChunk(i).includes(needle)) return true;
    return false;
}
export function hasRoute(endpoint: string): bool {
    if (endpoint.length == 0 || endpoint.includes(",")) return false;
    const needle = "," + endpoint + ",";
    for (let i: i32 = 0; i < 1; ++i) if (routeChunk(i).includes(needle)) return true;
    return false;
}
export function routeRole(endpoint: string): string {
    if (endpoint.length == 0 || endpoint.includes(",")) return "";
    const needle = "," + endpoint + ",";
    for (let i: i32 = 0; i < 1; ++i) if (feedbackRouteChunk(i).includes(needle)) return "feedback";
    for (let i: i32 = 0; i < 1; ++i) if (commandRouteChunk(i).includes(needle)) return "command";
    return "";
}
export function agpPageCount(totalLen: u64, pageCap: u32): u64 {
    if (totalLen == 0 || pageCap == 0) return 0;
    const c: u64 = <u64>pageCap;
    return (totalLen - 1) / c + 1;
}
export function rtOpName(typeId: u32): string {
    return "";
}

export class AgpPage {
    flags: u32 = 0;
    totalLen: u64 = 0;
    pageOffset: u32 = 0;
    pageLen: u32 = 0;
    payload: Uint8Array = new Uint8Array(0);

    static encode(flags: u32, totalLen: u64, pageOffset: u32, payload: Uint8Array, out: Uint8Array): i32 {
        const plen = payload.length;
        if ((<u64>pageOffset) + (<u64>plen) > totalLen) return -1;
        const need = 24 + plen;
        if (out.length < need) return -1;
        out[0] = 0x41; out[1] = 0x47; out[2] = 0x50; out[3] = 0x01;
        for (let i = 0; i < 4; ++i) out[4 + i] = <u8>((flags >> (<u32>(i * 8))) & 0xff);
        for (let i = 0; i < 8; ++i) out[8 + i] = <u8>((totalLen >> (<u64>(i * 8))) & 0xff);
        for (let i = 0; i < 4; ++i) out[16 + i] = <u8>((pageOffset >> (<u32>(i * 8))) & 0xff);
        for (let i = 0; i < 4; ++i) out[20 + i] = <u8>(((<u32>plen) >> (<u32>(i * 8))) & 0xff);
        for (let i = 0; i < plen; ++i) out[24 + i] = payload[i];
        return need;
    }

    static decode(frame: Uint8Array): AgpPage | null {
        if (frame.length < 24 || frame[0] != 0x41 || frame[1] != 0x47 || frame[2] != 0x50 || frame[3] != 0x01) return null;
        let fl: u32 = 0; let tl: u64 = 0; let off: u32 = 0; let pl: u32 = 0;
        for (let i = 0; i < 4; ++i) fl |= (<u32>frame[4 + i]) << (<u32>(i * 8));
        for (let i = 0; i < 8; ++i) tl |= (<u64>frame[8 + i]) << (<u64>(i * 8));
        for (let i = 0; i < 4; ++i) off |= (<u32>frame[16 + i]) << (<u32>(i * 8));
        for (let i = 0; i < 4; ++i) pl |= (<u32>frame[20 + i]) << (<u32>(i * 8));
        if (<u64>24 + <u64>pl != <u64>frame.length || <u64>off + <u64>pl > tl) return null;
        const res = new AgpPage();
        res.flags = fl; res.totalLen = tl; res.pageOffset = off; res.pageLen = pl;
        const pay = new Uint8Array(frame.length - 24);
        for (let i = 0; i < pay.length; ++i) pay[i] = frame[24 + i];
        res.payload = pay;
        return res;
    }
}

@external("uwvm_ros_v2.platform_extension.fourier.v1", "version")
export declare function rawVersion(): u32;
@external("uwvm_ros_v2.platform_extension.fourier.v1", "profile")
export declare function rawProfile(): u32;
@external("uwvm_ros_v2.platform_extension.fourier.v1", "wire.decode")
export declare function rawDecode(typeId: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.fourier.v1", "wire.encode")
export declare function rawEncode(sel: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.fourier.v1", "feedback.submit")
export declare function rawFeedbackSubmit(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.fourier.v1", "feedback.take")
export declare function rawFeedbackTake(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.fourier.v1", "command.submit")
export declare function rawCommandSubmit(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.fourier.v1", "command.result")
export declare function rawCommandResult(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;

const LAYOUT_W: StaticArray<i32> = [8, 4, 8, 8, 8, 8, 8, 8, 8, 8, 8];
const LAYOUT_R: StaticArray<i32> = [1, 1, -1, -1, 3, 3, 4, 1, 1, 3, 3];
const LAYOUT_K: StaticArray<i32> = [0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0];
const SAMPLE_STATIC: StaticArray<u8> = [0x4a, 0xbe, 0xc5, 0x2f, 0x17, 0xed, 0xd1, 0x1f, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xc0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xe0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xd0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xe8, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00];
let lastProjectedBits: u64 = 0;
const _dummyBuf = new Uint8Array(1);
const _wBuf8 = new Uint8Array(8);

export function sampleFrame(): Uint8Array {
    const out = new Uint8Array(SAMPLE_STATIC.length);
    for (let i = 0; i < SAMPLE_STATIC.length; ++i) out[i] = unchecked(SAMPLE_STATIC[i]);
    return out;
}

function readWord(data: Uint8Array, off: i32, w: i32, big: bool): u64 {
    let res: u64 = 0;
    for (let i = 0; i < w; ++i) {
        const idx = big ? (off + w - 1 - i) : (off + i);
        res |= (<u64>data[idx]) << (<u64>(8 * i));
    }
    return res;
}

function obsValidUtf8(data: Uint8Array, start: i32, slen: i32, forbidNul: bool): bool {
    let i: i32 = 0;
    while (i < slen) {
        const b = data[start + i];
        if (b < 0x80) {
            if (forbidNul && b == 0) return false;
            i += 1;
        } else if (b >= 0xc2 && b <= 0xdf) {
            if (i + 2 > slen || (data[start + i + 1] & 0xc0) != 0x80) return false;
            i += 2;
        } else if (b >= 0xe0 && b <= 0xef) {
            if (i + 3 > slen) return false;
            const b1 = data[start + i + 1];
            if ((b1 & 0xc0) != 0x80 || (data[start + i + 2] & 0xc0) != 0x80) return false;
            if ((b == 0xe0 && b1 < 0xa0) || (b == 0xed && b1 >= 0xa0)) return false;
            i += 3;
        } else if (b >= 0xf0 && b <= 0xf4) {
            if (i + 4 > slen) return false;
            const b1 = data[start + i + 1];
            if ((b1 & 0xc0) != 0x80 || (data[start + i + 2] & 0xc0) != 0x80 || (data[start + i + 3] & 0xc0) != 0x80) return false;
            if ((b == 0xf0 && b1 < 0x90) || (b == 0xf4 && b1 > 0x8f)) return false;
            i += 4;
        } else return false;
    }
    return true;
}

let lastPosition: i32 = 0;
export function projectBits(data: Uint8Array, fmt: i32, wanted: i32, index: i32): bool {
    const len = data.length;
    if (index < 0) return false;
    const cdr = (fmt == 1) || (fmt == 3 && len != 32);
    let big = (fmt == 2);
    let prefix = 0;
    let tail = 0;
    if (cdr) {
        if (len < 4 || data[0] != 0 || data[1] > 1 || data[2] != 0 || data[3] > 3) return false;
        big = (data[1] == 0); prefix = 4; tail = <i32>data[3];
    } else if (fmt == 2) {
        if (len < 8 || readWord(data, 0, 8, true) != 0x4abec52f17edd11f) return false;
        prefix = 8;
    }
    const bodyLen = len - prefix;
    let off = 0;
    let saved = 0;
    let val: u64 = 0;
    let found = false;
    for (let j = 0; j < LAYOUT_W.length; ++j) {
        const fw = unchecked(LAYOUT_W[j]);
        const fr = unchecked(LAYOUT_R[j]);
        const fk = unchecked(LAYOUT_K[j]);
        if (fw != 0 && fw != 1 && fw != 2 && fw != 4 && fw != 8) return false;
        let count = 0;
        if (fr > 0) count = fr;
        else if (fr == 0) {
            const pad = cdr ? ((4 - (off & 3)) & 3) : 0;
            if (pad > bodyLen - off) return false; off += pad;
            if (4 > bodyLen - off) return false;
            const c = readWord(data, prefix + off, 4, big); off += 4;
            if (c > 0x7fffffff) return false;
            count = <i32>c;
        } else if (fr == -1) count = saved;
        else {
            if (fw == 0 || fr < -32767) return false;
            const stride = (-1 - fr) * fw;
            if (stride <= 0 || (bodyLen - off) % stride != 0) return false;
            count = (bodyLen - off) / fw;
        }
        if (fw == 0) {
            for (let s = 0; s < count; ++s) {
                const pad = cdr ? ((4 - (off & 3)) & 3) : 0;
                if (pad > bodyLen - off) return false; off += pad;
                if (4 > bodyLen - off) return false;
                const sl = readWord(data, prefix + off, 4, big); off += 4;
                if (sl > <u64>(bodyLen - off)) return false;
                const slen = <i32>sl;
                if (cdr) {
                    if (slen == 0 || data[prefix + off + slen - 1] != 0) return false;
                    if (!obsValidUtf8(data, prefix + off, slen - 1, true)) return false;
                } else if (!obsValidUtf8(data, prefix + off, slen, false)) return false;
                off += slen;
            }
            continue;
        }
        if (count == 0) continue;
        const pad2 = cdr ? ((fw - (off & (fw - 1))) & (fw - 1)) : 0;
        if (pad2 > bodyLen - off) return false; off += pad2;
        if (count > (bodyLen - off) / fw) return false;
        const baseOff = prefix + off; off += count * fw;
        if (fk == 2) {
            if (fw != 4) return false;
            const sc = readWord(data, baseOff, 4, big);
            if (sc > 0x7fffffff) return false;
            saved = <i32>sc;
        } else if (fk == 1) {
            for (let k = 0; k < count * fw; ++k) if (data[baseOff + k] > 1) return false;
        }
        if (j == wanted && index < count) {
            val = readWord(data, baseOff + index * fw, fw, big);
            lastPosition = baseOff + index * fw;
            found = true;
        }
    }
    const left = bodyLen - off;
    const expTail = (4 - (off & 3)) & 3;
    if (!found || left != tail || (tail != 0 && tail != expTail)) return false;
    lastProjectedBits = val;
    return true;
}

export class ObservationRecord {
    private wire: Uint8Array | null = null;
    encodedSize(): i32 { const w = this.wire; return w ? w.length : SAMPLE_STATIC.length; }
    private positions: StaticArray<i32> = new StaticArray<i32>(5);
    timestamp: i64 = <i64>0;
    q: f64 = <f64>0.0;
    q_dot: f64 = <f64>0.0;
    lf_touch: f64 = <f64>0.0;
    rf_touch: f64 = <f64>0.0;

    static sample(): ObservationRecord {
        const rec = new ObservationRecord();
        rec.timestamp = <i64>(4294967302);
        rec.q = <f64>(-0.125);
        rec.q_dot = <f64>(0.5);
        rec.lf_touch = <f64>(0.25);
        rec.rf_touch = <f64>(0.75);
        return rec;
    }

    static decode(data: Uint8Array): ObservationRecord | null {
        const rec = new ObservationRecord();
        data = data.slice();
        rec.wire = data;
        if (!projectBits(data, 2, 0, 0)) return null;
        rec.positions[0] = lastPosition;
        rec.timestamp = <i64>lastProjectedBits;
        if (!projectBits(data, 2, 2, 1)) return null;
        rec.positions[1] = lastPosition;
        rec.q = reinterpret<f64>(lastProjectedBits);
        if (!projectBits(data, 2, 3, 1)) return null;
        rec.positions[2] = lastPosition;
        rec.q_dot = reinterpret<f64>(lastProjectedBits);
        if (!projectBits(data, 2, 7, 0)) return null;
        rec.positions[3] = lastPosition;
        rec.lf_touch = reinterpret<f64>(lastProjectedBits);
        if (!projectBits(data, 2, 8, 0)) return null;
        rec.positions[4] = lastPosition;
        rec.rf_touch = reinterpret<f64>(lastProjectedBits);
        return rec;
    }

    encode(out: Uint8Array): i32 {
        const frame = this.wire;
        const size = this.encodedSize();
        if (out.length < size) return -1;
        if (frame) out.set(frame!);
        else for (let i = 0; i < size; ++i) out[i] = unchecked(SAMPLE_STATIC[i]);
        const at0 = frame ? this.positions[0] : 8;
        { const bw: u64 = <u64>this.timestamp;
          out[at0 + 0] = <u8>((bw >> 56) & 0xff);
          out[at0 + 1] = <u8>((bw >> 48) & 0xff);
          out[at0 + 2] = <u8>((bw >> 40) & 0xff);
          out[at0 + 3] = <u8>((bw >> 32) & 0xff);
          out[at0 + 4] = <u8>((bw >> 24) & 0xff);
          out[at0 + 5] = <u8>((bw >> 16) & 0xff);
          out[at0 + 6] = <u8>((bw >> 8) & 0xff);
          out[at0 + 7] = <u8>((bw >> 0) & 0xff);
        }
        const at1 = frame ? this.positions[1] : 28;
        { const bw: u64 = reinterpret<u64>(this.q);
          out[at1 + 0] = <u8>((bw >> 56) & 0xff);
          out[at1 + 1] = <u8>((bw >> 48) & 0xff);
          out[at1 + 2] = <u8>((bw >> 40) & 0xff);
          out[at1 + 3] = <u8>((bw >> 32) & 0xff);
          out[at1 + 4] = <u8>((bw >> 24) & 0xff);
          out[at1 + 5] = <u8>((bw >> 16) & 0xff);
          out[at1 + 6] = <u8>((bw >> 8) & 0xff);
          out[at1 + 7] = <u8>((bw >> 0) & 0xff);
        }
        const at2 = frame ? this.positions[2] : 44;
        { const bw: u64 = reinterpret<u64>(this.q_dot);
          out[at2 + 0] = <u8>((bw >> 56) & 0xff);
          out[at2 + 1] = <u8>((bw >> 48) & 0xff);
          out[at2 + 2] = <u8>((bw >> 40) & 0xff);
          out[at2 + 3] = <u8>((bw >> 32) & 0xff);
          out[at2 + 4] = <u8>((bw >> 24) & 0xff);
          out[at2 + 5] = <u8>((bw >> 16) & 0xff);
          out[at2 + 6] = <u8>((bw >> 8) & 0xff);
          out[at2 + 7] = <u8>((bw >> 0) & 0xff);
        }
        const at3 = frame ? this.positions[3] : 132;
        { const bw: u64 = reinterpret<u64>(this.lf_touch);
          out[at3 + 0] = <u8>((bw >> 56) & 0xff);
          out[at3 + 1] = <u8>((bw >> 48) & 0xff);
          out[at3 + 2] = <u8>((bw >> 40) & 0xff);
          out[at3 + 3] = <u8>((bw >> 32) & 0xff);
          out[at3 + 4] = <u8>((bw >> 24) & 0xff);
          out[at3 + 5] = <u8>((bw >> 16) & 0xff);
          out[at3 + 6] = <u8>((bw >> 8) & 0xff);
          out[at3 + 7] = <u8>((bw >> 0) & 0xff);
        }
        const at4 = frame ? this.positions[4] : 140;
        { const bw: u64 = reinterpret<u64>(this.rf_touch);
          out[at4 + 0] = <u8>((bw >> 56) & 0xff);
          out[at4 + 1] = <u8>((bw >> 48) & 0xff);
          out[at4 + 2] = <u8>((bw >> 40) & 0xff);
          out[at4 + 3] = <u8>((bw >> 32) & 0xff);
          out[at4 + 4] = <u8>((bw >> 24) & 0xff);
          out[at4 + 5] = <u8>((bw >> 16) & 0xff);
          out[at4 + 6] = <u8>((bw >> 8) & 0xff);
          out[at4 + 7] = <u8>((bw >> 0) & 0xff);
        }
        return size;
    }
}

export class DriverEnvelope {
    static encodeCommand(seq: u64, payload: Uint8Array, out: Uint8Array): i32 {
        const need = 8 + payload.length;
        if (out.length < need) return -1;
        for (let i = 0; i < 8; ++i) out[i] = <u8>((seq >> (<u64>(i * 8))) & 0xff);
        for (let i = 0; i < payload.length; ++i) out[8 + i] = payload[i];
        return need;
    }

    static decodeFeedbackSeq(frame: Uint8Array): u64 {
        if (frame.length < 8) return 0;
        let seq: u64 = 0;
        for (let i = 0; i < 8; ++i) seq |= (<u64>frame[i]) << (<u64>(i * 8));
        return seq;
    }

    static decodeFeedbackPayload(frame: Uint8Array): Uint8Array | null {
        if (frame.length < 8) return null;
        const out = new Uint8Array(frame.length - 8);
        for (let i = 0; i < out.length; ++i) out[i] = frame[8 + i];
        return out;
    }
}

export class IoResult {
    status: u32;
    written: i32;
    constructor(status: u32, written: i32) { this.status = status; this.written = written; }
}

export class RobotClient {
    memoryIndex: u32;
    capability: u64;
    lastStatus: u32 = 0;
    lastWritten: i32 = 0;

    constructor(memoryIndex: u32 = 0, capability: u64 = 0) {
        this.memoryIndex = memoryIndex;
        this.capability = capability;
    }

    version(): u32 { return rawVersion(); }
    profile(): u32 { return rawProfile(); }

    private readWritten(wBuf: Uint8Array): i32 {
        let w: u64 = 0;
        for (let i = 0; i < 8; ++i) w |= (<u64>wBuf[i]) << (<u64>(i * 8));
        return <i32>w;
    }

    encodeWire(typeId: u32, bigEndian: bool, src: Uint8Array, dst: Uint8Array): i32 {
        const s = src.length > 0 ? src : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        const sel: u64 = (<u64>typeId) | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0);
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return -22; }
        const st = rawEncode(sel, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>src.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return st == 0 ? this.lastWritten : -(<i32>st);
    }

    decodeWire(typeId: u32, rmwBuffer: bool, src: Uint8Array, dst: Uint8Array): i32 {
        const s = src.length > 0 ? src : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        const sel: u64 = (<u64>typeId) | (rmwBuffer ? RMW_BUFFER_FLAG : 0);
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return -22; }
        const st = rawDecode(sel, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>src.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return st == 0 ? this.lastWritten : -(<i32>st);
    }

    feedbackSubmitIo(req: Uint8Array, dst: Uint8Array): IoResult {
        const s = req.length > 0 ? req : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        const st = rawFeedbackSubmit(this.capability, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>req.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return new IoResult(st, this.lastWritten);
    }

    feedbackSubmit(req: Uint8Array, dst: Uint8Array): i32 {
        const r = this.feedbackSubmitIo(req, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }

    feedbackTakeIo(req: Uint8Array, dst: Uint8Array): IoResult {
        const s = req.length > 0 ? req : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        const st = rawFeedbackTake(this.capability, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>req.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return new IoResult(st, this.lastWritten);
    }

    feedbackTake(req: Uint8Array, dst: Uint8Array): i32 {
        const r = this.feedbackTakeIo(req, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }

    commandSubmitIo(req: Uint8Array, dst: Uint8Array): IoResult {
        const s = req.length > 0 ? req : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        const st = rawCommandSubmit(this.capability, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>req.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return new IoResult(st, this.lastWritten);
    }

    commandSubmit(req: Uint8Array, dst: Uint8Array): i32 {
        const r = this.commandSubmitIo(req, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }

    commandResultIo(req: Uint8Array, dst: Uint8Array): IoResult {
        const s = req.length > 0 ? req : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        const st = rawCommandResult(this.capability, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>req.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return new IoResult(st, this.lastWritten);
    }

    commandResult(req: Uint8Array, dst: Uint8Array): i32 {
        const r = this.commandResultIo(req, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }

    decodeObservation(data: Uint8Array): ObservationRecord | null { return ObservationRecord.decode(data); }
    encodeObservation(rec: ObservationRecord, out: Uint8Array): i32 { return rec.encode(out); }
    submitCommandSeqIo(seq: u64, payload: Uint8Array, dst: Uint8Array): IoResult {
        const env = new Uint8Array(8 + payload.length);
        const n = DriverEnvelope.encodeCommand(seq, payload, env);
        if (n <= 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        return this.commandSubmitIo(env, dst);
    }
    submitFeedbackSeqIo(seq: u64, payload: Uint8Array, dst: Uint8Array): IoResult {
        const env = new Uint8Array(8 + payload.length);
        const n = DriverEnvelope.encodeCommand(seq, payload, env);
        if (n <= 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        return this.feedbackSubmitIo(env, dst);
    }
    submitCommandSeq(seq: u64, payload: Uint8Array, dst: Uint8Array): i32 {
        const r = this.submitCommandSeqIo(seq, payload, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
    submitFeedbackSeq(seq: u64, payload: Uint8Array, dst: Uint8Array): i32 {
        const r = this.submitFeedbackSeqIo(seq, payload, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
    encodeObservationWire(rec: ObservationRecord, typeId: u32, bigEndian: bool, dst: Uint8Array): i32 {
        const raw = new Uint8Array(rec.encodedSize());
        const n = rec.encode(raw);
        if (n <= 0) { this.lastStatus = 22; return -22; }
        return this.encodeWire(typeId, bigEndian, raw, dst);
    }
}

export const DOMAIN_DOF: i32 = 32;
export const DOMAIN_CONTROL_HZ: i32 = 500;
export const FOURIER_FSM_PASSIVE: i32 = 0;
export const FOURIER_FSM_STAND_UP: i32 = 1;
export const FOURIER_FSM_WALK: i32 = 2;
export const FOURIER_FSM_RL_CONTROL: i32 = 10;
export const FOURIER_PD_LOW_LEVEL: i32 = 1;
export const FOURIER_HAND_LEFT: i32 = 0;
export const FOURIER_HAND_RIGHT: i32 = 1;
export const FOURIER_UPPER_ACTIVE: i32 = 1;

function readI32Le(b: Uint8Array, off: i32): i32 {
    const u: u32 = (<u32>b[off]) | ((<u32>b[off + 1]) << 8) | ((<u32>b[off + 2]) << 16) | ((<u32>b[off + 3]) << 24);
    return <i32>u;
}
function writeI32Le(b: Uint8Array, off: i32, v: i32): void {
    const u: u32 = <u32>v;
    b[off] = <u8>(u & 0xff); b[off + 1] = <u8>((u >> 8) & 0xff);
    b[off + 2] = <u8>((u >> 16) & 0xff); b[off + 3] = <u8>((u >> 24) & 0xff);
}

export class FourierFsmStateCmd {
    static readonly MAGIC: i32 = 1464995073;
    fsmStateCode: i32 = 2;
    upperModeCode: i32 = 1;
    vxCmdMmS: i32 = 500;
    vyawMradS: i32 = 0;
    safetyStandBit: i32 = 1;
    static sample(): FourierFsmStateCmd { return new FourierFsmStateCmd(); }
    validate(): bool {
        if (this.fsmStateCode < 0 || this.fsmStateCode > 12) return false;
        if (this.upperModeCode < 0 || this.upperModeCode > 4) return false;
        if (this.vxCmdMmS < -1500 || this.vxCmdMmS > 2000) return false;
        if (this.vyawMradS < -1500 || this.vyawMradS > 1500) return false;
        if (this.safetyStandBit < 0 || this.safetyStandBit > 1) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, FourierFsmStateCmd.MAGIC);
        writeI32Le(out, 4, this.fsmStateCode);
        writeI32Le(out, 8, this.upperModeCode);
        writeI32Le(out, 12, this.vxCmdMmS);
        writeI32Le(out, 16, this.vyawMradS);
        writeI32Le(out, 20, this.safetyStandBit);
        return 24;
    }
    static decode(data: Uint8Array): FourierFsmStateCmd | null {
        if (data.length != 24 || readI32Le(data, 0) != FourierFsmStateCmd.MAGIC) return null;
        const r = new FourierFsmStateCmd();
        r.fsmStateCode = readI32Le(data, 4);
        r.upperModeCode = readI32Le(data, 8);
        r.vxCmdMmS = readI32Le(data, 12);
        r.vyawMradS = readI32Le(data, 16);
        r.safetyStandBit = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class FourierWholeBodyPdCmd {
    static readonly MAGIC: i32 = 1464995074;
    bodySegmentCode: i32 = 0;
    jointIndex: i32 = 5;
    qDesMrad: i32 = 250;
    dqDesMradS: i32 = 400;
    kpGainMilli: i32 = 120000;
    static sample(): FourierWholeBodyPdCmd { return new FourierWholeBodyPdCmd(); }
    validate(): bool {
        if (this.bodySegmentCode < 0 || this.bodySegmentCode > 4) return false;
        if (this.jointIndex < 0 || this.jointIndex > 31) return false;
        if (this.qDesMrad < -3142 || this.qDesMrad > 3142) return false;
        if (this.dqDesMradS < -8000 || this.dqDesMradS > 8000) return false;
        if (this.kpGainMilli < 0 || this.kpGainMilli > 600000) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, FourierWholeBodyPdCmd.MAGIC);
        writeI32Le(out, 4, this.bodySegmentCode);
        writeI32Le(out, 8, this.jointIndex);
        writeI32Le(out, 12, this.qDesMrad);
        writeI32Le(out, 16, this.dqDesMradS);
        writeI32Le(out, 20, this.kpGainMilli);
        return 24;
    }
    static decode(data: Uint8Array): FourierWholeBodyPdCmd | null {
        if (data.length != 24 || readI32Le(data, 0) != FourierWholeBodyPdCmd.MAGIC) return null;
        const r = new FourierWholeBodyPdCmd();
        r.bodySegmentCode = readI32Le(data, 4);
        r.jointIndex = readI32Le(data, 8);
        r.qDesMrad = readI32Le(data, 12);
        r.dqDesMradS = readI32Le(data, 16);
        r.kpGainMilli = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class FourierDexHandCmd {
    static readonly MAGIC: i32 = 1464995075;
    handSideCode: i32 = 1;
    fingerIdx: i32 = 0;
    anglePermille: i32 = 650;
    forceCapMn: i32 = 6000;
    speedPermille: i32 = 500;
    static sample(): FourierDexHandCmd { return new FourierDexHandCmd(); }
    validate(): bool {
        if (this.handSideCode < 0 || this.handSideCode > 1) return false;
        if (this.fingerIdx < 0 || this.fingerIdx > 5) return false;
        if (this.anglePermille < 0 || this.anglePermille > 1000) return false;
        if (this.forceCapMn < 200 || this.forceCapMn > 20000) return false;
        if (this.speedPermille < 10 || this.speedPermille > 1000) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, FourierDexHandCmd.MAGIC);
        writeI32Le(out, 4, this.handSideCode);
        writeI32Le(out, 8, this.fingerIdx);
        writeI32Le(out, 12, this.anglePermille);
        writeI32Le(out, 16, this.forceCapMn);
        writeI32Le(out, 20, this.speedPermille);
        return 24;
    }
    static decode(data: Uint8Array): FourierDexHandCmd | null {
        if (data.length != 24 || readI32Le(data, 0) != FourierDexHandCmd.MAGIC) return null;
        const r = new FourierDexHandCmd();
        r.handSideCode = readI32Le(data, 4);
        r.fingerIdx = readI32Le(data, 8);
        r.anglePermille = readI32Le(data, 12);
        r.forceCapMn = readI32Le(data, 16);
        r.speedPermille = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class FourierAuroraTelemetry {
    static readonly MAGIC: i32 = 1464995076;
    fsmStateCode: i32 = 2;
    baseVxMmS: i32 = 495;
    jointQMrad: i32 = 248;
    imuPitchMrad: i32 = 15;
    battSocPct: i32 = 91;
    static sample(): FourierAuroraTelemetry { return new FourierAuroraTelemetry(); }
    validate(): bool {
        if (this.fsmStateCode < 0 || this.fsmStateCode > 12) return false;
        if (this.baseVxMmS < -2000 || this.baseVxMmS > 2500) return false;
        if (this.jointQMrad < -3142 || this.jointQMrad > 3142) return false;
        if (this.imuPitchMrad < -1570 || this.imuPitchMrad > 1570) return false;
        if (this.battSocPct < 0 || this.battSocPct > 100) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, FourierAuroraTelemetry.MAGIC);
        writeI32Le(out, 4, this.fsmStateCode);
        writeI32Le(out, 8, this.baseVxMmS);
        writeI32Le(out, 12, this.jointQMrad);
        writeI32Le(out, 16, this.imuPitchMrad);
        writeI32Le(out, 20, this.battSocPct);
        return 24;
    }
    static decode(data: Uint8Array): FourierAuroraTelemetry | null {
        if (data.length != 24 || readI32Le(data, 0) != FourierAuroraTelemetry.MAGIC) return null;
        const r = new FourierAuroraTelemetry();
        r.fsmStateCode = readI32Le(data, 4);
        r.baseVxMmS = readI32Le(data, 8);
        r.jointQMrad = readI32Le(data, 12);
        r.imuPitchMrad = readI32Le(data, 16);
        r.battSocPct = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class FourierFsmLifecycleClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    setAuroraFsmStateIo(cmd: FourierFsmStateCmd, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitCommandSeqIo(seq, wire, dst);
    }
    setAuroraFsmState(cmd: FourierFsmStateCmd, dst: Uint8Array): i32 {
        const r = this.setAuroraFsmStateIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export class FourierWholeBodyPdClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    setJointPdCommandIo(cmd: FourierWholeBodyPdCmd, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitCommandSeqIo(seq, wire, dst);
    }
    setJointPdCommand(cmd: FourierWholeBodyPdCmd, dst: Uint8Array): i32 {
        const r = this.setJointPdCommandIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export class FourierDexHandClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    setDexHandFingersIo(cmd: FourierDexHandCmd, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitCommandSeqIo(seq, wire, dst);
    }
    setDexHandFingers(cmd: FourierDexHandCmd, dst: Uint8Array): i32 {
        const r = this.setDexHandFingersIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export class FourierAuroraTelemetryClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    decodeAuroraStateIo(cmd: FourierAuroraTelemetry, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitFeedbackSeqIo(seq, wire, dst);
    }
    decodeAuroraState(cmd: FourierAuroraTelemetry, dst: Uint8Array): i32 {
        const r = this.decodeAuroraStateIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export const MUJOCO_SUBMIT_BYTES: i32 = 288;
export const MUJOCO_RESULT_BYTES: i32 = 40;
export const MUJOCO_STATUS_OUT_OF_RANGE: u64 = 13;
export const MUJOCO_NQ: i32 = 30;
export const MUJOCO_NV: i32 = 29;
export const MUJOCO_NU: i32 = 23;
export const MUJOCO_DIRECT_STEPS: i32 = 128;
function nativeMethodChunk(idx: i32): string {
    if (idx == 0) return ",AuroraClient::Init,AuroraClient::SetFsmState,AuroraClient::GetFsmState,AuroraClient::SetVelocityCommand,AuroraClient::SetJointPosition,AuroraClient::SetJointPd,AuroraClient::SetUpperBodyMode,AuroraClient::GetJointPosition,AuroraClient::GetJointVelocity,AuroraClient::GetJointEffort,AuroraClient::GetBaseRpy,AuroraClient::GetBaseOmega,AuroraClient::SetDexHand,AuroraClient::GetDexHandState,AuroraClient::Close,AuroraClient::GetBatteryState,";
    return "";
}
function nativeGroupChunk(idx: i32): string {
    if (idx == 0) return ",fourier_aurora,lcm_wire,";
    return "";
}
export function hasNativeMethod(name: string): bool {
    if (name.length == 0 || name.indexOf(",") >= 0) return false;
    const needle = "," + name + ",";
    for (let i: i32 = 0; i < 1; i++) { if (nativeMethodChunk(i).indexOf(needle) >= 0) return true; }
    return false;
}
export function hasNativeGroup(name: string): bool {
    if (name.length == 0 || name.indexOf(",") >= 0) return false;
    const needle = "," + name + ",";
    for (let i: i32 = 0; i < 1; i++) { if (nativeGroupChunk(i).indexOf(needle) >= 0) return true; }
    return false;
}
const MUJOCO_SUBMIT_TEMPLATE_288: StaticArray<u8> = [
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
];
function writeU64Le(b: Uint8Array, off: i32, v: u64): void {
    for (let i: i32 = 0; i < 8; i++) b[off + i] = <u8>((v >> (<u64>(i * 8))) & 0xff);
}
function readU64Le(b: Uint8Array, off: i32): u64 {
    let r: u64 = 0;
    for (let i: i32 = 0; i < 8; i++) r |= (<u64>b[off + i]) << (<u64>(i * 8));
    return r;
}
export class MujocoDriverResult {
    remoteStatus: u64;
    bodyLen: u64;
    echoedSeq: u64;
    constructor(remoteStatus: u64, bodyLen: u64, echoedSeq: u64) {
        this.remoteStatus = remoteStatus; this.bodyLen = bodyLen; this.echoedSeq = echoedSeq;
    }
}
export function mujocoAdmitTargetMrad(angleMrad: i32): bool {
    return angleMrad >= -1000 && angleMrad <= 1000;
}
export function mujocoComputePdMilli(targetMrad: i32, qposMrad: i32, qvelMradS: i32): i32 {
    const diff: i64 = <i64>targetMrad - <i64>qposMrad;
    const num: i64 = (<i64>2000) * diff - (<i64>100) * <i64>qvelMradS;
    const q: i64 = num / (<i64>1000);
    if (q > 1000) return 1000;
    if (q < -1000) return -1000;
    return <i32>q;
}
export function mujocoEncodeDriverSubmit(seq: u64, deadlineNs: u64, angleMrad: i32, out: Uint8Array): i32 {
    if (out.length < 288 || !mujocoAdmitTargetMrad(angleMrad)) return -1;
    for (let i: i32 = 0; i < 288; i++) out[i] = unchecked(MUJOCO_SUBMIT_TEMPLATE_288[i]);
    writeU64Le(out, 0, seq);
    writeU64Le(out, 8, deadlineNs);
    writeU64Le(out, 32, seq);
    const bits: u64 = reinterpret<u64>((<f64>angleMrad) / 1000.0);
    writeU64Le(out, 256, bits);
    writeU64Le(out, 280, deadlineNs);
    return 288;
}
export function mujocoDecodeDriverResult(frame: Uint8Array): MujocoDriverResult | null {
    if (frame.length < 24) return null;
    return new MujocoDriverResult(readU64Le(frame, 0), readU64Le(frame, 8), readU64Le(frame, 16));
}
