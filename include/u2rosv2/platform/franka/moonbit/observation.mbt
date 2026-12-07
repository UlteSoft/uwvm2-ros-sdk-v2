// Bounds-checked MoonBit observation codec for franka
let layout : Array[(Int, Int, Int)] = [(8, 2, 0), (8, 2, 0), (8, 2, 0), (8, 2, 0), (8, 2, 0)]
fn word(b : Array[Int], off : Int, w : Int, big : Bool) -> UInt64 {
  let mut res : UInt64 = 0
  for i = 0; i < w; i = i + 1 {
    let idx = if big { off + w - 1 - i } else { off + i }
    res = res | (b[idx].to_uint64() << (8 * i))
  }
  res
}
pub fn project(data : Array[Int], len : Int, fmt : Int, wanted : Int, index : Int) -> UInt64? {
  if index < 0 { return None }
  let cdr = fmt == 1 || (fmt == 3 && len != 32)
  let mut big = fmt == 2
  let mut prefix = 0
  let mut tail = 0
  if cdr {
    if len < 4 || data[0] != 0 || data[1] > 1 || data[2] != 0 || data[3] > 3 { return None }
    big = data[1] == 0; prefix = 4; tail = data[3]
  } else if fmt == 2 {
    if len < 8 || word(data, 0, 8, true) != 0x4abec52f17edd11fUL { return None }
    prefix = 8
  }
  let body_len = len - prefix
  let mut off = 0
  let mut saved = 0
  let mut val : UInt64 = 0
  let mut found = false
  for j = 0; j < layout.length(); j = j + 1 {
    let (fw, fr, fk) = layout[j]
    let mut count = 0
    if fr > 0 { count = fr } else if fr == 0 {
      let pad = if cdr { (4 - (off & 3)) & 3 } else { 0 }
      if pad > body_len - off { return None }
      off = off + pad
      if 4 > body_len - off { return None }
      count = word(data, prefix + off, 4, big).to_int(); off = off + 4
    } else if fr == -1 { count = saved } else {
      let stride = (-1 - fr) * fw
      if (body_len - off) % stride != 0 { return None }
      count = (body_len - off) / fw
    }
    if fw == 0 {
      for s = 0; s < count; s = s + 1 {
        let pad = if cdr { (4 - (off & 3)) & 3 } else { 0 }
        if pad > body_len - off { return None }
        off = off + pad
        if 4 > body_len - off { return None }
        let slen = word(data, prefix + off, 4, big).to_int(); off = off + 4
        if slen < 0 || slen > body_len - off { return None }
        if cdr && (slen == 0 || data[prefix + off + slen - 1] != 0) { return None }
        off = off + slen
      }
      continue
    }
    if count == 0 { continue }
    let pad = if cdr { (fw - (off & (fw - 1))) & (fw - 1) } else { 0 }
    if pad > body_len - off { return None }
    off = off + pad
    if count > (body_len - off) / fw { return None }
    let base_off = prefix + off
    off = off + count * fw
    if fk == 2 {
      saved = word(data, base_off, 4, big).to_int()
      if saved < 0 { return None }
    } else if fk == 1 {
      for k = 0; k < count * fw; k = k + 1 { if data[base_off + k] > 1 { return None } }
    }
    if j == wanted && index < count {
      val = word(data, base_off + index * fw, fw, big); found = true
    }
  }
  let left = body_len - off
  let exp_tail = (4 - (off & 3)) & 3
  if !found || (left != 0 && left != tail) || (tail != 0 && tail != exp_tail) { return None }
  Some(val)
}
pub let sample_frame : Array[Int] = [0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 242, 63, 0, 0, 0, 0, 0, 0, 240, 191, 0, 0, 0, 0, 0, 0, 232, 191, 0, 0, 0, 0, 0, 0, 240, 63, 0, 0, 0, 0, 0, 0, 208, 63, 0, 0, 0, 0, 0, 0, 240, 191, 0, 0, 0, 0, 0, 0, 160, 63, 0, 0, 0, 0, 0, 0, 176, 191, 0, 0, 0, 0, 0, 0, 192, 63, 0, 0, 0, 0, 0, 0, 208, 191]
pub fn read_bits_position(data : Array[Int], len : Int, index : Int) -> UInt64? {
  if index < 0 || index > 0x0fffffff { return None }
  project(data, len, 1, 0, index)
}
pub fn read_bits_desired_position(data : Array[Int], len : Int, index : Int) -> UInt64? {
  if index < 0 || index > 0x0fffffff { return None }
  project(data, len, 1, 1, index)
}
pub fn read_bits_commanded_position(data : Array[Int], len : Int, index : Int) -> UInt64? {
  if index < 0 || index > 0x0fffffff { return None }
  project(data, len, 1, 2, index)
}
pub fn read_bits_commanded_velocity(data : Array[Int], len : Int, index : Int) -> UInt64? {
  if index < 0 || index > 0x0fffffff { return None }
  project(data, len, 1, 3, index)
}
pub fn read_bits_commanded_acceleration(data : Array[Int], len : Int, index : Int) -> UInt64? {
  if index < 0 || index > 0x0fffffff { return None }
  project(data, len, 1, 4, index)
}
