local M = {}

local MAX_PACKET_BYTES = 15380
local WDO1_PROFILE = 3556486060
local WDO1_SIZE = 872

local WDO1_FIELDS = {
  { "base_translation", 3 },
  { "base_orientation", 4 },
  { "base_linear_velocity", 3 },
  { "base_angular_velocity", 3 },
  { "imu_orientation", 4 },
  { "imu_angular_velocity", 3 },
  { "imu_linear_acceleration", 3 },
  { "imu_magnetic_field", 3 },
  { "motor_position", 20 },
  { "motor_velocity", 20 },
  { "motor_torque", 20 },
  { "joint_position", 10 },
  { "joint_velocity", 10 },
}

local function u64_to_decimal(bytes, pos1)
  local b1, b2, b3, b4, b5, b6, b7, b8 = string.byte(bytes, pos1, pos1 + 7)
  local bs = { b1, b2, b3, b4, b5, b6, b7, b8 }
  local a0, a1, a2, a3 = 0, 0, 0, 0
  for i = 8, 1, -1 do
    local t = a0 * 256 + bs[i]
    a0 = t % 1000000
    local c = (t - a0) // 1000000
    t = a1 * 256 + c
    a1 = t % 1000000
    c = (t - a1) // 1000000
    t = a2 * 256 + c
    a2 = t % 1000000
    a3 = a3 * 256 + ((t - a2) // 1000000)
  end
  if a3 > 0 then
    return string.format("%d%06d%06d%06d", a3, a2, a1, a0)
  elseif a2 > 0 then
    return string.format("%d%06d%06d", a2, a1, a0)
  elseif a1 > 0 then
    return string.format("%d%06d", a1, a0)
  end
  return string.format("%d", a0)
end

local function valid_wrs1_name(s)
  for i = 1, #s do
    local c = string.byte(s, i)
    local ok = (c >= 0x61 and c <= 0x7a)
      or (c >= 0x41 and c <= 0x5a)
      or (c >= 0x30 and c <= 0x39)
      or c == 0x5f or c == 0x2d or c == 0x2e or c == 0x2f
    if not ok then
      return false
    end
  end
  return true
end

local function ascii_le(a, b)
  local la, lb = #a, #b
  local m = la < lb and la or lb
  for i = 1, m do
    local ba, bb = string.byte(a, i), string.byte(b, i)
    if ba ~= bb then
      return ba < bb
    end
  end
  return la <= lb
end

local function valid_utf8_no_nul(s)
  if string.find(s, "\0", 1, true) ~= nil then
    return false
  end
  return utf8.len(s) ~= nil
end

local function read_f64_finite(bytes, off0)
  local hi16 = string.unpack("<I2", bytes, off0 + 7)
  if (hi16 & 0x7ff0) == 0x7ff0 then
    return nil
  end
  local v = string.unpack("<d", bytes, off0 + 1)
  return v
end

local function read_floats(bytes, off0, count)
  local out = {}
  for i = 1, count do
    local v = read_f64_finite(bytes, off0)
    if v == nil then
      return nil
    end
    out[i] = v
    off0 = off0 + 8
  end
  return out
end

local function decode_wrs1(bytes, len, profile)
  local count, flags = string.unpack("<I2I2", bytes, 17)
  if count < 1 or count > 128 or flags > 3 then
    return nil
  end

  local has_vel = (flags & 1) ~= 0
  local has_eff = (flags & 2) ~= 0
  local width = 8 * (1 + (has_vel and 1 or 0) + (has_eff and 1 or 0))

  local name = {}
  local position = {}
  local velocity = {}
  local effort = {}
  local prev = nil
  local off = 20

  for i = 1, count do
    if off >= len then
      return nil
    end
    local n = string.byte(bytes, off + 1)
    off = off + 1
    if n < 1 or n > 95 or (len - off) < (n + width) then
      return nil
    end
    local joint = string.sub(bytes, off + 1, off + n)
    if not valid_wrs1_name(joint) then
      return nil
    end
    if prev ~= nil and ascii_le(joint, prev) then
      return nil
    end
    prev = joint
    name[i] = joint
    off = off + n

    local pos = read_f64_finite(bytes, off)
    if pos == nil then
      return nil
    end
    position[i] = pos
    off = off + 8

    if has_vel then
      local vel = read_f64_finite(bytes, off)
      if vel == nil then
        return nil
      end
      velocity[i] = vel
      off = off + 8
    end
    if has_eff then
      local eff = read_f64_finite(bytes, off)
      if eff == nil then
        return nil
      end
      effort[i] = eff
      off = off + 8
    end
  end

  if off ~= len then
    return nil
  end

  return {
    kind = "WRS1",
    profile = profile,
    stamp_ns = u64_to_decimal(bytes, 9),
    name = name,
    position = position,
    velocity = velocity,
    effort = effort,
  }
end

local function decode_wrj1(bytes, len, profile)
  if len < 24 then
    return nil
  end
  local sec, nanosec, n, flags, size, reserved = string.unpack("<i4I4I2I2I2I2", bytes, 9)
  local at = 24 + size
  if nanosec >= 1000000000 or n > 128 or flags > 7 or (n == 0 and flags ~= 0)
      or reserved ~= 0 or size > 255 or at > len then
    return nil
  end

  local bits = (flags & 1) + ((flags >> 1) & 1) + ((flags >> 2) & 1)
  local end_names = len - 8 * n * bits
  if end_names < at then
    return nil
  end

  local frame_id = string.sub(bytes, 25, 24 + size)
  if not valid_utf8_no_nul(frame_id) then
    return nil
  end

  local name = {}
  for i = 1, n do
    if at >= end_names then
      return nil
    end
    local jlen = string.byte(bytes, at + 1)
    if jlen < 1 or jlen > 95 then
      return nil
    end
    local next_at = at + 1 + jlen
    if next_at > end_names then
      return nil
    end
    local label = string.sub(bytes, at + 2, next_at)
    if not valid_utf8_no_nul(label) then
      return nil
    end
    name[i] = label
    at = next_at
  end

  if at ~= end_names then
    return nil
  end

  local position = {}
  if (flags & 1) ~= 0 then
    position = read_floats(bytes, at, n)
    if position == nil then
      return nil
    end
    at = at + 8 * n
  end

  local velocity = {}
  if (flags & 2) ~= 0 then
    velocity = read_floats(bytes, at, n)
    if velocity == nil then
      return nil
    end
    at = at + 8 * n
  end

  local effort = {}
  if (flags & 4) ~= 0 then
    effort = read_floats(bytes, at, n)
    if effort == nil then
      return nil
    end
    at = at + 8 * n
  end

  return {
    kind = "WRJ1",
    profile = profile,
    sec = sec,
    nanosec = nanosec,
    frame_id = frame_id,
    name = name,
    position = position,
    velocity = velocity,
    effort = effort,
  }
end

local function decode_wdo1(bytes, len, profile)
  if profile ~= WDO1_PROFILE or len ~= WDO1_SIZE then
    return nil
  end
  local err_raw, battery_charge, reserved = string.unpack("<I2I2I4", bytes, 9)
  if err_raw > 1 or battery_charge > 100 or reserved ~= 0 then
    return nil
  end
  if string.unpack("<I2", bytes, 23) >= 0x7ff0 then
    return nil
  end
  local t = string.unpack("<d", bytes, 17)

  local out = {
    kind = "WDO1",
    profile = WDO1_PROFILE,
    time = t,
    error = (err_raw == 1),
    battery_charge = battery_charge,
  }

  local off = 24
  for i = 1, #WDO1_FIELDS do
    local spec = WDO1_FIELDS[i]
    local arr = read_floats(bytes, off, spec[2])
    if arr == nil then
      return nil
    end
    out[spec[1]] = arr
    off = off + 8 * spec[2]
  end
  return out
end

-- BEGIN registered profiles
local profile_magic = {
  [11657121] = 'WRS1',
  [27947538] = 'WRS1',
  [188735780] = 'WRS1',
  [232052321] = 'WRS1',
  [244422447] = 'WRS1',
  [445272595] = 'WRS1',
  [448388385] = 'WRS1',
  [477655819] = 'WRS1',
  [637135452] = 'WRS1',
  [659928178] = 'WRS1',
  [668058368] = 'WRS1',
  [789176167] = 'WRS1',
  [955218943] = 'WRS1',
  [1004269330] = 'WRS1',
  [1021567774] = 'WRS1',
  [1092700045] = 'WRS1',
  [1178636763] = 'WRS1',
  [1191587145] = 'WRS1',
  [1213889200] = 'WRS1',
  [1265040993] = 'WRS1',
  [1292898139] = 'WRS1',
  [1347319495] = 'WRS1',
  [1460301915] = 'WRS1',
  [1498712297] = 'WRS1',
  [1599367481] = 'WRJ1',
  [1638869661] = 'WRS1',
  [1679239623] = 'WRS1',
  [1716719503] = 'WRS1',
  [1935638617] = 'WRS1',
  [1979200439] = 'WRS1',
  [2018360458] = 'WRS1',
  [2023009382] = 'WRS1',
  [2090083898] = 'WRS1',
  [2090993658] = 'WRS1',
  [2162894087] = 'WRS1',
  [2174055388] = 'WRJ1',
  [2342538221] = 'WRS1',
  [2401899530] = 'WRS1',
  [2402140300] = 'WRS1',
  [2500175152] = 'WRS1',
  [2537670725] = 'WRS1',
  [2597342363] = 'WRS1',
  [2598258370] = 'WRS1',
  [2650875768] = 'WRS1',
  [2712505726] = 'WRS1',
  [2802919495] = 'WRS1',
  [2814032727] = 'WRS1',
  [2826831334] = 'WRS1',
  [2927879605] = 'WRS1',
  [2930776338] = 'WRS1',
  [2982726094] = 'WRS1',
  [3076383894] = 'WRS1',
  [3095683715] = 'WRS1',
  [3152253907] = 'WRS1',
  [3180640539] = 'WRS1',
  [3233407244] = 'WRS1',
  [3285079776] = 'WRS1',
  [3300575982] = 'WRS1',
  [3329013418] = 'WRS1',
  [3353640779] = 'WRS1',
  [3368375111] = 'WRS1',
  [3450802936] = 'WRS1',
  [3556486060] = 'WDO1',
  [3690860177] = 'WRS1',
  [3746373025] = 'WRS1',
  [3753413759] = 'WRS1',
  [3767258524] = 'WRS1',
  [3805699709] = 'WRS1',
  [3813672514] = 'WRS1',
  [3859655637] = 'WRS1',
  [3985133563] = 'WRJ1',
  [3998976461] = 'WRS1',
  [4014886885] = 'WRS1',
  [4051599970] = 'WRS1',
  [4076195772] = 'WRS1',
  [4089617744] = 'WRS1',
  [4130730895] = 'WRS1',
  [4174078940] = 'WRS1',
  [4284136345] = 'WRS1',
  [4291098014] = 'WRJ1',
}
-- END registered profiles

function M.decode_state(bytes, expected_profile_id)
  if type(bytes) ~= "string" or math.type(expected_profile_id) ~= "integer"
      or expected_profile_id < 1 or expected_profile_id > 0xFFFFFFFF then
    return nil
  end

  local len = #bytes
  if len < 20 or len > MAX_PACKET_BYTES then
    return nil
  end

  local magic = string.sub(bytes, 1, 4)
  local key = string.unpack("<I4", bytes, 5)
  if key ~= expected_profile_id or profile_magic[key] ~= magic then
    return nil
  end

  if magic == "WRS1" then
    return decode_wrs1(bytes, len, expected_profile_id)
  elseif magic == "WRJ1" then
    return decode_wrj1(bytes, len, expected_profile_id)
  elseif magic == "WDO1" then
    return decode_wdo1(bytes, len, expected_profile_id)
  end
  return nil
end

return M
