module Program
open UwRosV2.PlatformObservation
let check (data: byte array) =
    if project data data.Length 0 1 (1) <> Some 41UL then failwith "temps"
    if (project data (data.Length - 1) 0 1 (1)).IsSome then failwith "trunc"
[<EntryPoint>]
let main _ =
    check sampleFrame
    0
