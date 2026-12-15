//! Complete unitree Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.

pub const extension_module = "uwvm_ros_v2.platform_extension.unitree.v1";
pub const default_version: u32 = 131072;
pub const default_profile_id: u32 = 3146355910;
pub const has_profile: bool = true;
pub const has_rt: bool = false;
pub const big_endian_cdr_flag: u64 = 1 << 32;
pub const rmw_buffer_flag: u64 = 1 << 33;
pub const wire_type_count: usize = 3;
pub const profile_count: usize = 1;
pub const official_record_count: usize = 43;
pub const official_constant_count: usize = 12;
pub const route_count: usize = 3;
pub const route_sample_count: usize = 3;
pub const feedback_route_count: usize = 1;
pub const command_route_count: usize = 2;
pub const rt_op_count: usize = 0;
pub const native_method_count: usize = 16;

pub const profiles = struct {
    pub const PROFILE_UNITREE_ROS2_2_0_0: u32 = 3146355910;
};

pub const wire_types = struct {
    pub const WIRE_TYPE_UNITREE_GO_BMSSTATE: u32 = 1;
    pub const WIRE_TYPE_UNITREE_GO_IMUSTATE: u32 = 2;
    pub const WIRE_TYPE_UNITREE_GO_AUXFLOAT32: u32 = 3;
};

pub const official_constants = struct {
    pub const CONST_UNITREE_GO_MSG_LOWSTATE_LOW_STATE_CDR_BYTES: i32 = 1054;
    pub const CONST_UNITREE_GO_MSG_BMSSTATE_BMS_STATE_BODY_BYTES: i32 = 44;
    pub const CONST_UNITREE_GO_MSG_MOTORSTATE_MOTOR_COUNT: i32 = 20;
    pub const CONST_UNITREE_HG_MSG_LOWSTATE_HG_LOW_STATE_CDR_BYTES: i32 = 1987;
    pub const CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_DAMP: i32 = 1001;
    pub const CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_BALANCE_STAND: i32 = 1002;
    pub const CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_STAND_UP: i32 = 1004;
    pub const CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_STAND_DOWN: i32 = 1005;
    pub const CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_MOVE: i32 = 1008;
    pub const CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_SIT: i32 = 1009;
    pub const CONST_UNITREE_GO_MSG_LOWSTATE_GO2_MOTOR_COUNT: i32 = 20;
    pub const CONST_UNITREE_GO_MSG_BMSSTATE_BMS_CELL_COUNT: i32 = 8;
};

const official_record_chunks = [_][]const u8{
    ",unitree_api/msg/Request,unitree_api/msg/RequestHeader,unitree_api/msg/RequestIdentity,unitree_api/msg/RequestLease,unitree_api/msg/RequestPolicy,unitree_api/msg/Response,unitree_api/msg/ResponseHeader,unitree_api/msg/ResponseStatus,unitree_go/msg/AudioData,unitree_go/msg/BmsCmd,unitree_go/msg/BmsState,unitree_go/msg/Error,unitree_go/msg/Go2FrontVideoData,unitree_go/msg/HeightMap,unitree_go/msg/IMUState,unitree_go/msg/InterfaceConfig,unitree_go/msg/LidarState,unitree_go/msg/LowCmd,unitree_go/msg/LowState,unitree_go/msg/MotorCmd,unitree_go/msg/MotorCmds,unitree_go/msg/MotorState,unitree_go/msg/MotorStates,unitree_go/msg/PathPoint,unitree_go/msg/Req,unitree_go/msg/Res,unitree_go/msg/SportModeCmd,unitree_go/msg/SportModeState,unitree_go/msg/TimeSpec,unitree_go/msg/UwbState,unitree_go/msg/UwbSwitch,unitree_go/msg/WirelessController,unitree_hg/msg/BmsCmd,unitree_hg/msg/BmsState,unitree_hg/msg/HandCmd,unitree_hg/msg/HandState,unitree_hg/msg/IMUState,unitree_hg/msg/LowCmd,unitree_hg/msg/LowState,unitree_hg/msg/MainBoardState,unitree_hg/msg/MotorCmd,unitree_hg/msg/MotorState,unitree_hg/msg/PressSensorState,",
};
const route_chunks = [_][]const u8{
    ",/unitree/read,/unitree/call,/unitree/publish,",
};
const feedback_route_chunks = [_][]const u8{
    ",/unitree/read,",
};
const command_route_chunks = [_][]const u8{
    ",/unitree/call,/unitree/publish,",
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
    pub extern "uwvm_ros_v2.platform_extension.unitree.v1" fn version() u32;
    pub extern "uwvm_ros_v2.platform_extension.unitree.v1" fn profile() u32;
    pub extern "uwvm_ros_v2.platform_extension.unitree.v1" fn @"wire.decode"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.unitree.v1" fn @"wire.encode"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub const decode = @"wire.decode";
    pub const encode = @"wire.encode";
    pub extern "uwvm_ros_v2.platform_extension.unitree.v1" fn @"feedback.submit"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.unitree.v1" fn @"feedback.take"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.unitree.v1" fn @"command.submit"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.unitree.v1" fn @"command.result"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub const feedbackSubmit = @"feedback.submit";
    pub const feedbackTake = @"feedback.take";
    pub const commandSubmit = @"command.submit";
    pub const commandResult = @"command.result";
};

