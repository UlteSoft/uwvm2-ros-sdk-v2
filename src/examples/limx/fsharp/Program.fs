module Program
open UwRosV2.PlatformObservation
let check (data: byte array) =
    if project data data.Length 0 4 (0) <> Some 4603804719079489536UL then failwith "estimate_height"
    if (project data (data.Length - 1) 0 4 (0)).IsSome then failwith "trunc"
    if project data data.Length 0 0 (0) <> Some 524UL then failwith "header_seq"
    if (project data (data.Length - 1) 0 0 (0)).IsSome then failwith "trunc"
[<EntryPoint>]
let main _ =
    check sampleFrame
    0
