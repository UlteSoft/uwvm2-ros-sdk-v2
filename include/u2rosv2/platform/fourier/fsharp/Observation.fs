module UwRosV2.PlatformObservation
let private layout = [| (8, 1, 0); (4, 1, 2); (8, -1, 0); (8, -1, 0); (8, 3, 0); (8, 3, 0); (8, 4, 0); (8, 1, 0); (8, 1, 0); (8, 3, 0); (8, 3, 0) |]
let private word (b: byte array) (off: int) (w: int) (big: bool) : uint64 =
    match w with
    | 1 -> uint64 b.[off]
    | 2 -> if big then (uint64 b.[off] <<< 8) ||| uint64 b.[off + 1] else uint64 b.[off] ||| (uint64 b.[off + 1] <<< 8)
    | 4 ->
        if big then (uint64 b.[off] <<< 24) ||| (uint64 b.[off + 1] <<< 16) ||| (uint64 b.[off + 2] <<< 8) ||| uint64 b.[off + 3]
        else uint64 b.[off] ||| (uint64 b.[off + 1] <<< 8) ||| (uint64 b.[off + 2] <<< 16) ||| (uint64 b.[off + 3] <<< 24)
    | 8 ->
        if big then
            (uint64 b.[off] <<< 56) ||| (uint64 b.[off + 1] <<< 48) ||| (uint64 b.[off + 2] <<< 40) ||| (uint64 b.[off + 3] <<< 32) |||
            (uint64 b.[off + 4] <<< 24) ||| (uint64 b.[off + 5] <<< 16) ||| (uint64 b.[off + 6] <<< 8) ||| uint64 b.[off + 7]
        else
            uint64 b.[off] ||| (uint64 b.[off + 1] <<< 8) ||| (uint64 b.[off + 2] <<< 16) ||| (uint64 b.[off + 3] <<< 24) |||
            (uint64 b.[off + 4] <<< 32) ||| (uint64 b.[off + 5] <<< 40) ||| (uint64 b.[off + 6] <<< 48) ||| (uint64 b.[off + 7] <<< 56)
    | _ -> 0UL
let private validUtf8 (b: byte array) (startOff: int) (slen: int) (forbidNul: bool) : bool =
    let mutable i = 0
    let mutable ok = true
    while ok && i < slen do
        let c = b.[startOff + i]
        if c < 0x80uy then
            if forbidNul && c = 0uy then ok <- false
            i <- i + 1
        elif c >= 0xc2uy && c <= 0xdfuy then
            if i + 2 > slen || (b.[startOff + i + 1] &&& 0xc0uy) <> 0x80uy then ok <- false
            else i <- i + 2
        elif c >= 0xe0uy && c <= 0xefuy then
            if i + 3 > slen then ok <- false
            else
                let b1 = b.[startOff + i + 1]
                if (b1 &&& 0xc0uy) <> 0x80uy || (b.[startOff + i + 2] &&& 0xc0uy) <> 0x80uy then ok <- false
                elif (c = 0xe0uy && b1 < 0xa0uy) || (c = 0xeduy && b1 >= 0xa0uy) then ok <- false
                else i <- i + 3
        elif c >= 0xf0uy && c <= 0xf4uy then
            if i + 4 > slen then ok <- false
            else
                let b1 = b.[startOff + i + 1]
                if (b1 &&& 0xc0uy) <> 0x80uy || (b.[startOff + i + 2] &&& 0xc0uy) <> 0x80uy || (b.[startOff + i + 3] &&& 0xc0uy) <> 0x80uy then ok <- false
                elif (c = 0xf0uy && b1 < 0x90uy) || (c = 0xf4uy && b1 > 0x8fuy) then ok <- false
                else i <- i + 4
        else ok <- false
    ok
