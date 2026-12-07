module Program
open UwRosV2.PlatformObservation
let check (data: byte array) =
    if project data data.Length 1 0 (0) <> Some 1027UL then failwith "number"
    if (project data (data.Length - 1) 1 0 (0)).IsSome then failwith "trunc"
    if project data data.Length 1 2 (0) <> Some 4294967294UL then failwith "sub_code"
    if (project data (data.Length - 1) 1 2 (0)).IsSome then failwith "trunc"
    if project data data.Length 1 3 (0) <> Some 4294967295UL then failwith "datetime_sec"
    if (project data (data.Length - 1) 1 3 (0)).IsSome then failwith "trunc"
    if project data data.Length 1 4 (0) <> Some 1000UL then failwith "datetime_nanosec"
    if (project data (data.Length - 1) 1 4 (0)).IsSome then failwith "trunc"
[<EntryPoint>]
let main _ =
    check sampleFrame
    check [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x04uy; 0x03uy; 0x00uy; 0x00uy; 0x00uy; 0x06uy; 0x66uy; 0x72uy; 0x61uy; 0x6duy; 0x65uy; 0x00uy; 0x00uy; 0x00uy; 0xffuy; 0xffuy; 0xffuy; 0xfeuy; 0xffuy; 0xffuy; 0xffuy; 0xffuy; 0x00uy; 0x00uy; 0x03uy; 0xe8uy |]
    0
