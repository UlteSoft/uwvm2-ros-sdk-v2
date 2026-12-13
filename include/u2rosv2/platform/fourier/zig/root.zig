//! Bounds-checked observation & wire codecs for simulator_pub_msg.
const Field = struct { w: u8, r: i16, k: u8 };
const layout = [_]Field{ .{ .w = 8, .r = 1, .k = 0 }, .{ .w = 4, .r = 1, .k = 2 }, .{ .w = 8, .r = -1, .k = 0 }, .{ .w = 8, .r = -1, .k = 0 }, .{ .w = 8, .r = 3, .k = 0 }, .{ .w = 8, .r = 3, .k = 0 }, .{ .w = 8, .r = 4, .k = 0 }, .{ .w = 8, .r = 1, .k = 0 }, .{ .w = 8, .r = 1, .k = 0 }, .{ .w = 8, .r = 3, .k = 0 }, .{ .w = 8, .r = 3, .k = 0 } };

pub const ext = struct {
    pub extern "uwvm_ros_v2.platform_extension.fourier.v1" fn version() u32;
    pub extern "uwvm_ros_v2.platform_extension.fourier.v1" fn profile() u32;
};

fn word(b: []const u8, w: usize, big_e: bool) u64 {
    var res: u64 = 0;
    var i: usize = 0;
    while (i < w) : (i += 1) {
        const byte = b[if (big_e) w - 1 - i else i];
        res |= (@as(u64, byte) << @intCast(8 * i));
    }
    return res;
}

fn project(data: []const u8, fmt: u8, wanted: usize, index: usize) ?u64 {
    const cdr = (fmt == 1) or (fmt == 3 and data.len != 32);
    var big_e = (fmt == 2);
    var prefix: usize = 0;
    var tail: usize = 0;
    if (cdr) {
        if (data.len < 4 or data[0] != 0 or data[1] > 1 or data[2] != 0 or data[3] > 3) return null;
        big_e = (data[1] == 0);
        prefix = 4;
        tail = data[3];
    } else if (fmt == 2) {
        if (data.len < 8 or word(data[0..8], 8, true) != 0x4abec52f17edd11f) return null;
        prefix = 8;
    }
    const body = data[prefix..];
    var off: usize = 0;
    var saved: usize = 0;
    var val: u64 = 0;
    var found = false;
    for (layout, 0..) |f, j| {
        var count: usize = 0;
        if (f.r > 0) { count = @intCast(f.r); }
        else if (f.r == 0) {
            const pad = if (cdr) (0 -% off) & 3 else 0;
            if (pad > body.len - off) return null;
            off += pad;
            if (4 > body.len - off) return null;
            count = @intCast(word(body[off..off+4], 4, big_e));
            off += 4;
        } else if (f.r == -1) { count = saved; }
        else {
            const stride: usize = @as(usize, @intCast(-1 - f.r)) * f.w;
            if ((body.len - off) % stride != 0) return null;
            count = (body.len - off) / f.w;
        }
        if (f.w == 0) {
            var s: usize = 0;
            while (s < count) : (s += 1) {
                const pad = if (cdr) (0 -% off) & 3 else 0;
                if (pad > body.len - off) return null;
                off += pad;
                if (4 > body.len - off) return null;
                const slen: usize = @intCast(word(body[off..off+4], 4, big_e));
                off += 4;
                if (slen > body.len - off) return null;
                if (cdr and (slen == 0 or body[off + slen - 1] != 0)) return null;
                off += slen;
            }
            continue;
        }
        if (count == 0) continue;
        const pad = if (cdr) (0 -% off) & (f.w - 1) else 0;
        if (pad > body.len - off) return null;
        off += pad;
        if (count > (body.len - off) / f.w) return null;
        const elems = body[off .. off + count * f.w];
        off += count * f.w;
        if (f.k == 2) {
            saved = @intCast(word(elems[0..4], 4, big_e));
            if (saved > 0x7fffffff) return null;
        } else if (f.k == 1) {
            for (elems) |b| if (b > 1) return null;
        }
        if (j == wanted and index < count) {
            val = word(elems[index * f.w .. (index + 1) * f.w], f.w, big_e);
            found = true;
        }
    }
    const left = body.len - off;
    if (!found or (left != 0 and left != tail) or (tail != 0 and tail != ((0 -% off) & 3))) return null;
    return val;
}

