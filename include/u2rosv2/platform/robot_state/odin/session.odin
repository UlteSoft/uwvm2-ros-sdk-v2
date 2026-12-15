package robot_state

// Status: 0 = success, 11 = retry exact same operation without blocking,
// any other value = error (caller may disconnect).
// byte_at returns -1 if unavailable; read returns NaN if unavailable.
foreign import guest "system:wros_guest"
foreign guest {
	@(link_name="wros_guest_connect")
	connect :: proc "c" (profile_id: u32, frame_bytes: u32) -> i32 ---

	@(link_name="wros_guest_poll")
	poll :: proc "c" () -> i32 ---

	@(link_name="wros_guest_disconnect")
	disconnect :: proc "c" () -> i32 ---

	@(link_name="wros_guest_read")
	read :: proc "c" (field_id: u32, index: u32, byte_index: u32) -> f64 ---

	@(link_name="wros_guest_size")
	size :: proc "c" () -> i32 ---

	@(link_name="wros_guest_byte")
	byte_at :: proc "c" (index: u32) -> i32 ---
}
