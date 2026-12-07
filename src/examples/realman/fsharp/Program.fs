module Program
open UwRosV2.PlatformObservation
let check (data: byte array) =
    if project data data.Length 1 0 (1) <> Some 258UL then failwith "joint_error"
    if (project data (data.Length - 1) 1 0 (1)).IsSome then failwith "trunc"
    if project data data.Length 1 1 (0) <> Some 2UL then failwith "dof"
    if (project data (data.Length - 1) 1 1 (0)).IsSome then failwith "trunc"
[<EntryPoint>]
let main _ =
    check sampleFrame
    check [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x02uy; 0x00uy; 0x00uy; 0x01uy; 0x02uy; 0x02uy |]
    0
