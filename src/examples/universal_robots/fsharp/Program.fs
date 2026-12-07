module Program
open UwRosV2.PlatformObservation
let check (data: byte array) =
    if project data data.Length 1 0 (0) <> Some 3UL then failwith "status"
    if (project data (data.Length - 1) 1 0 (0)).IsSome then failwith "trunc"
[<EntryPoint>]
let main _ =
    check sampleFrame
    check [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x03uy |]
    0
