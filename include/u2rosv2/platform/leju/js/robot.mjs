/** Complete QuickJS WasmMTE platform extension bindings and RobotClient for leju. */
import * as obs from "./observation.mjs";

export const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.leju.v1";
export const DEFAULT_VERSION = 65536;
export const DEFAULT_PROFILE_ID = 1738202912;
export const HAS_PROFILE = true;
export const HAS_RT = false;
export const BIG_ENDIAN_CDR_FLAG = 1n << 32n;
export const RMW_BUFFER_FLAG = 1n << 33n;
export const PROFILE_COUNT = 2;
export const WIRE_TYPE_COUNT = 1;
export const OFFICIAL_RECORD_COUNT = 17;
export const OFFICIAL_CONSTANT_COUNT = 13;
export const ROUTE_COUNT = 6;
export const ROUTE_SAMPLE_COUNT = 6;
export const FEEDBACK_ROUTE_COUNT = 2;
export const COMMAND_ROUTE_COUNT = 4;
export const RT_OP_COUNT = 0;
export const NATIVE_METHOD_COUNT = 16;

export const Profiles = Object.freeze({
    PROFILE_KUAVO_ROS2_1_0_0: 3019308907,
    PROFILE_KUAVO_1_0_0: 1738202912,
});

export const WireTypes = Object.freeze({
    WIRE_TYPE_KUAVO_MSGS_BATTERYINFO: 1,
});

export const OfficialConstants = Object.freeze({
    CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_KEEP: 0,
    CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_AUTO: 1,
    CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_EXTERN: 2,
    CONST_KUAVO_MSGS_MSG_BATTERYINFO_BATT_STATUS_DISCHARGING: 0,
    CONST_KUAVO_MSGS_MSG_BATTERYINFO_BATT_STATUS_CHARGING: 1,
    CONST_KUAVO_MSGS_MSG_ROBOTHANDPOSITION_HAND_LEFT: 0,
    CONST_KUAVO_MSGS_MSG_ROBOTHANDPOSITION_HAND_RIGHT: 1,
    CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_TROT: 2,
    CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_STANCE: 0,
    CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_WALK: 1,
    CONST_KUAVO_MSGS_MSG_SENSORSDATA_KUAVO_CONTROL_HZ: 500,
    CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_RL: 3,
    CONST_KUAVO_MSGS_SRV_CHANGEARMCTRLMODE_RESULT_OK: 0,
});

