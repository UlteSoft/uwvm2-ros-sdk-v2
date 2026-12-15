Imports System
Imports System.Runtime.InteropServices
Namespace Wros
    Public Enum StateField As UInteger
        [Kind] = 0
        [Count] = 1
        [Position] = 2
        [Velocity] = 3
        [Effort] = 4
        [NameLength] = 5
        [NameByte] = 6
        [FrameLength] = 7
        [FrameByte] = 8
        [Sec] = 9
        [Nanosec] = 10
        [StampLow] = 11
        [StampHigh] = 12
        [Time] = 13
        [Error] = 14
        [BatteryCharge] = 15
        [BaseTranslation] = 16
        [BaseOrientation] = 17
        [BaseLinearVelocity] = 18
        [BaseAngularVelocity] = 19
        [ImuOrientation] = 20
        [ImuAngularVelocity] = 21
        [ImuLinearAcceleration] = 22
        [ImuMagneticField] = 23
        [MotorPosition] = 24
        [MotorVelocity] = 25
        [MotorTorque] = 26
        [JointPosition] = 27
        [JointVelocity] = 28
    End Enum
    Public Module Observation
        <DllImport("wros_state", EntryPoint:="wros_state_read", CallingConvention:=CallingConvention.Cdecl)>
        Private Function Project(data As Byte(), size As UInteger, profile As UInteger, field As UInteger,
                                 index As UInteger, octet As UInteger) As Double
        End Function
        Public Function ReadState(data As Byte(), profile As UInteger, field As StateField,
                                  Optional index As UInteger = 0, Optional octet As UInteger = 0) As Double
            If data Is Nothing OrElse data.Length > 15380 Then Return Double.NaN
            Return Project(data, CUInt(data.Length), profile, CUInt(field), index, octet)
        End Function
    End Module
End Namespace
