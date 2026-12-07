module Program
open UwRosV2.PlatformObservation
let check (data: byte array) =
    if project data data.Length 0 0 (0) <> Some 3UL then failwith "state"
    if (project data (data.Length - 1) 0 0 (0)).IsSome then failwith "trunc"
[<EntryPoint>]
let main _ =
    check sampleFrame
    0
