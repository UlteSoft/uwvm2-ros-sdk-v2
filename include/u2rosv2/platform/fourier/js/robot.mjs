/** Complete QuickJS WasmMTE platform extension bindings and RobotClient for fourier. */
import * as obs from "./observation.mjs";

export const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.fourier.v1";
export const DEFAULT_VERSION = 262401;
export const DEFAULT_PROFILE_ID = 2370013281;
export const HAS_PROFILE = true;
export const HAS_RT = false;
export const BIG_ENDIAN_CDR_FLAG = 1n << 32n;
export const RMW_BUFFER_FLAG = 1n << 33n;
export const PROFILE_COUNT = 107;
export const WIRE_TYPE_COUNT = 45;
export const OFFICIAL_RECORD_COUNT = 45;
export const OFFICIAL_CONSTANT_COUNT = 13;
export const ROUTE_COUNT = 7172;
export const ROUTE_SAMPLE_COUNT = 16;
export const FEEDBACK_ROUTE_COUNT = 229;
export const COMMAND_ROUTE_COUNT = 6943;
export const RT_OP_COUNT = 0;
export const NATIVE_METHOD_COUNT = 16;

export const Profiles = Object.freeze({
    PROFILE_AURORA_CLIENT_0_1_1: 2892376631,
    PROFILE_AURORA_CLIENT_0_1_8: 2741378060,
    PROFILE_AURORA_1_3_0: 2011830247,
    PROFILE_AURORA_1_3_0_MAIN: 2376261751,
    PROFILE_AURORA_4_0_6: 3978289731,
    PROFILE_AURORA_4_0_6_INTEGRATION: 4240708892,
    PROFILE_AURORA_4_1_0: 2353235662,
    PROFILE_AURORA_4_1_1: 2370013281,
    PROFILE_AURORA_4_1_1_PREMERGE: 3803469215,
    PROFILE_DEXHAND_0_2_2: 2943553531,
    PROFILE_DEXHAND_0_2_4: 3044219245,
    PROFILE_DHX_0_0_2: 1420821209,
    PROFILE_DYNALINK_GR1_0_0_0: 1436029982,
    PROFILE_DYNALINK_GR2_0_0_0: 1218649427,
    PROFILE_DYNALINK_M4_0_0_0: 1017925311,
    PROFILE_DYNALINK_N1_4_0_0: 3786196247,
    PROFILE_FSA_CPP_2_0_0_2: 1514622335,
    PROFILE_FSA_CPP_3_0_0_15: 411255628,
    PROFILE_FSA_0_1_1: 578879137,
    PROFILE_FSA_0_2_4: 3668693491,
    PROFILE_FSA_0_2_6: 3702248729,
    PROFILE_FSA_0_2_7: 3685471110,
    PROFILE_FSA_0_2_8: 3870024919,
    PROFILE_FSA_0_2_9: 3853247300,
    PROFILE_FSA_0_3_1: 4174293867,
    PROFILE_FSA_0_3_10: 139968577,
    PROFILE_FSA_0_3_11: 123190958,
    PROFILE_FSA_0_3_12: 106413339,
    PROFILE_FSA_0_3_13: 89635720,
    PROFILE_FSA_0_3_14: 207079053,
    PROFILE_FSA_0_3_15: 190301434,
    PROFILE_FSA_0_3_16: 173523815,
    PROFILE_FSA_0_3_17: 156746196,
    PROFILE_FSA_0_3_2: 4191071486,
    PROFILE_FSA_0_3_3: 4207849105,
    PROFILE_FSA_0_3_6: 4258181962,
    PROFILE_FSA_0_3_7: 4274959581,
    PROFILE_FSA_0_3_8: 4023295296,
    PROFILE_FSA_0_3_9: 4040072915,
    PROFILE_GRX_CLIENT_0_1_0: 2637727115,
    PROFILE_GRX_CLIENT_0_1_1: 2620949496,
    PROFILE_GRX_CLIENT_0_1_1_RC_3: 3537502543,
    PROFILE_GRX_CLIENT_0_1_1_RC_6: 3453614448,
    PROFILE_GRX_CLIENT_0_1_2: 2671282353,
    PROFILE_GRX_CLIENT_0_1_3: 2654504734,
    PROFILE_GRX_CLIENT_0_1_4: 2704837591,
    PROFILE_GRX_CLIENT_0_1_5: 2688059972,
    PROFILE_GRX_CLIENT_0_2_0_DEVEL: 2570195493,
    PROFILE_GRX_CLIENT_0_2_0_MAIN: 4250951320,
    PROFILE_GRX_CLIENT_0_2_0A1: 2055065136,
    PROFILE_GRX_CLIENT_0_2_0A3: 2088620374,
    PROFILE_GRX_CLIENT_0_2_0A4: 2138953231,
    PROFILE_GRX_CLIENT_0_2_0A5: 2122175612,
    PROFILE_GRX_CLIENT_0_2_0A6: 2172508469,
    PROFILE_GRX_CLIENT_0_2_0A7: 2155730850,
    PROFILE_GRX_CLIENT_0_2_0A8: 2206063707,
    PROFILE_GRX_DDS_0_1_0B0: 89502285,
    PROFILE_GRX_DDS_0_1_2B0: 3666791687,
    PROFILE_GRX_DDS_0_1_3B0: 3818782136,
    PROFILE_GRX_DDS_0_1_4B0: 1216222561,
    PROFILE_GRX_DDS_0_1_5B0: 3795812666,
    PROFILE_GRX_DDS_0_1_6B0: 2645976731,
    PROFILE_GRX_DDS_0_1_7B0: 660877708,
    PROFILE_GRX_DDS_0_1_8B0: 2353285429,
    PROFILE_GRX_DDS_0_1_9B0: 627565646,
    PROFILE_GRX_DDS_0_2_1A0: 2549930728,
    PROFILE_GRX_DDS_0_2_2A0: 1206630649,
    PROFILE_GRX_DDS_0_2_3A0: 986543986,
    PROFILE_GRX_DDS_0_2_3B0: 885731177,
    PROFILE_GRX_DDS_0_2_4A0: 1643297115,
    PROFILE_GRX_DDS_0_2_4B0: 3488290752,
    PROFILE_GRX_DDS_0_2_5_DEV1: 3026990059,
    PROFILE_GRX_DDS_0_2_5B0: 1178422479,
    PROFILE_GRX_DDS_0_2_6_DEV1: 3331445604,
    PROFILE_GRX_DDS_0_2_6_DEV2: 3381778461,
    PROFILE_GRX_DDS_0_2_6B0: 2328258414,
    PROFILE_GRX_DDS_0_2_7A0: 2007358942,
    PROFILE_GRX_DDS_0_2_7B0: 1906546133,
    PROFILE_GRX_DDS_0_2_8_DEV1: 962966290,
    PROFILE_GRX_DDS_0_2_8A0: 2622535367,
    PROFILE_GRX_DDS_0_2_8B0: 172561708,
    PROFILE_GRX_DEPLOY_0_0_0: 1209231448,
    PROFILE_NOETIC_0_0_0: 2478883527,
    PROFILE_NOETIC_0_0_0_FEATURE_STAND: 3090560993,
    PROFILE_ROCS_1_1_3: 2261680913,
    PROFILE_ROCS_1_1_4: 2278458532,
    PROFILE_ROCS_1_2_0: 341653109,
    PROFILE_ROCS_1_2_1: 324875490,
    PROFILE_ROCS_1_2_2: 308097871,
    PROFILE_ROCS_1_2_3: 291320252,
    PROFILE_ROCS_1_2_4: 274542633,
    PROFILE_ROCS_1_2_6: 240987395,
    PROFILE_ROCS_1_2_7: 224209776,
    PROFILE_ROCS_1_2_8: 475874061,
    PROFILE_ROCS_1_3_0: 2910900622,
    PROFILE_ROCS_1_3_1: 2927678241,
    PROFILE_ROCS_1_3_10: 3318498243,
    PROFILE_ROCS_1_3_11: 3301720624,
    PROFILE_ROCS_1_3_2: 2877345384,
    PROFILE_ROCS_1_3_3: 2894123003,
    PROFILE_ROCS_1_3_4: 2978011098,
    PROFILE_ROCS_1_3_5: 2994788717,
    PROFILE_ROCS_1_3_6: 2944455860,
    PROFILE_ROCS_1_3_7: 2961233479,
    PROFILE_ROCS_1_3_8: 2776679670,
    PROFILE_ROCS_1_3_9: 2793457289,
    PROFILE_WEBOTS_0_0_1: 2437704512,
});

