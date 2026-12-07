module Program
open UwRosV2.PlatformObservation
let check (data: byte array) =
    if project data data.Length 1 3 (0) <> Some 85UL then failwith "soc"
    if (project data (data.Length - 1) 1 3 (0)).IsSome then failwith "trunc"
    if project data data.Length 1 4 (0) <> Some 4294966046UL then failwith "current"
    if (project data (data.Length - 1) 1 4 (0)).IsSome then failwith "trunc"
    if project data data.Length 1 5 (0) <> Some 42UL then failwith "cycle"
    if (project data (data.Length - 1) 1 5 (0)).IsSome then failwith "trunc"
    if project data data.Length 1 8 (1) <> Some 3980UL then failwith "cell_vol"
    if (project data (data.Length - 1) 1 8 (1)).IsSome then failwith "trunc"
[<EntryPoint>]
let main _ =
    check sampleFrame
    check [| 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x55uy; 0xffuy; 0xffuy; 0xfbuy; 0x1euy; 0x00uy; 0x2auy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x0fuy; 0x8cuy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy |]
    0
