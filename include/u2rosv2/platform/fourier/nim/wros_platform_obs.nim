# Bounds-checked observation module for fourier
const layout = [(8, 1, 0), (4, 1, 2), (8, -1, 0), (8, -1, 0), (8, 3, 0), (8, 3, 0), (8, 4, 0), (8, 1, 0), (8, 1, 0), (8, 3, 0), (8, 3, 0)]
proc word(b: openArray[byte], off, w: int, big: bool): uint64 =
  case w:
  of 1: result = uint64(b[off])
  of 2:
    result = if big: (uint64(b[off]) shl 8) or uint64(b[off+1]) else: uint64(b[off]) or (uint64(b[off+1]) shl 8)
  of 4:
    result = if big: (uint64(b[off]) shl 24) or (uint64(b[off+1]) shl 16) or (uint64(b[off+2]) shl 8) or uint64(b[off+3]) else: uint64(b[off]) or (uint64(b[off+1]) shl 8) or (uint64(b[off+2]) shl 16) or (uint64(b[off+3]) shl 24)
  of 8:
    result = if big: (uint64(b[off]) shl 56) or (uint64(b[off+1]) shl 48) or (uint64(b[off+2]) shl 40) or (uint64(b[off+3]) shl 32) or (uint64(b[off+4]) shl 24) or (uint64(b[off+5]) shl 16) or (uint64(b[off+6]) shl 8) or uint64(b[off+7]) else: uint64(b[off]) or (uint64(b[off+1]) shl 8) or (uint64(b[off+2]) shl 16) or (uint64(b[off+3]) shl 24) or (uint64(b[off+4]) shl 32) or (uint64(b[off+5]) shl 40) or (uint64(b[off+6]) shl 48) or (uint64(b[off+7]) shl 56)
  else: result = 0'u64
