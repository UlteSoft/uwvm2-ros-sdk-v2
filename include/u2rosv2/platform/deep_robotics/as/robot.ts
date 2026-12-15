/** Self-contained Wasm64/WasmMTE platform bindings, ObservationRecord, DriverEnvelope, and RobotClient for deep_robotics. */

export const EXTENSION_MODULE: string = "uwvm_ros_v2.platform_extension.deep_robotics.v1";
export const DEFAULT_VERSION: u32 = 65792;
export const DEFAULT_PROFILE_ID: u32 = 247606524;
export const HAS_PROFILE: bool = true;
export const HAS_RT: bool = false;
export const BIG_ENDIAN_CDR_FLAG: u64 = (<u64>1) << 32;
export const RMW_BUFFER_FLAG: u64 = (<u64>1) << 33;
export const PROFILE_COUNT: i32 = 21;
export const WIRE_TYPE_COUNT: i32 = 44;
export const OFFICIAL_RECORD_COUNT: i32 = 44;
export const OFFICIAL_CONSTANT_COUNT: i32 = 14;
export const ROUTE_COUNT: i32 = 435;
export const ROUTE_SAMPLE_COUNT: i32 = 16;
export const FEEDBACK_ROUTE_COUNT: i32 = 197;
export const COMMAND_ROUTE_COUNT: i32 = 238;
export const RT_OP_COUNT: i32 = 0;
export const NATIVE_METHOD_COUNT: i32 = 16;
export const PROFILE_DR02_MONITOR_1_0_0: u32 = 1560655757;
export const PROFILE_DR02_PRO_SIM_1_2_0: u32 = 4030549708;
export const PROFILE_DR02_PRO_1_4_0: u32 = 2278995488;
export const PROFILE_DR02_STD_SIM_1_2_0: u32 = 4005795130;
export const PROFILE_DR02_STD_1_3_0: u32 = 2332643467;
export const PROFILE_DRDDS_1_1_0: u32 = 247606524;
export const PROFILE_LITE3_TRANSFER_0_0_0: u32 = 3410881450;
export const PROFILE_LITE3_UDP_0_1_0: u32 = 2832499959;
export const PROFILE_LITE3_1_3_0: u32 = 3602970516;
export const PROFILE_M20_MONITOR_1_0_0: u32 = 2963382702;
export const PROFILE_M20_PRO_1_4_1: u32 = 2960084068;
export const PROFILE_M20_1_4_1: u32 = 1139889934;
export const PROFILE_M20S_MONITOR_1_0_0: u32 = 3213968151;
export const PROFILE_M20S_1_4_1: u32 = 13283751;
export const PROFILE_ROBOTSERVER_SDK_MONITOR_0_1_0: u32 = 749285645;
export const PROFILE_S10_MONITOR_1_0_0: u32 = 3586260183;
export const PROFILE_S10_PIPER_1_0_0: u32 = 1476170863;
export const PROFILE_S10_1_4_1: u32 = 422194407;
export const PROFILE_X30_MONITOR_3_0_26: u32 = 4011931858;
export const PROFILE_X30_ROS1_4_0_0: u32 = 3741754872;
export const PROFILE_X30_UDP_2_2_90: u32 = 83968907;
export const WIRE_TYPE_DRDDS_MSG_JOINTSDATACMD: u32 = 6503542;
export const WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_RESPONSE: u32 = 88451506;
export const WIRE_TYPE_DRDDS_MSG_NAVSAT: u32 = 320355540;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: u32 = 330273489;
export const WIRE_TYPE_DRDDS_SRV_STDSRVINT32_RESPONSE: u32 = 455343043;
export const WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHT: u32 = 500446598;
export const WIRE_TYPE_DRDDS_MSG_BATTERYDATAVALUE: u32 = 898730677;
export const WIRE_TYPE_STD_MSGS_MSG_HEADER: u32 = 1051438685;
export const WIRE_TYPE_DRDDS_MSG_FAULTEVENTARRAY: u32 = 1169682312;
export const WIRE_TYPE_STD_MSGS_MSG_STRING: u32 = 1195749121;
export const WIRE_TYPE_SENSOR_MSGS_MSG_IMU: u32 = 1719955074;
export const WIRE_TYPE_DRDDS_MSG_IMUDATA: u32 = 1833565664;
export const WIRE_TYPE_DRDDS_MSG_MOTIONINFO: u32 = 2075917733;
export const WIRE_TYPE_DRDDS_MSG_GAITVALUE: u32 = 2079150903;
export const WIRE_TYPE_DRDDS_MSG_STDMSGINT32: u32 = 2207489839;
export const WIRE_TYPE_DRDDS_MSG_NAVCMDVALUE: u32 = 2261145161;
export const WIRE_TYPE_DRDDS_MSG_JOINTSCMD: u32 = 2305776406;
export const WIRE_TYPE_DRDDS_MSG_IMUDATAVALUE: u32 = 2431855057;
export const WIRE_TYPE_DRDDS_MSG_JOINTS: u32 = 2447685958;
export const WIRE_TYPE_DRDDS_MSG_STEERVALUE: u32 = 2508219293;
export const WIRE_TYPE_DRDDS_MSG_JOINTDATACMD: u32 = 2528055727;
export const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: u32 = 2749373673;
export const WIRE_TYPE_DRDDS_MSG_JOINTSDATA: u32 = 2828764262;
export const WIRE_TYPE_DRDDS_MSG_STEER: u32 = 2889427812;
export const WIRE_TYPE_DRDDS_MSG_STDMSGFLOAT32: u32 = 2891988608;
export const WIRE_TYPE_DRDDS_MSG_BATTERYDATA: u32 = 2960186268;
export const WIRE_TYPE_DRDDS_MSG_MOTIONINFOVALUE: u32 = 2985065866;
export const WIRE_TYPE_DRDDS_MSG_MOTIONSTATEVALUE: u32 = 3040727479;
export const WIRE_TYPE_DRDDS_MSG_NAVSATVALUE: u32 = 3047259309;
export const WIRE_TYPE_DRDDS_MSG_JOINTCMDVALUE: u32 = 3090543092;
export const WIRE_TYPE_DRDDS_MSG_JOINTDATA: u32 = 3199845825;
export const WIRE_TYPE_DRDDS_MSG_STDSTATUS: u32 = 3224625190;
export const WIRE_TYPE_DRDDS_MSG_JOINTVALUE: u32 = 3412194622;
export const WIRE_TYPE_DRDDS_MSG_NAVCMD: u32 = 3535129880;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: u32 = 3542516987;
export const WIRE_TYPE_DRDDS_MSG_FAULTEVENT: u32 = 3551257139;
export const WIRE_TYPE_DRDDS_MSG_JOINTSDATACMDVALUE: u32 = 3644397911;
export const WIRE_TYPE_DRDDS_MSG_GAIT: u32 = 3723199382;
export const WIRE_TYPE_DRDDS_MSG_METATYPE: u32 = 3852858626;
export const WIRE_TYPE_DRDDS_MSG_MOTIONSTATE: u32 = 3862930198;
export const WIRE_TYPE_DRDDS_SRV_STDSRVINT32_REQUEST: u32 = 3865500445;
export const WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHTVALUE: u32 = 3920556359;
export const WIRE_TYPE_DRDDS_MSG_JOINTSDATAVALUE: u32 = 4030343271;
export const WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_REQUEST: u32 = 4082438254;
export const CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ALERT: i32 = 6;
export const CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_CRITICAL: i32 = 5;
export const CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_DEBUG: i32 = 0;
export const CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_EMERG: i32 = 7;
export const CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ERROR: i32 = 4;
export const CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_INFO: i32 = 1;
export const CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_NOTICE: i32 = 2;
export const CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_WARN: i32 = 3;
export const CONST_DRDDS_MSG_FAULTEVENT_TYPE_START: i32 = 1;
export const CONST_DRDDS_MSG_FAULTEVENT_TYPE_STOP: i32 = 2;
export const CONST_DRDDS_MSG_GAIT_GAIT_TROT: i32 = 1;
export const CONST_DRDDS_MSG_GAIT_GAIT_PRONK: i32 = 2;
export const CONST_DRDDS_MSG_ROBOTSTATE_MODE_STAND: i32 = 1;
export const CONST_DRDDS_MSG_ROBOTSTATE_MODE_DAMPING: i32 = 0;

function officialRecordChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",builtin_interfaces/msg/Time,drdds/msg/BatteryData,drdds/msg/BatteryDataValue,drdds/msg/FaultEvent,drdds/msg/FaultEventArray,drdds/msg/Gait,drdds/msg/GaitValue,drdds/msg/ImuData,drdds/msg/ImuDataValue,drdds/msg/JointCmdValue,drdds/msg/JointData,drdds/msg/JointDataCmd,drdds/msg/JointValue,drdds/msg/Joints,drdds/msg/JointsCmd,drdds/msg/JointsData,drdds/msg/JointsDataCmd,drdds/msg/JointsDataCmdValue,drdds/msg/JointsDataValue,drdds/msg/LedStatusLight,drdds/msg/LedStatusLightValue,drdds/msg/MetaType,drdds/msg/MotionInfo,drdds/msg/MotionInfoValue,drdds/msg/MotionState,drdds/msg/MotionStateValue,drdds/msg/NavCmd,drdds/msg/NavCmdValue,drdds/msg/NavSat,drdds/msg/NavSatValue,drdds/msg/StdMsgFloat32,drdds/msg/StdMsgInt32,drdds/msg/StdStatus,drdds/msg/Steer,drdds/msg/SteerValue,drdds/srv/StdSrvInt32_Request,drdds/srv/StdSrvInt32_Response,drdds/srv/StdSrvString_Request,drdds/srv/StdSrvString_Response,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Vector3,sensor_msgs/msg/Imu,std_msgs/msg/Header,std_msgs/msg/String,";
        default: return "";
    }
}
function routeChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",/monitor/3145729/15728640,/monitor/3145730/15728640,/monitor/3145828/15728640,/monitor/3145855/15728640,/IMU_DATA_BASE,/IMU_DATA_HEAD,/monitor/3145730/4194305,/DEVELOPER_MODE,/site_bind/drdds/srv/StdSrvInt32,/DEVELOPER_MODE,/site_bind/drdds/srv/StdSrvInt32,/monitor/3145729/1048578,/monitor/3145729/2097154,/monitor/3145729/3145730,/monitor/3145730/4194306,/monitor/3145828/5,";
        default: return "";
    }
}
function feedbackRouteChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",/monitor/3145729/15728640,/monitor/3145730/15728640,/monitor/3145828/15728640,/monitor/3145855/15728640,/IMU_DATA_BASE,/IMU_DATA_HEAD,";
        default: return "";
    }
}
function commandRouteChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",/monitor/3145730/4194305,/DEVELOPER_MODE,/site_bind/drdds/srv/StdSrvInt32,/monitor/3145729/1048578,/monitor/3145729/2097154,/monitor/3145729/3145730,/monitor/3145730/4194306,/monitor/3145828/5,";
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

