/** Complete QuickJS WasmMTE platform extension bindings and RobotClient for ufactory. */
import * as obs from "./observation.mjs";

export const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.ufactory.v1";
export const DEFAULT_VERSION = 65536;
export const DEFAULT_PROFILE_ID = 740312003;
export const HAS_PROFILE = true;
export const HAS_RT = false;
export const BIG_ENDIAN_CDR_FLAG = 1n << 32n;
export const RMW_BUFFER_FLAG = 1n << 33n;
export const PROFILE_COUNT = 2;
export const WIRE_TYPE_COUNT = 1;
export const OFFICIAL_RECORD_COUNT = 20;
export const OFFICIAL_CONSTANT_COUNT = 13;
export const ROUTE_COUNT = 6;
export const ROUTE_SAMPLE_COUNT = 6;
export const FEEDBACK_ROUTE_COUNT = 2;
export const COMMAND_ROUTE_COUNT = 4;
export const RT_OP_COUNT = 0;
export const NATIVE_METHOD_COUNT = 16;

export const Profiles = Object.freeze({
    PROFILE_XARM_ROS2_2_0_0: 2924500240,
    PROFILE_XARM_ROS_1_0_0: 740312003,
});

export const WireTypes = Object.freeze({
    WIRE_TYPE_XARM_MSGS_IOSTATE: 1,
});

export const OfficialConstants = Object.freeze({
    CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_POS_TRAJ: 0,
    CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_SERVO_J: 1,
    CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_TEACH_J: 2,
    CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_CART_VEL: 5,
    CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_SPORT: 1,
    CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_READY: 2,
    CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_STOP: 4,
    CONST_XARM_MSGS_MSG_IOSTATE_DIGITAL_PORT_COUNT: 8,
    CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_PAUSE: 3,
    CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_SYS_ERROR: 5,
    CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_CART_LINEAR: 4,
    CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_JOG: 6,
    CONST_XARM_MSGS_MSG_IOSTATE_CGPIO_INPUT_COUNT: 16,
});