export const WireTypes = Object.freeze({
    WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE_RESULT: 55612778,
    WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND: 266683178,
    WIRE_TYPE_FOURIER_AURORA_MSG_LEASERESULT: 291363906,
    WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES_RESULT: 330320585,
    WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODEENTRY: 365132990,
    WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND_RESULT: 439292324,
    WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTMATCHSTATUS: 533032029,
    WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND_RESULT: 576723152,
    WIRE_TYPE_FOURIER_AURORA_MSG_MESSAGEHEADER: 769455799,
    WIRE_TYPE_FOURIER_BRIDGE_MSG_RESULT: 869664793,
    WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE_RESULT: 995209720,
    WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA: 1180376929,
    WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES: 1188020143,
    WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANSTATEENTRY: 1201726192,
    WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA: 1260248895,
    WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE: 1520577427,
    WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND: 1602578552,
    WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE: 1616528380,
    WIRE_TYPE_FOURIER_AURORA_MSG_ROBOTINFO: 1764886989,
    WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLLERPARAM: 1799113704,
    WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA_RESULT: 1983510070,
    WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATEENTRY: 2112844464,
    WIRE_TYPE_FOURIER_AURORA_MSG_STATEINFO: 2245434116,
    WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE: 2283311854,
    WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPSTATE: 2375212114,
    WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANCOMMAND: 2486149816,
    WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE: 2565791024,
    WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND_RESULT: 2728161305,
    WIRE_TYPE_FOURIER_AURORA_MSG_OPERATIONRESULT: 2734410941,
    WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND: 2788916863,
    WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE_RESULT: 2954359500,
    WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND: 3088926404,
    WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA_RESULT: 3236017369,
    WIRE_TYPE_FOURIER_AURORA_MSG_GROUPOVERRIDEPARAM: 3236428031,
    WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTSTATUS: 3326552388,
    WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND_RESULT: 3355762774,
    WIRE_TYPE_FOURIER_AURORA_MSG_CONNECTIONOPTIONS: 3577675531,
    WIRE_TYPE_FOURIER_AURORA_MSG_LEASEOPTION: 3627151910,
    WIRE_TYPE_FOURIER_AURORA_MSG_AUTHORITYRESOURCESTATUS: 4017605162,
    WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE_RESULT: 4069950077,
    WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA_RESULT: 4158059459,
    WIRE_TYPE_FOURIER_AURORA_MSG_JOINTCOMMAND: 4186617398,
    WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPCOMMAND: 4189478350,
    WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA: 4255332106,
    WIRE_TYPE_FOURIER_BRIDGE_MSG_ARGUMENTS: 4294830324,
});

