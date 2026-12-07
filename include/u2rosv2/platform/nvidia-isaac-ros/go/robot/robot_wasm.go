//go:build wasm
package robot
//go:wasmimport uwvm_ros_v2.platform_extension.nvidia-isaac-ros.v1 version
func Version() uint32
//go:wasmimport uwvm_ros_v2.platform_extension.nvidia-isaac-ros.v1 profile
func Profile() uint32
//go:wasmimport uwvm_ros_v2.platform_extension.nvidia-isaac-ros.v1 wire.encode
func Encode(selector uint64, memory uint32, input, size, output, capacity, resultSize uint64) uint32
//go:wasmimport uwvm_ros_v2.platform_extension.nvidia-isaac-ros.v1 wire.decode
func Decode(selector uint64, memory uint32, input, size, output, capacity, resultSize uint64) uint32