export const OFFICIAL_RECORDS = Object.freeze([
    "xarm_msgs/IOState", "xarm_msgs/msg/IOState", "xarm_msgs/msg/RobotMsg", "xarm_msgs/msg/CIOState",
    "xarm_msgs/msg/MoveVelocity", "xarm_msgs/srv/MoveJoint_Request", "xarm_msgs/srv/MoveJoint_Response", "xarm_msgs/srv/MoveCartesian_Request",
    "xarm_msgs/srv/MoveCartesian_Response", "xarm_msgs/srv/SetInt16_Request", "xarm_msgs/srv/SetInt16_Response", "xarm_msgs/srv/GripperMove_Request",
    "xarm_msgs/srv/GripperMove_Response", "xarm_msgs/srv/SetDigitalIO_Request", "xarm_msgs/srv/SetDigitalIO_Response", "xarm_msgs/msg/FtcSnapshot",
    "xarm_msgs/srv/SetFloat32_Request", "xarm_msgs/srv/SetFloat32_Response", "xarm_msgs/srv/Call_Request", "xarm_msgs/srv/Call_Response"
]);
export const ROUTES = Object.freeze([
    "/ufactory/read", "/ufactory/read", "/ufactory/call", "/ufactory/publish",
    "/ufactory/call", "/ufactory/publish"
]);
export const FEEDBACK_ROUTES = Object.freeze([
    "/ufactory/read"
]);
export const COMMAND_ROUTES = Object.freeze([
    "/ufactory/call", "/ufactory/publish"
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

export const SAMPLE_FRAME = new Uint8Array([0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xa0, 0x3f, 0x00, 0x00, 0x60, 0x40]);
const _OBS_REQS = [[0, 0], [1, 0], [2, 0], [3, 0]];

const _originals = new WeakMap();
export class ObservationRecord {
    constructor(init = {}) {
        this.digital_1 = init.digital_1 !== undefined ? init.digital_1 : 1;
        this.digital_2 = init.digital_2 !== undefined ? init.digital_2 : 0;
        this.analog_1 = init.analog_1 !== undefined ? init.analog_1 : Math.fround(1.25);
        this.analog_2 = init.analog_2 !== undefined ? init.analog_2 : Math.fround(3.5);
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
        rec.digital_1 = res[0];
        rec.digital_2 = res[1];
        rec.analog_1 = res[2];
        rec.analog_2 = res[3];
        return rec;
    }

    encode(out) {
        const saved = _originals.get(this);
        const wire = saved ? saved.data : SAMPLE_FRAME;
        if (!(out instanceof Uint8Array) || out.length < wire.length) return -1;
        out.set(wire);
        const view = new DataView(out.buffer, out.byteOffset, out.byteLength);
        const [pos0, le0] = saved ? saved.positions[0] : [0, true];
        view.setInt32(pos0, this.digital_1, le0);
        const [pos1, le1] = saved ? saved.positions[1] : [4, true];
        view.setInt32(pos1, this.digital_2, le1);
        const [pos2, le2] = saved ? saved.positions[2] : [8, true];
        view.setFloat32(pos2, this.analog_1, le2);
        const [pos3, le3] = saved ? saved.positions[3] : [12, true];
        view.setFloat32(pos3, this.analog_2, le3);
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

const indexedOps = new Set(["ufactory.wire.encode", "ufactory.wire.decode", "ufactory.feedback.submit", "ufactory.feedback.take", "ufactory.command.submit", "ufactory.command.result"]);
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

    version() { return globalThis.wros.raw["ufactory.version"](); }
    profile() { return globalThis.wros.raw["ufactory.profile"](); }

    encodeWire(typeId, bigEndian, src, dst) {
        const sel = BigInt(typeId >>> 0) | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0n);
        return callRawIo("ufactory.wire.encode", sel, this.memoryIndex, src, dst);
    }

    decodeWire(typeId, rmwBuffer, src, dst) {
        const sel = BigInt(typeId >>> 0) | (rmwBuffer ? RMW_BUFFER_FLAG : 0n);
        return callRawIo("ufactory.wire.decode", sel, this.memoryIndex, src, dst);
    }
    feedbackSubmit(req, dst) { return callRawIo("ufactory.feedback.submit", this.capability, this.memoryIndex, req, dst); }
    feedbackTake(req, dst) { return callRawIo("ufactory.feedback.take", this.capability, this.memoryIndex, req, dst); }
    commandSubmit(req, dst) { return callRawIo("ufactory.command.submit", this.capability, this.memoryIndex, req, dst); }
    commandResult(req, dst) { return callRawIo("ufactory.command.result", this.capability, this.memoryIndex, req, dst); }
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

export const DOMAIN_DOF = 7;
export const DOMAIN_CONTROL_HZ = 250;
export const DomainEnums = Object.freeze({
    XARM_MODE_POS_TRAJ: 0,
    XARM_MODE_SERVO_J: 1,
    XARM_MODE_JOINT_TEACH: 2,
    XARM_MODE_CART_VEL: 5,
    XARM_STATE_SPORT: 1,
    XARM_STATE_READY: 2,
    XARM_STATE_STOP: 4,
    XARM_ERR_NONE: 0,
});

export class XArmAxisStateModeCmd {
    constructor(init = {}) {
        this.motionEnableBit = init.motionEnableBit !== undefined ? init.motionEnableBit : 1;
        this.ctrlModeCode = init.ctrlModeCode !== undefined ? init.ctrlModeCode : 1;
        this.robotStateReq = init.robotStateReq !== undefined ? init.robotStateReq : 0;
        this.cleanErrorBit = init.cleanErrorBit !== undefined ? init.cleanErrorBit : 1;
        this.axisDofCnt = init.axisDofCnt !== undefined ? init.axisDofCnt : 7;
    }
    static sample() { return new XArmAxisStateModeCmd(); }
    validate() {
        if (!Number.isInteger(this.motionEnableBit) || this.motionEnableBit < 0 || this.motionEnableBit > 1) return false;
        if (!Number.isInteger(this.ctrlModeCode) || this.ctrlModeCode < 0 || this.ctrlModeCode > 7) return false;
        if (!Number.isInteger(this.robotStateReq) || this.robotStateReq < 0 || this.robotStateReq > 5) return false;
        if (!Number.isInteger(this.cleanErrorBit) || this.cleanErrorBit < 0 || this.cleanErrorBit > 1) return false;
        if (!Number.isInteger(this.axisDofCnt) || this.axisDofCnt < 5 || this.axisDofCnt > 7) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 1; out[1] = 32; out[2] = 82; out[3] = 87;
        const v0 = this.motionEnableBit | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.ctrlModeCode | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.robotStateReq | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.cleanErrorBit | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.axisDofCnt | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464999937) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 1) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 7) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < 0 || v2 > 5) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < 0 || v3 > 1) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 5 || v4 > 7) return null;
        const r = Object.create(XArmAxisStateModeCmd.prototype);
        r.motionEnableBit = v0;
        r.ctrlModeCode = v1;
        r.robotStateReq = v2;
        r.cleanErrorBit = v3;
        r.axisDofCnt = v4;
        return r;
    }
}

