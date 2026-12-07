module UwRosV2.PlatformObservation
let private layout = [| (8, 1, 0); (4, 1, 2); (8, -1, 0); (8, -1, 0); (8, 3, 0); (8, 3, 0); (8, 4, 0); (8, 1, 0); (8, 1, 0); (8, 3, 0); (8, 3, 0) |]
let private word (b: byte array) (off: int) (w: int) (big: bool) : uint64 =
    let mutable res = 0UL
    for i = 0 to w - 1 do
        let idx = if big then off + w - 1 - i else off + i
        res <- res ||| (uint64 b.[idx] <<< (8 * i))
    res
let project (data: byte array) (len: int) (fmt: int) (wanted: int) (index: int) : uint64 option =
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
    let mutable j = 0
    while ok && j < layout.Length do
        let (fw, fr, fk) = layout.[j]
        let mutable count = 0
        if fr > 0 then count <- fr
        elif fr = 0 then
            let pad = if cdr then (4 - (off &&& 3)) &&& 3 else 0
            if pad > bodyLen - off || 4 > bodyLen - off - pad then ok <- false
            else off <- off + pad; count <- int (word data (prefix + off) 4 big); off <- off + 4
        elif fr = -1 then count <- saved
        else
            let stride = (-1 - fr) * fw
            if (bodyLen - off) % stride <> 0 then ok <- false else count <- (bodyLen - off) / fw
        if ok then
            if fw = 0 then
                for _ = 0 to count - 1 do
                    if ok then
                        let pad = if cdr then (4 - (off &&& 3)) &&& 3 else 0
                        if pad > bodyLen - off || 4 > bodyLen - off - pad then ok <- false
                        else
                            off <- off + pad
                            let slen = int (word data (prefix + off) 4 big)
                            off <- off + 4
                            if slen < 0 || slen > bodyLen - off || (cdr && (slen = 0 || data.[prefix + off + slen - 1] <> 0uy)) then ok <- false
                            else off <- off + slen
            elif count > 0 then
                let pad = if cdr then (fw - (off &&& (fw - 1))) &&& (fw - 1) else 0
                if pad > bodyLen - off || count > (bodyLen - off - pad) / fw then ok <- false
                else
                    off <- off + pad
                    let baseOff = prefix + off
                    off <- off + count * fw
                    if fk = 2 then saved <- int (word data baseOff 4 big)
                    elif fk = 1 then
                        for k = 0 to count * fw - 1 do if data.[baseOff + k] > 1uy then ok <- false
                    if ok && j = wanted && index < count then v <- word data (baseOff + index * fw) fw big; found <- true
        j <- j + 1
    let left = bodyLen - off
    let expTail = (4 - (off &&& 3)) &&& 3
    if not ok || not found || (left <> 0 && left <> tail) || (tail <> 0 && tail <> expTail) then None else Some v
let sampleFrame = [| 0x4auy; 0xbeuy; 0xc5uy; 0x2fuy; 0x17uy; 0xeduy; 0xd1uy; 0x1fuy; 0x00uy; 0x00uy; 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x06uy; 0x00uy; 0x00uy; 0x00uy; 0x02uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0xbfuy; 0xc0uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x3fuy; 0xe0uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x3fuy; 0xd0uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x3fuy; 0xe8uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