export const OfficialConstants = Object.freeze({
    CONST_FOURIER_FSMSTATE_PASSIVE: 0,
    CONST_FOURIER_FSMSTATE_PD_STAND: 1,
    CONST_FOURIER_FSMSTATE_WALK: 2,
    CONST_FOURIER_FSMSTATE_RL_LOCOMOTION: 10,
    CONST_FOURIER_UPPERBODYMODE_IDLE: 0,
    CONST_FOURIER_UPPERBODYMODE_ACTUATED: 1,
    CONST_FOURIER_HANDSIDE_LEFT: 0,
    CONST_FOURIER_HANDSIDE_RIGHT: 1,
    CONST_FOURIER_CONTROLMODE_TORQUE: 0,
    CONST_FOURIER_CONTROLMODE_VELOCITY: 1,
    CONST_FOURIER_CONTROLMODE_POSITION: 2,
    CONST_FOURIER_CONTROLMODE_PD_IMPEDANCE: 3,
    CONST_FOURIER_AURORASTATUS_OK: 0,
});

export const OFFICIAL_RECORDS = Object.freeze([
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
]);
export const ROUTES = Object.freeze([
    "/aurora_state", "/base_data_pub", "/contact_data_pub", "/dds/aurora_state",
    "/dds/base_data_pub", "/dds/contact_data_pub", "/fourier_aurora_client/AuroraClient/get_base_data", "/fourier_aurora_client/AuroraClient/get_cartesian_state",
    "/fourier_aurora_client/AuroraClient/get_contact_data", "/fourier_aurora_client/AuroraClient/get_fsm_state", "/fourier_aurora_client/AuroraClient/get_group_state", "/fourier_aurora_client/AuroraClient/close",
    "/fourier_aurora_client/AuroraClient/set_fsm_state", "/fourier_aurora_client/AuroraClient/set_joint_positions", "/fourier_aurora_client/AuroraClient/set_motor_cfg", "/fourier_aurora_client/AuroraClient/set_stand_pose"
]);
export const FEEDBACK_ROUTES = Object.freeze([
    "/aurora_state", "/base_data_pub", "/contact_data_pub", "/dds/aurora_state",
    "/dds/base_data_pub", "/dds/contact_data_pub"
]);
export const COMMAND_ROUTES = Object.freeze([
    "/fourier_aurora_client/AuroraClient/get_base_data", "/fourier_aurora_client/AuroraClient/get_cartesian_state", "/fourier_aurora_client/AuroraClient/get_contact_data", "/fourier_aurora_client/AuroraClient/get_fsm_state",
    "/fourier_aurora_client/AuroraClient/get_group_state", "/fourier_aurora_client/AuroraClient/close", "/fourier_aurora_client/AuroraClient/set_fsm_state", "/fourier_aurora_client/AuroraClient/set_joint_positions",
    "/fourier_aurora_client/AuroraClient/set_motor_cfg", "/fourier_aurora_client/AuroraClient/set_stand_pose"
]);
export const RT_OPERATIONS = Object.freeze({
});
const OFFICIAL_RECORD_SET = new Set(OFFICIAL_RECORDS);
const ROUTE_SET = new Set(ROUTES);
const FEEDBACK_ROUTE_SET = new Set(FEEDBACK_ROUTES);
const COMMAND_ROUTE_SET = new Set(COMMAND_ROUTES);
export function hasOfficialRecord(name) { return OFFICIAL_RECORD_SET.has(name); }
export function hasRoute(endpoint) { return ROUTE_SET.has(endpoint); }
export function routeRole(endpoint) { return FEEDBACK_ROUTE_SET.has(endpoint) ? "feedback" : (COMMAND_ROUTE_SET.has(endpoint) ? "command" : null); }
function _asU64(v) { return (typeof v === "bigint" && v >= 0n && v <= 0xffffffffffffffffn) || (typeof v === "number" && Number.isSafeInteger(v) && v >= 0) ? BigInt(v) : null; }
export function agpPageCount(totalLen, pageCap) { const tl = _asU64(totalLen); const pc = _asU64(pageCap); return (tl === null || pc === null || tl === 0n || pc === 0n || pc > 0xffffffffn) ? 0n : (tl - 1n) / pc + 1n; }
export function rtOpName(typeId) { return Object.prototype.hasOwnProperty.call(RT_OPERATIONS, typeId) ? RT_OPERATIONS[typeId] : null; }

