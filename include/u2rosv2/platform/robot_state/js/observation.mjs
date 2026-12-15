const MAX_PACKET_BYTES = 15380;
const WDO1_PROFILE = 3556486060;
const WDO1_SIZE = 872;
const MAGIC_WRS1 = 0x31535257;
const MAGIC_WRJ1 = 0x314a5257;
const MAGIC_WDO1 = 0x314f4457;

// BEGIN registered profiles
const PROFILE_MAGIC = new Map([
  [11657121, MAGIC_WRS1],
  [27947538, MAGIC_WRS1],
  [188735780, MAGIC_WRS1],
  [232052321, MAGIC_WRS1],
  [244422447, MAGIC_WRS1],
  [445272595, MAGIC_WRS1],
  [448388385, MAGIC_WRS1],
  [477655819, MAGIC_WRS1],
  [637135452, MAGIC_WRS1],
  [659928178, MAGIC_WRS1],
  [668058368, MAGIC_WRS1],
  [789176167, MAGIC_WRS1],
  [955218943, MAGIC_WRS1],
  [1004269330, MAGIC_WRS1],
  [1021567774, MAGIC_WRS1],
  [1092700045, MAGIC_WRS1],
  [1178636763, MAGIC_WRS1],
  [1191587145, MAGIC_WRS1],
  [1213889200, MAGIC_WRS1],
  [1265040993, MAGIC_WRS1],
  [1292898139, MAGIC_WRS1],
  [1347319495, MAGIC_WRS1],
  [1460301915, MAGIC_WRS1],
  [1498712297, MAGIC_WRS1],
  [1599367481, MAGIC_WRJ1],
  [1638869661, MAGIC_WRS1],
  [1679239623, MAGIC_WRS1],
  [1716719503, MAGIC_WRS1],
  [1935638617, MAGIC_WRS1],
  [1979200439, MAGIC_WRS1],
  [2018360458, MAGIC_WRS1],
  [2023009382, MAGIC_WRS1],
  [2090083898, MAGIC_WRS1],
  [2090993658, MAGIC_WRS1],
  [2162894087, MAGIC_WRS1],
  [2174055388, MAGIC_WRJ1],
  [2342538221, MAGIC_WRS1],
  [2401899530, MAGIC_WRS1],
  [2402140300, MAGIC_WRS1],
  [2500175152, MAGIC_WRS1],
  [2537670725, MAGIC_WRS1],
  [2597342363, MAGIC_WRS1],
  [2598258370, MAGIC_WRS1],
  [2650875768, MAGIC_WRS1],
  [2712505726, MAGIC_WRS1],
  [2802919495, MAGIC_WRS1],
  [2814032727, MAGIC_WRS1],
  [2826831334, MAGIC_WRS1],
  [2927879605, MAGIC_WRS1],
  [2930776338, MAGIC_WRS1],
  [2982726094, MAGIC_WRS1],
  [3076383894, MAGIC_WRS1],
  [3095683715, MAGIC_WRS1],
  [3152253907, MAGIC_WRS1],
  [3180640539, MAGIC_WRS1],
  [3233407244, MAGIC_WRS1],
  [3285079776, MAGIC_WRS1],
  [3300575982, MAGIC_WRS1],
  [3329013418, MAGIC_WRS1],
  [3353640779, MAGIC_WRS1],
  [3368375111, MAGIC_WRS1],
  [3450802936, MAGIC_WRS1],
  [3556486060, MAGIC_WDO1],
  [3690860177, MAGIC_WRS1],
  [3746373025, MAGIC_WRS1],
  [3753413759, MAGIC_WRS1],
  [3767258524, MAGIC_WRS1],
  [3805699709, MAGIC_WRS1],
  [3813672514, MAGIC_WRS1],
  [3859655637, MAGIC_WRS1],
  [3985133563, MAGIC_WRJ1],
  [3998976461, MAGIC_WRS1],
  [4014886885, MAGIC_WRS1],
  [4051599970, MAGIC_WRS1],
  [4076195772, MAGIC_WRS1],
  [4089617744, MAGIC_WRS1],
  [4130730895, MAGIC_WRS1],
  [4174078940, MAGIC_WRS1],
  [4284136345, MAGIC_WRS1],
  [4291098014, MAGIC_WRJ1],
]);
// END registered profiles

