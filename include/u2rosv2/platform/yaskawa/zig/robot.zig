//! Complete yaskawa Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.

pub const extension_module = "uwvm_ros_v2.platform_extension.yaskawa.v1";
pub const default_version: u32 = 512;
pub const default_profile_id: u32 = 2733954916;
pub const has_profile: bool = true;
pub const has_rt: bool = false;
pub const big_endian_cdr_flag: u64 = 1 << 32;
pub const rmw_buffer_flag: u64 = 1 << 33;
pub const wire_type_count: usize = 1;
pub const profile_count: usize = 1;
pub const official_record_count: usize = 19;
pub const official_constant_count: usize = 13;
pub const route_count: usize = 3;
pub const route_sample_count: usize = 3;
pub const feedback_route_count: usize = 1;
pub const command_route_count: usize = 2;
pub const rt_op_count: usize = 0;
pub const native_method_count: usize = 16;

pub const profiles = struct {
    pub const PROFILE_MOTOROS2_0_2_0: u32 = 2733954916;
};

pub const wire_types = struct {
    pub const WIRE_TYPE_MOTOROS2_INTERFACES_ERRORINFO: u32 = 1;
};

pub const official_constants = struct {
    pub const CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_READY: i32 = 0;
    pub const CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_UNSPECIFIED: i32 = 1;
    pub const CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_ALARM: i32 = 2;
    pub const CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_HOLD: i32 = 4;
    pub const CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_SUCCESS: i32 = 0;
    pub const CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_BUSY: i32 = 1;
    pub const CONST_MOTOROS2_INTERFACES_MSG_ERRORINFO_ERR_NOT_IN_REMOTE: i32 = 1027;
    pub const CONST_MOTOROS2_INTERFACES_SRV_STARTTRAJMODE_RESULT_OK: i32 = 0;
    pub const CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_ESTOP: i32 = 8;
    pub const CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_SERVO_OFF: i32 = 16;
    pub const CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_INVALID_DATA: i32 = 2;
    pub const CONST_MOTOROS2_INTERFACES_MSG_ERRORINFO_ERR_INVALID_FRAME: i32 = 1028;
    pub const CONST_MOTOROS2_INTERFACES_SRV_STARTTRAJMODE_RESULT_NOT_READY: i32 = 1;
};

const official_record_chunks = [_][]const u8{
    ",motoros2_interfaces/ErrorInfo,motoros2_interfaces/msg/ErrorInfo,motoros2_interfaces/msg/MotionReady,motoros2_interfaces/msg/QueueResultEnum,motoros2_interfaces/srv/StartTrajMode_Request,motoros2_interfaces/srv/StartTrajMode_Response,motoros2_interfaces/srv/StopTrajMode_Request,motoros2_interfaces/srv/StopTrajMode_Response,motoros2_interfaces/srv/ReadSingleIO_Request,motoros2_interfaces/srv/ReadSingleIO_Response,motoros2_interfaces/srv/WriteSingleIO_Request,motoros2_interfaces/srv/WriteSingleIO_Response,motoros2_interfaces/srv/ResetError_Request,motoros2_interfaces/srv/ResetError_Response,motoros2_interfaces/msg/LogItem,motoros2_interfaces/srv/StartPointQueueMode_Request,motoros2_interfaces/srv/StartPointQueueMode_Response,motoros2_interfaces/srv/SelectTool_Request,motoros2_interfaces/srv/SelectTool_Response,",
};
const route_chunks = [_][]const u8{
    ",/yaskawa/read,/yaskawa/publish,/yaskawa/call,",
};
const feedback_route_chunks = [_][]const u8{
    ",/yaskawa/read,",
};
const command_route_chunks = [_][]const u8{
    ",/yaskawa/publish,/yaskawa/call,",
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
    pub extern "uwvm_ros_v2.platform_extension.yaskawa.v1" fn version() u32;
    pub extern "uwvm_ros_v2.platform_extension.yaskawa.v1" fn profile() u32;
    pub extern "uwvm_ros_v2.platform_extension.yaskawa.v1" fn @"wire.decode"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.yaskawa.v1" fn @"wire.encode"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub const decode = @"wire.decode";
    pub const encode = @"wire.encode";
    pub extern "uwvm_ros_v2.platform_extension.yaskawa.v1" fn @"feedback.submit"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.yaskawa.v1" fn @"feedback.take"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.yaskawa.v1" fn @"command.submit"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.yaskawa.v1" fn @"command.result"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub const feedbackSubmit = @"feedback.submit";
    pub const feedbackTake = @"feedback.take";
    pub const commandSubmit = @"command.submit";
    pub const commandResult = @"command.result";
};

