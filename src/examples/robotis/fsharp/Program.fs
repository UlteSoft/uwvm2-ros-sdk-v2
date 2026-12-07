module Program
open UwRosV2.PlatformObservation
let check (data: byte array) =
    if project data data.Length 0 4 (0) <> Some 3UL then failwith "bumper"
    if (project data (data.Length - 1) 0 4 (0)).IsSome then failwith "trunc"
    if project data data.Length 0 11 (0) <> Some 4294967191UL then failwith "left_encoder"
    if (project data (data.Length - 1) 0 11 (0)).IsSome then failwith "trunc"
    if project data data.Length 0 12 (0) <> Some 300UL then failwith "right_encoder"
    if (project data (data.Length - 1) 0 12 (0)).IsSome then failwith "trunc"
    if project data data.Length 0 13 (0) <> Some 1094975488UL then failwith "battery"
    if (project data (data.Length - 1) 0 13 (0)).IsSome then failwith "trunc"
[<EntryPoint>]
let main _ =
    check sampleFrame
    0