let internal projectAt (data: byte array) (len: int) (fmt: int) (wanted: int) (index: int) : (uint64 * int) option =
    if isNull data || len < 0 || len > data.Length || index < 0 then None else
    let cdr = (fmt = 1) || (fmt = 3 && len <> 32)
    let mutable big = (fmt = 2)
    let mutable prefix = 0
    let mutable tail = 0
    let mutable ok = true
    if cdr then
        if len < 4 || data.[0] <> 0uy || data.[1] > 1uy || data.[2] <> 0uy || data.[3] > 3uy then ok <- false
        else big <- (data.[1] = 0uy); prefix <- 4; tail <- int data.[3]
    elif fmt = 2 then
        if len < 8 || word data 0 8 true <> 0x4abec52f17edd11fUL then ok <- false else prefix <- 8
    if not ok then None else
    let bodyLen = len - prefix
    let mutable off = 0
    let mutable saved = 0
    let mutable v = 0UL
    let mutable found = false
    let mutable at = 0
    let mutable j = 0
    while ok && j < layout.Length do
        let (fw, fr, fk) = layout.[j]
        let mutable count = 0
        if fw <> 0 && fw <> 1 && fw <> 2 && fw <> 4 && fw <> 8 then ok <- false
        elif fr > 0 then count <- fr
        elif fr = 0 then
            let pad = if cdr then (4 - (off &&& 3)) &&& 3 else 0
            if pad > bodyLen - off || 4 > bodyLen - off - pad then ok <- false
            else
                off <- off + pad
                let cu = word data (prefix + off) 4 big
                off <- off + 4
                if cu > 0x7fffffffUL then ok <- false else count <- int cu
        elif fr = -1 then count <- saved
        else
            if fw = 0 || fr = -32768 then ok <- false
            else
                let stride = (-1 - fr) * fw
                if stride <= 0 || (bodyLen - off) % stride <> 0 then ok <- false else count <- (bodyLen - off) / fw
        if ok then
            if fw = 0 then
                for _ = 0 to count - 1 do
                    if ok then
                        let pad = if cdr then (4 - (off &&& 3)) &&& 3 else 0
                        if pad > bodyLen - off || 4 > bodyLen - off - pad then ok <- false
                        else
                            off <- off + pad
                            let su = word data (prefix + off) 4 big
                            off <- off + 4
                            if su > uint64 (bodyLen - off) then ok <- false
                            else
                                let slen = int su
                                if cdr then
                                    if slen = 0 || data.[prefix + off + slen - 1] <> 0uy || not (validUtf8 data (prefix + off) (slen - 1) true) then ok <- false
                                    else off <- off + slen
                                elif not (validUtf8 data (prefix + off) slen false) then ok <- false
                                else off <- off + slen
            elif count > 0 then
                let pad = if cdr then (fw - (off &&& (fw - 1))) &&& (fw - 1) else 0
                if pad > bodyLen - off || count > (bodyLen - off - pad) / fw then ok <- false
                else
                    off <- off + pad
                    let baseOff = prefix + off
                    off <- off + count * fw
                    if fk = 2 then
                        if fw <> 4 then ok <- false
                        else
                            let sc = word data baseOff 4 big
                            if sc > 0x7fffffffUL then ok <- false else saved <- int sc
                    elif fk = 1 then
                        for k = 0 to count * fw - 1 do if data.[baseOff + k] > 1uy then ok <- false
                    if ok && j = wanted && index < count then at <- baseOff + index * fw; v <- word data (baseOff + index * fw) fw big; found <- true
        j <- j + 1
    let left = bodyLen - off
    let expTail = (4 - (off &&& 3)) &&& 3
    if not ok || not found || left <> tail || (tail <> 0 && tail <> expTail) then None else Some (v, at)
let project data len fmt wanted index = projectAt data len fmt wanted index |> Option.map fst
let sampleFrame = [| 0x4auy; 0xbeuy; 0xc5uy; 0x2fuy; 0x17uy; 0xeduy; 0xd1uy; 0x1fuy; 0x00uy; 0x00uy; 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x06uy; 0x00uy; 0x00uy; 0x00uy; 0x02uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0xbfuy; 0xc0uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x3fuy; 0xe0uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x3fuy; 0xd0uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x3fuy; 0xe8uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
