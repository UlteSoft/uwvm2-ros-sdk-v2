import WrosStateC

// Status: 0 = success, 11 = retry exact same operation without blocking,
// any other value = error (caller may disconnect).
// byteAt returns -1 if unavailable; read returns NaN if unavailable.
public enum Guest {
    public static func connect(profileId: UInt32, frameBytes: UInt32) -> Int32 {
        wros_guest_connect(profileId, frameBytes)
    }

    public static func poll() -> Int32 {
        wros_guest_poll()
    }

    public static func disconnect() -> Int32 {
        wros_guest_disconnect()
    }

    public static func read(fieldId: UInt32, index: UInt32, byteIndex: UInt32) -> Double {
        wros_guest_read(fieldId, index, byteIndex)
    }

    public static func size() -> Int32 {
        wros_guest_size()
    }

    public static func byteAt(_ index: UInt32) -> Int32 {
        wros_guest_byte(index)
    }
}
