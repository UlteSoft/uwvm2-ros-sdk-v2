// Merge the "session" module produced by wat/render.py --session before signing.
@external("session", "wros_guest_connect")
export declare function connect(profile: u32, frameBytes: u32): i32;
@external("session", "wros_guest_poll")
export declare function poll(): i32;
@external("session", "wros_guest_disconnect")
export declare function disconnect(): i32;
@external("session", "wros_guest_size")
export declare function size(): i32;
@external("session", "wros_guest_byte")
export declare function byteAt(index: u32): i32;
@external("session", "wros_guest_read")
export declare function read(field: u32, index: u32, octet: u32): f64;
