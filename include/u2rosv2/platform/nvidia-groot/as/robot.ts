/** Self-contained Wasm64/WasmMTE platform bindings, ObservationRecord, DriverEnvelope, and RobotClient for nvidia-groot. */

export const EXTENSION_MODULE: string = "uwvm_ros_v2.platform_extension.nvidia-groot.v1";
export const DEFAULT_VERSION: u32 = 65536;
export const DEFAULT_PROFILE_ID: u32 = 3366076661;
export const HAS_PROFILE: bool = true;
export const HAS_RT: bool = false;
export const BIG_ENDIAN_CDR_FLAG: u64 = (<u64>1) << 32;
export const RMW_BUFFER_FLAG: u64 = (<u64>1) << 33;
export const PROFILE_COUNT: i32 = 1;
export const WIRE_TYPE_COUNT: i32 = 1;
export const OFFICIAL_RECORD_COUNT: i32 = 18;
export const OFFICIAL_CONSTANT_COUNT: i32 = 13;
export const ROUTE_COUNT: i32 = 3;
export const ROUTE_SAMPLE_COUNT: i32 = 3;
export const FEEDBACK_ROUTE_COUNT: i32 = 1;
export const COMMAND_ROUTE_COUNT: i32 = 2;
export const RT_OP_COUNT: i32 = 0;
export const NATIVE_METHOD_COUNT: i32 = 16;
export const PROFILE_GROOT_1_0_0: u32 = 3366076661;
export const WIRE_TYPE_DROID_OBSERVATION_STATE: u32 = 1;
export const CONST_GR00T_EMBODIMENTTAG_GR1: i32 = 1;
export const CONST_GR00T_EMBODIMENTTAG_OXE_DROID: i32 = 2;
export const CONST_GR00T_EMBODIMENTTAG_NEW_EMBODIMENT: i32 = 31;
export const CONST_GR00T_POLICYMETADATA_DEFAULT_HORIZON: i32 = 16;
export const CONST_GR00T_POLICYMETADATA_DENOISING_STEPS_FAST: i32 = 4;
export const CONST_GR00T_POLICYMETADATA_DROID_OBS_BYTES: i32 = 68;
export const CONST_GR00T_SAFETYACTIONCLAMP_CLAMP_ACTIVE: i32 = 1;
export const CONST_GR00T_ACTIONCHUNK_MAX_DOF: i32 = 32;
export const CONST_GR00T_EMBODIMENTTAG_B1K_HUMANOID: i32 = 24;
export const CONST_GR00T_EMBODIMENTTAG_UNITREE_G1: i32 = 28;
export const CONST_GR00T_ACTIONCHUNK_DEFAULT_CHUNK_STEPS: i32 = 16;
export const CONST_GR00T_POLICYMETADATA_INFERENCE_HZ: i32 = 50;
export const CONST_GR00T_SAFETYACTIONCLAMP_CLAMP_NONE: i32 = 0;

function officialRecordChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",DROID observation.state,gr00t/ObservationBatch,gr00t/ActionChunk,gr00t/PolicyMetadata,gr00t/EmbodimentTag,gr00t/VideoFrameToken,gr00t/LanguageInstruction,gr00t/ProprioState32,gr00t/ActionHorizon16,gr00t/SafetyActionClamp,gr00t/GetActionRequest,gr00t/GetActionResponse,gr00t/EmbodimentStats,gr00t/ModalityConfig,gr00t/JointStateFrame,gr00t/DenoisingSchedule,gr00t/ResetPolicyRequest,gr00t/ResetPolicyResponse,";
        default: return "";
    }
}
function routeChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",/nvidia_groot/read,/nvidia_groot/publish,/nvidia_groot/call,";
        default: return "";
    }
}
function feedbackRouteChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",/nvidia_groot/read,";
        default: return "";
    }
}
function commandRouteChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",/nvidia_groot/publish,/nvidia_groot/call,";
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

