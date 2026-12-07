module Program
open UwRosV2.PlatformObservation
let check (data: byte array) =
    if project data data.Length 2 0 (0) <> Some 4294967302UL then failwith "timestamp"
    if (project data (data.Length - 1) 2 0 (0)).IsSome then failwith "trunc"
    if project data data.Length 2 2 (1) <> Some 13817043656772681728UL then failwith "q"
    if (project data (data.Length - 1) 2 2 (1)).IsSome then failwith "trunc"
    if project data data.Length 2 3 (1) <> Some 4602678819172646912UL then failwith "q_dot"
    if (project data (data.Length - 1) 2 3 (1)).IsSome then failwith "trunc"
    if project data data.Length 2 7 (0) <> Some 4598175219545276416UL then failwith "lf_touch"
    if (project data (data.Length - 1) 2 7 (0)).IsSome then failwith "trunc"
    if project data data.Length 2 8 (0) <> Some 4604930618986332160UL then failwith "rf_touch"
    if (project data (data.Length - 1) 2 8 (0)).IsSome then failwith "trunc"
[<EntryPoint>]
let main _ =
    check sampleFrame
    0
