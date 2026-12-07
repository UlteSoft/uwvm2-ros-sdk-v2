module Program
open UwRosV2.PlatformObservation
let check (data: byte array) =
    if project data data.Length 0 0 (0) <> Some 1234UL then failwith "feedback_id_identifier"
    if (project data (data.Length - 1) 0 0 (0)).IsSome then failwith "trunc"
    if project data data.Length 0 2 (0) <> Some 150UL then failwith "jitter_comm"
    if (project data (data.Length - 1) 0 2 (0)).IsSome then failwith "trunc"
    if project data data.Length 0 7 (0) <> Some 1111359488UL then failwith "voltage"
    if (project data (data.Length - 1) 0 7 (0)).IsSome then failwith "trunc"
    if project data data.Length 0 8 (0) <> Some 1109983232UL then failwith "temperature_motor"
    if (project data (data.Length - 1) 0 8 (0)).IsSome then failwith "trunc"
[<EntryPoint>]
let main _ =
    check sampleFrame
    0
