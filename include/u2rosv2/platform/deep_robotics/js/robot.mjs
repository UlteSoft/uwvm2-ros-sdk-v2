/** Complete QuickJS WasmMTE platform extension bindings and RobotClient for deep_robotics. */
import * as obs from "./observation.mjs";

export const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.deep_robotics.v1";
export const DEFAULT_VERSION = 65792;
export const DEFAULT_PROFILE_ID = 247606524;
export const HAS_PROFILE = true;
export const HAS_RT = false;
export const BIG_ENDIAN_CDR_FLAG = 1n << 32n;
export const RMW_BUFFER_FLAG = 1n << 33n;
export const PROFILE_COUNT = 21;
export const WIRE_TYPE_COUNT = 44;
export const OFFICIAL_RECORD_COUNT = 44;
export const OFFICIAL_CONSTANT_COUNT = 14;
export const ROUTE_COUNT = 435;
export const ROUTE_SAMPLE_COUNT = 16;
export const FEEDBACK_ROUTE_COUNT = 197;
export const COMMAND_ROUTE_COUNT = 238;
export const RT_OP_COUNT = 0;
export const NATIVE_METHOD_COUNT = 16;

export const Profiles = Object.freeze({
    PROFILE_DR02_MONITOR_1_0_0: 1560655757,
    PROFILE_DR02_PRO_SIM_1_2_0: 4030549708,
    PROFILE_DR02_PRO_1_4_0: 2278995488,
    PROFILE_DR02_STD_SIM_1_2_0: 4005795130,
    PROFILE_DR02_STD_1_3_0: 2332643467,
    PROFILE_DRDDS_1_1_0: 247606524,
    PROFILE_LITE3_TRANSFER_0_0_0: 3410881450,
    PROFILE_LITE3_UDP_0_1_0: 2832499959,
    PROFILE_LITE3_1_3_0: 3602970516,
    PROFILE_M20_MONITOR_1_0_0: 2963382702,
    PROFILE_M20_PRO_1_4_1: 2960084068,
    PROFILE_M20_1_4_1: 1139889934,
    PROFILE_M20S_MONITOR_1_0_0: 3213968151,
    PROFILE_M20S_1_4_1: 13283751,
    PROFILE_ROBOTSERVER_SDK_MONITOR_0_1_0: 749285645,
    PROFILE_S10_MONITOR_1_0_0: 3586260183,
    PROFILE_S10_PIPER_1_0_0: 1476170863,
    PROFILE_S10_1_4_1: 422194407,
    PROFILE_X30_MONITOR_3_0_26: 4011931858,
    PROFILE_X30_ROS1_4_0_0: 3741754872,
    PROFILE_X30_UDP_2_2_90: 83968907,
});

