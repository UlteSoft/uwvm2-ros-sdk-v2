Imports System.Runtime.InteropServices

Namespace Wros.RobotState
    ' Status: 0 = success, 11 = retry exact same operation without blocking,
    ' any other value = error (caller may disconnect).
    ' ByteAt returns -1 if unavailable; Read returns NaN if unavailable.
    Public NotInheritable Class Guest
        Private Sub New()
        End Sub

        <DllImport("wros_platform", EntryPoint:="wros_guest_connect")>
        Public Shared Function Connect(ByVal profileId As UInteger, ByVal frameBytes As UInteger) As Integer
        End Function

        <DllImport("wros_platform", EntryPoint:="wros_guest_poll")>
        Public Shared Function Poll() As Integer
        End Function

        <DllImport("wros_platform", EntryPoint:="wros_guest_disconnect")>
        Public Shared Function Disconnect() As Integer
        End Function

        <DllImport("wros_platform", EntryPoint:="wros_guest_read")>
        Public Shared Function Read(ByVal fieldId As UInteger, ByVal index As UInteger, ByVal byteIndex As UInteger) As Double
        End Function

        <DllImport("wros_platform", EntryPoint:="wros_guest_size")>
        Public Shared Function Size() As Integer
        End Function

        <DllImport("wros_platform", EntryPoint:="wros_guest_byte")>
        Public Shared Function ByteAt(ByVal index As UInteger) As Integer
        End Function
    End Class
End Namespace
