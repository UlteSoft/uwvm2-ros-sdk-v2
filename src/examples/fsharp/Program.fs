module Samples

open System

[<EntryPoint>]
let main _ =
    let samples = [| 3; 5; 7 |]
    let total = SampleTotals.total samples
    Console.WriteLine("F# sample total: " + string total)
    if total = 15 then 0 else 1
