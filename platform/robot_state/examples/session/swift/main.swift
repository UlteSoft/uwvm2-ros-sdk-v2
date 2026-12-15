@_cdecl("state_main")
public func stateMain() -> Int32 {
    var status: Int32
    repeat { status = Guest.connect(profileId: 3985133563, frameBytes: 8192) } while status == 11
    if status == 0 {
        repeat { status = Guest.poll() } while status == 11
    }
    let ok = status == 0 && Guest.size() > 0 && Guest.byteAt(0) == 87
        && Guest.read(fieldId: 0, index: 0, byteIndex: 0) == 2.0
    repeat { status = Guest.disconnect() } while status == 11
    return ok && status == 0 && Guest.size() == 0 ? 0 : 1
}
