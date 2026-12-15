// Package robotstate reads immutable WROS observation bodies with cgo.
package robotstate

// #include "../../../../../platform/robot_state/projection.c"
import "C"
import "math"

type Field uint32

const (
	Kind Field = 0
	Count Field = 1
	Position Field = 2
	Velocity Field = 3
	Effort Field = 4
	NameLength Field = 5
	NameByte Field = 6
	FrameLength Field = 7
	FrameByte Field = 8
	Sec Field = 9
	Nanosec Field = 10
	StampLow Field = 11
	StampHigh Field = 12
	Time Field = 13
	Error Field = 14
	BatteryCharge Field = 15
	BaseTranslation Field = 16
	BaseOrientation Field = 17
	BaseLinearVelocity Field = 18
	BaseAngularVelocity Field = 19
	ImuOrientation Field = 20
	ImuAngularVelocity Field = 21
	ImuLinearAcceleration Field = 22
	ImuMagneticField Field = 23
	MotorPosition Field = 24
	MotorVelocity Field = 25
	MotorTorque Field = 26
	JointPosition Field = 27
	JointVelocity Field = 28
)

func ReadState(data []byte, profile uint32, field Field, index, octet uint32) (float64, bool) {
	if len(data) < 8 || len(data) > 15380 {
		return 0, false
	}
	value := float64(C.wros_state_read((*C.uint8_t)(&data[0]), C.uint32_t(len(data)),
		C.uint32_t(profile), C.uint32_t(field), C.uint32_t(index), C.uint32_t(octet)))
	return value, !math.IsNaN(value)
}
