"""Bounds-checked observation & sample encoder for simulator_pub_msg."""
import struct
_LAYOUT = ((8, 1, 0), (4, 1, 2), (8, -1, 0), (8, -1, 0), (8, 3, 0), (8, 3, 0), (8, 4, 0), (8, 1, 0), (8, 1, 0), (8, 3, 0), (8, 3, 0),)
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
SAMPLE_FRAME = bytes([74, 190, 197, 47, 23, 237, 209, 31, 0, 0, 0, 1, 0, 0, 0, 6, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 191, 192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 208, 0, 0, 0, 0, 0, 0, 63, 232, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])
def encode_sample(): return SAMPLE_FRAME
_S_timestamp_LE = struct.Struct('<q')
_S_timestamp_BE = struct.Struct('>q')
_REQ_timestamp = ((0, 0, _S_timestamp_LE, _S_timestamp_BE, False),)
def read_timestamp(data):
    res = _project_core(data, 2, _REQ_timestamp)
    return None if res is None else res[0]
_S_q_LE = struct.Struct('<d')
_S_q_BE = struct.Struct('>d')
def read_q(data, index):
    if index < 0 or index > 0x0fffffff: return None
    res = _project_core(data, 2, ((2, index, _S_q_LE, _S_q_BE, False),))
    return None if res is None else res[0]
_S_q_dot_LE = struct.Struct('<d')
_S_q_dot_BE = struct.Struct('>d')
def read_q_dot(data, index):
    if index < 0 or index > 0x0fffffff: return None
    res = _project_core(data, 2, ((3, index, _S_q_dot_LE, _S_q_dot_BE, False),))
    return None if res is None else res[0]
_S_lf_touch_LE = struct.Struct('<d')
_S_lf_touch_BE = struct.Struct('>d')
_REQ_lf_touch = ((7, 0, _S_lf_touch_LE, _S_lf_touch_BE, False),)
def read_lf_touch(data):
    res = _project_core(data, 2, _REQ_lf_touch)
    return None if res is None else res[0]
_S_rf_touch_LE = struct.Struct('<d')
_S_rf_touch_BE = struct.Struct('>d')
_REQ_rf_touch = ((8, 0, _S_rf_touch_LE, _S_rf_touch_BE, False),)
def read_rf_touch(data):
    res = _project_core(data, 2, _REQ_rf_touch)
    return None if res is None else res[0]
