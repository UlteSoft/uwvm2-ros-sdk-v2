/** Complete QuickJS WasmMTE platform extension bindings and RobotClient for agilex. */
import * as obs from "./observation.mjs";

export const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.agilex.v1";
export const DEFAULT_VERSION = 771;
export const DEFAULT_PROFILE_ID = 3566125322;
export const HAS_PROFILE = true;
export const HAS_RT = false;
export const BIG_ENDIAN_CDR_FLAG = 1n << 32n;
export const RMW_BUFFER_FLAG = 1n << 33n;
export const PROFILE_COUNT = 14;
export const WIRE_TYPE_COUNT = 20;
export const OFFICIAL_RECORD_COUNT = 20;
export const OFFICIAL_CONSTANT_COUNT = 14;
export const ROUTE_COUNT = 89;
export const ROUTE_SAMPLE_COUNT = 16;
export const FEEDBACK_ROUTE_COUNT = 66;
export const COMMAND_ROUTE_COUNT = 23;
export const RT_OP_COUNT = 0;
export const NATIVE_METHOD_COUNT = 16;

export const Profiles = Object.freeze({
    PROFILE_BUNKER_ROS2_0_1_0: 4088204024,
    PROFILE_BUNKER_ROS_0_3_3: 1158266563,
    PROFILE_HUNTER_ROS2_0_0_0: 602953770,
    PROFILE_HUNTER_ROS_0_0_0: 2556491372,
    PROFILE_LIMO_ROS2_0_0_1: 1803409470,
    PROFILE_LIMO_ROS_0_0_0: 2011160489,
    PROFILE_RANGER_ROS2_0_0_1: 3843848140,
    PROFILE_RANGER_ROS_0_1_0: 1994716960,
    PROFILE_SCOUT_MINI_OMNI_ROS_0_3_3: 3115481864,
    PROFILE_SCOUT_ROS2_0_1_0: 2966649747,
    PROFILE_SCOUT_ROS_0_3_3: 3566125322,
    PROFILE_TITAN_ROS_0_1_0: 371417601,
    PROFILE_TRACER_ROS2_0_1_0: 3984242740,
    PROFILE_TRACER_ROS_0_0_0: 1704217659,
});

export const WireTypes = Object.freeze({
    WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: 330273489,
    WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTBMSSTATUS: 756478153,
    WIRE_TYPE_STD_MSGS_MSG_HEADER: 1051438685,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE: 1403995258,
    WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTSTATUS: 1545351409,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT: 1571244019,
    WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE: 1872740098,
    WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTLIGHTSTATE: 1904982770,
    WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY: 1939916691,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE: 2430634955,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST: 2728878210,
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: 2749373673,
    WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTMOTORSTATE: 3246500489,
    WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTLIGHTCMD: 3284720527,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: 3542516987,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE: 3617021779,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM: 3634546013,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED: 3741478445,
    WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTDRIVERSTATE: 3772078606,
    WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTRSSTATUS: 4263365726,
});

export const OfficialConstants = Object.freeze({
    CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_BREATH: 2,
    CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CONST_OFF: 0,
    CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CONST_ON: 1,
    CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CUSTOM: 3,
    CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_LIGHT_ID_FRONT: 0,
    CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_LIGHT_ID_REAR: 1,
    CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_FRONT_LEFT: 1,
    CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_FRONT_RIGHT: 0,
    CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_REAR_LEFT: 3,
    CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_REAR_RIGHT: 2,
    CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_BASE_STATE_NORMAL: 0,
    CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_BASE_STATE_ESTOP: 1,
    CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_CONTROL_MODE_RC: 0,
    CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_CONTROL_MODE_CAN: 1,
});

