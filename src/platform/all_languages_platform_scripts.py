"""Generate WASIp1 interpreter platform bindings (py, cl, lua, perl, php, r, ruby, tcl) + Xmake examples."""
import struct
from all_languages_platform_native import xmake_file

PACK = {"bool": "B", "i8": "b", "u8": "B", "i16": "h", "u16": "H", "i32": "i", "u32": "I",
        "i64": "q", "u64": "Q", "f32": "f", "f64": "d"}


def expected_le_bytes(r) -> list[int]:
    return list(struct.pack("<" + PACK[r.field.type], r.sample))


def emit_python(record, out, root, *, skip_example=False):
    p, ident = record.platform, record.ident
    sample = record.example()
    big = record.example(big_cdr=True) if record.mode in (1, 3) else None

    if not (root / f"include/u2rosv2/platform/{p}/py/{ident}.py").is_file() and not (
        root / f"include/u2rosv2/platform/{p}/py/{p}.py"
    ).is_file():
        host_py = [
            f'"""{p} Wasm platform extension imports."""',
            "from _uwros_runtime import raw",
            f'def version(): return raw("{ident}.version")',
            f'def profile(): return raw("{ident}.profile")',
            f'def decode(type_id, memory, source, size, output, capacity, result_size):',
            f'    return raw("{ident}.wire.decode", type_id, memory, source, size, output, capacity, result_size)',
            f'def encode(type_id, memory, source, size, output, capacity, result_size):',
            f'    return raw("{ident}.wire.encode", type_id, memory, source, size, output, capacity, result_size)',
            "",
        ]
        out[f"include/u2rosv2/platform/{p}/py/{ident}.py"] = "\n".join(host_py)

    fields_py = ", ".join(f"({f.width}, {f.repeat}, {f.kind})" for f in record.fields)
    obs_py = [
        f'"""Bounds-checked observation & sample encoder for {record.spec["type"]}."""',
        "import struct",
        f"_LAYOUT = ({fields_py},)",
        "_U32_LE = struct.Struct('<I')",
        "_U32_BE = struct.Struct('>I')",
        "def _valid_utf8(raw, forbid_nul):",
        "    b = raw.tobytes() if isinstance(raw, memoryview) else raw",
        "    if forbid_nul and b'\\x00' in b: return False",
        "    try:",
        "        b.decode('utf-8', 'strict')",
        "        return True",
        "    except UnicodeDecodeError:",
        "        return False",
        "def _project_core(data, fmt, reqs, positions=None):",
        "    if not isinstance(data, (bytes, bytearray, memoryview)) or not reqs: return None",
        "    n_reqs = len(reqs)",
        "    for rq in reqs:",
        "        if rq[1] < 0: return None",
        "    n = len(data)",
        "    cdr = (fmt == 1) or (fmt == 3 and n != 32)",
        "    big = (fmt == 2)",
        "    prefix = tail = 0",
        "    if cdr:",
        "        if n < 4 or data[0] != 0 or data[1] > 1 or data[2] != 0 or data[3] > 3: return None",
        "        big = (data[1] == 0); prefix = 4; tail = data[3]",
        "    elif fmt == 2:",
        "        if n < 8 or bytes(data[:8]) != b'\\x4a\\xbe\\xc5\\x2f\\x17\\xed\\xd1\\x1f': return None",
        "        prefix = 8",
        "    u32_st = _U32_BE if big else _U32_LE",
        "    body = memoryview(data)[prefix:]",
        "    blen = len(body); off = saved = 0",
        "    out = [None] * n_reqs",
        "    matched = 0",
        "    for j, (fw, fr, fk) in enumerate(_LAYOUT):",
        "        if fw not in (0, 1, 2, 4, 8): return None",
        "        if fr > 0: count = fr",
        "        elif fr == 0:",
        "            pad = ((4 - (off & 3)) & 3) if cdr else 0",
        "            if pad > blen - off or 4 > blen - off - pad: return None",
        "            off += pad; count = u32_st.unpack_from(body, off)[0]; off += 4",
        "            if count > 0x7fffffff: return None",
        "        elif fr == -1: count = saved",
        "        else:",
        "            if fw == 0 or fr < -32767: return None",
        "            stride = (-1 - fr) * fw",
        "            if stride <= 0 or (blen - off) % stride != 0: return None",
        "            count = (blen - off) // fw",
        "        if fw == 0:",
        "            for _ in range(count):",
        "                pad = ((4 - (off & 3)) & 3) if cdr else 0",
        "                if pad > blen - off or 4 > blen - off - pad: return None",
        "                off += pad; slen = u32_st.unpack_from(body, off)[0]; off += 4",
        "                if slen > blen - off: return None",
        "                if cdr:",
        "                    if slen == 0 or body[off + slen - 1] != 0 or not _valid_utf8(body[off : off + slen - 1], True): return None",
        "                elif not _valid_utf8(body[off : off + slen], False): return None",
        "                off += slen",
        "            continue",
        "        if count == 0: continue",
        "        pad = ((fw - (off & (fw - 1))) & (fw - 1)) if cdr else 0",
        "        if pad > blen - off or count > (blen - off - pad) // fw: return None",
        "        off += pad; base = off; off += count * fw",
        "        if fk == 2:",
        "            if fw != 4: return None",
        "            saved = u32_st.unpack_from(body, base)[0]",
        "            if saved > 0x7fffffff: return None",
        "        elif fk == 1:",
        "            for k in range(count * fw):",
        "                if body[base + k] > 1: return None",
        "        for q, rq in enumerate(reqs):",
        "            if rq[0] == j and rq[1] < count:",
        "                if out[q] is None: matched += 1",
        "                pos = base + rq[1] * fw",
        "                if positions is not None: positions[q] = (prefix + pos, big)",
        "                st = rq[3] if big else rq[2]",
        "                if st is not None:",
        "                    v = st.unpack_from(body, pos)[0]",
        "                    out[q] = bool(v) if rq[4] else v",
        "                else:",
        "                    raw = bytes(body[pos : pos + fw])",
        "                    out[q] = raw[::-1] if big else raw",
        "    left = blen - off; exp_tail = (4 - (off & 3)) & 3",
        "    if matched != n_reqs or left != tail or (tail != 0 and tail != exp_tail): return None",
        "    return out",
        "def project_bytes(data, fmt, wanted, index):",
        "    res = _project_core(data, fmt, ((wanted, index, None, None, False),))",
        "    return None if res is None else res[0]",
        "def project_batch_raw(data, fmt, reqs, positions=None):",
        "    return _project_core(data, fmt, reqs, positions)",
        f"SAMPLE_FRAME = bytes([{', '.join(str(b) for b in sample)}])",
        "def encode_sample(): return SAMPLE_FRAME",
    ]
    for r in record.readings:
        idx_p = ", index" if r.indexed else ""
        idx_v = f"index * {r.step} + {r.base}" if r.step != 1 else ("index" if r.indexed else "0")
        fmt_ch = PACK[r.field.type]
        is_b = "True" if r.field.type == "bool" else "False"
        st_le_name = f"_ST_LE_{fmt_ch}"
        st_be_name = f"_ST_BE_{fmt_ch}"
        obs_py += [
            f"_S_{r.name}_LE = struct.Struct('<{fmt_ch}')",
            f"_S_{r.name}_BE = struct.Struct('>{fmt_ch}')",
        ]
        if not r.indexed:
            obs_py += [
                f"_REQ_{r.name} = (({r.number}, 0, _S_{r.name}_LE, _S_{r.name}_BE, {is_b}),)",
                f"def read_{r.name}(data):",
                f"    res = _project_core(data, {record.mode}, _REQ_{r.name})",
                "    return None if res is None else res[0]",
            ]
        else:
            obs_py += [
                f"def read_{r.name}(data{idx_p}):",
                "    if index < 0 or index > 0x0fffffff: return None",
                f"    res = _project_core(data, {record.mode}, (({r.number}, {idx_v}, _S_{r.name}_LE, _S_{r.name}_BE, {is_b}),))",
                "    return None if res is None else res[0]",
            ]
    out[f"include/u2rosv2/platform/{p}/py/{ident}_observation.py"] = "\n".join(obs_py) + "\n"

    if not skip_example and not (root / f"src/examples/{p}/py/xmake.lua").is_file():
        ex = [
            f"import {ident}_observation as obs",
            "def check(data):",
        ]
        for r in record.readings:
            idx = ", 1" if r.indexed else ""
            lit = ("True" if r.sample else "False") if r.field.type == "bool" else repr(r.sample)
            ex += [
                f"    assert obs.read_{r.name}(data{idx}) == {lit}",
                f"    assert obs.read_{r.name}(data[:-1]{idx}) is None",
            ]
            if r.indexed:
                ex.append(f"    assert obs.read_{r.name}(data, -1) is None")
        ex += ["check(obs.encode_sample())"]
        if big is not None:
            ex.append(f"check(bytes([{', '.join(str(b) for b in big)}]))")
        if record.mode == 3:
            ex.append("check(obs.SAMPLE_FRAME[4:])")
        out[f"src/examples/{p}/py/main.py"] = "\n".join(ex) + "\n"
        out[f"src/examples/{p}/py/xmake.lua"] = xmake_file(p, "py", ["main.py"], queries=("python-runtime",))