export const WireTypes = Object.freeze({
    WIRE_TYPE_DRDDS_MSG_JOINTSDATACMD: 6503542,
    WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_RESPONSE: 88451506,
    WIRE_TYPE_DRDDS_MSG_NAVSAT: 320355540,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: 330273489,
    WIRE_TYPE_DRDDS_SRV_STDSRVINT32_RESPONSE: 455343043,
    WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHT: 500446598,
    WIRE_TYPE_DRDDS_MSG_BATTERYDATAVALUE: 898730677,
    WIRE_TYPE_STD_MSGS_MSG_HEADER: 1051438685,
    WIRE_TYPE_DRDDS_MSG_FAULTEVENTARRAY: 1169682312,
    WIRE_TYPE_STD_MSGS_MSG_STRING: 1195749121,
    WIRE_TYPE_SENSOR_MSGS_MSG_IMU: 1719955074,
    WIRE_TYPE_DRDDS_MSG_IMUDATA: 1833565664,
    WIRE_TYPE_DRDDS_MSG_MOTIONINFO: 2075917733,
    WIRE_TYPE_DRDDS_MSG_GAITVALUE: 2079150903,
    WIRE_TYPE_DRDDS_MSG_STDMSGINT32: 2207489839,
    WIRE_TYPE_DRDDS_MSG_NAVCMDVALUE: 2261145161,
    WIRE_TYPE_DRDDS_MSG_JOINTSCMD: 2305776406,
    WIRE_TYPE_DRDDS_MSG_IMUDATAVALUE: 2431855057,
    WIRE_TYPE_DRDDS_MSG_JOINTS: 2447685958,
    WIRE_TYPE_DRDDS_MSG_STEERVALUE: 2508219293,
    WIRE_TYPE_DRDDS_MSG_JOINTDATACMD: 2528055727,
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: 2749373673,
    WIRE_TYPE_DRDDS_MSG_JOINTSDATA: 2828764262,
    WIRE_TYPE_DRDDS_MSG_STEER: 2889427812,
    WIRE_TYPE_DRDDS_MSG_STDMSGFLOAT32: 2891988608,
    WIRE_TYPE_DRDDS_MSG_BATTERYDATA: 2960186268,
    WIRE_TYPE_DRDDS_MSG_MOTIONINFOVALUE: 2985065866,
    WIRE_TYPE_DRDDS_MSG_MOTIONSTATEVALUE: 3040727479,
    WIRE_TYPE_DRDDS_MSG_NAVSATVALUE: 3047259309,
    WIRE_TYPE_DRDDS_MSG_JOINTCMDVALUE: 3090543092,
    WIRE_TYPE_DRDDS_MSG_JOINTDATA: 3199845825,
    WIRE_TYPE_DRDDS_MSG_STDSTATUS: 3224625190,
    WIRE_TYPE_DRDDS_MSG_JOINTVALUE: 3412194622,
    WIRE_TYPE_DRDDS_MSG_NAVCMD: 3535129880,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: 3542516987,
    WIRE_TYPE_DRDDS_MSG_FAULTEVENT: 3551257139,
    WIRE_TYPE_DRDDS_MSG_JOINTSDATACMDVALUE: 3644397911,
    WIRE_TYPE_DRDDS_MSG_GAIT: 3723199382,
    WIRE_TYPE_DRDDS_MSG_METATYPE: 3852858626,
    WIRE_TYPE_DRDDS_MSG_MOTIONSTATE: 3862930198,
    WIRE_TYPE_DRDDS_SRV_STDSRVINT32_REQUEST: 3865500445,
    WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHTVALUE: 3920556359,
    WIRE_TYPE_DRDDS_MSG_JOINTSDATAVALUE: 4030343271,
    WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_REQUEST: 4082438254,
});

export const OfficialConstants = Object.freeze({
    CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ALERT: 6,
    CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_CRITICAL: 5,
    CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_DEBUG: 0,
    CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_EMERG: 7,
    CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ERROR: 4,
    CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_INFO: 1,
    CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_NOTICE: 2,
    CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_WARN: 3,
    CONST_DRDDS_MSG_FAULTEVENT_TYPE_START: 1,
    CONST_DRDDS_MSG_FAULTEVENT_TYPE_STOP: 2,
    CONST_DRDDS_MSG_GAIT_GAIT_TROT: 1,
    CONST_DRDDS_MSG_GAIT_GAIT_PRONK: 2,
    CONST_DRDDS_MSG_ROBOTSTATE_MODE_STAND: 1,
    CONST_DRDDS_MSG_ROBOTSTATE_MODE_DAMPING: 0,
});

