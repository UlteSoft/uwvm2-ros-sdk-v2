//! Complete booster Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.

pub const extension_module = "uwvm_ros_v2.platform_extension.booster.v1";
pub const default_version: u32 = 0;
pub const default_profile_id: u32 = 1381128135;
pub const has_profile: bool = true;
pub const has_rt: bool = false;
pub const big_endian_cdr_flag: u64 = 1 << 32;
pub const rmw_buffer_flag: u64 = 1 << 33;
pub const wire_type_count: usize = 44;
pub const profile_count: usize = 3;
pub const official_record_count: usize = 44;
pub const official_constant_count: usize = 22;
pub const route_count: usize = 256;
pub const route_sample_count: usize = 16;
pub const feedback_route_count: usize = 77;
pub const command_route_count: usize = 179;
pub const rt_op_count: usize = 0;
pub const native_method_count: usize = 16;

pub const profiles = struct {
    pub const PROFILE_DDS_0_1_0: u32 = 2156572553;
    pub const PROFILE_ROBOCUP_0_0_0: u32 = 3719475107;
    pub const PROFILE_ROS2_0_0_0: u32 = 1381128135;
};

pub const wire_types = struct {
    pub const WIRE_TYPE_BOOSTER_INTERFACE_MSG_ODOMETER: u32 = 133884411;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE: u32 = 232456162;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: u32 = 330273489;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_MSG_ROBOTSTATESMSG: u32 = 921379441;
    pub const WIRE_TYPE_STD_MSGS_MSG_HEADER: u32 = 1051438685;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_SRV_AGENTSERVICE_RESPONSE: u32 = 1212298560;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO: u32 = 1264000006;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDCOMMAND: u32 = 1328383740;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE: u32 = 1403995258;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2: u32 = 1505041768;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG: u32 = 1539807115;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_MSG_MOTORSTATE: u32 = 1566055396;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT: u32 = 1571244019;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_MSG_LOWCMD: u32 = 1574650312;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE: u32 = 1590628540;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_IMU: u32 = 1719955074;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_MSG_MOTORCMD: u32 = 1741710169;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_MSG_BOOSTERAPIRESPMSG: u32 = 1759816953;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_MSG_ROBOTREPLAYTRAJID: u32 = 1794595277;
    pub const WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE: u32 = 1872740098;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDACTIONSTATUS: u32 = 1896550415;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_MSG_REMOTECONTROLLERSTATE: u32 = 1912194301;
    pub const WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY: u32 = 1939916691;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_MSG_PRONEBODYCONTROLSTATUS: u32 = 2035415419;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST: u32 = 2356305858;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_SRV_AGENTSERVICE_REQUEST: u32 = 2423911084;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE: u32 = 2430634955;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_MSG_BOOSTERAPIREQMSG: u32 = 2625770875;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST: u32 = 2728878210;
    pub const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: u32 = 2749373673;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE: u32 = 2818941008;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_SRV_RPCSERVICE_REQUEST: u32 = 2949663358;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDDDSMSG: u32 = 3202059037;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_MSG_IMUSTATE: u32 = 3345205692;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDPARAM: u32 = 3398891788;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD: u32 = 3512663715;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: u32 = 3542516987;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE: u32 = 3617021779;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM: u32 = 3634546013;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_MSG_LOWSTATE: u32 = 3714408117;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED: u32 = 3741478445;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_MSG_SUBTITLE: u32 = 3785134926;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_SRV_RPCSERVICE_RESPONSE: u32 = 3951959874;
    pub const WIRE_TYPE_BOOSTER_INTERFACE_MSG_RAWBYTESMSG: u32 = 4207518768;
};

pub const official_constants = struct {
    pub const CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_DOUBLE_CLICK: i32 = 1;
    pub const CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_END: i32 = 1;
    pub const CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_HOLD: i32 = 0;
    pub const CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_START: i32 = 1;
    pub const CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_PRESS_DOWN: i32 = 0;
    pub const CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_PRESS_UP: i32 = 1;
    pub const CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_SINGLE_CLICK: i32 = 0;
    pub const CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_TRIPLE_CLICK: i32 = 0;
    pub const CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_HAS_FALLEN: i32 = 2;
    pub const CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_FALLING: i32 = 1;
    pub const CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_GETTING_UP: i32 = 3;
    pub const CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_READY: i32 = 0;
    pub const CONST_BOOSTER_INTERFACE_MSG_LOWCMD_CMD_TYPE_PARALLEL: i32 = 0;
    pub const CONST_BOOSTER_INTERFACE_MSG_LOWCMD_CMD_TYPE_SERIAL: i32 = 1;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32: i32 = 7;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64: i32 = 8;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16: i32 = 3;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32: i32 = 5;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8: i32 = 1;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16: i32 = 4;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32: i32 = 6;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8: i32 = 2;
};

