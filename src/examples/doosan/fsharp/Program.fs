module Program
open UwRosV2.PlatformObservation
let check (data: byte array) =
    if project data data.Length 0 0 (0) <> Some 2UL then failwith "level"
    if (project data (data.Length - 1) 0 0 (0)).IsSome then failwith "trunc"
    if project data data.Length 0 1 (0) <> Some 3UL then failwith "group"
    if (project data (data.Length - 1) 0 1 (0)).IsSome then failwith "trunc"
    if project data data.Length 0 2 (0) <> Some 4294967289UL then failwith "index"
    if (project data (data.Length - 1) 0 2 (0)).IsSome then failwith "trunc"
[<EntryPoint>]
let main _ =
    check sampleFrame
    0