export const OFFICIAL_RECORDS = Object.freeze([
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
]);
export const ROUTES = Object.freeze([
    "/monitor/3145729/15728640", "/monitor/3145730/15728640", "/monitor/3145828/15728640", "/monitor/3145855/15728640",
    "/IMU_DATA_BASE", "/IMU_DATA_HEAD", "/monitor/3145730/4194305", "/DEVELOPER_MODE",
    "/site_bind/drdds/srv/StdSrvInt32", "/DEVELOPER_MODE", "/site_bind/drdds/srv/StdSrvInt32", "/monitor/3145729/1048578",
    "/monitor/3145729/2097154", "/monitor/3145729/3145730", "/monitor/3145730/4194306", "/monitor/3145828/5"
]);
export const FEEDBACK_ROUTES = Object.freeze([
    "/monitor/3145729/15728640", "/monitor/3145730/15728640", "/monitor/3145828/15728640", "/monitor/3145855/15728640",
    "/IMU_DATA_BASE", "/IMU_DATA_HEAD"
]);
export const COMMAND_ROUTES = Object.freeze([
    "/monitor/3145730/4194305", "/DEVELOPER_MODE", "/site_bind/drdds/srv/StdSrvInt32", "/monitor/3145729/1048578",
    "/monitor/3145729/2097154", "/monitor/3145729/3145730", "/monitor/3145730/4194306", "/monitor/3145828/5"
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

export const SAMPLE_FRAME = new Uint8Array([0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x80, 0x3e, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x40, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xc0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x18, 0x41]);
const _OBS_REQS = [[0, 0], [2, 0], [5, 0], [8, 0]];

const _originals = new WeakMap();
export class ObservationRecord {
    constructor(init = {}) {
        this.roll = init.roll !== undefined ? init.roll : Math.fround(0.25);
        this.yaw = init.yaw !== undefined ? init.yaw : Math.fround(-0.75);
        this.omega_z = init.omega_z !== undefined ? init.omega_z : Math.fround(1.5);
        this.acc_z = init.acc_z !== undefined ? init.acc_z : Math.fround(9.5);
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
        rec.roll = res[0];
        rec.yaw = res[1];
        rec.omega_z = res[2];
        rec.acc_z = res[3];
        return rec;
    }

    encode(out) {
        const saved = _originals.get(this);
        const wire = saved ? saved.data : SAMPLE_FRAME;
        if (!(out instanceof Uint8Array) || out.length < wire.length) return -1;
        out.set(wire);
        const view = new DataView(out.buffer, out.byteOffset, out.byteLength);
        const [pos0, le0] = saved ? saved.positions[0] : [4, true];
        view.setFloat32(pos0, this.roll, le0);
        const [pos1, le1] = saved ? saved.positions[1] : [12, true];
        view.setFloat32(pos1, this.yaw, le1);
        const [pos2, le2] = saved ? saved.positions[2] : [24, true];
        view.setFloat32(pos2, this.omega_z, le2);
        const [pos3, le3] = saved ? saved.positions[3] : [36, true];
        view.setFloat32(pos3, this.acc_z, le3);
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

const indexedOps = new Set(["deep_robotics.wire.encode", "deep_robotics.wire.decode", "deep_robotics.feedback.submit", "deep_robotics.feedback.take", "deep_robotics.command.submit", "deep_robotics.command.result"]);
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

    version() { return globalThis.wros.raw["deep_robotics.version"](); }
    profile() { return globalThis.wros.raw["deep_robotics.profile"](); }

    encodeWire(typeId, bigEndian, src, dst) {
        const sel = BigInt(typeId >>> 0) | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0n);
        return callRawIo("deep_robotics.wire.encode", sel, this.memoryIndex, src, dst);
    }

    decodeWire(typeId, rmwBuffer, src, dst) {
        const sel = BigInt(typeId >>> 0) | (rmwBuffer ? RMW_BUFFER_FLAG : 0n);
        return callRawIo("deep_robotics.wire.decode", sel, this.memoryIndex, src, dst);
    }
    feedbackSubmit(req, dst) { return callRawIo("deep_robotics.feedback.submit", this.capability, this.memoryIndex, req, dst); }
    feedbackTake(req, dst) { return callRawIo("deep_robotics.feedback.take", this.capability, this.memoryIndex, req, dst); }
    commandSubmit(req, dst) { return callRawIo("deep_robotics.command.submit", this.capability, this.memoryIndex, req, dst); }
    commandResult(req, dst) { return callRawIo("deep_robotics.command.result", this.capability, this.memoryIndex, req, dst); }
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

export const DOMAIN_DOF = 12;
export const DOMAIN_CONTROL_HZ = 1000;
export const DomainEnums = Object.freeze({
    DR_MODE_PASSIVE: 0,
    DR_MODE_STAND_UP: 1,
    DR_MODE_TROT: 2,
    DR_MODE_JOINT_RT: 4,
    DR_GAIT_NORMAL: 0,
    DR_GAIT_STAIRS: 1,
    DR_PAYLOAD_POWER_ON: 1,
    DR_IMU_NOMINAL: 0,
});

export class DeepRoboticsGaitModeCmd {
    constructor(init = {}) {
        this.robotModeCode = init.robotModeCode !== undefined ? init.robotModeCode : 2;
        this.gaitTypeCode = init.gaitTypeCode !== undefined ? init.gaitTypeCode : 1;
        this.bodyHeightMm = init.bodyHeightMm !== undefined ? init.bodyHeightMm : 320;
        this.standEnableBit = init.standEnableBit !== undefined ? init.standEnableBit : 1;
        this.watchdogMs = init.watchdogMs !== undefined ? init.watchdogMs : 100;
    }
    static sample() { return new DeepRoboticsGaitModeCmd(); }
    validate() {
        if (!Number.isInteger(this.robotModeCode) || this.robotModeCode < 0 || this.robotModeCode > 6) return false;
        if (!Number.isInteger(this.gaitTypeCode) || this.gaitTypeCode < 0 || this.gaitTypeCode > 4) return false;
        if (!Number.isInteger(this.bodyHeightMm) || this.bodyHeightMm < 180 || this.bodyHeightMm > 480) return false;
        if (!Number.isInteger(this.standEnableBit) || this.standEnableBit < 0 || this.standEnableBit > 1) return false;
        if (!Number.isInteger(this.watchdogMs) || this.watchdogMs < 10 || this.watchdogMs > 2000) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 1; out[1] = 7; out[2] = 82; out[3] = 87;
        const v0 = this.robotModeCode | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.gaitTypeCode | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.bodyHeightMm | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.standEnableBit | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.watchdogMs | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464993537) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 6) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 4) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < 180 || v2 > 480) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < 0 || v3 > 1) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 10 || v4 > 2000) return null;
        const r = Object.create(DeepRoboticsGaitModeCmd.prototype);
        r.robotModeCode = v0;
        r.gaitTypeCode = v1;
        r.bodyHeightMm = v2;
        r.standEnableBit = v3;
        r.watchdogMs = v4;
        return r;
    }
}

