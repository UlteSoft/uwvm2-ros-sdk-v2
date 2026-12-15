module wros_guest;

// Status: 0 = success, 11 = retry exact same operation without blocking,
// any other value = error (caller may disconnect).
// byteAt returns -1 if unavailable; read returns NaN if unavailable.

pragma(mangle, "wros_guest_connect")
extern(C) int connect(uint profileId, uint frameBytes) @trusted @nogc nothrow;

pragma(mangle, "wros_guest_poll")
extern(C) int poll() @trusted @nogc nothrow;

pragma(mangle, "wros_guest_disconnect")
extern(C) int disconnect() @trusted @nogc nothrow;

pragma(mangle, "wros_guest_read")
extern(C) double read(uint fieldId, uint index, uint byteIndex) @trusted @nogc nothrow;

pragma(mangle, "wros_guest_size")
extern(C) int size() @trusted @nogc nothrow;

pragma(mangle, "wros_guest_byte")
extern(C) int byteAt(uint index) @trusted @nogc nothrow;
