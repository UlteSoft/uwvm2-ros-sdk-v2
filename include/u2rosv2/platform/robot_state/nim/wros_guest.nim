# Status: 0 = success, 11 = retry exact same operation without blocking,
# any other value = error (caller may disconnect).
# byteAt returns -1 if unavailable; read returns NaN if unavailable.

proc connect*(profileId: uint32, frameBytes: uint32): int32 {.importc: "wros_guest_connect", cdecl.}
proc poll*(): int32 {.importc: "wros_guest_poll", cdecl.}
proc disconnect*(): int32 {.importc: "wros_guest_disconnect", cdecl.}
proc read*(fieldId: uint32, index: uint32, byteIndex: uint32): float64 {.importc: "wros_guest_read", cdecl.}
proc size*(): int32 {.importc: "wros_guest_size", cdecl.}
proc byteAt*(index: uint32): int32 {.importc: "wros_guest_byte", cdecl.}
