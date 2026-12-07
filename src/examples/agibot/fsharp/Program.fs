module Program
open UwRosV2.PlatformObservation
let check (data: byte array) =
    if project data data.Length 1 1 (0) <> Some 4602678819172646912UL then failwith "position"
    if (project data (data.Length - 1) 1 1 (0)).IsSome then failwith "trunc"
    if project data data.Length 1 2 (0) <> Some 13821547256400052224UL then failwith "velocity"
    if (project data (data.Length - 1) 1 2 (0)).IsSome then failwith "trunc"
    if project data data.Length 1 3 (0) <> Some 4610560118520545280UL then failwith "effort"
    if (project data (data.Length - 1) 1 3 (0)).IsSome then failwith "trunc"
    if project data data.Length 1 4 (0) <> Some 257UL then failwith "error_code"
    if (project data (data.Length - 1) 1 4 (0)).IsSome then failwith "trunc"
[<EntryPoint>]
let main _ =
    check sampleFrame
    check [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x06uy; 0x66uy; 0x72uy; 0x61uy; 0x6duy; 0x65uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x3fuy; 0xe0uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0xbfuy; 0xd0uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x3fuy; 0xfcuy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x01uy; 0x01uy |]
    0
