/** Complete QuickJS WasmMTE platform extension bindings and RobotClient for nvidia-isaac-sim. */
import * as obs from "./observation.mjs";

export const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.nvidia-isaac-sim.v1";
export const DEFAULT_VERSION = 262656;
export const DEFAULT_PROFILE_ID = 3884460128;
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
    PROFILE_ISAAC_SIM_4_2_0: 3884460128,
});

export const WireTypes = Object.freeze({
    WIRE_TYPE_ROSGRAPH_MSGS_CLOCK: 1,
});

export const OfficialConstants = Object.freeze({
    CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_STOPPED: 0,
    CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_PLAYING: 1,
    CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_PAUSED: 2,
    CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_QUITTING: 3,
    CONST_OMNI_ISAAC_ROS2_BRIDGE_PHYSX_GPU_PIPELINE: 1,
    CONST_OMNI_ISAAC_ROS2_BRIDGE_DEFAULT_PHYSICS_HZ: 240,
    CONST_OMNI_ISAAC_ROS2_BRIDGE_RTX_LIDAR_ENABLED: 1,
    CONST_ROSGRAPH_MSGS_MSG_CLOCK_CLOCK_SEC_WIDTH: 4,
    CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_STEPPING: 4,
    CONST_OMNI_ISAAC_ROS2_BRIDGE_DEFAULT_RENDER_HZ: 60,
    CONST_OMNI_ISAAC_ROS2_BRIDGE_RTX_CAMERA_ENABLED: 1,
    CONST_OMNI_ISAAC_ROS2_BRIDGE_ISAAC_HUMANOID_DOF: 21,
    CONST_ROSGRAPH_MSGS_MSG_CLOCK_CLOCK_NSEC_WIDTH: 4,
});

