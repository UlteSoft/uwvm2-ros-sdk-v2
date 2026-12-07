module Program
open UwRosV2.PlatformObservation
let check (data: byte array) =
    if project data data.Length 0 0 (0) <> Some 3UL then failwith "charge_state"
    if (project data (data.Length - 1) 0 0 (0)).IsSome then failwith "trunc"
    if project data data.Length 0 1 (0) <> Some 1116143616UL then failwith "battery_percentage"
    if (project data (data.Length - 1) 0 1 (0)).IsSome then failwith "trunc"
[<EntryPoint>]
let main _ =
    check sampleFrame
    0
