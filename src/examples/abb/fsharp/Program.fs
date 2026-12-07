module Program
open UwRosV2.PlatformObservation
let check (data: byte array) =
    if project data data.Length 0 0 (0) <> Some 1095237632UL then failwith "x"
    if (project data (data.Length - 1) 0 0 (0)).IsSome then failwith "trunc"
    if project data data.Length 0 1 (0) <> Some 3224371200UL then failwith "y"
    if (project data (data.Length - 1) 0 1 (0)).IsSome then failwith "trunc"
    if project data data.Length 0 2 (0) <> Some 1056964608UL then failwith "z"
    if (project data (data.Length - 1) 0 2 (0)).IsSome then failwith "trunc"
[<EntryPoint>]
let main _ =
    check sampleFrame
    0