export const OFFICIAL_RECORDS = Object.freeze([
    "rosgraph_msgs/Clock", "Isaac Sim ROS2 Publish Clock / rosgraph_msgs/Clock", "rosgraph_msgs/msg/Clock", "builtin_interfaces/msg/Time",
    "simulation_interfaces/msg/SimulationState", "simulation_interfaces/srv/SetSimulationState_Request", "simulation_interfaces/srv/SetSimulationState_Response", "simulation_interfaces/srv/StepSimulation_Request",
    "simulation_interfaces/srv/StepSimulation_Response", "simulation_interfaces/srv/GetEntityState_Request", "simulation_interfaces/srv/GetEntityState_Response", "sensor_msgs/msg/JointState",
    "sensor_msgs/msg/Image", "sensor_msgs/msg/PointCloud2", "simulation_interfaces/srv/GetSimulationState_Request", "simulation_interfaces/srv/GetSimulationState_Response",
    "simulation_interfaces/srv/ResetSimulation_Request", "simulation_interfaces/srv/ResetSimulation_Response", "rosgraph_msgs/msg/TopicStatistics"
]);
export const ROUTES = Object.freeze([
    "/nvidia_isaac_sim/read", "/nvidia_isaac_sim/call", "/nvidia_isaac_sim/publish"
]);
export const FEEDBACK_ROUTES = Object.freeze([
    "/nvidia_isaac_sim/read"
]);
export const COMMAND_ROUTES = Object.freeze([
    "/nvidia_isaac_sim/call", "/nvidia_isaac_sim/publish"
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

export const SAMPLE_FRAME = new Uint8Array([0x00, 0x01, 0x00, 0x00, 0x05, 0x00, 0x00, 0x00, 0xa0, 0xac, 0xb9, 0x03]);
const _OBS_REQS = [[0, 0], [1, 0]];

const _originals = new WeakMap();
export class ObservationRecord {
    constructor(init = {}) {
        this.clock_sec = init.clock_sec !== undefined ? init.clock_sec : 5;
        this.clock_nanosec = init.clock_nanosec !== undefined ? init.clock_nanosec : 62500000;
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
        rec.clock_sec = res[0];
        rec.clock_nanosec = res[1];
        return rec;
    }

    encode(out) {
        const saved = _originals.get(this);
        const wire = saved ? saved.data : SAMPLE_FRAME;
        if (!(out instanceof Uint8Array) || out.length < wire.length) return -1;
        out.set(wire);
        const view = new DataView(out.buffer, out.byteOffset, out.byteLength);
        const [pos0, le0] = saved ? saved.positions[0] : [4, true];
        view.setInt32(pos0, this.clock_sec, le0);
        const [pos1, le1] = saved ? saved.positions[1] : [8, true];
        view.setUint32(pos1, this.clock_nanosec, le1);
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

const indexedOps = new Set(["nvidia_isaac_sim.wire.encode", "nvidia_isaac_sim.wire.decode", "nvidia_isaac_sim.feedback.submit", "nvidia_isaac_sim.feedback.take", "nvidia_isaac_sim.command.submit", "nvidia_isaac_sim.command.result"]);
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

    version() { return globalThis.wros.raw["nvidia_isaac_sim.version"](); }
    profile() { return globalThis.wros.raw["nvidia_isaac_sim.profile"](); }

    encodeWire(typeId, bigEndian, src, dst) {
        const sel = BigInt(typeId >>> 0) | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0n);
        return callRawIo("nvidia_isaac_sim.wire.encode", sel, this.memoryIndex, src, dst);
    }

    decodeWire(typeId, rmwBuffer, src, dst) {
        const sel = BigInt(typeId >>> 0) | (rmwBuffer ? RMW_BUFFER_FLAG : 0n);
        return callRawIo("nvidia_isaac_sim.wire.decode", sel, this.memoryIndex, src, dst);
    }
    feedbackSubmit(req, dst) { return callRawIo("nvidia_isaac_sim.feedback.submit", this.capability, this.memoryIndex, req, dst); }
    feedbackTake(req, dst) { return callRawIo("nvidia_isaac_sim.feedback.take", this.capability, this.memoryIndex, req, dst); }
    commandSubmit(req, dst) { return callRawIo("nvidia_isaac_sim.command.submit", this.capability, this.memoryIndex, req, dst); }
    commandResult(req, dst) { return callRawIo("nvidia_isaac_sim.command.result", this.capability, this.memoryIndex, req, dst); }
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

export const DOMAIN_DOF = 8;
export const DOMAIN_CONTROL_HZ = 240;
export const DomainEnums = Object.freeze({
    ISAAC_SIM_TIMELINE_STOP: 0,
    ISAAC_SIM_TIMELINE_PLAY: 1,
    ISAAC_SIM_TIMELINE_PAUSE: 2,
    ISAAC_SIM_CTRL_POSITION: 1,
    ISAAC_SIM_CTRL_VELOCITY: 2,
    ISAAC_SIM_SENSOR_RGBD: 1,
    ISAAC_SIM_PHYSX_GPU: 1,
    ISAAC_SIM_STEP_OK: 0,
});

export class IsaacSimStepModeCmd {
    constructor(init = {}) {
        this.timelineStateCode = init.timelineStateCode !== undefined ? init.timelineStateCode : 1;
        this.physxGpuBit = init.physxGpuBit !== undefined ? init.physxGpuBit : 1;
        this.physicsDtUs = init.physicsDtUs !== undefined ? init.physicsDtUs : 4166;
        this.substepsCnt = init.substepsCnt !== undefined ? init.substepsCnt : 2;
        this.stepFramesCnt = init.stepFramesCnt !== undefined ? init.stepFramesCnt : 1;
    }
    static sample() { return new IsaacSimStepModeCmd(); }
    validate() {
        if (!Number.isInteger(this.timelineStateCode) || this.timelineStateCode < 0 || this.timelineStateCode > 3) return false;
        if (!Number.isInteger(this.physxGpuBit) || this.physxGpuBit < 0 || this.physxGpuBit > 1) return false;
        if (!Number.isInteger(this.physicsDtUs) || this.physicsDtUs < 1000 || this.physicsDtUs > 50000) return false;
        if (!Number.isInteger(this.substepsCnt) || this.substepsCnt < 1 || this.substepsCnt > 32) return false;
        if (!Number.isInteger(this.stepFramesCnt) || this.stepFramesCnt < 0 || this.stepFramesCnt > 1000) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 1; out[1] = 23; out[2] = 82; out[3] = 87;
        const v0 = this.timelineStateCode | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.physxGpuBit | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.physicsDtUs | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.substepsCnt | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.stepFramesCnt | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464997633) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 3) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 1) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < 1000 || v2 > 50000) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < 1 || v3 > 32) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 0 || v4 > 1000) return null;
        const r = Object.create(IsaacSimStepModeCmd.prototype);
        r.timelineStateCode = v0;
        r.physxGpuBit = v1;
        r.physicsDtUs = v2;
        r.substepsCnt = v3;
        r.stepFramesCnt = v4;
        return r;
    }
}

