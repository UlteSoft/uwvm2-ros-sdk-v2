module Program
open UwRosV2.PlatformObservation
let check (data: byte array) =
    if project data data.Length 0 0 (0) <> Some 4634872519633928192UL then failwith "soc"
    if (project data (data.Length - 1) 0 0 (0)).IsSome then failwith "trunc"
    if project data data.Length 0 2 (0) <> Some 4631987401122643968UL then failwith "battery_voltage"
    if (project data (data.Length - 1) 0 2 (0)).IsSome then failwith "trunc"
    if project data data.Length 0 3 (0) <> Some 13832806255468478464UL then failwith "battery_current"
    if (project data (data.Length - 1) 0 3 (0)).IsSome then failwith "trunc"
    if project data data.Length 0 5 (0) <> Some 2UL then failwith "alarm_status_1"
    if (project data (data.Length - 1) 0 5 (0)).IsSome then failwith "trunc"
[<EntryPoint>]
let main _ =
    check sampleFrame
    0
