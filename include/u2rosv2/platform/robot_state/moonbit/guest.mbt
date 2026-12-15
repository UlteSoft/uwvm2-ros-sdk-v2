// Status: 0 = success, 11 = retry exact same operation without blocking,
// any other value = error (caller may disconnect).
// byte_at returns -1 if unavailable; read returns NaN if unavailable.
extern "C" fn ffi_wros_guest_connect(profile : UInt, frame_bytes : UInt) -> Int = "wros_guest_connect"
extern "C" fn ffi_wros_guest_poll() -> Int = "wros_guest_poll"
extern "C" fn ffi_wros_guest_disconnect() -> Int = "wros_guest_disconnect"
extern "C" fn ffi_wros_guest_size() -> Int = "wros_guest_size"
extern "C" fn ffi_wros_guest_byte(index : UInt) -> Int = "wros_guest_byte"
extern "C" fn ffi_wros_guest_read(field : UInt, index : UInt, byte_index : UInt) -> Double = "wros_guest_read"

pub fn connect(profile_id : UInt, frame_bytes : UInt) -> Int {
  ffi_wros_guest_connect(profile_id, frame_bytes)
}

pub fn poll() -> Int {
  ffi_wros_guest_poll()
}

pub fn disconnect() -> Int {
  ffi_wros_guest_disconnect()
}

pub fn read(field_id : UInt, index : UInt, byte_index : UInt) -> Double {
  ffi_wros_guest_read(field_id, index, byte_index)
}

pub fn size() -> Int {
  ffi_wros_guest_size()
}

pub fn byte_at(index : UInt) -> Int {
  ffi_wros_guest_byte(index)
}
