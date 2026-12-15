"""Raw and Buffer-safe clock bindings for uwvm_ros_v2."""
from _uwros_runtime import raw
from .memory import Buffer


def wr_clock_create(cap, memory, request, size, output, capacity, length_output):
    """Kind must match exact clock purpose.

    The caller must belong to the capability's environment. The deployment must expose
    clock.create and the grant must authorize clock.create. Applicable grant purposes include
    clock.steady, clock.system, clock.ros.

    Keep the request readable, the full reply capacity writable and the eight-byte length slot
    writable through the call. Preserve WasmMTE tags on all addresses. Request and reply may
    overlap because the VM copies the request before delivery. The length slot must be disjoint
    from both ranges after address normalization. An overlap with the slot returns INVALID (22).

    cap (i64, unsigned bit pattern). Capability handle for the clock.create action in the
    caller's environment.

    memory (i32, unsigned bit pattern). Index of the caller's linear memory containing all three
    spans.

    request (i64, unsigned bit pattern). Guest address of the encoded request. Wire order is
    `kind` (`u64`).

    size (i64, unsigned bit pattern). Exact request length, 8 bytes.

    output (i64, unsigned bit pattern). Guest address of the writable result. Wire order is
    `resource` (`u64`).

    capacity (i64, unsigned bit pattern). Byte capacity of the full writable reply range, at
    most 4194304. The fixed result occupies 8 bytes.

    length_output (i64, unsigned bit pattern). Guest address of the writable little-endian u64
    byte count. On delivery it records the number of bytes written to the reply.

    Returns an i32 as a Python int. Zero on success, otherwise a scene status. A short reply
    returns TOO_LARGE (90) with the required capacity or minimum in the length slot. Other
    limits may return 90 before a useful size is available."""
    if type(cap) is not int or not 0 <= cap < 1 << 64: return 22
    if type(memory) is not int or not 0 <= memory < 1 << 32: return 22
    if type(request) is not int or not 0 <= request < 1 << 64: return 22
    if type(size) is not int or not 0 <= size < 1 << 64: return 22
    if type(output) is not int or not 0 <= output < 1 << 64: return 22
    if type(capacity) is not int or not 0 <= capacity < 1 << 64: return 22
    if type(length_output) is not int or not 0 <= length_output < 1 << 64: return 22
    return raw('clock.create', cap, memory, request, size, output, capacity, length_output)


def create_record(cap, req=b'', *, capacity=512, memory=0):
    if type(memory) is not int or memory != 0: return 22, b'', 0
    s_bytes = bytes(req) if req is not None else b''
    s_buf = Buffer(s_bytes if len(s_bytes) > 0 else 1)
    d_cap = max(0, int(capacity))
    d_buf = Buffer(d_cap if d_cap > 0 else 1)
    w_buf = Buffer(8)
    st = raw('clock.create', int(cap), int(memory), s_buf.address, len(s_bytes), d_buf.address, d_cap, w_buf.address)
    got = w_buf.word(0)
    return st, (bytes(d_buf.view[:min(got, d_cap)]) if st == 0 else b''), got


def wr_clock_read(cap, memory, request, size, output, capacity, length_output):
    """Sample owned clock; unstarted time remains flagged.

    The caller must belong to the capability's environment. The deployment must expose
    clock.read and the grant must authorize clock.read. Applicable grant purposes include
    clock.steady, clock.system, clock.ros.

    Keep the request readable, the full reply capacity writable and the eight-byte length slot
    writable through the call. Preserve WasmMTE tags on all addresses. Request and reply may
    overlap because the VM copies the request before delivery. The length slot must be disjoint
    from both ranges after address normalization. An overlap with the slot returns INVALID (22).

    cap (i64, unsigned bit pattern). Capability handle for the clock.read action in the caller's
    environment.

    memory (i32, unsigned bit pattern). Index of the caller's linear memory containing all three
    spans.

    request (i64, unsigned bit pattern). Guest address of the encoded request. Wire order is
    `clock` (`u64`).

    size (i64, unsigned bit pattern). Exact request length, 8 bytes.

    output (i64, unsigned bit pattern). Guest address of the writable result. Wire order is
    `now` (`i64`), `epoch` (`u64`), `started` (`bool`), `kind` (`u64`).

    capacity (i64, unsigned bit pattern). Byte capacity of the full writable reply range, at
    most 4194304. The fixed result occupies 32 bytes.

    length_output (i64, unsigned bit pattern). Guest address of the writable little-endian u64
    byte count. On delivery it records the number of bytes written to the reply.

    Returns an i32 as a Python int. Zero on success, otherwise a scene status. A short reply
    returns TOO_LARGE (90) with the required capacity or minimum in the length slot. Other
    limits may return 90 before a useful size is available."""
    if type(cap) is not int or not 0 <= cap < 1 << 64: return 22
    if type(memory) is not int or not 0 <= memory < 1 << 32: return 22
    if type(request) is not int or not 0 <= request < 1 << 64: return 22
    if type(size) is not int or not 0 <= size < 1 << 64: return 22
    if type(output) is not int or not 0 <= output < 1 << 64: return 22
    if type(capacity) is not int or not 0 <= capacity < 1 << 64: return 22
    if type(length_output) is not int or not 0 <= length_output < 1 << 64: return 22
    return raw('clock.read', cap, memory, request, size, output, capacity, length_output)


