module Program
open UwRosV2.PlatformObservation
let check (data: byte array) =
    if project data data.Length 1 0 (1) <> Some 1048576000UL then failwith "rpy"
    if (project data (data.Length - 1) 1 0 (1)).IsSome then failwith "trunc"
    if project data data.Length 1 1 (1) <> Some 3217031168UL then failwith "gyro"
    if (project data (data.Length - 1) 1 1 (1)).IsSome then failwith "trunc"
    if project data data.Length 1 2 (1) <> Some 1092354048UL then failwith "acc"
    if (project data (data.Length - 1) 1 2 (1)).IsSome then failwith "trunc"
[<EntryPoint>]
let main _ =
    check sampleFrame
    check [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x3euy; 0x80uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0xbfuy; 0xc0uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x41uy; 0x1cuy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
    0