const Field = struct { w: u8, r: i16, k: u8 };
const layout = [_]Field{ .{ .w = 1, .r = 1, .k = 0 }, .{ .w = 1, .r = 1, .k = 0 }, .{ .w = 1, .r = 1, .k = 0 }, .{ .w = 1, .r = 1, .k = 0 }, .{ .w = 4, .r = 1, .k = 0 }, .{ .w = 2, .r = 1, .k = 0 }, .{ .w = 1, .r = 2, .k = 0 }, .{ .w = 1, .r = 2, .k = 0 }, .{ .w = 2, .r = 15, .k = 0 } };
pub const sample_frame = [_]u8{ 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x55, 0x1e, 0xfb, 0xff, 0xff, 0x2a, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x8c, 0x0f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00 };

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
    wire: [51]u8 = @splat(0),
    positions: [4]usize = @splat(0),
    wire_len: usize = 0,
    soc: u8,
    current: i32,
    cycle: u16,
    cell_vol: u16,

    pub fn sample() ObservationRecord {
        return .{
            .soc = 85,
            .current = -1250,
            .cycle = 42,
            .cell_vol = 3980,
        };
    }

    pub fn decode(data: []const u8) ?ObservationRecord {
        const reqs = [_][2]usize{ .{ 3, 0 }, .{ 4, 0 }, .{ 5, 0 }, .{ 8, 1 } };
        var bits: [4]u64 = undefined;
        var positions: [4]usize = undefined;
        var wire: [51]u8 = @splat(0);
        if (data.len > wire.len) return null;
        @memcpy(wire[0..data.len], data);
        if (!projectBatch(data, 1, &reqs, &bits, &positions)) return null;
        return .{
            .wire = wire, .positions = positions, .wire_len = data.len,
            .soc = @as(u8, @truncate(bits[0])),
            .current = @as(i32, @bitCast(@as(u32, @truncate(bits[1])))),
            .cycle = @as(u16, @truncate(bits[2])),
            .cell_vol = @as(u16, @truncate(bits[3])),
        };
    }

    pub fn encode(self: ObservationRecord, out: []u8) ?usize {
        if (self.wire_len > self.wire.len) return null;
        const frame: []const u8 = if (self.wire_len == 0) &sample_frame else self.wire[0..self.wire_len];
        if (out.len < frame.len) return null;
        @memcpy(out[0..frame.len], frame);
        const at0: usize = if (self.wire_len == 0) 7 else self.positions[0];
        if (at0 > frame.len or 1 > frame.len - at0) return null;
        out[at0] = self.soc;
        const at1: usize = if (self.wire_len == 0) 8 else self.positions[1];
        if (at1 > frame.len or 4 > frame.len - at1) return null;
        std.mem.writeInt(i32, out[at1..][0..4], self.current, .little);
        if (frame[1] == 0) std.mem.reverse(u8, out[at1..][0..4]);
        const at2: usize = if (self.wire_len == 0) 12 else self.positions[2];
        if (at2 > frame.len or 2 > frame.len - at2) return null;
        std.mem.writeInt(u16, out[at2..][0..2], self.cycle, .little);
        if (frame[1] == 0) std.mem.reverse(u8, out[at2..][0..2]);
        const at3: usize = if (self.wire_len == 0) 20 else self.positions[3];
        if (at3 > frame.len or 2 > frame.len - at3) return null;
        std.mem.writeInt(u16, out[at3..][0..2], self.cell_vol, .little);
        if (frame[1] == 0) std.mem.reverse(u8, out[at3..][0..2]);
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
        var raw: [51]u8 = undefined;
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

pub const domain_dof: usize = 20;
pub const domain_control_hz: u32 = 1000;
pub const domain_enums = struct {
    pub const UNITREE_SPORT_DAMP: i32 = 1001;
    pub const UNITREE_SPORT_BALANCE_STAND: i32 = 1002;
    pub const UNITREE_SPORT_STAND_UP: i32 = 1004;
    pub const UNITREE_SPORT_SIT: i32 = 1009;
    pub const UNITREE_SPORT_SPEED_LEVEL: i32 = 1015;
    pub const UNITREE_MOTOR_POS_STOP: i32 = 21460000;
    pub const UNITREE_VUI_GREEN: i32 = 2;
    pub const UNITREE_BMS_ACTIVE: i32 = 1;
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

pub const UnitreeSportModeCmd = struct {
    pub const magic: i32 = 1465000193;
    pub const wire_bytes: usize = 24;
    sport_api_id: i32,
    speed_level: i32,
    vx_mm_s: i32,
    vy_mm_s: i32,
    vyaw_mrad_s: i32,

    pub fn sample() UnitreeSportModeCmd {
        return .{
            .sport_api_id = 1004,
            .speed_level = 1,
            .vx_mm_s = 800,
            .vy_mm_s = 0,
            .vyaw_mrad_s = 500,
        };
    }
    pub fn invalidSample() UnitreeSportModeCmd {
        return .{
            .sport_api_id = 9999,
            .speed_level = 1,
            .vx_mm_s = 800,
            .vy_mm_s = 0,
            .vyaw_mrad_s = 500,
        };
    }
    pub fn validate(self: UnitreeSportModeCmd) bool {
        if (self.sport_api_id < 1001 or self.sport_api_id > 1050) return false;
        if (self.speed_level < -1 or self.speed_level > 1) return false;
        if (self.vx_mm_s < -2500 or self.vx_mm_s > 3500) return false;
        if (self.vy_mm_s < -1500 or self.vy_mm_s > 1500) return false;
        if (self.vyaw_mrad_s < -4000 or self.vyaw_mrad_s > 4000) return false;
        return true;
    }
    pub fn encode(self: UnitreeSportModeCmd, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.sport_api_id);
        writeI32Le(out, 8, self.speed_level);
        writeI32Le(out, 12, self.vx_mm_s);
        writeI32Le(out, 16, self.vy_mm_s);
        writeI32Le(out, 20, self.vyaw_mrad_s);
        return 24;
    }
    pub fn decode(data: []const u8) ?UnitreeSportModeCmd {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = UnitreeSportModeCmd{
            .sport_api_id = readI32Le(data, 4),
            .speed_level = readI32Le(data, 8),
            .vx_mm_s = readI32Le(data, 12),
            .vy_mm_s = readI32Le(data, 16),
            .vyaw_mrad_s = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const UnitreeLowMotorCmd = struct {
    pub const magic: i32 = 1465000194;
    pub const wire_bytes: usize = 24;
    motor_index: i32,
    q_mrad: i32,
    dq_mrad_s: i32,
    tau_mnm: i32,
    kp_milli: i32,

    pub fn sample() UnitreeLowMotorCmd {
        return .{
            .motor_index = 0,
            .q_mrad = 125,
            .dq_mrad_s = 600,
            .tau_mnm = 3200,
            .kp_milli = 20000,
        };
    }
    pub fn invalidSample() UnitreeLowMotorCmd {
        return .{
            .motor_index = 48,
            .q_mrad = 125,
            .dq_mrad_s = 600,
            .tau_mnm = 3200,
            .kp_milli = 20000,
        };
    }
    pub fn validate(self: UnitreeLowMotorCmd) bool {
        if (self.motor_index < 0 or self.motor_index > 19) return false;
        if (self.q_mrad < -3142 or self.q_mrad > 3142) return false;
        if (self.dq_mrad_s < -12000 or self.dq_mrad_s > 12000) return false;
        if (self.tau_mnm < -45000 or self.tau_mnm > 45000) return false;
        if (self.kp_milli < 0 or self.kp_milli > 200000) return false;
        return true;
    }
    pub fn encode(self: UnitreeLowMotorCmd, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.motor_index);
        writeI32Le(out, 8, self.q_mrad);
        writeI32Le(out, 12, self.dq_mrad_s);
        writeI32Le(out, 16, self.tau_mnm);
        writeI32Le(out, 20, self.kp_milli);
        return 24;
    }
    pub fn decode(data: []const u8) ?UnitreeLowMotorCmd {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = UnitreeLowMotorCmd{
            .motor_index = readI32Le(data, 4),
            .q_mrad = readI32Le(data, 8),
            .dq_mrad_s = readI32Le(data, 12),
            .tau_mnm = readI32Le(data, 16),
            .kp_milli = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const UnitreeVuiAvoidCmd = struct {
    pub const magic: i32 = 1465000195;
    pub const wire_bytes: usize = 24;
    vui_volume_lvl: i32,
    led_brightness: i32,
    led_color_code: i32,
    avoid_enable_bit: i32,
    radar_freq_hz: i32,

    pub fn sample() UnitreeVuiAvoidCmd {
        return .{
            .vui_volume_lvl = 6,
            .led_brightness = 8,
            .led_color_code = 2,
            .avoid_enable_bit = 1,
            .radar_freq_hz = 15,
        };
    }
    pub fn invalidSample() UnitreeVuiAvoidCmd {
        return .{
            .vui_volume_lvl = 42,
            .led_brightness = 8,
            .led_color_code = 2,
            .avoid_enable_bit = 1,
            .radar_freq_hz = 15,
        };
    }
    pub fn validate(self: UnitreeVuiAvoidCmd) bool {
        if (self.vui_volume_lvl < 0 or self.vui_volume_lvl > 10) return false;
        if (self.led_brightness < 0 or self.led_brightness > 10) return false;
        if (self.led_color_code < 0 or self.led_color_code > 6) return false;
        if (self.avoid_enable_bit < 0 or self.avoid_enable_bit > 1) return false;
        if (self.radar_freq_hz < 5 or self.radar_freq_hz > 30) return false;
        return true;
    }
    pub fn encode(self: UnitreeVuiAvoidCmd, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.vui_volume_lvl);
        writeI32Le(out, 8, self.led_brightness);
        writeI32Le(out, 12, self.led_color_code);
        writeI32Le(out, 16, self.avoid_enable_bit);
        writeI32Le(out, 20, self.radar_freq_hz);
        return 24;
    }
    pub fn decode(data: []const u8) ?UnitreeVuiAvoidCmd {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = UnitreeVuiAvoidCmd{
            .vui_volume_lvl = readI32Le(data, 4),
            .led_brightness = readI32Le(data, 8),
            .led_color_code = readI32Le(data, 12),
            .avoid_enable_bit = readI32Le(data, 16),
            .radar_freq_hz = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const UnitreeBmsSportTelemetry = struct {
    pub const magic: i32 = 1465000196;
    pub const wire_bytes: usize = 24;
    bms_soc_pct: i32,
    bms_current_ma: i32,
    bms_cycle_cnt: i32,
    cell_temp_c: i32,
    tick_ms: i32,

    pub fn sample() UnitreeBmsSportTelemetry {
        return .{
            .bms_soc_pct = 92,
            .bms_current_ma = -4200,
            .bms_cycle_cnt = 38,
            .cell_temp_c = 29,
            .tick_ms = 41347,
        };
    }
    pub fn invalidSample() UnitreeBmsSportTelemetry {
        return .{
            .bms_soc_pct = 180,
            .bms_current_ma = -4200,
            .bms_cycle_cnt = 38,
            .cell_temp_c = 29,
            .tick_ms = 41347,
        };
    }
    pub fn validate(self: UnitreeBmsSportTelemetry) bool {
        if (self.bms_soc_pct < 0 or self.bms_soc_pct > 100) return false;
        if (self.bms_current_ma < -60000 or self.bms_current_ma > 60000) return false;
        if (self.bms_cycle_cnt < 0 or self.bms_cycle_cnt > 5000) return false;
        if (self.cell_temp_c < -20 or self.cell_temp_c > 80) return false;
        if (self.tick_ms < 0 or self.tick_ms > 10000000) return false;
        return true;
    }
    pub fn encode(self: UnitreeBmsSportTelemetry, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.bms_soc_pct);
        writeI32Le(out, 8, self.bms_current_ma);
        writeI32Le(out, 12, self.bms_cycle_cnt);
        writeI32Le(out, 16, self.cell_temp_c);
        writeI32Le(out, 20, self.tick_ms);
        return 24;
    }
    pub fn decode(data: []const u8) ?UnitreeBmsSportTelemetry {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = UnitreeBmsSportTelemetry{
            .bms_soc_pct = readI32Le(data, 4),
            .bms_current_ma = readI32Le(data, 8),
            .bms_cycle_cnt = readI32Le(data, 12),
            .cell_temp_c = readI32Le(data, 16),
            .tick_ms = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const UnitreeSportClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) UnitreeSportClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn callSportApiCommandIo(self: *UnitreeSportClient, cmd: UnitreeSportModeCmd, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeqIo(seq, &wire, dst);
    }
    pub fn callSportApiCommand(self: *UnitreeSportClient, cmd: UnitreeSportModeCmd, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeq(seq, &wire, dst);
    }
};

pub const UnitreeLowLevelMotorClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) UnitreeLowLevelMotorClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn publishLowCmdMotorIo(self: *UnitreeLowLevelMotorClient, cmd: UnitreeLowMotorCmd, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeqIo(seq, &wire, dst);
    }
    pub fn publishLowCmdMotor(self: *UnitreeLowLevelMotorClient, cmd: UnitreeLowMotorCmd, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeq(seq, &wire, dst);
    }
};

pub const UnitreeVuiObstacleClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) UnitreeVuiObstacleClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn configureVuiAndAvoidanceIo(self: *UnitreeVuiObstacleClient, cmd: UnitreeVuiAvoidCmd, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeqIo(seq, &wire, dst);
    }
    pub fn configureVuiAndAvoidance(self: *UnitreeVuiObstacleClient, cmd: UnitreeVuiAvoidCmd, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeq(seq, &wire, dst);
    }
};

pub const UnitreeBmsTelemetryClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) UnitreeBmsTelemetryClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn decodeBmsAndSportStateIo(self: *UnitreeBmsTelemetryClient, cmd: UnitreeBmsSportTelemetry, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitFeedbackSeqIo(seq, &wire, dst);
    }
    pub fn decodeBmsAndSportState(self: *UnitreeBmsTelemetryClient, cmd: UnitreeBmsSportTelemetry, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitFeedbackSeq(seq, &wire, dst);
    }
};

const native_method_chunks = [_][]const u8{
    ",SportClient::Init,SportClient::Damp,SportClient::BalanceStand,SportClient::StandUp,SportClient::StandDown,SportClient::Move,SportClient::Sit,SportClient::RecoveryStand,SportClient::SpeedLevel,VuiClient::SetBrightness,VuiClient::SetVolume,ObstaclesAvoidClient::SwitchSet,LowClient::PublishLowCmd,LowStateSubscriber::Read,BmsStateSubscriber::Read,ImuStateSubscriber::Read,",
};
const native_group_chunks = [_][]const u8{
    ",unitree_api,unitree_go,unitree_hg,",
};
pub fn hasNativeMethod(name: []const u8) bool { return chunkContains(&native_method_chunks, name); }
pub fn hasNativeGroup(name: []const u8) bool { return chunkContains(&native_group_chunks, name); }
pub const native_group_count: usize = 3;
pub const mujoco_submit_bytes: usize = 288;
pub const mujoco_result_bytes: usize = 40;
pub const mujoco_status_out_of_range: u64 = 13;
pub const mujoco_model: []const u8 = "scene.xml";
pub const mujoco_joint: []const u8 = "FR_hip_joint";
pub const mujoco_actuator: []const u8 = "FR_hip";
pub const mujoco_actuation: []const u8 = "actuator";
pub const mujoco_nq: usize = 19;
pub const mujoco_nv: usize = 18;
pub const mujoco_nu: usize = 12;
pub const mujoco_direct_steps: u32 = 128;
pub const mujoco_direct_pos_urad: i64 = -62561;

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
