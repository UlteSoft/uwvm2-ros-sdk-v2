module Program
open UwRosV2.PlatformObservation
let check (data: byte array) =
    if project data data.Length 1 1 (0) <> Some 2UL then failwith "cycle_time"
    if (project data (data.Length - 1) 1 1 (0)).IsSome then failwith "trunc"
    if project data data.Length 1 2 (0) <> Some 1UL then failwith "drives_powered"
    if (project data (data.Length - 1) 1 2 (0)).IsSome then failwith "trunc"
    if project data data.Length 1 4 (0) <> Some 0UL then failwith "guard_stop"
    if (project data (data.Length - 1) 1 4 (0)).IsSome then failwith "trunc"
    if project data data.Length 1 7 (0) <> Some 3UL then failwith "operation_mode"
    if (project data (data.Length - 1) 1 7 (0)).IsSome then failwith "trunc"
[<EntryPoint>]
let main _ =
    check sampleFrame
    check [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x02uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x03uy; 0x00uy |]
    0