export class XArmServoJointCmd {
    constructor(init = {}) {
        this.servoStreamBit = init.servoStreamBit !== undefined ? init.servoStreamBit : 1;
        this.axisIndex = init.axisIndex !== undefined ? init.axisIndex : 2;
        this.angleMdeg = init.angleMdeg !== undefined ? init.angleMdeg : 45000;
        this.speedMdegS = init.speedMdegS !== undefined ? init.speedMdegS : 30000;
        this.accMdegS2 = init.accMdegS2 !== undefined ? init.accMdegS2 : 60000;
    }
    static sample() { return new XArmServoJointCmd(); }
    validate() {
        if (!Number.isInteger(this.servoStreamBit) || this.servoStreamBit < 0 || this.servoStreamBit > 1) return false;
        if (!Number.isInteger(this.axisIndex) || this.axisIndex < 0 || this.axisIndex > 6) return false;
        if (!Number.isInteger(this.angleMdeg) || this.angleMdeg < -360000 || this.angleMdeg > 360000) return false;
        if (!Number.isInteger(this.speedMdegS) || this.speedMdegS < 100 || this.speedMdegS > 180000) return false;
        if (!Number.isInteger(this.accMdegS2) || this.accMdegS2 < 100 || this.accMdegS2 > 500000) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 2; out[1] = 32; out[2] = 82; out[3] = 87;
        const v0 = this.servoStreamBit | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.axisIndex | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.angleMdeg | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.speedMdegS | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.accMdegS2 | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464999938) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 1) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 6) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < -360000 || v2 > 360000) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < 100 || v3 > 180000) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 100 || v4 > 500000) return null;
        const r = Object.create(XArmServoJointCmd.prototype);
        r.servoStreamBit = v0;
        r.axisIndex = v1;
        r.angleMdeg = v2;
        r.speedMdegS = v3;
        r.accMdegS2 = v4;
        return r;
    }
}

export class XArmGripperIoCmd {
    constructor(init = {}) {
        this.gripperEnableBit = init.gripperEnableBit !== undefined ? init.gripperEnableBit : 1;
        this.gripperPosTicks = init.gripperPosTicks !== undefined ? init.gripperPosTicks : 450;
        this.gripperSpeedTicks = init.gripperSpeedTicks !== undefined ? init.gripperSpeedTicks : 1500;
        this.tgpioDoMask = init.tgpioDoMask !== undefined ? init.tgpioDoMask : 1;
        this.cgpioDoMask = init.cgpioDoMask !== undefined ? init.cgpioDoMask : 2;
    }
    static sample() { return new XArmGripperIoCmd(); }
    validate() {
        if (!Number.isInteger(this.gripperEnableBit) || this.gripperEnableBit < 0 || this.gripperEnableBit > 1) return false;
        if (!Number.isInteger(this.gripperPosTicks) || this.gripperPosTicks < 0 || this.gripperPosTicks > 850) return false;
        if (!Number.isInteger(this.gripperSpeedTicks) || this.gripperSpeedTicks < 100 || this.gripperSpeedTicks > 5000) return false;
        if (!Number.isInteger(this.tgpioDoMask) || this.tgpioDoMask < 0 || this.tgpioDoMask > 3) return false;
        if (!Number.isInteger(this.cgpioDoMask) || this.cgpioDoMask < 0 || this.cgpioDoMask > 255) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 3; out[1] = 32; out[2] = 82; out[3] = 87;
        const v0 = this.gripperEnableBit | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.gripperPosTicks | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.gripperSpeedTicks | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.tgpioDoMask | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.cgpioDoMask | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464999939) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 1) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 850) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < 100 || v2 > 5000) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < 0 || v3 > 3) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 0 || v4 > 255) return null;
        const r = Object.create(XArmGripperIoCmd.prototype);
        r.gripperEnableBit = v0;
        r.gripperPosTicks = v1;
        r.gripperSpeedTicks = v2;
        r.tgpioDoMask = v3;
        r.cgpioDoMask = v4;
        return r;
    }
}

