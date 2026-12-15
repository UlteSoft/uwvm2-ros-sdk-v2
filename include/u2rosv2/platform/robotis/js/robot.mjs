/** Complete QuickJS WasmMTE platform extension bindings and RobotClient for robotis. */
import * as obs from "./observation.mjs";

export const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.robotis.v1";
export const DEFAULT_VERSION = 66054;
export const DEFAULT_PROFILE_ID = 169880558;
export const HAS_PROFILE = true;
export const HAS_RT = false;
export const BIG_ENDIAN_CDR_FLAG = 1n << 32n;
export const RMW_BUFFER_FLAG = 1n << 33n;
export const PROFILE_COUNT = 2;
export const WIRE_TYPE_COUNT = 1;
export const OFFICIAL_RECORD_COUNT = 18;
export const OFFICIAL_CONSTANT_COUNT = 16;
export const ROUTE_COUNT = 6;
export const ROUTE_SAMPLE_COUNT = 6;
export const FEEDBACK_ROUTE_COUNT = 2;
export const COMMAND_ROUTE_COUNT = 4;
export const RT_OP_COUNT = 0;
export const NATIVE_METHOD_COUNT = 16;

export const Profiles = Object.freeze({
    PROFILE_TURTLEBOT3_ROS2_2_2_6: 2017983292,
    PROFILE_TURTLEBOT3_1_2_6: 169880558,
});

export const WireTypes = Object.freeze({
    WIRE_TYPE_TURTLEBOT3_MSGS_SENSORSTATE: 1,
});

export const OfficialConstants = Object.freeze({
    CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUMPER_FORWARD: 1,
    CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUMPER_BACKWARD: 2,
    CONST_TURTLEBOT3_MSGS_SENSORSTATE_CLIFF: 1,
    CONST_TURTLEBOT3_MSGS_SENSORSTATE_SONAR: 1,
    CONST_TURTLEBOT3_MSGS_SENSORSTATE_ILLUMINATION: 1,
    CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUTTON0: 1,
    CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUTTON1: 2,
    CONST_TURTLEBOT3_MSGS_SENSORSTATE_ERROR_LEFT_MOTOR: 1,
    CONST_TURTLEBOT3_MSGS_SENSORSTATE_ERROR_RIGHT_MOTOR: 2,
    CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_ON: 1,
    CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_OFF: 2,
    CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_DISABLE: 0,
    CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_ENABLE: 1,
    CONST_DYNAMIXEL_SDK_PROTOCOL_VERSION_2_0: 2,
    CONST_DYNAMIXEL_SDK_COMM_SUCCESS: 0,
    CONST_DYNAMIXEL_SDK_COMM_TX_FAIL: -1001,
});

