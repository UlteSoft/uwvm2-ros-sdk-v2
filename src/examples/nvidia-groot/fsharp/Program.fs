module Program
open UwRosV2.PlatformObservation
let check (data: byte array) =
    if project data data.Length 0 0 (1) <> Some 1040187392UL then failwith "eef_9d"
    if (project data (data.Length - 1) 0 0 (1)).IsSome then failwith "trunc"
    if project data data.Length 0 1 (0) <> Some 1061158912UL then failwith "gripper_position"
    if (project data (data.Length - 1) 0 1 (0)).IsSome then failwith "trunc"
    if project data data.Length 0 2 (1) <> Some 3196059648UL then failwith "joint_position"
    if (project data (data.Length - 1) 0 2 (1)).IsSome then failwith "trunc"
[<EntryPoint>]
let main _ =
    check sampleFrame
    0
