//! ROSv2 modules imports and safe slice wrappers generated from src/abi/contract.json.

pub const RecordResult = struct { status: u32, written: usize, capability: u64 = 0 };

const raw = struct {
    extern "uwvm_ros_v2" fn @"module.describe"(cap: u64, memory: u32, request: u64, size: u64, output: u64, capacity: u64, length_output: u64) u32;
    extern "uwvm_ros_v2" fn @"module.exports"(cap: u64, memory: u32, request: u64, size: u64, output: u64, capacity: u64, length_output: u64) u32;
    extern "uwvm_ros_v2" fn @"module.group"(cap: u64, memory: u32, request: u64, size: u64, output: u64, capacity: u64, length_output: u64) u32;
    extern "uwvm_ros_v2" fn @"module.importers"(cap: u64, memory: u32, request: u64, size: u64, output: u64, capacity: u64, length_output: u64) u32;
    extern "uwvm_ros_v2" fn @"module.imports"(cap: u64, memory: u32, request: u64, size: u64, output: u64, capacity: u64, length_output: u64) u32;
    extern "uwvm_ros_v2" fn @"module.permission.report"(cap: u64, memory: u32, request: u64, size: u64, output: u64, capacity: u64, length_output: u64) u32;
};

/// module.describe. Return the exact registered target name and kind: main-wasm, preload-wasm or
/// preload-dl. Default authority is zero: require explicit import exposure and exact module/metadata
/// grant action. The trusted grant fixes the target; guests cannot supply arbitrary target names or
/// wildcards. Carrier capability must be zero. Exact immediate caller identity comes from the runtime.
/// Observation never freezes deployment, enrolls a caller, opens a capability, replenishes or consumes
/// execution quotas, starts a provider, invokes an export, reads foreign memory, or changes another
/// policy. A denial writes neither result nor length. Owned temporary buffers are securely overwritten.
/// The caller's deployment must expose module.describe. The request alias must select a module/metadata
/// grant with this exact action.
/// Keep the request readable, the full reply capacity writable and the eight-byte length slot writable
/// through the call. Preserve WasmMTE tags on all addresses. The request, full reply range and length
/// slot must be pairwise disjoint in linear memory. The VM compares normalized addresses and returns
/// INVALID (22) for any overlap.
/// `cap` — Pass zero. The VM authenticates the immediate caller and resolves observation authority
/// separately.
/// `memory` — Index of the caller's linear memory containing all three spans.
/// `request` — Guest address of the encoded request. Wire order is `grant_alias` (`text`), `first`
/// (`u64`). The cursor first is a zero-based row index, at most 65536.
/// `size` — Byte length of the complete encoded request. The carrier accepts at most 271 bytes.
/// `output` — Guest address of the writable result. Wire order is `page` (`permission_page`). The
/// 40-byte header holds supported, enabled, first, total and row count as little-endian u64 values.
/// Each of up to 32 rows contains scope, key, annotation (length-prefixed UTF-8) and value (u64).
/// `capacity` — Byte capacity of the full writable reply range, at most 65536.
/// `length_output` — Guest address of the writable little-endian u64 byte count. On delivery it records
/// the number of bytes written to the reply.
/// Result. Zero delivers a page and its byte count. When a completed page exceeds capacity, TOO_LARGE
/// (90) writes the required page length and leaves the reply untouched. A scan or page-construction
/// limit can return 90 before either output is written. DENIED (13) leaves both outputs untouched. An
/// unsupported observation returns UNSUPPORTED (95) before writing either output.
pub const describe = raw.@"module.describe";
pub fn describeRecord(cap: u64, memory: u32, req: []const u8, dst: []u8) RecordResult {
    if (memory != 0) return .{ .status = 22, .written = 0 };
    var dummy = [_]u8{0};
    var written: u64 = 0;
    const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
    const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
    const st = raw.@"module.describe"(cap, memory, sp, req.len, dp, dst.len, @intFromPtr(&written));
    if (written > ~@as(usize, 0)) return .{ .status = 90, .written = 0 };
    return .{ .status = st, .written = @intCast(written), .capability = 0 };
}

