module Program
open UwRosV2.PlatformObservation
let check (data: byte array) =
    if project data data.Length 0 0 (0) <> Some 1UL then failwith "digital_1"
    if (project data (data.Length - 1) 0 0 (0)).IsSome then failwith "trunc"
    if project data data.Length 0 1 (0) <> Some 0UL then failwith "digital_2"
    if (project data (data.Length - 1) 0 1 (0)).IsSome then failwith "trunc"
    if project data data.Length 0 2 (0) <> Some 1067450368UL then failwith "analog_1"
    if (project data (data.Length - 1) 0 2 (0)).IsSome then failwith "trunc"
    if project data data.Length 0 3 (0) <> Some 1080033280UL then failwith "analog_2"
    if (project data (data.Length - 1) 0 3 (0)).IsSome then failwith "trunc"
[<EntryPoint>]
let main _ =
    check sampleFrame
    0