export const OFFICIAL_RECORDS = Object.freeze([
    "kuavo_msgs/BatteryInfo", "kuavo_msgs/msg/BatteryInfo", "kuavo_msgs/msg/sensorsData", "kuavo_msgs/msg/jointCmd",
    "kuavo_msgs/msg/jointData", "kuavo_msgs/msg/imuData", "kuavo_msgs/msg/endEffectorData", "kuavo_msgs/msg/robotHandPosition",
    "kuavo_msgs/msg/robotHeadMotionData", "kuavo_msgs/msg/gaitTimeName", "kuavo_msgs/msg/footPose", "kuavo_msgs/srv/changeArmCtrlMode_Request",
    "kuavo_msgs/srv/changeArmCtrlMode_Response", "kuavo_msgs/srv/changeTorsoCtrlMode_Request", "kuavo_msgs/srv/changeTorsoCtrlMode_Response", "kuavo_msgs/srv/fkSrv_Request",
    "kuavo_msgs/srv/fkSrv_Response"
]);
export const ROUTES = Object.freeze([
    "/leju/read", "/leju/read", "/leju/publish", "/leju/call",
    "/leju/call", "/leju/publish"
]);
export const FEEDBACK_ROUTES = Object.freeze([
    "/leju/read"
]);
export const COMMAND_ROUTES = Object.freeze([
    "/leju/publish", "/leju/call"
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

export const SAMPLE_FRAME = new Uint8Array([0x00, 0x6e, 0xbe, 0x00, 0x00, 0xcc, 0xf7, 0xff, 0xff, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x41, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xfd, 0xff, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00]);
const _OBS_REQS = [[1, 0], [2, 0], [5, 0], [8, 1]];

const _originals = new WeakMap();
export class ObservationRecord {
    constructor(init = {}) {
        this.voltage = init.voltage !== undefined ? init.voltage : 48750;
        this.current = init.current !== undefined ? init.current : -2100;
        this.percentage = init.percentage !== undefined ? init.percentage : 65;
        this.temperatures = init.temperatures !== undefined ? init.temperatures : -3;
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
        rec.voltage = res[0];
        rec.current = res[1];
        rec.percentage = res[2];
        rec.temperatures = res[3];
        return rec;
    }

    encode(out) {
        const saved = _originals.get(this);
        const wire = saved ? saved.data : SAMPLE_FRAME;
        if (!(out instanceof Uint8Array) || out.length < wire.length) return -1;
        out.set(wire);
        const view = new DataView(out.buffer, out.byteOffset, out.byteLength);
        const [pos0, le0] = saved ? saved.positions[0] : [1, true];
        view.setUint32(pos0, this.voltage, le0);
        const [pos1, le1] = saved ? saved.positions[1] : [5, true];
        view.setInt32(pos1, this.current, le1);
        const [pos2, le2] = saved ? saved.positions[2] : [17, true];
        view.setUint8(pos2, this.percentage, le2);
        const [pos3, le3] = saved ? saved.positions[3] : [26, true];
        view.setInt16(pos3, this.temperatures, le3);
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

const indexedOps = new Set(["leju.wire.encode", "leju.wire.decode", "leju.feedback.submit", "leju.feedback.take", "leju.command.submit", "leju.command.result"]);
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

    version() { return globalThis.wros.raw["leju.version"](); }
    profile() { return globalThis.wros.raw["leju.profile"](); }

    encodeWire(typeId, bigEndian, src, dst) {
        const sel = BigInt(typeId >>> 0) | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0n);
        return callRawIo("leju.wire.encode", sel, this.memoryIndex, src, dst);
    }

    decodeWire(typeId, rmwBuffer, src, dst) {
        const sel = BigInt(typeId >>> 0) | (rmwBuffer ? RMW_BUFFER_FLAG : 0n);
        return callRawIo("leju.wire.decode", sel, this.memoryIndex, src, dst);
    }
    feedbackSubmit(req, dst) { return callRawIo("leju.feedback.submit", this.capability, this.memoryIndex, req, dst); }
    feedbackTake(req, dst) { return callRawIo("leju.feedback.take", this.capability, this.memoryIndex, req, dst); }
    commandSubmit(req, dst) { return callRawIo("leju.command.submit", this.capability, this.memoryIndex, req, dst); }
    commandResult(req, dst) { return callRawIo("leju.command.result", this.capability, this.memoryIndex, req, dst); }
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

export const DOMAIN_DOF = 28;
export const DOMAIN_CONTROL_HZ = 500;
export const DomainEnums = Object.freeze({
    KUAVO_PHASE_PASSIVE: 0,
    KUAVO_PHASE_STAND: 1,
    KUAVO_PHASE_TROT_WALK: 2,
    KUAVO_PHASE_ARM_TRAJ: 3,
    KUAVO_ARM_MODE_AUTO: 2,
    KUAVO_HAND_SIDE_LEFT: 0,
    KUAVO_HAND_SIDE_RIGHT: 1,
    KUAVO_BMS_NORMAL: 1,
});

export class KuavoPhaseModeCmd {
    constructor(init = {}) {
        this.gaitPhaseCode = init.gaitPhaseCode !== undefined ? init.gaitPhaseCode : 2;
        this.armCtrlMode = init.armCtrlMode !== undefined ? init.armCtrlMode : 2;
        this.chassisEnableBit = init.chassisEnableBit !== undefined ? init.chassisEnableBit : 1;
        this.calibZeroBit = init.calibZeroBit !== undefined ? init.calibZeroBit : 0;
        this.watchdogMs = init.watchdogMs !== undefined ? init.watchdogMs : 100;
    }
    static sample() { return new KuavoPhaseModeCmd(); }
    validate() {
        if (!Number.isInteger(this.gaitPhaseCode) || this.gaitPhaseCode < 0 || this.gaitPhaseCode > 6) return false;
        if (!Number.isInteger(this.armCtrlMode) || this.armCtrlMode < 0 || this.armCtrlMode > 3) return false;
        if (!Number.isInteger(this.chassisEnableBit) || this.chassisEnableBit < 0 || this.chassisEnableBit > 1) return false;
        if (!Number.isInteger(this.calibZeroBit) || this.calibZeroBit < 0 || this.calibZeroBit > 1) return false;
        if (!Number.isInteger(this.watchdogMs) || this.watchdogMs < 10 || this.watchdogMs > 5000) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 1; out[1] = 18; out[2] = 82; out[3] = 87;
        const v0 = this.gaitPhaseCode | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.armCtrlMode | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.chassisEnableBit | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.calibZeroBit | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.watchdogMs | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464996353) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 6) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 3) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < 0 || v2 > 1) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < 0 || v3 > 1) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 10 || v4 > 5000) return null;
        const r = Object.create(KuavoPhaseModeCmd.prototype);
        r.gaitPhaseCode = v0;
        r.armCtrlMode = v1;
        r.chassisEnableBit = v2;
        r.calibZeroBit = v3;
        r.watchdogMs = v4;
        return r;
    }
}