export const OFFICIAL_RECORDS = Object.freeze([
    "builtin_interfaces/msg/Time", "geometry_msgs/msg/Point", "geometry_msgs/msg/Pose", "geometry_msgs/msg/PoseWithCovariance",
    "geometry_msgs/msg/Quaternion", "geometry_msgs/msg/Transform", "geometry_msgs/msg/TransformStamped", "geometry_msgs/msg/Twist",
    "geometry_msgs/msg/TwistWithCovariance", "geometry_msgs/msg/Vector3", "nav_msgs/msg/Odometry", "scout_msgs/msg/ScoutBmsStatus",
    "scout_msgs/msg/ScoutDriverState", "scout_msgs/msg/ScoutLightCmd", "scout_msgs/msg/ScoutLightState", "scout_msgs/msg/ScoutMotorState",
    "scout_msgs/msg/ScoutRsStatus", "scout_msgs/msg/ScoutStatus", "std_msgs/msg/Header", "tf2_msgs/msg/TFMessage"
]);
export const ROUTES = Object.freeze([
    "/bunker_rc_state", "/bunker_status", "/odom", "/tf",
    "/bms_status_msg", "/bunker_status", "/reset_odom_integrator", "/ranger_light_control",
    "/scout_light_control", "/light_control", "/scout_light_control", "/cmd_vel",
    "/cmd_vel", "/cmd_vel", "/cmd_vel", "/cmd_vel"
]);
export const FEEDBACK_ROUTES = Object.freeze([
    "/bunker_rc_state", "/bunker_status", "/odom", "/tf",
    "/bms_status_msg"
]);
export const COMMAND_ROUTES = Object.freeze([
    "/reset_odom_integrator", "/ranger_light_control", "/scout_light_control", "/light_control",
    "/cmd_vel"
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

export const SAMPLE_FRAME = new Uint8Array([0x00, 0x00, 0x00, 0x00, 0x00, 0x60, 0x52, 0x40, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x20, 0x48, 0x40, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xf8, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00]);
const _OBS_REQS = [[0, 0], [2, 0], [3, 0], [5, 0]];

const _originals = new WeakMap();
export class ObservationRecord {
    constructor(init = {}) {
        this.soc = init.soc !== undefined ? init.soc : 73.5;
        this.battery_voltage = init.battery_voltage !== undefined ? init.battery_voltage : 48.25;
        this.battery_current = init.battery_current !== undefined ? init.battery_current : -1.5;
        this.alarm_status_1 = init.alarm_status_1 !== undefined ? init.alarm_status_1 : 2;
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
        rec.soc = res[0];
        rec.battery_voltage = res[1];
        rec.battery_current = res[2];
        rec.alarm_status_1 = res[3];
        return rec;
    }

    encode(out) {
        const saved = _originals.get(this);
        const wire = saved ? saved.data : SAMPLE_FRAME;
        if (!(out instanceof Uint8Array) || out.length < wire.length) return -1;
        out.set(wire);
        const view = new DataView(out.buffer, out.byteOffset, out.byteLength);
        const [pos0, le0] = saved ? saved.positions[0] : [0, true];
        view.setFloat64(pos0, this.soc, le0);
        const [pos1, le1] = saved ? saved.positions[1] : [16, true];
        view.setFloat64(pos1, this.battery_voltage, le1);
        const [pos2, le2] = saved ? saved.positions[2] : [24, true];
        view.setFloat64(pos2, this.battery_current, le2);
        const [pos3, le3] = saved ? saved.positions[3] : [40, true];
        view.setUint8(pos3, this.alarm_status_1, le3);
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

const indexedOps = new Set(["agilex.wire.encode", "agilex.wire.decode", "agilex.feedback.submit", "agilex.feedback.take", "agilex.command.submit", "agilex.command.result"]);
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

    version() { return globalThis.wros.raw["agilex.version"](); }
    profile() { return globalThis.wros.raw["agilex.profile"](); }

    encodeWire(typeId, bigEndian, src, dst) {
        const sel = BigInt(typeId >>> 0) | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0n);
        return callRawIo("agilex.wire.encode", sel, this.memoryIndex, src, dst);
    }

    decodeWire(typeId, rmwBuffer, src, dst) {
        const sel = BigInt(typeId >>> 0) | (rmwBuffer ? RMW_BUFFER_FLAG : 0n);
        return callRawIo("agilex.wire.decode", sel, this.memoryIndex, src, dst);
    }
    feedbackSubmit(req, dst) { return callRawIo("agilex.feedback.submit", this.capability, this.memoryIndex, req, dst); }
    feedbackTake(req, dst) { return callRawIo("agilex.feedback.take", this.capability, this.memoryIndex, req, dst); }
    commandSubmit(req, dst) { return callRawIo("agilex.command.submit", this.capability, this.memoryIndex, req, dst); }
    commandResult(req, dst) { return callRawIo("agilex.command.result", this.capability, this.memoryIndex, req, dst); }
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

export const DOMAIN_DOF = 6;
export const DOMAIN_CONTROL_HZ = 200;
export const DomainEnums = Object.freeze({
    AGILEX_CTRL_IDLE: 0,
    AGILEX_CTRL_CAN: 1,
    AGILEX_CTRL_RC: 2,
    AGILEX_LIGHT_CONST_ON: 1,
    AGILEX_LIGHT_BREATH: 2,
    AGILEX_PARK_OFF: 0,
    AGILEX_PARK_ON: 1,
    AGILEX_GRIPPER_ENABLE: 1,
});

export class AgilexChassisModeCmd {
    constructor(init = {}) {
        this.ctrlModeCode = init.ctrlModeCode !== undefined ? init.ctrlModeCode : 1;
        this.parkBrakeFlag = init.parkBrakeFlag !== undefined ? init.parkBrakeFlag : 0;
        this.canBusIdx = init.canBusIdx !== undefined ? init.canBusIdx : 0;
        this.baseStateReq = init.baseStateReq !== undefined ? init.baseStateReq : 1;
        this.watchdogMs = init.watchdogMs !== undefined ? init.watchdogMs : 100;
    }
    static sample() { return new AgilexChassisModeCmd(); }
    validate() {
        if (!Number.isInteger(this.ctrlModeCode) || this.ctrlModeCode < 0 || this.ctrlModeCode > 3) return false;
        if (!Number.isInteger(this.parkBrakeFlag) || this.parkBrakeFlag < 0 || this.parkBrakeFlag > 1) return false;
        if (!Number.isInteger(this.canBusIdx) || this.canBusIdx < 0 || this.canBusIdx > 3) return false;
        if (!Number.isInteger(this.baseStateReq) || this.baseStateReq < 0 || this.baseStateReq > 4) return false;
        if (!Number.isInteger(this.watchdogMs) || this.watchdogMs < 20 || this.watchdogMs > 2000) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 1; out[1] = 3; out[2] = 82; out[3] = 87;
        const v0 = this.ctrlModeCode | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.parkBrakeFlag | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.canBusIdx | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.baseStateReq | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.watchdogMs | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464992513) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 3) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 1) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < 0 || v2 > 3) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < 0 || v3 > 4) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 20 || v4 > 2000) return null;
        const r = Object.create(AgilexChassisModeCmd.prototype);
        r.ctrlModeCode = v0;
        r.parkBrakeFlag = v1;
        r.canBusIdx = v2;
        r.baseStateReq = v3;
        r.watchdogMs = v4;
        return r;
    }
}

