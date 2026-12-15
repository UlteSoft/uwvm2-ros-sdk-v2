/** Self-contained Wasm64/WasmMTE platform bindings, ObservationRecord, DriverEnvelope, and RobotClient for ros. */

export const EXTENSION_MODULE: string = "uwvm_ros_v2.platform_extension.ros.v1";
export const DEFAULT_VERSION: u32 = 131072;
export const DEFAULT_PROFILE_ID: u32 = 2483816442;
export const HAS_PROFILE: bool = true;
export const HAS_RT: bool = false;
export const BIG_ENDIAN_CDR_FLAG: u64 = (<u64>1) << 32;
export const RMW_BUFFER_FLAG: u64 = (<u64>1) << 33;
export const PROFILE_COUNT: i32 = 2;
export const WIRE_TYPE_COUNT: i32 = 1;
export const OFFICIAL_RECORD_COUNT: i32 = 16;
export const OFFICIAL_CONSTANT_COUNT: i32 = 13;
export const ROUTE_COUNT: i32 = 6;
export const ROUTE_SAMPLE_COUNT: i32 = 6;
export const FEEDBACK_ROUTE_COUNT: i32 = 2;
export const COMMAND_ROUTE_COUNT: i32 = 4;
export const RT_OP_COUNT: i32 = 0;
export const NATIVE_METHOD_COUNT: i32 = 16;
export const PROFILE_COMMON_2_0_0: u32 = 2483816442;
export const PROFILE_ROS1_1_15_0: u32 = 3097326217;
export const WIRE_TYPE_GEOMETRY_MSGS_QUATERNION: u32 = 1;
export const CONST_ROS1_BRIDGE_BRIDGE_ROS1_TO_ROS2: i32 = 1;
export const CONST_ROS1_BRIDGE_BRIDGE_ROS2_TO_ROS1: i32 = 2;
export const CONST_ROS1_BRIDGE_BRIDGE_BIDIRECTIONAL: i32 = 3;
export const CONST_GEOMETRY_MSGS_MSG_QUATERNION_QUATERNION_BYTES: i32 = 32;
export const CONST_TF2_ROS_TF_STATIC_TRUE: i32 = 1;
export const CONST_TF2_ROS_TF_STATIC_FALSE: i32 = 0;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_CHARGING: i32 = 1;
export const CONST_STD_SRVS_SRV_SETBOOL_SUCCESS_TRUE: i32 = 1;
export const CONST_GEOMETRY_MSGS_MSG_POSE_POSE_BYTES: i32 = 56;
export const CONST_GEOMETRY_MSGS_MSG_TRANSFORM_TRANSFORM_BYTES: i32 = 56;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_DISCHARGING: i32 = 2;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_FULL: i32 = 4;
export const CONST_STD_SRVS_SRV_SETBOOL_SUCCESS_FALSE: i32 = 0;

function officialRecordChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",geometry_msgs/Quaternion,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Vector3,geometry_msgs/msg/Point,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/WrenchStamped,tf2_msgs/msg/TFMessage,tf2_msgs/srv/FrameGraph_Request,tf2_msgs/srv/FrameGraph_Response,sensor_msgs/msg/JointState,nav_msgs/msg/Odometry,std_msgs/msg/Header,";
        default: return "";
    }
}
function routeChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",/ros/read,/ros/read,/ros/publish,/ros/call,/ros/publish,/ros/call,";
        default: return "";
    }
}
function feedbackRouteChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",/ros/read,";
        default: return "";
    }
}
function commandRouteChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",/ros/publish,/ros/call,";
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

