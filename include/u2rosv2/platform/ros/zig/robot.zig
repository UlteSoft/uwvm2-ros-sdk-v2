//! Complete ros Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.

pub const extension_module = "uwvm_ros_v2.platform_extension.ros.v1";
pub const default_version: u32 = 131072;
pub const default_profile_id: u32 = 2483816442;
pub const has_profile: bool = true;
pub const has_rt: bool = false;
pub const big_endian_cdr_flag: u64 = 1 << 32;
pub const rmw_buffer_flag: u64 = 1 << 33;
pub const wire_type_count: usize = 1;
pub const profile_count: usize = 2;
pub const official_record_count: usize = 16;
pub const official_constant_count: usize = 13;
pub const route_count: usize = 6;
pub const route_sample_count: usize = 6;
pub const feedback_route_count: usize = 2;
pub const command_route_count: usize = 4;
pub const rt_op_count: usize = 0;
pub const native_method_count: usize = 16;

pub const profiles = struct {
    pub const PROFILE_COMMON_2_0_0: u32 = 2483816442;
    pub const PROFILE_ROS1_1_15_0: u32 = 3097326217;
};

pub const wire_types = struct {
    pub const WIRE_TYPE_GEOMETRY_MSGS_QUATERNION: u32 = 1;
};

pub const official_constants = struct {
    pub const CONST_ROS1_BRIDGE_BRIDGE_ROS1_TO_ROS2: i32 = 1;
    pub const CONST_ROS1_BRIDGE_BRIDGE_ROS2_TO_ROS1: i32 = 2;
    pub const CONST_ROS1_BRIDGE_BRIDGE_BIDIRECTIONAL: i32 = 3;
    pub const CONST_GEOMETRY_MSGS_MSG_QUATERNION_QUATERNION_BYTES: i32 = 32;
    pub const CONST_TF2_ROS_TF_STATIC_TRUE: i32 = 1;
    pub const CONST_TF2_ROS_TF_STATIC_FALSE: i32 = 0;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_CHARGING: i32 = 1;
    pub const CONST_STD_SRVS_SRV_SETBOOL_SUCCESS_TRUE: i32 = 1;
    pub const CONST_GEOMETRY_MSGS_MSG_POSE_POSE_BYTES: i32 = 56;
    pub const CONST_GEOMETRY_MSGS_MSG_TRANSFORM_TRANSFORM_BYTES: i32 = 56;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_DISCHARGING: i32 = 2;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_FULL: i32 = 4;
    pub const CONST_STD_SRVS_SRV_SETBOOL_SUCCESS_FALSE: i32 = 0;
};

const official_record_chunks = [_][]const u8{
    ",geometry_msgs/Quaternion,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Vector3,geometry_msgs/msg/Point,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/WrenchStamped,tf2_msgs/msg/TFMessage,tf2_msgs/srv/FrameGraph_Request,tf2_msgs/srv/FrameGraph_Response,sensor_msgs/msg/JointState,nav_msgs/msg/Odometry,std_msgs/msg/Header,",
};
const route_chunks = [_][]const u8{
    ",/ros/read,/ros/read,/ros/publish,/ros/call,/ros/publish,/ros/call,",
};
const feedback_route_chunks = [_][]const u8{
    ",/ros/read,",
};
const command_route_chunks = [_][]const u8{
    ",/ros/publish,/ros/call,",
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
    pub extern "uwvm_ros_v2.platform_extension.ros.v1" fn version() u32;
    pub extern "uwvm_ros_v2.platform_extension.ros.v1" fn profile() u32;
    pub extern "uwvm_ros_v2.platform_extension.ros.v1" fn @"wire.decode"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.ros.v1" fn @"wire.encode"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub const decode = @"wire.decode";
    pub const encode = @"wire.encode";
    pub extern "uwvm_ros_v2.platform_extension.ros.v1" fn @"feedback.submit"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.ros.v1" fn @"feedback.take"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.ros.v1" fn @"command.submit"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.ros.v1" fn @"command.result"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub const feedbackSubmit = @"feedback.submit";
    pub const feedbackTake = @"feedback.take";
    pub const commandSubmit = @"command.submit";
    pub const commandResult = @"command.result";
};

