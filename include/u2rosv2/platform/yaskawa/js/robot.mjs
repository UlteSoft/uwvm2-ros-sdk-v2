/** Complete QuickJS WasmMTE platform extension bindings and RobotClient for yaskawa. */
import * as obs from "./observation.mjs";

export const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.yaskawa.v1";
export const DEFAULT_VERSION = 512;
export const DEFAULT_PROFILE_ID = 2733954916;
export const HAS_PROFILE = true;
export const HAS_RT = false;
export const BIG_ENDIAN_CDR_FLAG = 1n << 32n;
export const RMW_BUFFER_FLAG = 1n << 33n;
export const PROFILE_COUNT = 1;
export const WIRE_TYPE_COUNT = 1;
export const OFFICIAL_RECORD_COUNT = 19;
export const OFFICIAL_CONSTANT_COUNT = 13;
export const ROUTE_COUNT = 3;
export const ROUTE_SAMPLE_COUNT = 3;
export const FEEDBACK_ROUTE_COUNT = 1;
export const COMMAND_ROUTE_COUNT = 2;
export const RT_OP_COUNT = 0;
export const NATIVE_METHOD_COUNT = 16;

export const Profiles = Object.freeze({
    PROFILE_MOTOROS2_0_2_0: 2733954916,
});

export const WireTypes = Object.freeze({
    WIRE_TYPE_MOTOROS2_INTERFACES_ERRORINFO: 1,
});

export const OfficialConstants = Object.freeze({
    CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_READY: 0,
    CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_UNSPECIFIED: 1,
    CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_ALARM: 2,
    CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_HOLD: 4,
    CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_SUCCESS: 0,
    CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_BUSY: 1,
    CONST_MOTOROS2_INTERFACES_MSG_ERRORINFO_ERR_NOT_IN_REMOTE: 1027,
    CONST_MOTOROS2_INTERFACES_SRV_STARTTRAJMODE_RESULT_OK: 0,
    CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_ESTOP: 8,
    CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_SERVO_OFF: 16,
    CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_INVALID_DATA: 2,
    CONST_MOTOROS2_INTERFACES_MSG_ERRORINFO_ERR_INVALID_FRAME: 1028,
    CONST_MOTOROS2_INTERFACES_SRV_STARTTRAJMODE_RESULT_NOT_READY: 1,
});

