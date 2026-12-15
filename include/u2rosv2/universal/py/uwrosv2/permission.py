"""Raw and Buffer-safe permission bindings for uwvm_ros_v2."""
from _uwros_runtime import raw
from .memory import Buffer


def wr_permission_report(cap, memory, request, size, output, capacity, length_output):
    """Self observation defaults to allowed only after explicit ROSv2 binding. Family and exact
    function denials can only reduce observation; any exact denial refuses the full aggregate to
    prevent bypass. Explicit hidden removes the import. Returns own identity, exact import
    exposure, configured/live ROSv2 permissions and own group name without other members. WASI
    descriptor rows are initial approved rights; ROSv1 rows are configured policy, not a
    complete live handle snapshot. Carrier capability must be zero. Exact immediate caller
    identity comes from the runtime. Observation never freezes deployment, enrolls a caller,
    opens a capability, replenishes or consumes execution quotas, starts a provider, invokes an
    export, reads foreign memory, or changes another policy. A denial writes neither result nor
    length. Owned temporary buffers are securely overwritten.

    The VM authenticates the immediate caller and applies that caller's ROSv2 membership, import
    exposure and observation policy.

    Keep the request readable, the full reply capacity writable and the eight-byte length slot
    writable through the call. Preserve WasmMTE tags on all addresses. The request, full reply
    range and length slot must be pairwise disjoint in linear memory. The VM compares normalized
    addresses and returns INVALID (22) for any overlap.

    cap (i64, unsigned bit pattern). Pass zero. The VM authenticates the immediate caller and
    resolves observation authority separately.

    memory (i32, unsigned bit pattern). Index of the caller's linear memory containing all three
    spans.

    request (i64, unsigned bit pattern). Guest address of the encoded request. Wire order is
    `family` (`text`), `function` (`text`), `first` (`u64`). The cursor first is a zero-based
    row index, at most 65536. Select preloaddl, preloadwasm, wasip1, ros1v1, ros2v1 or rosv2. An
    empty function selects the whole family.

    size (i64, unsigned bit pattern). Byte length of the complete encoded request. The carrier
    accepts at most 295 bytes.

    output (i64, unsigned bit pattern). Guest address of the writable result. Wire order is
    `page` (`permission_page`). The 40-byte header holds supported, enabled, first, total and
    row count as little-endian u64 values. Each of up to 32 rows contains scope, key, annotation
    (length-prefixed UTF-8) and value (u64).

    capacity (i64, unsigned bit pattern). Byte capacity of the full writable reply range, at
    most 65536.

    length_output (i64, unsigned bit pattern). Guest address of the writable little-endian u64
    byte count. On delivery it records the number of bytes written to the reply. Initialize this
    slot to zero to distinguish a delivered status-95 page from a refusal that writes nothing.

    Returns an i32 as a Python int. Zero delivers a page and its byte count. When a completed
    page exceeds capacity, TOO_LARGE (90) writes the required page length and leaves the reply
    untouched. A scan or page-construction limit can return 90 before either output is written.
    DENIED (13) leaves both outputs untouched. For an authorized whole-family query with a valid
    cursor, an unbuilt family returns UNSUPPORTED (95) with a supported=false, enabled=false
    page when it fits. An unsupported exact-function query returns 95 without writing the page
    or length. A built but disabled family can return zero with enabled=false."""
    if type(cap) is not int or not 0 <= cap < 1 << 64: return 22
    if type(memory) is not int or not 0 <= memory < 1 << 32: return 22
    if type(request) is not int or not 0 <= request < 1 << 64: return 22
    if type(size) is not int or not 0 <= size < 1 << 64: return 22
    if type(output) is not int or not 0 <= output < 1 << 64: return 22
    if type(capacity) is not int or not 0 <= capacity < 1 << 64: return 22
    if type(length_output) is not int or not 0 <= length_output < 1 << 64: return 22
    return raw('permission.report', cap, memory, request, size, output, capacity, length_output)


def report_record(cap, req=b'', *, capacity=512, memory=0):
    if type(memory) is not int or memory != 0: return 22, b'', 0
    s_bytes = bytes(req) if req is not None else b''
    s_buf = Buffer(s_bytes if len(s_bytes) > 0 else 1)
    d_cap = max(0, int(capacity))
    d_buf = Buffer(d_cap if d_cap > 0 else 1)
    w_buf = Buffer(8)
    st = raw('permission.report', int(cap), int(memory), s_buf.address, len(s_bytes), d_buf.address, d_cap, w_buf.address)
    got = w_buf.word(0)
    return st, (bytes(d_buf.view[:min(got, d_cap)]) if st == 0 else b''), got
