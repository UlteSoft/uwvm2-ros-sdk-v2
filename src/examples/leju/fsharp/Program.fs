module Program
open UwRosV2.PlatformObservation
let check (data: byte array) =
    if project data data.Length 0 1 (0) <> Some 48750UL then failwith "voltage"
    if (project data (data.Length - 1) 0 1 (0)).IsSome then failwith "trunc"
    if project data data.Length 0 2 (0) <> Some 4294965196UL then failwith "current"
    if (project data (data.Length - 1) 0 2 (0)).IsSome then failwith "trunc"
    if project data data.Length 0 5 (0) <> Some 65UL then failwith "percentage"
    if (project data (data.Length - 1) 0 5 (0)).IsSome then failwith "trunc"
    if project data data.Length 0 8 (1) <> Some 65533UL then failwith "temperatures"
    if (project data (data.Length - 1) 0 8 (1)).IsSome then failwith "trunc"
[<EntryPoint>]
let main _ =
    check sampleFrame
    0