export const OFFICIAL_RECORDS = Object.freeze([
    "motoros2_interfaces/ErrorInfo", "motoros2_interfaces/msg/ErrorInfo", "motoros2_interfaces/msg/MotionReady", "motoros2_interfaces/msg/QueueResultEnum",
    "motoros2_interfaces/srv/StartTrajMode_Request", "motoros2_interfaces/srv/StartTrajMode_Response", "motoros2_interfaces/srv/StopTrajMode_Request", "motoros2_interfaces/srv/StopTrajMode_Response",
    "motoros2_interfaces/srv/ReadSingleIO_Request", "motoros2_interfaces/srv/ReadSingleIO_Response", "motoros2_interfaces/srv/WriteSingleIO_Request", "motoros2_interfaces/srv/WriteSingleIO_Response",
    "motoros2_interfaces/srv/ResetError_Request", "motoros2_interfaces/srv/ResetError_Response", "motoros2_interfaces/msg/LogItem", "motoros2_interfaces/srv/StartPointQueueMode_Request",
    "motoros2_interfaces/srv/StartPointQueueMode_Response", "motoros2_interfaces/srv/SelectTool_Request", "motoros2_interfaces/srv/SelectTool_Response"
]);
export const ROUTES = Object.freeze([
    "/yaskawa/read", "/yaskawa/publish", "/yaskawa/call"
]);
export const FEEDBACK_ROUTES = Object.freeze([
    "/yaskawa/read"
]);
export const COMMAND_ROUTES = Object.freeze([
    "/yaskawa/publish", "/yaskawa/call"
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

export const SAMPLE_FRAME = new Uint8Array([0x00, 0x01, 0x00, 0x00, 0x03, 0x04, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00, 0xfe, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xe8, 0x03, 0x00, 0x00]);
const _OBS_REQS = [[0, 0], [2, 0], [3, 0], [4, 0]];

const _originals = new WeakMap();
export class ObservationRecord {
    constructor(init = {}) {
        this.number = init.number !== undefined ? init.number : 1027;
        this.sub_code = init.sub_code !== undefined ? init.sub_code : -2;
        this.datetime_sec = init.datetime_sec !== undefined ? init.datetime_sec : -1;
        this.datetime_nanosec = init.datetime_nanosec !== undefined ? init.datetime_nanosec : 1000;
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
        rec.number = res[0];
        rec.sub_code = res[1];
        rec.datetime_sec = res[2];
        rec.datetime_nanosec = res[3];
        return rec;
    }

    encode(out) {
        const saved = _originals.get(this);
        const wire = saved ? saved.data : SAMPLE_FRAME;
        if (!(out instanceof Uint8Array) || out.length < wire.length) return -1;
        out.set(wire);
        const view = new DataView(out.buffer, out.byteOffset, out.byteLength);
        const [pos0, le0] = saved ? saved.positions[0] : [4, true];
        view.setUint32(pos0, this.number, le0);
        const [pos1, le1] = saved ? saved.positions[1] : [20, true];
        view.setInt32(pos1, this.sub_code, le1);
        const [pos2, le2] = saved ? saved.positions[2] : [24, true];
        view.setInt32(pos2, this.datetime_sec, le2);
        const [pos3, le3] = saved ? saved.positions[3] : [28, true];
        view.setUint32(pos3, this.datetime_nanosec, le3);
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

const indexedOps = new Set(["yaskawa.wire.encode", "yaskawa.wire.decode", "yaskawa.feedback.submit", "yaskawa.feedback.take", "yaskawa.command.submit", "yaskawa.command.result"]);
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

    version() { return globalThis.wros.raw["yaskawa.version"](); }
    profile() { return globalThis.wros.raw["yaskawa.profile"](); }

    encodeWire(typeId, bigEndian, src, dst) {
        const sel = BigInt(typeId >>> 0) | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0n);
        return callRawIo("yaskawa.wire.encode", sel, this.memoryIndex, src, dst);
    }

    decodeWire(typeId, rmwBuffer, src, dst) {
        const sel = BigInt(typeId >>> 0) | (rmwBuffer ? RMW_BUFFER_FLAG : 0n);
        return callRawIo("yaskawa.wire.decode", sel, this.memoryIndex, src, dst);
    }
    feedbackSubmit(req, dst) { return callRawIo("yaskawa.feedback.submit", this.capability, this.memoryIndex, req, dst); }
    feedbackTake(req, dst) { return callRawIo("yaskawa.feedback.take", this.capability, this.memoryIndex, req, dst); }
    commandSubmit(req, dst) { return callRawIo("yaskawa.command.submit", this.capability, this.memoryIndex, req, dst); }
    commandResult(req, dst) { return callRawIo("yaskawa.command.result", this.capability, this.memoryIndex, req, dst); }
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
export const DOMAIN_CONTROL_HZ = 250;
export const DomainEnums = Object.freeze({
    MOTOROS2_READY_CODE: 0,
    MOTOROS2_SERVOS_ON: 1,
    MOTOROS2_TRAJ_ACTIVE: 1,
    MOTOROS2_TRAJ_ABORT: 2,
    MOTOROS2_ERR_NOT_READY: 1027,
    MOTOROS2_IO_INPUT: 0,
    MOTOROS2_IO_OUTPUT: 1,
    MOTOROS2_GROUP_R1: 0,
});

export class MotoRos2TrajModeCmd {
    constructor(init = {}) {
        this.trajModeOp = init.trajModeOp !== undefined ? init.trajModeOp : 1;
        this.servoEnableBit = init.servoEnableBit !== undefined ? init.servoEnableBit : 1;
        this.motionGroupIdx = init.motionGroupIdx !== undefined ? init.motionGroupIdx : 0;
        this.clearAlarmBit = init.clearAlarmBit !== undefined ? init.clearAlarmBit : 1;
        this.watchdogMs = init.watchdogMs !== undefined ? init.watchdogMs : 100;
    }
    static sample() { return new MotoRos2TrajModeCmd(); }
    validate() {
        if (!Number.isInteger(this.trajModeOp) || this.trajModeOp < 0 || this.trajModeOp > 3) return false;
        if (!Number.isInteger(this.servoEnableBit) || this.servoEnableBit < 0 || this.servoEnableBit > 1) return false;
        if (!Number.isInteger(this.motionGroupIdx) || this.motionGroupIdx < 0 || this.motionGroupIdx > 3) return false;
        if (!Number.isInteger(this.clearAlarmBit) || this.clearAlarmBit < 0 || this.clearAlarmBit > 1) return false;
        if (!Number.isInteger(this.watchdogMs) || this.watchdogMs < 10 || this.watchdogMs > 5000) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 1; out[1] = 36; out[2] = 82; out[3] = 87;
        const v0 = this.trajModeOp | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.servoEnableBit | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.motionGroupIdx | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.clearAlarmBit | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.watchdogMs | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1465000961) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 3) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 1) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < 0 || v2 > 3) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < 0 || v3 > 1) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 10 || v4 > 5000) return null;
        const r = Object.create(MotoRos2TrajModeCmd.prototype);
        r.trajModeOp = v0;
        r.servoEnableBit = v1;
        r.motionGroupIdx = v2;
        r.clearAlarmBit = v3;
        r.watchdogMs = v4;
        return r;
    }
}