export class XArmRealtimeTelemetry {
    constructor(init = {}) {
        this.errCode = init.errCode !== undefined ? init.errCode : 0;
        this.warnCode = init.warnCode !== undefined ? init.warnCode : 0;
        this.digitalIoWord = init.digitalIoWord !== undefined ? init.digitalIoWord : 1;
        this.measQMdeg = init.measQMdeg !== undefined ? init.measQMdeg : 44990;
        this.collisionSens = init.collisionSens !== undefined ? init.collisionSens : 3;
    }
    static sample() { return new XArmRealtimeTelemetry(); }
    validate() {
        if (!Number.isInteger(this.errCode) || this.errCode < 0 || this.errCode > 255) return false;
        if (!Number.isInteger(this.warnCode) || this.warnCode < 0 || this.warnCode > 255) return false;
        if (!Number.isInteger(this.digitalIoWord) || this.digitalIoWord < 0 || this.digitalIoWord > 65535) return false;
        if (!Number.isInteger(this.measQMdeg) || this.measQMdeg < -360000 || this.measQMdeg > 360000) return false;
        if (!Number.isInteger(this.collisionSens) || this.collisionSens < 0 || this.collisionSens > 5) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 4; out[1] = 32; out[2] = 82; out[3] = 87;
        const v0 = this.errCode | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.warnCode | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.digitalIoWord | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.measQMdeg | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.collisionSens | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464999940) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 255) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 255) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < 0 || v2 > 65535) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < -360000 || v3 > 360000) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 0 || v4 > 5) return null;
        const r = Object.create(XArmRealtimeTelemetry.prototype);
        r.errCode = v0;
        r.warnCode = v1;
        r.digitalIoWord = v2;
        r.measQMdeg = v3;
        r.collisionSens = v4;
        return r;
    }
}

export class XArmMotionStateClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    enableAndConfigureMode(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class XArmServoMotionClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    sendServoJointSetpoint(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class XArmGripperCioClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    controlGripperAndGpio(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class XArmRealtimeTelemetryClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    decodeIoAndErrorState(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitFeedbackSeq(seq, wire, dst);
    }
}

export const MUJOCO_SUBMIT_BYTES = 288;
export const MUJOCO_RESULT_BYTES = 40;
export const MUJOCO_STATUS_OUT_OF_RANGE = 13n;
export const MUJOCO_NQ = 6;
export const MUJOCO_NV = 6;
export const MUJOCO_NU = 6;
export const MUJOCO_DIRECT_STEPS = 128;
const NATIVE_METHOD_CHUNKS = [
    ",XArmAPI::motion_enable,XArmAPI::set_mode,XArmAPI::set_state,XArmAPI::clean_error,XArmAPI::clean_warn,XArmAPI::set_servo_angle,XArmAPI::set_servo_angle_j,XArmAPI::set_position,XArmAPI::set_servo_cartesian,XArmAPI::set_gripper_enable,XArmAPI::set_gripper_position,XArmAPI::set_tgpio_digital,XArmAPI::set_cgpio_digital,XArmAPI::get_state,XArmAPI::get_err_warn_code,XArmAPI::emergency_stop,",
];
const NATIVE_GROUP_CHUNKS = [
    ",xarm_msgs,xarm_api,XArmAPI,",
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
