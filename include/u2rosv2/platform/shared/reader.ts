/** Scalar cursor over the bounded request staging area or the last successful driver reply. */
import { readRequestByte, readReplyByte, replySize } from "../../wros";

let reply: bool = false, cdr: bool = false, big: bool = false, found: bool = false;
let base: u32 = 0, size: u32 = 0, pos: u32 = 0, tail: u32 = 0, saved: u32 = 0;
export let bits: u64 = 0;

function octet(at: u32): u32 {
    return reply ? readReplyByte(base + at) : readRequestByte(base + at);
}
function word(at: u32, width: u32): u64 {
    let value: u64 = 0;
    for (let i: u32 = 0; i < width; ++i) {
        const shift = (big ? width - 1 - i : i) * 8;
        value |= <u64>octet(at + i) << shift;
    }
    return value;
}

export function begin(format: u32, length: u32, fromReply: bool): bool {
    const cap = fromReply ? replySize() : 512;
    if (length > cap || length > 0x7ffffff0) return false;
    reply = fromReply; size = length; base = 0; pos = 0; tail = 0; saved = 0; found = false;
    cdr = format == 1 || (format == 3 && size != 32);
    big = format == 2;
    if (cdr) {
        if (size < 4 || octet(0) != 0 || octet(1) > 1 || octet(2) != 0 || octet(3) > 3) return false;
        big = octet(1) == 0;
        tail = octet(3);
        base = 4;
    } else if (big) {
        if (size < 8 || word(0, 8) != 0x4abec52f17edd11f) return false;
        base = 8;
    }
    size -= base;
    return true;
}

function take(count: u32, width: u32): i32 {
    const at = pos + (cdr ? ((0 - pos) & (width - 1)) : 0);
    if (at > size || count > (size - at) / width) return -1;
    pos = at + count * width;
    return <i32>at;
}
function count32(): i64 {
    const at = take(1, 4);
    return at < 0 ? -1 : <i64>word(<u32>at, 4);
}
function validUtf8(start: u32, n: u32, forbidNul: bool): bool {
    let i: u32 = 0;
    while (i < n) {
        const b0 = octet(start + i);
        if (b0 < 0x80) {
            if (forbidNul && b0 == 0) return false;
            i += 1; continue;
        }
        if (b0 >= 0xc2 && b0 <= 0xdf) {
            if (i + 2 > n || (octet(start + i + 1) & 0xc0) != 0x80) return false;
            i += 2; continue;
        }
        if (b0 >= 0xe0 && b0 <= 0xef) {
            if (i + 3 > n) return false;
            const b1 = octet(start + i + 1); const b2 = octet(start + i + 2);
            if ((b1 & 0xc0) != 0x80 || (b2 & 0xc0) != 0x80) return false;
            if ((b0 == 0xe0 && b1 < 0xa0) || (b0 == 0xed && b1 > 0x9f)) return false;
            i += 3; continue;
        }
        if (b0 >= 0xf0 && b0 <= 0xf4) {
            if (i + 4 > n) return false;
            const b1 = octet(start + i + 1); const b2 = octet(start + i + 2); const b3 = octet(start + i + 3);
            if ((b1 & 0xc0) != 0x80 || (b2 & 0xc0) != 0x80 || (b3 & 0xc0) != 0x80) return false;
            if ((b0 == 0xf0 && b1 < 0x90) || (b0 == 0xf4 && b1 > 0x8f)) return false;
            i += 4; continue;
        }
        return false;
    }
    return true;
}

export function field(width: u32, repeat: i32, kind: u32, wanted: bool, index: u32): bool {
    let count: u32;
    if (repeat == 0) {
        const length = count32();
        if (length < 0) return false;
        count = <u32>length;
    } else if (repeat == -1) {
        count = saved;
    } else if (repeat < -1) {
        if (width == 0 || repeat == i32.MIN_VALUE) return false;
        const stride = <u32>(-1 - repeat) * width;
        if (stride == 0 || (size - pos) % stride != 0) return false;
        count = (size - pos) / width;
    } else {
        count = <u32>repeat;
    }
    if (width != 0 && width != 1 && width != 2 && width != 4 && width != 8) return false;
    if (width == 0) {
        if (count > (size - pos) / 4) return false;
        for (let j: u32 = 0; j < count; ++j) {
            const length = count32();
            if (length < 0) return false;
            const at = take(<u32>length, 1);
            if (at < 0) return false;
            const ulen = <u32>length;
            if (cdr) {
                if (ulen == 0 || octet(<u32>at + ulen - 1) != 0 || !validUtf8(<u32>at, ulen - 1, true)) return false;
            } else if (!validUtf8(<u32>at, ulen, false)) {
                return false;
            }
        }
    } else if (count > 0) {
        const at = take(count, width);
        if (at < 0) return false;
        if (kind == 2) {
            if (width != 4) return false;
            saved = <u32>word(<u32>at, width);
            if (saved > 0x7fffffff) return false;
        } else if (kind == 1) {
            const total = count * width;
            for (let j: u32 = 0; j < total; ++j) if (octet(<u32>at + j) > 1) return false;
        }
        if (wanted && index < count) {
            bits = word(<u32>at + index * width, width);
            found = true;
        }
    }
    return true;
}

export function finish(): bool {
    const left = size - pos;
    return found && left == tail && (tail == 0 || tail == ((0 - pos) & 3));
}