export class AgilexTwistArmCmd {
    constructor(init = {}) {
        this.driveModeCode = init.driveModeCode !== undefined ? init.driveModeCode : 1;
        this.armJointIdx = init.armJointIdx !== undefined ? init.armJointIdx : 0;
        this.linearXMmS = init.linearXMmS !== undefined ? init.linearXMmS : 600;
        this.angularZMradS = init.angularZMradS !== undefined ? init.angularZMradS : 300;
        this.jointPosMrad = init.jointPosMrad !== undefined ? init.jointPosMrad : 420;
    }
    static sample() { return new AgilexTwistArmCmd(); }
    validate() {
        if (!Number.isInteger(this.driveModeCode) || this.driveModeCode < 0 || this.driveModeCode > 3) return false;
        if (!Number.isInteger(this.armJointIdx) || this.armJointIdx < 0 || this.armJointIdx > 5) return false;
        if (!Number.isInteger(this.linearXMmS) || this.linearXMmS < -3000 || this.linearXMmS > 3000) return false;
        if (!Number.isInteger(this.angularZMradS) || this.angularZMradS < -2500 || this.angularZMradS > 2500) return false;
        if (!Number.isInteger(this.jointPosMrad) || this.jointPosMrad < -3142 || this.jointPosMrad > 3142) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 2; out[1] = 3; out[2] = 82; out[3] = 87;
        const v0 = this.driveModeCode | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.armJointIdx | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.linearXMmS | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.angularZMradS | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.jointPosMrad | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464992514) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 3) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 5) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < -3000 || v2 > 3000) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < -2500 || v3 > 2500) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < -3142 || v4 > 3142) return null;
        const r = Object.create(AgilexTwistArmCmd.prototype);
        r.driveModeCode = v0;
        r.armJointIdx = v1;
        r.linearXMmS = v2;
        r.angularZMradS = v3;
        r.jointPosMrad = v4;
        return r;
    }
}

