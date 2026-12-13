//go:build wasm

// Package robot provides Wasm host extension bindings and RobotClient for agibot.
package robot

//go:wasmimport uwvm_ros_v2.platform_extension.agibot.v1 version
func RawVersion() uint32

//go:wasmimport uwvm_ros_v2.platform_extension.agibot.v1 cdr.decode
func RawDecode(typeID uint64, memory uint32, input, size, output, capacity, resultSize uint64) uint32

//go:wasmimport uwvm_ros_v2.platform_extension.agibot.v1 cdr.encode
func RawEncode(typeAndOrder uint64, memory uint32, input, size, output, capacity, resultSize uint64) uint32

//go:wasmimport uwvm_ros_v2.platform_extension.agibot.v1 feedback.submit
func RawFeedbackSubmit(capability uint64, memory uint32, input, size, output, capacity, resultSize uint64) uint32

//go:wasmimport uwvm_ros_v2.platform_extension.agibot.v1 feedback.take
func RawFeedbackTake(capability uint64, memory uint32, input, size, output, capacity, resultSize uint64) uint32

//go:wasmimport uwvm_ros_v2.platform_extension.agibot.v1 command.submit
func RawCommandSubmit(capability uint64, memory uint32, input, size, output, capacity, resultSize uint64) uint32

//go:wasmimport uwvm_ros_v2.platform_extension.agibot.v1 command.result
func RawCommandResult(capability uint64, memory uint32, input, size, output, capacity, resultSize uint64) uint32

func Version() uint32 { return RawVersion() }
func Profile() uint32 { return 0 }
func Encode(selector uint64, memory uint32, input, size, output, capacity, resultSize uint64) uint32 {
    return RawEncode(selector, memory, input, size, output, capacity, resultSize)
}
func Decode(selector uint64, memory uint32, input, size, output, capacity, resultSize uint64) uint32 {
    return RawDecode(selector, memory, input, size, output, capacity, resultSize)
}
