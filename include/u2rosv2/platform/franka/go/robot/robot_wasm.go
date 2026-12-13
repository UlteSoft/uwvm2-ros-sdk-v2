//go:build wasm

// Package robot provides Wasm host extension bindings and RobotClient for franka.
package robot

//go:wasmimport uwvm_ros_v2.platform_extension.franka.v1 version
func RawVersion() uint32

//go:wasmimport uwvm_ros_v2.platform_extension.franka.v1 profile
func RawProfile() uint32

//go:wasmimport uwvm_ros_v2.platform_extension.franka.v1 wire.decode
func RawDecode(typeID uint64, memory uint32, input, size, output, capacity, resultSize uint64) uint32

//go:wasmimport uwvm_ros_v2.platform_extension.franka.v1 wire.encode
func RawEncode(typeAndOrder uint64, memory uint32, input, size, output, capacity, resultSize uint64) uint32

//go:wasmimport uwvm_ros_v2.platform_extension.franka.v1 rt.compute
func RawRtCompute(selector uint64, memory uint32, input, size, output, capacity, resultSize uint64) uint32

//go:wasmimport uwvm_ros_v2.platform_extension.franka.v1 rt.validate
func RawRtValidate(selector uint64, memory uint32, input, size, output, capacity, resultSize uint64) uint32

//go:wasmimport uwvm_ros_v2.platform_extension.franka.v1 feedback.submit
func RawFeedbackSubmit(capability uint64, memory uint32, input, size, output, capacity, resultSize uint64) uint32

//go:wasmimport uwvm_ros_v2.platform_extension.franka.v1 feedback.take
func RawFeedbackTake(capability uint64, memory uint32, input, size, output, capacity, resultSize uint64) uint32

//go:wasmimport uwvm_ros_v2.platform_extension.franka.v1 command.submit
func RawCommandSubmit(capability uint64, memory uint32, input, size, output, capacity, resultSize uint64) uint32

//go:wasmimport uwvm_ros_v2.platform_extension.franka.v1 command.result
func RawCommandResult(capability uint64, memory uint32, input, size, output, capacity, resultSize uint64) uint32

func Version() uint32 { return RawVersion() }
func Profile() uint32 { return RawProfile() }
func Encode(selector uint64, memory uint32, input, size, output, capacity, resultSize uint64) uint32 {
    return RawEncode(selector, memory, input, size, output, capacity, resultSize)
}
func Decode(selector uint64, memory uint32, input, size, output, capacity, resultSize uint64) uint32 {
    return RawDecode(selector, memory, input, size, output, capacity, resultSize)
}
func Compute(selector uint64, memory uint32, input, size, output, capacity, resultSize uint64) uint32 {
    return RawRtCompute(selector, memory, input, size, output, capacity, resultSize)
}
func Validate(selector uint64, memory uint32, input, size, output, capacity, resultSize uint64) uint32 {
    return RawRtValidate(selector, memory, input, size, output, capacity, resultSize)
}
