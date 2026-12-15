proc project(data: pointer; size, profile, field, index, octet: uint32): float64
  {.cdecl, importc: "wros_state_read".}

type StateField* = enum
  sfKind = 0
  sfCount = 1
  sfPosition = 2
  sfVelocity = 3
  sfEffort = 4
  sfNameLength = 5
  sfNameByte = 6
  sfFrameLength = 7
  sfFrameByte = 8
  sfSec = 9
  sfNanosec = 10
  sfStampLow = 11
  sfStampHigh = 12
  sfTime = 13
  sfError = 14
  sfBatteryCharge = 15
  sfBaseTranslation = 16
  sfBaseOrientation = 17
  sfBaseLinearVelocity = 18
  sfBaseAngularVelocity = 19
  sfImuOrientation = 20
  sfImuAngularVelocity = 21
  sfImuLinearAcceleration = 22
  sfImuMagneticField = 23
  sfMotorPosition = 24
  sfMotorVelocity = 25
  sfMotorTorque = 26
  sfJointPosition = 27
  sfJointVelocity = 28
proc readState*(data: openArray[byte]; profile: uint32; field: StateField;
                index = 0'u32; octet = 0'u32): float64 =
  if data.len < 8 or data.len > 15380: return NaN
  project(unsafeAddr data[0], uint32(data.len), profile, uint32(field), index, octet)
