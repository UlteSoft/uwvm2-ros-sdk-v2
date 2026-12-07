@_cdecl("wros_swift_checksum")
public func checksum(_ count: Int32) -> Int64 {
    precondition(count >= 0)
    let values = UnsafeMutablePointer<Int64>.allocate(capacity: Int(count))
    defer {
        values.deinitialize(count: Int(count))
        values.deallocate()
    }

    for index in 0..<Int(count) {
        values.advanced(by: index).initialize(to: Int64(index) * Int64(index + 3))
    }
    var total: Int64 = 0
    for index in 0..<Int(count) {
        total += values[index]
    }
    return total
}

@_cdecl("wros_swift_address_width")
public func addressWidth() -> Int32 {
    Int32(MemoryLayout<UnsafeRawPointer>.size * 8)
}
