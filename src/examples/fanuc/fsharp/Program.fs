module Program
open UwRosV2.PlatformObservation
let check (data: byte array) =
    if project data data.Length 1 0 (0) <> Some 3223322624UL then failwith "force_x"
    if (project data (data.Length - 1) 1 0 (0)).IsSome then failwith "trunc"
    if project data data.Length 1 2 (0) <> Some 1090781184UL then failwith "force_z"
    if (project data (data.Length - 1) 1 2 (0)).IsSome then failwith "trunc"
    if project data data.Length 1 5 (0) <> Some 3187671040UL then failwith "moment_z"
    if (project data (data.Length - 1) 1 5 (0)).IsSome then failwith "trunc"
    if project data data.Length 1 6 (0) <> Some 2UL then failwith "fs_type"
    if (project data (data.Length - 1) 1 6 (0)).IsSome then failwith "trunc"
[<EntryPoint>]
let main _ =
    check sampleFrame
    check [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0xc0uy; 0x20uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x41uy; 0x04uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0xbeuy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x02uy |]
    0