const _dummyBuf1 = new ArrayBuffer(1);
const _wBuf8 = new ArrayBuffer(8);
const _wU8 = new Uint8Array(_wBuf8);
const _wView8 = new DataView(_wBuf8);

export class AgpPage {
    static encode(flags, totalLen, pageOffset, payload, out) {
        if (payload != null && !(payload instanceof Uint8Array)) return -1;
        if (!Number.isInteger(flags) || flags < 0 || flags > 0xffffffff) return -1;
        const pay = payload instanceof Uint8Array ? payload : null;
        const plen = pay ? pay.length : 0;
        if (!Number.isInteger(pageOffset) || pageOffset < 0 || pageOffset > 0xffffffff) return -1;
        const tl = _asU64(totalLen);
        if (tl === null) return -1;
        const off = pageOffset >>> 0;
        if (BigInt(off) + BigInt(plen) > tl) return -1;
        const need = 24 + plen;
        if (!(out instanceof Uint8Array) || out.length < need) return -1;
        out[0] = 0x41; out[1] = 0x47; out[2] = 0x50; out[3] = 0x01;
        const fl = flags >>> 0;
        out[4] = fl & 0xff; out[5] = (fl >>> 8) & 0xff; out[6] = (fl >>> 16) & 0xff; out[7] = (fl >>> 24) & 0xff;
        _wView8.setBigUint64(0, tl, true);
        out[8] = _wU8[0]; out[9] = _wU8[1]; out[10] = _wU8[2]; out[11] = _wU8[3];
        out[12] = _wU8[4]; out[13] = _wU8[5]; out[14] = _wU8[6]; out[15] = _wU8[7];
        out[16] = off & 0xff; out[17] = (off >>> 8) & 0xff; out[18] = (off >>> 16) & 0xff; out[19] = (off >>> 24) & 0xff;
        const pl = plen >>> 0;
        out[20] = pl & 0xff; out[21] = (pl >>> 8) & 0xff; out[22] = (pl >>> 16) & 0xff; out[23] = (pl >>> 24) & 0xff;
        if (pay && plen > 0) out.set(pay, 24);
        return need;
    }
    static decode(frame) {
        if (!(frame instanceof Uint8Array) || frame.length < 24 || frame[0] !== 0x41 || frame[1] !== 0x47 || frame[2] !== 0x50 || frame[3] !== 0x01) return null;
        const flags = (frame[4] | (frame[5] << 8) | (frame[6] << 16) | (frame[7] << 24)) >>> 0;
        const lo = (frame[8] | (frame[9] << 8) | (frame[10] << 16) | (frame[11] << 24)) >>> 0;
        const hi = (frame[12] | (frame[13] << 8) | (frame[14] << 16) | (frame[15] << 24)) >>> 0;
        const totalLen = (BigInt(hi) << 32n) | BigInt(lo);
        const pageOffset = (frame[16] | (frame[17] << 8) | (frame[18] << 16) | (frame[19] << 24)) >>> 0;
        const pageLen = (frame[20] | (frame[21] << 8) | (frame[22] << 16) | (frame[23] << 24)) >>> 0;
        if (24 + pageLen !== frame.length || BigInt(pageOffset) + BigInt(pageLen) > totalLen) return null;
        return { flags, totalLen, pageOffset, pageLen, payload: frame.slice(24) };
    }
}

export const SAMPLE_FRAME = new Uint8Array([0x4a, 0xbe, 0xc5, 0x2f, 0x17, 0xed, 0xd1, 0x1f, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xc0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xe0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xd0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xe8, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00]);
const _OBS_REQS = [[0, 0], [2, 1], [3, 1], [7, 0], [8, 0]];

const _originals = new WeakMap();
export class ObservationRecord {
    constructor(init = {}) {
        this.timestamp = init.timestamp !== undefined ? init.timestamp : 4294967302n;
        this.q = init.q !== undefined ? init.q : -0.125;
        this.q_dot = init.q_dot !== undefined ? init.q_dot : 0.5;
        this.lf_touch = init.lf_touch !== undefined ? init.lf_touch : 0.25;
        this.rf_touch = init.rf_touch !== undefined ? init.rf_touch : 0.75;
    }

    static sample() {
        return new ObservationRecord();
    }

    static decode(data) {
        if (!(data instanceof Uint8Array)) return null;
        data = Uint8Array.from(data);
        const positions = [];
        const res = obs.projectBatchObs(data, _OBS_REQS, positions);
        if (!res) return null;
        const rec = Object.create(ObservationRecord.prototype);
        _originals.set(rec, {data, positions});
        rec.timestamp = res[0];
        rec.q = res[1];
        rec.q_dot = res[2];
        rec.lf_touch = res[3];
        rec.rf_touch = res[4];
        return rec;
    }