export const OFFICIAL_RECORDS = Object.freeze([
    "turtlebot3_msgs/SensorState", "turtlebot3_msgs/msg/SensorState", "turtlebot3_msgs/msg/Sound", "turtlebot3_msgs/msg/VersionInfo",
    "turtlebot3_msgs/srv/Sound_Request", "turtlebot3_msgs/srv/Sound_Response", "dynamixel_sdk_custom_interfaces/msg/SetPosition", "dynamixel_sdk_custom_interfaces/srv/GetPosition_Request",
    "dynamixel_sdk_custom_interfaces/srv/GetPosition_Response", "dynamixel_workbench_msgs/msg/DynamixelState", "dynamixel_workbench_msgs/msg/DynamixelStateList", "dynamixel_workbench_msgs/srv/DynamixelCommand_Request",
    "dynamixel_workbench_msgs/srv/DynamixelCommand_Response", "dynamixel_workbench_msgs/msg/XM", "dynamixel_workbench_msgs/srv/GetDynamixelInfo_Request", "dynamixel_workbench_msgs/srv/GetDynamixelInfo_Response",
    "turtlebot3_msgs/srv/TakePanorama_Request", "turtlebot3_msgs/srv/TakePanorama_Response"
]);
export const ROUTES = Object.freeze([
    "/robotis/read", "/robotis/read", "/robotis/call", "/robotis/call",
    "/robotis/publish", "/robotis/publish"
]);
export const FEEDBACK_ROUTES = Object.freeze([
    "/robotis/read"
]);
export const COMMAND_ROUTES = Object.freeze([
    "/robotis/call", "/robotis/publish"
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

export const SAMPLE_FRAME = new Uint8Array([0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x05, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x03, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x97, 0xff, 0xff, 0xff, 0x2c, 0x01, 0x00, 0x00, 0x00, 0x00, 0x44, 0x41]);
const _OBS_REQS = [[4, 0], [11, 0], [12, 0], [13, 0]];

const _originals = new WeakMap();
export class ObservationRecord {
    constructor(init = {}) {
        this.bumper = init.bumper !== undefined ? init.bumper : 3;
        this.left_encoder = init.left_encoder !== undefined ? init.left_encoder : -105;
        this.right_encoder = init.right_encoder !== undefined ? init.right_encoder : 300;
        this.battery = init.battery !== undefined ? init.battery : Math.fround(12.25);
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
        rec.bumper = res[0];
        rec.left_encoder = res[1];
        rec.right_encoder = res[2];
        rec.battery = res[3];
        return rec;
    }

    encode(out) {
        const saved = _originals.get(this);
        const wire = saved ? saved.data : SAMPLE_FRAME;
        if (!(out instanceof Uint8Array) || out.length < wire.length) return -1;
        out.set(wire);
        const view = new DataView(out.buffer, out.byteOffset, out.byteLength);
        const [pos0, le0] = saved ? saved.positions[0] : [21, true];
        view.setUint8(pos0, this.bumper, le0);
        const [pos1, le1] = saved ? saved.positions[1] : [37, true];
        view.setInt32(pos1, this.left_encoder, le1);
        const [pos2, le2] = saved ? saved.positions[2] : [41, true];
        view.setInt32(pos2, this.right_encoder, le2);
        const [pos3, le3] = saved ? saved.positions[3] : [45, true];
        view.setFloat32(pos3, this.battery, le3);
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

const indexedOps = new Set(["robotis.wire.encode", "robotis.wire.decode", "robotis.feedback.submit", "robotis.feedback.take", "robotis.command.submit", "robotis.command.result"]);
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

    version() { return globalThis.wros.raw["robotis.version"](); }
    profile() { return globalThis.wros.raw["robotis.profile"](); }

    encodeWire(typeId, bigEndian, src, dst) {
        const sel = BigInt(typeId >>> 0) | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0n);
        return callRawIo("robotis.wire.encode", sel, this.memoryIndex, src, dst);
    }

    decodeWire(typeId, rmwBuffer, src, dst) {
        const sel = BigInt(typeId >>> 0) | (rmwBuffer ? RMW_BUFFER_FLAG : 0n);
        return callRawIo("robotis.wire.decode", sel, this.memoryIndex, src, dst);
    }
    feedbackSubmit(req, dst) { return callRawIo("robotis.feedback.submit", this.capability, this.memoryIndex, req, dst); }
    feedbackTake(req, dst) { return callRawIo("robotis.feedback.take", this.capability, this.memoryIndex, req, dst); }
    commandSubmit(req, dst) { return callRawIo("robotis.command.submit", this.capability, this.memoryIndex, req, dst); }
    commandResult(req, dst) { return callRawIo("robotis.command.result", this.capability, this.memoryIndex, req, dst); }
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
    DXL_TORQUE_DISABLE: 0,
    DXL_TORQUE_ENABLE: 1,
    DXL_MODE_CURRENT: 0,
    DXL_MODE_VELOCITY: 1,
    DXL_MODE_POSITION: 3,
    DXL_MODE_EXT_POSITION: 4,
    TB3_BUMPER_NONE: 0,
    DXL_COMM_SUCCESS: 0,
});

export class DynamixelOperatingModeCmd {
    constructor(init = {}) {
        this.dxlMotorId = init.dxlMotorId !== undefined ? init.dxlMotorId : 1;
        this.operatingMode = init.operatingMode !== undefined ? init.operatingMode : 3;
        this.torqueEnableBit = init.torqueEnableBit !== undefined ? init.torqueEnableBit : 1;
        this.protocolVer = init.protocolVer !== undefined ? init.protocolVer : 2;
        this.baudrateCode = init.baudrateCode !== undefined ? init.baudrateCode : 3;
    }
    static sample() { return new DynamixelOperatingModeCmd(); }
    validate() {
        if (!Number.isInteger(this.dxlMotorId) || this.dxlMotorId < 1 || this.dxlMotorId > 252) return false;
        if (!Number.isInteger(this.operatingMode) || this.operatingMode < 0 || this.operatingMode > 16) return false;
        if (!Number.isInteger(this.torqueEnableBit) || this.torqueEnableBit < 0 || this.torqueEnableBit > 1) return false;
        if (!Number.isInteger(this.protocolVer) || this.protocolVer < 1 || this.protocolVer > 2) return false;
        if (!Number.isInteger(this.baudrateCode) || this.baudrateCode < 0 || this.baudrateCode > 7) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 1; out[1] = 26; out[2] = 82; out[3] = 87;
        const v0 = this.dxlMotorId | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.operatingMode | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.torqueEnableBit | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.protocolVer | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.baudrateCode | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464998401) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 1 || v0 > 252) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 16) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < 0 || v2 > 1) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < 1 || v3 > 2) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 0 || v4 > 7) return null;
        const r = Object.create(DynamixelOperatingModeCmd.prototype);
        r.dxlMotorId = v0;
        r.operatingMode = v1;
        r.torqueEnableBit = v2;
        r.protocolVer = v3;
        r.baudrateCode = v4;
        return r;
    }
}