const official_record_chunks = [_][]const u8{
    ",booster_interface/msg/BoosterApiReqMsg,booster_interface/msg/BoosterApiRespMsg,booster_interface/msg/ButtonEventMsg,booster_interface/msg/FallDownState,booster_interface/msg/HandActionStatus,booster_interface/msg/HandCommand,booster_interface/msg/HandDdsMsg,booster_interface/msg/HandParam,booster_interface/msg/ImuState,booster_interface/msg/LowCmd,booster_interface/msg/LowState,booster_interface/msg/MotorCmd,booster_interface/msg/MotorState,booster_interface/msg/Odometer,booster_interface/msg/ProneBodyControlStatus,booster_interface/msg/RawBytesMsg,booster_interface/msg/RemoteControllerState,booster_interface/msg/RobotReplayTrajID,booster_interface/msg/RobotStatesMsg,booster_interface/msg/Subtitle,booster_interface/srv/AgentService_Request,booster_interface/srv/AgentService_Response,booster_interface/srv/RpcService_Request,booster_interface/srv/RpcService_Response,builtin_interfaces/msg/Time,geometry_msgs/msg/Point,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistWithCovariance,geometry_msgs/msg/Vector3,nav_msgs/msg/Odometry,sensor_msgs/msg/CameraInfo,sensor_msgs/msg/Image,sensor_msgs/msg/Imu,sensor_msgs/msg/JointState,sensor_msgs/msg/PointCloud2,sensor_msgs/msg/PointField,sensor_msgs/msg/RegionOfInterest,std_msgs/msg/Header,tf2_msgs/msg/TFMessage,",
};
const route_chunks = [_][]const u8{
    ",/ai_subtitle,/battery_state,/booster/audio/bluetooth_events,/booster/audio/errors,/booster/audio/events,/booster/audio/progress,/CameraApiTopic,/HandEyeCalibApiTopic,/HandEyeCalibApiTopic,/HandEyeCalibApiTopic,/LightControlApiTopic,/HandEyeCalibApiTopic,/HandEyeCalibApiTopic,/booster_rpc_service,/booster_rpc_service,/booster_rpc_service,",
};
const feedback_route_chunks = [_][]const u8{
    ",/ai_subtitle,/battery_state,/booster/audio/bluetooth_events,/booster/audio/errors,/booster/audio/events,/booster/audio/progress,",
};
const command_route_chunks = [_][]const u8{
    ",/CameraApiTopic,/HandEyeCalibApiTopic,/LightControlApiTopic,/booster_rpc_service,",
};

fn chunkContains(chunks: []const []const u8, name: []const u8) bool {
    if (name.len == 0 or std.mem.indexOfScalar(u8, name, ',') != null) return false;
    for (chunks) |ch| {
        if (ch.len < name.len + 2) continue;
        const limit = ch.len - name.len - 1;
        var pos: usize = 0;
        while (pos < limit) {
            const rel = std.mem.indexOfScalar(u8, ch[pos..limit], ',') orelse break;
            const idx = pos + rel;
            if (std.mem.eql(u8, ch[idx + 1 .. idx + 1 + name.len], name) and ch[idx + 1 + name.len] == ',') return true;
            pos = idx + 1;
        }
    }
    return false;
}

pub fn hasOfficialRecord(name: []const u8) bool { return chunkContains(&official_record_chunks, name); }
pub fn hasRoute(endpoint: []const u8) bool { return chunkContains(&route_chunks, endpoint); }
pub fn routeRole(endpoint: []const u8) ?[]const u8 {
    if (chunkContains(&feedback_route_chunks, endpoint)) return "feedback";
    if (chunkContains(&command_route_chunks, endpoint)) return "command";
    return null;
}
pub fn agpPageCount(total_len: u64, page_cap: u32) u64 {
    if (total_len == 0 or page_cap == 0) return 0;
    const cap: u64 = @intCast(page_cap);
    return (total_len - 1) / cap + 1;
}

pub fn rtOpName(type_id: u32) ?[]const u8 {
    _ = type_id; return null;
}

pub const AgpPage = struct {
    pub const header_len: usize = 24;
    flags: u32,
    total_len: u64,
    page_offset: u32,
    page_len: u32,
    payload: []const u8,

    pub fn encode(flags: u32, total_len: u64, page_offset: u32, payload: []const u8, out: []u8) ?usize {
        if (@as(u64, payload.len) > 0xffffffff) return null;
        if (@as(u64, page_offset) + @as(u64, payload.len) > total_len) return null;
        if (@as(u64, out.len) < 24 + @as(u64, payload.len)) return null;
        const need: usize = 24 + payload.len;
        out[0] = 0x41; out[1] = 0x47; out[2] = 0x50; out[3] = 0x01;
        std.mem.writeInt(u32, out[4..8], flags, .little);
        std.mem.writeInt(u64, out[8..16], total_len, .little);
        std.mem.writeInt(u32, out[16..20], page_offset, .little);
        std.mem.writeInt(u32, out[20..24], @intCast(payload.len), .little);
        if (payload.len > 0) @memcpy(out[24..need], payload);
        return need;
    }

    pub fn decode(frame: []const u8) ?AgpPage {
        if (frame.len < 24 or frame[0] != 0x41 or frame[1] != 0x47 or frame[2] != 0x50 or frame[3] != 0x01) return null;
        const flags = std.mem.readInt(u32, frame[4..8], .little);
        const total_len = std.mem.readInt(u64, frame[8..16], .little);
        const off = std.mem.readInt(u32, frame[16..20], .little);
        const plen = std.mem.readInt(u32, frame[20..24], .little);
        if (24 + @as(u64, plen) != @as(u64, frame.len)) return null;
        if (@as(u64, off) + @as(u64, plen) > total_len) return null;
        return .{ .flags = flags, .total_len = total_len, .page_offset = off, .page_len = plen, .payload = frame[24..] };
    }
};

