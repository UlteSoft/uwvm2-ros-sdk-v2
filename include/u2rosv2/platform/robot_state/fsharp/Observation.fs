module Wros.Observation
open System
open System.Runtime.InteropServices
type StateField =
    | Kind = 0
    | Count = 1
    | Position = 2
    | Velocity = 3
    | Effort = 4
    | NameLength = 5
    | NameByte = 6
    | FrameLength = 7
    | FrameByte = 8
    | Sec = 9
    | Nanosec = 10
    | StampLow = 11
    | StampHigh = 12
    | Time = 13
    | Error = 14
    | BatteryCharge = 15
    | BaseTranslation = 16
    | BaseOrientation = 17
    | BaseLinearVelocity = 18
    | BaseAngularVelocity = 19
    | ImuOrientation = 20
    | ImuAngularVelocity = 21
    | ImuLinearAcceleration = 22
    | ImuMagneticField = 23
    | MotorPosition = 24
    | MotorVelocity = 25
    | MotorTorque = 26
    | JointPosition = 27
    | JointVelocity = 28
[<DllImport("wros_state", EntryPoint="wros_state_read", CallingConvention=CallingConvention.Cdecl)>]
extern double private Project(byte[] data, uint32 size, uint32 profile, uint32 field, uint32 index, uint32 octet)
let readState (data: byte[]) profile (field: StateField) index octet =
    if isNull data || data.Length > 15380 then Double.NaN
    else Project(data, uint32 data.Length, profile, uint32 (int field), index, octet)
