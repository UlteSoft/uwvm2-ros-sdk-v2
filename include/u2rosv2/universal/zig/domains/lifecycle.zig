//! ROSv2 lifecycle imports and safe slice wrappers generated from src/abi/contract.json.

pub const RecordResult = struct { status: u32, written: usize, capability: u64 = 0 };

const raw = struct {
    extern "uwvm_ros_v2" fn @"lifecycle.open"(cap: u64, memory: u32, request: u64, size: u64, output: u64, capacity: u64, length_output: u64) u32;
    extern "uwvm_ros_v2" fn @"lifecycle.respond"(cap: u64, memory: u32, request: u64, size: u64, output: u64, capacity: u64, length_output: u64) u32;
    extern "uwvm_ros_v2" fn @"lifecycle.state"(cap: u64, memory: u32, request: u64, size: u64, output: u64, capacity: u64, length_output: u64) u32;
    extern "uwvm_ros_v2" fn @"lifecycle.submit"(cap: u64, memory: u32, request: u64, size: u64, output: u64, capacity: u64, length_output: u64) u32;
    extern "uwvm_ros_v2" fn @"lifecycle.take"(cap: u64, memory: u32, request: u64, size: u64, output: u64, capacity: u64, length_output: u64) u32;
    extern "uwvm_ros_v2" fn @"lifecycle.transitions"(cap: u64, memory: u32, request: u64, size: u64, output: u64, capacity: u64, length_output: u64) u32;
};

/// lifecycle.open. Open one explicitly permitted client=1/server=2 role in a deployed local-lifecycle
/// alias; no native node or actuator authority. Opening never resets state or history.
/// The caller must belong to the capability's environment. The deployment must expose lifecycle.open
/// and the grant must authorize lifecycle.open. Applicable grant purposes include lifecycle.
/// Keep the request readable, the full reply capacity writable and the eight-byte length slot writable
/// through the call. Preserve WasmMTE tags on all addresses. Request and reply may overlap because the
/// VM copies the request before delivery. The length slot must be disjoint from both ranges after
/// address normalization. An overlap with the slot returns INVALID (22).
/// `cap` — Capability handle for the lifecycle.open action in the caller's environment.
/// `memory` — Index of the caller's linear memory containing all three spans.
/// `request` — Guest address of the encoded request. Wire order is `role` (`u64`).
/// `size` — Exact request length, 8 bytes.
/// `output` — Guest address of the writable result. Wire order is `handle` (`u64`).
/// `capacity` — Byte capacity of the full writable reply range, at most 4194304. The fixed result
/// occupies 8 bytes.
/// `length_output` — Guest address of the writable little-endian u64 byte count. On delivery it records
/// the number of bytes written to the reply.
/// Result. Zero on success, otherwise a scene status. A short reply returns TOO_LARGE (90) with the
/// required capacity or minimum in the length slot. Other limits may return 90 before a useful size is
/// available.
pub const open = raw.@"lifecycle.open";
pub fn openRecord(cap: u64, memory: u32, req: []const u8, dst: []u8) RecordResult {
    if (memory != 0) return .{ .status = 22, .written = 0 };
    var dummy = [_]u8{0};
    var written: u64 = 0;
    const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
    const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
    const st = raw.@"lifecycle.open"(cap, memory, sp, req.len, dp, dst.len, @intFromPtr(&written));
    if (written > ~@as(usize, 0)) return .{ .status = 90, .written = 0 };
    return .{ .status = st, .written = @intCast(written), .capability = 0 };
}

/// lifecycle.respond. Resolve only an exactly delivered matching request/generation using ROS
/// outcome97/98/99. Preserve last exact response receipt; error queues error-processing callback. No
/// native callback execution.
/// The caller must belong to the capability's environment. The deployment must expose lifecycle.respond
/// and the grant must authorize lifecycle.respond. Applicable grant purposes include lifecycle.
/// Keep the request readable, the full reply capacity writable and the eight-byte length slot writable
/// through the call. Preserve WasmMTE tags on all addresses. Request and reply may overlap because the
/// VM copies the request before delivery. The length slot must be disjoint from both ranges after
/// address normalization. An overlap with the slot returns INVALID (22).
/// `cap` — Capability handle for the lifecycle.respond action in the caller's environment.
/// `memory` — Index of the caller's linear memory containing all three spans.
/// `request` — Guest address of the encoded request. Wire order is `handle` (`u64`), `request` (`u64`),
/// `expected_generation` (`u64`), `outcome` (`u64`).
/// `size` — Exact request length, 32 bytes.
/// `output` — Guest address of the writable result. Wire order is `key` (`u64`), `request` (`u64`),
/// `generation` (`u64`), `state` (`u64`), `status` (`u64`).
/// `capacity` — Byte capacity of the full writable reply range, at most 4194304. The fixed result
/// occupies 40 bytes.
/// `length_output` — Guest address of the writable little-endian u64 byte count. On delivery it records
/// the number of bytes written to the reply.
/// Result. Zero on success, otherwise a scene status. A short reply returns TOO_LARGE (90) with the
/// required capacity or minimum in the length slot. Other limits may return 90 before a useful size is
/// available.
pub const respond = raw.@"lifecycle.respond";
pub fn respondRecord(cap: u64, memory: u32, req: []const u8, dst: []u8) RecordResult {
    if (memory != 0) return .{ .status = 22, .written = 0 };
    var dummy = [_]u8{0};
    var written: u64 = 0;
    const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
    const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
    const st = raw.@"lifecycle.respond"(cap, memory, sp, req.len, dp, dst.len, @intFromPtr(&written));
    if (written > ~@as(usize, 0)) return .{ .status = 90, .written = 0 };
    return .{ .status = st, .written = @intCast(written), .capability = 0 };
}

