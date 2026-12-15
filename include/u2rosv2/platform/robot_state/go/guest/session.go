//go:build !wasm

package guest

/*
#include "../../../../../../platform/robot_state/session.h"
*/
import "C"

// Connect opens the shared read-only state session.
// Status: 0 = success, 11 = retry exact same operation without blocking, other = error (caller may disconnect).
func Connect(profileID uint32, frameBytes uint32) int32 {
	return int32(C.wros_guest_connect(C.uint32_t(profileID), C.uint32_t(frameBytes)))
}

// Poll refreshes session state; returns 0 on success, 11 to retry exact same operation without blocking.
func Poll() int32 {
	return int32(C.wros_guest_poll())
}

// Disconnect closes the session; returns 0 on success, 11 to retry exact same operation without blocking.
func Disconnect() int32 {
	return int32(C.wros_guest_disconnect())
}

// Read returns the field value as float64, or NaN if unavailable.
func Read(fieldID uint32, index uint32, byteIndex uint32) float64 {
	return float64(C.wros_guest_read(C.uint32_t(fieldID), C.uint32_t(index), C.uint32_t(byteIndex)))
}

// Size returns the current frame byte size.
func Size() int32 {
	return int32(C.wros_guest_size())
}

// ByteAt returns the byte at index, or -1 if unavailable.
func ByteAt(index uint32) int32 {
	return int32(C.wros_guest_byte(C.uint32_t(index)))
}