    encode(out) {
        const saved = _originals.get(this);
        const wire = saved ? saved.data : SAMPLE_FRAME;
        if (!(out instanceof Uint8Array) || out.length < wire.length) return -1;
        out.set(wire);
        const view = new DataView(out.buffer, out.byteOffset, out.byteLength);
        const [pos0, le0] = saved ? saved.positions[0] : [8, false];
        view.setBigInt64(pos0, this.timestamp, le0);
        const [pos1, le1] = saved ? saved.positions[1] : [28, false];
        view.setFloat64(pos1, this.q, le1);
        const [pos2, le2] = saved ? saved.positions[2] : [44, false];
        view.setFloat64(pos2, this.q_dot, le2);
        const [pos3, le3] = saved ? saved.positions[3] : [132, false];
        view.setFloat64(pos3, this.lf_touch, le3);
        const [pos4, le4] = saved ? saved.positions[4] : [140, false];
        view.setFloat64(pos4, this.rf_touch, le4);
        return wire.length;
    }
}

export class DriverEnvelope {
    static encodeCommand(sequence, payload, out) {
        if (payload != null && !(payload instanceof Uint8Array)) return -1;
        const p = payload instanceof Uint8Array ? payload : new Uint8Array(0);
        const need = 8 + p.length;
        if (!(out instanceof Uint8Array) || out.length < need) return -1;
        const seq = _asU64(sequence);
        if (seq === null) return -1;
        _wView8.setBigUint64(0, seq, true);
        out[0] = _wU8[0]; out[1] = _wU8[1]; out[2] = _wU8[2]; out[3] = _wU8[3];
        out[4] = _wU8[4]; out[5] = _wU8[5]; out[6] = _wU8[6]; out[7] = _wU8[7];
        out.set(p, 8);
        return need;
    }

    static decodeFeedback(frame) {
        if (!(frame instanceof Uint8Array) || frame.length < 8) return null;
        const lo = (frame[0] | (frame[1] << 8) | (frame[2] << 16) | (frame[3] << 24)) >>> 0;
        const hi = (frame[4] | (frame[5] << 8) | (frame[6] << 16) | (frame[7] << 24)) >>> 0;
        return { sequence: (BigInt(hi) << 32n) | BigInt(lo), payload: frame.slice(8) };
    }
}

const indexedOps = new Set(["fourier.wire.encode", "fourier.wire.decode", "fourier.feedback.submit", "fourier.feedback.take", "fourier.command.submit", "fourier.command.result"]);
export function callRawAt(opName, key, memory, input, size, output, capacity, written) {
    if (!Number.isInteger(memory) || memory < 0 || memory > 0xffffffff) return 22;
    for (const x of [key, input, size, output, capacity, written])
        if (typeof x !== 'bigint' || x < 0n || x > 0xffffffffffffffffn) return 22;
    if (!indexedOps.has(opName) || typeof globalThis.wros.raw[opName] !== 'function') return 22;
    return globalThis.wros.raw[opName](key, memory, input, size, output, capacity, written);
}

function callRawIo(opName, arg0, memoryIndex, src, dst) {
    if (memoryIndex !== 0) return { status: 22, written: 0 };
    const sLen = src instanceof Uint8Array ? src.byteLength : 0;
    const dLen = dst instanceof Uint8Array ? dst.byteLength : 0;
    let sBuf = _dummyBuf1;
    if (sLen > 0) { sBuf = new ArrayBuffer(sLen); new Uint8Array(sBuf).set(src); }
    const dBuf = dLen > 0 ? new ArrayBuffer(dLen) : _dummyBuf1;
    _wView8.setBigUint64(0, 0n, true);
    const fn = globalThis.wros.raw[opName];
    const st = fn(BigInt(arg0), memoryIndex >>> 0, globalThis.wros.addressOf(sBuf), BigInt(sLen), globalThis.wros.addressOf(dBuf), BigInt(dLen), globalThis.wros.addressOf(_wBuf8));
    const got = Number(_wView8.getBigUint64(0, true));
    if (st === 0 && got > 0 && dLen > 0) dst.set(new Uint8Array(dBuf, 0, Math.min(got, dLen)), 0);
    return { status: st, written: got };
}

export class RobotClient {
    constructor(memoryIndex = 0, capability = 0n) {
        if (!Number.isInteger(memoryIndex) || memoryIndex < 0 || memoryIndex > 0xffffffff) throw new RangeError('memory index');
        this.memoryIndex = memoryIndex;
        this.capability = BigInt(capability);
    }

    version() { return globalThis.wros.raw["fourier.version"](); }
    profile() { return globalThis.wros.raw["fourier.profile"](); }

