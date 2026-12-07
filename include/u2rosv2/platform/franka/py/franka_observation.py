"""Bounds-checked observation & sample encoder for franka_msgs/Elbow."""
import struct
_LAYOUT = ((8, 2, 0), (8, 2, 0), (8, 2, 0), (8, 2, 0), (8, 2, 0),)
def _u32(b, off, big):
    return int.from_bytes(b[off:off+4], 'big' if big else 'little')
def project_bytes(data, fmt, wanted, index):
    if index < 0: return None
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
    body = memoryview(data)[prefix:]
    blen = len(body); off = saved = 0; found = None
    for j, (fw, fr, fk) in enumerate(_LAYOUT):
        if fr > 0: count = fr
        elif fr == 0:
            pad = ((4 - (off & 3)) & 3) if cdr else 0
            if pad > blen - off or 4 > blen - off - pad: return None
            off += pad; count = _u32(body, off, big); off += 4
        elif fr == -1: count = saved
        else:
            stride = (-1 - fr) * fw
            if (blen - off) % stride != 0: return None
            count = (blen - off) // fw
        if fw == 0:
            for _ in range(count):
                pad = ((4 - (off & 3)) & 3) if cdr else 0
                if pad > blen - off or 4 > blen - off - pad: return None
                off += pad; slen = _u32(body, off, big); off += 4
                if slen > blen - off or (cdr and (slen == 0 or body[off + slen - 1] != 0)): return None
                off += slen
            continue
        if count == 0: continue
        pad = ((fw - (off & (fw - 1))) & (fw - 1)) if cdr else 0
        if pad > blen - off or count > (blen - off - pad) // fw: return None
        off += pad; base = off; off += count * fw
        if fk == 2:
            saved = _u32(body, base, big)
            if saved > 0x7fffffff: return None
        elif fk == 1:
            for k in range(count * fw):
                if body[base + k] > 1: return None
        if j == wanted and index < count:
            raw = bytes(body[base + index * fw : base + (index + 1) * fw])
            found = raw[::-1] if big else raw
    left = blen - off; exp_tail = (4 - (off & 3)) & 3
    if found is None or (left != 0 and left != tail) or (tail != 0 and tail != exp_tail): return None
    return found
SAMPLE_FRAME = bytes([0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 242, 63, 0, 0, 0, 0, 0, 0, 240, 191, 0, 0, 0, 0, 0, 0, 232, 191, 0, 0, 0, 0, 0, 0, 240, 63, 0, 0, 0, 0, 0, 0, 208, 63, 0, 0, 0, 0, 0, 0, 240, 191, 0, 0, 0, 0, 0, 0, 160, 63, 0, 0, 0, 0, 0, 0, 176, 191, 0, 0, 0, 0, 0, 0, 192, 63, 0, 0, 0, 0, 0, 0, 208, 191])
def encode_sample(): return SAMPLE_FRAME
def read_position(data, index):
    if index < 0 or index > 0x0fffffff: return None
    raw = project_bytes(data, 1, 0, index)
    if raw is None: return None
    v = struct.unpack('<d', raw)[0]
    return v
def read_desired_position(data, index):
    if index < 0 or index > 0x0fffffff: return None
    raw = project_bytes(data, 1, 1, index)
    if raw is None: return None
    v = struct.unpack('<d', raw)[0]
    return v
def read_commanded_position(data, index):
    if index < 0 or index > 0x0fffffff: return None
    raw = project_bytes(data, 1, 2, index)
    if raw is None: return None
    v = struct.unpack('<d', raw)[0]
    return v
def read_commanded_velocity(data, index):
    if index < 0 or index > 0x0fffffff: return None
    raw = project_bytes(data, 1, 3, index)
    if raw is None: return None
    v = struct.unpack('<d', raw)[0]
    return v
def read_commanded_acceleration(data, index):
    if index < 0 or index > 0x0fffffff: return None
    raw = project_bytes(data, 1, 4, index)
    if raw is None: return None
    v = struct.unpack('<d', raw)[0]
    return v