const Field = struct { w: u8, r: i16, k: u8 };
const layout = [_]Field{ .{ .w = 8, .r = 1, .k = 0 }, .{ .w = 8, .r = 1, .k = 0 }, .{ .w = 8, .r = 1, .k = 0 }, .{ .w = 8, .r = 1, .k = 0 } };
pub const sample_frame = [_]u8{ 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xe0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xe0, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xe0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xe0, 0x3f };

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
    wire: [39]u8 = @splat(0),
    positions: [4]usize = @splat(0),
    wire_len: usize = 0,
    x: f64,
    y: f64,
    z: f64,
    w: f64,

    pub fn sample() ObservationRecord {
        return .{
            .x = 0.5,
            .y = -0.5,
            .z = 0.5,
            .w = 0.5,
        };
    }

    pub fn decode(data: []const u8) ?ObservationRecord {
        const reqs = [_][2]usize{ .{ 0, 0 }, .{ 1, 0 }, .{ 2, 0 }, .{ 3, 0 } };
        var bits: [4]u64 = undefined;
        var positions: [4]usize = undefined;
        var wire: [39]u8 = @splat(0);
        if (data.len > wire.len) return null;
        @memcpy(wire[0..data.len], data);
        if (!projectBatch(data, 3, &reqs, &bits, &positions)) return null;
        return .{
            .wire = wire, .positions = positions, .wire_len = data.len,
            .x = @as(f64, @bitCast(bits[0])),
            .y = @as(f64, @bitCast(bits[1])),
            .z = @as(f64, @bitCast(bits[2])),
            .w = @as(f64, @bitCast(bits[3])),
        };
    }

    pub fn encode(self: ObservationRecord, out: []u8) ?usize {
        if (self.wire_len > self.wire.len) return null;
        const frame: []const u8 = if (self.wire_len == 0) &sample_frame else self.wire[0..self.wire_len];
        if (out.len < frame.len) return null;
        @memcpy(out[0..frame.len], frame);
        const at0: usize = if (self.wire_len == 0) 4 else self.positions[0];
        if (at0 > frame.len or 8 > frame.len - at0) return null;
        std.mem.writeInt(u64, out[at0..][0..8], @bitCast(self.x), .little);
        if (frame.len != 32 and frame[1] == 0) std.mem.reverse(u8, out[at0..][0..8]);
        const at1: usize = if (self.wire_len == 0) 12 else self.positions[1];
        if (at1 > frame.len or 8 > frame.len - at1) return null;
        std.mem.writeInt(u64, out[at1..][0..8], @bitCast(self.y), .little);
        if (frame.len != 32 and frame[1] == 0) std.mem.reverse(u8, out[at1..][0..8]);
        const at2: usize = if (self.wire_len == 0) 20 else self.positions[2];
        if (at2 > frame.len or 8 > frame.len - at2) return null;
        std.mem.writeInt(u64, out[at2..][0..8], @bitCast(self.z), .little);
        if (frame.len != 32 and frame[1] == 0) std.mem.reverse(u8, out[at2..][0..8]);
        const at3: usize = if (self.wire_len == 0) 28 else self.positions[3];
        if (at3 > frame.len or 8 > frame.len - at3) return null;
        std.mem.writeInt(u64, out[at3..][0..8], @bitCast(self.w), .little);
        if (frame.len != 32 and frame[1] == 0) std.mem.reverse(u8, out[at3..][0..8]);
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
        var raw: [39]u8 = undefined;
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

pub const domain_dof: usize = 8;
pub const domain_control_hz: u32 = 200;
pub const domain_enums = struct {
    pub const ROS_BRIDGE_INACTIVE: i32 = 0;
    pub const ROS_BRIDGE_ROS1_TO_ROS2: i32 = 1;
    pub const ROS_BRIDGE_ROS2_TO_ROS1: i32 = 2;
    pub const ROS_BRIDGE_BIDIRECTIONAL: i32 = 3;
    pub const ROS_QOS_RELIABLE: i32 = 1;
    pub const ROS_QOS_BEST_EFFORT: i32 = 2;
    pub const ROS_TF_STATIC: i32 = 1;
    pub const ROS_TF_DYNAMIC: i32 = 0;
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

pub const RosBridgeRouteModeCmd = struct {
    pub const magic: i32 = 1464998657;
    pub const wire_bytes: usize = 24;
    bridge_dir_code: i32,
    qos_reliability: i32,
    latch_durability: i32,
    queue_depth: i32,
    bridge_channel_id: i32,

    pub fn sample() RosBridgeRouteModeCmd {
        return .{
            .bridge_dir_code = 3,
            .qos_reliability = 1,
            .latch_durability = 1,
            .queue_depth = 16,
            .bridge_channel_id = 1,
        };
    }
    pub fn invalidSample() RosBridgeRouteModeCmd {
        return .{
            .bridge_dir_code = 25,
            .qos_reliability = 1,
            .latch_durability = 1,
            .queue_depth = 16,
            .bridge_channel_id = 1,
        };
    }
    pub fn validate(self: RosBridgeRouteModeCmd) bool {
        if (self.bridge_dir_code < 0 or self.bridge_dir_code > 3) return false;
        if (self.qos_reliability < 1 or self.qos_reliability > 2) return false;
        if (self.latch_durability < 0 or self.latch_durability > 2) return false;
        if (self.queue_depth < 1 or self.queue_depth > 1024) return false;
        if (self.bridge_channel_id < 1 or self.bridge_channel_id > 4096) return false;
        return true;
    }
    pub fn encode(self: RosBridgeRouteModeCmd, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.bridge_dir_code);
        writeI32Le(out, 8, self.qos_reliability);
        writeI32Le(out, 12, self.latch_durability);
        writeI32Le(out, 16, self.queue_depth);
        writeI32Le(out, 20, self.bridge_channel_id);
        return 24;
    }
    pub fn decode(data: []const u8) ?RosBridgeRouteModeCmd {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = RosBridgeRouteModeCmd{
            .bridge_dir_code = readI32Le(data, 4),
            .qos_reliability = readI32Le(data, 8),
            .latch_durability = readI32Le(data, 12),
            .queue_depth = readI32Le(data, 16),
            .bridge_channel_id = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const RosTf2TransformFrameCmd = struct {
    pub const magic: i32 = 1464998658;
    pub const wire_bytes: usize = 24;
    tf_static_bit: i32,
    quat_x_milli: i32,
    quat_y_milli: i32,
    quat_z_milli: i32,
    quat_w_milli: i32,

    pub fn sample() RosTf2TransformFrameCmd {
        return .{
            .tf_static_bit = 0,
            .quat_x_milli = 0,
            .quat_y_milli = 0,
            .quat_z_milli = 707,
            .quat_w_milli = 707,
        };
    }
    pub fn invalidSample() RosTf2TransformFrameCmd {
        return .{
            .tf_static_bit = 9,
            .quat_x_milli = 0,
            .quat_y_milli = 0,
            .quat_z_milli = 707,
            .quat_w_milli = 707,
        };
    }
    pub fn validate(self: RosTf2TransformFrameCmd) bool {
        if (self.tf_static_bit < 0 or self.tf_static_bit > 1) return false;
        if (self.quat_x_milli < -1000 or self.quat_x_milli > 1000) return false;
        if (self.quat_y_milli < -1000 or self.quat_y_milli > 1000) return false;
        if (self.quat_z_milli < -1000 or self.quat_z_milli > 1000) return false;
        if (self.quat_w_milli < -1000 or self.quat_w_milli > 1000) return false;
        return true;
    }
    pub fn encode(self: RosTf2TransformFrameCmd, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.tf_static_bit);
        writeI32Le(out, 8, self.quat_x_milli);
        writeI32Le(out, 12, self.quat_y_milli);
        writeI32Le(out, 16, self.quat_z_milli);
        writeI32Le(out, 20, self.quat_w_milli);
        return 24;
    }
    pub fn decode(data: []const u8) ?RosTf2TransformFrameCmd {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = RosTf2TransformFrameCmd{
            .tf_static_bit = readI32Le(data, 4),
            .quat_x_milli = readI32Le(data, 8),
            .quat_y_milli = readI32Le(data, 12),
            .quat_z_milli = readI32Le(data, 16),
            .quat_w_milli = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const RosRelayTopicCmd = struct {
    pub const magic: i32 = 1464998659;
    pub const wire_bytes: usize = 24;
    topic_hash_mod: i32,
    payload_cap_bytes: i32,
    big_endian_bit: i32,
    rmw_wrap_bit: i32,
    throttle_hz: i32,

    pub fn sample() RosRelayTopicCmd {
        return .{
            .topic_hash_mod = 1042,
            .payload_cap_bytes = 512,
            .big_endian_bit = 0,
            .rmw_wrap_bit = 1,
            .throttle_hz = 50,
        };
    }
    pub fn invalidSample() RosRelayTopicCmd {
        return .{
            .topic_hash_mod = -5,
            .payload_cap_bytes = 512,
            .big_endian_bit = 0,
            .rmw_wrap_bit = 1,
            .throttle_hz = 50,
        };
    }
    pub fn validate(self: RosRelayTopicCmd) bool {
        if (self.topic_hash_mod < 1 or self.topic_hash_mod > 999999) return false;
        if (self.payload_cap_bytes < 8 or self.payload_cap_bytes > 65536) return false;
        if (self.big_endian_bit < 0 or self.big_endian_bit > 1) return false;
        if (self.rmw_wrap_bit < 0 or self.rmw_wrap_bit > 1) return false;
        if (self.throttle_hz < 1 or self.throttle_hz > 1000) return false;
        return true;
    }
    pub fn encode(self: RosRelayTopicCmd, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.topic_hash_mod);
        writeI32Le(out, 8, self.payload_cap_bytes);
        writeI32Le(out, 12, self.big_endian_bit);
        writeI32Le(out, 16, self.rmw_wrap_bit);
        writeI32Le(out, 20, self.throttle_hz);
        return 24;
    }
    pub fn decode(data: []const u8) ?RosRelayTopicCmd {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = RosRelayTopicCmd{
            .topic_hash_mod = readI32Le(data, 4),
            .payload_cap_bytes = readI32Le(data, 8),
            .big_endian_bit = readI32Le(data, 12),
            .rmw_wrap_bit = readI32Le(data, 16),
            .throttle_hz = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const RosBridgeTelemetry = struct {
    pub const magic: i32 = 1464998660;
    pub const wire_bytes: usize = 24;
    bridge_dir_code: i32,
    tx_msg_count: i32,
    drop_count: i32,
    transcode_lat_us: i32,
    clock_skew_us: i32,

    pub fn sample() RosBridgeTelemetry {
        return .{
            .bridge_dir_code = 3,
            .tx_msg_count = 1024,
            .drop_count = 0,
            .transcode_lat_us = 18,
            .clock_skew_us = 4,
        };
    }
    pub fn invalidSample() RosBridgeTelemetry {
        return .{
            .bridge_dir_code = 44,
            .tx_msg_count = 1024,
            .drop_count = 0,
            .transcode_lat_us = 18,
            .clock_skew_us = 4,
        };
    }
    pub fn validate(self: RosBridgeTelemetry) bool {
        if (self.bridge_dir_code < 0 or self.bridge_dir_code > 3) return false;
        if (self.tx_msg_count < 0 or self.tx_msg_count > 10000000) return false;
        if (self.drop_count < 0 or self.drop_count > 100000) return false;
        if (self.transcode_lat_us < 1 or self.transcode_lat_us > 50000) return false;
        if (self.clock_skew_us < -100000 or self.clock_skew_us > 100000) return false;
        return true;
    }
    pub fn encode(self: RosBridgeTelemetry, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.bridge_dir_code);
        writeI32Le(out, 8, self.tx_msg_count);
        writeI32Le(out, 12, self.drop_count);
        writeI32Le(out, 16, self.transcode_lat_us);
        writeI32Le(out, 20, self.clock_skew_us);
        return 24;
    }
    pub fn decode(data: []const u8) ?RosBridgeTelemetry {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = RosBridgeTelemetry{
            .bridge_dir_code = readI32Le(data, 4),
            .tx_msg_count = readI32Le(data, 8),
            .drop_count = readI32Le(data, 12),
            .transcode_lat_us = readI32Le(data, 16),
            .clock_skew_us = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const RosBridgeLifecycleClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) RosBridgeLifecycleClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn configureBridgeDirectionIo(self: *RosBridgeLifecycleClient, cmd: RosBridgeRouteModeCmd, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeqIo(seq, &wire, dst);
    }
    pub fn configureBridgeDirection(self: *RosBridgeLifecycleClient, cmd: RosBridgeRouteModeCmd, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeq(seq, &wire, dst);
    }
};

pub const RosTf2TransformClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) RosTf2TransformClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn broadcastTransformQuaternionIo(self: *RosTf2TransformClient, cmd: RosTf2TransformFrameCmd, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeqIo(seq, &wire, dst);
    }
    pub fn broadcastTransformQuaternion(self: *RosTf2TransformClient, cmd: RosTf2TransformFrameCmd, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeq(seq, &wire, dst);
    }
};

pub const RosRelayChannelClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) RosRelayChannelClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn transcodeAndRelayTopicIo(self: *RosRelayChannelClient, cmd: RosRelayTopicCmd, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeqIo(seq, &wire, dst);
    }
    pub fn transcodeAndRelayTopic(self: *RosRelayChannelClient, cmd: RosRelayTopicCmd, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeq(seq, &wire, dst);
    }
};

pub const RosBridgeTelemetryClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) RosBridgeTelemetryClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn decodeBridgeHealthIo(self: *RosBridgeTelemetryClient, cmd: RosBridgeTelemetry, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitFeedbackSeqIo(seq, &wire, dst);
    }
    pub fn decodeBridgeHealth(self: *RosBridgeTelemetryClient, cmd: RosBridgeTelemetry, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitFeedbackSeq(seq, &wire, dst);
    }
};

const native_method_chunks = [_][]const u8{
    ",BridgeFactory::create_bridge,BridgeFactory::convert_ros1_to_ros2,BridgeFactory::convert_ros2_to_ros1,TransformBroadcaster::sendTransform,StaticTransformBroadcaster::sendTransform,BufferCore::lookupTransform,Quaternion::normalize,Quaternion::toMatrix,Header::stampNow,Header::setFrameId,Odometry::getPose,BridgeStats::getDroppedCount,BufferCore::canTransform,TransformBroadcaster::sendTransforms,Quaternion::fromRPY,BridgeFactory::destroy_bridge,",
};
const native_group_chunks = [_][]const u8{
    ",geometry_msgs,tf2_msgs,sensor_msgs,ros1_bridge,",
};
pub fn hasNativeMethod(name: []const u8) bool { return chunkContains(&native_method_chunks, name); }
pub fn hasNativeGroup(name: []const u8) bool { return chunkContains(&native_group_chunks, name); }
pub const native_group_count: usize = 4;
pub const mujoco_submit_bytes: usize = 288;
pub const mujoco_result_bytes: usize = 40;
pub const mujoco_status_out_of_range: u64 = 13;
pub const mujoco_model: []const u8 = "scene.xml";
pub const mujoco_joint: []const u8 = "right_j0";
pub const mujoco_actuator: []const u8 = "a0";
pub const mujoco_actuation: []const u8 = "actuator";
pub const mujoco_nq: usize = 7;
pub const mujoco_nv: usize = 7;
pub const mujoco_nu: usize = 7;
pub const mujoco_direct_steps: u32 = 128;
pub const mujoco_direct_pos_urad: i64 = 4445;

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
