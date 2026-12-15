module WrosRobotState
  MAX_PACKET_BYTES = 15_380
  WDO1_PROFILE = 3_556_486_060
  WDO1_SIZE = 872
  WRS1_NAME_RE = /\A[A-Za-z0-9_.\-\/]+\z/.freeze

  WDO1_FIELDS = [
    [:base_translation, 3],
    [:base_orientation, 4],
    [:base_linear_velocity, 3],
    [:base_angular_velocity, 3],
    [:imu_orientation, 4],
    [:imu_angular_velocity, 3],
    [:imu_linear_acceleration, 3],
    [:imu_magnetic_field, 3],
    [:motor_position, 20],
    [:motor_velocity, 20],
    [:motor_torque, 20],
    [:joint_position, 10],
    [:joint_velocity, 10]
  ].freeze

  SYM_KEYS = %i[
    kind profile stamp_ns sec nanosec frame_id name position velocity effort
    time error battery_charge base_translation base_orientation
    base_linear_velocity base_angular_velocity imu_orientation
    imu_angular_velocity imu_linear_acceleration imu_magnetic_field
    motor_position motor_velocity motor_torque joint_position joint_velocity
  ].each_with_object({}) { |sym, map| map[sym.to_s.freeze] = sym }.freeze

  FALLBACK = proc { |h, k| (s = SYM_KEYS[k]) && h.key?(s) ? h[s] : nil }.freeze

  private_constant :MAX_PACKET_BYTES, :WDO1_PROFILE, :WDO1_SIZE, :WRS1_NAME_RE,
                   :WDO1_FIELDS, :SYM_KEYS, :FALLBACK

  # BEGIN registered profiles
  PROFILE_MAGIC = {
    11657121 => 'WRS1',
    27947538 => 'WRS1',
    188735780 => 'WRS1',
    232052321 => 'WRS1',
    244422447 => 'WRS1',
    445272595 => 'WRS1',
    448388385 => 'WRS1',
    477655819 => 'WRS1',
    637135452 => 'WRS1',
    659928178 => 'WRS1',
    668058368 => 'WRS1',
    789176167 => 'WRS1',
    955218943 => 'WRS1',
    1004269330 => 'WRS1',
    1021567774 => 'WRS1',
    1092700045 => 'WRS1',
    1178636763 => 'WRS1',
    1191587145 => 'WRS1',
    1213889200 => 'WRS1',
    1265040993 => 'WRS1',
    1292898139 => 'WRS1',
    1347319495 => 'WRS1',
    1460301915 => 'WRS1',
    1498712297 => 'WRS1',
    1599367481 => 'WRJ1',
    1638869661 => 'WRS1',
    1679239623 => 'WRS1',
    1716719503 => 'WRS1',
    1935638617 => 'WRS1',
    1979200439 => 'WRS1',
    2018360458 => 'WRS1',
    2023009382 => 'WRS1',
    2090083898 => 'WRS1',
    2090993658 => 'WRS1',
    2162894087 => 'WRS1',
    2174055388 => 'WRJ1',
    2342538221 => 'WRS1',
    2401899530 => 'WRS1',
    2402140300 => 'WRS1',
    2500175152 => 'WRS1',
    2537670725 => 'WRS1',
    2597342363 => 'WRS1',
    2598258370 => 'WRS1',
    2650875768 => 'WRS1',
    2712505726 => 'WRS1',
    2802919495 => 'WRS1',
    2814032727 => 'WRS1',
    2826831334 => 'WRS1',
    2927879605 => 'WRS1',
    2930776338 => 'WRS1',
    2982726094 => 'WRS1',
    3076383894 => 'WRS1',
    3095683715 => 'WRS1',
    3152253907 => 'WRS1',
    3180640539 => 'WRS1',
    3233407244 => 'WRS1',
    3285079776 => 'WRS1',
    3300575982 => 'WRS1',
    3329013418 => 'WRS1',
    3353640779 => 'WRS1',
    3368375111 => 'WRS1',
    3450802936 => 'WRS1',
    3556486060 => 'WDO1',
    3690860177 => 'WRS1',
    3746373025 => 'WRS1',
    3753413759 => 'WRS1',
    3767258524 => 'WRS1',
    3805699709 => 'WRS1',
    3813672514 => 'WRS1',
    3859655637 => 'WRS1',
    3985133563 => 'WRJ1',
    3998976461 => 'WRS1',
    4014886885 => 'WRS1',
    4051599970 => 'WRS1',
    4076195772 => 'WRS1',
    4089617744 => 'WRS1',
    4130730895 => 'WRS1',
    4174078940 => 'WRS1',
    4284136345 => 'WRS1',
    4291098014 => 'WRJ1',
  }.freeze
  # END registered profiles

  class << self
    def decode_state(bytes, expected_profile_id)
      return nil unless bytes.is_a?(String)
      return nil unless expected_profile_id.is_a?(Integer) &&
                        expected_profile_id >= 1 &&
                        expected_profile_id <= 0xFFFFFFFF

      buf = bytes.b
      len = buf.bytesize
      return nil if len < 20 || len > MAX_PACKET_BYTES

      magic, key = buf.byteslice(0, 8).unpack('a4V')
      return nil unless key == expected_profile_id && PROFILE_MAGIC[key] == magic

      case magic
      when 'WRS1'
        decode_wrs1(buf, len, expected_profile_id)
      when 'WRJ1'
        decode_wrj1(buf, len, expected_profile_id)
      when 'WDO1'
        decode_wdo1(buf, len, expected_profile_id)
      end
    end

    private

    def finalize_hash(hash)
      hash.default_proc = FALLBACK
      hash
    end

    def decode_utf8_no_nul(buf, off, size)
      str = buf.byteslice(off, size)
      str.force_encoding(Encoding::UTF_8)
      return nil if !str.valid_encoding? || str.include?("\0")

      str
    end

    def decode_wrs1(buf, len, profile)
      count, flags = buf.byteslice(16, 4).unpack('vv')
      return nil if count < 1 || count > 128 || flags > 3

      has_vel = (flags & 1) != 0
      has_eff = (flags & 2) != 0
      floats_per_joint = 1 + (has_vel ? 1 : 0) + (has_eff ? 1 : 0)
      width = 8 * floats_per_joint

      name = []
      position = []
      velocity = []
      effort = []
      prev = nil
      off = 20

      count.times do
        return nil if off >= len

        n = buf.getbyte(off)
        off += 1
        return nil if n < 1 || n > 95 || len - off < n + width

        joint = buf.byteslice(off, n)
        return nil unless WRS1_NAME_RE.match?(joint)
        return nil if prev && joint <= prev

        prev = joint
        joint.force_encoding(Encoding::UTF_8)
        name << joint
        off += n

        vals = buf.byteslice(off, width).unpack("E#{floats_per_joint}")
        return nil unless vals.all?(&:finite?)

        off += width
        position << vals[0]
        idx = 1
        if has_vel
          velocity << vals[idx]
          idx += 1
        end
        effort << vals[idx] if has_eff
      end
      return nil unless off == len

      stamp_ns = buf.byteslice(8, 8).unpack1('Q<').to_s
      finalize_hash(
        kind: +'WRS1',
        profile: profile,
        stamp_ns: stamp_ns,
        name: name,
        position: position,
        velocity: velocity,
        effort: effort
      )
    end

    def decode_wrj1(buf, len, profile)
      return nil if len < 24

      sec, nanosec, n, flags, size, reserved = buf.byteslice(8, 16).unpack('l<Vvvvv')
      at = 24 + size
      return nil if nanosec >= 1_000_000_000 || n > 128 || flags > 7 ||
                    (n == 0 && flags != 0) || reserved != 0 || size > 255 || at > len

      bits = (flags & 1) + ((flags >> 1) & 1) + ((flags >> 2) & 1)
      end_names = len - 8 * n * bits
      return nil if end_names < at

      frame_id = decode_utf8_no_nul(buf, 24, size)
      return nil unless frame_id

      name = []
      n.times do
        return nil if at >= end_names

        jlen = buf.getbyte(at)
        return nil if jlen < 1 || jlen > 95

        next_at = at + 1 + jlen
        return nil if next_at > end_names

        label = decode_utf8_no_nul(buf, at + 1, jlen)
        return nil unless label

        name << label
        at = next_at
      end
      return nil unless at == end_names

      channels = [1, 2, 4].map do |bit|
        if (flags & bit) != 0
          arr = buf.byteslice(at, 8 * n).unpack("E#{n}")
          return nil unless arr.all?(&:finite?)

          at += 8 * n
          arr
        else
          []
        end
      end

      finalize_hash(
        kind: +'WRJ1',
        profile: profile,
        sec: sec,
        nanosec: nanosec,
        frame_id: frame_id,
        name: name,
        position: channels[0],
        velocity: channels[1],
        effort: channels[2]
      )
    end

    def decode_wdo1(buf, len, profile)
      return nil unless profile == WDO1_PROFILE && len == WDO1_SIZE

      err_raw, battery_charge, reserved = buf.byteslice(8, 8).unpack('vvV')
      return nil if err_raw > 1 || battery_charge > 100 || reserved != 0
      return nil if buf.byteslice(22, 2).unpack1('v') >= 0x7ff0

      vals = buf.byteslice(16, 856).unpack('E107')
      return nil unless vals.all?(&:finite?)

      out = {
        kind: +'WDO1',
        profile: WDO1_PROFILE,
        time: vals[0],
        error: err_raw == 1,
        battery_charge: battery_charge
      }
      idx = 1
      WDO1_FIELDS.each do |field, width|
        out[field] = vals[idx, width]
        idx += width
      end
      finalize_hash(out)
    end
  end
end