pub const ext = struct {
    pub extern "uwvm_ros_v2.platform_extension.booster.v1" fn version() u32;
    pub extern "uwvm_ros_v2.platform_extension.booster.v1" fn profile() u32;
    pub extern "uwvm_ros_v2.platform_extension.booster.v1" fn @"wire.decode"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.booster.v1" fn @"wire.encode"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub const decode = @"wire.decode";
    pub const encode = @"wire.encode";
    pub extern "uwvm_ros_v2.platform_extension.booster.v1" fn @"feedback.submit"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.booster.v1" fn @"feedback.take"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.booster.v1" fn @"command.submit"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.booster.v1" fn @"command.result"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub const feedbackSubmit = @"feedback.submit";
    pub const feedbackTake = @"feedback.take";
    pub const commandSubmit = @"command.submit";
    pub const commandResult = @"command.result";
};

const Field = struct { w: u8, r: i16, k: u8 };
const layout = [_]Field{ .{ .w = 4, .r = 3, .k = 0 }, .{ .w = 4, .r = 3, .k = 0 }, .{ .w = 4, .r = 3, .k = 0 } };
pub const sample_frame = [_]u8{ 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x80, 0x3e, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xc0, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x1c, 0x41, 0x00, 0x00, 0x00, 0x00 };

fn word(b: []const u8, w: usize, big_e: bool) u64 {
    const end: std.builtin.Endian = if (big_e) .big else .little;
    return switch (w) {
        1 => b[0],
        2 => std.mem.readInt(u16, b[0..2], end),
        4 => std.mem.readInt(u32, b[0..4], end),
        8 => std.mem.readInt(u64, b[0..8], end),
        else => blk: {
            var res: u64 = 0;
            var i: usize = 0;
            while (i < w) : (i += 1) {
                const byte = b[if (big_e) w - 1 - i else i];
                res |= (@as(u64, byte) << @intCast(8 * i));
            }
            break :blk res;
        },
    };
}

fn obsValidUtf8(s: []const u8, forbid_nul: bool) bool {
    var i: usize = 0;
    while (i + 8 <= s.len) {
        const w = @as(*align(1) const u64, @ptrCast(s[i..][0..8])).*; 
        if ((w & 0x8080808080808080) != 0) break;
        if (forbid_nul and ((~(w +% 0x7f7f7f7f7f7f7f7f) & 0x8080808080808080) != 0)) return false;
        i += 8;
    }
    while (i < s.len) {
        const b = s[i];
        if (b < 0x80) {
            if (forbid_nul and b == 0) return false;
            i += 1;
        } else if (b >= 0xc2 and b <= 0xdf) {
            if (i + 2 > s.len or (s[i + 1] & 0xc0) != 0x80) return false;
            i += 2;
        } else if (b >= 0xe0 and b <= 0xef) {
            if (i + 3 > s.len) return false;
            const b1 = s[i + 1];
            if ((b1 & 0xc0) != 0x80 or (s[i + 2] & 0xc0) != 0x80) return false;
            if ((b == 0xe0 and b1 < 0xa0) or (b == 0xed and b1 >= 0xa0)) return false;
            i += 3;
        } else if (b >= 0xf0 and b <= 0xf4) {
            if (i + 4 > s.len) return false;
            const b1 = s[i + 1];
            if ((b1 & 0xc0) != 0x80 or (s[i + 2] & 0xc0) != 0x80 or (s[i + 3] & 0xc0) != 0x80) return false;
            if ((b == 0xf0 and b1 < 0x90) or (b == 0xf4 and b1 > 0x8f)) return false;
            i += 4;
        } else return false;
    }
    return true;
}

