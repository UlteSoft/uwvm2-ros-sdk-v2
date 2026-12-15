module UwRosV2PlatformObs
  LAYOUT = [[8, 1, 0], [4, 1, 2], [8, -1, 0], [8, -1, 0], [8, 3, 0], [8, 3, 0], [8, 4, 0], [8, 1, 0], [8, 1, 0], [8, 3, 0], [8, 3, 0]].freeze
  LCM = [0x4a, 0xbe, 0xc5, 0x2f, 0x17, 0xed, 0xd1, 0x1f].freeze
  def self.u32(b, o, big)
    big ? (b[o]*16777216 + b[o+1]*65536 + b[o+2]*256 + b[o+3]) : (b[o] + b[o+1]*256 + b[o+2]*65536 + b[o+3]*16777216)
  end
  def self.valid_utf8?(b, start, slen, forbid_nul)
    i = 0
    while i < slen
      c = b[start + i]
      return false unless c.is_a?(Integer) && c >= 0 && c <= 255
      if c < 0x80
        return false if forbid_nul && c == 0
        i += 1
      elsif c >= 0xc2 && c <= 0xdf
        return false if i + 2 > slen || (b[start + i + 1] & 0xc0) != 0x80
        i += 2
      elsif c >= 0xe0 && c <= 0xef
        return false if i + 3 > slen
        b1 = b[start + i + 1]
        return false if (b1 & 0xc0) != 0x80 || (b[start + i + 2] & 0xc0) != 0x80
        return false if (c == 0xe0 && b1 < 0xa0) || (c == 0xed && b1 >= 0xa0)
        i += 3
      elsif c >= 0xf0 && c <= 0xf4
        return false if i + 4 > slen
        b1 = b[start + i + 1]
        return false if (b1 & 0xc0) != 0x80 || (b[start + i + 2] & 0xc0) != 0x80 || (b[start + i + 3] & 0xc0) != 0x80
        return false if (c == 0xf0 && b1 < 0x90) || (c == 0xf4 && b1 > 0x8f)
        i += 4
      else
        return false
      end
    end
    true
  end
  def self.project_bytes(data, len, fmt, wanted, index, loc = nil)
    return nil unless data.is_a?(Array)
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
      return nil unless fw == 0 || fw == 1 || fw == 2 || fw == 4 || fw == 8
      if fr > 0 then count = fr
      elsif fr == 0
        pad = cdr ? ((4 - (off % 4)) % 4) : 0
        return nil if pad + 4 > blen - off
        off += pad; count = u32(data, prefix + off, big).to_i; off += 4
        return nil if count > 0x7fffffff
      elsif fr == -1 then count = saved
      else
        return nil if fw == 0 || fr < -32767
        stride = (-1 - fr) * fw
        return nil if stride <= 0 || (blen - off) % stride != 0
        count = (blen - off) / fw
      end
      if fw == 0
        count.times do
          pad = cdr ? ((4 - (off % 4)) % 4) : 0
          return nil if pad + 4 > blen - off
          off += pad; slen = u32(data, prefix + off, big).to_i; off += 4
          return nil if slen > blen - off
          if cdr
            return nil if slen == 0 || data[prefix + off + slen - 1] != 0 || !valid_utf8?(data, prefix + off, slen - 1, true)
          elsif !valid_utf8?(data, prefix + off, slen, false)
            return nil
          end
          off += slen
        end
        next
      end
      next if count == 0
      pad = cdr ? ((fw - (off % fw)) % fw) : 0
      return nil if pad > blen - off || count > (blen - off - pad) / fw
      off += pad; base = prefix + off; off += count * fw
      if fk == 2 then return nil if fw != 4; saved = u32(data, base, big).to_i; return nil if saved > 0x7fffffff
      elsif fk == 1 then (count * fw).times { |k| return nil if data[base + k] > 1 }
      end
      if j == wanted && index < count
        slice = data[base + index * fw, fw]
        loc.replace([base + index * fw, big]) if loc
        found = big ? slice.reverse : slice
      end
    end
    left = blen - off; exp = (4 - (off % 4)) % 4
    return nil if found.nil? || left != tail || (tail != 0 && tail != exp)
    found
  end
  SAMPLE = [74, 190, 197, 47, 23, 237, 209, 31, 0, 0, 0, 1, 0, 0, 0, 6, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 191, 192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 208, 0, 0, 0, 0, 0, 0, 63, 232, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0].freeze
end