/// lifecycle.state. Observe owned cached logical state and enforce an expired finite deadline on
/// access; no physical or autonomous stop guarantee.
/// The caller must belong to the capability's environment. The deployment must expose lifecycle.state
/// and the grant must authorize lifecycle.state. Applicable grant purposes include lifecycle.
/// Keep the request readable, the full reply capacity writable and the eight-byte length slot writable
/// through the call. Preserve WasmMTE tags on all addresses. Request and reply may overlap because the
/// VM copies the request before delivery. The length slot must be disjoint from both ranges after
/// address normalization. An overlap with the slot returns INVALID (22).
/// `cap` — Capability handle for the lifecycle.state action in the caller's environment.
/// `memory` — Index of the caller's linear memory containing all three spans.
/// `request` — Guest address of the encoded request. Wire order is `handle` (`u64`).
/// `size` — Exact request length, 8 bytes.
/// `output` — Guest address of the writable result. Wire order is `state` (`u64`), `generation`
/// (`u64`), `request` (`u64`), `transition` (`u64`), `deadline` (`u64`), `status` (`u64`), `delivered`
/// (`u64`).
/// `capacity` — Byte capacity of the full writable reply range, at most 4194304. The fixed result
/// occupies 56 bytes.
/// `length_output` — Guest address of the writable little-endian u64 byte count. On delivery it records
/// the number of bytes written to the reply.
/// Result. Zero on success, otherwise a scene status. A short reply returns TOO_LARGE (90) with the
/// required capacity or minimum in the length slot. Other limits may return 90 before a useful size is
/// available.
pub const state = raw.@"lifecycle.state";
pub fn stateRecord(cap: u64, memory: u32, req: []const u8, dst: []u8) RecordResult {
    if (memory != 0) return .{ .status = 22, .written = 0 };
    var dummy = [_]u8{0};
    var written: u64 = 0;
    const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
    const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
    const st = raw.@"lifecycle.state"(cap, memory, sp, req.len, dp, dst.len, @intFromPtr(&written));
    if (written > ~@as(usize, 0)) return .{ .status = 90, .written = 0 };
    return .{ .status = st, .written = @intCast(written), .capability = 0 };
}

/// lifecycle.submit. Exactly ordered successful-submission keys with original receipt replay, finite
/// absolute steady deadline, expected generation and one pending callback. Rejected submissions do not
/// consume key.
/// The caller must belong to the capability's environment. The deployment must expose lifecycle.submit
/// and the grant must authorize lifecycle.submit. Applicable grant purposes include lifecycle.
/// Keep the request readable, the full reply capacity writable and the eight-byte length slot writable
/// through the call. Preserve WasmMTE tags on all addresses. Request and reply may overlap because the
/// VM copies the request before delivery. The length slot must be disjoint from both ranges after
/// address normalization. An overlap with the slot returns INVALID (22).
/// `cap` — Capability handle for the lifecycle.submit action in the caller's environment.
/// `memory` — Index of the caller's linear memory containing all three spans.
/// `request` — Guest address of the encoded request. Wire order is `handle` (`u64`), `key` (`u64`),
/// `transition` (`u64`), `expected_generation` (`u64`), `deadline` (`u64`).
/// `size` — Exact request length, 40 bytes.
/// `output` — Guest address of the writable result. Wire order is `key` (`u64`), `request` (`u64`),
/// `generation` (`u64`), `state` (`u64`), `status` (`u64`).
/// `capacity` — Byte capacity of the full writable reply range, at most 4194304. The fixed result
/// occupies 40 bytes.
/// `length_output` — Guest address of the writable little-endian u64 byte count. On delivery it records
/// the number of bytes written to the reply.
/// Result. Zero on success, otherwise a scene status. A short reply returns TOO_LARGE (90) with the
/// required capacity or minimum in the length slot. Other limits may return 90 before a useful size is
/// available.
pub const submit = raw.@"lifecycle.submit";
pub fn submitRecord(cap: u64, memory: u32, req: []const u8, dst: []u8) RecordResult {
    if (memory != 0) return .{ .status = 22, .written = 0 };
    var dummy = [_]u8{0};
    var written: u64 = 0;
    const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
    const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
    const st = raw.@"lifecycle.submit"(cap, memory, sp, req.len, dp, dst.len, @intFromPtr(&written));
    if (written > ~@as(usize, 0)) return .{ .status = 90, .written = 0 };
    return .{ .status = st, .written = @intCast(written), .capability = 0 };
}

