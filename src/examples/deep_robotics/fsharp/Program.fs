module Program
open UwRosV2.PlatformObservation
let check (data: byte array) =
    if project data data.Length 1 0 (0) <> Some 1048576000UL then failwith "roll"
    if (project data (data.Length - 1) 1 0 (0)).IsSome then failwith "trunc"
    if project data data.Length 1 2 (0) <> Some 3208642560UL then failwith "yaw"
    if (project data (data.Length - 1) 1 2 (0)).IsSome then failwith "trunc"
    if project data data.Length 1 5 (0) <> Some 1069547520UL then failwith "omega_z"
    if (project data (data.Length - 1) 1 5 (0)).IsSome then failwith "trunc"
    if project data data.Length 1 8 (0) <> Some 1092091904UL then failwith "acc_z"
    if (project data (data.Length - 1) 1 8 (0)).IsSome then failwith "trunc"
[<EntryPoint>]
let main _ =
    check sampleFrame
    check [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x3euy; 0x80uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0xbfuy; 0x40uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x3fuy; 0xc0uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x41uy; 0x18uy; 0x00uy; 0x00uy |]
    0
