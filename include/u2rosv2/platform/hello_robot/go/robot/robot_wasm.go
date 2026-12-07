//go:build wasm

// Package robot exposes the selected HelloRobot VM extension to WASI guests.
package robot

//go:wasmimport uwvm_ros_v2.platform_extension.hello_robot.v1 version
func Version() uint32

//go:wasmimport uwvm_ros_v2.platform_extension.hello_robot.v1 profile
func Profile() uint32

//go:wasmimport uwvm_ros_v2.platform_extension.hello_robot.v1 wire.encode
func Encode(selector uint64, memory uint32, input, size, output, capacity, resultSize uint64) uint32

//go:wasmimport uwvm_ros_v2.platform_extension.hello_robot.v1 wire.decode
func Decode(selector uint64, memory uint32, input, size, output, capacity, resultSize uint64) uint32



//go:wasmimport uwvm_ros_v2.platform_extension.hello_robot.v1 feedback.submit
func FeedbackSubmit(selector uint64, memory uint32, input, size, output, capacity, resultSize uint64) uint32

//go:wasmimport uwvm_ros_v2.platform_extension.hello_robot.v1 feedback.take
func FeedbackTake(selector uint64, memory uint32, input, size, output, capacity, resultSize uint64) uint32

//go:wasmimport uwvm_ros_v2.platform_extension.hello_robot.v1 command.submit
func CommandSubmit(selector uint64, memory uint32, input, size, output, capacity, resultSize uint64) uint32

//go:wasmimport uwvm_ros_v2.platform_extension.hello_robot.v1 command.result
func CommandResult(selector uint64, memory uint32, input, size, output, capacity, resultSize uint64) uint32