    encodeWire(typeId, bigEndian, src, dst) {
        const sel = BigInt(typeId >>> 0) | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0n);
        return callRawIo("fourier.wire.encode", sel, this.memoryIndex, src, dst);
    }

    decodeWire(typeId, rmwBuffer, src, dst) {
        const sel = BigInt(typeId >>> 0) | (rmwBuffer ? RMW_BUFFER_FLAG : 0n);
        return callRawIo("fourier.wire.decode", sel, this.memoryIndex, src, dst);
    }
    feedbackSubmit(req, dst) { return callRawIo("fourier.feedback.submit", this.capability, this.memoryIndex, req, dst); }
    feedbackTake(req, dst) { return callRawIo("fourier.feedback.take", this.capability, this.memoryIndex, req, dst); }
    commandSubmit(req, dst) { return callRawIo("fourier.command.submit", this.capability, this.memoryIndex, req, dst); }
    commandResult(req, dst) { return callRawIo("fourier.command.result", this.capability, this.memoryIndex, req, dst); }
    decodeObservation(data) { return ObservationRecord.decode(data); }
    encodeObservation(rec, out) { return rec.encode(out); }
    submitCommandSeq(seq, payload, dst) {
        if (payload != null && !(payload instanceof Uint8Array)) return { status: 22, written: 0 };
        const p = payload instanceof Uint8Array ? payload : new Uint8Array(0);
        const env = new Uint8Array(8 + p.length);
        if (DriverEnvelope.encodeCommand(seq, p, env) < 0) return { status: 22, written: 0 };
        return this.commandSubmit(env, dst);
    }
    submitFeedbackSeq(seq, payload, dst) {
        if (payload != null && !(payload instanceof Uint8Array)) return { status: 22, written: 0 };
        const p = payload instanceof Uint8Array ? payload : new Uint8Array(0);
        const env = new Uint8Array(8 + p.length);
        if (DriverEnvelope.encodeCommand(seq, p, env) < 0) return { status: 22, written: 0 };
        return this.feedbackSubmit(env, dst);
    }
    encodeObservationWire(rec, typeId, bigEndian, dst) {
        if (!rec) return { status: 22, written: 0 };
        const raw = new Uint8Array(_originals.get(rec)?.data.length ?? SAMPLE_FRAME.length);
        const n = rec.encode(raw);
        if (n <= 0) return { status: 22, written: 0 };
        return this.encodeWire(typeId, bigEndian, raw, dst);
    }
}

export const DOMAIN_DOF = 32;
export const DOMAIN_CONTROL_HZ = 500;
export const DomainEnums = Object.freeze({
    FOURIER_FSM_PASSIVE: 0,
    FOURIER_FSM_STAND_UP: 1,
    FOURIER_FSM_WALK: 2,
    FOURIER_FSM_RL_CONTROL: 10,
    FOURIER_PD_LOW_LEVEL: 1,
    FOURIER_HAND_LEFT: 0,
    FOURIER_HAND_RIGHT: 1,
    FOURIER_UPPER_ACTIVE: 1,
});

export class FourierFsmStateCmd {
    constructor(init = {}) {
        this.fsmStateCode = init.fsmStateCode !== undefined ? init.fsmStateCode : 2;
        this.upperModeCode = init.upperModeCode !== undefined ? init.upperModeCode : 1;
        this.vxCmdMmS = init.vxCmdMmS !== undefined ? init.vxCmdMmS : 500;
        this.vyawMradS = init.vyawMradS !== undefined ? init.vyawMradS : 0;
        this.safetyStandBit = init.safetyStandBit !== undefined ? init.safetyStandBit : 1;
    }
    static sample() { return new FourierFsmStateCmd(); }
    validate() {
        if (!Number.isInteger(this.fsmStateCode) || this.fsmStateCode < 0 || this.fsmStateCode > 12) return false;
        if (!Number.isInteger(this.upperModeCode) || this.upperModeCode < 0 || this.upperModeCode > 4) return false;
        if (!Number.isInteger(this.vxCmdMmS) || this.vxCmdMmS < -1500 || this.vxCmdMmS > 2000) return false;
        if (!Number.isInteger(this.vyawMradS) || this.vyawMradS < -1500 || this.vyawMradS > 1500) return false;
        if (!Number.isInteger(this.safetyStandBit) || this.safetyStandBit < 0 || this.safetyStandBit > 1) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 1; out[1] = 13; out[2] = 82; out[3] = 87;
        const v0 = this.fsmStateCode | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.upperModeCode | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.vxCmdMmS | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.vyawMradS | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.safetyStandBit | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464995073) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 12) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 4) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < -1500 || v2 > 2000) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < -1500 || v3 > 1500) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 0 || v4 > 1) return null;
        const r = Object.create(FourierFsmStateCmd.prototype);
        r.fsmStateCode = v0;
        r.upperModeCode = v1;
        r.vxCmdMmS = v2;
        r.vyawMradS = v3;
        r.safetyStandBit = v4;
        return r;
    }
}

