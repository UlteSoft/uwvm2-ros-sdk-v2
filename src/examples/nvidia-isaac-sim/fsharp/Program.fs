module Program
open UwRosV2.PlatformObservation
let check (data: byte array) =
    if project data data.Length 1 0 (0) <> Some 5UL then failwith "clock_sec"
    if (project data (data.Length - 1) 1 0 (0)).IsSome then failwith "trunc"
    if project data data.Length 1 1 (0) <> Some 62500000UL then failwith "clock_nanosec"
    if (project data (data.Length - 1) 1 1 (0)).IsSome then failwith "trunc"
[<EntryPoint>]
let main _ =
    check sampleFrame
    check [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x05uy; 0x03uy; 0xb9uy; 0xacuy; 0xa0uy |]
    0