export class MotoRos2JointTrajPtCmd {
    constructor(init = {}) {
        this.groupIdx = init.groupIdx !== undefined ? init.groupIdx : 0;
        this.jointIdx = init.jointIdx !== undefined ? init.jointIdx : 2;
        this.posMrad = init.posMrad !== undefined ? init.posMrad : 523;
        this.velMradS = init.velMradS !== undefined ? init.velMradS : 800;
        this.timeFromStartMs = init.timeFromStartMs !== undefined ? init.timeFromStartMs : 40;
    }
    static sample() { return new MotoRos2JointTrajPtCmd(); }
    validate() {
        if (!Number.isInteger(this.groupIdx) || this.groupIdx < 0 || this.groupIdx > 3) return false;
        if (!Number.isInteger(this.jointIdx) || this.jointIdx < 0 || this.jointIdx > 5) return false;
        if (!Number.isInteger(this.posMrad) || this.posMrad < -3142 || this.posMrad > 3142) return false;
        if (!Number.isInteger(this.velMradS) || this.velMradS < -4000 || this.velMradS > 4000) return false;
        if (!Number.isInteger(this.timeFromStartMs) || this.timeFromStartMs < 4 || this.timeFromStartMs > 30000) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 2; out[1] = 36; out[2] = 82; out[3] = 87;
        const v0 = this.groupIdx | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.jointIdx | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.posMrad | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.velMradS | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.timeFromStartMs | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1465000962) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 3) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 5) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < -3142 || v2 > 3142) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < -4000 || v3 > 4000) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 4 || v4 > 30000) return null;
        const r = Object.create(MotoRos2JointTrajPtCmd.prototype);
        r.groupIdx = v0;
        r.jointIdx = v1;
        r.posMrad = v2;
        r.velMradS = v3;
        r.timeFromStartMs = v4;
        return r;
    }
}

export class MotoRos2SingleIoCmd {
    constructor(init = {}) {
        this.ioWriteBit = init.ioWriteBit !== undefined ? init.ioWriteBit : 1;
        this.ioAddress = init.ioAddress !== undefined ? init.ioAddress : 1001;
        this.ioByteVal = init.ioByteVal !== undefined ? init.ioByteVal : 1;
        this.groupIoWidth = init.groupIoWidth !== undefined ? init.groupIoWidth : 8;
        this.registerVal = init.registerVal !== undefined ? init.registerVal : 42;
    }
    static sample() { return new MotoRos2SingleIoCmd(); }
    validate() {
        if (!Number.isInteger(this.ioWriteBit) || this.ioWriteBit < 0 || this.ioWriteBit > 1) return false;
        if (!Number.isInteger(this.ioAddress) || this.ioAddress < 1 || this.ioAddress > 4096) return false;
        if (!Number.isInteger(this.ioByteVal) || this.ioByteVal < 0 || this.ioByteVal > 255) return false;
        if (!Number.isInteger(this.groupIoWidth) || this.groupIoWidth < 1 || this.groupIoWidth > 16) return false;
        if (!Number.isInteger(this.registerVal) || this.registerVal < 0 || this.registerVal > 65535) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 3; out[1] = 36; out[2] = 82; out[3] = 87;
        const v0 = this.ioWriteBit | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.ioAddress | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.ioByteVal | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.groupIoWidth | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.registerVal | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1465000963) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 1) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 1 || v1 > 4096) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < 0 || v2 > 255) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < 1 || v3 > 16) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 0 || v4 > 65535) return null;
        const r = Object.create(MotoRos2SingleIoCmd.prototype);
        r.ioWriteBit = v0;
        r.ioAddress = v1;
        r.ioByteVal = v2;
        r.groupIoWidth = v3;
        r.registerVal = v4;
        return r;
    }
}

