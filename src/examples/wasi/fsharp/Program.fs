module Program
open UwRosV2.PlatformObservation
let check (data: byte array) =
    if project data data.Length 0 0 (0) <> Some 4UL then failwith "fs_filetype"
    if (project data (data.Length - 1) 0 0 (0)).IsSome then failwith "trunc"
    if project data data.Length 0 2 (0) <> Some 1UL then failwith "fs_flags"
    if (project data (data.Length - 1) 0 2 (0)).IsSome then failwith "trunc"
    if project data data.Length 0 4 (0) <> Some 66UL then failwith "fs_rights_base"
    if (project data (data.Length - 1) 0 4 (0)).IsSome then failwith "trunc"
    if project data data.Length 0 5 (0) <> Some 4294967297UL then failwith "fs_rights_inheriting"
    if (project data (data.Length - 1) 0 5 (0)).IsSome then failwith "trunc"
[<EntryPoint>]
let main _ =
    check sampleFrame
    0