export class FourierWholeBodyPdCmd {
    constructor(init = {}) {
        this.bodySegmentCode = init.bodySegmentCode !== undefined ? init.bodySegmentCode : 0;
        this.jointIndex = init.jointIndex !== undefined ? init.jointIndex : 5;
        this.qDesMrad = init.qDesMrad !== undefined ? init.qDesMrad : 250;
        this.dqDesMradS = init.dqDesMradS !== undefined ? init.dqDesMradS : 400;
        this.kpGainMilli = init.kpGainMilli !== undefined ? init.kpGainMilli : 120000;
    }
    static sample() { return new FourierWholeBodyPdCmd(); }
    validate() {
        if (!Number.isInteger(this.bodySegmentCode) || this.bodySegmentCode < 0 || this.bodySegmentCode > 4) return false;
        if (!Number.isInteger(this.jointIndex) || this.jointIndex < 0 || this.jointIndex > 31) return false;
        if (!Number.isInteger(this.qDesMrad) || this.qDesMrad < -3142 || this.qDesMrad > 3142) return false;
        if (!Number.isInteger(this.dqDesMradS) || this.dqDesMradS < -8000 || this.dqDesMradS > 8000) return false;
        if (!Number.isInteger(this.kpGainMilli) || this.kpGainMilli < 0 || this.kpGainMilli > 600000) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 2; out[1] = 13; out[2] = 82; out[3] = 87;
        const v0 = this.bodySegmentCode | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.jointIndex | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.qDesMrad | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.dqDesMradS | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.kpGainMilli | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464995074) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 4) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 31) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < -3142 || v2 > 3142) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < -8000 || v3 > 8000) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 0 || v4 > 600000) return null;
        const r = Object.create(FourierWholeBodyPdCmd.prototype);
        r.bodySegmentCode = v0;
        r.jointIndex = v1;
        r.qDesMrad = v2;
        r.dqDesMradS = v3;
        r.kpGainMilli = v4;
        return r;
    }
}

export class FourierDexHandCmd {
    constructor(init = {}) {
        this.handSideCode = init.handSideCode !== undefined ? init.handSideCode : 1;
        this.fingerIdx = init.fingerIdx !== undefined ? init.fingerIdx : 0;
        this.anglePermille = init.anglePermille !== undefined ? init.anglePermille : 650;
        this.forceCapMn = init.forceCapMn !== undefined ? init.forceCapMn : 6000;
        this.speedPermille = init.speedPermille !== undefined ? init.speedPermille : 500;
    }
    static sample() { return new FourierDexHandCmd(); }
    validate() {
        if (!Number.isInteger(this.handSideCode) || this.handSideCode < 0 || this.handSideCode > 1) return false;
        if (!Number.isInteger(this.fingerIdx) || this.fingerIdx < 0 || this.fingerIdx > 5) return false;
        if (!Number.isInteger(this.anglePermille) || this.anglePermille < 0 || this.anglePermille > 1000) return false;
        if (!Number.isInteger(this.forceCapMn) || this.forceCapMn < 200 || this.forceCapMn > 20000) return false;
        if (!Number.isInteger(this.speedPermille) || this.speedPermille < 10 || this.speedPermille > 1000) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 3; out[1] = 13; out[2] = 82; out[3] = 87;
        const v0 = this.handSideCode | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.fingerIdx | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.anglePermille | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.forceCapMn | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.speedPermille | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464995075) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 1) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 5) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < 0 || v2 > 1000) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < 200 || v3 > 20000) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 10 || v4 > 1000) return null;
        const r = Object.create(FourierDexHandCmd.prototype);
        r.handSideCode = v0;
        r.fingerIdx = v1;
        r.anglePermille = v2;
        r.forceCapMn = v3;
        r.speedPermille = v4;
        return r;
    }
}

export class FourierAuroraTelemetry {
    constructor(init = {}) {
        this.fsmStateCode = init.fsmStateCode !== undefined ? init.fsmStateCode : 2;
        this.baseVxMmS = init.baseVxMmS !== undefined ? init.baseVxMmS : 495;
        this.jointQMrad = init.jointQMrad !== undefined ? init.jointQMrad : 248;
        this.imuPitchMrad = init.imuPitchMrad !== undefined ? init.imuPitchMrad : 15;
        this.battSocPct = init.battSocPct !== undefined ? init.battSocPct : 91;
    }
    static sample() { return new FourierAuroraTelemetry(); }
    validate() {
        if (!Number.isInteger(this.fsmStateCode) || this.fsmStateCode < 0 || this.fsmStateCode > 12) return false;
        if (!Number.isInteger(this.baseVxMmS) || this.baseVxMmS < -2000 || this.baseVxMmS > 2500) return false;
        if (!Number.isInteger(this.jointQMrad) || this.jointQMrad < -3142 || this.jointQMrad > 3142) return false;
        if (!Number.isInteger(this.imuPitchMrad) || this.imuPitchMrad < -1570 || this.imuPitchMrad > 1570) return false;
        if (!Number.isInteger(this.battSocPct) || this.battSocPct < 0 || this.battSocPct > 100) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 4; out[1] = 13; out[2] = 82; out[3] = 87;
        const v0 = this.fsmStateCode | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.baseVxMmS | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.jointQMrad | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.imuPitchMrad | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.battSocPct | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464995076) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 12) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < -2000 || v1 > 2500) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < -3142 || v2 > 3142) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < -1570 || v3 > 1570) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 0 || v4 > 100) return null;
        const r = Object.create(FourierAuroraTelemetry.prototype);
        r.fsmStateCode = v0;
        r.baseVxMmS = v1;
        r.jointQMrad = v2;
        r.imuPitchMrad = v3;
        r.battSocPct = v4;
        return r;
    }
}