const WDO1_FIELDS = [
  ['base_translation', 3],
  ['base_orientation', 4],
  ['base_linear_velocity', 3],
  ['base_angular_velocity', 3],
  ['imu_orientation', 4],
  ['imu_angular_velocity', 3],
  ['imu_linear_acceleration', 3],
  ['imu_magnetic_field', 3],
  ['motor_position', 20],
  ['motor_velocity', 20],
  ['motor_torque', 20],
  ['joint_position', 10],
  ['joint_velocity', 10],
];

function isWrs1Char(c) {
  return (
    (c >= 0x61 && c <= 0x7a) ||
    (c >= 0x41 && c <= 0x5a) ||
    (c >= 0x30 && c <= 0x39) ||
    c === 0x5f ||
    c === 0x2d ||
    c === 0x2e ||
    c === 0x2f
  );
}

function decodeUtf8NoNul(bytes, start, end) {
  const chars = [];
  let i = start;
  while (i < end) {
    const b0 = bytes[i++];
    if (b0 === 0) return null;
    if (b0 < 0x80) {
      chars.push(String.fromCharCode(b0));
    } else if (b0 >= 0xc2 && b0 <= 0xdf) {
      if (i >= end) return null;
      const b1 = bytes[i++];
      if ((b1 & 0xc0) !== 0x80) return null;
      chars.push(String.fromCharCode(((b0 & 0x1f) << 6) | (b1 & 0x3f)));
    } else if (b0 >= 0xe0 && b0 <= 0xef) {
      if (i + 1 >= end) return null;
      const b1 = bytes[i++];
      const b2 = bytes[i++];
      if ((b1 & 0xc0) !== 0x80 || (b2 & 0xc0) !== 0x80) return null;
      if ((b0 === 0xe0 && b1 < 0xa0) || (b0 === 0xed && b1 >= 0xa0)) return null;
      chars.push(String.fromCharCode(((b0 & 0x0f) << 12) | ((b1 & 0x3f) << 6) | (b2 & 0x3f)));
    } else if (b0 >= 0xf0 && b0 <= 0xf4) {
      if (i + 2 >= end) return null;
      const b1 = bytes[i++];
      const b2 = bytes[i++];
      const b3 = bytes[i++];
      if ((b1 & 0xc0) !== 0x80 || (b2 & 0xc0) !== 0x80 || (b3 & 0xc0) !== 0x80) return null;
      if ((b0 === 0xf0 && b1 < 0x90) || (b0 === 0xf4 && b1 >= 0x90)) return null;
      const cp = ((b0 & 0x07) << 18) | ((b1 & 0x3f) << 12) | ((b2 & 0x3f) << 6) | (b3 & 0x3f);
      chars.push(String.fromCodePoint(cp));
    } else {
      return null;
    }
  }
  return chars.join('');
}

function readFloats(view, offset, count) {
  const out = new Array(count);
  for (let i = 0; i < count; i++) {
    const v = view.getFloat64(offset + i * 8, true);
    if (!Number.isFinite(v)) return null;
    out[i] = v;
  }
  return out;
}

function decodeWrs1(bytes, view, len, profile) {
  const count = view.getUint16(16, true);
  const flags = view.getUint16(18, true);
  if (count < 1 || count > 128 || flags > 3) return null;

  const hasVel = (flags & 1) !== 0;
  const hasEff = (flags & 2) !== 0;
  const width = 8 * (1 + (hasVel ? 1 : 0) + (hasEff ? 1 : 0));

  const name = [];
  const position = [];
  const velocity = [];
  const effort = [];
  let prev = null;
  let off = 20;

  for (let i = 0; i < count; i++) {
    if (off >= len) return null;
    const n = bytes[off++];
    if (n < 1 || n > 95 || len - off < n + width) return null;
    let joint = '';
    for (let j = 0; j < n; j++) {
      const c = bytes[off + j];
      if (!isWrs1Char(c)) return null;
      joint += String.fromCharCode(c);
    }
    if (prev !== null && joint <= prev) return null;
    prev = joint;
    name.push(joint);
    off += n;

    const pos = view.getFloat64(off, true);
    if (!Number.isFinite(pos)) return null;
    position.push(pos);
    off += 8;

    if (hasVel) {
      const vel = view.getFloat64(off, true);
      if (!Number.isFinite(vel)) return null;
      velocity.push(vel);
      off += 8;
    }
    if (hasEff) {
      const eff = view.getFloat64(off, true);
      if (!Number.isFinite(eff)) return null;
      effort.push(eff);
      off += 8;
    }
  }
  if (off !== len) return null;

  return {
    kind: 'WRS1',
    profile,
    stamp_ns: view.getBigUint64(8, true).toString(10),
    name,
    position,
    velocity,
    effort,
  };
}

