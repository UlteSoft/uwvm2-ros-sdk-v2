package robot_state

@(export)
state_main :: proc "c" () -> i32 {
    status := connect(3985133563, 8192)
    for status == 11 { status = connect(3985133563, 8192) }
    if status != 0 { return status }
    status = poll()
    for status == 11 { status = poll() }
    ok := status == 0 && size() > 0 && byte_at(0) == 87 && read(0,0,0) == 2.0
    status = disconnect()
    for status == 11 { status = disconnect() }
    if ok && status == 0 && size() == 0 { return 0 }
    return 1
}
