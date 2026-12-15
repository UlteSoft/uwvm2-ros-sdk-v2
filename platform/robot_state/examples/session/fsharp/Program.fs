open Wros.RobotState
[<EntryPoint>]
let main _ =
    let mutable rc = Guest.Connect(3985133563u, 8192u)
    while rc = 11 do rc <- Guest.Connect(3985133563u, 8192u)
    if rc = 0 then
        rc <- Guest.Poll()
        while rc = 11 do rc <- Guest.Poll()
    let valid = rc = 0 && Guest.Size() > 0 && Guest.ByteAt(0u) = 87 && Guest.Read(0u, 0u, 0u) = 2.0
    rc <- Guest.Disconnect()
    while rc = 11 do rc <- Guest.Disconnect()
    if valid && rc = 0 && Guest.Size() = 0 then 0 else 1