@external("uwvm_ros_v2.platform_extension.nvidia-groot.v1", "version")
export declare function rawVersion(): u32;
@external("uwvm_ros_v2.platform_extension.nvidia-groot.v1", "profile")
export declare function rawProfile(): u32;
@external("uwvm_ros_v2.platform_extension.nvidia-groot.v1", "wire.decode")
export declare function rawDecode(typeId: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.nvidia-groot.v1", "wire.encode")
export declare function rawEncode(sel: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.nvidia-groot.v1", "feedback.submit")
export declare function rawFeedbackSubmit(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.nvidia-groot.v1", "feedback.take")
export declare function rawFeedbackTake(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.nvidia-groot.v1", "command.submit")
export declare function rawCommandSubmit(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.nvidia-groot.v1", "command.result")
export declare function rawCommandResult(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;

const LAYOUT_W: StaticArray<i32> = [4, 4, 4];
const LAYOUT_R: StaticArray<i32> = [9, 1, 7];
const LAYOUT_K: StaticArray<i32> = [0, 0, 0];
const SAMPLE_STATIC: StaticArray<u8> = [0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3e, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x40, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x80, 0xbe, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00];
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
    private positions: StaticArray<i32> = new StaticArray<i32>(3);
    eef_9d: f32 = <f32>0.0;
    gripper_position: f32 = <f32>0.0;
    joint_position: f32 = <f32>0.0;

    static sample(): ObservationRecord {
        const rec = new ObservationRecord();
        rec.eef_9d = <f32>(0.125);
        rec.gripper_position = <f32>(0.75);
        rec.joint_position = <f32>(-0.25);
        return rec;
    }

    static decode(data: Uint8Array): ObservationRecord | null {
        const rec = new ObservationRecord();
        data = data.slice();
        rec.wire = data;
        if (!projectBits(data, 0, 0, 1)) return null;
        rec.positions[0] = lastPosition;
        rec.eef_9d = reinterpret<f32>(<u32>lastProjectedBits);
        if (!projectBits(data, 0, 1, 0)) return null;
        rec.positions[1] = lastPosition;
        rec.gripper_position = reinterpret<f32>(<u32>lastProjectedBits);
        if (!projectBits(data, 0, 2, 1)) return null;
        rec.positions[2] = lastPosition;
        rec.joint_position = reinterpret<f32>(<u32>lastProjectedBits);
        return rec;
    }

    encode(out: Uint8Array): i32 {
        const frame = this.wire;
        const size = this.encodedSize();
        if (out.length < size) return -1;
        if (frame) out.set(frame!);
        else for (let i = 0; i < size; ++i) out[i] = unchecked(SAMPLE_STATIC[i]);
        const at0 = frame ? this.positions[0] : 4;
        { const bw: u64 = <u64>reinterpret<u32>(this.eef_9d);
          out[at0 + 0] = <u8>((bw >> 0) & 0xff);
          out[at0 + 1] = <u8>((bw >> 8) & 0xff);
          out[at0 + 2] = <u8>((bw >> 16) & 0xff);
          out[at0 + 3] = <u8>((bw >> 24) & 0xff);
        }
        const at1 = frame ? this.positions[1] : 36;
        { const bw: u64 = <u64>reinterpret<u32>(this.gripper_position);
          out[at1 + 0] = <u8>((bw >> 0) & 0xff);
          out[at1 + 1] = <u8>((bw >> 8) & 0xff);
          out[at1 + 2] = <u8>((bw >> 16) & 0xff);
          out[at1 + 3] = <u8>((bw >> 24) & 0xff);
        }
        const at2 = frame ? this.positions[2] : 44;
        { const bw: u64 = <u64>reinterpret<u32>(this.joint_position);
          out[at2 + 0] = <u8>((bw >> 0) & 0xff);
          out[at2 + 1] = <u8>((bw >> 8) & 0xff);
          out[at2 + 2] = <u8>((bw >> 16) & 0xff);
          out[at2 + 3] = <u8>((bw >> 24) & 0xff);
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

export const DOMAIN_DOF: i32 = 16;
export const DOMAIN_CONTROL_HZ: i32 = 100;
export const GROOT_POLICY_IDLE: i32 = 0;
export const GROOT_POLICY_WARMUP: i32 = 1;
export const GROOT_POLICY_INFER: i32 = 2;
export const GROOT_EMBODIMENT_GR1: i32 = 1;
export const GROOT_EMBODIMENT_FRANKA: i32 = 2;
export const GROOT_DIFFUSION_STEPS_4: i32 = 4;
export const GROOT_CHUNK_READY: i32 = 1;
export const GROOT_SAFETY_CLAMP_ON: i32 = 1;

function readI32Le(b: Uint8Array, off: i32): i32 {
    const u: u32 = (<u32>b[off]) | ((<u32>b[off + 1]) << 8) | ((<u32>b[off + 2]) << 16) | ((<u32>b[off + 3]) << 24);
    return <i32>u;
}
function writeI32Le(b: Uint8Array, off: i32, v: i32): void {
    const u: u32 = <u32>v;
    b[off] = <u8>(u & 0xff); b[off + 1] = <u8>((u >> 8) & 0xff);
    b[off + 2] = <u8>((u >> 16) & 0xff); b[off + 3] = <u8>((u >> 24) & 0xff);
}

export class GrootPolicyConfigCmd {
    static readonly MAGIC: i32 = 1464997121;
    policyModeCode: i32 = 2;
    embodimentId: i32 = 1;
    denoisingSteps: i32 = 4;
    actionHorizon: i32 = 16;
    safetyClampBit: i32 = 1;
    static sample(): GrootPolicyConfigCmd { return new GrootPolicyConfigCmd(); }
    validate(): bool {
        if (this.policyModeCode < 0 || this.policyModeCode > 3) return false;
        if (this.embodimentId < 1 || this.embodimentId > 16) return false;
        if (this.denoisingSteps < 1 || this.denoisingSteps > 16) return false;
        if (this.actionHorizon < 1 || this.actionHorizon > 32) return false;
        if (this.safetyClampBit < 0 || this.safetyClampBit > 1) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, GrootPolicyConfigCmd.MAGIC);
        writeI32Le(out, 4, this.policyModeCode);
        writeI32Le(out, 8, this.embodimentId);
        writeI32Le(out, 12, this.denoisingSteps);
        writeI32Le(out, 16, this.actionHorizon);
        writeI32Le(out, 20, this.safetyClampBit);
        return 24;
    }
    static decode(data: Uint8Array): GrootPolicyConfigCmd | null {
        if (data.length != 24 || readI32Le(data, 0) != GrootPolicyConfigCmd.MAGIC) return null;
        const r = new GrootPolicyConfigCmd();
        r.policyModeCode = readI32Le(data, 4);
        r.embodimentId = readI32Le(data, 8);
        r.denoisingSteps = readI32Le(data, 12);
        r.actionHorizon = readI32Le(data, 16);
        r.safetyClampBit = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class GrootActionChunkCmd {
    static readonly MAGIC: i32 = 1464997122;
    horizonStepIdx: i32 = 0;
    dofChannelIdx: i32 = 2;
    deltaQMrad: i32 = 85;
    eefVelMmS: i32 = 220;
    confidencePermille: i32 = 940;
    static sample(): GrootActionChunkCmd { return new GrootActionChunkCmd(); }
    validate(): bool {
        if (this.horizonStepIdx < 0 || this.horizonStepIdx > 15) return false;
        if (this.dofChannelIdx < 0 || this.dofChannelIdx > 15) return false;
        if (this.deltaQMrad < -500 || this.deltaQMrad > 500) return false;
        if (this.eefVelMmS < -800 || this.eefVelMmS > 800) return false;
        if (this.confidencePermille < 100 || this.confidencePermille > 1000) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, GrootActionChunkCmd.MAGIC);
        writeI32Le(out, 4, this.horizonStepIdx);
        writeI32Le(out, 8, this.dofChannelIdx);
        writeI32Le(out, 12, this.deltaQMrad);
        writeI32Le(out, 16, this.eefVelMmS);
        writeI32Le(out, 20, this.confidencePermille);
        return 24;
    }
    static decode(data: Uint8Array): GrootActionChunkCmd | null {
        if (data.length != 24 || readI32Le(data, 0) != GrootActionChunkCmd.MAGIC) return null;
        const r = new GrootActionChunkCmd();
        r.horizonStepIdx = readI32Le(data, 4);
        r.dofChannelIdx = readI32Le(data, 8);
        r.deltaQMrad = readI32Le(data, 12);
        r.eefVelMmS = readI32Le(data, 16);
        r.confidencePermille = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class GrootObservationTokenCmd {
    static readonly MAGIC: i32 = 1464997123;
    cameraRigMask: i32 = 3;
    imgWidthPx: i32 = 224;
    imgHeightPx: i32 = 224;
    proprioDim: i32 = 17;
    promptHashId: i32 = 4201;
    static sample(): GrootObservationTokenCmd { return new GrootObservationTokenCmd(); }
    validate(): bool {
        if (this.cameraRigMask < 1 || this.cameraRigMask > 15) return false;
        if (this.imgWidthPx < 64 || this.imgWidthPx > 1280) return false;
        if (this.imgHeightPx < 64 || this.imgHeightPx > 720) return false;
        if (this.proprioDim < 7 || this.proprioDim > 64) return false;
        if (this.promptHashId < 1 || this.promptHashId > 999999) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, GrootObservationTokenCmd.MAGIC);
        writeI32Le(out, 4, this.cameraRigMask);
        writeI32Le(out, 8, this.imgWidthPx);
        writeI32Le(out, 12, this.imgHeightPx);
        writeI32Le(out, 16, this.proprioDim);
        writeI32Le(out, 20, this.promptHashId);
        return 24;
    }
    static decode(data: Uint8Array): GrootObservationTokenCmd | null {
        if (data.length != 24 || readI32Le(data, 0) != GrootObservationTokenCmd.MAGIC) return null;
        const r = new GrootObservationTokenCmd();
        r.cameraRigMask = readI32Le(data, 4);
        r.imgWidthPx = readI32Le(data, 8);
        r.imgHeightPx = readI32Le(data, 12);
        r.proprioDim = readI32Le(data, 16);
        r.promptHashId = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class GrootInferenceTelemetry {
    static readonly MAGIC: i32 = 1464997124;
    policyStateCode: i32 = 2;
    inferLatencyUs: i32 = 14500;
    activeHorizonLen: i32 = 16;
    proprioQMrad: i32 = 410;
    clampTriggeredBit: i32 = 0;
    static sample(): GrootInferenceTelemetry { return new GrootInferenceTelemetry(); }
    validate(): bool {
        if (this.policyStateCode < 0 || this.policyStateCode > 3) return false;
        if (this.inferLatencyUs < 100 || this.inferLatencyUs > 100000) return false;
        if (this.activeHorizonLen < 1 || this.activeHorizonLen > 32) return false;
        if (this.proprioQMrad < -3142 || this.proprioQMrad > 3142) return false;
        if (this.clampTriggeredBit < 0 || this.clampTriggeredBit > 1) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, GrootInferenceTelemetry.MAGIC);
        writeI32Le(out, 4, this.policyStateCode);
        writeI32Le(out, 8, this.inferLatencyUs);
        writeI32Le(out, 12, this.activeHorizonLen);
        writeI32Le(out, 16, this.proprioQMrad);
        writeI32Le(out, 20, this.clampTriggeredBit);
        return 24;
    }
    static decode(data: Uint8Array): GrootInferenceTelemetry | null {
        if (data.length != 24 || readI32Le(data, 0) != GrootInferenceTelemetry.MAGIC) return null;
        const r = new GrootInferenceTelemetry();
        r.policyStateCode = readI32Le(data, 4);
        r.inferLatencyUs = readI32Le(data, 8);
        r.activeHorizonLen = readI32Le(data, 12);
        r.proprioQMrad = readI32Le(data, 16);
        r.clampTriggeredBit = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class GrootPolicyLifecycleClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    loadAndWarmupPolicyIo(cmd: GrootPolicyConfigCmd, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitCommandSeqIo(seq, wire, dst);
    }
    loadAndWarmupPolicy(cmd: GrootPolicyConfigCmd, dst: Uint8Array): i32 {
        const r = this.loadAndWarmupPolicyIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export class GrootActionChunkClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    validateAndDispatchActionChunkIo(cmd: GrootActionChunkCmd, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitCommandSeqIo(seq, wire, dst);
    }
    validateAndDispatchActionChunk(cmd: GrootActionChunkCmd, dst: Uint8Array): i32 {
        const r = this.validateAndDispatchActionChunkIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export class GrootObservationTokenClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    encodeMultiModalObservationIo(cmd: GrootObservationTokenCmd, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitCommandSeqIo(seq, wire, dst);
    }
    encodeMultiModalObservation(cmd: GrootObservationTokenCmd, dst: Uint8Array): i32 {
        const r = this.encodeMultiModalObservationIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export class GrootInferenceTelemetryClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    monitorPolicyLatencyIo(cmd: GrootInferenceTelemetry, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitFeedbackSeqIo(seq, wire, dst);
    }
    monitorPolicyLatency(cmd: GrootInferenceTelemetry, dst: Uint8Array): i32 {
        const r = this.monitorPolicyLatencyIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export const MUJOCO_SUBMIT_BYTES: i32 = 288;
export const MUJOCO_RESULT_BYTES: i32 = 40;
export const MUJOCO_STATUS_OUT_OF_RANGE: u64 = 13;
export const MUJOCO_NQ: i32 = 36;
export const MUJOCO_NV: i32 = 35;
export const MUJOCO_NU: i32 = 29;
export const MUJOCO_DIRECT_STEPS: i32 = 128;
function nativeMethodChunk(idx: i32): string {
    if (idx == 0) return ",Gr00tPolicy::load_from_pretrained,Gr00tPolicy::get_action,Gr00tPolicy::reset,Gr00tPolicy::get_modality_config,RobotInferenceServer::start,RobotInferenceClient::get_action,ObservationEncoder::encode_video,ObservationEncoder::encode_state,ObservationEncoder::encode_language,ActionHead::denoise_step,ActionHead::unnormalize_action,SafetyFilter::clamp_joint_deltas,Gr00tPolicy::eval_action,RobotInferenceClient::ping,RobotInferenceServer::stop,ActionHead::sample_action,";
    return "";
}
function nativeGroupChunk(idx: i32): string {
    if (idx == 0) return ",gr00t.model.policy,gr00t.eval.service,DROID,";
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