export class FourierFsmLifecycleClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    setAuroraFsmState(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class FourierWholeBodyPdClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    setJointPdCommand(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class FourierDexHandClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    setDexHandFingers(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class FourierAuroraTelemetryClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    decodeAuroraState(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitFeedbackSeq(seq, wire, dst);
    }
}

export const MUJOCO_SUBMIT_BYTES = 288;
export const MUJOCO_RESULT_BYTES = 40;
export const MUJOCO_STATUS_OUT_OF_RANGE = 13n;
export const MUJOCO_NQ = 30;
export const MUJOCO_NV = 29;
export const MUJOCO_NU = 23;
export const MUJOCO_DIRECT_STEPS = 128;
const NATIVE_METHOD_CHUNKS = [
    ",AuroraClient::Init,AuroraClient::SetFsmState,AuroraClient::GetFsmState,AuroraClient::SetVelocityCommand,AuroraClient::SetJointPosition,AuroraClient::SetJointPd,AuroraClient::SetUpperBodyMode,AuroraClient::GetJointPosition,AuroraClient::GetJointVelocity,AuroraClient::GetJointEffort,AuroraClient::GetBaseRpy,AuroraClient::GetBaseOmega,AuroraClient::SetDexHand,AuroraClient::GetDexHandState,AuroraClient::Close,AuroraClient::GetBatteryState,",
];
const NATIVE_GROUP_CHUNKS = [
    ",fourier_aurora,lcm_wire,",
];
export function hasNativeMethod(name) {
    if (typeof name !== "string" || name.length === 0 || name.indexOf(",") >= 0) return false;
    const needle = "," + name + ",";
    for (let i = 0; i < NATIVE_METHOD_CHUNKS.length; i++) if (NATIVE_METHOD_CHUNKS[i].indexOf(needle) >= 0) return true;
    return false;
}
export function hasNativeGroup(name) {
    if (typeof name !== "string" || name.length === 0 || name.indexOf(",") >= 0) return false;
    const needle = "," + name + ",";
    for (let i = 0; i < NATIVE_GROUP_CHUNKS.length; i++) if (NATIVE_GROUP_CHUNKS[i].indexOf(needle) >= 0) return true;
    return false;
}
const MUJOCO_SUBMIT_TEMPLATE_288 = new Uint8Array([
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
]);
function writeU64Le(b, off, v) {
    const big = BigInt(v);
    for (let i = 0; i < 8; i++) b[off + i] = Number((big >> BigInt(i * 8)) & 0xffn);
}
function readU64Le(b, off) {
    let r = 0n;
    for (let i = 0; i < 8; i++) r |= BigInt(b[off + i] & 0xff) << BigInt(i * 8);
    return r;
}
function _isU64(v) {
    return (typeof v === "bigint" && v >= 0n && v <= 0xffffffffffffffffn) || (typeof v === "number" && Number.isSafeInteger(v) && v >= 0);
}
export function mujocoAdmitTargetMrad(angleMrad) {
    return Number.isSafeInteger(angleMrad) && angleMrad >= -1000 && angleMrad <= 1000;
}
export function mujocoComputePdMilli(targetMrad, qposMrad, qvelMradS) {
    if (!Number.isSafeInteger(targetMrad) || !Number.isSafeInteger(qposMrad) || !Number.isSafeInteger(qvelMradS)) return null;
    const diff = BigInt(targetMrad) - BigInt(qposMrad);
    const num = 2000n * diff - 100n * BigInt(qvelMradS);
    const q = num / 1000n;
    if (q > 1000n) return 1000;
    if (q < -1000n) return -1000;
    return Number(q);
}
export function mujocoEncodeDriverSubmit(seq, deadlineNs, angleMrad, out) {
    if (!(out instanceof Uint8Array) || out.length < 288 || !_isU64(seq) || !_isU64(deadlineNs) || !mujocoAdmitTargetMrad(angleMrad)) return -1;
    out.set(MUJOCO_SUBMIT_TEMPLATE_288, 0);
    writeU64Le(out, 0, seq);
    writeU64Le(out, 8, deadlineNs);
    writeU64Le(out, 32, seq);
    const dv = new DataView(out.buffer, out.byteOffset, out.byteLength);
    dv.setFloat64(256, angleMrad / 1000.0, true);
    writeU64Le(out, 280, deadlineNs);
    return 288;
}
export function mujocoDecodeDriverResult(frame) {
    if (!(frame instanceof Uint8Array) || frame.length < 24) return null;
    return {
        remoteStatus: readU64Le(frame, 0),
        bodyLen: readU64Le(frame, 8),
        echoedSeq: readU64Le(frame, 16),
    };
}