fn projectBatch(data: []const u8, fmt: u8, reqs: []const [2]usize, results: []u64, positions: ?[]usize) bool {
    if (results.len < reqs.len) return false;
    const cdr = (fmt == 1) or (fmt == 3 and data.len != 32);
    var big_e = (fmt == 2);
    var prefix: usize = 0;
    var tail: usize = 0;
    if (cdr) {
        if (data.len < 4 or data[0] != 0 or data[1] > 1 or data[2] != 0 or data[3] > 3) return false;
        big_e = (data[1] == 0);
        prefix = 4;
        tail = data[3];
    } else if (fmt == 2) {
        if (data.len < 8 or word(data[0..8], 8, true) != 0x4abec52f17edd11f) return false;
        prefix = 8;
    }
    const body = data[prefix..];
    var off: usize = 0;
    var saved: usize = 0;
    var found_total: usize = 0;
    for (layout, 0..) |f, j| {
        if (f.w != 0 and f.w != 1 and f.w != 2 and f.w != 4 and f.w != 8) return false;
        var count: usize = 0;
        if (f.r > 0) { count = @intCast(f.r); }
        else if (f.r == 0) {
            const pad = if (cdr) (0 -% off) & 3 else 0;
            if (pad > body.len - off) return false;
            off += pad;
            if (4 > body.len - off) return false;
            const cu = word(body[off..off+4], 4, big_e);
            if (cu > 0x7fffffff) return false;
            count = @intCast(cu);
            off += 4;
        } else if (f.r == -1) { count = saved; }
        else {
            if (f.w == 0 or f.r == -32768) return false;
            const stride: usize = @as(usize, @intCast(-1 - @as(i32, f.r))) * f.w;
            if (stride == 0 or (body.len - off) % stride != 0) return false;
            count = (body.len - off) / f.w;
        }
        if (f.w == 0) {
            var s: usize = 0;
            while (s < count) : (s += 1) {
                const pad = if (cdr) (0 -% off) & 3 else 0;
                if (pad > body.len - off) return false;
                off += pad;
                if (4 > body.len - off) return false;
                const slen_u = word(body[off..off+4], 4, big_e);
                off += 4;
                if (slen_u > body.len - off) return false;
                const slen: usize = @intCast(slen_u);
                if (cdr) {
                    if (slen == 0 or body[off + slen - 1] != 0) return false;
                    if (!obsValidUtf8(body[off .. off + slen - 1], true)) return false;
                } else if (!obsValidUtf8(body[off .. off + slen], false)) return false;
                off += slen;
            }
            continue;
        }
        if (count == 0) continue;
        const pad = if (cdr) (0 -% off) & (f.w - 1) else 0;
        if (pad > body.len - off) return false;
        off += pad;
        if (count > (body.len - off) / f.w) return false;
        const elems = body[off .. off + count * f.w];
        off += count * f.w;
        if (f.k == 2) {
            if (f.w != 4) return false;
            const c = word(elems[0..4], 4, big_e);
            if (c > 0x7fffffff) return false;
            saved = @intCast(c);
        } else if (f.k == 1) {
            for (elems) |eb| { if (eb > 1) return false; }
        }
        for (reqs, 0..) |req, q| {
            if (req[0] == j and req[1] < count) {
                results[q] = word(elems[req[1] * f.w .. req[1] * f.w + f.w], f.w, big_e);
                if (positions) |pos| pos[q] = prefix + off - elems.len + req[1] * f.w;
                found_total += 1;
            }
        }
    }
    const left = body.len - off;
    const exp_tail = (0 -% off) & 3;
    if (found_total != reqs.len or left != tail or (tail != 0 and tail != exp_tail)) return false;
    return true;
}

fn project(data: []const u8, fmt: u8, wanted: usize, index: usize) ?u64 {
    var res = [_]u64{0};
    const reqs = [_][2]usize{.{ wanted, index }};
    if (!projectBatch(data, fmt, &reqs, &res, null)) return null;
    return res[0];
}

pub const ObservationRecord = struct {
    wire: [43]u8 = @splat(0),
    positions: [3]usize = @splat(0),
    wire_len: usize = 0,
    rpy: f32,
    gyro: f32,
    acc: f32,

    pub fn sample() ObservationRecord {
        return .{
            .rpy = 0.25,
            .gyro = -1.5,
            .acc = 9.75,
        };
    }

    pub fn decode(data: []const u8) ?ObservationRecord {
        const reqs = [_][2]usize{ .{ 0, 1 }, .{ 1, 1 }, .{ 2, 1 } };
        var bits: [3]u64 = undefined;
        var positions: [3]usize = undefined;
        var wire: [43]u8 = @splat(0);
        if (data.len > wire.len) return null;
        @memcpy(wire[0..data.len], data);
        if (!projectBatch(data, 1, &reqs, &bits, &positions)) return null;
        return .{
            .wire = wire, .positions = positions, .wire_len = data.len,
            .rpy = @as(f32, @bitCast(@as(u32, @truncate(bits[0])))),
            .gyro = @as(f32, @bitCast(@as(u32, @truncate(bits[1])))),
            .acc = @as(f32, @bitCast(@as(u32, @truncate(bits[2])))),
        };
    }

    pub fn encode(self: ObservationRecord, out: []u8) ?usize {
        if (self.wire_len > self.wire.len) return null;
        const frame: []const u8 = if (self.wire_len == 0) &sample_frame else self.wire[0..self.wire_len];
        if (out.len < frame.len) return null;
        @memcpy(out[0..frame.len], frame);
        const at0: usize = if (self.wire_len == 0) 8 else self.positions[0];
        if (at0 > frame.len or 4 > frame.len - at0) return null;
        std.mem.writeInt(u32, out[at0..][0..4], @bitCast(self.rpy), .little);
        if (frame[1] == 0) std.mem.reverse(u8, out[at0..][0..4]);
        const at1: usize = if (self.wire_len == 0) 20 else self.positions[1];
        if (at1 > frame.len or 4 > frame.len - at1) return null;
        std.mem.writeInt(u32, out[at1..][0..4], @bitCast(self.gyro), .little);
        if (frame[1] == 0) std.mem.reverse(u8, out[at1..][0..4]);
        const at2: usize = if (self.wire_len == 0) 32 else self.positions[2];
        if (at2 > frame.len or 4 > frame.len - at2) return null;
        std.mem.writeInt(u32, out[at2..][0..4], @bitCast(self.acc), .little);
        if (frame[1] == 0) std.mem.reverse(u8, out[at2..][0..4]);
        return frame.len;
    }
};

const std = @import("std");

pub const DriverEnvelope = struct {
    pub fn encodeCommand(sequence: u64, payload: []const u8, out: []u8) ?usize {
        if (out.len < 8 or payload.len > out.len - 8) return null;
        std.mem.writeInt(u64, out[0..8], sequence, .little);
        if (payload.len > 0) @memcpy(out[8 .. 8 + payload.len], payload);
        return 8 + payload.len;
    }

    pub fn decodeFeedback(frame: []const u8) ?struct { seq: u64, payload: []const u8 } {
        if (frame.len < 8) return null;
        const seq = std.mem.readInt(u64, frame[0..8], .little);
        return .{ .seq = seq, .payload = frame[8..] };
    }
};

