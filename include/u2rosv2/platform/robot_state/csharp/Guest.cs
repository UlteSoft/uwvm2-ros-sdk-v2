using System.Runtime.InteropServices;

namespace Wros.RobotState
{
    // Status: 0 = success, 11 = retry exact same operation without blocking,
    // any other value = error (caller may disconnect).
    // ByteAt returns -1 if unavailable; Read returns NaN if unavailable.
    public static class Guest
    {
        [DllImport("wros_platform", EntryPoint = "wros_guest_connect")]
        public static extern int Connect(uint profileId, uint frameBytes);

        [DllImport("wros_platform", EntryPoint = "wros_guest_poll")]
        public static extern int Poll();

        [DllImport("wros_platform", EntryPoint = "wros_guest_disconnect")]
        public static extern int Disconnect();

        [DllImport("wros_platform", EntryPoint = "wros_guest_read")]
        public static extern double Read(uint fieldId, uint index, uint byteIndex);

        [DllImport("wros_platform", EntryPoint = "wros_guest_size")]
        public static extern int Size();

        [DllImport("wros_platform", EntryPoint = "wros_guest_byte")]
        public static extern int ByteAt(uint index);
    }
}
