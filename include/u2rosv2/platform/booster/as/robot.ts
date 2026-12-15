/** Self-contained Wasm64/WasmMTE platform bindings, ObservationRecord, DriverEnvelope, and RobotClient for booster. */

export const EXTENSION_MODULE: string = "uwvm_ros_v2.platform_extension.booster.v1";
export const DEFAULT_VERSION: u32 = 0;
export const DEFAULT_PROFILE_ID: u32 = 1381128135;
export const HAS_PROFILE: bool = true;
export const HAS_RT: bool = false;
export const BIG_ENDIAN_CDR_FLAG: u64 = (<u64>1) << 32;
export const RMW_BUFFER_FLAG: u64 = (<u64>1) << 33;
export const PROFILE_COUNT: i32 = 3;
export const WIRE_TYPE_COUNT: i32 = 44;
export const OFFICIAL_RECORD_COUNT: i32 = 44;
export const OFFICIAL_CONSTANT_COUNT: i32 = 22;
export const ROUTE_COUNT: i32 = 256;
export const ROUTE_SAMPLE_COUNT: i32 = 16;
export const FEEDBACK_ROUTE_COUNT: i32 = 77;
export const COMMAND_ROUTE_COUNT: i32 = 179;
export const RT_OP_COUNT: i32 = 0;
export const NATIVE_METHOD_COUNT: i32 = 16;
export const PROFILE_DDS_0_1_0: u32 = 2156572553;
export const PROFILE_ROBOCUP_0_0_0: u32 = 3719475107;
export const PROFILE_ROS2_0_0_0: u32 = 1381128135;
export const WIRE_TYPE_BOOSTER_INTERFACE_MSG_ODOMETER: u32 = 133884411;
export const WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE: u32 = 232456162;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: u32 = 330273489;
export const WIRE_TYPE_BOOSTER_INTERFACE_MSG_ROBOTSTATESMSG: u32 = 921379441;
export const WIRE_TYPE_STD_MSGS_MSG_HEADER: u32 = 1051438685;
export const WIRE_TYPE_BOOSTER_INTERFACE_SRV_AGENTSERVICE_RESPONSE: u32 = 1212298560;
export const WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO: u32 = 1264000006;
export const WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDCOMMAND: u32 = 1328383740;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE: u32 = 1403995258;
export const WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2: u32 = 1505041768;
export const WIRE_TYPE_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG: u32 = 1539807115;
export const WIRE_TYPE_BOOSTER_INTERFACE_MSG_MOTORSTATE: u32 = 1566055396;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT: u32 = 1571244019;
export const WIRE_TYPE_BOOSTER_INTERFACE_MSG_LOWCMD: u32 = 1574650312;
export const WIRE_TYPE_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE: u32 = 1590628540;
export const WIRE_TYPE_SENSOR_MSGS_MSG_IMU: u32 = 1719955074;
export const WIRE_TYPE_BOOSTER_INTERFACE_MSG_MOTORCMD: u32 = 1741710169;
export const WIRE_TYPE_BOOSTER_INTERFACE_MSG_BOOSTERAPIRESPMSG: u32 = 1759816953;
export const WIRE_TYPE_BOOSTER_INTERFACE_MSG_ROBOTREPLAYTRAJID: u32 = 1794595277;
export const WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE: u32 = 1872740098;
export const WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDACTIONSTATUS: u32 = 1896550415;
export const WIRE_TYPE_BOOSTER_INTERFACE_MSG_REMOTECONTROLLERSTATE: u32 = 1912194301;
export const WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY: u32 = 1939916691;
export const WIRE_TYPE_BOOSTER_INTERFACE_MSG_PRONEBODYCONTROLSTATUS: u32 = 2035415419;
export const WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST: u32 = 2356305858;
export const WIRE_TYPE_BOOSTER_INTERFACE_SRV_AGENTSERVICE_REQUEST: u32 = 2423911084;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE: u32 = 2430634955;
export const WIRE_TYPE_BOOSTER_INTERFACE_MSG_BOOSTERAPIREQMSG: u32 = 2625770875;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST: u32 = 2728878210;
export const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: u32 = 2749373673;
export const WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE: u32 = 2818941008;
export const WIRE_TYPE_BOOSTER_INTERFACE_SRV_RPCSERVICE_REQUEST: u32 = 2949663358;
export const WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDDDSMSG: u32 = 3202059037;
export const WIRE_TYPE_BOOSTER_INTERFACE_MSG_IMUSTATE: u32 = 3345205692;
export const WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDPARAM: u32 = 3398891788;
export const WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD: u32 = 3512663715;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: u32 = 3542516987;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE: u32 = 3617021779;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM: u32 = 3634546013;
export const WIRE_TYPE_BOOSTER_INTERFACE_MSG_LOWSTATE: u32 = 3714408117;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED: u32 = 3741478445;
export const WIRE_TYPE_BOOSTER_INTERFACE_MSG_SUBTITLE: u32 = 3785134926;
export const WIRE_TYPE_BOOSTER_INTERFACE_SRV_RPCSERVICE_RESPONSE: u32 = 3951959874;
export const WIRE_TYPE_BOOSTER_INTERFACE_MSG_RAWBYTESMSG: u32 = 4207518768;
export const CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_DOUBLE_CLICK: i32 = 1;
export const CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_END: i32 = 1;
export const CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_HOLD: i32 = 0;
export const CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_START: i32 = 1;
export const CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_PRESS_DOWN: i32 = 0;
export const CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_PRESS_UP: i32 = 1;
export const CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_SINGLE_CLICK: i32 = 0;
export const CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_TRIPLE_CLICK: i32 = 0;
export const CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_HAS_FALLEN: i32 = 2;
export const CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_FALLING: i32 = 1;
export const CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_GETTING_UP: i32 = 3;
export const CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_READY: i32 = 0;
export const CONST_BOOSTER_INTERFACE_MSG_LOWCMD_CMD_TYPE_PARALLEL: i32 = 0;
export const CONST_BOOSTER_INTERFACE_MSG_LOWCMD_CMD_TYPE_SERIAL: i32 = 1;
export const CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32: i32 = 7;
export const CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64: i32 = 8;
export const CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16: i32 = 3;
export const CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32: i32 = 5;
export const CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8: i32 = 1;
export const CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16: i32 = 4;
export const CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32: i32 = 6;
export const CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8: i32 = 2;

function officialRecordChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",booster_interface/msg/BoosterApiReqMsg,booster_interface/msg/BoosterApiRespMsg,booster_interface/msg/ButtonEventMsg,booster_interface/msg/FallDownState,booster_interface/msg/HandActionStatus,booster_interface/msg/HandCommand,booster_interface/msg/HandDdsMsg,booster_interface/msg/HandParam,booster_interface/msg/ImuState,booster_interface/msg/LowCmd,booster_interface/msg/LowState,booster_interface/msg/MotorCmd,booster_interface/msg/MotorState,booster_interface/msg/Odometer,booster_interface/msg/ProneBodyControlStatus,booster_interface/msg/RawBytesMsg,booster_interface/msg/RemoteControllerState,booster_interface/msg/RobotReplayTrajID,booster_interface/msg/RobotStatesMsg,booster_interface/msg/Subtitle,booster_interface/srv/AgentService_Request,booster_interface/srv/AgentService_Response,booster_interface/srv/RpcService_Request,booster_interface/srv/RpcService_Response,builtin_interfaces/msg/Time,geometry_msgs/msg/Point,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistWithCovariance,geometry_msgs/msg/Vector3,nav_msgs/msg/Odometry,sensor_msgs/msg/CameraInfo,sensor_msgs/msg/Image,sensor_msgs/msg/Imu,sensor_msgs/msg/JointState,sensor_msgs/msg/PointCloud2,sensor_msgs/msg/PointField,sensor_msgs/msg/RegionOfInterest,std_msgs/msg/Header,tf2_msgs/msg/TFMessage,";
        default: return "";
    }
}
function routeChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",/ai_subtitle,/battery_state,/booster/audio/bluetooth_events,/booster/audio/errors,/booster/audio/events,/booster/audio/progress,/CameraApiTopic,/HandEyeCalibApiTopic,/HandEyeCalibApiTopic,/HandEyeCalibApiTopic,/LightControlApiTopic,/HandEyeCalibApiTopic,/HandEyeCalibApiTopic,/booster_rpc_service,/booster_rpc_service,/booster_rpc_service,";
        default: return "";
    }
}
function feedbackRouteChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",/ai_subtitle,/battery_state,/booster/audio/bluetooth_events,/booster/audio/errors,/booster/audio/events,/booster/audio/progress,";
        default: return "";
    }
}
function commandRouteChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",/CameraApiTopic,/HandEyeCalibApiTopic,/LightControlApiTopic,/booster_rpc_service,";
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

