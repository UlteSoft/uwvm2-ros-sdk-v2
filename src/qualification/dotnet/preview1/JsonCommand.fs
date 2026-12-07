// Copyright (c) UlteSoft. Licensed under the APL-2.0 License.
module JsonCommand

open System
open System.Diagnostics
open System.Text.Json

[<EntryPoint>]
let main _ =
    let start = Stopwatch.GetTimestamp()
    let mutable sum = 0L
    for i in 0 .. 19999 do
        use document = JsonDocument.Parse("""{"samples":[0,1,2,3],"multiplier":1}""")
        let root = document.RootElement
        sum <- sum + int64 (root.GetProperty("samples").[2].GetInt32() * (i / 2)
                            + (i % 2) * root.GetProperty("multiplier").GetInt32())
    if sum <> 199990000L then 4
    else
        let nanoseconds = int64 (Stopwatch.GetElapsedTime(start).TotalMilliseconds * 1000000.0)
        Console.WriteLine("wros-fs-json proof=" + string sum + " clock-ns=" + string nanoseconds)
        if nanoseconds > 0L then 0 else 5
