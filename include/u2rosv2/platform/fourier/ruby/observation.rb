module UwRosV2PlatformObs
  LAYOUT = [[8, 1, 0], [4, 1, 2], [8, -1, 0], [8, -1, 0], [8, 3, 0], [8, 3, 0], [8, 4, 0], [8, 1, 0], [8, 1, 0], [8, 3, 0], [8, 3, 0]].freeze
  LCM = [0x4a, 0xbe, 0xc5, 0x2f, 0x17, 0xed, 0xd1, 0x1f].freeze
  def self.u32(b, o, big)
    big ? (b[o]*16777216 + b[o+1]*65536 + b[o+2]*256 + b[o+3]) : (b[o] + b[o+1]*256 + b[o+2]*65536 + b[o+3]*16777216)
  end
  def self.project_bytes(data, len, fmt, wanted, index)
    return nil if index < 0 || len < 0 || len > data.length
    cdr = (fmt == 1) || (fmt == 3 && len != 32)
    big = (fmt == 2); prefix = 0; tail = 0
    if cdr
      return nil if len < 4 || data[0] != 0 || data[1] > 1 || data[2] != 0 || data[3] > 3
      big = (data[1] == 0); prefix = 4; tail = data[3]
    elsif fmt == 2
      return nil if len < 8 || data[0, 8] != LCM
      prefix = 8
    end
    blen = len - prefix; off = 0; saved = 0; found = nil
    LAYOUT.each_with_index do |f, j|
      fw, fr, fk = f; count = 0
      if fr > 0 then count = fr
      elsif fr == 0
        pad = cdr ? ((4 - (off % 4)) % 4) : 0
        return nil if pad + 4 > blen - off
        off += pad; count = u32(data, prefix + off, big).to_i; off += 4
      elsif fr == -1 then count = saved
      else
        stride = (-1 - fr) * fw
        return nil if (blen - off) % stride != 0
        count = (blen - off) / fw
      end
      if fw == 0
        count.times do
          pad = cdr ? ((4 - (off % 4)) % 4) : 0
          return nil if pad + 4 > blen - off
          off += pad; slen = u32(data, prefix + off, big).to_i; off += 4
          return nil if slen > blen - off || (cdr && (slen == 0 || data[prefix + off + slen - 1] != 0))
          off += slen
        end
        next
      end
      next if count == 0
      pad = cdr ? ((fw - (off % fw)) % fw) : 0
      return nil if pad > blen - off || count > (blen - off - pad) / fw
      off += pad; base = prefix + off; off += count * fw
      if fk == 2 then saved = u32(data, base, big).to_i
      elsif fk == 1 then (count * fw).times { |k| return nil if data[base + k] > 1 }
      end
      if j == wanted && index < count
        slice = data[base + index * fw, fw]
        found = big ? slice.reverse : slice
      end
    end
    left = blen - off; exp = (4 - (off % 4)) % 4
    return nil if found.nil? || (left != 0 && left != tail) || (tail != 0 && tail != exp)
    found
  end
  SAMPLE = [74, 190, 197, 47, 23, 237, 209, 31, 0, 0, 0, 1, 0, 0, 0, 6, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 191, 192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 208, 0, 0, 0, 0, 0, 0, 63, 232, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0].freeze
end