export class IsaacSimArticulationCmd {
    constructor(init = {}) {
        this.driveModeCode = init.driveModeCode !== undefined ? init.driveModeCode : 1;
        this.jointIndex = init.jointIndex !== undefined ? init.jointIndex : 3;
        this.targetPosMrad = init.targetPosMrad !== undefined ? init.targetPosMrad : 785;
        this.targetVelMradS = init.targetVelMradS !== undefined ? init.targetVelMradS : 1200;
        this.maxEffortMnm = init.maxEffortMnm !== undefined ? init.maxEffortMnm : 25000;
    }
    static sample() { return new IsaacSimArticulationCmd(); }
    validate() {
        if (!Number.isInteger(this.driveModeCode) || this.driveModeCode < 1 || this.driveModeCode > 3) return false;
        if (!Number.isInteger(this.jointIndex) || this.jointIndex < 0 || this.jointIndex > 31) return false;
        if (!Number.isInteger(this.targetPosMrad) || this.targetPosMrad < -3142 || this.targetPosMrad > 3142) return false;
        if (!Number.isInteger(this.targetVelMradS) || this.targetVelMradS < -8000 || this.targetVelMradS > 8000) return false;
        if (!Number.isInteger(this.maxEffortMnm) || this.maxEffortMnm < 0 || this.maxEffortMnm > 200000) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 2; out[1] = 23; out[2] = 82; out[3] = 87;
        const v0 = this.driveModeCode | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.jointIndex | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.targetPosMrad | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.targetVelMradS | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.maxEffortMnm | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464997634) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 1 || v0 > 3) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 31) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < -3142 || v2 > 3142) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < -8000 || v3 > 8000) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 0 || v4 > 200000) return null;
        const r = Object.create(IsaacSimArticulationCmd.prototype);
        r.driveModeCode = v0;
        r.jointIndex = v1;
        r.targetPosMrad = v2;
        r.targetVelMradS = v3;
        r.maxEffortMnm = v4;
        return r;
    }
}

export class IsaacSimSensorRigCmd {
    constructor(init = {}) {
        this.rtxLidarEnable = init.rtxLidarEnable !== undefined ? init.rtxLidarEnable : 1;
        this.rgbdCameraEnable = init.rgbdCameraEnable !== undefined ? init.rgbdCameraEnable : 1;
        this.renderWidthPx = init.renderWidthPx !== undefined ? init.renderWidthPx : 640;
        this.renderHeightPx = init.renderHeightPx !== undefined ? init.renderHeightPx : 480;
        this.publishFpsHz = init.publishFpsHz !== undefined ? init.publishFpsHz : 30;
    }
    static sample() { return new IsaacSimSensorRigCmd(); }
    validate() {
        if (!Number.isInteger(this.rtxLidarEnable) || this.rtxLidarEnable < 0 || this.rtxLidarEnable > 1) return false;
        if (!Number.isInteger(this.rgbdCameraEnable) || this.rgbdCameraEnable < 0 || this.rgbdCameraEnable > 1) return false;
        if (!Number.isInteger(this.renderWidthPx) || this.renderWidthPx < 64 || this.renderWidthPx > 1920) return false;
        if (!Number.isInteger(this.renderHeightPx) || this.renderHeightPx < 64 || this.renderHeightPx > 1080) return false;
        if (!Number.isInteger(this.publishFpsHz) || this.publishFpsHz < 5 || this.publishFpsHz > 120) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 3; out[1] = 23; out[2] = 82; out[3] = 87;
        const v0 = this.rtxLidarEnable | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.rgbdCameraEnable | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.renderWidthPx | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.renderHeightPx | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.publishFpsHz | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464997635) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 1) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 1) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < 64 || v2 > 1920) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < 64 || v3 > 1080) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 5 || v4 > 120) return null;
        const r = Object.create(IsaacSimSensorRigCmd.prototype);
        r.rtxLidarEnable = v0;
        r.rgbdCameraEnable = v1;
        r.renderWidthPx = v2;
        r.renderHeightPx = v3;
        r.publishFpsHz = v4;
        return r;
    }
}