/// module.exports. Return only export names already recorded in the module registry. Do not resolve or
/// call a symbol. Default authority is zero: require explicit import exposure and exact module/metadata
/// grant action. The trusted grant fixes the target; guests cannot supply arbitrary target names or
/// wildcards. Carrier capability must be zero. Exact immediate caller identity comes from the runtime.
/// Observation never freezes deployment, enrolls a caller, opens a capability, replenishes or consumes
/// execution quotas, starts a provider, invokes an export, reads foreign memory, or changes another
/// policy. A denial writes neither result nor length. Owned temporary buffers are securely overwritten.
/// The caller's deployment must expose module.exports. The request alias must select a module/metadata
/// grant with this exact action.
/// Keep the request readable, the full reply capacity writable and the eight-byte length slot writable
/// through the call. Preserve WasmMTE tags on all addresses. The request, full reply range and length
/// slot must be pairwise disjoint in linear memory. The VM compares normalized addresses and returns
/// INVALID (22) for any overlap.
/// `cap` — Pass zero. The VM authenticates the immediate caller and resolves observation authority
/// separately.
/// `memory` — Index of the caller's linear memory containing all three spans.
/// `request` — Guest address of the encoded request. Wire order is `grant_alias` (`text`), `first`
/// (`u64`). The cursor first is a zero-based row index, at most 65536.
/// `size` — Byte length of the complete encoded request. The carrier accepts at most 271 bytes.
/// `output` — Guest address of the writable result. Wire order is `page` (`permission_page`). The
/// 40-byte header holds supported, enabled, first, total and row count as little-endian u64 values.
/// Each of up to 32 rows contains scope, key, annotation (length-prefixed UTF-8) and value (u64).
/// `capacity` — Byte capacity of the full writable reply range, at most 65536.
/// `length_output` — Guest address of the writable little-endian u64 byte count. On delivery it records
/// the number of bytes written to the reply.
/// Result. Zero delivers a page and its byte count. When a completed page exceeds capacity, TOO_LARGE
/// (90) writes the required page length and leaves the reply untouched. A scan or page-construction
/// limit can return 90 before either output is written. DENIED (13) leaves both outputs untouched. An
/// unsupported observation returns UNSUPPORTED (95) before writing either output.
pub const exports = raw.@"module.exports";
pub fn exportsRecord(cap: u64, memory: u32, req: []const u8, dst: []u8) RecordResult {
    if (memory != 0) return .{ .status = 22, .written = 0 };
    var dummy = [_]u8{0};
    var written: u64 = 0;
    const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
    const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
    const st = raw.@"module.exports"(cap, memory, sp, req.len, dp, dst.len, @intFromPtr(&written));
    if (written > ~@as(usize, 0)) return .{ .status = 90, .written = 0 };
    return .{ .status = st, .written = @intCast(written), .capability = 0 };
}

/// module.group. Return the target ROSv2 group name and its members only under this independent action.
/// Default authority is zero: require explicit import exposure and exact module/metadata grant action.
/// The trusted grant fixes the target; guests cannot supply arbitrary target names or wildcards.
/// Carrier capability must be zero. Exact immediate caller identity comes from the runtime. Observation
/// never freezes deployment, enrolls a caller, opens a capability, replenishes or consumes execution
/// quotas, starts a provider, invokes an export, reads foreign memory, or changes another policy. A
/// denial writes neither result nor length. Owned temporary buffers are securely overwritten.
/// The caller's deployment must expose module.group. The request alias must select a module/metadata
/// grant with this exact action.
/// Keep the request readable, the full reply capacity writable and the eight-byte length slot writable
/// through the call. Preserve WasmMTE tags on all addresses. The request, full reply range and length
/// slot must be pairwise disjoint in linear memory. The VM compares normalized addresses and returns
/// INVALID (22) for any overlap.
/// `cap` — Pass zero. The VM authenticates the immediate caller and resolves observation authority
/// separately.
/// `memory` — Index of the caller's linear memory containing all three spans.
/// `request` — Guest address of the encoded request. Wire order is `grant_alias` (`text`), `first`
/// (`u64`). The cursor first is a zero-based row index, at most 65536.
/// `size` — Byte length of the complete encoded request. The carrier accepts at most 271 bytes.
/// `output` — Guest address of the writable result. Wire order is `page` (`permission_page`). The
/// 40-byte header holds supported, enabled, first, total and row count as little-endian u64 values.
/// Each of up to 32 rows contains scope, key, annotation (length-prefixed UTF-8) and value (u64).
/// `capacity` — Byte capacity of the full writable reply range, at most 65536.
/// `length_output` — Guest address of the writable little-endian u64 byte count. On delivery it records
/// the number of bytes written to the reply.
/// Result. Zero delivers a page and its byte count. When a completed page exceeds capacity, TOO_LARGE
/// (90) writes the required page length and leaves the reply untouched. A scan or page-construction
/// limit can return 90 before either output is written. DENIED (13) leaves both outputs untouched. An
/// unsupported observation returns UNSUPPORTED (95) before writing either output. A target without a
/// ROSv2 group yields a supported page with enabled=false.
pub const group = raw.@"module.group";
pub fn groupRecord(cap: u64, memory: u32, req: []const u8, dst: []u8) RecordResult {
    if (memory != 0) return .{ .status = 22, .written = 0 };
    var dummy = [_]u8{0};
    var written: u64 = 0;
    const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
    const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
    const st = raw.@"module.group"(cap, memory, sp, req.len, dp, dst.len, @intFromPtr(&written));
    if (written > ~@as(usize, 0)) return .{ .status = 90, .written = 0 };
    return .{ .status = st, .written = @intCast(written), .capability = 0 };
}