export class KuavoWholeBodyJointCmd {
    constructor(init = {}) {
        this.jointSlotIdx = init.jointSlotIdx !== undefined ? init.jointSlotIdx : 4;
        this.qDesMrad = init.qDesMrad !== undefined ? init.qDesMrad : 320;
        this.dqDesMradS = init.dqDesMradS !== undefined ? init.dqDesMradS : 600;
        this.cmdVxMmS = init.cmdVxMmS !== undefined ? init.cmdVxMmS : 450;
        this.cmdWzMradS = init.cmdWzMradS !== undefined ? init.cmdWzMradS : 0;
    }
    static sample() { return new KuavoWholeBodyJointCmd(); }
    validate() {
        if (!Number.isInteger(this.jointSlotIdx) || this.jointSlotIdx < 0 || this.jointSlotIdx > 27) return false;
        if (!Number.isInteger(this.qDesMrad) || this.qDesMrad < -3142 || this.qDesMrad > 3142) return false;
        if (!Number.isInteger(this.dqDesMradS) || this.dqDesMradS < -8000 || this.dqDesMradS > 8000) return false;
        if (!Number.isInteger(this.cmdVxMmS) || this.cmdVxMmS < -1200 || this.cmdVxMmS > 1500) return false;
        if (!Number.isInteger(this.cmdWzMradS) || this.cmdWzMradS < -1200 || this.cmdWzMradS > 1200) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 2; out[1] = 18; out[2] = 82; out[3] = 87;
        const v0 = this.jointSlotIdx | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.qDesMrad | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.dqDesMradS | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.cmdVxMmS | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.cmdWzMradS | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464996354) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 27) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < -3142 || v1 > 3142) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < -8000 || v2 > 8000) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < -1200 || v3 > 1500) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < -1200 || v4 > 1200) return null;
        const r = Object.create(KuavoWholeBodyJointCmd.prototype);
        r.jointSlotIdx = v0;
        r.qDesMrad = v1;
        r.dqDesMradS = v2;
        r.cmdVxMmS = v3;
        r.cmdWzMradS = v4;
        return r;
    }
}

export class KuavoDexHandHeadCmd {
    constructor(init = {}) {
        this.handSideCode = init.handSideCode !== undefined ? init.handSideCode : 1;
        this.fingerMask = init.fingerMask !== undefined ? init.fingerMask : 31;
        this.graspPermille = init.graspPermille !== undefined ? init.graspPermille : 700;
        this.headYawMrad = init.headYawMrad !== undefined ? init.headYawMrad : 100;
        this.headPitchMrad = init.headPitchMrad !== undefined ? init.headPitchMrad : -150;
    }
    static sample() { return new KuavoDexHandHeadCmd(); }
    validate() {
        if (!Number.isInteger(this.handSideCode) || this.handSideCode < 0 || this.handSideCode > 1) return false;
        if (!Number.isInteger(this.fingerMask) || this.fingerMask < 0 || this.fingerMask > 63) return false;
        if (!Number.isInteger(this.graspPermille) || this.graspPermille < 0 || this.graspPermille > 1000) return false;
        if (!Number.isInteger(this.headYawMrad) || this.headYawMrad < -1200 || this.headYawMrad > 1200) return false;
        if (!Number.isInteger(this.headPitchMrad) || this.headPitchMrad < -600 || this.headPitchMrad > 600) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 3; out[1] = 18; out[2] = 82; out[3] = 87;
        const v0 = this.handSideCode | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.fingerMask | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.graspPermille | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.headYawMrad | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.headPitchMrad | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464996355) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 1) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 63) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < 0 || v2 > 1000) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < -1200 || v3 > 1200) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < -600 || v4 > 600) return null;
        const r = Object.create(KuavoDexHandHeadCmd.prototype);
        r.handSideCode = v0;
        r.fingerMask = v1;
        r.graspPermille = v2;
        r.headYawMrad = v3;
        r.headPitchMrad = v4;
        return r;
    }
}