export class IsaacSimPhysicsTelemetry {
    constructor(init = {}) {
        this.timelineStateCode = init.timelineStateCode !== undefined ? init.timelineStateCode : 1;
        this.simSec = init.simSec !== undefined ? init.simSec : 42;
        this.simSubsecUs = init.simSubsecUs !== undefined ? init.simSubsecUs : 50000;
        this.physxStepUs = init.physxStepUs !== undefined ? init.physxStepUs : 1250;
        this.activeContacts = init.activeContacts !== undefined ? init.activeContacts : 4;
    }
    static sample() { return new IsaacSimPhysicsTelemetry(); }
    validate() {
        if (!Number.isInteger(this.timelineStateCode) || this.timelineStateCode < 0 || this.timelineStateCode > 3) return false;
        if (!Number.isInteger(this.simSec) || this.simSec < 0 || this.simSec > 8640000) return false;
        if (!Number.isInteger(this.simSubsecUs) || this.simSubsecUs < 0 || this.simSubsecUs > 999999) return false;
        if (!Number.isInteger(this.physxStepUs) || this.physxStepUs < 10 || this.physxStepUs > 50000) return false;
        if (!Number.isInteger(this.activeContacts) || this.activeContacts < 0 || this.activeContacts > 10000) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 4; out[1] = 23; out[2] = 82; out[3] = 87;
        const v0 = this.timelineStateCode | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.simSec | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.simSubsecUs | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.physxStepUs | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.activeContacts | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464997636) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 3) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 8640000) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < 0 || v2 > 999999) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < 10 || v3 > 50000) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 0 || v4 > 10000) return null;
        const r = Object.create(IsaacSimPhysicsTelemetry.prototype);
        r.timelineStateCode = v0;
        r.simSec = v1;
        r.simSubsecUs = v2;
        r.physxStepUs = v3;
        r.activeContacts = v4;
        return r;
    }
}

export class IsaacSimTimelineClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    setSimulationTimeline(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class IsaacSimArticulationClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    commandArticulationJoints(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class IsaacSimSensorCaptureClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    configureRtxSensorRig(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class IsaacSimPhysicsTelemetryClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    decodeSimClockTelemetry(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitFeedbackSeq(seq, wire, dst);
    }
}

export const MUJOCO_SUBMIT_BYTES = 288;
export const MUJOCO_RESULT_BYTES = 40;
export const MUJOCO_STATUS_OUT_OF_RANGE = 13n;
export const MUJOCO_NQ = 28;
export const MUJOCO_NV = 27;
export const MUJOCO_NU = 21;
export const MUJOCO_DIRECT_STEPS = 128;
const NATIVE_METHOD_CHUNKS = [
    ",SimulationContext::play,SimulationContext::pause,SimulationContext::step,SimulationContext::reset,Articulation::apply_action,Articulation::get_joint_positions,Articulation::get_joint_velocities,Articulation::set_joint_gains,RtxLidar::initialize,RtxLidar::attach_ros2_publisher,Camera::initialize,OmniGraphRos2Clock::publish_sim_time,SimulationContext::stop,Articulation::get_applied_actions,Articulation::set_joint_positions,OmniGraphRos2Clock::reset,",
];
const NATIVE_GROUP_CHUNKS = [
    ",simulation_interfaces,rosgraph_msgs,omni.isaac.ros2_bridge,",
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