pub const sample_frame = [_]u8{
    0x4a, 0xbe, 0xc5, 0x2f, 0x17, 0xed, 0xd1, 0x1f, 0x00, 0x00, 0x00, 0x01,
    0x00, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0xbf, 0xc0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xe0, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x3f, 0xd0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xe8, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00
};
pub fn encodeSample(dst: []u8) ?usize {
    if (dst.len < sample_frame.len) return null;
    @memcpy(dst[0..sample_frame.len], &sample_frame);
    return sample_frame.len;
}
pub fn read_timestamp(data: []const u8) ?i64 {
    const bits = project(data, 2, 0, 0) orelse return null;
    return @bitCast(bits);
}
pub fn read_q(data: []const u8, index: usize) ?f64 {
    const bits = project(data, 2, 2, index) orelse return null;
    return @bitCast(bits);
}
pub fn read_q_dot(data: []const u8, index: usize) ?f64 {
    const bits = project(data, 2, 3, index) orelse return null;
    return @bitCast(bits);
}
pub fn read_lf_touch(data: []const u8) ?f64 {
    const bits = project(data, 2, 7, 0) orelse return null;
    return @bitCast(bits);
}
pub fn read_rf_touch(data: []const u8) ?f64 {
    const bits = project(data, 2, 8, 0) orelse return null;
    return @bitCast(bits);
}

// --- WROS PLATFORM EXTENSION & CLIENT RE-EXPORT ---
pub const robot = @import("robot.zig");
pub const extension_module = robot.extension_module;
pub const default_version = robot.default_version;
pub const default_profile_id = robot.default_profile_id;
pub const profiles = robot.profiles;
pub const wire_types = robot.wire_types;
pub const official_constants = robot.official_constants;
pub const wire_type_count = robot.wire_type_count;
pub const profile_count = robot.profile_count;
pub const official_record_count = robot.official_record_count;
pub const official_constant_count = robot.official_constant_count;
pub const route_count = robot.route_count;
pub const feedback_route_count = robot.feedback_route_count;
pub const command_route_count = robot.command_route_count;
pub const rt_op_count = robot.rt_op_count;
pub const native_method_count = robot.native_method_count;
pub const native_group_count = robot.native_group_count;
pub const hasOfficialRecord = robot.hasOfficialRecord;
pub const hasNativeMethod = robot.hasNativeMethod;
pub const hasNativeGroup = robot.hasNativeGroup;
pub const mujoco_submit_bytes = robot.mujoco_submit_bytes;
pub const mujoco_result_bytes = robot.mujoco_result_bytes;
pub const mujoco_status_out_of_range = robot.mujoco_status_out_of_range;
pub const mujoco_nq = robot.mujoco_nq;
pub const mujoco_nv = robot.mujoco_nv;
pub const mujoco_nu = robot.mujoco_nu;
pub const mujoco_direct_steps = robot.mujoco_direct_steps;
pub const mujoco_direct_pos_urad = robot.mujoco_direct_pos_urad;
pub const mujocoAdmitTargetMrad = robot.mujocoAdmitTargetMrad;
pub const mujocoComputePdMilli = robot.mujocoComputePdMilli;
pub const mujocoEncodeDriverSubmit = robot.mujocoEncodeDriverSubmit;
pub const MujocoDriverResult = robot.MujocoDriverResult;
pub const mujocoDecodeDriverResult = robot.mujocoDecodeDriverResult;
pub const hasRoute = robot.hasRoute;
pub const routeRole = robot.routeRole;
pub const agpPageCount = robot.agpPageCount;
pub const rtOpName = robot.rtOpName;
pub const AgpPage = robot.AgpPage;
pub const ObservationRecord = robot.ObservationRecord;
pub const DriverEnvelope = robot.DriverEnvelope;
pub const RobotClient = robot.RobotClient;
