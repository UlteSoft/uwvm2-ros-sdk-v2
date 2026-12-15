/** Project a numeric field after validating the complete source-pinned observation record. */
const _TYPE_INFO = {
    bool: [1, 0], u8: [1, 1], i8: [1, 2], u16: [2, 3], i16: [2, 4],
    u32: [4, 5], i32: [4, 6], u64: [8, 7], i64: [8, 8], f32: [4, 9],
    f64: [8, 10], str: [0, 11],
};
const _ab8 = new ArrayBuffer(8);
const _u8 = new Uint8Array(_ab8);
const _dv8 = new DataView(_ab8);
const _fieldCache = new WeakMap();

function _compileFields(fields) {
    if (!Array.isArray(fields)) return null;
    let cached = _fieldCache.get(fields);
    if (cached !== undefined) return cached;
    const flat = new Int32Array(fields.length * 4);
    for (let i = 0; i < fields.length; ++i) {
        const entry = fields[i];
        if (!Array.isArray(entry) || entry.length < 3) return null;
        const info = _TYPE_INFO[entry[0]];
        if (info === undefined) return null;
        const repeat = entry[1] | 0;
        const kind = entry[2] | 0;
        const base = i * 4;
        flat[base] = info[0];
        flat[base + 1] = repeat;
        flat[base + 2] = kind;
        flat[base + 3] = info[1];
    }
    _fieldCache.set(fields, flat);
    return flat;
}

function _u32(d, at, little) {
    if (little) return (d[at] | (d[at + 1] << 8) | (d[at + 2] << 16) | (d[at + 3] << 24)) >>> 0;
    return ((d[at] << 24) | (d[at + 1] << 16) | (d[at + 2] << 8) | d[at + 3]) >>> 0;
}

function _validUtf8(d, start, len, forbidNul) {
    const end = start + len;
    let i = start;
    while (i < end) {
        const b0 = d[i];
        if (b0 < 0x80) {
            if (forbidNul && b0 === 0) return false;
            i += 1;
            continue;
        }
        if (b0 >= 0xc2 && b0 <= 0xdf) {
            if (i + 2 > end || (d[i + 1] & 0xc0) !== 0x80) return false;
            i += 2;
            continue;
        }
        if (b0 >= 0xe0 && b0 <= 0xef) {
            if (i + 3 > end) return false;
            const b1 = d[i + 1], b2 = d[i + 2];
            if ((b1 & 0xc0) !== 0x80 || (b2 & 0xc0) !== 0x80) return false;
            if ((b0 === 0xe0 && b1 < 0xa0) || (b0 === 0xed && b1 > 0x9f)) return false;
            i += 3;
            continue;
        }
        if (b0 >= 0xf0 && b0 <= 0xf4) {
            if (i + 4 > end) return false;
            const b1 = d[i + 1], b2 = d[i + 2], b3 = d[i + 3];
            if ((b1 & 0xc0) !== 0x80 || (b2 & 0xc0) !== 0x80 || (b3 & 0xc0) !== 0x80) return false;
            if ((b0 === 0xf0 && b1 < 0x90) || (b0 === 0xf4 && b1 > 0x8f)) return false;
            i += 4;
            continue;
        }
        return false;
    }
    return true;
}

function _scalar(d, at, code, little) {
    switch (code) {
        case 0: return d[at] !== 0;
        case 1: return d[at];
        case 2: { const v = d[at]; return (v & 0x80) ? (v - 256) : v; }
        case 3: return little ? (d[at] | (d[at + 1] << 8)) : ((d[at] << 8) | d[at + 1]);
        case 4: {
            const u = little ? (d[at] | (d[at + 1] << 8)) : ((d[at] << 8) | d[at + 1]);
            return (u & 0x8000) ? (u - 65536) : u;
        }
        case 5: return _u32(d, at, little);
        case 6: return _u32(d, at, little) | 0;
        case 7:
            _u8[0] = d[at]; _u8[1] = d[at + 1]; _u8[2] = d[at + 2]; _u8[3] = d[at + 3];
            _u8[4] = d[at + 4]; _u8[5] = d[at + 5]; _u8[6] = d[at + 6]; _u8[7] = d[at + 7];
            return _dv8.getBigUint64(0, little);
        case 8:
            _u8[0] = d[at]; _u8[1] = d[at + 1]; _u8[2] = d[at + 2]; _u8[3] = d[at + 3];
            _u8[4] = d[at + 4]; _u8[5] = d[at + 5]; _u8[6] = d[at + 6]; _u8[7] = d[at + 7];
            return _dv8.getBigInt64(0, little);
        case 9:
            _u8[0] = d[at]; _u8[1] = d[at + 1]; _u8[2] = d[at + 2]; _u8[3] = d[at + 3];
            return _dv8.getFloat32(0, little);
        case 10:
            _u8[0] = d[at]; _u8[1] = d[at + 1]; _u8[2] = d[at + 2]; _u8[3] = d[at + 3];
            _u8[4] = d[at + 4]; _u8[5] = d[at + 5]; _u8[6] = d[at + 6]; _u8[7] = d[at + 7];
            return _dv8.getFloat64(0, little);
    }
}