def emit_lua(record, out):
    p = record.platform
    sample = list(record.example())
    big = list(record.example(big_cdr=True)) if record.mode in (1, 3) else None
    fields_lua = ", ".join(f"{{{f.width}, {f.repeat}, {f.kind}}}" for f in record.fields)
    lua = [
        "local M = {}",
        f"local LAYOUT = {{{fields_lua}}}",
        "local LCM_MAGIC = {0x4a, 0xbe, 0xc5, 0x2f, 0x17, 0xed, 0xd1, 0x1f}",
        "local function u32(b, off, big)",
        "    if big then return b[off]*16777216 + b[off+1]*65536 + b[off+2]*256 + b[off+3] end",
        "    return b[off] + b[off+1]*256 + b[off+2]*65536 + b[off+3]*16777216",
        "end",
        "local function valid_utf8(d, off1, slen, forbid_nul)",
        "    local i = 0",
        "    while i < slen do",
        "        local c = d[off1 + i]",
        "        if type(c) ~= 'number' or c < 0 or c > 255 or math.floor(c) ~= c then return false end",
        "        if c < 0x80 then",
        "            if forbid_nul and c == 0 then return false end",
        "            i = i + 1",
        "        elseif c >= 0xc2 and c <= 0xdf then",
        "            if i + 2 > slen then return false end",
        "            local b1 = d[off1 + i + 1]",
        "            if (b1 & 0xc0) ~= 0x80 then return false end",
        "            i = i + 2",
        "        elseif c >= 0xe0 and c <= 0xef then",
        "            if i + 3 > slen then return false end",
        "            local b1, b2 = d[off1 + i + 1], d[off1 + i + 2]",
        "            if (b1 & 0xc0) ~= 0x80 or (b2 & 0xc0) ~= 0x80 then return false end",
        "            if (c == 0xe0 and b1 < 0xa0) or (c == 0xed and b1 >= 0xa0) then return false end",
        "            i = i + 3",
        "        elseif c >= 0xf0 and c <= 0xf4 then",
        "            if i + 4 > slen then return false end",
        "            local b1, b2, b3 = d[off1 + i + 1], d[off1 + i + 2], d[off1 + i + 3]",
        "            if (b1 & 0xc0) ~= 0x80 or (b2 & 0xc0) ~= 0x80 or (b3 & 0xc0) ~= 0x80 then return false end",
        "            if (c == 0xf0 and b1 < 0x90) or (c == 0xf4 and b1 > 0x8f) then return false end",
        "            i = i + 4",
        "        else return false end",
        "    end",
        "    return true",
        "end",
        "function M.project_bytes(data, len, fmt, wanted, index, loc)",
        "    if type(data) ~= 'table' or index < 0 or len < 0 or len > #data then return nil end",
        "    local cdr = (fmt == 1) or (fmt == 3 and len ~= 32)",
        "    local big = (fmt == 2)",
        "    local prefix, tail = 0, 0",
        "    if cdr then",
        "        if len < 4 or data[1] ~= 0 or data[2] > 1 or data[3] ~= 0 or data[4] > 3 then return nil end",
        "        big = (data[2] == 0); prefix = 4; tail = data[4]",
        "    elseif fmt == 2 then",
        "        if len < 8 then return nil end",
        "        for i = 1, 8 do if data[i] ~= LCM_MAGIC[i] then return nil end end",
        "        prefix = 8",
        "    end",
        "    local blen = len - prefix",
        "    local off, saved, found = 0, 0, nil",
        "    for j = 1, #LAYOUT do",
        "        local fw, fr, fk = LAYOUT[j][1], LAYOUT[j][2], LAYOUT[j][3]",
        "        if fw ~= 0 and fw ~= 1 and fw ~= 2 and fw ~= 4 and fw ~= 8 then return nil end",
        "        local count = 0",
        "        if fr > 0 then count = fr",
        "        elseif fr == 0 then",
        "            local pad = cdr and ((4 - (off % 4)) % 4) or 0",
        "            if pad > blen - off or 4 > blen - off - pad then return nil end",
        "            off = off + pad; count = u32(data, prefix + off + 1, big); off = off + 4",
        "            if count > 0x7fffffff then return nil end",
        "        elseif fr == -1 then count = saved",
        "        else",
        "            if fw == 0 or fr < -32767 then return nil end",
        "            local stride = (-1 - fr) * fw",
        "            if stride <= 0 or (blen - off) % stride ~= 0 then return nil end",
        "            count = (blen - off) // fw",
        "        end",
        "        if fw == 0 then",
        "            for _ = 1, count do",
        "                local pad = cdr and ((4 - (off % 4)) % 4) or 0",
        "                if pad > blen - off or 4 > blen - off - pad then return nil end",
        "                off = off + pad; local slen = u32(data, prefix + off + 1, big); off = off + 4",
        "                if slen > blen - off then return nil end",
        "                if cdr then",
        "                    if slen == 0 or data[prefix + off + slen] ~= 0 or not valid_utf8(data, prefix + off + 1, slen - 1, true) then return nil end",
        "                elseif not valid_utf8(data, prefix + off + 1, slen, false) then return nil end",
        "                off = off + slen",
        "            end",
        "        elseif count > 0 then",
        "            local pad = cdr and ((fw - (off % fw)) % fw) or 0",
        "            if pad > blen - off or count > (blen - off - pad) // fw then return nil end",
        "            off = off + pad; local base = prefix + off; off = off + count * fw",
        "            if fk == 2 then",
        "                if fw ~= 4 then return nil end",
        "                saved = u32(data, base + 1, big)",
        "                if saved > 0x7fffffff then return nil end",
        "            elseif fk == 1 then",
        "                for k = 1, count * fw do if data[base + k] > 1 then return nil end end",
        "            end",
        "            if (j - 1) == wanted and index < count then",
        "                found = {}",
        '                if loc then loc.off, loc.big = base + index * fw + 1, big end',
        "                for i = 1, fw do",
        "                    local src = big and (base + index * fw + fw - i + 1) or (base + index * fw + i)",
        "                    found[i] = data[src]",
        "                end",
        "            end",
        "        end",
        "    end",
        "    local left = blen - off; local exp_tail = (4 - (off % 4)) % 4",
        "    if not found or left ~= tail or (tail ~= 0 and tail ~= exp_tail) then return nil end",
        "    return found",
        "end",
        f"M.SAMPLE_FRAME = {{{', '.join(str(b) for b in sample)}}}",
        "return M",
        "",
    ]
    out[f"include/u2rosv2/platform/{p}/lua/observation.lua"] = "\n".join(lua)

    ex = [
        f'local obs = require("uwrosv2/platform/{p}/observation")',
        "local function eq(a, b) if not a or #a ~= #b then return false end for i=1,#a do if a[i]~=b[i] then return false end end return true end",
        "local function check(data)",
    ]
    for r in record.readings:
        idx_v = f"{1 * r.step + r.base}" if (r.indexed and r.step != 1) else ("1" if r.indexed else "0")
        eb = ", ".join(str(b) for b in expected_le_bytes(r))
        ex += [
            f"    assert(eq(obs.project_bytes(data, #data, {record.mode}, {r.number}, {idx_v}), {{{eb}}}))",
            f"    assert(obs.project_bytes(data, #data - 1, {record.mode}, {r.number}, {idx_v}) == nil)",
        ]
    ex += ["end", "check(obs.SAMPLE_FRAME)"]
    if big is not None:
        ex.append(f"check({{{', '.join(str(b) for b in big)}}})")
    out[f"src/examples/{p}/lua/main.lua"] = "\n".join(ex) + "\n"
    out[f"src/examples/{p}/lua/xmake.lua"] = xmake_file(
        p, "lua", ["main.lua"], queries=("lua-runtime",), extra_lines=['    set_wros_entry("main.lua")']
    )