export class MotoRos2ControllerTelemetry {
    constructor(init = {}) {
        this.motionReadyBit = init.motionReadyBit !== undefined ? init.motionReadyBit : 1;
        this.errorCode = init.errorCode !== undefined ? init.errorCode : 1027;
        this.servosOnBit = init.servosOnBit !== undefined ? init.servosOnBit : 1;
        this.measQMrad = init.measQMrad !== undefined ? init.measQMrad : 522;
        this.teachPendantMode = init.teachPendantMode !== undefined ? init.teachPendantMode : 2;
    }
    static sample() { return new MotoRos2ControllerTelemetry(); }
    validate() {
        if (!Number.isInteger(this.motionReadyBit) || this.motionReadyBit < 0 || this.motionReadyBit > 1) return false;
        if (!Number.isInteger(this.errorCode) || this.errorCode < 0 || this.errorCode > 9999) return false;
        if (!Number.isInteger(this.servosOnBit) || this.servosOnBit < 0 || this.servosOnBit > 1) return false;
        if (!Number.isInteger(this.measQMrad) || this.measQMrad < -3142 || this.measQMrad > 3142) return false;
        if (!Number.isInteger(this.teachPendantMode) || this.teachPendantMode < 0 || this.teachPendantMode > 2) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 4; out[1] = 36; out[2] = 82; out[3] = 87;
        const v0 = this.motionReadyBit | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.errorCode | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.servosOnBit | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.measQMrad | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.teachPendantMode | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1465000964) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 1) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 9999) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < 0 || v2 > 1) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < -3142 || v3 > 3142) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 0 || v4 > 2) return null;
        const r = Object.create(MotoRos2ControllerTelemetry.prototype);
        r.motionReadyBit = v0;
        r.errorCode = v1;
        r.servosOnBit = v2;
        r.measQMrad = v3;
        r.teachPendantMode = v4;
        return r;
    }
}

export class MotoRos2ServoModeClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    startTrajectoryMode(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class MotoRos2TrajQueueClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    sendJointTrajectoryPoint(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class MotoRos2IoRegisterClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    writeSingleIoAddress(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class MotoRos2StatusTelemetryClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    decodeErrorInfoAndStatus(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitFeedbackSeq(seq, wire, dst);
    }
}

export const MUJOCO_SUBMIT_BYTES = 288;
export const MUJOCO_RESULT_BYTES = 40;
export const MUJOCO_STATUS_OUT_OF_RANGE = 13n;
export const MUJOCO_NQ = 7;
export const MUJOCO_NV = 7;
export const MUJOCO_NU = 0;
export const MUJOCO_DIRECT_STEPS = 128;
const NATIVE_METHOD_CHUNKS = [
    ",MotoRos2::Init,MotoRos2::StartTrajMode,MotoRos2::StopTrajMode,MotoRos2::ResetError,MotoRos2::StartPointQueueMode,MotoRos2::QueueTrajPoint,MotoRos2::ReadSingleIO,MotoRos2::WriteSingleIO,MotoRos2::ReadGroupIO,MotoRos2::WriteGroupIO,MotoRos2::ReadMRegister,MotoRos2::WriteMRegister,MotoRos2::GetMotionReady,MotoRos2::GetErrorInfo,MotoRos2::SelectTool,MotoRos2::StopPointQueueMode,",
];
const NATIVE_GROUP_CHUNKS = [
    ",motoros2_interfaces,motoros2_client_interface,",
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