export class DynamixelSyncGoalCmd {
    constructor(init = {}) {
        this.servoCount = init.servoCount !== undefined ? init.servoCount : 4;
        this.targetMotorId = init.targetMotorId !== undefined ? init.targetMotorId : 2;
        this.goalTickPos = init.goalTickPos !== undefined ? init.goalTickPos : 2048;
        this.profileVelTicks = init.profileVelTicks !== undefined ? init.profileVelTicks : 150;
        this.goalCurrentMa = init.goalCurrentMa !== undefined ? init.goalCurrentMa : 600;
    }
    static sample() { return new DynamixelSyncGoalCmd(); }
    validate() {
        if (!Number.isInteger(this.servoCount) || this.servoCount < 1 || this.servoCount > 12) return false;
        if (!Number.isInteger(this.targetMotorId) || this.targetMotorId < 1 || this.targetMotorId > 252) return false;
        if (!Number.isInteger(this.goalTickPos) || this.goalTickPos < -1048575 || this.goalTickPos > 1048575) return false;
        if (!Number.isInteger(this.profileVelTicks) || this.profileVelTicks < 0 || this.profileVelTicks > 32767) return false;
        if (!Number.isInteger(this.goalCurrentMa) || this.goalCurrentMa < -5000 || this.goalCurrentMa > 5000) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 2; out[1] = 26; out[2] = 82; out[3] = 87;
        const v0 = this.servoCount | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.targetMotorId | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.goalTickPos | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.profileVelTicks | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.goalCurrentMa | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464998402) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 1 || v0 > 12) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 1 || v1 > 252) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < -1048575 || v2 > 1048575) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < 0 || v3 > 32767) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < -5000 || v4 > 5000) return null;
        const r = Object.create(DynamixelSyncGoalCmd.prototype);
        r.servoCount = v0;
        r.targetMotorId = v1;
        r.goalTickPos = v2;
        r.profileVelTicks = v3;
        r.goalCurrentMa = v4;
        return r;
    }
}

export class DynamixelRegisterIoCmd {
    constructor(init = {}) {
        this.regAddr = init.regAddr !== undefined ? init.regAddr : 116;
        this.regWidthBytes = init.regWidthBytes !== undefined ? init.regWidthBytes : 4;
        this.regVal = init.regVal !== undefined ? init.regVal : 2048;
        this.tb3SoundId = init.tb3SoundId !== undefined ? init.tb3SoundId : 1;
        this.ledStatusBit = init.ledStatusBit !== undefined ? init.ledStatusBit : 1;
    }
    static sample() { return new DynamixelRegisterIoCmd(); }
    validate() {
        if (!Number.isInteger(this.regAddr) || this.regAddr < 0 || this.regAddr > 650) return false;
        if (!Number.isInteger(this.regWidthBytes) || this.regWidthBytes < 1 || this.regWidthBytes > 4) return false;
        if (!Number.isInteger(this.regVal) || this.regVal < -1000000 || this.regVal > 1000000) return false;
        if (!Number.isInteger(this.tb3SoundId) || this.tb3SoundId < 0 || this.tb3SoundId > 6) return false;
        if (!Number.isInteger(this.ledStatusBit) || this.ledStatusBit < 0 || this.ledStatusBit > 1) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 3; out[1] = 26; out[2] = 82; out[3] = 87;
        const v0 = this.regAddr | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.regWidthBytes | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.regVal | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.tb3SoundId | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.ledStatusBit | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464998403) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 650) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 1 || v1 > 4) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < -1000000 || v2 > 1000000) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < 0 || v3 > 6) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 0 || v4 > 1) return null;
        const r = Object.create(DynamixelRegisterIoCmd.prototype);
        r.regAddr = v0;
        r.regWidthBytes = v1;
        r.regVal = v2;
        r.tb3SoundId = v3;
        r.ledStatusBit = v4;
        return r;
    }
}

