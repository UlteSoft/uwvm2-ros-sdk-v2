local M = {}
local LAYOUT = {{8, 1, 0}, {4, 1, 2}, {8, -1, 0}, {8, -1, 0}, {8, 3, 0}, {8, 3, 0}, {8, 4, 0}, {8, 1, 0}, {8, 1, 0}, {8, 3, 0}, {8, 3, 0}}
local LCM_MAGIC = {0x4a, 0xbe, 0xc5, 0x2f, 0x17, 0xed, 0xd1, 0x1f}
local function u32(b, off, big)
    if big then return b[off]*16777216 + b[off+1]*65536 + b[off+2]*256 + b[off+3] end
    return b[off] + b[off+1]*256 + b[off+2]*65536 + b[off+3]*16777216
end
local function valid_utf8(d, off1, slen, forbid_nul)
    local i = 0
    while i < slen do
        local c = d[off1 + i]
        if type(c) ~= 'number' or c < 0 or c > 255 or math.floor(c) ~= c then return false end
        if c < 0x80 then
            if forbid_nul and c == 0 then return false end
            i = i + 1
        elseif c >= 0xc2 and c <= 0xdf then
            if i + 2 > slen then return false end
            local b1 = d[off1 + i + 1]
            if (b1 & 0xc0) ~= 0x80 then return false end
            i = i + 2
        elseif c >= 0xe0 and c <= 0xef then
            if i + 3 > slen then return false end
            local b1, b2 = d[off1 + i + 1], d[off1 + i + 2]
            if (b1 & 0xc0) ~= 0x80 or (b2 & 0xc0) ~= 0x80 then return false end
            if (c == 0xe0 and b1 < 0xa0) or (c == 0xed and b1 >= 0xa0) then return false end
            i = i + 3
        elseif c >= 0xf0 and c <= 0xf4 then
            if i + 4 > slen then return false end
            local b1, b2, b3 = d[off1 + i + 1], d[off1 + i + 2], d[off1 + i + 3]
            if (b1 & 0xc0) ~= 0x80 or (b2 & 0xc0) ~= 0x80 or (b3 & 0xc0) ~= 0x80 then return false end
            if (c == 0xf0 and b1 < 0x90) or (c == 0xf4 and b1 > 0x8f) then return false end
            i = i + 4
        else return false end
    end
    return true
end
function M.project_bytes(data, len, fmt, wanted, index, loc)
    if type(data) ~= 'table' or index < 0 or len < 0 or len > #data then return nil end
    local cdr = (fmt == 1) or (fmt == 3 and len ~= 32)
    local big = (fmt == 2)
    local prefix, tail = 0, 0
    if cdr then
        if len < 4 or data[1] ~= 0 or data[2] > 1 or data[3] ~= 0 or data[4] > 3 then return nil end
        big = (data[2] == 0); prefix = 4; tail = data[4]
    elseif fmt == 2 then
        if len < 8 then return nil end
        for i = 1, 8 do if data[i] ~= LCM_MAGIC[i] then return nil end end
        prefix = 8
    end
    local blen = len - prefix
    local off, saved, found = 0, 0, nil
    for j = 1, #LAYOUT do
        local fw, fr, fk = LAYOUT[j][1], LAYOUT[j][2], LAYOUT[j][3]
        if fw ~= 0 and fw ~= 1 and fw ~= 2 and fw ~= 4 and fw ~= 8 then return nil end
        local count = 0
        if fr > 0 then count = fr
        elseif fr == 0 then
            local pad = cdr and ((4 - (off % 4)) % 4) or 0
            if pad > blen - off or 4 > blen - off - pad then return nil end
            off = off + pad; count = u32(data, prefix + off + 1, big); off = off + 4
            if count > 0x7fffffff then return nil end
        elseif fr == -1 then count = saved
        else
            if fw == 0 or fr < -32767 then return nil end
            local stride = (-1 - fr) * fw
            if stride <= 0 or (blen - off) % stride ~= 0 then return nil end
            count = (blen - off) // fw
        end
        if fw == 0 then
            for _ = 1, count do
                local pad = cdr and ((4 - (off % 4)) % 4) or 0
                if pad > blen - off or 4 > blen - off - pad then return nil end
                off = off + pad; local slen = u32(data, prefix + off + 1, big); off = off + 4
                if slen > blen - off then return nil end
                if cdr then
                    if slen == 0 or data[prefix + off + slen] ~= 0 or not valid_utf8(data, prefix + off + 1, slen - 1, true) then return nil end
                elseif not valid_utf8(data, prefix + off + 1, slen, false) then return nil end
                off = off + slen
            end
        elseif count > 0 then
            local pad = cdr and ((fw - (off % fw)) % fw) or 0
            if pad > blen - off or count > (blen - off - pad) // fw then return nil end
            off = off + pad; local base = prefix + off; off = off + count * fw
            if fk == 2 then
                if fw ~= 4 then return nil end
                saved = u32(data, base + 1, big)
                if saved > 0x7fffffff then return nil end
            elseif fk == 1 then
                for k = 1, count * fw do if data[base + k] > 1 then return nil end end
            end
            if (j - 1) == wanted and index < count then
                found = {}
                if loc then loc.off, loc.big = base + index * fw + 1, big end
                for i = 1, fw do
                    local src = big and (base + index * fw + fw - i + 1) or (base + index * fw + i)
                    found[i] = data[src]
                end
            end
        end
    end
    local left = blen - off; local exp_tail = (4 - (off % 4)) % 4
    if not found or left ~= tail or (tail ~= 0 and tail ~= exp_tail) then return nil end
    return found
end
M.SAMPLE_FRAME = {74, 190, 197, 47, 23, 237, 209, 31, 0, 0, 0, 1, 0, 0, 0, 6, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 191, 192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 208, 0, 0, 0, 0, 0, 0, 63, 232, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}
return M