def emit_cl(record, out):
    p = record.platform
    sample = list(record.example())
    big = list(record.example(big_cdr=True)) if record.mode in (1, 3) else None
    fields_cl = " ".join(f"'({f.width} {f.repeat} {f.kind})" for f in record.fields)
    cl = [
        "(defpackage :uwrosv2-obs (:use :cl) (:export :project-bytes :*sample-frame*))",
        "(in-package :uwrosv2-obs)",
        f"(defparameter *layout* (list {fields_cl}))",
        "(defparameter *lcm-magic* #(74 190 197 47 23 237 209 31))",
        "(defun u32 (b off big)",
        "  (if big",
        "      (+ (* (aref b off) 16777216) (* (aref b (+ off 1)) 65536) (* (aref b (+ off 2)) 256) (aref b (+ off 3)))",
        "      (+ (aref b off) (* (aref b (+ off 1)) 256) (* (aref b (+ off 2)) 65536) (* (aref b (+ off 3)) 16777216))))",
        "(defun valid-utf8-p (b start slen forbid-nul)",
        "  (let ((i 0))",
        "    (loop while (< i slen) do",
        "      (let ((c (aref b (+ start i))))",
        "        (cond ((< c #x80)",
        "               (when (and forbid-nul (= c 0)) (return-from valid-utf8-p nil))",
        "               (incf i))",
        "              ((<= #xc2 c #xdf)",
        "               (when (or (> (+ i 2) slen) (/= (logand (aref b (+ start i 1)) #xc0) #x80)) (return-from valid-utf8-p nil))",
        "               (incf i 2))",
        "              ((<= #xe0 c #xef)",
        "               (when (> (+ i 3) slen) (return-from valid-utf8-p nil))",
        "               (let ((b1 (aref b (+ start i 1))))",
        "                 (when (or (/= (logand b1 #xc0) #x80) (/= (logand (aref b (+ start i 2)) #xc0) #x80)) (return-from valid-utf8-p nil))",
        "                 (when (or (and (= c #xe0) (< b1 #xa0)) (and (= c #xed) (>= b1 #xa0))) (return-from valid-utf8-p nil)))",
        "               (incf i 3))",
        "              ((<= #xf0 c #xf4)",
        "               (when (> (+ i 4) slen) (return-from valid-utf8-p nil))",
        "               (let ((b1 (aref b (+ start i 1))))",
        "                 (when (or (/= (logand b1 #xc0) #x80) (/= (logand (aref b (+ start i 2)) #xc0) #x80) (/= (logand (aref b (+ start i 3)) #xc0) #x80))",
        "                   (return-from valid-utf8-p nil))",
        "                 (when (or (and (= c #xf0) (< b1 #x90)) (and (= c #xf4) (> b1 #x8f))) (return-from valid-utf8-p nil)))",
        "               (incf i 4))",
        "              (t (return-from valid-utf8-p nil)))))",
        "    t))",
        "(defun project-bytes (data len fmt wanted index &optional loc)",
        "  (when (or (< index 0) (< len 0) (> len (length data))) (return-from project-bytes nil))",
        "  (let* ((cdr (or (= fmt 1) (and (= fmt 3) (/= len 32))))",
        "         (big (= fmt 2)) (prefix 0) (tail 0))",
        "    (cond (cdr",
        "           (when (or (< len 4) (/= (aref data 0) 0) (> (aref data 1) 1) (/= (aref data 2) 0) (> (aref data 3) 3))",
        "             (return-from project-bytes nil))",
        "           (setf big (= (aref data 1) 0) prefix 4 tail (aref data 3)))",
        "          ((= fmt 2)",
        "           (when (< len 8) (return-from project-bytes nil))",
        "           (dotimes (i 8) (when (/= (aref data i) (aref *lcm-magic* i)) (return-from project-bytes nil)))",
        "           (setf prefix 8)))",
        "    (let ((blen (- len prefix)) (off 0) (saved 0) (found nil) (j 0))",
        "      (dolist (f *layout*)",
        "        (let ((fw (first f)) (fr (second f)) (fk (third f)) (count 0))",
        "          (when (not (member fw '(0 1 2 4 8))) (return-from project-bytes nil))",
        "          (cond ((> fr 0) (setf count fr))",
        "                ((= fr 0)",
        "                 (let ((pad (if cdr (mod (- 4 (mod off 4)) 4) 0)))",
        "                   (when (> (+ pad 4) (- blen off)) (return-from project-bytes nil))",
        "                   (incf off pad) (setf count (u32 data (+ prefix off) big)) (incf off 4)",
        "                   (when (> count #x7fffffff) (return-from project-bytes nil))))",
        "                ((= fr -1) (setf count saved))",
        "                (t (when (or (= fw 0) (< fr -32767)) (return-from project-bytes nil))",
        "                   (let ((stride (* (- -1 fr) fw)))",
        "                     (when (or (<= stride 0) (/= (mod (- blen off) stride) 0)) (return-from project-bytes nil))",
        "                     (setf count (floor (- blen off) fw)))))",
        "          (cond ((= fw 0)",
        "                 (dotimes (s count)",
        "                   (let ((pad (if cdr (mod (- 4 (mod off 4)) 4) 0)))",
        "                     (when (> (+ pad 4) (- blen off)) (return-from project-bytes nil))",
        "                     (incf off pad)",
        "                     (let ((slen (u32 data (+ prefix off) big)))",
        "                       (incf off 4)",
        "                       (when (> slen (- blen off)) (return-from project-bytes nil))",
        "                       (if cdr",
        "                           (when (or (= slen 0) (/= (aref data (+ prefix off slen -1)) 0) (not (valid-utf8-p data (+ prefix off) (- slen 1) t)))",
        "                             (return-from project-bytes nil))",
        "                           (when (not (valid-utf8-p data (+ prefix off) slen nil))",
        "                             (return-from project-bytes nil)))",
        "                       (incf off slen)))))",
        "                ((> count 0)",
        "                 (let ((pad (if cdr (mod (- fw (mod off fw)) fw) 0)))",
        "                   (when (or (> pad (- blen off)) (> count (floor (- blen off pad) fw)))",
        "                     (return-from project-bytes nil))",
        "                   (incf off pad)",
        "                   (let ((base (+ prefix off)))",
        "                     (incf off (* count fw))",
        "                     (cond ((= fk 2) (when (/= fw 4) (return-from project-bytes nil)) (setf saved (u32 data base big)) (when (> saved #x7fffffff) (return-from project-bytes nil)))",
        "                           ((= fk 1) (dotimes (k (* count fw)) (when (> (aref data (+ base k)) 1) (return-from project-bytes nil)))))",
        "                     (when (and (= j wanted) (< index count))",
        "                       (let ((res (make-array fw)))",
        '                         (when loc (setf (first loc) (+ base (* index fw)) (second loc) big))',
        "                         (dotimes (i fw)",
        "                           (setf (aref res i) (aref data (if big (+ base (* index fw) (- fw 1 i)) (+ base (* index fw) i)))))",
        "                         (setf found res))))))))",
        "        (incf j))",
        "      (let ((left (- blen off)) (exp-tail (mod (- 4 (mod off 4)) 4)))",
        "        (if (or (null found) (/= left tail) (and (/= tail 0) (/= tail exp-tail)))",
        "            nil found)))))",
        f"(defparameter *sample-frame* #({' '.join(str(b) for b in sample)}))",
        "",
    ]
    out[f"include/u2rosv2/platform/{p}/cl/observation.lisp"] = "\n".join(cl)

    ex = [
        f'(load "uwrosv2/platform/{p}/observation.lisp" :verbose nil :print nil)',
        "(defun check (vec)",
    ]
    for r in record.readings:
        idx_v = f"{1 * r.step + r.base}" if (r.indexed and r.step != 1) else ("1" if r.indexed else "0")
        eb = " ".join(str(b) for b in expected_le_bytes(r))
        ex += [
            f"  (assert (equalp (uwrosv2-obs:project-bytes vec (length vec) {record.mode} {r.number} {idx_v}) #({eb})))",
            f"  (assert (null (uwrosv2-obs:project-bytes vec (- (length vec) 1) {record.mode} {r.number} {idx_v})))",
        ]
    ex += [")", "(check uwrosv2-obs:*sample-frame*)"]
    if big is not None:
        ex.append(f"(check #({' '.join(str(b) for b in big)}))")
    out[f"src/examples/{p}/cl/main.lisp"] = "\n".join(ex) + "\n"
    out[f"src/examples/{p}/cl/xmake.lua"] = xmake_file(
        p, "cl", ["main.lisp"], queries=("cl-runtime",), extra_lines=['    set_wros_entry("main.lisp")']
    )


