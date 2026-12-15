// Bounds-checked MoonBit observation codec for hello_robot
let layout : Array[(Int, Int, Int)] = [(4, 1, 0), (4, 1, 0), (4, 1, 0), (2, 1, 0), (1, 1, 0), (1, 1, 0), (1, 1, 0), (1, 1, 0), (4, 1, 0), (4, 1, 0), (4, 1, 0), (4, 1, 0)]
fn word(b : Array[Int], off : Int, w : Int, big : Bool) -> UInt64 {
  match w {
    1 => b[off].to_uint64()
    2 => if big { (b[off].to_uint64() << 8) | b[off + 1].to_uint64() } else { b[off].to_uint64() | (b[off + 1].to_uint64() << 8) }
    4 => if big {
      (b[off].to_uint64() << 24) | (b[off + 1].to_uint64() << 16) | (b[off + 2].to_uint64() << 8) | b[off + 3].to_uint64()
    } else {
      b[off].to_uint64() | (b[off + 1].to_uint64() << 8) | (b[off + 2].to_uint64() << 16) | (b[off + 3].to_uint64() << 24)
    }
    8 => if big {
      (b[off].to_uint64() << 56) | (b[off + 1].to_uint64() << 48) | (b[off + 2].to_uint64() << 40) | (b[off + 3].to_uint64() << 32) |
      (b[off + 4].to_uint64() << 24) | (b[off + 5].to_uint64() << 16) | (b[off + 6].to_uint64() << 8) | b[off + 7].to_uint64()
    } else {
      b[off].to_uint64() | (b[off + 1].to_uint64() << 8) | (b[off + 2].to_uint64() << 16) | (b[off + 3].to_uint64() << 24) |
      (b[off + 4].to_uint64() << 32) | (b[off + 5].to_uint64() << 40) | (b[off + 6].to_uint64() << 48) | (b[off + 7].to_uint64() << 56)
    }
    _ => 0UL
  }
}
fn valid_utf8(b : Array[Int], start : Int, slen : Int, forbid_nul : Bool) -> Bool {
  let mut i = 0
  while i < slen {
    let c = b[start + i]
    if c < 0 || c > 255 { return false }
    if c < 0x80 {
      if forbid_nul && c == 0 { return false }
      i = i + 1
    } else if c >= 0xc2 && c <= 0xdf {
      if i + 2 > slen || (b[start + i + 1] & 0xc0) != 0x80 { return false }
      i = i + 2
    } else if c >= 0xe0 && c <= 0xef {
      if i + 3 > slen { return false }
      let b1 = b[start + i + 1]
      if (b1 & 0xc0) != 0x80 || (b[start + i + 2] & 0xc0) != 0x80 { return false }
      if (c == 0xe0 && b1 < 0xa0) || (c == 0xed && b1 >= 0xa0) { return false }
      i = i + 3
    } else if c >= 0xf0 && c <= 0xf4 {
      if i + 4 > slen { return false }
      let b1 = b[start + i + 1]
      if (b1 & 0xc0) != 0x80 || (b[start + i + 2] & 0xc0) != 0x80 || (b[start + i + 3] & 0xc0) != 0x80 { return false }
      if (c == 0xf0 && b1 < 0x90) || (c == 0xf4 && b1 > 0x8f) { return false }
      i = i + 4
    } else { return false }
  }
  true
}
fn project_at(data : Array[Int], len : Int, fmt : Int, wanted : Int, index : Int) -> (UInt64, Int, Bool)? {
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
  let mut position = 0
  for j = 0; j < layout.length(); j = j + 1 {
    let (fw, fr, fk) = layout[j]
    if fw != 0 && fw != 1 && fw != 2 && fw != 4 && fw != 8 { return None }
    let mut count = 0
    if fr > 0 { count = fr } else if fr == 0 {
      let pad = if cdr { (4 - (off & 3)) & 3 } else { 0 }
      if pad > body_len - off { return None }
      off = off + pad
      if 4 > body_len - off { return None }
      let cw = word(data, prefix + off, 4, big); off = off + 4
      if cw > 0x7fffffffUL { return None }
      count = cw.to_int()
    } else if fr == -1 { count = saved } else {
      if fw == 0 || fr == -32768 { return None }
      let stride = (-1 - fr) * fw
      if stride <= 0 || (body_len - off) % stride != 0 { return None }
      count = (body_len - off) / fw
    }
    if fw == 0 {
      for s = 0; s < count; s = s + 1 {
        let pad = if cdr { (4 - (off & 3)) & 3 } else { 0 }
        if pad > body_len - off { return None }
        off = off + pad
        if 4 > body_len - off { return None }
        let sw = word(data, prefix + off, 4, big); off = off + 4
        if sw > (body_len - off).to_uint64() { return None }
        let slen = sw.to_int()
        if cdr {
          if slen == 0 || data[prefix + off + slen - 1] != 0 { return None }
          if !valid_utf8(data, prefix + off, slen - 1, true) { return None }
        } else if !valid_utf8(data, prefix + off, slen, false) { return None }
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
      if fw != 4 { return None }
      let sw = word(data, base_off, 4, big)
      if sw > 0x7fffffffUL { return None }
      saved = sw.to_int()
    } else if fk == 1 {
      for k = 0; k < count * fw; k = k + 1 { if data[base_off + k] > 1 { return None } }
    }
    if j == wanted && index < count {
      val = word(data, base_off + index * fw, fw, big); found = true
      position = base_off + index * fw
    }
  }
  let left = body_len - off
  let exp_tail = (4 - (off & 3)) & 3
  if !found || left != tail || (tail != 0 && tail != exp_tail) { return None }
  Some((val, position, big))
}
pub fn project(data : Array[Int], len : Int, fmt : Int, wanted : Int, index : Int) -> UInt64? {
  match project_at(data, len, fmt, wanted, index) {
    Some((bits, _, _)) => Some(bits)
    None => None
  }
}
pub fn recode_observation(data : Array[Int], reading : Int, bits : UInt64) -> Array[Int]? {
  if reading < -1 || reading >= 5 { return None }
  let n = data.length()
  for i = 0; i < n; i = i + 1 { if data[i] < 0 || data[i] > 255 { return None } }
  let dst = data.copy()
  match project_at(data, n, 0, 0, 0) {
    None => return None
    Some((_, pos, big)) => if reading == 0 {
      if bits > 4294967295UL { return None }
      for k = 0; k < 4; k = k + 1 {
        let j = if big { 3 - k } else { k }
        dst[pos + j] = ((bits >> (k * 8)) & 255UL).to_int()
      }
    }
  }
  match project_at(data, n, 0, 2, 0) {
    None => return None
    Some((_, pos, big)) => if reading == 1 {
      if bits > 4294967295UL { return None }
      for k = 0; k < 4; k = k + 1 {
        let j = if big { 3 - k } else { k }
        dst[pos + j] = ((bits >> (k * 8)) & 255UL).to_int()
      }
    }
  }
  match project_at(data, n, 0, 3, 0) {
    None => return None
    Some((_, pos, big)) => if reading == 2 {
      if bits > 65535UL { return None }
      for k = 0; k < 2; k = k + 1 {
        let j = if big { 1 - k } else { k }
        dst[pos + j] = ((bits >> (k * 8)) & 255UL).to_int()
      }
    }
  }
  match project_at(data, n, 0, 8, 0) {
    None => return None
    Some((_, pos, big)) => if reading == 3 {
      if bits > 4294967295UL { return None }
      for k = 0; k < 4; k = k + 1 {
        let j = if big { 3 - k } else { k }
        dst[pos + j] = ((bits >> (k * 8)) & 255UL).to_int()
      }
    }
  }
  match project_at(data, n, 0, 10, 0) {
    None => return None
    Some((_, pos, big)) => if reading == 4 {
      if bits > 4294967295UL { return None }
      for k = 0; k < 4; k = k + 1 {
        let j = if big { 3 - k } else { k }
        dst[pos + j] = ((bits >> (k * 8)) & 255UL).to_int()
      }
    }
  }
  Some(dst)
}
pub let sample_frame : Array[Int] = [0, 0, 0, 63, 0, 0, 0, 0, 0, 0, 24, 65, 136, 255, 0, 0, 0, 0, 1, 2, 0, 0, 0, 0, 0, 0, 120, 86, 52, 18, 0, 0, 0, 0]
pub fn read_bits_ax(data : Array[Int], len : Int) -> UInt64? {
  project(data, len, 0, 0, 0)
}
pub fn read_bits_az(data : Array[Int], len : Int) -> UInt64? {
  project(data, len, 0, 2, 0)
}
pub fn read_bits_a0(data : Array[Int], len : Int) -> UInt64? {
  project(data, len, 0, 3, 0)
}
pub fn read_bits_single_tap_count(data : Array[Int], len : Int) -> UInt64? {
  project(data, len, 0, 8, 0)
}
pub fn read_bits_timestamp(data : Array[Int], len : Int) -> UInt64? {
  project(data, len, 0, 10, 0)
}