pub const IoResult = struct {
    status: u32,
    written: usize,
};

pub const RobotClient = struct {
    memory_index: u32 = 0,
    capability: u64 = 0,

    pub fn init(memory_index: u32, capability: u64) RobotClient {
        return .{ .memory_index = memory_index, .capability = capability };
    }

    pub fn version(_: RobotClient) u32 {
        return ext.version();
    }

    pub fn profile(_: RobotClient) u32 {
        return ext.profile();
    }

    pub fn encodeWire(self: RobotClient, type_id: u32, big_endian: bool, src: []const u8, dst: []u8) !usize {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (src.len == 0) &dummy[0] else &src[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        const sel: u64 = @as(u64, type_id) | (if (big_endian) big_endian_cdr_flag else 0);
        if (self.memory_index != 0) return error.HostError;
        const st = ext.encode(sel, self.memory_index, sp, src.len, dp, dst.len, @intFromPtr(&written));
        if (st != 0) return error.HostError;
        return @intCast(written);
    }

    pub fn decodeWire(self: RobotClient, type_id: u32, rmw_buffer: bool, src: []const u8, dst: []u8) !usize {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (src.len == 0) &dummy[0] else &src[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        const sel: u64 = @as(u64, type_id) | (if (rmw_buffer) rmw_buffer_flag else 0);
        if (self.memory_index != 0) return error.HostError;
        const st = ext.decode(sel, self.memory_index, sp, src.len, dp, dst.len, @intFromPtr(&written));
        if (st != 0) return error.HostError;
        return @intCast(written);
    }

    pub fn feedbackSubmitIo(self: RobotClient, req: []const u8, dst: []u8) IoResult {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        if (self.memory_index != 0) return .{ .status = 22, .written = 0 };
        const st = ext.feedbackSubmit(self.capability, self.memory_index, sp, req.len, dp, dst.len, @intFromPtr(&written));
        return .{ .status = st, .written = @intCast(written) };
    }

    pub fn feedbackSubmit(self: RobotClient, req: []const u8, dst: []u8) !usize {
        const r = self.feedbackSubmitIo(req, dst);
        if (r.status != 0) return error.HostError;
        return r.written;
    }

    pub fn feedbackTakeIo(self: RobotClient, req: []const u8, dst: []u8) IoResult {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        if (self.memory_index != 0) return .{ .status = 22, .written = 0 };
        const st = ext.feedbackTake(self.capability, self.memory_index, sp, req.len, dp, dst.len, @intFromPtr(&written));
        return .{ .status = st, .written = @intCast(written) };
    }

    pub fn feedbackTake(self: RobotClient, req: []const u8, dst: []u8) !usize {
        const r = self.feedbackTakeIo(req, dst);
        if (r.status != 0) return error.HostError;
        return r.written;
    }

    pub fn commandSubmitIo(self: RobotClient, req: []const u8, dst: []u8) IoResult {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        if (self.memory_index != 0) return .{ .status = 22, .written = 0 };
        const st = ext.commandSubmit(self.capability, self.memory_index, sp, req.len, dp, dst.len, @intFromPtr(&written));
        return .{ .status = st, .written = @intCast(written) };
    }

    pub fn commandSubmit(self: RobotClient, req: []const u8, dst: []u8) !usize {
        const r = self.commandSubmitIo(req, dst);
        if (r.status != 0) return error.HostError;
        return r.written;
    }

    pub fn commandResultIo(self: RobotClient, req: []const u8, dst: []u8) IoResult {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        if (self.memory_index != 0) return .{ .status = 22, .written = 0 };
        const st = ext.commandResult(self.capability, self.memory_index, sp, req.len, dp, dst.len, @intFromPtr(&written));
        return .{ .status = st, .written = @intCast(written) };
    }

    pub fn commandResult(self: RobotClient, req: []const u8, dst: []u8) !usize {
        const r = self.commandResultIo(req, dst);
        if (r.status != 0) return error.HostError;
        return r.written;
    }

    pub fn submitCommandSeqIo(self: RobotClient, seq: u64, payload: []const u8, dst: []u8) IoResult {
        var env: [520]u8 = undefined;
        const n = DriverEnvelope.encodeCommand(seq, payload, &env) orelse return .{ .status = 22, .written = 0 };
        return self.commandSubmitIo(env[0..n], dst);
    }

    pub fn submitFeedbackSeqIo(self: RobotClient, seq: u64, payload: []const u8, dst: []u8) IoResult {
        var env: [520]u8 = undefined;
        const n = DriverEnvelope.encodeCommand(seq, payload, &env) orelse return .{ .status = 22, .written = 0 };
        return self.feedbackSubmitIo(env[0..n], dst);
    }

    pub fn submitCommandSeq(self: RobotClient, seq: u64, payload: []const u8, dst: []u8) !usize {
        var env: [520]u8 = undefined;
        const n = DriverEnvelope.encodeCommand(seq, payload, &env) orelse return error.InvalidInput;
        return self.commandSubmit(env[0..n], dst);
    }

    pub fn submitFeedbackSeq(self: RobotClient, seq: u64, payload: []const u8, dst: []u8) !usize {
        var env: [520]u8 = undefined;
        const n = DriverEnvelope.encodeCommand(seq, payload, &env) orelse return error.InvalidInput;
        return self.feedbackSubmit(env[0..n], dst);
    }

    pub fn encodeObservationWire(self: RobotClient, rec: ObservationRecord, type_id: u32, big_endian: bool, dst: []u8) !usize {
        var raw: [43]u8 = undefined;
        const n = rec.encode(&raw) orelse return error.InvalidInput;
        return self.encodeWire(type_id, big_endian, raw[0..n], dst);
    }

    pub fn decodeObservation(_: RobotClient, data: []const u8) ?ObservationRecord {
        return ObservationRecord.decode(data);
    }

    pub fn encodeObservation(_: RobotClient, rec: ObservationRecord, out: []u8) ?usize {
        return rec.encode(out);
    }
};

pub const domain_dof: usize = 23;
pub const domain_control_hz: u32 = 500;
pub const domain_enums = struct {
    pub const BOOSTER_MODE_DAMPING: i32 = 0;
    pub const BOOSTER_MODE_PREPARE: i32 = 1;
    pub const BOOSTER_MODE_WALKING: i32 = 2;
    pub const BOOSTER_MODE_CUSTOM: i32 = 3;
    pub const BOOSTER_HAND_LEFT: i32 = 0;
    pub const BOOSTER_HAND_RIGHT: i32 = 1;
    pub const BOOSTER_LED_READY: i32 = 2;
    pub const BOOSTER_SUBTITLE_EN: i32 = 1;
};

fn readI32Le(b: []const u8, off: usize) i32 {
    const u: u32 = @as(u32, b[off]) | (@as(u32, b[off + 1]) << 8) | (@as(u32, b[off + 2]) << 16) | (@as(u32, b[off + 3]) << 24);
    return @bitCast(u);
}
fn writeI32Le(b: []u8, off: usize, v: i32) void {
    const u: u32 = @bitCast(v);
    b[off] = @truncate(u);
    b[off + 1] = @truncate(u >> 8);
    b[off + 2] = @truncate(u >> 16);
    b[off + 3] = @truncate(u >> 24);
}

pub const BoosterLocoModeCmd = struct {
    pub const magic: i32 = 1464992769;
    pub const wire_bytes: usize = 24;
    loco_mode_code: i32,
    prepare_height_mm: i32,
    gait_enable_bit: i32,
    recover_trigger_bit: i32,
    api_token_id: i32,

    pub fn sample() BoosterLocoModeCmd {
        return .{
            .loco_mode_code = 2,
            .prepare_height_mm = 680,
            .gait_enable_bit = 1,
            .recover_trigger_bit = 0,
            .api_token_id = 2001,
        };
    }
    pub fn invalidSample() BoosterLocoModeCmd {
        return .{
            .loco_mode_code = 77,
            .prepare_height_mm = 680,
            .gait_enable_bit = 1,
            .recover_trigger_bit = 0,
            .api_token_id = 2001,
        };
    }
    pub fn validate(self: BoosterLocoModeCmd) bool {
        if (self.loco_mode_code < 0 or self.loco_mode_code > 5) return false;
        if (self.prepare_height_mm < 200 or self.prepare_height_mm > 900) return false;
        if (self.gait_enable_bit < 0 or self.gait_enable_bit > 1) return false;
        if (self.recover_trigger_bit < 0 or self.recover_trigger_bit > 1) return false;
        if (self.api_token_id < 1000 or self.api_token_id > 9999) return false;
        return true;
    }
    pub fn encode(self: BoosterLocoModeCmd, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.loco_mode_code);
        writeI32Le(out, 8, self.prepare_height_mm);
        writeI32Le(out, 12, self.gait_enable_bit);
        writeI32Le(out, 16, self.recover_trigger_bit);
        writeI32Le(out, 20, self.api_token_id);
        return 24;
    }
    pub fn decode(data: []const u8) ?BoosterLocoModeCmd {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = BoosterLocoModeCmd{
            .loco_mode_code = readI32Le(data, 4),
            .prepare_height_mm = readI32Le(data, 8),
            .gait_enable_bit = readI32Le(data, 12),
            .recover_trigger_bit = readI32Le(data, 16),
            .api_token_id = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const BoosterLowMotorCmd = struct {
    pub const magic: i32 = 1464992770;
    pub const wire_bytes: usize = 24;
    motor_slot_idx: i32,
    pos_q_mrad: i32,
    vel_dq_mrad_s: i32,
    kp_gain_milli: i32,
    kd_gain_milli: i32,

    pub fn sample() BoosterLowMotorCmd {
        return .{
            .motor_slot_idx = 4,
            .pos_q_mrad = 350,
            .vel_dq_mrad_s = 900,
            .kp_gain_milli = 45000,
            .kd_gain_milli = 2500,
        };
    }
    pub fn invalidSample() BoosterLowMotorCmd {
        return .{
            .motor_slot_idx = 48,
            .pos_q_mrad = 350,
            .vel_dq_mrad_s = 900,
            .kp_gain_milli = 45000,
            .kd_gain_milli = 2500,
        };
    }
    pub fn validate(self: BoosterLowMotorCmd) bool {
        if (self.motor_slot_idx < 0 or self.motor_slot_idx > 22) return false;
        if (self.pos_q_mrad < -3142 or self.pos_q_mrad > 3142) return false;
        if (self.vel_dq_mrad_s < -8000 or self.vel_dq_mrad_s > 8000) return false;
        if (self.kp_gain_milli < 0 or self.kp_gain_milli > 500000) return false;
        if (self.kd_gain_milli < 0 or self.kd_gain_milli > 50000) return false;
        return true;
    }
    pub fn encode(self: BoosterLowMotorCmd, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.motor_slot_idx);
        writeI32Le(out, 8, self.pos_q_mrad);
        writeI32Le(out, 12, self.vel_dq_mrad_s);
        writeI32Le(out, 16, self.kp_gain_milli);
        writeI32Le(out, 20, self.kd_gain_milli);
        return 24;
    }
    pub fn decode(data: []const u8) ?BoosterLowMotorCmd {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = BoosterLowMotorCmd{
            .motor_slot_idx = readI32Le(data, 4),
            .pos_q_mrad = readI32Le(data, 8),
            .vel_dq_mrad_s = readI32Le(data, 12),
            .kp_gain_milli = readI32Le(data, 16),
            .kd_gain_milli = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const BoosterHeadHandAuxCmd = struct {
    pub const magic: i32 = 1464992771;
    pub const wire_bytes: usize = 24;
    hand_side_code: i32,
    head_pitch_mrad: i32,
    head_yaw_mrad: i32,
    hand_close_permille: i32,
    led_pattern_code: i32,

    pub fn sample() BoosterHeadHandAuxCmd {
        return .{
            .hand_side_code = 0,
            .head_pitch_mrad = 150,
            .head_yaw_mrad = -100,
            .hand_close_permille = 500,
            .led_pattern_code = 2,
        };
    }
    pub fn invalidSample() BoosterHeadHandAuxCmd {
        return .{
            .hand_side_code = 4,
            .head_pitch_mrad = 150,
            .head_yaw_mrad = -100,
            .hand_close_permille = 500,
            .led_pattern_code = 2,
        };
    }
    pub fn validate(self: BoosterHeadHandAuxCmd) bool {
        if (self.hand_side_code < 0 or self.hand_side_code > 1) return false;
        if (self.head_pitch_mrad < -600 or self.head_pitch_mrad > 600) return false;
        if (self.head_yaw_mrad < -1200 or self.head_yaw_mrad > 1200) return false;
        if (self.hand_close_permille < 0 or self.hand_close_permille > 1000) return false;
        if (self.led_pattern_code < 0 or self.led_pattern_code > 7) return false;
        return true;
    }
    pub fn encode(self: BoosterHeadHandAuxCmd, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.hand_side_code);
        writeI32Le(out, 8, self.head_pitch_mrad);
        writeI32Le(out, 12, self.head_yaw_mrad);
        writeI32Le(out, 16, self.hand_close_permille);
        writeI32Le(out, 20, self.led_pattern_code);
        return 24;
    }
    pub fn decode(data: []const u8) ?BoosterHeadHandAuxCmd {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = BoosterHeadHandAuxCmd{
            .hand_side_code = readI32Le(data, 4),
            .head_pitch_mrad = readI32Le(data, 8),
            .head_yaw_mrad = readI32Le(data, 12),
            .hand_close_permille = readI32Le(data, 16),
            .led_pattern_code = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const BoosterDiagTelemetry = struct {
    pub const magic: i32 = 1464992772;
    pub const wire_bytes: usize = 24;
    loco_mode_code: i32,
    imu_pitch_mrad: i32,
    body_vx_mm_s: i32,
    batt_soc_pct: i32,
    temp_max_mc: i32,

    pub fn sample() BoosterDiagTelemetry {
        return .{
            .loco_mode_code = 2,
            .imu_pitch_mrad = 12,
            .body_vx_mm_s = 800,
            .batt_soc_pct = 89,
            .temp_max_mc = 41200,
        };
    }
    pub fn invalidSample() BoosterDiagTelemetry {
        return .{
            .loco_mode_code = 88,
            .imu_pitch_mrad = 12,
            .body_vx_mm_s = 800,
            .batt_soc_pct = 89,
            .temp_max_mc = 41200,
        };
    }
    pub fn validate(self: BoosterDiagTelemetry) bool {
        if (self.loco_mode_code < 0 or self.loco_mode_code > 5) return false;
        if (self.imu_pitch_mrad < -1570 or self.imu_pitch_mrad > 1570) return false;
        if (self.body_vx_mm_s < -2000 or self.body_vx_mm_s > 2500) return false;
        if (self.batt_soc_pct < 0 or self.batt_soc_pct > 100) return false;
        if (self.temp_max_mc < -10000 or self.temp_max_mc > 95000) return false;
        return true;
    }
    pub fn encode(self: BoosterDiagTelemetry, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.loco_mode_code);
        writeI32Le(out, 8, self.imu_pitch_mrad);
        writeI32Le(out, 12, self.body_vx_mm_s);
        writeI32Le(out, 16, self.batt_soc_pct);
        writeI32Le(out, 20, self.temp_max_mc);
        return 24;
    }
    pub fn decode(data: []const u8) ?BoosterDiagTelemetry {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = BoosterDiagTelemetry{
            .loco_mode_code = readI32Le(data, 4),
            .imu_pitch_mrad = readI32Le(data, 8),
            .body_vx_mm_s = readI32Le(data, 12),
            .batt_soc_pct = readI32Le(data, 16),
            .temp_max_mc = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const BoosterLocoModeClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) BoosterLocoModeClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn changeLocomotionModeIo(self: *BoosterLocoModeClient, cmd: BoosterLocoModeCmd, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeqIo(seq, &wire, dst);
    }
    pub fn changeLocomotionMode(self: *BoosterLocoModeClient, cmd: BoosterLocoModeCmd, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeq(seq, &wire, dst);
    }
};

pub const BoosterLowMotorClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) BoosterLowMotorClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn publishLowLevelMotorCmdIo(self: *BoosterLowMotorClient, cmd: BoosterLowMotorCmd, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeqIo(seq, &wire, dst);
    }
    pub fn publishLowLevelMotorCmd(self: *BoosterLowMotorClient, cmd: BoosterLowMotorCmd, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeq(seq, &wire, dst);
    }
};

pub const BoosterHeadHandAuxClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) BoosterHeadHandAuxClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn rotateHeadAndControlHandIo(self: *BoosterHeadHandAuxClient, cmd: BoosterHeadHandAuxCmd, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeqIo(seq, &wire, dst);
    }
    pub fn rotateHeadAndControlHand(self: *BoosterHeadHandAuxClient, cmd: BoosterHeadHandAuxCmd, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeq(seq, &wire, dst);
    }
};

pub const BoosterDiagTelemetryClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) BoosterDiagTelemetryClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn decodeImuAndMotorDiagIo(self: *BoosterDiagTelemetryClient, cmd: BoosterDiagTelemetry, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitFeedbackSeqIo(seq, &wire, dst);
    }
    pub fn decodeImuAndMotorDiag(self: *BoosterDiagTelemetryClient, cmd: BoosterDiagTelemetry, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitFeedbackSeq(seq, &wire, dst);
    }
};

const native_method_chunks = [_][]const u8{
    ",B1LocoClient::Init,B1LocoClient::ChangeMode,B1LocoClient::Move,B1LocoClient::RotateHead,B1LocoClient::GetMode,B1LocoClient::ControlDexterousHand,B1LocoClient::WaveHand,B1LocoClient::Handshake,B1LocoClient::SwitchHandEndEffectorControlMode,B1LocoClient::SendApiRequest,B1LowClient::Init,B1LowClient::PublishLowCmd,B1LowClient::SubscribeLowState,B1LowClient::SubscribeImu,B1LowClient::SubscribeOdometer,B1AudioClient::SubscribeSubtitle,",
};
const native_group_chunks = [_][]const u8{
    ",booster_interface,booster_robotics_sdk,",
};
pub fn hasNativeMethod(name: []const u8) bool { return chunkContains(&native_method_chunks, name); }
pub fn hasNativeGroup(name: []const u8) bool { return chunkContains(&native_group_chunks, name); }
pub const native_group_count: usize = 2;
pub const mujoco_submit_bytes: usize = 288;
pub const mujoco_result_bytes: usize = 40;
pub const mujoco_status_out_of_range: u64 = 13;
pub const mujoco_model: []const u8 = "scene.xml";
pub const mujoco_joint: []const u8 = "AAHead_yaw";
pub const mujoco_actuator: []const u8 = "AAHead_yaw";
pub const mujoco_actuation: []const u8 = "actuator";
pub const mujoco_nq: usize = 30;
pub const mujoco_nv: usize = 29;
pub const mujoco_nu: usize = 23;
pub const mujoco_direct_steps: u32 = 128;
pub const mujoco_direct_pos_urad: i64 = 255504;

const mujoco_submit_template_288 = [288]u8{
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
};

pub fn mujocoAdmitTargetMrad(angle_mrad: i32) bool {
    return angle_mrad >= -1000 and angle_mrad <= 1000;
}

pub fn mujocoComputePdMilli(target_mrad: i32, qpos_mrad: i32, qvel_mrad_s: i32) i32 {
    const diff: i64 = @as(i64, target_mrad) - @as(i64, qpos_mrad);
    const num: i64 = 2000 * diff - 100 * @as(i64, qvel_mrad_s);
    const q: i64 = @divTrunc(num, 1000);
    if (q > 1000) return 1000;
    if (q < -1000) return -1000;
    return @intCast(q);
}

pub fn mujocoEncodeDriverSubmit(seq: u64, deadline_ns: u64, angle_mrad: i32, out: []u8) ?usize {
    if (out.len < 288 or !mujocoAdmitTargetMrad(angle_mrad)) return null;
    @memcpy(out[0..288], &mujoco_submit_template_288);
    std.mem.writeInt(u64, out[0..8], seq, .little);
    std.mem.writeInt(u64, out[8..16], deadline_ns, .little);
    std.mem.writeInt(u64, out[32..40], seq, .little);
    const abits: u64 = @bitCast(@as(f64, @floatFromInt(angle_mrad)) / 1000.0);
    std.mem.writeInt(u64, out[256..264], abits, .little);
    std.mem.writeInt(u64, out[280..288], deadline_ns, .little);
    return 288;
}

pub const MujocoDriverResult = struct {
    remote_status: u64,
    body_len: u64,
    echoed_seq: u64,
};

pub fn mujocoDecodeDriverResult(frame: []const u8) ?MujocoDriverResult {
    if (frame.len < 24) return null;
    return .{
        .remote_status = std.mem.readInt(u64, frame[0..8], .little),
        .body_len = std.mem.readInt(u64, frame[8..16], .little),
        .echoed_seq = std.mem.readInt(u64, frame[16..24], .little),
    };
}