/// module.importers. Return direct registered Wasm importers of the exact target, as importer
/// module/symbol rows. Require an independent module/metadata grant and exact exposure even when the
/// target is the caller. Count all visited modules and imports, including nonmatches, against the
/// finite scan budget. Reexports are not expanded and native dynamic-linker dependencies are not
/// inspected. An explicit grant may also name a registered builtin module. No unrelated peers or their
/// remaining imports are disclosed. Carrier capability must be zero. Exact immediate caller identity
/// comes from the runtime. Observation never freezes deployment, enrolls a caller, opens a capability,
/// replenishes or consumes execution quotas, starts a provider, invokes an export, reads foreign
/// memory, or changes another policy. A denial writes neither result nor length. Owned temporary
/// buffers are securely overwritten.
/// The caller's deployment must expose module.importers. The request alias must select a
/// module/metadata grant with this exact action.
/// Keep the request readable, the full reply capacity writable and the eight-byte length slot writable
/// through the call. Preserve WasmMTE tags on all addresses. The request, full reply range and length
/// slot must be pairwise disjoint in linear memory. The VM compares normalized addresses and returns
/// INVALID (22) for any overlap.
/// `cap` — Pass zero. The VM authenticates the immediate caller and resolves observation authority
/// separately.
/// `memory` — Index of the caller's linear memory containing all three spans.
/// `request` — Guest address of the encoded request. Wire order is `grant_alias` (`text`), `first`
/// (`u64`). The cursor first is a zero-based row index, at most 65536.
/// `size` — Byte length of the complete encoded request. The carrier accepts at most 271 bytes.
/// `output` — Guest address of the writable result. Wire order is `page` (`permission_page`). The
/// 40-byte header holds supported, enabled, first, total and row count as little-endian u64 values.
/// Each of up to 32 rows contains scope, key, annotation (length-prefixed UTF-8) and value (u64).
/// `capacity` — Byte capacity of the full writable reply range, at most 65536.
/// `length_output` — Guest address of the writable little-endian u64 byte count. On delivery it records
/// the number of bytes written to the reply.
/// Result. Zero delivers a page and its byte count. When a completed page exceeds capacity, TOO_LARGE
/// (90) writes the required page length and leaves the reply untouched. A scan or page-construction
/// limit can return 90 before either output is written. DENIED (13) leaves both outputs untouched. An
/// unsupported observation returns UNSUPPORTED (95) before writing either output. The scan budget
/// counts all visited modules and import declarations, including nonmatches.
pub const importers = raw.@"module.importers";
pub fn importersRecord(cap: u64, memory: u32, req: []const u8, dst: []u8) RecordResult {
    if (memory != 0) return .{ .status = 22, .written = 0 };
    var dummy = [_]u8{0};
    var written: u64 = 0;
    const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
    const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
    const st = raw.@"module.importers"(cap, memory, sp, req.len, dp, dst.len, @intFromPtr(&written));
    if (written > ~@as(usize, 0)) return .{ .status = 90, .written = 0 };
    return .{ .status = st, .written = @intCast(written), .capability = 0 };
}

/// module.imports. Return the exact Wasm import module/name pairs; native preloaddl platform imports
/// are unsupported. Default authority is zero: require explicit import exposure and exact
/// module/metadata grant action. The trusted grant fixes the target; guests cannot supply arbitrary
/// target names or wildcards. Carrier capability must be zero. Exact immediate caller identity comes
/// from the runtime. Observation never freezes deployment, enrolls a caller, opens a capability,
/// replenishes or consumes execution quotas, starts a provider, invokes an export, reads foreign
/// memory, or changes another policy. A denial writes neither result nor length. Owned temporary
/// buffers are securely overwritten.
/// The caller's deployment must expose module.imports. The request alias must select a module/metadata
/// grant with this exact action.
/// Keep the request readable, the full reply capacity writable and the eight-byte length slot writable
/// through the call. Preserve WasmMTE tags on all addresses. The request, full reply range and length
/// slot must be pairwise disjoint in linear memory. The VM compares normalized addresses and returns
/// INVALID (22) for any overlap.
/// `cap` — Pass zero. The VM authenticates the immediate caller and resolves observation authority
/// separately.
/// `memory` — Index of the caller's linear memory containing all three spans.
/// `request` — Guest address of the encoded request. Wire order is `grant_alias` (`text`), `first`
/// (`u64`). The cursor first is a zero-based row index, at most 65536.
/// `size` — Byte length of the complete encoded request. The carrier accepts at most 271 bytes.
/// `output` — Guest address of the writable result. Wire order is `page` (`permission_page`). The
/// 40-byte header holds supported, enabled, first, total and row count as little-endian u64 values.
/// Each of up to 32 rows contains scope, key, annotation (length-prefixed UTF-8) and value (u64).
/// `capacity` — Byte capacity of the full writable reply range, at most 65536.
/// `length_output` — Guest address of the writable little-endian u64 byte count. On delivery it records
/// the number of bytes written to the reply.
/// Result. Zero delivers a page and its byte count. When a completed page exceeds capacity, TOO_LARGE
/// (90) writes the required page length and leaves the reply untouched. A scan or page-construction
/// limit can return 90 before either output is written. DENIED (13) leaves both outputs untouched. An
/// unsupported observation returns UNSUPPORTED (95) before writing either output. Native modules have
/// no registered Wasm import list.
pub const imports = raw.@"module.imports";
pub fn importsRecord(cap: u64, memory: u32, req: []const u8, dst: []u8) RecordResult {
    if (memory != 0) return .{ .status = 22, .written = 0 };
    var dummy = [_]u8{0};
    var written: u64 = 0;
    const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
    const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
    const st = raw.@"module.imports"(cap, memory, sp, req.len, dp, dst.len, @intFromPtr(&written));
    if (written > ~@as(usize, 0)) return .{ .status = 90, .written = 0 };
    return .{ .status = st, .written = @intCast(written), .capability = 0 };
}