const Field = struct { w: u8, r: i16, k: u8 };
const layout = [_]Field{ .{ .w = 4, .r = 1, .k = 0 }, .{ .w = 0, .r = 1, .k = 0 }, .{ .w = 4, .r = 1, .k = 0 }, .{ .w = 4, .r = 1, .k = 0 }, .{ .w = 4, .r = 1, .k = 0 } };
pub const sample_frame = [_]u8{ 0x00, 0x01, 0x00, 0x00, 0x03, 0x04, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00, 0xfe, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xe8, 0x03, 0x00, 0x00 };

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
    wire: [2048]u8 = @splat(0),
    positions: [4]usize = @splat(0),
    wire_len: usize = 0,
    number: u32,
    sub_code: i32,
    datetime_sec: i32,
    datetime_nanosec: u32,

    pub fn sample() ObservationRecord {
        return .{
            .number = 1027,
            .sub_code = -2,
            .datetime_sec = -1,
            .datetime_nanosec = 1000,
        };
    }

    pub fn decode(data: []const u8) ?ObservationRecord {
        const reqs = [_][2]usize{ .{ 0, 0 }, .{ 2, 0 }, .{ 3, 0 }, .{ 4, 0 } };
        var bits: [4]u64 = undefined;
        var positions: [4]usize = undefined;
        var wire: [2048]u8 = @splat(0);
        if (data.len > wire.len) return null;
        @memcpy(wire[0..data.len], data);
        if (!projectBatch(data, 1, &reqs, &bits, &positions)) return null;
        return .{
            .wire = wire, .positions = positions, .wire_len = data.len,
            .number = @as(u32, @truncate(bits[0])),
            .sub_code = @as(i32, @bitCast(@as(u32, @truncate(bits[1])))),
            .datetime_sec = @as(i32, @bitCast(@as(u32, @truncate(bits[2])))),
            .datetime_nanosec = @as(u32, @truncate(bits[3])),
        };
    }

    pub fn encode(self: ObservationRecord, out: []u8) ?usize {
        if (self.wire_len > self.wire.len) return null;
        const frame: []const u8 = if (self.wire_len == 0) &sample_frame else self.wire[0..self.wire_len];
        if (out.len < frame.len) return null;
        @memcpy(out[0..frame.len], frame);
        const at0: usize = if (self.wire_len == 0) 4 else self.positions[0];
        if (at0 > frame.len or 4 > frame.len - at0) return null;
        std.mem.writeInt(u32, out[at0..][0..4], self.number, .little);
        if (frame[1] == 0) std.mem.reverse(u8, out[at0..][0..4]);
        const at1: usize = if (self.wire_len == 0) 20 else self.positions[1];
        if (at1 > frame.len or 4 > frame.len - at1) return null;
        std.mem.writeInt(i32, out[at1..][0..4], self.sub_code, .little);
        if (frame[1] == 0) std.mem.reverse(u8, out[at1..][0..4]);
        const at2: usize = if (self.wire_len == 0) 24 else self.positions[2];
        if (at2 > frame.len or 4 > frame.len - at2) return null;
        std.mem.writeInt(i32, out[at2..][0..4], self.datetime_sec, .little);
        if (frame[1] == 0) std.mem.reverse(u8, out[at2..][0..4]);
        const at3: usize = if (self.wire_len == 0) 28 else self.positions[3];
        if (at3 > frame.len or 4 > frame.len - at3) return null;
        std.mem.writeInt(u32, out[at3..][0..4], self.datetime_nanosec, .little);
        if (frame[1] == 0) std.mem.reverse(u8, out[at3..][0..4]);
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
        var raw: [2048]u8 = undefined;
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

pub const domain_dof: usize = 6;
pub const domain_control_hz: u32 = 250;
pub const domain_enums = struct {
    pub const MOTOROS2_READY_CODE: i32 = 0;
    pub const MOTOROS2_SERVOS_ON: i32 = 1;
    pub const MOTOROS2_TRAJ_ACTIVE: i32 = 1;
    pub const MOTOROS2_TRAJ_ABORT: i32 = 2;
    pub const MOTOROS2_ERR_NOT_READY: i32 = 1027;
    pub const MOTOROS2_IO_INPUT: i32 = 0;
    pub const MOTOROS2_IO_OUTPUT: i32 = 1;
    pub const MOTOROS2_GROUP_R1: i32 = 0;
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

pub const MotoRos2TrajModeCmd = struct {
    pub const magic: i32 = 1465000961;
    pub const wire_bytes: usize = 24;
    traj_mode_op: i32,
    servo_enable_bit: i32,
    motion_group_idx: i32,
    clear_alarm_bit: i32,
    watchdog_ms: i32,

    pub fn sample() MotoRos2TrajModeCmd {
        return .{
            .traj_mode_op = 1,
            .servo_enable_bit = 1,
            .motion_group_idx = 0,
            .clear_alarm_bit = 1,
            .watchdog_ms = 100,
        };
    }
    pub fn invalidSample() MotoRos2TrajModeCmd {
        return .{
            .traj_mode_op = 25,
            .servo_enable_bit = 1,
            .motion_group_idx = 0,
            .clear_alarm_bit = 1,
            .watchdog_ms = 100,
        };
    }
    pub fn validate(self: MotoRos2TrajModeCmd) bool {
        if (self.traj_mode_op < 0 or self.traj_mode_op > 3) return false;
        if (self.servo_enable_bit < 0 or self.servo_enable_bit > 1) return false;
        if (self.motion_group_idx < 0 or self.motion_group_idx > 3) return false;
        if (self.clear_alarm_bit < 0 or self.clear_alarm_bit > 1) return false;
        if (self.watchdog_ms < 10 or self.watchdog_ms > 5000) return false;
        return true;
    }
    pub fn encode(self: MotoRos2TrajModeCmd, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.traj_mode_op);
        writeI32Le(out, 8, self.servo_enable_bit);
        writeI32Le(out, 12, self.motion_group_idx);
        writeI32Le(out, 16, self.clear_alarm_bit);
        writeI32Le(out, 20, self.watchdog_ms);
        return 24;
    }
    pub fn decode(data: []const u8) ?MotoRos2TrajModeCmd {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = MotoRos2TrajModeCmd{
            .traj_mode_op = readI32Le(data, 4),
            .servo_enable_bit = readI32Le(data, 8),
            .motion_group_idx = readI32Le(data, 12),
            .clear_alarm_bit = readI32Le(data, 16),
            .watchdog_ms = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const MotoRos2JointTrajPtCmd = struct {
    pub const magic: i32 = 1465000962;
    pub const wire_bytes: usize = 24;
    group_idx: i32,
    joint_idx: i32,
    pos_mrad: i32,
    vel_mrad_s: i32,
    time_from_start_ms: i32,

    pub fn sample() MotoRos2JointTrajPtCmd {
        return .{
            .group_idx = 0,
            .joint_idx = 2,
            .pos_mrad = 523,
            .vel_mrad_s = 800,
            .time_from_start_ms = 40,
        };
    }
    pub fn invalidSample() MotoRos2JointTrajPtCmd {
        return .{
            .group_idx = 12,
            .joint_idx = 2,
            .pos_mrad = 523,
            .vel_mrad_s = 800,
            .time_from_start_ms = 40,
        };
    }
    pub fn validate(self: MotoRos2JointTrajPtCmd) bool {
        if (self.group_idx < 0 or self.group_idx > 3) return false;
        if (self.joint_idx < 0 or self.joint_idx > 5) return false;
        if (self.pos_mrad < -3142 or self.pos_mrad > 3142) return false;
        if (self.vel_mrad_s < -4000 or self.vel_mrad_s > 4000) return false;
        if (self.time_from_start_ms < 4 or self.time_from_start_ms > 30000) return false;
        return true;
    }
    pub fn encode(self: MotoRos2JointTrajPtCmd, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.group_idx);
        writeI32Le(out, 8, self.joint_idx);
        writeI32Le(out, 12, self.pos_mrad);
        writeI32Le(out, 16, self.vel_mrad_s);
        writeI32Le(out, 20, self.time_from_start_ms);
        return 24;
    }
    pub fn decode(data: []const u8) ?MotoRos2JointTrajPtCmd {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = MotoRos2JointTrajPtCmd{
            .group_idx = readI32Le(data, 4),
            .joint_idx = readI32Le(data, 8),
            .pos_mrad = readI32Le(data, 12),
            .vel_mrad_s = readI32Le(data, 16),
            .time_from_start_ms = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const MotoRos2SingleIoCmd = struct {
    pub const magic: i32 = 1465000963;
    pub const wire_bytes: usize = 24;
    io_write_bit: i32,
    io_address: i32,
    io_byte_val: i32,
    group_io_width: i32,
    register_val: i32,

    pub fn sample() MotoRos2SingleIoCmd {
        return .{
            .io_write_bit = 1,
            .io_address = 1001,
            .io_byte_val = 1,
            .group_io_width = 8,
            .register_val = 42,
        };
    }
    pub fn invalidSample() MotoRos2SingleIoCmd {
        return .{
            .io_write_bit = 7,
            .io_address = 1001,
            .io_byte_val = 1,
            .group_io_width = 8,
            .register_val = 42,
        };
    }
    pub fn validate(self: MotoRos2SingleIoCmd) bool {
        if (self.io_write_bit < 0 or self.io_write_bit > 1) return false;
        if (self.io_address < 1 or self.io_address > 4096) return false;
        if (self.io_byte_val < 0 or self.io_byte_val > 255) return false;
        if (self.group_io_width < 1 or self.group_io_width > 16) return false;
        if (self.register_val < 0 or self.register_val > 65535) return false;
        return true;
    }
    pub fn encode(self: MotoRos2SingleIoCmd, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.io_write_bit);
        writeI32Le(out, 8, self.io_address);
        writeI32Le(out, 12, self.io_byte_val);
        writeI32Le(out, 16, self.group_io_width);
        writeI32Le(out, 20, self.register_val);
        return 24;
    }
    pub fn decode(data: []const u8) ?MotoRos2SingleIoCmd {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = MotoRos2SingleIoCmd{
            .io_write_bit = readI32Le(data, 4),
            .io_address = readI32Le(data, 8),
            .io_byte_val = readI32Le(data, 12),
            .group_io_width = readI32Le(data, 16),
            .register_val = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const MotoRos2ControllerTelemetry = struct {
    pub const magic: i32 = 1465000964;
    pub const wire_bytes: usize = 24;
    motion_ready_bit: i32,
    error_code: i32,
    servos_on_bit: i32,
    meas_q_mrad: i32,
    teach_pendant_mode: i32,

    pub fn sample() MotoRos2ControllerTelemetry {
        return .{
            .motion_ready_bit = 1,
            .error_code = 1027,
            .servos_on_bit = 1,
            .meas_q_mrad = 522,
            .teach_pendant_mode = 2,
        };
    }
    pub fn invalidSample() MotoRos2ControllerTelemetry {
        return .{
            .motion_ready_bit = 8,
            .error_code = 1027,
            .servos_on_bit = 1,
            .meas_q_mrad = 522,
            .teach_pendant_mode = 2,
        };
    }
    pub fn validate(self: MotoRos2ControllerTelemetry) bool {
        if (self.motion_ready_bit < 0 or self.motion_ready_bit > 1) return false;
        if (self.error_code < 0 or self.error_code > 9999) return false;
        if (self.servos_on_bit < 0 or self.servos_on_bit > 1) return false;
        if (self.meas_q_mrad < -3142 or self.meas_q_mrad > 3142) return false;
        if (self.teach_pendant_mode < 0 or self.teach_pendant_mode > 2) return false;
        return true;
    }
    pub fn encode(self: MotoRos2ControllerTelemetry, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.motion_ready_bit);
        writeI32Le(out, 8, self.error_code);
        writeI32Le(out, 12, self.servos_on_bit);
        writeI32Le(out, 16, self.meas_q_mrad);
        writeI32Le(out, 20, self.teach_pendant_mode);
        return 24;
    }
    pub fn decode(data: []const u8) ?MotoRos2ControllerTelemetry {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = MotoRos2ControllerTelemetry{
            .motion_ready_bit = readI32Le(data, 4),
            .error_code = readI32Le(data, 8),
            .servos_on_bit = readI32Le(data, 12),
            .meas_q_mrad = readI32Le(data, 16),
            .teach_pendant_mode = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const MotoRos2ServoModeClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) MotoRos2ServoModeClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn startTrajectoryModeIo(self: *MotoRos2ServoModeClient, cmd: MotoRos2TrajModeCmd, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeqIo(seq, &wire, dst);
    }
    pub fn startTrajectoryMode(self: *MotoRos2ServoModeClient, cmd: MotoRos2TrajModeCmd, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeq(seq, &wire, dst);
    }
};

pub const MotoRos2TrajQueueClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) MotoRos2TrajQueueClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn sendJointTrajectoryPointIo(self: *MotoRos2TrajQueueClient, cmd: MotoRos2JointTrajPtCmd, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeqIo(seq, &wire, dst);
    }
    pub fn sendJointTrajectoryPoint(self: *MotoRos2TrajQueueClient, cmd: MotoRos2JointTrajPtCmd, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeq(seq, &wire, dst);
    }
};

pub const MotoRos2IoRegisterClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) MotoRos2IoRegisterClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn writeSingleIoAddressIo(self: *MotoRos2IoRegisterClient, cmd: MotoRos2SingleIoCmd, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeqIo(seq, &wire, dst);
    }
    pub fn writeSingleIoAddress(self: *MotoRos2IoRegisterClient, cmd: MotoRos2SingleIoCmd, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeq(seq, &wire, dst);
    }
};

pub const MotoRos2StatusTelemetryClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) MotoRos2StatusTelemetryClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn decodeErrorInfoAndStatusIo(self: *MotoRos2StatusTelemetryClient, cmd: MotoRos2ControllerTelemetry, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitFeedbackSeqIo(seq, &wire, dst);
    }
    pub fn decodeErrorInfoAndStatus(self: *MotoRos2StatusTelemetryClient, cmd: MotoRos2ControllerTelemetry, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitFeedbackSeq(seq, &wire, dst);
    }
};

const native_method_chunks = [_][]const u8{
    ",MotoRos2::Init,MotoRos2::StartTrajMode,MotoRos2::StopTrajMode,MotoRos2::ResetError,MotoRos2::StartPointQueueMode,MotoRos2::QueueTrajPoint,MotoRos2::ReadSingleIO,MotoRos2::WriteSingleIO,MotoRos2::ReadGroupIO,MotoRos2::WriteGroupIO,MotoRos2::ReadMRegister,MotoRos2::WriteMRegister,MotoRos2::GetMotionReady,MotoRos2::GetErrorInfo,MotoRos2::SelectTool,MotoRos2::StopPointQueueMode,",
};
const native_group_chunks = [_][]const u8{
    ",motoros2_interfaces,motoros2_client_interface,",
};
pub fn hasNativeMethod(name: []const u8) bool { return chunkContains(&native_method_chunks, name); }
pub fn hasNativeGroup(name: []const u8) bool { return chunkContains(&native_group_chunks, name); }
pub const native_group_count: usize = 2;
pub const mujoco_submit_bytes: usize = 288;
pub const mujoco_result_bytes: usize = 40;
pub const mujoco_status_out_of_range: u64 = 13;
pub const mujoco_model: []const u8 = "urdf/sia10d.urdf";
pub const mujoco_joint: []const u8 = "joint_s";
pub const mujoco_actuator: []const u8 = "";
pub const mujoco_actuation: []const u8 = "urdf-joint-effort";
pub const mujoco_nq: usize = 7;
pub const mujoco_nv: usize = 7;
pub const mujoco_nu: usize = 0;
pub const mujoco_direct_steps: u32 = 128;
pub const mujoco_direct_pos_urad: i64 = -1;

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
