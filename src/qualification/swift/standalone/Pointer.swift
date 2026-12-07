/// Read a word through a pointer using the guest's native integer width.
@_cdecl("swift_read_word")
public func readWord(_ address: UnsafePointer<UInt32>, _ bits: Int32) -> UInt32 {
    if Int.bitWidth != Int(bits) {
        return 0
    }
    return address.pointee
}
