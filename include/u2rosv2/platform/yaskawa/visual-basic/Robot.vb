Option Strict On
Imports System
Imports System.Runtime.InteropServices

Public Class VbObservationRecord
    Friend Wire As Byte()
    Friend Positions(3) As Integer
    Public Number As UInteger
    Public SubCode As Integer
    Public DatetimeSec As Integer
    Public DatetimeNanosec As UInteger
End Class

Public Module UwRosV2VbRobot
    Public Const ExtensionModule As String = "uwvm_ros_v2.platform_extension.yaskawa.v1"
    Public Const DefaultVersion As UInteger = 512UI
    Public Const DefaultProfileId As UInteger = 2733954916UI
    Public Const HasProfile As Boolean = True
    Public Const HasRt As Boolean = False
    Public Const BigEndianCdrFlag As ULong = 1UL << 32
    Public Const RmwBufferFlag As ULong = 1UL << 33
    Public Const ProfileCount As Integer = 1
    Public Const WireTypeCount As Integer = 1
    Public Const OfficialRecordCount As Integer = 19
    Public Const OfficialConstantCount As Integer = 13
    Public Const RouteCount As Integer = 3
    Public Const RouteSampleCount As Integer = 3
    Public Const FeedbackRouteCount As Integer = 1
    Public Const CommandRouteCount As Integer = 2
    Public Const RtOpCount As Integer = 0
    Public Const NativeMethodCount As Integer = 16
    Public Const PROFILE_MOTOROS2_0_2_0 As UInteger = 2733954916UI
    Public Const WIRE_TYPE_MOTOROS2_INTERFACES_ERRORINFO As UInteger = 1UI
    Public Const CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_READY As Integer = 0
    Public Const CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_UNSPECIFIED As Integer = 1
    Public Const CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_ALARM As Integer = 2
    Public Const CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_HOLD As Integer = 4
    Public Const CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_SUCCESS As Integer = 0
    Public Const CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_BUSY As Integer = 1
    Public Const CONST_MOTOROS2_INTERFACES_MSG_ERRORINFO_ERR_NOT_IN_REMOTE As Integer = 1027
    Public Const CONST_MOTOROS2_INTERFACES_SRV_STARTTRAJMODE_RESULT_OK As Integer = 0
    Public Const CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_ESTOP As Integer = 8
    Public Const CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_SERVO_OFF As Integer = 16
    Public Const CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_INVALID_DATA As Integer = 2
    Public Const CONST_MOTOROS2_INTERFACES_MSG_ERRORINFO_ERR_INVALID_FRAME As Integer = 1028
    Public Const CONST_MOTOROS2_INTERFACES_SRV_STARTTRAJMODE_RESULT_NOT_READY As Integer = 1

    Private Function OfficialRecordChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",motoros2_interfaces/ErrorInfo,motoros2_interfaces/msg/ErrorInfo,motoros2_interfaces/msg/MotionReady,motoros2_interfaces/msg/QueueResultEnum,motoros2_interfaces/srv/StartTrajMode_Request,motoros2_interfaces/srv/StartTrajMode_Response,motoros2_interfaces/srv/StopTrajMode_Request,motoros2_interfaces/srv/StopTrajMode_Response,motoros2_interfaces/srv/ReadSingleIO_Request,motoros2_interfaces/srv/ReadSingleIO_Response,motoros2_interfaces/srv/WriteSingleIO_Request,motoros2_interfaces/srv/WriteSingleIO_Response,motoros2_interfaces/srv/ResetError_Request,motoros2_interfaces/srv/ResetError_Response,motoros2_interfaces/msg/LogItem,motoros2_interfaces/srv/StartPointQueueMode_Request,motoros2_interfaces/srv/StartPointQueueMode_Response,motoros2_interfaces/srv/SelectTool_Request,motoros2_interfaces/srv/SelectTool_Response,"
            Case Else: Return ""
        End Select
    End Function

    Private Function RouteChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",/yaskawa/read,/yaskawa/publish,/yaskawa/call,"
            Case Else: Return ""
        End Select
    End Function

    Private Function FeedbackRouteChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",/yaskawa/read,"
            Case Else: Return ""
        End Select
    End Function

    Private Function CommandRouteChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",/yaskawa/publish,/yaskawa/call,"
            Case Else: Return ""
        End Select
    End Function

    Public Function HasOfficialRecord(ByVal name As String) As Boolean
        If String.IsNullOrEmpty(name) OrElse name.IndexOf(","c) >= 0 Then Return False
        Dim needle As String = "," & name & ","
        For i As Integer = 0 To 0
            If OfficialRecordChunk(i).Contains(needle) Then Return True
        Next
        Return False
    End Function

    Public Function HasRoute(ByVal endpoint As String) As Boolean
        If String.IsNullOrEmpty(endpoint) OrElse endpoint.IndexOf(","c) >= 0 Then Return False
        Dim needle As String = "," & endpoint & ","
        For i As Integer = 0 To 0
            If RouteChunk(i).Contains(needle) Then Return True
        Next
        Return False
    End Function

    Public Function RouteRole(ByVal endpoint As String) As String
        If String.IsNullOrEmpty(endpoint) OrElse endpoint.IndexOf(","c) >= 0 Then Return Nothing
        Dim needle As String = "," & endpoint & ","
        For i As Integer = 0 To 0
            If FeedbackRouteChunk(i).Contains(needle) Then Return "feedback"
        Next
        For i As Integer = 0 To 0
            If CommandRouteChunk(i).Contains(needle) Then Return "command"
        Next
        Return Nothing
    End Function

    Public Function AgpPageCount(ByVal totalLen As ULong, ByVal pageCap As UInteger) As ULong
        If totalLen = 0UL OrElse pageCap = 0UI Then Return 0UL
        Dim c As ULong = CULng(pageCap)
        Return (totalLen - 1UL) \ c + 1UL
    End Function

    Public Function RtOpName(ByVal typeId As UInteger) As String
        Return ""
    End Function

    Public Function EncodeAgpPage(ByVal flags As UInteger, ByVal totalLen As ULong, ByVal pageOffset As UInteger, ByVal payload As Byte(), ByVal dst As Byte()) As Integer
        Dim plen As Integer = If(payload Is Nothing, 0, payload.Length)
        If CULng(pageOffset) + CULng(plen) > totalLen OrElse dst Is Nothing OrElse dst.Length < 24 + plen Then Return -1
        dst(0) = &H41 : dst(1) = &H47 : dst(2) = &H50 : dst(3) = &H01
        For i As Integer = 0 To 3 : dst(4 + i) = CByte((flags >> (i * 8)) And &HFFUI) : Next
        For i As Integer = 0 To 7 : dst(8 + i) = CByte((totalLen >> (i * 8)) And &HFFUL) : Next
        For i As Integer = 0 To 3 : dst(16 + i) = CByte((pageOffset >> (i * 8)) And &HFFUI) : Next
        Dim plU As UInteger = CUInt(plen)
        For i As Integer = 0 To 3 : dst(20 + i) = CByte((plU >> (i * 8)) And &HFFUI) : Next
        If plen > 0 Then Array.Copy(payload, 0, dst, 24, plen)
        Return 24 + plen
    End Function

    Public Function DecodeAgpPage(ByVal frame As Byte(), ByRef flagsOut As UInteger, ByRef totalLenOut As ULong, ByRef pageOffsetOut As UInteger, ByRef payloadOut As Byte()) As Boolean
        flagsOut = 0UI : totalLenOut = 0UL : pageOffsetOut = 0UI : payloadOut = Nothing
        If frame Is Nothing OrElse frame.Length < 24 OrElse frame(0) <> &H41 OrElse frame(1) <> &H47 OrElse frame(2) <> &H50 OrElse frame(3) <> &H01 Then Return False
        Dim fl As UInteger = 0UI, off As UInteger = 0UI, pl As UInteger = 0UI
        Dim tl As ULong = 0UL
        For i As Integer = 0 To 3 : fl = fl Or (CUInt(frame(4 + i)) << (i * 8)) : Next
        For i As Integer = 0 To 7 : tl = tl Or (CULng(frame(8 + i)) << (i * 8)) : Next
        For i As Integer = 0 To 3 : off = off Or (CUInt(frame(16 + i)) << (i * 8)) : Next
        For i As Integer = 0 To 3 : pl = pl Or (CUInt(frame(20 + i)) << (i * 8)) : Next
        If 24UL + CULng(pl) <> CULng(frame.Length) OrElse CULng(off) + CULng(pl) > tl Then Return False
        If frame.Length = 24 Then
            payloadOut = New Byte() {}
        Else
            ReDim payloadOut(frame.Length - 25)
            Array.Copy(frame, 24, payloadOut, 0, frame.Length - 24)
        End If
        flagsOut = fl : totalLenOut = tl : pageOffsetOut = off
        Return True
    End Function

    <DllImport("wros_platform", EntryPoint:="wros_plat_yaskawa_version")>
    Public Function RawVersion() As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_yaskawa_profile")>
    Public Function RawProfile() As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_yaskawa_wire_decode")>
    Public Function RawDecode(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_yaskawa_wire_encode")>
    Public Function RawEncode(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_yaskawa_feedback_submit")>
    Public Function RawFeedbackSubmit(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_yaskawa_feedback_take")>
    Public Function RawFeedbackTake(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_yaskawa_command_submit")>
    Public Function RawCommandSubmit(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_yaskawa_command_result")>
    Public Function RawCommandResult(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function

    Public Function SampleObservation() As VbObservationRecord
        Dim rec As New VbObservationRecord()
        rec.Number = 1027UI
        rec.SubCode = -2
        rec.DatetimeSec = -1
        rec.DatetimeNanosec = 1000UI
        Return rec
    End Function

    Public Function DecodeObservation(ByVal data As Byte()) As VbObservationRecord
        If data Is Nothing Then Return Nothing
        Dim rec As New VbObservationRecord()
        data = DirectCast(data.Clone(), Byte())
        rec.Wire = data
        Dim bits As ULong = 0UL
        Dim raw As Byte()
        If Not UwRosV2VbObs.ProjectAt(data, data.Length, 1, 0, 0, bits, rec.Positions(0)) Then Return Nothing
        raw = BitConverter.GetBytes(bits)
        rec.Number = BitConverter.ToUInt32(raw, 0)
        If Not UwRosV2VbObs.ProjectAt(data, data.Length, 1, 2, 0, bits, rec.Positions(1)) Then Return Nothing
        raw = BitConverter.GetBytes(bits)
        rec.SubCode = BitConverter.ToInt32(raw, 0)
        If Not UwRosV2VbObs.ProjectAt(data, data.Length, 1, 3, 0, bits, rec.Positions(2)) Then Return Nothing
        raw = BitConverter.GetBytes(bits)
        rec.DatetimeSec = BitConverter.ToInt32(raw, 0)
        If Not UwRosV2VbObs.ProjectAt(data, data.Length, 1, 4, 0, bits, rec.Positions(3)) Then Return Nothing
        raw = BitConverter.GetBytes(bits)
        rec.DatetimeNanosec = BitConverter.ToUInt32(raw, 0)
        Return rec
    End Function

    Public Function EncodeObservation(ByVal rec As VbObservationRecord, ByVal dst As Byte()) As Integer
        If rec Is Nothing Then Return -1
        Dim baseFrame As Byte() = If(rec.Wire, UwRosV2VbObs.SampleFrame())
        If rec Is Nothing OrElse dst Is Nothing OrElse dst.Length < baseFrame.Length Then Return -1
        Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length)
        Dim fb As Byte()
        Dim at0 As Integer = If(rec.Wire Is Nothing, 4, rec.Positions(0))
        fb = BitConverter.GetBytes(rec.Number)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(fb)
        Array.Copy(fb, 0, dst, at0, 4)
        If baseFrame(1) = 0 Then Array.Reverse(dst, at0, 4)
        Dim at1 As Integer = If(rec.Wire Is Nothing, 20, rec.Positions(1))
        fb = BitConverter.GetBytes(rec.SubCode)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(fb)
        Array.Copy(fb, 0, dst, at1, 4)
        If baseFrame(1) = 0 Then Array.Reverse(dst, at1, 4)
        Dim at2 As Integer = If(rec.Wire Is Nothing, 24, rec.Positions(2))
        fb = BitConverter.GetBytes(rec.DatetimeSec)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(fb)
        Array.Copy(fb, 0, dst, at2, 4)
        If baseFrame(1) = 0 Then Array.Reverse(dst, at2, 4)
        Dim at3 As Integer = If(rec.Wire Is Nothing, 28, rec.Positions(3))
        fb = BitConverter.GetBytes(rec.DatetimeNanosec)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(fb)
        Array.Copy(fb, 0, dst, at3, 4)
        If baseFrame(1) = 0 Then Array.Reverse(dst, at3, 4)
        Return baseFrame.Length
    End Function

    Public Function EncodeCommandEnvelope(ByVal seq As ULong, ByVal payload As Byte(), ByVal dst As Byte()) As Integer
        Dim plen As Integer = If(payload Is Nothing, 0, payload.Length)
        If dst Is Nothing OrElse dst.Length < 8 + plen Then Return -1
        Dim sb As Byte() = BitConverter.GetBytes(seq)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(sb)
        Array.Copy(sb, 0, dst, 0, 8)
        If plen > 0 Then Array.Copy(payload, 0, dst, 8, plen)
        Return 8 + plen
    End Function

    Public Function DecodeFeedbackEnvelope(ByVal frame As Byte(), ByRef seq As ULong, ByRef payload As Byte()) As Boolean
        seq = 0UL : payload = Nothing
        If frame Is Nothing OrElse frame.Length < 8 Then Return False
        Dim sb(7) As Byte
        Array.Copy(frame, 0, sb, 0, 8)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(sb)
        seq = BitConverter.ToUInt64(sb, 0)
        If frame.Length = 8 Then
            payload = New Byte() {}
        Else
            ReDim payload(frame.Length - 9)
            Array.Copy(frame, 8, payload, 0, frame.Length - 8)
        End If
        Return True
    End Function

    Public Function PtrToU64(ByVal p As IntPtr) As ULong
        Return BitConverter.ToUInt64(BitConverter.GetBytes(p.ToInt64()), 0)
    End Function
    Public Const DomainDof As Integer = 6
    Public Const DomainControlHz As Integer = 250
    Public Const MOTOROS2_READY_CODE As Integer = 0
    Public Const MOTOROS2_SERVOS_ON As Integer = 1
    Public Const MOTOROS2_TRAJ_ACTIVE As Integer = 1
    Public Const MOTOROS2_TRAJ_ABORT As Integer = 2
    Public Const MOTOROS2_ERR_NOT_READY As Integer = 1027
    Public Const MOTOROS2_IO_INPUT As Integer = 0
    Public Const MOTOROS2_IO_OUTPUT As Integer = 1
    Public Const MOTOROS2_GROUP_R1 As Integer = 0
    Public Function ReadI32Le(ByVal b As Byte(), ByVal off As Integer) As Integer
        Dim u As UInteger = CUInt(b(off)) Or (CUInt(b(off + 1)) << 8) Or (CUInt(b(off + 2)) << 16) Or (CUInt(b(off + 3)) << 24)
        Return BitConverter.ToInt32(BitConverter.GetBytes(u), 0)
    End Function
    Public Sub WriteI32Le(ByVal b As Byte(), ByVal off As Integer, ByVal v As Integer)
        Dim raw As Byte() = BitConverter.GetBytes(v)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(raw)
        Array.Copy(raw, 0, b, off, 4)
    End Sub
    Public Const MujocoSubmitBytes As Integer = 288
    Public Const MujocoResultBytes As Integer = 40
    Public Const MujocoStatusOutOfRange As ULong = 13UL
    Public Const MujocoNq As Integer = 7
    Public Const MujocoNv As Integer = 7
    Public Const MujocoNu As Integer = 0
    Public Const MujocoDirectSteps As Integer = 128
    Private Function NativeMethodChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",MotoRos2::Init,MotoRos2::StartTrajMode,MotoRos2::StopTrajMode,MotoRos2::ResetError,MotoRos2::StartPointQueueMode,MotoRos2::QueueTrajPoint,MotoRos2::ReadSingleIO,MotoRos2::WriteSingleIO,MotoRos2::ReadGroupIO,MotoRos2::WriteGroupIO,MotoRos2::ReadMRegister,MotoRos2::WriteMRegister,MotoRos2::GetMotionReady,MotoRos2::GetErrorInfo,MotoRos2::SelectTool,MotoRos2::StopPointQueueMode,"
            Case Else: Return ""
        End Select
    End Function
    Private Function NativeGroupChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",motoros2_interfaces,motoros2_client_interface,"
            Case Else: Return ""
        End Select
    End Function
    Public Function HasNativeMethod(ByVal name As String) As Boolean
        If String.IsNullOrEmpty(name) OrElse name.IndexOf(","c) >= 0 Then Return False
        Dim needle As String = "," & name & ","
        For i As Integer = 0 To 0
            If NativeMethodChunk(i).Contains(needle) Then Return True
        Next
        Return False
    End Function
    Public Function HasNativeGroup(ByVal name As String) As Boolean
        If String.IsNullOrEmpty(name) OrElse name.IndexOf(","c) >= 0 Then Return False
        Dim needle As String = "," & name & ","
        For i As Integer = 0 To 0
            If NativeGroupChunk(i).Contains(needle) Then Return True
        Next
        Return False
    End Function
    Private ReadOnly MujocoTemplate288 As Byte() = New Byte() {
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        8, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
        1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
        1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
        1, 0, 0, 0, 0, 0, 0, 0, 19, 0, 0, 0, 0, 0, 0, 0,
        115, 105, 109, 117, 108, 97, 116, 105, 111, 110, 46, 112, 111, 115, 105, 116,
        105, 111, 110, 32, 0, 0, 0, 0, 0, 0, 0, 36, 174, 149, 136, 66,
        81, 32, 232, 249, 128, 106, 124, 177, 103, 119, 153, 177, 76, 231, 217, 21,
        232, 47, 195, 59, 126, 246, 177, 105, 126, 188, 196, 25, 0, 0, 0, 0,
        0, 0, 0, 115, 105, 109, 117, 108, 97, 116, 105, 111, 110, 46, 114, 97,
        100, 105, 97, 110, 46, 108, 111, 103, 105, 99, 97, 108, 32, 0, 0, 0,
        0, 0, 0, 0, 221, 100, 142, 193, 224, 11, 176, 172, 99, 68, 14, 33,
        34, 201, 227, 220, 155, 233, 230, 53, 255, 59, 178, 247, 124, 138, 69, 58,
        32, 4, 170, 36, 16, 0, 0, 0, 0, 0, 0, 0, 115, 105, 109, 117,
        108, 97, 116, 105, 111, 110, 46, 106, 111, 105, 110, 116, 4, 0, 0, 0,
        0, 0, 0, 0, 108, 101, 54, 52, 8, 0, 0, 0, 0, 0, 0, 0,
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
    }
    Public Sub WriteU64Le(ByVal b As Byte(), ByVal off As Integer, ByVal v As ULong)
        For i As Integer = 0 To 7
            b(off + i) = CByte((v >> (i * 8)) And &HFFUL)
        Next
    End Sub
    Public Function ReadU64Le(ByVal b As Byte(), ByVal off As Integer) As ULong
        Dim r As ULong = 0UL
        For i As Integer = 0 To 7
            r = r Or (CULng(b(off + i)) << (i * 8))
        Next
        Return r
    End Function
    Public Function MujocoAdmitTargetMrad(ByVal angleMrad As Integer) As Boolean
        Return angleMrad >= -1000 AndAlso angleMrad <= 1000
    End Function
    Public Function MujocoComputePdMilli(ByVal targetMrad As Integer, ByVal qposMrad As Integer, ByVal qvelMradS As Integer) As Integer
        Dim diff As Long = CLng(targetMrad) - CLng(qposMrad)
        Dim num As Long = 2000L * diff - 100L * CLng(qvelMradS)
        Dim q As Long = num \ 1000L
        If q > 1000L Then Return 1000
        If q < -1000L Then Return -1000
        Return CInt(q)
    End Function
    Public Function MujocoEncodeDriverSubmit(ByVal seq As ULong, ByVal deadlineNs As ULong, ByVal angleMrad As Integer, ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 288 OrElse Not MujocoAdmitTargetMrad(angleMrad) Then Return -1
        Array.Copy(MujocoTemplate288, 0, outBuf, 0, 288)
        WriteU64Le(outBuf, 0, seq)
        WriteU64Le(outBuf, 8, deadlineNs)
        WriteU64Le(outBuf, 32, seq)
        Dim fb As Byte() = BitConverter.GetBytes(CDbl(angleMrad) / 1000.0)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(fb)
        Array.Copy(fb, 0, outBuf, 256, 8)
        WriteU64Le(outBuf, 280, deadlineNs)
        Return 288
    End Function
    Public Function MujocoDecodeDriverResult(ByVal frame As Byte(), ByRef remoteStatus As ULong, ByRef bodyLen As ULong, ByRef echoedSeq As ULong) As Boolean
        remoteStatus = 0UL : bodyLen = 0UL : echoedSeq = 0UL
        If frame Is Nothing OrElse frame.Length < 24 Then Return False
        remoteStatus = ReadU64Le(frame, 0)
        bodyLen = ReadU64Le(frame, 8)
        echoedSeq = ReadU64Le(frame, 16)
        Return True
    End Function
End Module

Public Class VbRobotClient
    Public ReadOnly MemoryIndex As UInteger
    Public ReadOnly Capability As ULong

    Public Sub New(Optional ByVal memoryIndex As UInteger = 0UI, Optional ByVal capability As ULong = 0UL)
        Me.MemoryIndex = memoryIndex
        Me.Capability = capability
    End Sub

    Public Function Version() As UInteger
        Return UwRosV2VbRobot.RawVersion()
    End Function

    Public Function Profile() As UInteger
        Return UwRosV2VbRobot.RawProfile()
    End Function

    Private Delegate Function NativeCall(ByVal a0 As ULong, ByVal m As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger

    Private Function InvokeIo(ByVal a0 As ULong, ByVal src As Byte(), ByVal dst As Byte(), ByRef written As Integer, ByVal fn As NativeCall) As UInteger
        written = 0
        If Me.MemoryIndex <> 0UI Then Return 22UI
        Dim sLen As Integer = If(src Is Nothing, 0, src.Length)
        Dim dLen As Integer = If(dst Is Nothing, 0, dst.Length)
        Dim sPtr As IntPtr = Marshal.AllocHGlobal(Math.Max(1, sLen))
        Dim dPtr As IntPtr = Marshal.AllocHGlobal(Math.Max(1, dLen))
        Dim wPtr As IntPtr = Marshal.AllocHGlobal(8)
        Try
            If sLen > 0 Then Marshal.Copy(src, 0, sPtr, sLen)
            Marshal.WriteInt64(wPtr, 0L)
            Dim st As UInteger = fn(a0, Me.MemoryIndex, UwRosV2VbRobot.PtrToU64(sPtr), CULng(sLen), UwRosV2VbRobot.PtrToU64(dPtr), CULng(dLen), UwRosV2VbRobot.PtrToU64(wPtr))
            Dim got As Integer = CInt(Marshal.ReadInt64(wPtr))
            written = got
            If got > 0 AndAlso dst IsNot Nothing Then Marshal.Copy(dPtr, dst, 0, Math.Min(got, dLen))
            Return st
        Finally
            Marshal.FreeHGlobal(wPtr)
            Marshal.FreeHGlobal(dPtr)
            Marshal.FreeHGlobal(sPtr)
        End Try
    End Function

    Public Function EncodeWire(ByVal typeId As UInteger, ByVal bigEndian As Boolean, ByVal src As Byte(), ByVal dst As Byte(), ByRef written As Integer) As UInteger
        Dim sel As ULong = CULng(typeId) Or If(bigEndian, UwRosV2VbRobot.BigEndianCdrFlag, 0UL)
        Return InvokeIo(sel, src, dst, written, AddressOf UwRosV2VbRobot.RawEncode)
    End Function

    Public Function DecodeWire(ByVal typeId As UInteger, ByVal rmwBuffer As Boolean, ByVal src As Byte(), ByVal dst As Byte(), ByRef written As Integer) As UInteger
        Dim sel As ULong = CULng(typeId) Or If(rmwBuffer, UwRosV2VbRobot.RmwBufferFlag, 0UL)
        Return InvokeIo(sel, src, dst, written, AddressOf UwRosV2VbRobot.RawDecode)
    End Function
    Public Function FeedbackSubmit(ByVal req As Byte(), ByVal dst As Byte(), ByRef written As Integer) As UInteger
        Return InvokeIo(Me.Capability, req, dst, written, AddressOf UwRosV2VbRobot.RawFeedbackSubmit)
    End Function
    Public Function FeedbackTake(ByVal req As Byte(), ByVal dst As Byte(), ByRef written As Integer) As UInteger
        Return InvokeIo(Me.Capability, req, dst, written, AddressOf UwRosV2VbRobot.RawFeedbackTake)
    End Function
    Public Function CommandSubmit(ByVal req As Byte(), ByVal dst As Byte(), ByRef written As Integer) As UInteger
        Return InvokeIo(Me.Capability, req, dst, written, AddressOf UwRosV2VbRobot.RawCommandSubmit)
    End Function
    Public Function CommandResult(ByVal req As Byte(), ByVal dst As Byte(), ByRef written As Integer) As UInteger
        Return InvokeIo(Me.Capability, req, dst, written, AddressOf UwRosV2VbRobot.RawCommandResult)
    End Function
    Public Function SubmitCommandSeq(ByVal seq As ULong, ByVal payload As Byte(), ByVal dst As Byte(), ByRef written As Integer) As UInteger
        Dim plen As Integer = If(payload Is Nothing, 0, payload.Length)
        Dim env(7 + plen) As Byte
        UwRosV2VbRobot.EncodeCommandEnvelope(seq, payload, env)
        Return CommandSubmit(env, dst, written)
    End Function
    Public Function SubmitFeedbackSeq(ByVal seq As ULong, ByVal payload As Byte(), ByVal dst As Byte(), ByRef written As Integer) As UInteger
        Dim plen As Integer = If(payload Is Nothing, 0, payload.Length)
        Dim env(7 + plen) As Byte
        UwRosV2VbRobot.EncodeCommandEnvelope(seq, payload, env)
        Return FeedbackSubmit(env, dst, written)
    End Function
    Public Function EncodeObservationWire(ByVal rec As VbObservationRecord, ByVal typeId As UInteger, ByVal bigEndian As Boolean, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If rec Is Nothing Then Return 22UI
        Dim raw(If(rec.Wire, UwRosV2VbObs.SampleFrame()).Length - 1) As Byte
        Dim n As Integer = UwRosV2VbRobot.EncodeObservation(rec, raw)
        If n <= 0 Then Return 22UI
        Return EncodeWire(typeId, bigEndian, raw, dst, written)
    End Function
End Class

Public Class MotoRos2TrajModeCmd
    Public Const Magic As Integer = 1465000961
    Public TrajModeOp As Integer
    Public ServoEnableBit As Integer
    Public MotionGroupIdx As Integer
    Public ClearAlarmBit As Integer
    Public WatchdogMs As Integer
    Public Shared Function Sample() As MotoRos2TrajModeCmd
        Dim r As New MotoRos2TrajModeCmd()
        r.TrajModeOp = 1
        r.ServoEnableBit = 1
        r.MotionGroupIdx = 0
        r.ClearAlarmBit = 1
        r.WatchdogMs = 100
        Return r
    End Function
    Public Function Validate() As Boolean
        If TrajModeOp < 0 OrElse TrajModeOp > 3 Then Return False
        If ServoEnableBit < 0 OrElse ServoEnableBit > 1 Then Return False
        If MotionGroupIdx < 0 OrElse MotionGroupIdx > 3 Then Return False
        If ClearAlarmBit < 0 OrElse ClearAlarmBit > 1 Then Return False
        If WatchdogMs < 10 OrElse WatchdogMs > 5000 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, TrajModeOp)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, ServoEnableBit)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, MotionGroupIdx)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, ClearAlarmBit)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, WatchdogMs)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As MotoRos2TrajModeCmd
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New MotoRos2TrajModeCmd()
        r.TrajModeOp = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.ServoEnableBit = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.MotionGroupIdx = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.ClearAlarmBit = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.WatchdogMs = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class MotoRos2JointTrajPtCmd
    Public Const Magic As Integer = 1465000962
    Public GroupIdx As Integer
    Public JointIdx As Integer
    Public PosMrad As Integer
    Public VelMradS As Integer
    Public TimeFromStartMs As Integer
    Public Shared Function Sample() As MotoRos2JointTrajPtCmd
        Dim r As New MotoRos2JointTrajPtCmd()
        r.GroupIdx = 0
        r.JointIdx = 2
        r.PosMrad = 523
        r.VelMradS = 800
        r.TimeFromStartMs = 40
        Return r
    End Function
    Public Function Validate() As Boolean
        If GroupIdx < 0 OrElse GroupIdx > 3 Then Return False
        If JointIdx < 0 OrElse JointIdx > 5 Then Return False
        If PosMrad < -3142 OrElse PosMrad > 3142 Then Return False
        If VelMradS < -4000 OrElse VelMradS > 4000 Then Return False
        If TimeFromStartMs < 4 OrElse TimeFromStartMs > 30000 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, GroupIdx)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, JointIdx)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, PosMrad)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, VelMradS)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, TimeFromStartMs)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As MotoRos2JointTrajPtCmd
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New MotoRos2JointTrajPtCmd()
        r.GroupIdx = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.JointIdx = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.PosMrad = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.VelMradS = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.TimeFromStartMs = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class MotoRos2SingleIoCmd
    Public Const Magic As Integer = 1465000963
    Public IoWriteBit As Integer
    Public IoAddress As Integer
    Public IoByteVal As Integer
    Public GroupIoWidth As Integer
    Public RegisterVal As Integer
    Public Shared Function Sample() As MotoRos2SingleIoCmd
        Dim r As New MotoRos2SingleIoCmd()
        r.IoWriteBit = 1
        r.IoAddress = 1001
        r.IoByteVal = 1
        r.GroupIoWidth = 8
        r.RegisterVal = 42
        Return r
    End Function
    Public Function Validate() As Boolean
        If IoWriteBit < 0 OrElse IoWriteBit > 1 Then Return False
        If IoAddress < 1 OrElse IoAddress > 4096 Then Return False
        If IoByteVal < 0 OrElse IoByteVal > 255 Then Return False
        If GroupIoWidth < 1 OrElse GroupIoWidth > 16 Then Return False
        If RegisterVal < 0 OrElse RegisterVal > 65535 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, IoWriteBit)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, IoAddress)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, IoByteVal)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, GroupIoWidth)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, RegisterVal)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As MotoRos2SingleIoCmd
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New MotoRos2SingleIoCmd()
        r.IoWriteBit = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.IoAddress = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.IoByteVal = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.GroupIoWidth = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.RegisterVal = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class MotoRos2ControllerTelemetry
    Public Const Magic As Integer = 1465000964
    Public MotionReadyBit As Integer
    Public ErrorCode As Integer
    Public ServosOnBit As Integer
    Public MeasQMrad As Integer
    Public TeachPendantMode As Integer
    Public Shared Function Sample() As MotoRos2ControllerTelemetry
        Dim r As New MotoRos2ControllerTelemetry()
        r.MotionReadyBit = 1
        r.ErrorCode = 1027
        r.ServosOnBit = 1
        r.MeasQMrad = 522
        r.TeachPendantMode = 2
        Return r
    End Function
    Public Function Validate() As Boolean
        If MotionReadyBit < 0 OrElse MotionReadyBit > 1 Then Return False
        If ErrorCode < 0 OrElse ErrorCode > 9999 Then Return False
        If ServosOnBit < 0 OrElse ServosOnBit > 1 Then Return False
        If MeasQMrad < -3142 OrElse MeasQMrad > 3142 Then Return False
        If TeachPendantMode < 0 OrElse TeachPendantMode > 2 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, MotionReadyBit)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, ErrorCode)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, ServosOnBit)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, MeasQMrad)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, TeachPendantMode)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As MotoRos2ControllerTelemetry
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New MotoRos2ControllerTelemetry()
        r.MotionReadyBit = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.ErrorCode = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.ServosOnBit = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.MeasQMrad = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.TeachPendantMode = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class MotoRos2ServoModeClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function StartTrajectoryMode(ByVal cmd As MotoRos2TrajModeCmd, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI
        Dim wire(23) As Byte
        If cmd.Encode(wire) <> 24 Then Return 22UI
        Dim seq As ULong = NextSeq
        NextSeq += 1UL
        Return Client.SubmitCommandSeq(seq, wire, dst, written)
    End Function
End Class

Public Class MotoRos2TrajQueueClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function SendJointTrajectoryPoint(ByVal cmd As MotoRos2JointTrajPtCmd, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI
        Dim wire(23) As Byte
        If cmd.Encode(wire) <> 24 Then Return 22UI
        Dim seq As ULong = NextSeq
        NextSeq += 1UL
        Return Client.SubmitCommandSeq(seq, wire, dst, written)
    End Function
End Class

Public Class MotoRos2IoRegisterClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function WriteSingleIoAddress(ByVal cmd As MotoRos2SingleIoCmd, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI
        Dim wire(23) As Byte
        If cmd.Encode(wire) <> 24 Then Return 22UI
        Dim seq As ULong = NextSeq
        NextSeq += 1UL
        Return Client.SubmitCommandSeq(seq, wire, dst, written)
    End Function
End Class

Public Class MotoRos2StatusTelemetryClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function DecodeErrorInfoAndStatus(ByVal cmd As MotoRos2ControllerTelemetry, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI
        Dim wire(23) As Byte
        If cmd.Encode(wire) <> 24 Then Return 22UI
        Dim seq As ULong = NextSeq
        NextSeq += 1UL
        Return Client.SubmitFeedbackSeq(seq, wire, dst, written)
    End Function
End Class

Public Class MujocoDriverResult
    Public RemoteStatus As ULong
    Public BodyLen As ULong
    Public EchoedSeq As ULong
End Class