export class DeepRoboticsJointTorqueCmd {
    constructor(init = {}) {
        this.legIndex = init.legIndex !== undefined ? init.legIndex : 0;
        this.jointIndex = init.jointIndex !== undefined ? init.jointIndex : 2;
        this.posQMrad = init.posQMrad !== undefined ? init.posQMrad : -780;
        this.velDqMradS = init.velDqMradS !== undefined ? init.velDqMradS : 1500;
        this.torqueFfMnm = init.torqueFfMnm !== undefined ? init.torqueFfMnm : 12000;
    }
    static sample() { return new DeepRoboticsJointTorqueCmd(); }
    validate() {
        if (!Number.isInteger(this.legIndex) || this.legIndex < 0 || this.legIndex > 3) return false;
        if (!Number.isInteger(this.jointIndex) || this.jointIndex < 0 || this.jointIndex > 11) return false;
        if (!Number.isInteger(this.posQMrad) || this.posQMrad < -3142 || this.posQMrad > 3142) return false;
        if (!Number.isInteger(this.velDqMradS) || this.velDqMradS < -12000 || this.velDqMradS > 12000) return false;
        if (!Number.isInteger(this.torqueFfMnm) || this.torqueFfMnm < -80000 || this.torqueFfMnm > 80000) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 2; out[1] = 7; out[2] = 82; out[3] = 87;
        const v0 = this.legIndex | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.jointIndex | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.posQMrad | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.velDqMradS | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.torqueFfMnm | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464993538) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 3) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 11) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < -3142 || v2 > 3142) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < -12000 || v3 > 12000) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < -80000 || v4 > 80000) return null;
        const r = Object.create(DeepRoboticsJointTorqueCmd.prototype);
        r.legIndex = v0;
        r.jointIndex = v1;
        r.posQMrad = v2;
        r.velDqMradS = v3;
        r.torqueFfMnm = v4;
        return r;
    }
}

export class DeepRoboticsPayloadIoCmd {
    constructor(init = {}) {
        this.payloadRailBit = init.payloadRailBit !== undefined ? init.payloadRailBit : 1;
        this.lidarPowerBit = init.lidarPowerBit !== undefined ? init.lidarPowerBit : 1;
        this.headlightPct = init.headlightPct !== undefined ? init.headlightPct : 75;
        this.gaitStepHeightMm = init.gaitStepHeightMm !== undefined ? init.gaitStepHeightMm : 90;
        this.auxPortIdx = init.auxPortIdx !== undefined ? init.auxPortIdx : 1;
    }
    static sample() { return new DeepRoboticsPayloadIoCmd(); }
    validate() {
        if (!Number.isInteger(this.payloadRailBit) || this.payloadRailBit < 0 || this.payloadRailBit > 1) return false;
        if (!Number.isInteger(this.lidarPowerBit) || this.lidarPowerBit < 0 || this.lidarPowerBit > 1) return false;
        if (!Number.isInteger(this.headlightPct) || this.headlightPct < 0 || this.headlightPct > 100) return false;
        if (!Number.isInteger(this.gaitStepHeightMm) || this.gaitStepHeightMm < 20 || this.gaitStepHeightMm > 180) return false;
        if (!Number.isInteger(this.auxPortIdx) || this.auxPortIdx < 0 || this.auxPortIdx > 7) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 3; out[1] = 7; out[2] = 82; out[3] = 87;
        const v0 = this.payloadRailBit | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.lidarPowerBit | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.headlightPct | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.gaitStepHeightMm | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.auxPortIdx | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464993539) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 1) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 1) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < 0 || v2 > 100) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < 20 || v3 > 180) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 0 || v4 > 7) return null;
        const r = Object.create(DeepRoboticsPayloadIoCmd.prototype);
        r.payloadRailBit = v0;
        r.lidarPowerBit = v1;
        r.headlightPct = v2;
        r.gaitStepHeightMm = v3;
        r.auxPortIdx = v4;
        return r;
    }
}