def read_record(cap, req=b'', *, capacity=512, memory=0):
    if type(memory) is not int or memory != 0: return 22, b'', 0
    s_bytes = bytes(req) if req is not None else b''
    s_buf = Buffer(s_bytes if len(s_bytes) > 0 else 1)
    d_cap = max(0, int(capacity))
    d_buf = Buffer(d_cap if d_cap > 0 else 1)
    w_buf = Buffer(8)
    st = raw('clock.read', int(cap), int(memory), s_buf.address, len(s_bytes), d_buf.address, d_cap, w_buf.address)
    got = w_buf.word(0)
    return st, (bytes(d_buf.view[:min(got, d_cap)]) if st == 0 else b''), got


def wr_clock_update(cap, memory, request, size, output, capacity, length_output):
    """ROS clock source must independently permit clock.read with matching resource and binding.

    The caller must belong to the capability's environment. The deployment must expose
    clock.update and the grant must authorize clock.update. Applicable grant purposes include
    clock.ros. Depending on the selected inputs and plan, the VM also checks clock.read.

    Keep the request readable, the full reply capacity writable and the eight-byte length slot
    writable through the call. Preserve WasmMTE tags on all addresses. Request and reply may
    overlap because the VM copies the request before delivery. The length slot must be disjoint
    from both ranges after address normalization. An overlap with the slot returns INVALID (22).

    cap (i64, unsigned bit pattern). Capability handle for the clock.update action in the
    caller's environment.

    memory (i32, unsigned bit pattern). Index of the caller's linear memory containing all three
    spans.

    request (i64, unsigned bit pattern). Guest address of the encoded request. Wire order is
    `source_capability` (`u64`), `clock` (`u64`), `now` (`i64`), `started` (`bool`).

    size (i64, unsigned bit pattern). Exact request length, 32 bytes.

    output (i64, unsigned bit pattern). Guest address of the checked reply range. This operation
    has an empty reply body.

    capacity (i64, unsigned bit pattern). Byte capacity of the full writable reply range, at
    most 4194304. The fixed result occupies 0 bytes.

    length_output (i64, unsigned bit pattern). Guest address of the writable little-endian u64
    byte count. On delivery it records the number of bytes written to the reply.

    Returns an i32 as a Python int. Zero on success, otherwise a scene status. The VM writes a
    zero length before the mutation. A later refusal can therefore also leave zero in the slot."""
    if type(cap) is not int or not 0 <= cap < 1 << 64: return 22
    if type(memory) is not int or not 0 <= memory < 1 << 32: return 22
    if type(request) is not int or not 0 <= request < 1 << 64: return 22
    if type(size) is not int or not 0 <= size < 1 << 64: return 22
    if type(output) is not int or not 0 <= output < 1 << 64: return 22
    if type(capacity) is not int or not 0 <= capacity < 1 << 64: return 22
    if type(length_output) is not int or not 0 <= length_output < 1 << 64: return 22
    return raw('clock.update', cap, memory, request, size, output, capacity, length_output)


def update_record(cap, req=b'', *, capacity=512, memory=0):
    if type(memory) is not int or memory != 0: return 22, b'', 0
    s_bytes = bytes(req) if req is not None else b''
    s_buf = Buffer(s_bytes if len(s_bytes) > 0 else 1)
    d_cap = max(0, int(capacity))
    d_buf = Buffer(d_cap if d_cap > 0 else 1)
    w_buf = Buffer(8)
    st = raw('clock.update', int(cap), int(memory), s_buf.address, len(s_bytes), d_buf.address, d_cap, w_buf.address)
    got = w_buf.word(0)
    return st, (bytes(d_buf.view[:min(got, d_cap)]) if st == 0 else b''), got
