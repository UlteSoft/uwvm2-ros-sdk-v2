module Program
open UwRosV2.PlatformObservation
let check (data: byte array) =
    if project data data.Length 0 0 (0) <> Some 1056964608UL then failwith "ax"
    if (project data (data.Length - 1) 0 0 (0)).IsSome then failwith "trunc"
    if project data data.Length 0 2 (0) <> Some 1092091904UL then failwith "az"
    if (project data (data.Length - 1) 0 2 (0)).IsSome then failwith "trunc"
    if project data data.Length 0 3 (0) <> Some 65416UL then failwith "a0"
    if (project data (data.Length - 1) 0 3 (0)).IsSome then failwith "trunc"
    if project data data.Length 0 8 (0) <> Some 513UL then failwith "single_tap_count"
    if (project data (data.Length - 1) 0 8 (0)).IsSome then failwith "trunc"
    if project data data.Length 0 10 (0) <> Some 305419896UL then failwith "timestamp"
    if (project data (data.Length - 1) 0 10 (0)).IsSome then failwith "trunc"
[<EntryPoint>]
let main _ =
    check sampleFrame
    0