@external("uwvm_ros_v2.platform_extension.ros.v1", "version")
export declare function rawVersion(): u32;
@external("uwvm_ros_v2.platform_extension.ros.v1", "profile")
export declare function rawProfile(): u32;
@external("uwvm_ros_v2.platform_extension.ros.v1", "wire.decode")
export declare function rawDecode(typeId: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.ros.v1", "wire.encode")
export declare function rawEncode(sel: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.ros.v1", "feedback.submit")
export declare function rawFeedbackSubmit(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.ros.v1", "feedback.take")
export declare function rawFeedbackTake(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.ros.v1", "command.submit")
export declare function rawCommandSubmit(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.ros.v1", "command.result")
export declare function rawCommandResult(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;

const LAYOUT_W: StaticArray<i32> = [8, 8, 8, 8];
const LAYOUT_R: StaticArray<i32> = [1, 1, 1, 1];
const LAYOUT_K: StaticArray<i32> = [0, 0, 0, 0];
const SAMPLE_STATIC: StaticArray<u8> = [0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xe0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xe0, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xe0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xe0, 0x3f];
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
    private positions: StaticArray<i32> = new StaticArray<i32>(4);
    x: f64 = <f64>0.0;
    y: f64 = <f64>0.0;
    z: f64 = <f64>0.0;
    w: f64 = <f64>0.0;

    static sample(): ObservationRecord {
        const rec = new ObservationRecord();
        rec.x = <f64>(0.5);
        rec.y = <f64>(-0.5);
        rec.z = <f64>(0.5);
        rec.w = <f64>(0.5);
        return rec;
    }

    static decode(data: Uint8Array): ObservationRecord | null {
        const rec = new ObservationRecord();
        data = data.slice();
        rec.wire = data;
        if (!projectBits(data, 3, 0, 0)) return null;
        rec.positions[0] = lastPosition;
        rec.x = reinterpret<f64>(lastProjectedBits);
        if (!projectBits(data, 3, 1, 0)) return null;
        rec.positions[1] = lastPosition;
        rec.y = reinterpret<f64>(lastProjectedBits);
        if (!projectBits(data, 3, 2, 0)) return null;
        rec.positions[2] = lastPosition;
        rec.z = reinterpret<f64>(lastProjectedBits);
        if (!projectBits(data, 3, 3, 0)) return null;
        rec.positions[3] = lastPosition;
        rec.w = reinterpret<f64>(lastProjectedBits);
        return rec;
    }

    encode(out: Uint8Array): i32 {
        const frame = this.wire;
        const size = this.encodedSize();
        if (out.length < size) return -1;
        if (frame) out.set(frame!);
        else for (let i = 0; i < size; ++i) out[i] = unchecked(SAMPLE_STATIC[i]);
        const at0 = frame ? this.positions[0] : 4;
        { const bw: u64 = reinterpret<u64>(this.x);
          out[at0 + 0] = <u8>((bw >> 0) & 0xff);
          out[at0 + 1] = <u8>((bw >> 8) & 0xff);
          out[at0 + 2] = <u8>((bw >> 16) & 0xff);
          out[at0 + 3] = <u8>((bw >> 24) & 0xff);
          out[at0 + 4] = <u8>((bw >> 32) & 0xff);
          out[at0 + 5] = <u8>((bw >> 40) & 0xff);
          out[at0 + 6] = <u8>((bw >> 48) & 0xff);
          out[at0 + 7] = <u8>((bw >> 56) & 0xff);
        }
            if (frame && frame.length != 32 && frame[1] == 0) {
                for (let a = at0, b = at0 + 7; a < b; ++a, --b) {
                    const tmp = out[a]; out[a] = out[b]; out[b] = tmp;
                }
            }
        const at1 = frame ? this.positions[1] : 12;
        { const bw: u64 = reinterpret<u64>(this.y);
          out[at1 + 0] = <u8>((bw >> 0) & 0xff);
          out[at1 + 1] = <u8>((bw >> 8) & 0xff);
          out[at1 + 2] = <u8>((bw >> 16) & 0xff);
          out[at1 + 3] = <u8>((bw >> 24) & 0xff);
          out[at1 + 4] = <u8>((bw >> 32) & 0xff);
          out[at1 + 5] = <u8>((bw >> 40) & 0xff);
          out[at1 + 6] = <u8>((bw >> 48) & 0xff);
          out[at1 + 7] = <u8>((bw >> 56) & 0xff);
        }
            if (frame && frame.length != 32 && frame[1] == 0) {
                for (let a = at1, b = at1 + 7; a < b; ++a, --b) {
                    const tmp = out[a]; out[a] = out[b]; out[b] = tmp;
                }
            }
        const at2 = frame ? this.positions[2] : 20;
        { const bw: u64 = reinterpret<u64>(this.z);
          out[at2 + 0] = <u8>((bw >> 0) & 0xff);
          out[at2 + 1] = <u8>((bw >> 8) & 0xff);
          out[at2 + 2] = <u8>((bw >> 16) & 0xff);
          out[at2 + 3] = <u8>((bw >> 24) & 0xff);
          out[at2 + 4] = <u8>((bw >> 32) & 0xff);
          out[at2 + 5] = <u8>((bw >> 40) & 0xff);
          out[at2 + 6] = <u8>((bw >> 48) & 0xff);
          out[at2 + 7] = <u8>((bw >> 56) & 0xff);
        }
            if (frame && frame.length != 32 && frame[1] == 0) {
                for (let a = at2, b = at2 + 7; a < b; ++a, --b) {
                    const tmp = out[a]; out[a] = out[b]; out[b] = tmp;
                }
            }
        const at3 = frame ? this.positions[3] : 28;
        { const bw: u64 = reinterpret<u64>(this.w);
          out[at3 + 0] = <u8>((bw >> 0) & 0xff);
          out[at3 + 1] = <u8>((bw >> 8) & 0xff);
          out[at3 + 2] = <u8>((bw >> 16) & 0xff);
          out[at3 + 3] = <u8>((bw >> 24) & 0xff);
          out[at3 + 4] = <u8>((bw >> 32) & 0xff);
          out[at3 + 5] = <u8>((bw >> 40) & 0xff);
          out[at3 + 6] = <u8>((bw >> 48) & 0xff);
          out[at3 + 7] = <u8>((bw >> 56) & 0xff);
        }
            if (frame && frame.length != 32 && frame[1] == 0) {
                for (let a = at3, b = at3 + 7; a < b; ++a, --b) {
                    const tmp = out[a]; out[a] = out[b]; out[b] = tmp;
                }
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

export const DOMAIN_DOF: i32 = 8;
export const DOMAIN_CONTROL_HZ: i32 = 200;
export const ROS_BRIDGE_INACTIVE: i32 = 0;
export const ROS_BRIDGE_ROS1_TO_ROS2: i32 = 1;
export const ROS_BRIDGE_ROS2_TO_ROS1: i32 = 2;
export const ROS_BRIDGE_BIDIRECTIONAL: i32 = 3;
export const ROS_QOS_RELIABLE: i32 = 1;
export const ROS_QOS_BEST_EFFORT: i32 = 2;
export const ROS_TF_STATIC: i32 = 1;
export const ROS_TF_DYNAMIC: i32 = 0;

function readI32Le(b: Uint8Array, off: i32): i32 {
    const u: u32 = (<u32>b[off]) | ((<u32>b[off + 1]) << 8) | ((<u32>b[off + 2]) << 16) | ((<u32>b[off + 3]) << 24);
    return <i32>u;
}
function writeI32Le(b: Uint8Array, off: i32, v: i32): void {
    const u: u32 = <u32>v;
    b[off] = <u8>(u & 0xff); b[off + 1] = <u8>((u >> 8) & 0xff);
    b[off + 2] = <u8>((u >> 16) & 0xff); b[off + 3] = <u8>((u >> 24) & 0xff);
}

export class RosBridgeRouteModeCmd {
    static readonly MAGIC: i32 = 1464998657;
    bridgeDirCode: i32 = 3;
    qosReliability: i32 = 1;
    latchDurability: i32 = 1;
    queueDepth: i32 = 16;
    bridgeChannelId: i32 = 1;
    static sample(): RosBridgeRouteModeCmd { return new RosBridgeRouteModeCmd(); }
    validate(): bool {
        if (this.bridgeDirCode < 0 || this.bridgeDirCode > 3) return false;
        if (this.qosReliability < 1 || this.qosReliability > 2) return false;
        if (this.latchDurability < 0 || this.latchDurability > 2) return false;
        if (this.queueDepth < 1 || this.queueDepth > 1024) return false;
        if (this.bridgeChannelId < 1 || this.bridgeChannelId > 4096) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, RosBridgeRouteModeCmd.MAGIC);
        writeI32Le(out, 4, this.bridgeDirCode);
        writeI32Le(out, 8, this.qosReliability);
        writeI32Le(out, 12, this.latchDurability);
        writeI32Le(out, 16, this.queueDepth);
        writeI32Le(out, 20, this.bridgeChannelId);
        return 24;
    }
    static decode(data: Uint8Array): RosBridgeRouteModeCmd | null {
        if (data.length != 24 || readI32Le(data, 0) != RosBridgeRouteModeCmd.MAGIC) return null;
        const r = new RosBridgeRouteModeCmd();
        r.bridgeDirCode = readI32Le(data, 4);
        r.qosReliability = readI32Le(data, 8);
        r.latchDurability = readI32Le(data, 12);
        r.queueDepth = readI32Le(data, 16);
        r.bridgeChannelId = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class RosTf2TransformFrameCmd {
    static readonly MAGIC: i32 = 1464998658;
    tfStaticBit: i32 = 0;
    quatXMilli: i32 = 0;
    quatYMilli: i32 = 0;
    quatZMilli: i32 = 707;
    quatWMilli: i32 = 707;
    static sample(): RosTf2TransformFrameCmd { return new RosTf2TransformFrameCmd(); }
    validate(): bool {
        if (this.tfStaticBit < 0 || this.tfStaticBit > 1) return false;
        if (this.quatXMilli < -1000 || this.quatXMilli > 1000) return false;
        if (this.quatYMilli < -1000 || this.quatYMilli > 1000) return false;
        if (this.quatZMilli < -1000 || this.quatZMilli > 1000) return false;
        if (this.quatWMilli < -1000 || this.quatWMilli > 1000) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, RosTf2TransformFrameCmd.MAGIC);
        writeI32Le(out, 4, this.tfStaticBit);
        writeI32Le(out, 8, this.quatXMilli);
        writeI32Le(out, 12, this.quatYMilli);
        writeI32Le(out, 16, this.quatZMilli);
        writeI32Le(out, 20, this.quatWMilli);
        return 24;
    }
    static decode(data: Uint8Array): RosTf2TransformFrameCmd | null {
        if (data.length != 24 || readI32Le(data, 0) != RosTf2TransformFrameCmd.MAGIC) return null;
        const r = new RosTf2TransformFrameCmd();
        r.tfStaticBit = readI32Le(data, 4);
        r.quatXMilli = readI32Le(data, 8);
        r.quatYMilli = readI32Le(data, 12);
        r.quatZMilli = readI32Le(data, 16);
        r.quatWMilli = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class RosRelayTopicCmd {
    static readonly MAGIC: i32 = 1464998659;
    topicHashMod: i32 = 1042;
    payloadCapBytes: i32 = 512;
    bigEndianBit: i32 = 0;
    rmwWrapBit: i32 = 1;
    throttleHz: i32 = 50;
    static sample(): RosRelayTopicCmd { return new RosRelayTopicCmd(); }
    validate(): bool {
        if (this.topicHashMod < 1 || this.topicHashMod > 999999) return false;
        if (this.payloadCapBytes < 8 || this.payloadCapBytes > 65536) return false;
        if (this.bigEndianBit < 0 || this.bigEndianBit > 1) return false;
        if (this.rmwWrapBit < 0 || this.rmwWrapBit > 1) return false;
        if (this.throttleHz < 1 || this.throttleHz > 1000) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, RosRelayTopicCmd.MAGIC);
        writeI32Le(out, 4, this.topicHashMod);
        writeI32Le(out, 8, this.payloadCapBytes);
        writeI32Le(out, 12, this.bigEndianBit);
        writeI32Le(out, 16, this.rmwWrapBit);
        writeI32Le(out, 20, this.throttleHz);
        return 24;
    }
    static decode(data: Uint8Array): RosRelayTopicCmd | null {
        if (data.length != 24 || readI32Le(data, 0) != RosRelayTopicCmd.MAGIC) return null;
        const r = new RosRelayTopicCmd();
        r.topicHashMod = readI32Le(data, 4);
        r.payloadCapBytes = readI32Le(data, 8);
        r.bigEndianBit = readI32Le(data, 12);
        r.rmwWrapBit = readI32Le(data, 16);
        r.throttleHz = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class RosBridgeTelemetry {
    static readonly MAGIC: i32 = 1464998660;
    bridgeDirCode: i32 = 3;
    txMsgCount: i32 = 1024;
    dropCount: i32 = 0;
    transcodeLatUs: i32 = 18;
    clockSkewUs: i32 = 4;
    static sample(): RosBridgeTelemetry { return new RosBridgeTelemetry(); }
    validate(): bool {
        if (this.bridgeDirCode < 0 || this.bridgeDirCode > 3) return false;
        if (this.txMsgCount < 0 || this.txMsgCount > 10000000) return false;
        if (this.dropCount < 0 || this.dropCount > 100000) return false;
        if (this.transcodeLatUs < 1 || this.transcodeLatUs > 50000) return false;
        if (this.clockSkewUs < -100000 || this.clockSkewUs > 100000) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, RosBridgeTelemetry.MAGIC);
        writeI32Le(out, 4, this.bridgeDirCode);
        writeI32Le(out, 8, this.txMsgCount);
        writeI32Le(out, 12, this.dropCount);
        writeI32Le(out, 16, this.transcodeLatUs);
        writeI32Le(out, 20, this.clockSkewUs);
        return 24;
    }
    static decode(data: Uint8Array): RosBridgeTelemetry | null {
        if (data.length != 24 || readI32Le(data, 0) != RosBridgeTelemetry.MAGIC) return null;
        const r = new RosBridgeTelemetry();
        r.bridgeDirCode = readI32Le(data, 4);
        r.txMsgCount = readI32Le(data, 8);
        r.dropCount = readI32Le(data, 12);
        r.transcodeLatUs = readI32Le(data, 16);
        r.clockSkewUs = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class RosBridgeLifecycleClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    configureBridgeDirectionIo(cmd: RosBridgeRouteModeCmd, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitCommandSeqIo(seq, wire, dst);
    }
    configureBridgeDirection(cmd: RosBridgeRouteModeCmd, dst: Uint8Array): i32 {
        const r = this.configureBridgeDirectionIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export class RosTf2TransformClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    broadcastTransformQuaternionIo(cmd: RosTf2TransformFrameCmd, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitCommandSeqIo(seq, wire, dst);
    }
    broadcastTransformQuaternion(cmd: RosTf2TransformFrameCmd, dst: Uint8Array): i32 {
        const r = this.broadcastTransformQuaternionIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export class RosRelayChannelClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    transcodeAndRelayTopicIo(cmd: RosRelayTopicCmd, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitCommandSeqIo(seq, wire, dst);
    }
    transcodeAndRelayTopic(cmd: RosRelayTopicCmd, dst: Uint8Array): i32 {
        const r = this.transcodeAndRelayTopicIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export class RosBridgeTelemetryClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    decodeBridgeHealthIo(cmd: RosBridgeTelemetry, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitFeedbackSeqIo(seq, wire, dst);
    }
    decodeBridgeHealth(cmd: RosBridgeTelemetry, dst: Uint8Array): i32 {
        const r = this.decodeBridgeHealthIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export const MUJOCO_SUBMIT_BYTES: i32 = 288;
export const MUJOCO_RESULT_BYTES: i32 = 40;
export const MUJOCO_STATUS_OUT_OF_RANGE: u64 = 13;
export const MUJOCO_NQ: i32 = 7;
export const MUJOCO_NV: i32 = 7;
export const MUJOCO_NU: i32 = 7;
export const MUJOCO_DIRECT_STEPS: i32 = 128;
function nativeMethodChunk(idx: i32): string {
    if (idx == 0) return ",BridgeFactory::create_bridge,BridgeFactory::convert_ros1_to_ros2,BridgeFactory::convert_ros2_to_ros1,TransformBroadcaster::sendTransform,StaticTransformBroadcaster::sendTransform,BufferCore::lookupTransform,Quaternion::normalize,Quaternion::toMatrix,Header::stampNow,Header::setFrameId,Odometry::getPose,BridgeStats::getDroppedCount,BufferCore::canTransform,TransformBroadcaster::sendTransforms,Quaternion::fromRPY,BridgeFactory::destroy_bridge,";
    return "";
}
function nativeGroupChunk(idx: i32): string {
    if (idx == 0) return ",geometry_msgs,tf2_msgs,sensor_msgs,ros1_bridge,";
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
