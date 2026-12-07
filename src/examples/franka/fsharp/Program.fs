module Program
open UwRosV2.PlatformObservation
let check (data: byte array) =
    if project data data.Length 1 0 (1) <> Some 13830554455654793216UL then failwith "position"
    if (project data (data.Length - 1) 1 0 (1)).IsSome then failwith "trunc"
    if project data data.Length 1 1 (1) <> Some 4607182418800017408UL then failwith "desired_position"
    if (project data (data.Length - 1) 1 1 (1)).IsSome then failwith "trunc"
    if project data data.Length 1 2 (1) <> Some 13830554455654793216UL then failwith "commanded_position"
    if (project data (data.Length - 1) 1 2 (1)).IsSome then failwith "trunc"
    if project data data.Length 1 3 (1) <> Some 13812540057145311232UL then failwith "commanded_velocity"
    if (project data (data.Length - 1) 1 3 (1)).IsSome then failwith "trunc"
    if project data data.Length 1 4 (1) <> Some 13821547256400052224UL then failwith "commanded_acceleration"
    if (project data (data.Length - 1) 1 4 (1)).IsSome then failwith "trunc"
[<EntryPoint>]
let main _ =
    check sampleFrame
    check [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x3fuy; 0xf2uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0xbfuy; 0xf0uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0xbfuy; 0xe8uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x3fuy; 0xf0uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x3fuy; 0xd0uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0xbfuy; 0xf0uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x3fuy; 0xa0uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0xbfuy; 0xb0uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x3fuy; 0xc0uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0xbfuy; 0xd0uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
    0