def emit_perl_php_r_ruby_tcl(record, out):
    p = record.platform
    sample = list(record.example())
    big = list(record.example(big_cdr=True)) if record.mode in (1, 3) else None

    # 1. Perl
    fields_pl = ", ".join(f"[{f.width}, {f.repeat}, {f.kind}]" for f in record.fields)
    pl = [
        "package UwRosV2::PlatformObs;",
        "use strict; use warnings;",
        f"my @LAYOUT = ({fields_pl});",
        "my @LCM = (0x4a, 0xbe, 0xc5, 0x2f, 0x17, 0xed, 0xd1, 0x1f);",
        "sub _u32 { my ($b, $o, $big) = @_; return $big ? ($b->[$o]*16777216 + $b->[$o+1]*65536 + $b->[$o+2]*256 + $b->[$o+3]) : ($b->[$o] + $b->[$o+1]*256 + $b->[$o+2]*65536 + $b->[$o+3]*16777216); }",
        "sub _valid_utf8 {",
        "    my ($d, $start, $slen, $forbid_nul) = @_;",
        "    my $i = 0;",
        "    while ($i < $slen) {",
        "        my $c = $d->[$start + $i];",
        "        if ($c < 0x80) {",
        "            return 0 if $forbid_nul && $c == 0;",
        "            $i += 1;",
        "        } elsif ($c >= 0xc2 && $c <= 0xdf) {",
        "            return 0 if $i + 2 > $slen || ($d->[$start + $i + 1] & 0xc0) != 0x80;",
        "            $i += 2;",
        "        } elsif ($c >= 0xe0 && $c <= 0xef) {",
        "            return 0 if $i + 3 > $slen;",
        "            my $b1 = $d->[$start + $i + 1];",
        "            return 0 if ($b1 & 0xc0) != 0x80 || ($d->[$start + $i + 2] & 0xc0) != 0x80;",
        "            return 0 if ($c == 0xe0 && $b1 < 0xa0) || ($c == 0xed && $b1 >= 0xa0);",
        "            $i += 3;",
        "        } elsif ($c >= 0xf0 && $c <= 0xf4) {",
        "            return 0 if $i + 4 > $slen;",
        "            my $b1 = $d->[$start + $i + 1];",
        "            return 0 if ($b1 & 0xc0) != 0x80 || ($d->[$start + $i + 2] & 0xc0) != 0x80 || ($d->[$start + $i + 3] & 0xc0) != 0x80;",
        "            return 0 if ($c == 0xf0 && $b1 < 0x90) || ($c == 0xf4 && $b1 > 0x8f);",
        "            $i += 4;",
        "        } else { return 0; }",
        "    }",
        "    return 1;",
        "}",
        "sub project_bytes {",
        "    my ($data, $len, $fmt, $wanted, $index) = @_;",
        "    return undef if ref($data) ne 'ARRAY' || $index < 0 || $len < 0 || $len > scalar(@$data);",
        "    my $cdr = ($fmt == 1) || ($fmt == 3 && $len != 32);",
        "    my $big = ($fmt == 2); my ($prefix, $tail) = (0, 0);",
        "    if ($cdr) {",
        "        return undef if $len < 4 || $data->[0] != 0 || $data->[1] > 1 || $data->[2] != 0 || $data->[3] > 3;",
        "        $big = ($data->[1] == 0); $prefix = 4; $tail = $data->[3];",
        "    } elsif ($fmt == 2) {",
        "        return undef if $len < 8;",
        "        for my $i (0..7) { return undef if $data->[$i] != $LCM[$i]; }",
        "        $prefix = 8;",
        "    }",
        "    my $blen = $len - $prefix; my ($off, $saved, $found) = (0, 0, undef);",
        "    for my $j (0 .. $#LAYOUT) {",
        "        my ($fw, $fr, $fk) = @{$LAYOUT[$j]}; my $count = 0;",
        "        return undef if $fw != 0 && $fw != 1 && $fw != 2 && $fw != 4 && $fw != 8;",
        "        if ($fr > 0) { $count = $fr; }",
        "        elsif ($fr == 0) {",
        "            my $pad = $cdr ? ((4 - ($off % 4)) % 4) : 0;",
        "            return undef if $pad + 4 > $blen - $off;",
        "            $off += $pad; $count = _u32($data, $prefix + $off, $big); $off += 4;",
        "            return undef if $count > 0x7fffffff;",
        "        } elsif ($fr == -1) { $count = $saved; }",
        "        else {",
        "            return undef if $fw == 0 || $fr < -32767;",
        "            my $stride = (-1 - $fr) * $fw;",
        "            return undef if $stride <= 0 || ($blen - $off) % $stride != 0;",
        "            $count = int(($blen - $off) / $fw);",
        "        }",
        "        if ($fw == 0) {",
        "            for (1 .. $count) {",
        "                my $pad = $cdr ? ((4 - ($off % 4)) % 4) : 0;",
        "                return undef if $pad + 4 > $blen - $off;",
        "                $off += $pad; my $slen = _u32($data, $prefix + $off, $big); $off += 4;",
        "                return undef if $slen > $blen - $off;",
        "                if ($cdr) {",
        "                    return undef if $slen == 0 || $data->[$prefix + $off + $slen - 1] != 0 || !_valid_utf8($data, $prefix + $off, $slen - 1, 1);",
        "                } elsif (!_valid_utf8($data, $prefix + $off, $slen, 0)) { return undef; }",
        "                $off += $slen;",
        "            }",
        "            next;",
        "        }",
        "        next if $count == 0;",
        "        my $pad = $cdr ? (($fw - ($off % $fw)) % $fw) : 0;",
        "        return undef if $pad > $blen - $off || $count > int(($blen - $off - $pad) / $fw);",
        "        $off += $pad; my $base = $prefix + $off; $off += $count * $fw;",
        "        if ($fk == 2) { return undef if $fw != 4; $saved = _u32($data, $base, $big); return undef if $saved > 0x7fffffff; }",
        "        elsif ($fk == 1) { for my $k (0 .. $count * $fw - 1) { return undef if $data->[$base + $k] > 1; } }",
        "        if ($j == $wanted && $index < $count) {",
        "            my @slice = map { $data->[$big ? ($base + $index * $fw + $fw - 1 - $_) : ($base + $index * $fw + $_)] } (0 .. $fw - 1);",
        "            $found = \\@slice;",
        '            @{$_[5]} = ($base + $index * $fw, $big) if defined $_[5];',
        "        }",
        "    }",
        "    my $left = $blen - $off; my $exp = (4 - ($off % 4)) % 4;",
        "    return undef if !defined($found) || $left != $tail || ($tail != 0 && $tail != $exp);",
        "    return $found;",
        "}",
        f"our @SAMPLE = ({', '.join(str(b) for b in sample)});",
        "1;",
        "",
    ]
    out[f"include/u2rosv2/platform/{p}/perl/Observation.pm"] = "\n".join(pl)
    pl_ex = [
        "use strict; use warnings;",
        f'require "uwrosv2/platform/{p}/Observation.pm";',
        "sub check {",
        "    my ($arr) = @_;",
        "    my $n = scalar(@$arr);",
    ]
    for r in record.readings:
        idx_v = f"{1 * r.step + r.base}" if (r.indexed and r.step != 1) else ("1" if r.indexed else "0")
        eb = ",".join(str(b) for b in expected_le_bytes(r))
        pl_ex += [
            f"    my $got_{r.name} = UwRosV2::PlatformObs::project_bytes($arr, $n, {record.mode}, {r.number}, {idx_v});",
            f'    die "{r.name}" unless defined($got_{r.name}) && join(",", @$got_{r.name}) eq "{eb}";',
            f'    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, {record.mode}, {r.number}, {idx_v}));',
        ]
    pl_ex += ["}", "check(\\@UwRosV2::PlatformObs::SAMPLE);"]
    if big is not None:
        pl_ex.append(f"check([{', '.join(str(b) for b in big)}]);")
    out[f"src/examples/{p}/perl/main.pl"] = "\n".join(pl_ex) + "\n"
    out[f"src/examples/{p}/perl/xmake.lua"] = xmake_file(
        p, "perl", ["main.pl"], queries=("perl-runtime",), extra_lines=['    set_wros_entry("main.pl")']
    )

    # 2. PHP
    fields_php = ", ".join(f"[{f.width}, {f.repeat}, {f.kind}]" for f in record.fields)
    php = [
        "<?php",
        "declare(strict_types=1);",
        "namespace UwRosV2\\Platform;",
        "final class Observation {",
        f"    private const LAYOUT = [{fields_php}];",
        "    private const LCM = [0x4a, 0xbe, 0xc5, 0x2f, 0x17, 0xed, 0xd1, 0x1f];",
        "    private static function u32(array $b, int $o, bool $big): float {",
        "        return $big ? ($b[$o]*16777216.0 + $b[$o+1]*65536.0 + $b[$o+2]*256.0 + $b[$o+3]) : ($b[$o] + $b[$o+1]*256.0 + $b[$o+2]*65536.0 + $b[$o+3]*16777216.0);",
        "    }",
        "    private static function validUtf8(array $b, int $start, int $slen, bool $forbidNul): bool {",
        "        $i = 0;",
        "        while ($i < $slen) {",
        "            $c = $b[$start + $i];",
        "            if ($c < 0x80) {",
        "                if ($forbidNul && $c === 0) return false;",
        "                ++$i;",
        "            } elseif ($c >= 0xc2 && $c <= 0xdf) {",
        "                if ($i + 2 > $slen || ($b[$start + $i + 1] & 0xc0) !== 0x80) return false;",
        "                $i += 2;",
        "            } elseif ($c >= 0xe0 && $c <= 0xef) {",
        "                if ($i + 3 > $slen) return false;",
        "                $b1 = $b[$start + $i + 1];",
        "                if (($b1 & 0xc0) !== 0x80 || ($b[$start + $i + 2] & 0xc0) !== 0x80) return false;",
        "                if (($c === 0xe0 && $b1 < 0xa0) || ($c === 0xed && $b1 >= 0xa0)) return false;",
        "                $i += 3;",
        "            } elseif ($c >= 0xf0 && $c <= 0xf4) {",
        "                if ($i + 4 > $slen) return false;",
        "                $b1 = $b[$start + $i + 1];",
        "                if (($b1 & 0xc0) !== 0x80 || ($b[$start + $i + 2] & 0xc0) !== 0x80 || ($b[$start + $i + 3] & 0xc0) !== 0x80) return false;",
        "                if (($c === 0xf0 && $b1 < 0x90) || ($c === 0xf4 && $b1 > 0x8f)) return false;",
        "                $i += 4;",
        "            } else return false;",
        "        }",
        "        return true;",
        "    }",
        "    public static function projectBytes(array $data, int $len, int $fmt, int $wanted, int $index, ?array &$loc = null): ?array {",
        "        if ($index < 0 || $len < 0 || $len > count($data)) return null;",
        "        $cdr = ($fmt === 1) || ($fmt === 3 && $len !== 32);",
        "        $big = ($fmt === 2); $prefix = 0; $tail = 0;",
        "        if ($cdr) {",
        "            if ($len < 4 || $data[0] !== 0 || $data[1] > 1 || $data[2] !== 0 || $data[3] > 3) return null;",
        "            $big = ($data[1] === 0); $prefix = 4; $tail = $data[3];",
        "        } elseif ($fmt === 2) {",
        "            if ($len < 8) return null;",
        "            for ($i = 0; $i < 8; ++$i) if ($data[$i] !== self::LCM[$i]) return null;",
        "            $prefix = 8;",
        "        }",
        "        $blen = $len - $prefix; $off = 0; $saved = 0; $found = null;",
        "        foreach (self::LAYOUT as $j => $f) {",
        "            [$fw, $fr, $fk] = $f; $count = 0;",
        "            if ($fw !== 0 && $fw !== 1 && $fw !== 2 && $fw !== 4 && $fw !== 8) return null;",
        "            if ($fr > 0) $count = $fr;",
        "            elseif ($fr === 0) {",
        "                $pad = $cdr ? ((4 - ($off % 4)) % 4) : 0;",
        "                if ($pad + 4 > $blen - $off) return null;",
        "                $off += $pad; $c = self::u32($data, $prefix + $off, $big); $off += 4;",
        "                if ($c > 2147483647.0) return null; $count = (int)$c;",
        "            } elseif ($fr === -1) $count = $saved;",
        "            else {",
        "                if ($fw === 0 || $fr < -32767) return null;",
        "                $stride = (-1 - $fr) * $fw;",
        "                if ($stride <= 0 || ($blen - $off) % $stride !== 0) return null;",
        "                $count = intdiv($blen - $off, $fw);",
        "            }",
        "            if ($fw === 0) {",
        "                for ($s = 0; $s < $count; ++$s) {",
        "                    $pad = $cdr ? ((4 - ($off % 4)) % 4) : 0;",
        "                    if ($pad + 4 > $blen - $off) return null;",
        "                    $off += $pad; $sl = self::u32($data, $prefix + $off, $big); $off += 4;",
        "                    if ($sl > (float)($blen - $off)) return null; $slen = (int)$sl;",
        "                    if ($cdr) {",
        "                        if ($slen === 0 || $data[$prefix + $off + $slen - 1] !== 0 || !self::validUtf8($data, $prefix + $off, $slen - 1, true)) return null;",
        "                    } elseif (!self::validUtf8($data, $prefix + $off, $slen, false)) return null;",
        "                    $off += $slen;",
        "                }",
        "                continue;",
        "            }",
        "            if ($count === 0) continue;",
        "            $pad = $cdr ? (($fw - ($off % $fw)) % $fw) : 0;",
        "            if ($pad > $blen - $off || $count > intdiv($blen - $off - $pad, $fw)) return null;",
        "            $off += $pad; $base = $prefix + $off; $off += $count * $fw;",
        "            if ($fk === 2) { if ($fw !== 4) return null; $sc = self::u32($data, $base, $big); if ($sc > 2147483647.0) return null; $saved = (int)$sc; }",
        "            elseif ($fk === 1) { for ($k = 0; $k < $count * $fw; ++$k) if ($data[$base + $k] > 1) return null; }",
        "            if ($j === $wanted && $index < $count) {",
        "                $found = [];",
        '                $loc = [$base + $index * $fw, $big];',
        "                for ($i = 0; $i < $fw; ++$i) $found[] = $data[$big ? ($base + $index * $fw + $fw - 1 - $i) : ($base + $index * $fw + $i)];",
        "            }",
        "        }",
        "        $left = $blen - $off; $exp = (4 - ($off % 4)) % 4;",
        "        if ($found === null || $left !== $tail || ($tail !== 0 && $tail !== $exp)) return null;",
        "        return $found;",
        "    }",
        f"    public const SAMPLE = [{', '.join(str(b) for b in sample)}];",
        "}",
        "",
    ]
    out[f"include/u2rosv2/platform/{p}/php/observation.php"] = "\n".join(php)
    php_ex = [
        "<?php",
        "declare(strict_types=1);",
        f"require_once __DIR__ . '/uwrosv2/platform/{p}/observation.php';",
        "use UwRosV2\\Platform\\Observation;",
        "function check(array $d): void {",
    ]
    for r in record.readings:
        idx_v = f"{1 * r.step + r.base}" if (r.indexed and r.step != 1) else ("1" if r.indexed else "0")
        eb = ", ".join(str(b) for b in expected_le_bytes(r))
        php_ex += [
            f"    if (Observation::projectBytes($d, count($d), {record.mode}, {r.number}, {idx_v}) !== [{eb}]) exit(1);",
            f"    if (Observation::projectBytes($d, count($d) - 1, {record.mode}, {r.number}, {idx_v}) !== null) exit(1);",
        ]
    php_ex += ["}", "check(Observation::SAMPLE);"]
    if big is not None:
        php_ex.append(f"check([{', '.join(str(b) for b in big)}]);")
    out[f"src/examples/{p}/php/main.php"] = "\n".join(php_ex) + "\n"
    out[f"src/examples/{p}/php/xmake.lua"] = xmake_file(
        p, "php", ["main.php"], queries=("php-runtime",), extra_lines=['    set_wros_entry("main.php")']
    )

    # 3. GNU R
    fields_r = ", ".join(f"c({f.width}L, {f.repeat}L, {f.kind}L)" for f in record.fields)
    r_mod = [
        f"wros_obs_layout <- list({fields_r})",
        "wros_lcm_magic <- c(74L, 190L, 197L, 47L, 23L, 237L, 209L, 31L)",
        "wros_u32 <- function(b, o, big) {",
        "  if (big) b[o]*16777216 + b[o+1L]*65536 + b[o+2L]*256 + b[o+3L]",
        "  else b[o] + b[o+1L]*256 + b[o+2L]*65536 + b[o+3L]*16777216",
        "}",
        "wros_valid_utf8 <- function(d, start1, slen, forbid_nul) {",
        "  i <- 0L",
        "  while (i < slen) {",
        "    c <- as.integer(d[start1 + i])",
        "    if (is.na(c) || c < 0L || c > 255L) return(FALSE)",
        "    if (c < 128L) {",
        "      if (forbid_nul && c == 0L) return(FALSE)",
        "      i <- i + 1L",
        "    } else if (c >= 194L && c <= 223L) {",
        "      if (i + 2L > slen || bitwAnd(as.integer(d[start1 + i + 1L]), 192L) != 128L) return(FALSE)",
        "      i <- i + 2L",
        "    } else if (c >= 224L && c <= 239L) {",
        "      if (i + 3L > slen) return(FALSE)",
        "      b1 <- as.integer(d[start1 + i + 1L])",
        "      if (bitwAnd(b1, 192L) != 128L || bitwAnd(as.integer(d[start1 + i + 2L]), 192L) != 128L) return(FALSE)",
        "      if ((c == 224L && b1 < 160L) || (c == 237L && b1 >= 160L)) return(FALSE)",
        "      i <- i + 3L",
        "    } else if (c >= 240L && c <= 244L) {",
        "      if (i + 4L > slen) return(FALSE)",
        "      b1 <- as.integer(d[start1 + i + 1L])",
        "      if (bitwAnd(b1, 192L) != 128L || bitwAnd(as.integer(d[start1 + i + 2L]), 192L) != 128L || bitwAnd(as.integer(d[start1 + i + 3L]), 192L) != 128L) return(FALSE)",
        "      if ((c == 240L && b1 < 144L) || (c == 244L && b1 > 143L)) return(FALSE)",
        "      i <- i + 4L",
        "    } else return(FALSE)",
        "  }",
        "  TRUE",
        "}",
        "wros_project_bytes <- function(data, n, fmt, wanted, index, loc = NULL) {",
        "  if (index < 0L || n < 0L || n > length(data)) return(NULL)",
        "  cdr <- (fmt == 1L) || (fmt == 3L && n != 32L)",
        "  big <- (fmt == 2L); prefix <- 0L; tail <- 0L",
        "  if (cdr) {",
        "    if (n < 4L || data[1L] != 0L || data[2L] > 1L || data[3L] != 0L || data[4L] > 3L) return(NULL)",
        "    big <- (data[2L] == 0L); prefix <- 4L; tail <- data[4L]",
        "  } else if (fmt == 2L) {",
        "    if (n < 8L || !identical(as.integer(data[1:8]), wros_lcm_magic)) return(NULL)",
        "    prefix <- 8L",
        "  }",
        "  blen <- n - prefix; off <- 0L; saved <- 0L; found <- NULL",
        "  for (j in seq_along(wros_obs_layout)) {",
        "    f <- wros_obs_layout[[j]]; fw <- f[1L]; fr <- f[2L]; fk <- f[3L]; count <- 0L",
        "    if (!(fw %in% c(0L, 1L, 2L, 4L, 8L))) return(NULL)",
        "    if (fr > 0L) count <- fr",
        "    else if (fr == 0L) {",
        "      pad <- if (cdr) (4L - (off %% 4L)) %% 4L else 0L",
        "      if (pad + 4L > blen - off) return(NULL)",
        "      off <- off + pad; cval <- wros_u32(data, prefix + off + 1L, big); off <- off + 4L",
        "      if (cval > 2147483647) return(NULL); count <- as.integer(cval)",
        "    } else if (fr == -1L) count <- saved",
        "    else {",
        "      if (fw == 0L || fr < -32767L) return(NULL)",
        "      stride <- (-1L - fr) * fw",
        "      if (stride <= 0L || (blen - off) %% stride != 0L) return(NULL)",
        "      count <- (blen - off) %/% fw",
        "    }",
        "    if (fw == 0L) {",
        "      if (count > 0L) for (s in seq_len(count)) {",
        "        pad <- if (cdr) (4L - (off %% 4L)) %% 4L else 0L",
        "        if (pad + 4L > blen - off) return(NULL)",
        "        off <- off + pad; sl <- wros_u32(data, prefix + off + 1L, big); off <- off + 4L",
        "        if (sl > (blen - off)) return(NULL); slen <- as.integer(sl)",
        "        if (cdr) {",
        "          if (slen == 0L || data[prefix + off + slen] != 0L || !wros_valid_utf8(data, prefix + off + 1L, slen - 1L, TRUE)) return(NULL)",
        "        } else if (!wros_valid_utf8(data, prefix + off + 1L, slen, FALSE)) return(NULL)",
        "        off <- off + slen",
        "      }",
        "      next",
        "    }",
        "    if (count == 0L) next",
        "    pad <- if (cdr) (fw - (off %% fw)) %% fw else 0L",
        "    if (pad > blen - off || count > (blen - off - pad) %/% fw) return(NULL)",
        "    off <- off + pad; base <- prefix + off; off <- off + count * fw",
        "    if (fk == 2L) { if (fw != 4L) return(NULL); sc <- wros_u32(data, base + 1L, big); if (sc > 2147483647) return(NULL); saved <- as.integer(sc) }",
        "    else if (fk == 1L) { if (any(data[(base + 1L):(base + count * fw)] > 1L)) return(NULL) }",
        "    if ((j - 1L) == wanted && index < count) {",
        "      idxs <- (base + index * fw + 1L):(base + (index + 1L) * fw)",
        '      if (!is.null(loc)) { loc$off <- idxs[1L]; loc$big <- big }',
        "      if (big) idxs <- rev(idxs)",
        "      found <- as.integer(data[idxs])",
        "    }",
        "  }",
        "  left <- blen - off; exp_tail <- (4L - (off %% 4L)) %% 4L",
        "  if (is.null(found) || left != tail || (tail != 0L && tail != exp_tail)) return(NULL)",
        "  found",
        "}",
        f"wros_sample_frame <- c({', '.join(f'{b}L' for b in sample)})",
        "",
    ]
    out[f"include/u2rosv2/platform/{p}/r/observation.R"] = "\n".join(r_mod)
    r_ex = [
        f'sys.source("uwrosv2/platform/{p}/observation.R", envir = environment())',
        "check <- function(d) {",
    ]
    for r in record.readings:
        idx_v = f"{1 * r.step + r.base}L" if (r.indexed and r.step != 1) else ("1L" if r.indexed else "0L")
        eb = ", ".join(f"{b}L" for b in expected_le_bytes(r))
        r_ex += [
            f"  stopifnot(identical(wros_project_bytes(d, length(d), {record.mode}L, {r.number}L, {idx_v}), c({eb})))",
            f"  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, {record.mode}L, {r.number}L, {idx_v})))",
        ]
    r_ex += ["}", "check(wros_sample_frame)"]
    if big is not None:
        r_ex.append(f"check(c({', '.join(f'{b}L' for b in big)}))")
    out[f"src/examples/{p}/r/main.R"] = "\n".join(r_ex) + "\n"
    out[f"src/examples/{p}/r/xmake.lua"] = xmake_file(
        p, "r", ["main.R"], queries=("r-runtime",), extra_lines=['    set_wros_entry("main.R")']
    )

    # 4. Ruby (mruby)
    fields_rb = ", ".join(f"[{f.width}, {f.repeat}, {f.kind}]" for f in record.fields)
    rb = [
        "module UwRosV2PlatformObs",
        f"  LAYOUT = [{fields_rb}].freeze",
        "  LCM = [0x4a, 0xbe, 0xc5, 0x2f, 0x17, 0xed, 0xd1, 0x1f].freeze",
        "  def self.u32(b, o, big)",
        "    big ? (b[o]*16777216 + b[o+1]*65536 + b[o+2]*256 + b[o+3]) : (b[o] + b[o+1]*256 + b[o+2]*65536 + b[o+3]*16777216)",
        "  end",
        "  def self.valid_utf8?(b, start, slen, forbid_nul)",
        "    i = 0",
        "    while i < slen",
        "      c = b[start + i]",
        "      return false unless c.is_a?(Integer) && c >= 0 && c <= 255",
        "      if c < 0x80",
        "        return false if forbid_nul && c == 0",
        "        i += 1",
        "      elsif c >= 0xc2 && c <= 0xdf",
        "        return false if i + 2 > slen || (b[start + i + 1] & 0xc0) != 0x80",
        "        i += 2",
        "      elsif c >= 0xe0 && c <= 0xef",
        "        return false if i + 3 > slen",
        "        b1 = b[start + i + 1]",
        "        return false if (b1 & 0xc0) != 0x80 || (b[start + i + 2] & 0xc0) != 0x80",
        "        return false if (c == 0xe0 && b1 < 0xa0) || (c == 0xed && b1 >= 0xa0)",
        "        i += 3",
        "      elsif c >= 0xf0 && c <= 0xf4",
        "        return false if i + 4 > slen",
        "        b1 = b[start + i + 1]",
        "        return false if (b1 & 0xc0) != 0x80 || (b[start + i + 2] & 0xc0) != 0x80 || (b[start + i + 3] & 0xc0) != 0x80",
        "        return false if (c == 0xf0 && b1 < 0x90) || (c == 0xf4 && b1 > 0x8f)",
        "        i += 4",
        "      else",
        "        return false",
        "      end",
        "    end",
        "    true",
        "  end",
        "  def self.project_bytes(data, len, fmt, wanted, index, loc = nil)",
        "    return nil unless data.is_a?(Array)",
        "    return nil if index < 0 || len < 0 || len > data.length",
        "    cdr = (fmt == 1) || (fmt == 3 && len != 32)",
        "    big = (fmt == 2); prefix = 0; tail = 0",
        "    if cdr",
        "      return nil if len < 4 || data[0] != 0 || data[1] > 1 || data[2] != 0 || data[3] > 3",
        "      big = (data[1] == 0); prefix = 4; tail = data[3]",
        "    elsif fmt == 2",
        "      return nil if len < 8 || data[0, 8] != LCM",
        "      prefix = 8",
        "    end",
        "    blen = len - prefix; off = 0; saved = 0; found = nil",
        "    LAYOUT.each_with_index do |f, j|",
        "      fw, fr, fk = f; count = 0",
        "      return nil unless fw == 0 || fw == 1 || fw == 2 || fw == 4 || fw == 8",
        "      if fr > 0 then count = fr",
        "      elsif fr == 0",
        "        pad = cdr ? ((4 - (off % 4)) % 4) : 0",
        "        return nil if pad + 4 > blen - off",
        "        off += pad; count = u32(data, prefix + off, big).to_i; off += 4",
        "        return nil if count > 0x7fffffff",
        "      elsif fr == -1 then count = saved",
        "      else",
        "        return nil if fw == 0 || fr < -32767",
        "        stride = (-1 - fr) * fw",
        "        return nil if stride <= 0 || (blen - off) % stride != 0",
        "        count = (blen - off) / fw",
        "      end",
        "      if fw == 0",
        "        count.times do",
        "          pad = cdr ? ((4 - (off % 4)) % 4) : 0",
        "          return nil if pad + 4 > blen - off",
        "          off += pad; slen = u32(data, prefix + off, big).to_i; off += 4",
        "          return nil if slen > blen - off",
        "          if cdr",
        "            return nil if slen == 0 || data[prefix + off + slen - 1] != 0 || !valid_utf8?(data, prefix + off, slen - 1, true)",
        "          elsif !valid_utf8?(data, prefix + off, slen, false)",
        "            return nil",
        "          end",
        "          off += slen",
        "        end",
        "        next",
        "      end",
        "      next if count == 0",
        "      pad = cdr ? ((fw - (off % fw)) % fw) : 0",
        "      return nil if pad > blen - off || count > (blen - off - pad) / fw",
        "      off += pad; base = prefix + off; off += count * fw",
        "      if fk == 2 then return nil if fw != 4; saved = u32(data, base, big).to_i; return nil if saved > 0x7fffffff",
        "      elsif fk == 1 then (count * fw).times { |k| return nil if data[base + k] > 1 }",
        "      end",
        "      if j == wanted && index < count",
        "        slice = data[base + index * fw, fw]",
        '        loc.replace([base + index * fw, big]) if loc',
        "        found = big ? slice.reverse : slice",
        "      end",
        "    end",
        "    left = blen - off; exp = (4 - (off % 4)) % 4",
        "    return nil if found.nil? || left != tail || (tail != 0 && tail != exp)",
        "    found",
        "  end",
        f"  SAMPLE = [{', '.join(str(b) for b in sample)}].freeze",
        "end",
        "",
    ]
    out[f"include/u2rosv2/platform/{p}/ruby/observation.rb"] = "\n".join(rb)
    rb_ex = [
        f'require_relative "uwrosv2/platform/{p}/observation"',
        "def check(d)",
    ]
    for r in record.readings:
        idx_v = f"{1 * r.step + r.base}" if (r.indexed and r.step != 1) else ("1" if r.indexed else "0")
        eb = ", ".join(str(b) for b in expected_le_bytes(r))
        rb_ex += [
            f"  raise '{r.name}' unless UwRosV2PlatformObs.project_bytes(d, d.length, {record.mode}, {r.number}, {idx_v}) == [{eb}]",
            f"  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, {record.mode}, {r.number}, {idx_v}).nil?",
        ]
    rb_ex += ["end", "check(UwRosV2PlatformObs::SAMPLE)"]
    if big is not None:
        rb_ex.append(f"check([{', '.join(str(b) for b in big)}])")
    out[f"src/examples/{p}/ruby/main.rb"] = "\n".join(rb_ex) + "\n"
    out[f"src/examples/{p}/ruby/xmake.lua"] = xmake_file(
        p, "ruby", ["main.rb"], queries=("ruby-runtime",), extra_lines=['    set_wros_entry("main.rb")']
    )

    # 5. Tcl
    fields_tcl = " ".join(f"{{{f.width} {f.repeat} {f.kind}}}" for f in record.fields)
    tcl = [
        "namespace eval ::uwrosv2_obs {",
        f"    variable layout [list {fields_tcl}]",
        "    variable lcm {74 190 197 47 23 237 209 31}",
        "    proc u32 {b o big} {",
        "        set b0 [lindex $b $o]; set b1 [lindex $b [expr {$o+1}]]; set b2 [lindex $b [expr {$o+2}]]; set b3 [lindex $b [expr {$o+3}]]",
        "        if {$big} { return [expr {wide($b0)*16777216 + wide($b1)*65536 + wide($b2)*256 + wide($b3)}] }",
        "        return [expr {wide($b0) + wide($b1)*256 + wide($b2)*65536 + wide($b3)*16777216}]",
        "    }",
        "    proc valid_utf8 {b start slen forbid_nul} {",
        "        set i 0",
        "        while {$i < $slen} {",
        "            set c [lindex $b [expr {$start + $i}]]",
        "            if {![string is integer -strict $c] || $c < 0 || $c > 255} { return 0 }",
        "            if {$c < 0x80} {",
        "                if {$forbid_nul && $c == 0} { return 0 }",
        "                incr i",
        "            } elseif {$c >= 0xc2 && $c <= 0xdf} {",
        "                if {$i + 2 > $slen || ([lindex $b [expr {$start + $i + 1}]] & 0xc0) != 0x80} { return 0 }",
        "                incr i 2",
        "            } elseif {$c >= 0xe0 && $c <= 0xef} {",
        "                if {$i + 3 > $slen} { return 0 }",
        "                set b1 [lindex $b [expr {$start + $i + 1}]]",
        "                if {($b1 & 0xc0) != 0x80 || ([lindex $b [expr {$start + $i + 2}]] & 0xc0) != 0x80} { return 0 }",
        "                if {($c == 0xe0 && $b1 < 0xa0) || ($c == 0xed && $b1 >= 0xa0)} { return 0 }",
        "                incr i 3",
        "            } elseif {$c >= 0xf0 && $c <= 0xf4} {",
        "                if {$i + 4 > $slen} { return 0 }",
        "                set b1 [lindex $b [expr {$start + $i + 1}]]",
        "                if {($b1 & 0xc0) != 0x80 || ([lindex $b [expr {$start + $i + 2}]] & 0xc0) != 0x80 || ([lindex $b [expr {$start + $i + 3}]] & 0xc0) != 0x80} { return 0 }",
        "                if {($c == 0xf0 && $b1 < 0x90) || ($c == 0xf4 && $b1 > 0x8f)} { return 0 }",
        "                incr i 4",
        "            } else { return 0 }",
        "        }",
        "        return 1",
        "    }",
        "    proc project_bytes {data len fmt wanted index {loc {}}} {",
        "        variable layout; variable lcm",
        "        if {$index < 0 || $len < 0 || $len > [llength $data]} { return {} }",
        "        set cdr [expr {($fmt == 1) || ($fmt == 3 && $len != 32)}]",
        "        set big [expr {$fmt == 2}]; set prefix 0; set tail 0",
        "        if {$cdr} {",
        "            if {$len < 4 || [lindex $data 0] != 0 || [lindex $data 1] > 1 || [lindex $data 2] != 0 || [lindex $data 3] > 3} { return {} }",
        "            set big [expr {[lindex $data 1] == 0}]; set prefix 4; set tail [lindex $data 3]",
        "        } elseif {$fmt == 2} {",
        "            if {$len < 8 || [lrange $data 0 7] ne $lcm} { return {} }",
        "            set prefix 8",
        "        }",
        "        set blen [expr {$len - $prefix}]; set off 0; set saved 0; set found {}; set has_found 0; set j 0",
        "        foreach f $layout {",
        "            lassign $f fw fr fk; set count 0",
        "            if {$fw ni {0 1 2 4 8}} { return {} }",
        "            if {$fr > 0} { set count $fr } elseif {$fr == 0} {",
        "                set pad [expr {$cdr ? ((4 - ($off % 4)) % 4) : 0}]",
        "                if {$pad + 4 > $blen - $off} { return {} }",
        "                incr off $pad; set count [u32 $data [expr {$prefix + $off}] $big]; incr off 4",
        "                if {$count > 0x7fffffff} { return {} }",
        "            } elseif {$fr == -1} { set count $saved } else {",
        "                if {$fw == 0 || $fr < -32767} { return {} }",
        "                set stride [expr {(-1 - $fr) * $fw}]",
        "                if {$stride <= 0 || ($blen - $off) % $stride != 0} { return {} }",
        "                set count [expr {($blen - $off) / $fw}]",
        "            }",
        "            if {$fw == 0} {",
        "                for {set s 0} {$s < $count} {incr s} {",
        "                    set pad [expr {$cdr ? ((4 - ($off % 4)) % 4) : 0}]",
        "                    if {$pad + 4 > $blen - $off} { return {} }",
        "                    incr off $pad; set slen [u32 $data [expr {$prefix + $off}] $big]; incr off 4",
        "                    if {$slen > $blen - $off} { return {} }",
        "                    if {$cdr} {",
        "                        if {$slen == 0 || [lindex $data [expr {$prefix + $off + $slen - 1}]] != 0 || ![valid_utf8 $data [expr {$prefix + $off}] [expr {$slen - 1}] 1]} { return {} }",
        "                    } elseif {![valid_utf8 $data [expr {$prefix + $off}] $slen 0]} { return {} }",
        "                    incr off $slen",
        "                }",
        "                incr j; continue",
        "            }",
        "            if {$count > 0} {",
        "                set pad [expr {$cdr ? (($fw - ($off % $fw)) % $fw) : 0}]",
        "                if {$pad > $blen - $off || $count > ($blen - $off - $pad) / $fw} { return {} }",
        "                incr off $pad; set base [expr {$prefix + $off}]; incr off [expr {$count * $fw}]",
        "                if {$fk == 2} { if {$fw != 4} { return {} }; set saved [u32 $data $base $big]; if {$saved > 0x7fffffff} { return {} } } elseif {$fk == 1} {",
        "                    for {set k 0} {$k < $count * $fw} {incr k} { if {[lindex $data [expr {$base + $k}]] > 1} { return {} } }",
        "                }",
        "                if {$j == $wanted && $index < $count} {",
        "                    set slice [lrange $data [expr {$base + $index * $fw}] [expr {$base + ($index + 1) * $fw - 1}]]",
        "                    set found [expr {$big ? [lreverse $slice] : $slice}]; set has_found 1",
        '                    if {$loc ne {}} { upvar 1 $loc here; set here [list [expr {$base + $index * $fw}] $big] }',
        "                }",
        "            }",
        "            incr j",
        "        }",
        "        set left [expr {$blen - $off}]; set exp [expr {(4 - ($off % 4)) % 4}]",
        "        if {!$has_found || $left != $tail || ($tail != 0 && $tail != $exp)} { return {} }",
        "        return $found",
        "    }",
        f"    variable sample [list {' '.join(str(b) for b in sample)}]",
        "}",
        "",
    ]
    out[f"include/u2rosv2/platform/{p}/tcl/observation.tcl"] = "\n".join(tcl)
    tcl_ex = [
        f"source [file join [file dirname [info script]] uwrosv2 platform {p} observation.tcl]",
        "proc check {d} {",
        "    set n [llength $d]",
    ]
    for r in record.readings:
        idx_v = f"{1 * r.step + r.base}" if (r.indexed and r.step != 1) else ("1" if r.indexed else "0")
        eb = " ".join(str(b) for b in expected_le_bytes(r))
        tcl_ex += [
            f"    if {{[::uwrosv2_obs::project_bytes $d $n {record.mode} {r.number} {idx_v}] ne [list {eb}]}} {{ error \"{r.name}\" }}",
            f"    if {{[llength [::uwrosv2_obs::project_bytes $d [expr {{$n - 1}}] {record.mode} {r.number} {idx_v}]] != 0}} {{ error \"trunc\" }}",
        ]
    tcl_ex += ["}", "check $::uwrosv2_obs::sample"]
    if big is not None:
        tcl_ex.append(f"check [list {' '.join(str(b) for b in big)}]")
    out[f"src/examples/{p}/tcl/main.tcl"] = "\n".join(tcl_ex) + "\n"
    out[f"src/examples/{p}/tcl/xmake.lua"] = xmake_file(
        p, "tcl", ["main.tcl"], queries=("tcl-runtime",), extra_lines=['    set_wros_entry("main.tcl")']
    )


def render_scripts_platform(record, root, *, skip_py_example=False):
    out = {}
    emit_python(record, out, root, skip_example=skip_py_example)
    emit_lua(record, out)
    emit_cl(record, out)
    emit_perl_php_r_ruby_tcl(record, out)
    return out