@external("uwvm_ros_v2.platform_extension.booster.v1", "version")
export declare function rawVersion(): u32;
@external("uwvm_ros_v2.platform_extension.booster.v1", "profile")
export declare function rawProfile(): u32;
@external("uwvm_ros_v2.platform_extension.booster.v1", "wire.decode")
export declare function rawDecode(typeId: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.booster.v1", "wire.encode")
export declare function rawEncode(sel: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.booster.v1", "feedback.submit")
export declare function rawFeedbackSubmit(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.booster.v1", "feedback.take")
export declare function rawFeedbackTake(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.booster.v1", "command.submit")
export declare function rawCommandSubmit(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.booster.v1", "command.result")
export declare function rawCommandResult(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;

const LAYOUT_W: StaticArray<i32> = [4, 4, 4];
const LAYOUT_R: StaticArray<i32> = [3, 3, 3];
const LAYOUT_K: StaticArray<i32> = [0, 0, 0];
const SAMPLE_STATIC: StaticArray<u8> = [0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x80, 0x3e, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xc0, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x1c, 0x41, 0x00, 0x00, 0x00, 0x00];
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
    rpy: f32 = <f32>0.0;
    gyro: f32 = <f32>0.0;
    acc: f32 = <f32>0.0;

    static sample(): ObservationRecord {
        const rec = new ObservationRecord();
        rec.rpy = <f32>(0.25);
        rec.gyro = <f32>(-1.5);
        rec.acc = <f32>(9.75);
        return rec;
    }

    static decode(data: Uint8Array): ObservationRecord | null {
        const rec = new ObservationRecord();
        data = data.slice();
        rec.wire = data;
        if (!projectBits(data, 1, 0, 1)) return null;
        rec.positions[0] = lastPosition;
        rec.rpy = reinterpret<f32>(<u32>lastProjectedBits);
        if (!projectBits(data, 1, 1, 1)) return null;
        rec.positions[1] = lastPosition;
        rec.gyro = reinterpret<f32>(<u32>lastProjectedBits);
        if (!projectBits(data, 1, 2, 1)) return null;
        rec.positions[2] = lastPosition;
        rec.acc = reinterpret<f32>(<u32>lastProjectedBits);
        return rec;
    }

    encode(out: Uint8Array): i32 {
        const frame = this.wire;
        const size = this.encodedSize();
        if (out.length < size) return -1;
        if (frame) out.set(frame!);
        else for (let i = 0; i < size; ++i) out[i] = unchecked(SAMPLE_STATIC[i]);
        const at0 = frame ? this.positions[0] : 8;
        { const bw: u64 = <u64>reinterpret<u32>(this.rpy);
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
        const at1 = frame ? this.positions[1] : 20;
        { const bw: u64 = <u64>reinterpret<u32>(this.gyro);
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
        const at2 = frame ? this.positions[2] : 32;
        { const bw: u64 = <u64>reinterpret<u32>(this.acc);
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

export const DOMAIN_DOF: i32 = 23;
export const DOMAIN_CONTROL_HZ: i32 = 500;
export const BOOSTER_MODE_DAMPING: i32 = 0;
export const BOOSTER_MODE_PREPARE: i32 = 1;
export const BOOSTER_MODE_WALKING: i32 = 2;
export const BOOSTER_MODE_CUSTOM: i32 = 3;
export const BOOSTER_HAND_LEFT: i32 = 0;
export const BOOSTER_HAND_RIGHT: i32 = 1;
export const BOOSTER_LED_READY: i32 = 2;
export const BOOSTER_SUBTITLE_EN: i32 = 1;

function readI32Le(b: Uint8Array, off: i32): i32 {
    const u: u32 = (<u32>b[off]) | ((<u32>b[off + 1]) << 8) | ((<u32>b[off + 2]) << 16) | ((<u32>b[off + 3]) << 24);
    return <i32>u;
}
function writeI32Le(b: Uint8Array, off: i32, v: i32): void {
    const u: u32 = <u32>v;
    b[off] = <u8>(u & 0xff); b[off + 1] = <u8>((u >> 8) & 0xff);
    b[off + 2] = <u8>((u >> 16) & 0xff); b[off + 3] = <u8>((u >> 24) & 0xff);
}

export class BoosterLocoModeCmd {
    static readonly MAGIC: i32 = 1464992769;
    locoModeCode: i32 = 2;
    prepareHeightMm: i32 = 680;
    gaitEnableBit: i32 = 1;
    recoverTriggerBit: i32 = 0;
    apiTokenId: i32 = 2001;
    static sample(): BoosterLocoModeCmd { return new BoosterLocoModeCmd(); }
    validate(): bool {
        if (this.locoModeCode < 0 || this.locoModeCode > 5) return false;
        if (this.prepareHeightMm < 200 || this.prepareHeightMm > 900) return false;
        if (this.gaitEnableBit < 0 || this.gaitEnableBit > 1) return false;
        if (this.recoverTriggerBit < 0 || this.recoverTriggerBit > 1) return false;
        if (this.apiTokenId < 1000 || this.apiTokenId > 9999) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, BoosterLocoModeCmd.MAGIC);
        writeI32Le(out, 4, this.locoModeCode);
        writeI32Le(out, 8, this.prepareHeightMm);
        writeI32Le(out, 12, this.gaitEnableBit);
        writeI32Le(out, 16, this.recoverTriggerBit);
        writeI32Le(out, 20, this.apiTokenId);
        return 24;
    }
    static decode(data: Uint8Array): BoosterLocoModeCmd | null {
        if (data.length != 24 || readI32Le(data, 0) != BoosterLocoModeCmd.MAGIC) return null;
        const r = new BoosterLocoModeCmd();
        r.locoModeCode = readI32Le(data, 4);
        r.prepareHeightMm = readI32Le(data, 8);
        r.gaitEnableBit = readI32Le(data, 12);
        r.recoverTriggerBit = readI32Le(data, 16);
        r.apiTokenId = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class BoosterLowMotorCmd {
    static readonly MAGIC: i32 = 1464992770;
    motorSlotIdx: i32 = 4;
    posQMrad: i32 = 350;
    velDqMradS: i32 = 900;
    kpGainMilli: i32 = 45000;
    kdGainMilli: i32 = 2500;
    static sample(): BoosterLowMotorCmd { return new BoosterLowMotorCmd(); }
    validate(): bool {
        if (this.motorSlotIdx < 0 || this.motorSlotIdx > 22) return false;
        if (this.posQMrad < -3142 || this.posQMrad > 3142) return false;
        if (this.velDqMradS < -8000 || this.velDqMradS > 8000) return false;
        if (this.kpGainMilli < 0 || this.kpGainMilli > 500000) return false;
        if (this.kdGainMilli < 0 || this.kdGainMilli > 50000) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, BoosterLowMotorCmd.MAGIC);
        writeI32Le(out, 4, this.motorSlotIdx);
        writeI32Le(out, 8, this.posQMrad);
        writeI32Le(out, 12, this.velDqMradS);
        writeI32Le(out, 16, this.kpGainMilli);
        writeI32Le(out, 20, this.kdGainMilli);
        return 24;
    }
    static decode(data: Uint8Array): BoosterLowMotorCmd | null {
        if (data.length != 24 || readI32Le(data, 0) != BoosterLowMotorCmd.MAGIC) return null;
        const r = new BoosterLowMotorCmd();
        r.motorSlotIdx = readI32Le(data, 4);
        r.posQMrad = readI32Le(data, 8);
        r.velDqMradS = readI32Le(data, 12);
        r.kpGainMilli = readI32Le(data, 16);
        r.kdGainMilli = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class BoosterHeadHandAuxCmd {
    static readonly MAGIC: i32 = 1464992771;
    handSideCode: i32 = 0;
    headPitchMrad: i32 = 150;
    headYawMrad: i32 = -100;
    handClosePermille: i32 = 500;
    ledPatternCode: i32 = 2;
    static sample(): BoosterHeadHandAuxCmd { return new BoosterHeadHandAuxCmd(); }
    validate(): bool {
        if (this.handSideCode < 0 || this.handSideCode > 1) return false;
        if (this.headPitchMrad < -600 || this.headPitchMrad > 600) return false;
        if (this.headYawMrad < -1200 || this.headYawMrad > 1200) return false;
        if (this.handClosePermille < 0 || this.handClosePermille > 1000) return false;
        if (this.ledPatternCode < 0 || this.ledPatternCode > 7) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, BoosterHeadHandAuxCmd.MAGIC);
        writeI32Le(out, 4, this.handSideCode);
        writeI32Le(out, 8, this.headPitchMrad);
        writeI32Le(out, 12, this.headYawMrad);
        writeI32Le(out, 16, this.handClosePermille);
        writeI32Le(out, 20, this.ledPatternCode);
        return 24;
    }
    static decode(data: Uint8Array): BoosterHeadHandAuxCmd | null {
        if (data.length != 24 || readI32Le(data, 0) != BoosterHeadHandAuxCmd.MAGIC) return null;
        const r = new BoosterHeadHandAuxCmd();
        r.handSideCode = readI32Le(data, 4);
        r.headPitchMrad = readI32Le(data, 8);
        r.headYawMrad = readI32Le(data, 12);
        r.handClosePermille = readI32Le(data, 16);
        r.ledPatternCode = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class BoosterDiagTelemetry {
    static readonly MAGIC: i32 = 1464992772;
    locoModeCode: i32 = 2;
    imuPitchMrad: i32 = 12;
    bodyVxMmS: i32 = 800;
    battSocPct: i32 = 89;
    tempMaxMc: i32 = 41200;
    static sample(): BoosterDiagTelemetry { return new BoosterDiagTelemetry(); }
    validate(): bool {
        if (this.locoModeCode < 0 || this.locoModeCode > 5) return false;
        if (this.imuPitchMrad < -1570 || this.imuPitchMrad > 1570) return false;
        if (this.bodyVxMmS < -2000 || this.bodyVxMmS > 2500) return false;
        if (this.battSocPct < 0 || this.battSocPct > 100) return false;
        if (this.tempMaxMc < -10000 || this.tempMaxMc > 95000) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, BoosterDiagTelemetry.MAGIC);
        writeI32Le(out, 4, this.locoModeCode);
        writeI32Le(out, 8, this.imuPitchMrad);
        writeI32Le(out, 12, this.bodyVxMmS);
        writeI32Le(out, 16, this.battSocPct);
        writeI32Le(out, 20, this.tempMaxMc);
        return 24;
    }
    static decode(data: Uint8Array): BoosterDiagTelemetry | null {
        if (data.length != 24 || readI32Le(data, 0) != BoosterDiagTelemetry.MAGIC) return null;
        const r = new BoosterDiagTelemetry();
        r.locoModeCode = readI32Le(data, 4);
        r.imuPitchMrad = readI32Le(data, 8);
        r.bodyVxMmS = readI32Le(data, 12);
        r.battSocPct = readI32Le(data, 16);
        r.tempMaxMc = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class BoosterLocoModeClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    changeLocomotionModeIo(cmd: BoosterLocoModeCmd, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitCommandSeqIo(seq, wire, dst);
    }
    changeLocomotionMode(cmd: BoosterLocoModeCmd, dst: Uint8Array): i32 {
        const r = this.changeLocomotionModeIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export class BoosterLowMotorClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    publishLowLevelMotorCmdIo(cmd: BoosterLowMotorCmd, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitCommandSeqIo(seq, wire, dst);
    }
    publishLowLevelMotorCmd(cmd: BoosterLowMotorCmd, dst: Uint8Array): i32 {
        const r = this.publishLowLevelMotorCmdIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export class BoosterHeadHandAuxClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    rotateHeadAndControlHandIo(cmd: BoosterHeadHandAuxCmd, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitCommandSeqIo(seq, wire, dst);
    }
    rotateHeadAndControlHand(cmd: BoosterHeadHandAuxCmd, dst: Uint8Array): i32 {
        const r = this.rotateHeadAndControlHandIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export class BoosterDiagTelemetryClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    decodeImuAndMotorDiagIo(cmd: BoosterDiagTelemetry, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitFeedbackSeqIo(seq, wire, dst);
    }
    decodeImuAndMotorDiag(cmd: BoosterDiagTelemetry, dst: Uint8Array): i32 {
        const r = this.decodeImuAndMotorDiagIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export const MUJOCO_SUBMIT_BYTES: i32 = 288;
export const MUJOCO_RESULT_BYTES: i32 = 40;
export const MUJOCO_STATUS_OUT_OF_RANGE: u64 = 13;
export const MUJOCO_NQ: i32 = 30;
export const MUJOCO_NV: i32 = 29;
export const MUJOCO_NU: i32 = 23;
export const MUJOCO_DIRECT_STEPS: i32 = 128;
function nativeMethodChunk(idx: i32): string {
    if (idx == 0) return ",B1LocoClient::Init,B1LocoClient::ChangeMode,B1LocoClient::Move,B1LocoClient::RotateHead,B1LocoClient::GetMode,B1LocoClient::ControlDexterousHand,B1LocoClient::WaveHand,B1LocoClient::Handshake,B1LocoClient::SwitchHandEndEffectorControlMode,B1LocoClient::SendApiRequest,B1LowClient::Init,B1LowClient::PublishLowCmd,B1LowClient::SubscribeLowState,B1LowClient::SubscribeImu,B1LowClient::SubscribeOdometer,B1AudioClient::SubscribeSubtitle,";
    return "";
}
function nativeGroupChunk(idx: i32): string {
    if (idx == 0) return ",booster_interface,booster_robotics_sdk,";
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
