//! ROSv2 communication imports and safe slice wrappers generated from src/abi/contract.json.

pub const RecordResult = struct { status: u32, written: usize, capability: u64 = 0 };

const raw = struct {
    extern "uwvm_ros_v2" fn @"communication.open.cancel"(cap: u64, memory: u32, request: u64, size: u64, output: u64, capacity: u64, length_output: u64) u32;
    extern "uwvm_ros_v2" fn @"communication.open.take"(cap: u64, memory: u32, request: u64, size: u64, output: u64, capacity: u64, length_output: u64) u32;
};

/// communication.open.cancel. Independent exact origin action and complete caller/incarnation checks.
/// Take publishes a typed endpoint only after fresh origin admission; cancelled/unknown work retains
/// native cleanup debt and never refunds creation work.
/// The caller must belong to the capability's environment. The deployment must expose
/// communication.open.cancel and the grant must authorize communication.open.cancel. Applicable grant
/// purposes include node, topic, service, action. Depending on the selected inputs and plan, the VM
/// also checks node.open.
/// Keep the request readable, the full reply capacity writable and the eight-byte length slot writable
/// through the call. Preserve WasmMTE tags on all addresses. Request and reply may overlap because the
/// VM copies the request before delivery. The length slot must be disjoint from both ranges after
/// address normalization. An overlap with the slot returns INVALID (22).
/// `cap` — Capability handle for the communication.open.cancel action in the caller's environment.
/// `memory` — Index of the caller's linear memory containing all three spans.
/// `request` — Guest address of the encoded request. Wire order is `request` (`u64`).
/// `size` — Exact request length, 8 bytes.
/// `output` — Guest address of the writable result. Wire order is `creation`
/// (`communication_creation_receipt`).
/// `capacity` — Byte capacity of the full writable reply range, at most 4194304. The fixed result
/// occupies 48 bytes.
/// `length_output` — Guest address of the writable little-endian u64 byte count. On delivery it records
/// the number of bytes written to the reply.
/// Result. Zero on success, otherwise a scene status. A short reply returns TOO_LARGE (90) with the
/// required capacity or minimum in the length slot. Other limits may return 90 before a useful size is
/// available. Inspect the delivered receipt for the operation's outcome.
pub const open_cancel = raw.@"communication.open.cancel";
pub fn openCancelRecord(cap: u64, memory: u32, req: []const u8, dst: []u8) RecordResult {
    if (memory != 0) return .{ .status = 22, .written = 0 };
    var dummy = [_]u8{0};
    var written: u64 = 0;
    const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
    const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
    const st = raw.@"communication.open.cancel"(cap, memory, sp, req.len, dp, dst.len, @intFromPtr(&written));
    if (written > ~@as(usize, 0)) return .{ .status = 90, .written = 0 };
    return .{ .status = st, .written = @intCast(written), .capability = 0 };
}

/// communication.open.take. Independent exact origin action and complete caller/incarnation checks.
/// Take publishes a typed endpoint only after fresh origin admission; cancelled/unknown work retains
/// native cleanup debt and never refunds creation work.
/// The caller must belong to the capability's environment. The deployment must expose
/// communication.open.take and the grant must authorize communication.open.take. Applicable grant
/// purposes include node, topic, service, action. Depending on the selected inputs and plan, the VM
/// also checks node.open.
/// Keep the request readable, the full reply capacity writable and the eight-byte length slot writable
/// through the call. Preserve WasmMTE tags on all addresses. Request and reply may overlap because the
/// VM copies the request before delivery. The length slot must be disjoint from both ranges after
/// address normalization. An overlap with the slot returns INVALID (22).
/// `cap` — Capability handle for the communication.open.take action in the caller's environment.
/// `memory` — Index of the caller's linear memory containing all three spans.
/// `request` — Guest address of the encoded request. Wire order is `request` (`u64`).
/// `size` — Exact request length, 8 bytes.
/// `output` — Guest address of the writable result. Wire order is `creation`
/// (`communication_creation_receipt`), `kind` (`u64`), `handle` (`u64`).
/// `capacity` — Byte capacity of the full writable reply range, at most 4194304. The fixed result
/// occupies 64 bytes.
/// `length_output` — Guest address of the writable little-endian u64 byte count. On delivery it records
/// the number of bytes written to the reply.
/// Result. Zero on success, otherwise a scene status. A short reply returns TOO_LARGE (90) with the
/// required capacity or minimum in the length slot. Other limits may return 90 before a useful size is
/// available. Inspect the delivered receipt for the operation's outcome.
pub const open_take = raw.@"communication.open.take";
pub fn openTakeRecord(cap: u64, memory: u32, req: []const u8, dst: []u8) RecordResult {
    if (memory != 0) return .{ .status = 22, .written = 0 };
    var dummy = [_]u8{0};
    var written: u64 = 0;
    const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
    const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
    const st = raw.@"communication.open.take"(cap, memory, sp, req.len, dp, dst.len, @intFromPtr(&written));
    if (written > ~@as(usize, 0)) return .{ .status = 90, .written = 0 };
    return .{ .status = st, .written = @intCast(written), .capability = 0 };
}
