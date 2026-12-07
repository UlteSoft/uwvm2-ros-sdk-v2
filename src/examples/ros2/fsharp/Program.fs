module Program
open UwRosV2.PlatformObservation
let check (data: byte array) =
    if project data data.Length 1 0 (0) <> Some 4294967294UL then failwith "sec"
    if (project data (data.Length - 1) 1 0 (0)).IsSome then failwith "trunc"
    if project data data.Length 1 1 (0) <> Some 300000000UL then failwith "nanosec"
    if (project data (data.Length - 1) 1 1 (0)).IsSome then failwith "trunc"
[<EntryPoint>]
let main _ =
    check sampleFrame
    check [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0xffuy; 0xffuy; 0xffuy; 0xfeuy; 0x11uy; 0xe1uy; 0xa3uy; 0x00uy |]
    0
