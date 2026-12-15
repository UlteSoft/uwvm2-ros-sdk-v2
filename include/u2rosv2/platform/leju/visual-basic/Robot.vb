Option Strict On
Imports System
Imports System.Runtime.InteropServices

Public Class VbObservationRecord
    Friend Wire As Byte()
    Friend Positions(3) As Integer
    Public Voltage As UInteger
    Public Current As Integer
    Public Percentage As Byte
    Public Temperatures As Short
End Class

Public Module UwRosV2VbRobot
    Public Const ExtensionModule As String = "uwvm_ros_v2.platform_extension.leju.v1"
    Public Const DefaultVersion As UInteger = 65536UI
    Public Const DefaultProfileId As UInteger = 1738202912UI
    Public Const HasProfile As Boolean = True
    Public Const HasRt As Boolean = False
    Public Const BigEndianCdrFlag As ULong = 1UL << 32
    Public Const RmwBufferFlag As ULong = 1UL << 33
    Public Const ProfileCount As Integer = 2
    Public Const WireTypeCount As Integer = 1
    Public Const OfficialRecordCount As Integer = 17
    Public Const OfficialConstantCount As Integer = 13
    Public Const RouteCount As Integer = 6
    Public Const RouteSampleCount As Integer = 6
    Public Const FeedbackRouteCount As Integer = 2
    Public Const CommandRouteCount As Integer = 4
    Public Const RtOpCount As Integer = 0
    Public Const NativeMethodCount As Integer = 16
    Public Const PROFILE_KUAVO_ROS2_1_0_0 As UInteger = 3019308907UI
    Public Const PROFILE_KUAVO_1_0_0 As UInteger = 1738202912UI
    Public Const WIRE_TYPE_KUAVO_MSGS_BATTERYINFO As UInteger = 1UI
    Public Const CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_KEEP As Integer = 0
    Public Const CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_AUTO As Integer = 1
    Public Const CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_EXTERN As Integer = 2
    Public Const CONST_KUAVO_MSGS_MSG_BATTERYINFO_BATT_STATUS_DISCHARGING As Integer = 0
    Public Const CONST_KUAVO_MSGS_MSG_BATTERYINFO_BATT_STATUS_CHARGING As Integer = 1
    Public Const CONST_KUAVO_MSGS_MSG_ROBOTHANDPOSITION_HAND_LEFT As Integer = 0
    Public Const CONST_KUAVO_MSGS_MSG_ROBOTHANDPOSITION_HAND_RIGHT As Integer = 1
    Public Const CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_TROT As Integer = 2
    Public Const CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_STANCE As Integer = 0
    Public Const CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_WALK As Integer = 1
    Public Const CONST_KUAVO_MSGS_MSG_SENSORSDATA_KUAVO_CONTROL_HZ As Integer = 500
    Public Const CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_RL As Integer = 3
    Public Const CONST_KUAVO_MSGS_SRV_CHANGEARMCTRLMODE_RESULT_OK As Integer = 0

    Private Function OfficialRecordChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",kuavo_msgs/BatteryInfo,kuavo_msgs/msg/BatteryInfo,kuavo_msgs/msg/sensorsData,kuavo_msgs/msg/jointCmd,kuavo_msgs/msg/jointData,kuavo_msgs/msg/imuData,kuavo_msgs/msg/endEffectorData,kuavo_msgs/msg/robotHandPosition,kuavo_msgs/msg/robotHeadMotionData,kuavo_msgs/msg/gaitTimeName,kuavo_msgs/msg/footPose,kuavo_msgs/srv/changeArmCtrlMode_Request,kuavo_msgs/srv/changeArmCtrlMode_Response,kuavo_msgs/srv/changeTorsoCtrlMode_Request,kuavo_msgs/srv/changeTorsoCtrlMode_Response,kuavo_msgs/srv/fkSrv_Request,kuavo_msgs/srv/fkSrv_Response,"
            Case Else: Return ""
        End Select
    End Function

    Private Function RouteChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",/leju/read,/leju/read,/leju/publish,/leju/call,/leju/call,/leju/publish,"
            Case Else: Return ""
        End Select
    End Function

    Private Function FeedbackRouteChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",/leju/read,"
            Case Else: Return ""
        End Select
    End Function

    Private Function CommandRouteChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",/leju/publish,/leju/call,"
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

    <DllImport("wros_platform", EntryPoint:="wros_plat_leju_version")>
    Public Function RawVersion() As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_leju_profile")>
    Public Function RawProfile() As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_leju_wire_decode")>
    Public Function RawDecode(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_leju_wire_encode")>
    Public Function RawEncode(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_leju_feedback_submit")>
    Public Function RawFeedbackSubmit(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_leju_feedback_take")>
    Public Function RawFeedbackTake(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_leju_command_submit")>
    Public Function RawCommandSubmit(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_leju_command_result")>
    Public Function RawCommandResult(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function

    Public Function SampleObservation() As VbObservationRecord
        Dim rec As New VbObservationRecord()
        rec.Voltage = 48750UI
        rec.Current = -2100
        rec.Percentage = CByte(65)
        rec.Temperatures = CShort(-3)
        Return rec
    End Function

    Public Function DecodeObservation(ByVal data As Byte()) As VbObservationRecord
        If data Is Nothing Then Return Nothing
        Dim rec As New VbObservationRecord()
        data = DirectCast(data.Clone(), Byte())
        rec.Wire = data
        Dim bits As ULong = 0UL
        Dim raw As Byte()
        If Not UwRosV2VbObs.ProjectAt(data, data.Length, 0, 1, 0, bits, rec.Positions(0)) Then Return Nothing
        raw = BitConverter.GetBytes(bits)
        rec.Voltage = BitConverter.ToUInt32(raw, 0)
        If Not UwRosV2VbObs.ProjectAt(data, data.Length, 0, 2, 0, bits, rec.Positions(1)) Then Return Nothing
        raw = BitConverter.GetBytes(bits)
        rec.Current = BitConverter.ToInt32(raw, 0)
        If Not UwRosV2VbObs.ProjectAt(data, data.Length, 0, 5, 0, bits, rec.Positions(2)) Then Return Nothing
        raw = BitConverter.GetBytes(bits)
        rec.Percentage = raw(0)
        If Not UwRosV2VbObs.ProjectAt(data, data.Length, 0, 8, 1, bits, rec.Positions(3)) Then Return Nothing
        raw = BitConverter.GetBytes(bits)
        rec.Temperatures = BitConverter.ToInt16(raw, 0)
        Return rec
    End Function

    Public Function EncodeObservation(ByVal rec As VbObservationRecord, ByVal dst As Byte()) As Integer
        If rec Is Nothing Then Return -1
        Dim baseFrame As Byte() = If(rec.Wire, UwRosV2VbObs.SampleFrame())
        If rec Is Nothing OrElse dst Is Nothing OrElse dst.Length < baseFrame.Length Then Return -1
        Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length)
        Dim fb As Byte()
        Dim at0 As Integer = If(rec.Wire Is Nothing, 1, rec.Positions(0))
        fb = BitConverter.GetBytes(rec.Voltage)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(fb)
        Array.Copy(fb, 0, dst, at0, 4)
        Dim at1 As Integer = If(rec.Wire Is Nothing, 5, rec.Positions(1))
        fb = BitConverter.GetBytes(rec.Current)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(fb)
        Array.Copy(fb, 0, dst, at1, 4)
        Dim at2 As Integer = If(rec.Wire Is Nothing, 17, rec.Positions(2))
        dst(at2) = rec.Percentage
        Dim at3 As Integer = If(rec.Wire Is Nothing, 26, rec.Positions(3))
        fb = BitConverter.GetBytes(rec.Temperatures)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(fb)
        Array.Copy(fb, 0, dst, at3, 2)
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
    Public Const DomainDof As Integer = 28
    Public Const DomainControlHz As Integer = 500
    Public Const KUAVO_PHASE_PASSIVE As Integer = 0
    Public Const KUAVO_PHASE_STAND As Integer = 1
    Public Const KUAVO_PHASE_TROT_WALK As Integer = 2
    Public Const KUAVO_PHASE_ARM_TRAJ As Integer = 3
    Public Const KUAVO_ARM_MODE_AUTO As Integer = 2
    Public Const KUAVO_HAND_SIDE_LEFT As Integer = 0
    Public Const KUAVO_HAND_SIDE_RIGHT As Integer = 1
    Public Const KUAVO_BMS_NORMAL As Integer = 1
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
    Public Const MujocoNq As Integer = 15
    Public Const MujocoNv As Integer = 13
    Public Const MujocoNu As Integer = 3
    Public Const MujocoDirectSteps As Integer = 128
    Private Function NativeMethodChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",KuavoRobot::init,KuavoRobot::controlArm,KuavoRobot::controlHand,KuavoRobot::controlHead,KuavoRobot::walk,KuavoRobot::stance,KuavoRobot::trot,KuavoRobot::changeArmCtrlMode,KuavoRobot::changeTorsoCtrlMode,KuavoRobot::getRobotState,KuavoRobot::getBatteryInfo,KuavoRobot::getImuData,KuavoRobot::solveFK,KuavoRobot::solveIK,KuavoRobot::emergencyStop,KuavoRobot::resetFault,"
            Case Else: Return ""
        End Select
    End Function
    Private Function NativeGroupChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",kuavo_msgs,kuavo_sdk,"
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

Public Class KuavoPhaseModeCmd
    Public Const Magic As Integer = 1464996353
    Public GaitPhaseCode As Integer
    Public ArmCtrlMode As Integer
    Public ChassisEnableBit As Integer
    Public CalibZeroBit As Integer
    Public WatchdogMs As Integer
    Public Shared Function Sample() As KuavoPhaseModeCmd
        Dim r As New KuavoPhaseModeCmd()
        r.GaitPhaseCode = 2
        r.ArmCtrlMode = 2
        r.ChassisEnableBit = 1
        r.CalibZeroBit = 0
        r.WatchdogMs = 100
        Return r
    End Function
    Public Function Validate() As Boolean
        If GaitPhaseCode < 0 OrElse GaitPhaseCode > 6 Then Return False
        If ArmCtrlMode < 0 OrElse ArmCtrlMode > 3 Then Return False
        If ChassisEnableBit < 0 OrElse ChassisEnableBit > 1 Then Return False
        If CalibZeroBit < 0 OrElse CalibZeroBit > 1 Then Return False
        If WatchdogMs < 10 OrElse WatchdogMs > 5000 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, GaitPhaseCode)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, ArmCtrlMode)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, ChassisEnableBit)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, CalibZeroBit)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, WatchdogMs)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As KuavoPhaseModeCmd
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New KuavoPhaseModeCmd()
        r.GaitPhaseCode = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.ArmCtrlMode = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.ChassisEnableBit = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.CalibZeroBit = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.WatchdogMs = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class KuavoWholeBodyJointCmd
    Public Const Magic As Integer = 1464996354
    Public JointSlotIdx As Integer
    Public QDesMrad As Integer
    Public DqDesMradS As Integer
    Public CmdVxMmS As Integer
    Public CmdWzMradS As Integer
    Public Shared Function Sample() As KuavoWholeBodyJointCmd
        Dim r As New KuavoWholeBodyJointCmd()
        r.JointSlotIdx = 4
        r.QDesMrad = 320
        r.DqDesMradS = 600
        r.CmdVxMmS = 450
        r.CmdWzMradS = 0
        Return r
    End Function
    Public Function Validate() As Boolean
        If JointSlotIdx < 0 OrElse JointSlotIdx > 27 Then Return False
        If QDesMrad < -3142 OrElse QDesMrad > 3142 Then Return False
        If DqDesMradS < -8000 OrElse DqDesMradS > 8000 Then Return False
        If CmdVxMmS < -1200 OrElse CmdVxMmS > 1500 Then Return False
        If CmdWzMradS < -1200 OrElse CmdWzMradS > 1200 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, JointSlotIdx)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, QDesMrad)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, DqDesMradS)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, CmdVxMmS)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, CmdWzMradS)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As KuavoWholeBodyJointCmd
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New KuavoWholeBodyJointCmd()
        r.JointSlotIdx = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.QDesMrad = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.DqDesMradS = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.CmdVxMmS = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.CmdWzMradS = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class KuavoDexHandHeadCmd
    Public Const Magic As Integer = 1464996355
    Public HandSideCode As Integer
    Public FingerMask As Integer
    Public GraspPermille As Integer
    Public HeadYawMrad As Integer
    Public HeadPitchMrad As Integer
    Public Shared Function Sample() As KuavoDexHandHeadCmd
        Dim r As New KuavoDexHandHeadCmd()
        r.HandSideCode = 1
        r.FingerMask = 31
        r.GraspPermille = 700
        r.HeadYawMrad = 100
        r.HeadPitchMrad = -150
        Return r
    End Function
    Public Function Validate() As Boolean
        If HandSideCode < 0 OrElse HandSideCode > 1 Then Return False
        If FingerMask < 0 OrElse FingerMask > 63 Then Return False
        If GraspPermille < 0 OrElse GraspPermille > 1000 Then Return False
        If HeadYawMrad < -1200 OrElse HeadYawMrad > 1200 Then Return False
        If HeadPitchMrad < -600 OrElse HeadPitchMrad > 600 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, HandSideCode)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, FingerMask)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, GraspPermille)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, HeadYawMrad)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, HeadPitchMrad)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As KuavoDexHandHeadCmd
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New KuavoDexHandHeadCmd()
        r.HandSideCode = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.FingerMask = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.GraspPermille = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.HeadYawMrad = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.HeadPitchMrad = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class KuavoHumanoidTelemetry
    Public Const Magic As Integer = 1464996356
    Public GaitPhaseCode As Integer
    Public PackVoltageMv As Integer
    Public BattSocPct As Integer
    Public JointQMrad As Integer
    Public TempMaxMc As Integer
    Public Shared Function Sample() As KuavoHumanoidTelemetry
        Dim r As New KuavoHumanoidTelemetry()
        r.GaitPhaseCode = 2
        r.PackVoltageMv = 51200
        r.BattSocPct = 86
        r.JointQMrad = 318
        r.TempMaxMc = 38500
        Return r
    End Function
    Public Function Validate() As Boolean
        If GaitPhaseCode < 0 OrElse GaitPhaseCode > 6 Then Return False
        If PackVoltageMv < 38000 OrElse PackVoltageMv > 58800 Then Return False
        If BattSocPct < 0 OrElse BattSocPct > 100 Then Return False
        If JointQMrad < -3142 OrElse JointQMrad > 3142 Then Return False
        If TempMaxMc < -10000 OrElse TempMaxMc > 90000 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, GaitPhaseCode)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, PackVoltageMv)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, BattSocPct)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, JointQMrad)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, TempMaxMc)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As KuavoHumanoidTelemetry
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New KuavoHumanoidTelemetry()
        r.GaitPhaseCode = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.PackVoltageMv = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.BattSocPct = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.JointQMrad = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.TempMaxMc = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class KuavoPhaseLifecycleClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function ChangeGaitPhaseAndArmMode(ByVal cmd As KuavoPhaseModeCmd, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI
        Dim wire(23) As Byte
        If cmd.Encode(wire) <> 24 Then Return 22UI
        Dim seq As ULong = NextSeq
        NextSeq += 1UL
        Return Client.SubmitCommandSeq(seq, wire, dst, written)
    End Function
End Class

Public Class KuavoWholeBodyMotionClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function PublishWholeBodyCmd(ByVal cmd As KuavoWholeBodyJointCmd, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI
        Dim wire(23) As Byte
        If cmd.Encode(wire) <> 24 Then Return 22UI
        Dim seq As ULong = NextSeq
        NextSeq += 1UL
        Return Client.SubmitCommandSeq(seq, wire, dst, written)
    End Function
End Class

Public Class KuavoDexHandHeadClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function ControlDexHandAndHead(ByVal cmd As KuavoDexHandHeadCmd, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI
        Dim wire(23) As Byte
        If cmd.Encode(wire) <> 24 Then Return 22UI
        Dim seq As ULong = NextSeq
        NextSeq += 1UL
        Return Client.SubmitCommandSeq(seq, wire, dst, written)
    End Function
End Class

Public Class KuavoHumanoidTelemetryClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function ReadBatteryAndSensors(ByVal cmd As KuavoHumanoidTelemetry, ByVal dst As Byte(), ByRef written As Integer) As UInteger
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