export class AgilexPiperGripperCmd {
    constructor(init = {}) {
        this.gripperEnableFlag = init.gripperEnableFlag !== undefined ? init.gripperEnableFlag : 1;
        this.strokeUm = init.strokeUm !== undefined ? init.strokeUm : 35000;
        this.effortMn = init.effortMn !== undefined ? init.effortMn : 15000;
        this.lightModeCode = init.lightModeCode !== undefined ? init.lightModeCode : 1;
        this.lightPct = init.lightPct !== undefined ? init.lightPct : 80;
    }
    static sample() { return new AgilexPiperGripperCmd(); }
    validate() {
        if (!Number.isInteger(this.gripperEnableFlag) || this.gripperEnableFlag < 0 || this.gripperEnableFlag > 1) return false;
        if (!Number.isInteger(this.strokeUm) || this.strokeUm < 0 || this.strokeUm > 70000) return false;
        if (!Number.isInteger(this.effortMn) || this.effortMn < 500 || this.effortMn > 50000) return false;
        if (!Number.isInteger(this.lightModeCode) || this.lightModeCode < 0 || this.lightModeCode > 3) return false;
        if (!Number.isInteger(this.lightPct) || this.lightPct < 0 || this.lightPct > 100) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 3; out[1] = 3; out[2] = 82; out[3] = 87;
        const v0 = this.gripperEnableFlag | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.strokeUm | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.effortMn | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.lightModeCode | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.lightPct | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464992515) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 1) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 70000) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < 500 || v2 > 50000) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < 0 || v3 > 3) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 0 || v4 > 100) return null;
        const r = Object.create(AgilexPiperGripperCmd.prototype);
        r.gripperEnableFlag = v0;
        r.strokeUm = v1;
        r.effortMn = v2;
        r.lightModeCode = v3;
        r.lightPct = v4;
        return r;
    }
}

export class AgilexPlatformTelemetry {
    constructor(init = {}) {
        this.ctrlModeCode = init.ctrlModeCode !== undefined ? init.ctrlModeCode : 1;
        this.bmsVoltageMv = init.bmsVoltageMv !== undefined ? init.bmsVoltageMv : 26400;
        this.bmsCurrentMa = init.bmsCurrentMa !== undefined ? init.bmsCurrentMa : 3200;
        this.measVelMmS = init.measVelMmS !== undefined ? init.measVelMmS : 595;
        this.faultCodeWord = init.faultCodeWord !== undefined ? init.faultCodeWord : 0;
    }
    static sample() { return new AgilexPlatformTelemetry(); }
    validate() {
        if (!Number.isInteger(this.ctrlModeCode) || this.ctrlModeCode < 0 || this.ctrlModeCode > 3) return false;
        if (!Number.isInteger(this.bmsVoltageMv) || this.bmsVoltageMv < 20000 || this.bmsVoltageMv > 30500) return false;
        if (!Number.isInteger(this.bmsCurrentMa) || this.bmsCurrentMa < -50000 || this.bmsCurrentMa > 50000) return false;
        if (!Number.isInteger(this.measVelMmS) || this.measVelMmS < -3000 || this.measVelMmS > 3000) return false;
        if (!Number.isInteger(this.faultCodeWord) || this.faultCodeWord < 0 || this.faultCodeWord > 65535) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 4; out[1] = 3; out[2] = 82; out[3] = 87;
        const v0 = this.ctrlModeCode | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.bmsVoltageMv | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.bmsCurrentMa | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.measVelMmS | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.faultCodeWord | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464992516) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 3) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 20000 || v1 > 30500) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < -50000 || v2 > 50000) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < -3000 || v3 > 3000) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 0 || v4 > 65535) return null;
        const r = Object.create(AgilexPlatformTelemetry.prototype);
        r.ctrlModeCode = v0;
        r.bmsVoltageMv = v1;
        r.bmsCurrentMa = v2;
        r.measVelMmS = v3;
        r.faultCodeWord = v4;
        return r;
    }
}

export class AgilexChassisModeClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    enableCanControlMode(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class AgilexMobilityArmClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    sendMotionTwistOrJoint(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class AgilexPiperGripperClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    setGripperAndLights(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class AgilexPlatformTelemetryClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    decodeBmsAndMotion(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitFeedbackSeq(seq, wire, dst);
    }
}

export const MUJOCO_SUBMIT_BYTES = 288;
export const MUJOCO_RESULT_BYTES = 40;
export const MUJOCO_STATUS_OUT_OF_RANGE = 13n;
export const MUJOCO_NQ = 8;
export const MUJOCO_NV = 8;
export const MUJOCO_NU = 7;
export const MUJOCO_DIRECT_STEPS = 128;
const NATIVE_METHOD_CHUNKS = [
    ",ScoutBase::Connect,ScoutBase::EnableCommandedMode,ScoutBase::SetMotionCommand,ScoutBase::SetLightCommand,ScoutBase::GetRobotState,ScoutBase::GetActuatorState,ScoutBase::GetBmsStatus,ScoutBase::ResetErrorStatus,PiperInterface::EnableArm,PiperInterface::DisableArm,PiperInterface::JointCtrl,PiperInterface::EndPoseCtrl,PiperInterface::GripperCtrl,PiperInterface::EmergencyStop,PiperInterface::GetArmStatus,PiperInterface::GetJointFeedback,",
];
const NATIVE_GROUP_CHUNKS = [
    ",scout_msgs,piper_msgs,ugv_sdk,",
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
