//! Internal cursor shared by the selected no_std platform crate.
#[derive(Clone, Copy)]
pub struct Field(pub u8, pub i16, pub u8);

struct Cursor<'a> {
    data: &'a [u8],
    pos: usize,
    cdr: bool,
    big: bool,
}

#[inline(always)]
fn word(data: &[u8], big: bool) -> u64 {
    match data.len() {
        1 => u64::from(data[0]),
        2 => {
            let b = [data[0], data[1]];
            u64::from(if big { u16::from_be_bytes(b) } else { u16::from_le_bytes(b) })
        }
        4 => {
            let b = [data[0], data[1], data[2], data[3]];
            u64::from(if big { u32::from_be_bytes(b) } else { u32::from_le_bytes(b) })
        }
        8 => {
            let b = [data[0], data[1], data[2], data[3], data[4], data[5], data[6], data[7]];
            if big { u64::from_be_bytes(b) } else { u64::from_le_bytes(b) }
        }
        _ => {
            let mut value = 0;
            for (i, &byte) in data.iter().enumerate() {
                let shift = if big { data.len() - 1 - i } else { i };
                value |= u64::from(byte) << (8 * shift);
            }
            value
        }
    }
}

#[inline(always)]
fn valid_utf8(s: &[u8], forbid_nul: bool) -> bool {
    (!forbid_nul || !s.contains(&0)) && core::str::from_utf8(s).is_ok()
}

impl<'a> Cursor<'a> {
    fn take(&mut self, count: usize, width: usize) -> Option<&'a [u8]> {
        let pad = if self.cdr { self.pos.wrapping_neg() & (width - 1) } else { 0 };
        let start = self.pos.checked_add(pad)?;
        let end = start.checked_add(count.checked_mul(width)?)?;
        let result = self.data.get(start..end)?;
        self.pos = end;
        Some(result)
    }

    fn count(&mut self) -> Option<usize> {
        let bytes = self.take(1, 4)?;
        Some(word(bytes, self.big) as usize)
    }

    fn strings(&mut self, count: usize) -> Option<()> {
        if count > (self.data.len() - self.pos) / 4 { return None; }
        for _ in 0..count {
            let size = self.count()?;
            let bytes = self.take(size, 1)?;
            if self.cdr {
                if bytes.last() != Some(&0) || !valid_utf8(&bytes[..bytes.len() - 1], true) {
                    return None;
                }
            } else if !valid_utf8(bytes, false) {
                return None;
            }
        }
        Some(())
    }
}

/// Fixed widths, ROS counted sequences/strings, or the vendor's declared packed array (single-pass batch).
pub fn project_batch(
    data: &[u8],
    format: u8,
    fields: &[Field],
    reqs: &[(usize, usize)],
    results: &mut [u64],
) -> bool {
    project_batch_at(data, format, fields, reqs, results, None)
}

pub fn project_batch_at(
    data: &[u8],
    format: u8,
    fields: &[Field],
    reqs: &[(usize, usize)],
    results: &mut [u64],
    mut positions: Option<&mut [usize]>,
) -> bool {
    if matches!(&positions, Some(p) if p.len() < reqs.len()) { return false; }
    if results.len() < reqs.len() { return false; }
    let cdr = format == 1 || (format == 3 && data.len() != 32);
    let (bytes, big, tail) = if cdr {
        let Some(hdr) = data.get(..4) else { return false; };
        if hdr[0] != 0 || hdr[1] > 1 || hdr[2] != 0 || hdr[3] > 3 { return false; }
        (&data[4..], hdr[1] == 0, usize::from(hdr[3]))
    } else if format == 2 {
        let Some(hdr) = data.get(..8) else { return false; };
        if hdr != &0x4abec52f17edd11fu64.to_be_bytes()[..] { return false; }
        (&data[8..], true, 0)
    } else {
        (data, false, 0)
    };
    let mut is_sorted = true;
    for w in reqs.windows(2) {
        if w[1].0 < w[0].0 {
            is_sorted = false;
            break;
        }
    }
    let mut r = Cursor { data: bytes, pos: 0, cdr, big };
    let mut saved = 0;
    let mut found_total = 0usize;
    let mut q_cursor = 0usize;
    for (j, &Field(width, repeat, kind)) in fields.iter().enumerate() {
        if !matches!(width, 0 | 1 | 2 | 4 | 8) { return false; }
        let width = usize::from(width);
        let count = match repeat {
            1.. => repeat as usize,
            0 => {
                let Some(c) = r.count() else { return false; };
                c
            }
            -1 => saved,
            _ => {
                if width == 0 || repeat == i16::MIN { return false; }
                let remaining = r.data.len() - r.pos;
                let stride = (-1 - i32::from(repeat)) as usize * width;
                if stride == 0 || remaining % stride != 0 { return false; }
                remaining / width
            }
        };
        if width == 0 {
            if r.strings(count).is_none() { return false; }
        } else if count != 0 {
            let base = data.len() - bytes.len();
            let Some(bytes) = r.take(count, width) else { return false; };
            let at = base + r.pos - bytes.len();
            if kind == 2 {
                if width != 4 { return false; }
                saved = word(bytes, big) as usize;
                if saved > i32::MAX as usize { return false; }
            } else if kind == 1 && bytes.iter().any(|&v| v > 1) {
                return false;
            }
            if is_sorted {
                while q_cursor < reqs.len() && reqs[q_cursor].0 < j { q_cursor += 1; }
                while q_cursor < reqs.len() && reqs[q_cursor].0 == j {
                    let index = reqs[q_cursor].1;
                    if index < count {
                        let start = index * width;
                        results[q_cursor] = word(&bytes[start..start + width], big);
                        if let Some(pos) = &mut positions { pos[q_cursor] = at + start; }
                        found_total += 1;
                    }
                    q_cursor += 1;
                }
            } else {
                for (q, &(wanted, index)) in reqs.iter().enumerate() {
                    if wanted == j && index < count {
                        let start = index * width;
                        results[q] = word(&bytes[start..start + width], big);
                        if let Some(pos) = &mut positions { pos[q] = at + start; }
                        found_total += 1;
                    }
                }
            }
        }
    }
    let left = bytes.len() - r.pos;
    if found_total != reqs.len() || left != tail || (tail != 0 && tail != (r.pos.wrapping_neg() & 3)) {
        return false;
    }
    true
}

/// Fixed widths, ROS counted sequences/strings, or the vendor's declared packed array.
pub fn project(data: &[u8], format: u8, fields: &[Field], wanted: usize, index: usize) -> Option<u64> {
    let mut res = [0u64; 1];
    if project_batch(data, format, fields, &[(wanted, index)], &mut res) {
        Some(res[0])
    } else {
        None
    }
}
