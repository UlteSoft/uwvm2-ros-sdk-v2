extern fn wros_guest_connect(profile: u32, frame_bytes: u32) i32;
extern fn wros_guest_poll() i32;
extern fn wros_guest_disconnect() i32;
extern fn wros_guest_size() i32;
extern fn wros_guest_byte(index: u32) i32;
extern fn wros_guest_read(field: u32, index: u32, byte_index: u32) f64;

// Status: 0 = success, 11 = retry exact same operation without blocking,
// any other value = error (caller may disconnect).
// byteAt returns -1 if unavailable; read returns NaN if unavailable.
pub fn connect(profile_id: u32, frame_bytes: u32) i32 {
    return wros_guest_connect(profile_id, frame_bytes);
}

pub fn poll() i32 {
    return wros_guest_poll();
}

pub fn disconnect() i32 {
    return wros_guest_disconnect();
}

pub fn read(field_id: u32, index: u32, byte_index: u32) f64 {
    return wros_guest_read(field_id, index, byte_index);
}

pub fn size() i32 {
    return wros_guest_size();
}

pub fn byteAt(index: u32) i32 {
    return wros_guest_byte(index);
}
