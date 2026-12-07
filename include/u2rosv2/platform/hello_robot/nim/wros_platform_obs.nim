# Bounds-checked observation module for hello_robot
const layout = [(4, 1, 0), (4, 1, 0), (4, 1, 0), (2, 1, 0), (1, 1, 0), (1, 1, 0), (1, 1, 0), (1, 1, 0), (4, 1, 0), (4, 1, 0), (4, 1, 0), (4, 1, 0)]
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
const sampleFrame* = [0x00'u8, 0x00'u8, 0x00'u8, 0x3f'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x18'u8, 0x41'u8, 0x88'u8, 0xff'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x01'u8, 0x02'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x78'u8, 0x56'u8, 0x34'u8, 0x12'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8]
proc read_ax*(data: openArray[byte], outVal: var float32): bool =
  if false: return false
  var bits = 0'u64
  if not project(data, 0, 0, 0, bits): return false
  outVal = cast[float32](uint32(bits))
  return true
proc read_az*(data: openArray[byte], outVal: var float32): bool =
  if false: return false
  var bits = 0'u64
  if not project(data, 0, 2, 0, bits): return false
  outVal = cast[float32](uint32(bits))
  return true
proc read_a0*(data: openArray[byte], outVal: var int16): bool =
  if false: return false
  var bits = 0'u64
  if not project(data, 0, 3, 0, bits): return false
  outVal = cast[int16](bits)
  return true
proc read_single_tap_count*(data: openArray[byte], outVal: var uint32): bool =
  if false: return false
  var bits = 0'u64
  if not project(data, 0, 8, 0, bits): return false
  outVal = cast[uint32](bits)
  return true
proc read_timestamp*(data: openArray[byte], outVal: var uint32): bool =
  if false: return false
  var bits = 0'u64
  if not project(data, 0, 10, 0, bits): return false
  outVal = cast[uint32](bits)
  return true