export function projectBatch(data, format, fields, reqs, positions) {
    if (!(data instanceof Uint8Array) || !Array.isArray(reqs)) return null;
    const flat = _compileFields(fields);
    if (flat === null) return null;
    const reqLen = reqs.length;
    for (let q = 0; q < reqLen; ++q) {
        const rq = reqs[q];
        if (!Array.isArray(rq) || rq.length < 2 || !Number.isSafeInteger(rq[0]) || rq[0] < 0 || !Number.isSafeInteger(rq[1]) || rq[1] < 0) {
            return null;
        }
    }
    const cdr = format === 1 || (format === 3 && data.length !== 32);
    let base = 0, tail = 0, little = true;
    if (cdr) {
        if (data.length < 4 || data[0] !== 0 || data[1] > 1 || data[2] !== 0 || data[3] > 3) return null;
        base = 4;
        little = data[1] === 1;
        tail = data[3];
    } else if (format === 2) {
        if (data.length < 8 ||
            data[0] !== 0x4a || data[1] !== 0xbe || data[2] !== 0xc5 || data[3] !== 0x2f ||
            data[4] !== 0x17 || data[5] !== 0xed || data[6] !== 0xd1 || data[7] !== 0x1f) return null;
        base = 8;
        little = false;
    }
    let isSorted = true;
    for (let q = 1; q < reqLen; ++q) {
        if (reqs[q][0] < reqs[q - 1][0]) { isSorted = false; break; }
    }
    let pos = 0, saved = 0, foundTotal = 0, qCursor = 0;
    const size = data.length - base;
    const fCount = flat.length >>> 2;
    const results = new Array(reqLen);
    for (let i = 0; i < fCount; ++i) {
        const fi = i << 2;
        const width = flat[fi];
        const repeat = flat[fi + 1];
        const kind = flat[fi + 2];
        const code = flat[fi + 3];
        let count = repeat;
        if (repeat === 0) {
            const start = pos + (cdr ? (4 - (pos & 3)) & 3 : 0);
            if (start + 4 > size) return null;
            count = _u32(data, base + start, little);
            pos = start + 4;
        } else if (repeat === -1) {
            count = saved;
        } else if (repeat < -1) {
            if (width === 0) return null;
            const stride = (-1 - repeat) * width;
            if ((size - pos) % stride !== 0) return null;
            count = (size - pos) / width;
        }
        if (count < 0) return null;
        if (code === 11) {
            if (count > ((size - pos) >>> 2)) return null;
            for (let j = 0; j < count; ++j) {
                const start0 = pos + (cdr ? (4 - (pos & 3)) & 3 : 0);
                if (start0 + 4 > size) return null;
                const length = _u32(data, base + start0, little);
                const sStart = start0 + 4;
                if (length > size - sStart) return null;
                const absStart = base + sStart;
                if (cdr) {
                    if (length === 0 || data[absStart + length - 1] !== 0 || !_validUtf8(data, absStart, length - 1, true)) return null;
                } else if (!_validUtf8(data, absStart, length, false)) {
                    return null;
                }
                pos = sStart + length;
            }
        } else if (count > 0) {
            const start = pos + (cdr ? (width - (pos & (width - 1))) & (width - 1) : 0);
            const need = count * width;
            if (start > size || need > size - start) return null;
            const at = base + start;
            pos = start + need;
            if (kind === 2) {
                if (width !== 4) return null;
                saved = _u32(data, at, little);
                if (saved > 0x7fffffff) return null;
            } else if (kind === 1) {
                for (let j = 0; j < need; ++j) if (data[at + j] > 1) return null;
            }
            if (isSorted) {
                while (qCursor < reqLen && reqs[qCursor][0] < i) ++qCursor;
                while (qCursor < reqLen && reqs[qCursor][0] === i) {
                    const index = reqs[qCursor][1];
                    if (index < count) {
                        results[qCursor] = _scalar(data, at + index * width, code, little);
                        if (positions) positions[qCursor] = [at + index * width, little];
                        ++foundTotal;
                    }
                    ++qCursor;
                }
            } else {
                for (let q = 0; q < reqLen; ++q) {
                    const rq = reqs[q];
                    if (rq[0] === i && rq[1] < count) {
                        results[q] = _scalar(data, at + rq[1] * width, code, little);
                        if (positions) positions[q] = [at + rq[1] * width, little];
                        ++foundTotal;
                    }
                }
            }
        }
    }
    const left = size - pos;
    if (foundTotal !== reqLen || left !== tail || (tail !== 0 && tail !== ((4 - (pos & 3)) & 3))) return null;
    return results;
}

