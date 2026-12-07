module Program
open UwRosV2.PlatformObservation
let check (data: byte array) =
    if project data data.Length 3 0 (0) <> Some 4602678819172646912UL then failwith "x"
    if (project data (data.Length - 1) 3 0 (0)).IsSome then failwith "trunc"
    if project data data.Length 3 1 (0) <> Some 13826050856027422720UL then failwith "y"
    if (project data (data.Length - 1) 3 1 (0)).IsSome then failwith "trunc"
    if project data data.Length 3 2 (0) <> Some 4602678819172646912UL then failwith "z"
    if (project data (data.Length - 1) 3 2 (0)).IsSome then failwith "trunc"
    if project data data.Length 3 3 (0) <> Some 4602678819172646912UL then failwith "w"
    if (project data (data.Length - 1) 3 3 (0)).IsSome then failwith "trunc"
[<EntryPoint>]
let main _ =
    check sampleFrame
    check [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x3fuy; 0xe0uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0xbfuy; 0xe0uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x3fuy; 0xe0uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x3fuy; 0xe0uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
    0