export class DynamixelBusTelemetry {
    constructor(init = {}) {
        this.bumperStateMask = init.bumperStateMask !== undefined ? init.bumperStateMask : 0;
        this.battVoltageMv = init.battVoltageMv !== undefined ? init.battVoltageMv : 11800;
        this.leftEncTicks = init.leftEncTicks !== undefined ? init.leftEncTicks : 4096;
        this.rightEncTicks = init.rightEncTicks !== undefined ? init.rightEncTicks : 4100;
        this.hwErrStatus = init.hwErrStatus !== undefined ? init.hwErrStatus : 0;
    }
    static sample() { return new DynamixelBusTelemetry(); }
    validate() {
        if (!Number.isInteger(this.bumperStateMask) || this.bumperStateMask < 0 || this.bumperStateMask > 15) return false;
        if (!Number.isInteger(this.battVoltageMv) || this.battVoltageMv < 9500 || this.battVoltageMv > 13200) return false;
        if (!Number.isInteger(this.leftEncTicks) || this.leftEncTicks < -10000000 || this.leftEncTicks > 10000000) return false;
        if (!Number.isInteger(this.rightEncTicks) || this.rightEncTicks < -10000000 || this.rightEncTicks > 10000000) return false;
        if (!Number.isInteger(this.hwErrStatus) || this.hwErrStatus < 0 || this.hwErrStatus > 255) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 4; out[1] = 26; out[2] = 82; out[3] = 87;
        const v0 = this.bumperStateMask | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.battVoltageMv | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.leftEncTicks | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.rightEncTicks | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.hwErrStatus | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464998404) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 15) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 9500 || v1 > 13200) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < -10000000 || v2 > 10000000) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < -10000000 || v3 > 10000000) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 0 || v4 > 255) return null;
        const r = Object.create(DynamixelBusTelemetry.prototype);
        r.bumperStateMask = v0;
        r.battVoltageMv = v1;
        r.leftEncTicks = v2;
        r.rightEncTicks = v3;
        r.hwErrStatus = v4;
        return r;
    }
}

export class DynamixelTorqueModeClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    setOperatingModeAndTorque(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class DynamixelSyncWriteClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    groupSyncWriteGoalPositions(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class DynamixelControlTableClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    writeControlTableRegister(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class DynamixelBusTelemetryClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    decodeTurtleBot3SensorState(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitFeedbackSeq(seq, wire, dst);
    }
}

export const MUJOCO_SUBMIT_BYTES = 288;
export const MUJOCO_RESULT_BYTES = 40;
export const MUJOCO_STATUS_OUT_OF_RANGE = 13n;
export const MUJOCO_NQ = 27;
export const MUJOCO_NV = 26;
export const MUJOCO_NU = 20;
export const MUJOCO_DIRECT_STEPS = 128;
const NATIVE_METHOD_CHUNKS = [
    ",PortHandler::openPort,PortHandler::setBaudRate,PacketHandler::ping,PacketHandler::write1ByteTxRx,PacketHandler::write4ByteTxRx,PacketHandler::read4ByteTxRx,GroupSyncWrite::addParam,GroupSyncWrite::txPacket,GroupSyncRead::txRxPacket,GroupBulkWrite::txPacket,GroupBulkRead::txRxPacket,TurtleBot3::drive,TurtleBot3::setSound,TurtleBot3::getSensorState,PortHandler::closePort,PacketHandler::getRxPacketError,",
];
const NATIVE_GROUP_CHUNKS = [
    ",dynamixel_sdk,turtlebot3_msgs,dynamixel_workbench_msgs,",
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
