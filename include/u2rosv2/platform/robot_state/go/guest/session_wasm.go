//go:build wasm

// Package guest controls a single read-only session. Link the session module
// at build time. The command owns memory zero for WASIp1. The SDK session
// module must use its own relocated memory for every ROS import.
package guest

//go:wasmimport session wros_guest_connect
func Connect(profileID, frameBytes uint32) int32

//go:wasmimport session wros_guest_poll
func Poll() int32

//go:wasmimport session wros_guest_disconnect
func Disconnect() int32

//go:wasmimport session wros_guest_size
func Size() int32

//go:wasmimport session wros_guest_byte
func ByteAt(index uint32) int32

//go:wasmimport session wros_guest_read
func Read(fieldID, index, byteIndex uint32) float64
