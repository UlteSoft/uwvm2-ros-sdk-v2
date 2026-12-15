using System;
using System.Runtime.InteropServices;
namespace Wros {
    public enum StateField : uint {
        Kind = 0,
        Count = 1,
        Position = 2,
        Velocity = 3,
        Effort = 4,
        NameLength = 5,
        NameByte = 6,
        FrameLength = 7,
        FrameByte = 8,
        Sec = 9,
        Nanosec = 10,
        StampLow = 11,
        StampHigh = 12,
        Time = 13,
        Error = 14,
        BatteryCharge = 15,
        BaseTranslation = 16,
        BaseOrientation = 17,
        BaseLinearVelocity = 18,
        BaseAngularVelocity = 19,
        ImuOrientation = 20,
        ImuAngularVelocity = 21,
        ImuLinearAcceleration = 22,
        ImuMagneticField = 23,
        MotorPosition = 24,
        MotorVelocity = 25,
        MotorTorque = 26,
        JointPosition = 27,
        JointVelocity = 28,
    }
    public static class Observation {
        [DllImport("wros_state", EntryPoint="wros_state_read", CallingConvention=CallingConvention.Cdecl)]
        private static extern double Project([In] byte[] data, uint size, uint profile, uint field, uint index, uint octet);
        public static double ReadState(byte[] data, uint profile, StateField field, uint index = 0, uint octet = 0) =>
            data == null || data.Length > 15380 ? Double.NaN :
            Project(data, (uint)data.Length, profile, (uint)field, index, octet);
    }
}