/// module.permission.report. Return permissions of the exact registered target for the requested
/// family. The viewer observation policy also applies, including exact-function and aggregate denials.
/// Default authority is zero: require explicit import exposure and exact module/metadata grant action.
/// The trusted grant fixes the target; guests cannot supply arbitrary target names or wildcards.
/// Carrier capability must be zero. Exact immediate caller identity comes from the runtime. Observation
/// never freezes deployment, enrolls a caller, opens a capability, replenishes or consumes execution
/// quotas, starts a provider, invokes an export, reads foreign memory, or changes another policy. A
/// denial writes neither result nor length. Owned temporary buffers are securely overwritten.
/// The caller's deployment must expose module.permission.report. The request alias must select a
/// module/metadata grant with this exact action. The viewer's family and exact-function observation
/// restrictions also apply.
/// Keep the request readable, the full reply capacity writable and the eight-byte length slot writable
/// through the call. Preserve WasmMTE tags on all addresses. The request, full reply range and length
/// slot must be pairwise disjoint in linear memory. The VM compares normalized addresses and returns
/// INVALID (22) for any overlap.
/// `cap` — Pass zero. The VM authenticates the immediate caller and resolves observation authority
/// separately.
/// `memory` — Index of the caller's linear memory containing all three spans.
/// `request` — Guest address of the encoded request. Wire order is `grant_alias` (`text`), `family`
/// (`text`), `function` (`text`), `first` (`u64`). The cursor first is a zero-based row index, at most
/// 65536. Select preloaddl, preloadwasm, wasip1, ros1v1, ros2v1 or rosv2. An empty function selects the
/// whole family.
/// `size` — Byte length of the complete encoded request. The carrier accepts at most 558 bytes.
/// `output` — Guest address of the writable result. Wire order is `page` (`permission_page`). The
/// 40-byte header holds supported, enabled, first, total and row count as little-endian u64 values.
/// Each of up to 32 rows contains scope, key, annotation (length-prefixed UTF-8) and value (u64).
/// `capacity` — Byte capacity of the full writable reply range, at most 65536.
/// `length_output` — Guest address of the writable little-endian u64 byte count. On delivery it records
/// the number of bytes written to the reply. Initialize this slot to zero to distinguish a delivered
/// status-95 page from a refusal that writes nothing.
/// Result. Zero delivers a page and its byte count. When a completed page exceeds capacity, TOO_LARGE
/// (90) writes the required page length and leaves the reply untouched. A scan or page-construction
/// limit can return 90 before either output is written. DENIED (13) leaves both outputs untouched. For
/// an authorized whole-family query with a valid cursor, an unbuilt family returns UNSUPPORTED (95)
/// with a supported=false, enabled=false page when it fits. An unsupported exact-function query returns
/// 95 without writing the page or length. A built but disabled family can return zero with
/// enabled=false. An unsupported target identity can also return 95 before either output is written.
pub const permission_report = raw.@"module.permission.report";
pub fn permissionReportRecord(cap: u64, memory: u32, req: []const u8, dst: []u8) RecordResult {
    if (memory != 0) return .{ .status = 22, .written = 0 };
    var dummy = [_]u8{0};
    var written: u64 = 0;
    const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
    const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
    const st = raw.@"module.permission.report"(cap, memory, sp, req.len, dp, dst.len, @intFromPtr(&written));
    if (written > ~@as(usize, 0)) return .{ .status = 90, .written = 0 };
    return .{ .status = st, .written = @intCast(written), .capability = 0 };
}