export function project(data, format, fields, wanted, index) {
    if (!(data instanceof Uint8Array) || !Number.isSafeInteger(wanted) || wanted < 0 || !Number.isSafeInteger(index) || index < 0) return undefined;
    const flat = _compileFields(fields);
    if (flat === null) return undefined;
    const cdr = format === 1 || (format === 3 && data.length !== 32);
    let base = 0, tail = 0, little = true;
    if (cdr) {
        if (data.length < 4 || data[0] !== 0 || data[1] > 1 || data[2] !== 0 || data[3] > 3) return undefined;
        base = 4;
        little = data[1] === 1;
        tail = data[3];
    } else if (format === 2) {
        if (data.length < 8 ||
            data[0] !== 0x4a || data[1] !== 0xbe || data[2] !== 0xc5 || data[3] !== 0x2f ||
            data[4] !== 0x17 || data[5] !== 0xed || data[6] !== 0xd1 || data[7] !== 0x1f) return undefined;
        base = 8;
        little = false;
    }
    let pos = 0, saved = 0, found = false, outVal = undefined;
    const size = data.length - base;
    const fCount = flat.length >>> 2;
    for (let i = 0; i < fCount; ++i) {
        const fi = i << 2;
        const width = flat[fi];
        const repeat = flat[fi + 1];
        const kind = flat[fi + 2];
        const code = flat[fi + 3];
        let count = repeat;
        if (repeat === 0) {
            const start = pos + (cdr ? (4 - (pos & 3)) & 3 : 0);
            if (start + 4 > size) return undefined;
            count = _u32(data, base + start, little);
            pos = start + 4;
        } else if (repeat === -1) {
            count = saved;
        } else if (repeat < -1) {
            if (width === 0) return undefined;
            const stride = (-1 - repeat) * width;
            if ((size - pos) % stride !== 0) return undefined;
            count = (size - pos) / width;
        }
        if (count < 0) return undefined;
        if (code === 11) {
            if (count > ((size - pos) >>> 2)) return undefined;
            for (let j = 0; j < count; ++j) {
                const start0 = pos + (cdr ? (4 - (pos & 3)) & 3 : 0);
                if (start0 + 4 > size) return undefined;
                const length = _u32(data, base + start0, little);
                const sStart = start0 + 4;
                if (length > size - sStart) return undefined;
                const absStart = base + sStart;
                if (cdr) {
                    if (length === 0 || data[absStart + length - 1] !== 0 || !_validUtf8(data, absStart, length - 1, true)) return undefined;
                } else if (!_validUtf8(data, absStart, length, false)) {
                    return undefined;
                }
                pos = sStart + length;
            }
        } else if (count > 0) {
            const start = pos + (cdr ? (width - (pos & (width - 1))) & (width - 1) : 0);
            const need = count * width;
            if (start > size || need > size - start) return undefined;
            const at = base + start;
            pos = start + need;
            if (kind === 2) {
                if (width !== 4) return undefined;
                saved = _u32(data, at, little);
                if (saved > 0x7fffffff) return undefined;
            } else if (kind === 1) {
                for (let j = 0; j < need; ++j) if (data[at + j] > 1) return undefined;
            }
            if (i === wanted && index < count) {
                outVal = _scalar(data, at + index * width, code, little);
                found = true;
            }
        }
    }
    const left = size - pos;
    if (!found || left !== tail || (tail !== 0 && tail !== ((4 - (pos & 3)) & 3))) return undefined;
    return outVal;
}
