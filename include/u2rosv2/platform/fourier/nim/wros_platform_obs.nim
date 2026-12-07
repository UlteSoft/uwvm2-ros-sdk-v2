# Bounds-checked observation module for fourier
const layout = [(8, 1, 0), (4, 1, 2), (8, -1, 0), (8, -1, 0), (8, 3, 0), (8, 3, 0), (8, 4, 0), (8, 1, 0), (8, 1, 0), (8, 3, 0), (8, 3, 0)]
proc word(b: openArray[byte], off, w: int, big: bool): uint64 =
  for i in 0 ..< w:
    let idx = if big: off + w - 1 - i else: off + i
    result = result or (uint64(b[idx]) shl (8 * i))
proc project*(data: openArray[byte], fmt, wanted, index: int, resOut: var uint64): bool =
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
    var count = 0
    if fr > 0: count = fr
    elif fr == 0:
      let pad = if cdr: (4 - (off and 3)) and 3 else: 0
      if pad > bodyLen - off: return false
      off += pad
      if 4 > bodyLen - off: return false
      count = int(word(data, prefix + off, 4, big)); off += 4
    elif fr == -1: count = saved
    else:
      let stride = (-1 - fr) * fw
      if (bodyLen - off) mod stride != 0: return false
      count = (bodyLen - off) div fw
    if fw == 0:
      for _ in 0 ..< count:
        let pad = if cdr: (4 - (off and 3)) and 3 else: 0
        if pad > bodyLen - off: return false
        off += pad
        if 4 > bodyLen - off: return false
        let slen = int(word(data, prefix + off, 4, big)); off += 4
        if slen < 0 or slen > bodyLen - off: return false
        if cdr and (slen == 0 or data[prefix + off + slen - 1] != 0): return false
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
      saved = int(word(data, baseOff, 4, big))
      if saved < 0 or saved > 0x7fffffff: return false
    elif fk == 1:
      for k in 0 ..< count * fw:
        if data[baseOff + k] > 1: return false
    if j == wanted and index < count:
      val = word(data, baseOff + index * fw, fw, big); found = true
  let left = bodyLen - off
  let expTail = (4 - (off and 3)) and 3
  if not found or (left != 0 and left != tail) or (tail != 0 and tail != expTail): return false
  resOut = val; return true
const sampleFrame* = [0x4a'u8, 0xbe'u8, 0xc5'u8, 0x2f'u8, 0x17'u8, 0xed'u8, 0xd1'u8, 0x1f'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x06'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x02'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0xbf'u8, 0xc0'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x3f'u8, 0xe0'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x3f'u8, 0xd0'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x3f'u8, 0xe8'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8]
proc read_timestamp*(data: openArray[byte], outVal: var int64): bool =
  if false: return false
  var bits = 0'u64
  if not project(data, 2, 0, 0, bits): return false
  outVal = cast[int64](bits)
  return true
proc read_q*(data: openArray[byte], index: int, outVal: var float64): bool =
  if index < 0 or index > 0x0fffffff: return false
  var bits = 0'u64
  if not project(data, 2, 2, index, bits): return false
  outVal = cast[float64](bits)
  return true
proc read_q_dot*(data: openArray[byte], index: int, outVal: var float64): bool =
  if index < 0 or index > 0x0fffffff: return false
  var bits = 0'u64
  if not project(data, 2, 3, index, bits): return false
  outVal = cast[float64](bits)
  return true
proc read_lf_touch*(data: openArray[byte], outVal: var float64): bool =
  if false: return false
  var bits = 0'u64
  if not project(data, 2, 7, 0, bits): return false
  outVal = cast[float64](bits)
  return true
proc read_rf_touch*(data: openArray[byte], outVal: var float64): bool =
  if false: return false
  var bits = 0'u64
  if not project(data, 2, 8, 0, bits): return false
  outVal = cast[float64](bits)
  return true
