local M = {}
local LAYOUT = {{8, 1, 0}, {4, 1, 2}, {8, -1, 0}, {8, -1, 0}, {8, 3, 0}, {8, 3, 0}, {8, 4, 0}, {8, 1, 0}, {8, 1, 0}, {8, 3, 0}, {8, 3, 0}}
local LCM_MAGIC = {0x4a, 0xbe, 0xc5, 0x2f, 0x17, 0xed, 0xd1, 0x1f}
local function u32(b, off, big)
    if big then return b[off]*16777216 + b[off+1]*65536 + b[off+2]*256 + b[off+3] end
    return b[off] + b[off+1]*256 + b[off+2]*65536 + b[off+3]*16777216
end
function M.project_bytes(data, len, fmt, wanted, index)
    if index < 0 or len < 0 or len > #data then return nil end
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
        local count = 0
        if fr > 0 then count = fr
        elseif fr == 0 then
            local pad = cdr and ((4 - (off % 4)) % 4) or 0
            if pad > blen - off or 4 > blen - off - pad then return nil end
            off = off + pad; count = u32(data, prefix + off + 1, big); off = off + 4
        elseif fr == -1 then count = saved
        else
            local stride = (-1 - fr) * fw
            if (blen - off) % stride ~= 0 then return nil end
            count = (blen - off) // fw
        end
        if fw == 0 then
            for _ = 1, count do
                local pad = cdr and ((4 - (off % 4)) % 4) or 0
                if pad > blen - off or 4 > blen - off - pad then return nil end
                off = off + pad; local slen = u32(data, prefix + off + 1, big); off = off + 4
                if slen > blen - off or (cdr and (slen == 0 or data[prefix + off + slen] ~= 0)) then return nil end
                off = off + slen
            end
        elseif count > 0 then
            local pad = cdr and ((fw - (off % fw)) % fw) or 0
            if pad > blen - off or count > (blen - off - pad) // fw then return nil end
            off = off + pad; local base = prefix + off; off = off + count * fw
            if fk == 2 then
                saved = u32(data, base + 1, big)
                if saved > 0x7fffffff then return nil end
            elseif fk == 1 then
                for k = 1, count * fw do if data[base + k] > 1 then return nil end end
            end
            if (j - 1) == wanted and index < count then
                found = {}
                for i = 1, fw do
                    local src = big and (base + index * fw + fw - i + 1) or (base + index * fw + i)
                    found[i] = data[src]
                end
            end
        end
    end
    local left = blen - off; local exp_tail = (4 - (off % 4)) % 4
    if not found or (left ~= 0 and left ~= tail) or (tail ~= 0 and tail ~= exp_tail) then return nil end
    return found
end
M.SAMPLE_FRAME = {74, 190, 197, 47, 23, 237, 209, 31, 0, 0, 0, 1, 0, 0, 0, 6, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 191, 192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 208, 0, 0, 0, 0, 0, 0, 63, 232, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}
return M