/// lifecycle.take. Reserve one callback, release provider lock before checked delivery, then revalidate
/// owner/request/generation/deadline before marking delivered. Failed delivery is not consumed.
/// The caller must belong to the capability's environment. The deployment must expose lifecycle.take
/// and the grant must authorize lifecycle.take. Applicable grant purposes include lifecycle.
/// Keep the request readable, the full reply capacity writable and the eight-byte length slot writable
/// through the call. Preserve WasmMTE tags on all addresses. Request and reply may overlap because the
/// VM copies the request before delivery. The length slot must be disjoint from both ranges after
/// address normalization. An overlap with the slot returns INVALID (22).
/// `cap` — Capability handle for the lifecycle.take action in the caller's environment.
/// `memory` — Index of the caller's linear memory containing all three spans.
/// `request` — Guest address of the encoded request. Wire order is `handle` (`u64`).
/// `size` — Exact request length, 8 bytes.
/// `output` — Guest address of the writable result. Wire order is `request` (`u64`), `transition`
/// (`u64`), `generation` (`u64`), `phase` (`u64`), `deadline` (`u64`).
/// `capacity` — Byte capacity of the full writable reply range, at most 4194304. The fixed result
/// occupies 40 bytes.
/// `length_output` — Guest address of the writable little-endian u64 byte count. On delivery it records
/// the number of bytes written to the reply.
/// Result. Zero on success, otherwise a scene status. A short reply returns TOO_LARGE (90) with the
/// required capacity or minimum in the length slot. Other limits may return 90 before a useful size is
/// available.
pub const take = raw.@"lifecycle.take";
pub fn takeRecord(cap: u64, memory: u32, req: []const u8, dst: []u8) RecordResult {
    if (memory != 0) return .{ .status = 22, .written = 0 };
    var dummy = [_]u8{0};
    var written: u64 = 0;
    const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
    const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
    const st = raw.@"lifecycle.take"(cap, memory, sp, req.len, dp, dst.len, @intFromPtr(&written));
    if (written > ~@as(usize, 0)) return .{ .status = 90, .written = 0 };
    return .{ .status = st, .written = @intCast(written), .capability = 0 };
}

/// lifecycle.transitions. Return only currently legal and deployment-permitted transition bits; no
/// transition authority is granted.
/// The caller must belong to the capability's environment. The deployment must expose
/// lifecycle.transitions and the grant must authorize lifecycle.transitions. Applicable grant purposes
/// include lifecycle.
/// Keep the request readable, the full reply capacity writable and the eight-byte length slot writable
/// through the call. Preserve WasmMTE tags on all addresses. Request and reply may overlap because the
/// VM copies the request before delivery. The length slot must be disjoint from both ranges after
/// address normalization. An overlap with the slot returns INVALID (22).
/// `cap` — Capability handle for the lifecycle.transitions action in the caller's environment.
/// `memory` — Index of the caller's linear memory containing all three spans.
/// `request` — Guest address of the encoded request. Wire order is `handle` (`u64`).
/// `size` — Exact request length, 8 bytes.
/// `output` — Guest address of the writable result. Wire order is `allowed_mask` (`u64`).
/// `capacity` — Byte capacity of the full writable reply range, at most 4194304. The fixed result
/// occupies 8 bytes.
/// `length_output` — Guest address of the writable little-endian u64 byte count. On delivery it records
/// the number of bytes written to the reply.
/// Result. Zero on success, otherwise a scene status. A short reply returns TOO_LARGE (90) with the
/// required capacity or minimum in the length slot. Other limits may return 90 before a useful size is
/// available.
pub const transitions = raw.@"lifecycle.transitions";
pub fn transitionsRecord(cap: u64, memory: u32, req: []const u8, dst: []u8) RecordResult {
    if (memory != 0) return .{ .status = 22, .written = 0 };
    var dummy = [_]u8{0};
    var written: u64 = 0;
    const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
    const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
    const st = raw.@"lifecycle.transitions"(cap, memory, sp, req.len, dp, dst.len, @intFromPtr(&written));
    if (written > ~@as(usize, 0)) return .{ .status = 90, .written = 0 };
    return .{ .status = st, .written = @intCast(written), .capability = 0 };
}
