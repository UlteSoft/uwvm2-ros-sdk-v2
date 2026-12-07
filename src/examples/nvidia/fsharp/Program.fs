module Program
open UwRosV2.PlatformObservation
let check (data: byte array) =
    if project data data.Length 1 3 (0) <> Some 305419896UL then failwith "left_ticks"
    if (project data (data.Length - 1) 1 3 (0)).IsSome then failwith "trunc"
    if project data data.Length 1 4 (0) <> Some 7654321UL then failwith "right_ticks"
    if (project data (data.Length - 1) 1 4 (0)).IsSome then failwith "trunc"
    if project data data.Length 1 5 (0) <> Some 4294967301UL then failwith "encoder_timestamp"
    if (project data (data.Length - 1) 1 5 (0)).IsSome then failwith "trunc"
[<EntryPoint>]
let main _ =
    check sampleFrame
    check [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x06uy; 0x66uy; 0x72uy; 0x61uy; 0x6duy; 0x65uy; 0x00uy; 0x00uy; 0x00uy; 0x12uy; 0x34uy; 0x56uy; 0x78uy; 0x00uy; 0x74uy; 0xcbuy; 0xb1uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x05uy |]
    0
