module Program
open UwRosV2.PlatformObservation
let check (data: byte array) =
    if project data data.Length 0 0 (1 * 3 + 0) <> Some 3204448256UL then failwith "x"
    if (project data (data.Length - 1) 0 0 (1 * 3 + 0)).IsSome then failwith "trunc"
    if project data data.Length 0 0 (1 * 3 + 1) <> Some 1067450368UL then failwith "y"
    if (project data (data.Length - 1) 0 0 (1 * 3 + 1)).IsSome then failwith "trunc"
    if project data data.Length 0 0 (1 * 3 + 2) <> Some 1061158912UL then failwith "z"
    if (project data (data.Length - 1) 0 0 (1 * 3 + 2)).IsSome then failwith "trunc"
[<EntryPoint>]
let main _ =
    check sampleFrame
    0