function decodeWrj1(bytes, view, len, profile) {
  if (len < 24) return null;
  const sec = view.getInt32(8, true);
  const nanosec = view.getUint32(12, true);
  const n = view.getUint16(16, true);
  const flags = view.getUint16(18, true);
  const size = view.getUint16(20, true);
  const reserved = view.getUint16(22, true);
  let at = 24 + size;

  if (
    nanosec >= 1000000000 ||
    n > 128 ||
    flags > 7 ||
    (n === 0 && flags !== 0) ||
    reserved !== 0 ||
    size > 255 ||
    at > len
  ) {
    return null;
  }

  const bits = (flags & 1) + ((flags >> 1) & 1) + ((flags >> 2) & 1);
  const endNames = len - 8 * n * bits;
  if (endNames < at) return null;

  const frame_id = decodeUtf8NoNul(bytes, 24, at);
  if (frame_id === null) return null;

  const name = [];
  for (let i = 0; i < n; i++) {
    if (at >= endNames) return null;
    const jlen = bytes[at];
    if (jlen < 1 || jlen > 95) return null;
    const end = at + 1 + jlen;
    if (end > endNames) return null;
    const label = decodeUtf8NoNul(bytes, at + 1, end);
    if (label === null) return null;
    name.push(label);
    at = end;
  }
  if (at !== endNames) return null;

  let position = [];
  if (flags & 1) {
    position = readFloats(view, at, n);
    if (position === null) return null;
    at += 8 * n;
  }
  let velocity = [];
  if (flags & 2) {
    velocity = readFloats(view, at, n);
    if (velocity === null) return null;
    at += 8 * n;
  }
  let effort = [];
  if (flags & 4) {
    effort = readFloats(view, at, n);
    if (effort === null) return null;
    at += 8 * n;
  }

  return {
    kind: 'WRJ1',
    profile,
    sec,
    nanosec,
    frame_id,
    name,
    position,
    velocity,
    effort,
  };
}

function decodeWdo1(view, len, profile) {
  if (profile !== WDO1_PROFILE || len !== WDO1_SIZE) return null;
  const errRaw = view.getUint16(8, true);
  const battery_charge = view.getUint16(10, true);
  const reserved = view.getUint32(12, true);
  if (errRaw > 1 || battery_charge > 100 || reserved !== 0) return null;
  if (view.getUint16(22, true) >= 0x7ff0) return null;

  const time = view.getFloat64(16, true);
  const out = {
    kind: 'WDO1',
    profile: WDO1_PROFILE,
    time,
    error: errRaw === 1,
    battery_charge,
  };

  let off = 24;
  for (let i = 0; i < WDO1_FIELDS.length; i++) {
    const [field, width] = WDO1_FIELDS[i];
    const arr = readFloats(view, off, width);
    if (arr === null) return null;
    out[field] = arr;
    off += 8 * width;
  }
  return out;
}

export function decode_state(bytes, expected_profile_id) {
  if (
    arguments.length !== 2 ||
    !(bytes instanceof Uint8Array) ||
    typeof expected_profile_id !== 'number' ||
    !Number.isInteger(expected_profile_id) ||
    expected_profile_id < 1 ||
    expected_profile_id > 0xffffffff
  ) {
    return null;
  }

  const len = bytes.byteLength;
  if (len < 20 || len > MAX_PACKET_BYTES) return null;

  const view = new DataView(bytes.buffer, bytes.byteOffset, len);
  const magic = view.getUint32(0, true);
  const key = view.getUint32(4, true);
  if (key !== expected_profile_id || PROFILE_MAGIC.get(key) !== magic) return null;

  if (magic === MAGIC_WRS1) return decodeWrs1(bytes, view, len, expected_profile_id);
  if (magic === MAGIC_WRJ1) return decodeWrj1(bytes, view, len, expected_profile_id);
  if (magic === MAGIC_WDO1) return decodeWdo1(view, len, expected_profile_id);
  return null;
}