@external("uwvm_ros_v2.platform_extension.deep_robotics.v1", "version")
export declare function rawVersion(): u32;
@external("uwvm_ros_v2.platform_extension.deep_robotics.v1", "profile")
export declare function rawProfile(): u32;
@external("uwvm_ros_v2.platform_extension.deep_robotics.v1", "wire.decode")
export declare function rawDecode(typeId: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.deep_robotics.v1", "wire.encode")
export declare function rawEncode(sel: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.deep_robotics.v1", "feedback.submit")
export declare function rawFeedbackSubmit(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.deep_robotics.v1", "feedback.take")
export declare function rawFeedbackTake(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.deep_robotics.v1", "command.submit")
export declare function rawCommandSubmit(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.deep_robotics.v1", "command.result")
export declare function rawCommandResult(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;

const LAYOUT_W: StaticArray<i32> = [4, 4, 4, 4, 4, 4, 4, 4, 4];
const LAYOUT_R: StaticArray<i32> = [1, 1, 1, 1, 1, 1, 1, 1, 1];
const LAYOUT_K: StaticArray<i32> = [0, 0, 0, 0, 0, 0, 0, 0, 0];
const SAMPLE_STATIC: StaticArray<u8> = [0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x80, 0x3e, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x40, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xc0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x18, 0x41];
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
    roll: f32 = <f32>0.0;
    yaw: f32 = <f32>0.0;
    omega_z: f32 = <f32>0.0;
    acc_z: f32 = <f32>0.0;

    static sample(): ObservationRecord {
        const rec = new ObservationRecord();
        rec.roll = <f32>(0.25);
        rec.yaw = <f32>(-0.75);
        rec.omega_z = <f32>(1.5);
        rec.acc_z = <f32>(9.5);
        return rec;
    }

    static decode(data: Uint8Array): ObservationRecord | null {
        const rec = new ObservationRecord();
        data = data.slice();
        rec.wire = data;
        if (!projectBits(data, 1, 0, 0)) return null;
        rec.positions[0] = lastPosition;
        rec.roll = reinterpret<f32>(<u32>lastProjectedBits);
        if (!projectBits(data, 1, 2, 0)) return null;
        rec.positions[1] = lastPosition;
        rec.yaw = reinterpret<f32>(<u32>lastProjectedBits);
        if (!projectBits(data, 1, 5, 0)) return null;
        rec.positions[2] = lastPosition;
        rec.omega_z = reinterpret<f32>(<u32>lastProjectedBits);
        if (!projectBits(data, 1, 8, 0)) return null;
        rec.positions[3] = lastPosition;
        rec.acc_z = reinterpret<f32>(<u32>lastProjectedBits);
        return rec;
    }

    encode(out: Uint8Array): i32 {
        const frame = this.wire;
        const size = this.encodedSize();
        if (out.length < size) return -1;
        if (frame) out.set(frame!);
        else for (let i = 0; i < size; ++i) out[i] = unchecked(SAMPLE_STATIC[i]);
        const at0 = frame ? this.positions[0] : 4;
        { const bw: u64 = <u64>reinterpret<u32>(this.roll);
          out[at0 + 0] = <u8>((bw >> 0) & 0xff);
          out[at0 + 1] = <u8>((bw >> 8) & 0xff);
          out[at0 + 2] = <u8>((bw >> 16) & 0xff);
          out[at0 + 3] = <u8>((bw >> 24) & 0xff);
        }
            if (frame && frame[1] == 0) {
                for (let a = at0, b = at0 + 3; a < b; ++a, --b) {
                    const tmp = out[a]; out[a] = out[b]; out[b] = tmp;
                }
            }
        const at1 = frame ? this.positions[1] : 12;
        { const bw: u64 = <u64>reinterpret<u32>(this.yaw);
          out[at1 + 0] = <u8>((bw >> 0) & 0xff);
          out[at1 + 1] = <u8>((bw >> 8) & 0xff);
          out[at1 + 2] = <u8>((bw >> 16) & 0xff);
          out[at1 + 3] = <u8>((bw >> 24) & 0xff);
        }
            if (frame && frame[1] == 0) {
                for (let a = at1, b = at1 + 3; a < b; ++a, --b) {
                    const tmp = out[a]; out[a] = out[b]; out[b] = tmp;
                }
            }
        const at2 = frame ? this.positions[2] : 24;
        { const bw: u64 = <u64>reinterpret<u32>(this.omega_z);
          out[at2 + 0] = <u8>((bw >> 0) & 0xff);
          out[at2 + 1] = <u8>((bw >> 8) & 0xff);
          out[at2 + 2] = <u8>((bw >> 16) & 0xff);
          out[at2 + 3] = <u8>((bw >> 24) & 0xff);
        }
            if (frame && frame[1] == 0) {
                for (let a = at2, b = at2 + 3; a < b; ++a, --b) {
                    const tmp = out[a]; out[a] = out[b]; out[b] = tmp;
                }
            }
        const at3 = frame ? this.positions[3] : 36;
        { const bw: u64 = <u64>reinterpret<u32>(this.acc_z);
          out[at3 + 0] = <u8>((bw >> 0) & 0xff);
          out[at3 + 1] = <u8>((bw >> 8) & 0xff);
          out[at3 + 2] = <u8>((bw >> 16) & 0xff);
          out[at3 + 3] = <u8>((bw >> 24) & 0xff);
        }
            if (frame && frame[1] == 0) {
                for (let a = at3, b = at3 + 3; a < b; ++a, --b) {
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

export const DOMAIN_DOF: i32 = 12;
export const DOMAIN_CONTROL_HZ: i32 = 1000;
export const DR_MODE_PASSIVE: i32 = 0;
export const DR_MODE_STAND_UP: i32 = 1;
export const DR_MODE_TROT: i32 = 2;
export const DR_MODE_JOINT_RT: i32 = 4;
export const DR_GAIT_NORMAL: i32 = 0;
export const DR_GAIT_STAIRS: i32 = 1;
export const DR_PAYLOAD_POWER_ON: i32 = 1;
export const DR_IMU_NOMINAL: i32 = 0;

function readI32Le(b: Uint8Array, off: i32): i32 {
    const u: u32 = (<u32>b[off]) | ((<u32>b[off + 1]) << 8) | ((<u32>b[off + 2]) << 16) | ((<u32>b[off + 3]) << 24);
    return <i32>u;
}
function writeI32Le(b: Uint8Array, off: i32, v: i32): void {
    const u: u32 = <u32>v;
    b[off] = <u8>(u & 0xff); b[off + 1] = <u8>((u >> 8) & 0xff);
    b[off + 2] = <u8>((u >> 16) & 0xff); b[off + 3] = <u8>((u >> 24) & 0xff);
}

export class DeepRoboticsGaitModeCmd {
    static readonly MAGIC: i32 = 1464993537;
    robotModeCode: i32 = 2;
    gaitTypeCode: i32 = 1;
    bodyHeightMm: i32 = 320;
    standEnableBit: i32 = 1;
    watchdogMs: i32 = 100;
    static sample(): DeepRoboticsGaitModeCmd { return new DeepRoboticsGaitModeCmd(); }
    validate(): bool {
        if (this.robotModeCode < 0 || this.robotModeCode > 6) return false;
        if (this.gaitTypeCode < 0 || this.gaitTypeCode > 4) return false;
        if (this.bodyHeightMm < 180 || this.bodyHeightMm > 480) return false;
        if (this.standEnableBit < 0 || this.standEnableBit > 1) return false;
        if (this.watchdogMs < 10 || this.watchdogMs > 2000) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, DeepRoboticsGaitModeCmd.MAGIC);
        writeI32Le(out, 4, this.robotModeCode);
        writeI32Le(out, 8, this.gaitTypeCode);
        writeI32Le(out, 12, this.bodyHeightMm);
        writeI32Le(out, 16, this.standEnableBit);
        writeI32Le(out, 20, this.watchdogMs);
        return 24;
    }
    static decode(data: Uint8Array): DeepRoboticsGaitModeCmd | null {
        if (data.length != 24 || readI32Le(data, 0) != DeepRoboticsGaitModeCmd.MAGIC) return null;
        const r = new DeepRoboticsGaitModeCmd();
        r.robotModeCode = readI32Le(data, 4);
        r.gaitTypeCode = readI32Le(data, 8);
        r.bodyHeightMm = readI32Le(data, 12);
        r.standEnableBit = readI32Le(data, 16);
        r.watchdogMs = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class DeepRoboticsJointTorqueCmd {
    static readonly MAGIC: i32 = 1464993538;
    legIndex: i32 = 0;
    jointIndex: i32 = 2;
    posQMrad: i32 = -780;
    velDqMradS: i32 = 1500;
    torqueFfMnm: i32 = 12000;
    static sample(): DeepRoboticsJointTorqueCmd { return new DeepRoboticsJointTorqueCmd(); }
    validate(): bool {
        if (this.legIndex < 0 || this.legIndex > 3) return false;
        if (this.jointIndex < 0 || this.jointIndex > 11) return false;
        if (this.posQMrad < -3142 || this.posQMrad > 3142) return false;
        if (this.velDqMradS < -12000 || this.velDqMradS > 12000) return false;
        if (this.torqueFfMnm < -80000 || this.torqueFfMnm > 80000) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, DeepRoboticsJointTorqueCmd.MAGIC);
        writeI32Le(out, 4, this.legIndex);
        writeI32Le(out, 8, this.jointIndex);
        writeI32Le(out, 12, this.posQMrad);
        writeI32Le(out, 16, this.velDqMradS);
        writeI32Le(out, 20, this.torqueFfMnm);
        return 24;
    }
    static decode(data: Uint8Array): DeepRoboticsJointTorqueCmd | null {
        if (data.length != 24 || readI32Le(data, 0) != DeepRoboticsJointTorqueCmd.MAGIC) return null;
        const r = new DeepRoboticsJointTorqueCmd();
        r.legIndex = readI32Le(data, 4);
        r.jointIndex = readI32Le(data, 8);
        r.posQMrad = readI32Le(data, 12);
        r.velDqMradS = readI32Le(data, 16);
        r.torqueFfMnm = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class DeepRoboticsPayloadIoCmd {
    static readonly MAGIC: i32 = 1464993539;
    payloadRailBit: i32 = 1;
    lidarPowerBit: i32 = 1;
    headlightPct: i32 = 75;
    gaitStepHeightMm: i32 = 90;
    auxPortIdx: i32 = 1;
    static sample(): DeepRoboticsPayloadIoCmd { return new DeepRoboticsPayloadIoCmd(); }
    validate(): bool {
        if (this.payloadRailBit < 0 || this.payloadRailBit > 1) return false;
        if (this.lidarPowerBit < 0 || this.lidarPowerBit > 1) return false;
        if (this.headlightPct < 0 || this.headlightPct > 100) return false;
        if (this.gaitStepHeightMm < 20 || this.gaitStepHeightMm > 180) return false;
        if (this.auxPortIdx < 0 || this.auxPortIdx > 7) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, DeepRoboticsPayloadIoCmd.MAGIC);
        writeI32Le(out, 4, this.payloadRailBit);
        writeI32Le(out, 8, this.lidarPowerBit);
        writeI32Le(out, 12, this.headlightPct);
        writeI32Le(out, 16, this.gaitStepHeightMm);
        writeI32Le(out, 20, this.auxPortIdx);
        return 24;
    }
    static decode(data: Uint8Array): DeepRoboticsPayloadIoCmd | null {
        if (data.length != 24 || readI32Le(data, 0) != DeepRoboticsPayloadIoCmd.MAGIC) return null;
        const r = new DeepRoboticsPayloadIoCmd();
        r.payloadRailBit = readI32Le(data, 4);
        r.lidarPowerBit = readI32Le(data, 8);
        r.headlightPct = readI32Le(data, 12);
        r.gaitStepHeightMm = readI32Le(data, 16);
        r.auxPortIdx = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class DeepRoboticsStateTelemetry {
    static readonly MAGIC: i32 = 1464993540;
    robotModeCode: i32 = 2;
    imuRollMrad: i32 = 8;
    footContactMask: i32 = 10;
    battVoltageMv: i32 = 49500;
    jointTempMc: i32 = 43000;
    static sample(): DeepRoboticsStateTelemetry { return new DeepRoboticsStateTelemetry(); }
    validate(): bool {
        if (this.robotModeCode < 0 || this.robotModeCode > 6) return false;
        if (this.imuRollMrad < -1570 || this.imuRollMrad > 1570) return false;
        if (this.footContactMask < 0 || this.footContactMask > 15) return false;
        if (this.battVoltageMv < 36000 || this.battVoltageMv > 58800) return false;
        if (this.jointTempMc < -10000 || this.jointTempMc > 95000) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, DeepRoboticsStateTelemetry.MAGIC);
        writeI32Le(out, 4, this.robotModeCode);
        writeI32Le(out, 8, this.imuRollMrad);
        writeI32Le(out, 12, this.footContactMask);
        writeI32Le(out, 16, this.battVoltageMv);
        writeI32Le(out, 20, this.jointTempMc);
        return 24;
    }
    static decode(data: Uint8Array): DeepRoboticsStateTelemetry | null {
        if (data.length != 24 || readI32Le(data, 0) != DeepRoboticsStateTelemetry.MAGIC) return null;
        const r = new DeepRoboticsStateTelemetry();
        r.robotModeCode = readI32Le(data, 4);
        r.imuRollMrad = readI32Le(data, 8);
        r.footContactMask = readI32Le(data, 12);
        r.battVoltageMv = readI32Le(data, 16);
        r.jointTempMc = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class DeepRoboticsGaitModeClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    setLocomotionGaitIo(cmd: DeepRoboticsGaitModeCmd, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitCommandSeqIo(seq, wire, dst);
    }
    setLocomotionGait(cmd: DeepRoboticsGaitModeCmd, dst: Uint8Array): i32 {
        const r = this.setLocomotionGaitIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export class DeepRoboticsJointTorqueClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    sendLegJointCommandIo(cmd: DeepRoboticsJointTorqueCmd, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitCommandSeqIo(seq, wire, dst);
    }
    sendLegJointCommand(cmd: DeepRoboticsJointTorqueCmd, dst: Uint8Array): i32 {
        const r = this.sendLegJointCommandIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export class DeepRoboticsPayloadIoClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    configurePayloadRailsIo(cmd: DeepRoboticsPayloadIoCmd, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitCommandSeqIo(seq, wire, dst);
    }
    configurePayloadRails(cmd: DeepRoboticsPayloadIoCmd, dst: Uint8Array): i32 {
        const r = this.configurePayloadRailsIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export class DeepRoboticsStateTelemetryClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    decodeImuAndContactIo(cmd: DeepRoboticsStateTelemetry, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitFeedbackSeqIo(seq, wire, dst);
    }
    decodeImuAndContact(cmd: DeepRoboticsStateTelemetry, dst: Uint8Array): i32 {
        const r = this.decodeImuAndContactIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export const MUJOCO_SUBMIT_BYTES: i32 = 288;
export const MUJOCO_RESULT_BYTES: i32 = 40;
export const MUJOCO_STATUS_OUT_OF_RANGE: u64 = 13;
export const MUJOCO_NQ: i32 = 19;
export const MUJOCO_NV: i32 = 18;
export const MUJOCO_NU: i32 = 12;
export const MUJOCO_DIRECT_STEPS: i32 = 128;
function nativeMethodChunk(idx: i32): string {
    if (idx == 0) return ",Sender::SendCmd,Sender::RobotCtl,Sender::AllJointBackZero,Receiver::GetRobotData,Receiver::GetImuData,Receiver::GetJointData,ParseCommand::SetGait,ParseCommand::SendMove,ParseCommand::StandUp,ParseCommand::LieDown,ParseCommand::TriggerDamping,ParseCommand::SetPayloadPower,ParseCommand::YawTurn,ParseCommand::RollPitch,Receiver::GetBatteryData,Receiver::GetFaultEvents,";
    return "";
}
function nativeGroupChunk(idx: i32): string {
    if (idx == 0) return ",drdds,dr_sdk,";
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
