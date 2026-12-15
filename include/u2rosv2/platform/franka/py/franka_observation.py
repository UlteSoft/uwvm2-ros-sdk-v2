"""Bounds-checked observation & sample encoder for franka_msgs/Elbow."""
import struct
_LAYOUT = ((8, 2, 0), (8, 2, 0), (8, 2, 0), (8, 2, 0), (8, 2, 0),)
_U32_LE = struct.Struct('<I')
_U32_BE = struct.Struct('>I')
def _valid_utf8(raw, forbid_nul):
    b = raw.tobytes() if isinstance(raw, memoryview) else raw
    if forbid_nul and b'\x00' in b: return False
    try:
        b.decode('utf-8', 'strict')
        return True
    except UnicodeDecodeError:
        return False
def _project_core(data, fmt, reqs, positions=None):
    if not isinstance(data, (bytes, bytearray, memoryview)) or not reqs: return None
    n_reqs = len(reqs)
    for rq in reqs:
        if rq[1] < 0: return None
    n = len(data)
    cdr = (fmt == 1) or (fmt == 3 and n != 32)
    big = (fmt == 2)
    prefix = tail = 0
    if cdr:
        if n < 4 or data[0] != 0 or data[1] > 1 or data[2] != 0 or data[3] > 3: return None
        big = (data[1] == 0); prefix = 4; tail = data[3]
    elif fmt == 2:
        if n < 8 or bytes(data[:8]) != b'\x4a\xbe\xc5\x2f\x17\xed\xd1\x1f': return None
        prefix = 8
    u32_st = _U32_BE if big else _U32_LE
    body = memoryview(data)[prefix:]
    blen = len(body); off = saved = 0
    out = [None] * n_reqs
    matched = 0
    for j, (fw, fr, fk) in enumerate(_LAYOUT):
        if fw not in (0, 1, 2, 4, 8): return None
        if fr > 0: count = fr
        elif fr == 0:
            pad = ((4 - (off & 3)) & 3) if cdr else 0
            if pad > blen - off or 4 > blen - off - pad: return None
            off += pad; count = u32_st.unpack_from(body, off)[0]; off += 4
            if count > 0x7fffffff: return None
        elif fr == -1: count = saved
        else:
            if fw == 0 or fr < -32767: return None
            stride = (-1 - fr) * fw
            if stride <= 0 or (blen - off) % stride != 0: return None
            count = (blen - off) // fw
        if fw == 0:
            for _ in range(count):
                pad = ((4 - (off & 3)) & 3) if cdr else 0
                if pad > blen - off or 4 > blen - off - pad: return None
                off += pad; slen = u32_st.unpack_from(body, off)[0]; off += 4
                if slen > blen - off: return None
                if cdr:
                    if slen == 0 or body[off + slen - 1] != 0 or not _valid_utf8(body[off : off + slen - 1], True): return None
                elif not _valid_utf8(body[off : off + slen], False): return None
                off += slen
            continue
        if count == 0: continue
        pad = ((fw - (off & (fw - 1))) & (fw - 1)) if cdr else 0
        if pad > blen - off or count > (blen - off - pad) // fw: return None
        off += pad; base = off; off += count * fw
        if fk == 2:
            if fw != 4: return None
            saved = u32_st.unpack_from(body, base)[0]
            if saved > 0x7fffffff: return None
        elif fk == 1:
            for k in range(count * fw):
                if body[base + k] > 1: return None
        for q, rq in enumerate(reqs):
            if rq[0] == j and rq[1] < count:
                if out[q] is None: matched += 1
                pos = base + rq[1] * fw
                if positions is not None: positions[q] = (prefix + pos, big)
                st = rq[3] if big else rq[2]
                if st is not None:
                    v = st.unpack_from(body, pos)[0]
                    out[q] = bool(v) if rq[4] else v
                else:
                    raw = bytes(body[pos : pos + fw])
                    out[q] = raw[::-1] if big else raw
    left = blen - off; exp_tail = (4 - (off & 3)) & 3
    if matched != n_reqs or left != tail or (tail != 0 and tail != exp_tail): return None
    return out
def project_bytes(data, fmt, wanted, index):
    res = _project_core(data, fmt, ((wanted, index, None, None, False),))
    return None if res is None else res[0]
def project_batch_raw(data, fmt, reqs, positions=None):
    return _project_core(data, fmt, reqs, positions)
SAMPLE_FRAME = bytes([0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 242, 63, 0, 0, 0, 0, 0, 0, 240, 191, 0, 0, 0, 0, 0, 0, 232, 191, 0, 0, 0, 0, 0, 0, 240, 63, 0, 0, 0, 0, 0, 0, 208, 63, 0, 0, 0, 0, 0, 0, 240, 191, 0, 0, 0, 0, 0, 0, 160, 63, 0, 0, 0, 0, 0, 0, 176, 191, 0, 0, 0, 0, 0, 0, 192, 63, 0, 0, 0, 0, 0, 0, 208, 191])
def encode_sample(): return SAMPLE_FRAME
_S_position_LE = struct.Struct('<d')
_S_position_BE = struct.Struct('>d')
def read_position(data, index):
    if index < 0 or index > 0x0fffffff: return None
    res = _project_core(data, 1, ((0, index, _S_position_LE, _S_position_BE, False),))
    return None if res is None else res[0]
_S_desired_position_LE = struct.Struct('<d')
_S_desired_position_BE = struct.Struct('>d')
def read_desired_position(data, index):
    if index < 0 or index > 0x0fffffff: return None
    res = _project_core(data, 1, ((1, index, _S_desired_position_LE, _S_desired_position_BE, False),))
    return None if res is None else res[0]
_S_commanded_position_LE = struct.Struct('<d')
_S_commanded_position_BE = struct.Struct('>d')
def read_commanded_position(data, index):
    if index < 0 or index > 0x0fffffff: return None
    res = _project_core(data, 1, ((2, index, _S_commanded_position_LE, _S_commanded_position_BE, False),))
    return None if res is None else res[0]
_S_commanded_velocity_LE = struct.Struct('<d')
_S_commanded_velocity_BE = struct.Struct('>d')
def read_commanded_velocity(data, index):
    if index < 0 or index > 0x0fffffff: return None
    res = _project_core(data, 1, ((3, index, _S_commanded_velocity_LE, _S_commanded_velocity_BE, False),))
    return None if res is None else res[0]
_S_commanded_acceleration_LE = struct.Struct('<d')
_S_commanded_acceleration_BE = struct.Struct('>d')
def read_commanded_acceleration(data, index):
    if index < 0 or index > 0x0fffffff: return None
    res = _project_core(data, 1, ((4, index, _S_commanded_acceleration_LE, _S_commanded_acceleration_BE, False),))
    return None if res is None else res[0]
