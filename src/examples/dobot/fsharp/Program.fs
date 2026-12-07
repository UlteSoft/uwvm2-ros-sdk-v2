module Program
open UwRosV2.PlatformObservation
let check (data: byte array) =
    if project data data.Length 1 0 (0) <> Some 0UL then failwith "is_enable"
    if (project data (data.Length - 1) 1 0 (0)).IsSome then failwith "trunc"
    if project data data.Length 1 1 (0) <> Some 1UL then failwith "is_connected"
    if (project data (data.Length - 1) 1 1 (0)).IsSome then failwith "trunc"
[<EntryPoint>]
let main _ =
    check sampleFrame
    check [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x01uy |]
    0
