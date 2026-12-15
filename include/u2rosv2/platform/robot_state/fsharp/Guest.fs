namespace Wros.RobotState

open System.Runtime.InteropServices

// Status: 0 = success, 11 = retry exact same operation without blocking,
// any other value = error (caller may disconnect).
// ByteAt returns -1 if unavailable; Read returns NaN if unavailable.
module Guest =
    [<DllImport("wros_platform", EntryPoint = "wros_guest_connect")>]
    extern int32 Connect(uint32 profileId, uint32 frameBytes)

    [<DllImport("wros_platform", EntryPoint = "wros_guest_poll")>]
    extern int32 Poll()

    [<DllImport("wros_platform", EntryPoint = "wros_guest_disconnect")>]
    extern int32 Disconnect()

    [<DllImport("wros_platform", EntryPoint = "wros_guest_read")>]
    extern double Read(uint32 fieldId, uint32 index, uint32 byteIndex)

    [<DllImport("wros_platform", EntryPoint = "wros_guest_size")>]
    extern int32 Size()

    [<DllImport("wros_platform", EntryPoint = "wros_guest_byte")>]
    extern int32 ByteAt(uint32 index)