export class DeepRoboticsStateTelemetry {
    constructor(init = {}) {
        this.robotModeCode = init.robotModeCode !== undefined ? init.robotModeCode : 2;
        this.imuRollMrad = init.imuRollMrad !== undefined ? init.imuRollMrad : 8;
        this.footContactMask = init.footContactMask !== undefined ? init.footContactMask : 10;
        this.battVoltageMv = init.battVoltageMv !== undefined ? init.battVoltageMv : 49500;
        this.jointTempMc = init.jointTempMc !== undefined ? init.jointTempMc : 43000;
    }
    static sample() { return new DeepRoboticsStateTelemetry(); }
    validate() {
        if (!Number.isInteger(this.robotModeCode) || this.robotModeCode < 0 || this.robotModeCode > 6) return false;
        if (!Number.isInteger(this.imuRollMrad) || this.imuRollMrad < -1570 || this.imuRollMrad > 1570) return false;
        if (!Number.isInteger(this.footContactMask) || this.footContactMask < 0 || this.footContactMask > 15) return false;
        if (!Number.isInteger(this.battVoltageMv) || this.battVoltageMv < 36000 || this.battVoltageMv > 58800) return false;
        if (!Number.isInteger(this.jointTempMc) || this.jointTempMc < -10000 || this.jointTempMc > 95000) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 4; out[1] = 7; out[2] = 82; out[3] = 87;
        const v0 = this.robotModeCode | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.imuRollMrad | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.footContactMask | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.battVoltageMv | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.jointTempMc | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464993540) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 6) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < -1570 || v1 > 1570) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < 0 || v2 > 15) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < 36000 || v3 > 58800) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < -10000 || v4 > 95000) return null;
        const r = Object.create(DeepRoboticsStateTelemetry.prototype);
        r.robotModeCode = v0;
        r.imuRollMrad = v1;
        r.footContactMask = v2;
        r.battVoltageMv = v3;
        r.jointTempMc = v4;
        return r;
    }
}

export class DeepRoboticsGaitModeClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    setLocomotionGait(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class DeepRoboticsJointTorqueClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    sendLegJointCommand(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class DeepRoboticsPayloadIoClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    configurePayloadRails(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class DeepRoboticsStateTelemetryClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    decodeImuAndContact(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitFeedbackSeq(seq, wire, dst);
    }
}

export const MUJOCO_SUBMIT_BYTES = 288;
export const MUJOCO_RESULT_BYTES = 40;
export const MUJOCO_STATUS_OUT_OF_RANGE = 13n;
export const MUJOCO_NQ = 19;
export const MUJOCO_NV = 18;
export const MUJOCO_NU = 12;
export const MUJOCO_DIRECT_STEPS = 128;
const NATIVE_METHOD_CHUNKS = [
    ",Sender::SendCmd,Sender::RobotCtl,Sender::AllJointBackZero,Receiver::GetRobotData,Receiver::GetImuData,Receiver::GetJointData,ParseCommand::SetGait,ParseCommand::SendMove,ParseCommand::StandUp,ParseCommand::LieDown,ParseCommand::TriggerDamping,ParseCommand::SetPayloadPower,ParseCommand::YawTurn,ParseCommand::RollPitch,Receiver::GetBatteryData,Receiver::GetFaultEvents,",
];
const NATIVE_GROUP_CHUNKS = [
    ",drdds,dr_sdk,",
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