export class KuavoHumanoidTelemetry {
    constructor(init = {}) {
        this.gaitPhaseCode = init.gaitPhaseCode !== undefined ? init.gaitPhaseCode : 2;
        this.packVoltageMv = init.packVoltageMv !== undefined ? init.packVoltageMv : 51200;
        this.battSocPct = init.battSocPct !== undefined ? init.battSocPct : 86;
        this.jointQMrad = init.jointQMrad !== undefined ? init.jointQMrad : 318;
        this.tempMaxMc = init.tempMaxMc !== undefined ? init.tempMaxMc : 38500;
    }
    static sample() { return new KuavoHumanoidTelemetry(); }
    validate() {
        if (!Number.isInteger(this.gaitPhaseCode) || this.gaitPhaseCode < 0 || this.gaitPhaseCode > 6) return false;
        if (!Number.isInteger(this.packVoltageMv) || this.packVoltageMv < 38000 || this.packVoltageMv > 58800) return false;
        if (!Number.isInteger(this.battSocPct) || this.battSocPct < 0 || this.battSocPct > 100) return false;
        if (!Number.isInteger(this.jointQMrad) || this.jointQMrad < -3142 || this.jointQMrad > 3142) return false;
        if (!Number.isInteger(this.tempMaxMc) || this.tempMaxMc < -10000 || this.tempMaxMc > 90000) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 4; out[1] = 18; out[2] = 82; out[3] = 87;
        const v0 = this.gaitPhaseCode | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.packVoltageMv | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.battSocPct | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.jointQMrad | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.tempMaxMc | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464996356) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 6) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 38000 || v1 > 58800) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < 0 || v2 > 100) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < -3142 || v3 > 3142) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < -10000 || v4 > 90000) return null;
        const r = Object.create(KuavoHumanoidTelemetry.prototype);
        r.gaitPhaseCode = v0;
        r.packVoltageMv = v1;
        r.battSocPct = v2;
        r.jointQMrad = v3;
        r.tempMaxMc = v4;
        return r;
    }
}

export class KuavoPhaseLifecycleClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    changeGaitPhaseAndArmMode(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class KuavoWholeBodyMotionClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    publishWholeBodyCmd(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class KuavoDexHandHeadClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    controlDexHandAndHead(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class KuavoHumanoidTelemetryClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    readBatteryAndSensors(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitFeedbackSeq(seq, wire, dst);
    }
}

export const MUJOCO_SUBMIT_BYTES = 288;
export const MUJOCO_RESULT_BYTES = 40;
export const MUJOCO_STATUS_OUT_OF_RANGE = 13n;
export const MUJOCO_NQ = 15;
export const MUJOCO_NV = 13;
export const MUJOCO_NU = 3;
export const MUJOCO_DIRECT_STEPS = 128;
const NATIVE_METHOD_CHUNKS = [
    ",KuavoRobot::init,KuavoRobot::controlArm,KuavoRobot::controlHand,KuavoRobot::controlHead,KuavoRobot::walk,KuavoRobot::stance,KuavoRobot::trot,KuavoRobot::changeArmCtrlMode,KuavoRobot::changeTorsoCtrlMode,KuavoRobot::getRobotState,KuavoRobot::getBatteryInfo,KuavoRobot::getImuData,KuavoRobot::solveFK,KuavoRobot::solveIK,KuavoRobot::emergencyStop,KuavoRobot::resetFault,",
];
const NATIVE_GROUP_CHUNKS = [
    ",kuavo_msgs,kuavo_sdk,",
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