proc validUtf8(b: openArray[byte], start, slen: int, forbidNul: bool): bool =
  var i = 0
  while i < slen:
    let c = b[start + i]
    if c < 0x80'u8:
      if forbidNul and c == 0'u8: return false
      i += 1
    elif c >= 0xc2'u8 and c <= 0xdf'u8:
      if i + 2 > slen or (b[start + i + 1] and 0xc0'u8) != 0x80'u8: return false
      i += 2
    elif c >= 0xe0'u8 and c <= 0xef'u8:
      if i + 3 > slen: return false
      let b1 = b[start + i + 1]
      if (b1 and 0xc0'u8) != 0x80'u8 or (b[start + i + 2] and 0xc0'u8) != 0x80'u8: return false
      if (c == 0xe0'u8 and b1 < 0xa0'u8) or (c == 0xed'u8 and b1 >= 0xa0'u8): return false
      i += 3
    elif c >= 0xf0'u8 and c <= 0xf4'u8:
      if i + 4 > slen: return false
      let b1 = b[start + i + 1]
      if (b1 and 0xc0'u8) != 0x80'u8 or (b[start + i + 2] and 0xc0'u8) != 0x80'u8 or (b[start + i + 3] and 0xc0'u8) != 0x80'u8: return false
      if (c == 0xf0'u8 and b1 < 0x90'u8) or (c == 0xf4'u8 and b1 > 0x8f'u8): return false
      i += 4
    else: return false
  return true
proc project*(data: openArray[byte], fmt, wanted, index: int, resOut: var uint64, position: ptr int = nil): bool =
  if index < 0: return false
  let cdr = (fmt == 1) or (fmt == 3 and data.len != 32)
  var big = (fmt == 2)
  var prefix = 0
  var tail = 0
  if cdr:
    if data.len < 4 or data[0] != 0 or data[1] > 1 or data[2] != 0 or data[3] > 3: return false
    big = (data[1] == 0); prefix = 4; tail = int(data[3])
  elif fmt == 2:
    if data.len < 8 or word(data, 0, 8, true) != 0x4abec52f17edd11f'u64: return false
    prefix = 8
  let bodyLen = data.len - prefix
  var off = 0
  var saved = 0
  var val = 0'u64
  var found = false
  for j in 0 ..< layout.len:
    let (fw, fr, fk) = layout[j]
    if fw != 0 and fw != 1 and fw != 2 and fw != 4 and fw != 8: return false
    var count = 0
    if fr > 0: count = fr
    elif fr == 0:
      let pad = if cdr: (4 - (off and 3)) and 3 else: 0
      if pad > bodyLen - off: return false
      off += pad
      if 4 > bodyLen - off: return false
      let cu = word(data, prefix + off, 4, big); off += 4
      if cu > 0x7fffffff'u64: return false
      count = int(cu)
    elif fr == -1: count = saved
    else:
      if fw == 0 or fr == -32768: return false
      let stride = (-1 - fr) * fw
      if stride <= 0 or (bodyLen - off) mod stride != 0: return false
      count = (bodyLen - off) div fw
    if fw == 0:
      for _ in 0 ..< count:
        let pad = if cdr: (4 - (off and 3)) and 3 else: 0
        if pad > bodyLen - off: return false
        off += pad
        if 4 > bodyLen - off: return false
        let su = word(data, prefix + off, 4, big); off += 4
        if su > uint64(bodyLen - off): return false
        let slen = int(su)
        if cdr:
          if slen == 0 or data[prefix + off + slen - 1] != 0: return false
          if not validUtf8(data, prefix + off, slen - 1, true): return false
        elif not validUtf8(data, prefix + off, slen, false): return false
        off += slen
      continue
    if count == 0: continue
    let pad = if cdr: (fw - (off and (fw - 1))) and (fw - 1) else: 0
    if pad > bodyLen - off: return false
    off += pad
    if count > (bodyLen - off) div fw: return false
    let baseOff = prefix + off
    off += count * fw
    if fk == 2:
      if fw != 4: return false
      let sc = word(data, baseOff, 4, big)
      if sc > 0x7fffffff'u64: return false
      saved = int(sc)
    elif fk == 1:
      for k in 0 ..< count * fw:
        if data[baseOff + k] > 1: return false
    if j == wanted and index < count:
      val = word(data, baseOff + index * fw, fw, big); found = true
      if position != nil: position[] = baseOff + index * fw
  let left = bodyLen - off
  let expTail = (4 - (off and 3)) and 3
  if not found or left != tail or (tail != 0 and tail != expTail): return false
  resOut = val; return true
const sampleFrame* = [0x4a'u8, 0xbe'u8, 0xc5'u8, 0x2f'u8, 0x17'u8, 0xed'u8, 0xd1'u8, 0x1f'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x06'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x02'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0xbf'u8, 0xc0'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x3f'u8, 0xe0'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x3f'u8, 0xd0'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x3f'u8, 0xe8'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8]
proc read_timestamp*(data: openArray[byte], outVal: var int64, position: ptr int = nil): bool =
  if false: return false
  var bits = 0'u64
  if not project(data, 2, 0, 0, bits, position): return false
  outVal = cast[int64](bits)
  return true
proc read_q*(data: openArray[byte], index: int, outVal: var float64, position: ptr int = nil): bool =
  if index < 0 or index > 0x0fffffff: return false
  var bits = 0'u64
  if not project(data, 2, 2, index, bits, position): return false
  outVal = cast[float64](bits)
  return true
proc read_q_dot*(data: openArray[byte], index: int, outVal: var float64, position: ptr int = nil): bool =
  if index < 0 or index > 0x0fffffff: return false
  var bits = 0'u64
  if not project(data, 2, 3, index, bits, position): return false
  outVal = cast[float64](bits)
  return true
proc read_lf_touch*(data: openArray[byte], outVal: var float64, position: ptr int = nil): bool =
  if false: return false
  var bits = 0'u64
  if not project(data, 2, 7, 0, bits, position): return false
  outVal = cast[float64](bits)
  return true
proc read_rf_touch*(data: openArray[byte], outVal: var float64, position: ptr int = nil): bool =
  if false: return false
  var bits = 0'u64
  if not project(data, 2, 8, 0, bits, position): return false
  outVal = cast[float64](bits)
  return true
