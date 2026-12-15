Option Strict On
Imports System
Imports System.Runtime.InteropServices

Public Class VbObservationRecord
    Friend Wire As Byte()
    Friend Positions(1) As Integer
    Public Sec As Integer
    Public Nanosec As UInteger
End Class

Public Module UwRosV2VbRobot
    Public Const ExtensionModule As String = "uwvm_ros_v2.platform_extension.ros2.v1"
    Public Const DefaultVersion As UInteger = 131072UI
    Public Const DefaultProfileId As UInteger = 1436092777UI
    Public Const HasProfile As Boolean = True
    Public Const HasRt As Boolean = False
    Public Const BigEndianCdrFlag As ULong = 1UL << 32
    Public Const RmwBufferFlag As ULong = 1UL << 33
    Public Const ProfileCount As Integer = 4
    Public Const WireTypeCount As Integer = 6
    Public Const OfficialRecordCount As Integer = 21
    Public Const OfficialConstantCount As Integer = 13
    Public Const RouteCount As Integer = 17
    Public Const RouteSampleCount As Integer = 12
    Public Const FeedbackRouteCount As Integer = 13
    Public Const CommandRouteCount As Integer = 4
    Public Const RtOpCount As Integer = 0
    Public Const NativeMethodCount As Integer = 16
    Public Const PROFILE_HUMBLE_2_0_0 As UInteger = 3154917560UI
    Public Const PROFILE_JAZZY_2_0_0 As UInteger = 1436092777UI
    Public Const PROFILE_KHI_ROS2_1_0_0 As UInteger = 2383469745UI
    Public Const PROFILE_MELFA_ROS2_1_0_0 As UInteger = 1090713434UI
    Public Const WIRE_TYPE_BUILTIN_INTERFACES_DURATION As UInteger = 1UI
    Public Const WIRE_TYPE_KHI_MSGS_MSG_ACTUALCURRENT As UInteger = 391925530UI
    Public Const WIRE_TYPE_KHI_MSGS_MSG_ERRORINFO As UInteger = 1673698667UI
    Public Const WIRE_TYPE_MELFA_MSGS_MSG_CONTROLMODE As UInteger = 3875915072UI
    Public Const WIRE_TYPE_MELFA_MSGS_MSG_CONTROLLERTYPE As UInteger = 3450438218UI
    Public Const WIRE_TYPE_MELFA_MSGS_MSG_GPIOSTATE As UInteger = 1865653082UI
    Public Const CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNCONFIGURED As Integer = 1
    Public Const CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_INACTIVE As Integer = 2
    Public Const CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_ACTIVE As Integer = 3
    Public Const CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_FINALIZED As Integer = 4
    Public Const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CONFIGURE As Integer = 1
    Public Const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVATE As Integer = 3
    Public Const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING As Integer = 2
    Public Const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED As Integer = 4
    Public Const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DEACTIVATE As Integer = 4
    Public Const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CLEANUP As Integer = 2
    Public Const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_UNCONFIGURED_SHUTDOWN As Integer = 5
    Public Const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN As Integer = 0
    Public Const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED As Integer = 6

    Private Function OfficialRecordChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",builtin_interfaces/Duration,khi_msgs/msg/ActualCurrent,khi_msgs/msg/ErrorInfo,melfa_msgs/msg/ControlMode,melfa_msgs/msg/ControllerType,melfa_msgs/msg/GpioState,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,rcl_interfaces/msg/Parameter,rcl_interfaces/msg/ParameterValue,rcl_interfaces/srv/SetParameters_Request,rcl_interfaces/srv/SetParameters_Response,lifecycle_msgs/msg/State,lifecycle_msgs/msg/Transition,lifecycle_msgs/srv/ChangeState_Request,lifecycle_msgs/srv/ChangeState_Response,action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,unique_identifier_msgs/msg/UUID,"
            Case Else: Return ""
        End Select
    End Function

    Private Function RouteChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",/ros2/read,/ros2/read,/ros2/publish,/ros2/publish,/ros2/call,/ros2/call,/khi_controller0/khi_publisher/actual_current,/khi_controller0/khi_publisher/error_info,/gpio_controller/controller_type,/gpio_controller/hand_io_state,/gpio_controller/io_control_mode,/gpio_controller/io_unit_state,"
            Case Else: Return ""
        End Select
    End Function

    Private Function FeedbackRouteChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",/ros2/read,/khi_controller0/khi_publisher/actual_current,/khi_controller0/khi_publisher/error_info,/gpio_controller/controller_type,/gpio_controller/hand_io_state,/gpio_controller/io_control_mode,/gpio_controller/io_unit_state,"
            Case Else: Return ""
        End Select
    End Function

    Private Function CommandRouteChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",/ros2/publish,/ros2/call,"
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

    <DllImport("wros_platform", EntryPoint:="wros_plat_ros2_version")>
    Public Function RawVersion() As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_ros2_profile")>
    Public Function RawProfile() As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_ros2_wire_decode")>
    Public Function RawDecode(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_ros2_wire_encode")>
    Public Function RawEncode(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_ros2_feedback_submit")>
    Public Function RawFeedbackSubmit(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_ros2_feedback_take")>
    Public Function RawFeedbackTake(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_ros2_command_submit")>
    Public Function RawCommandSubmit(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_ros2_command_result")>
    Public Function RawCommandResult(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function

    Public Function SampleObservation() As VbObservationRecord
        Dim rec As New VbObservationRecord()
        rec.Sec = -2
        rec.Nanosec = 300000000UI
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
        rec.Sec = BitConverter.ToInt32(raw, 0)
        If Not UwRosV2VbObs.ProjectAt(data, data.Length, 1, 1, 0, bits, rec.Positions(1)) Then Return Nothing
        raw = BitConverter.GetBytes(bits)
        rec.Nanosec = BitConverter.ToUInt32(raw, 0)
        Return rec
    End Function

    Public Function EncodeObservation(ByVal rec As VbObservationRecord, ByVal dst As Byte()) As Integer
        If rec Is Nothing Then Return -1
        Dim baseFrame As Byte() = If(rec.Wire, UwRosV2VbObs.SampleFrame())
        If rec Is Nothing OrElse dst Is Nothing OrElse dst.Length < baseFrame.Length Then Return -1
        Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length)
        Dim fb As Byte()
        Dim at0 As Integer = If(rec.Wire Is Nothing, 4, rec.Positions(0))
        fb = BitConverter.GetBytes(rec.Sec)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(fb)
        Array.Copy(fb, 0, dst, at0, 4)
        If baseFrame(1) = 0 Then Array.Reverse(dst, at0, 4)
        Dim at1 As Integer = If(rec.Wire Is Nothing, 8, rec.Positions(1))
        fb = BitConverter.GetBytes(rec.Nanosec)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(fb)
        Array.Copy(fb, 0, dst, at1, 4)
        If baseFrame(1) = 0 Then Array.Reverse(dst, at1, 4)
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
    Public Const DomainDof As Integer = 8
    Public Const DomainControlHz As Integer = 500
    Public Const ROS2_LC_UNCONFIGURED As Integer = 1
    Public Const ROS2_LC_INACTIVE As Integer = 2
    Public Const ROS2_LC_ACTIVE As Integer = 3
    Public Const ROS2_LC_FINALIZED As Integer = 4
    Public Const ROS2_QOS_SYSTEM_DEFAULT As Integer = 0
    Public Const ROS2_QOS_SENSOR_DATA As Integer = 1
    Public Const ROS2_QOS_RELIABLE As Integer = 1
    Public Const ROS2_ACTION_EXECUTING As Integer = 2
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
    Public Const MujocoNq As Integer = 13
    Public Const MujocoNv As Integer = 13
    Public Const MujocoNu As Integer = 8
    Public Const MujocoDirectSteps As Integer = 128
    Private Function NativeMethodChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",rclcpp::Node::create_publisher,rclcpp::Node::create_subscription,rclcpp::Node::create_client,rclcpp::Node::create_service,rclcpp::Node::create_wall_timer,rclcpp::Node::declare_parameter,LifecycleNode::on_configure,LifecycleNode::on_activate,LifecycleNode::trigger_transition,rclcpp_action::Client::async_send_goal,rclcpp_action::Client::async_cancel_goal,SingleThreadedExecutor::spin,rclcpp::init,rclcpp::shutdown,LifecycleNode::on_deactivate,LifecycleNode::on_cleanup,"
            Case Else: Return ""
        End Select
    End Function
    Private Function NativeGroupChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",rclcpp,rclcpp_lifecycle,rclcpp_action,builtin_interfaces,"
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

Public Class Ros2LifecycleTransitionCmd
    Public Const Magic As Integer = 1464999169
    Public TransitionId As Integer
    Public TargetStateId As Integer
    Public IntraProcessBit As Integer
    Public ExecutorThreads As Integer
    Public LivelinessMs As Integer
    Public Shared Function Sample() As Ros2LifecycleTransitionCmd
        Dim r As New Ros2LifecycleTransitionCmd()
        r.TransitionId = 3
        r.TargetStateId = 3
        r.IntraProcessBit = 1
        r.ExecutorThreads = 1
        r.LivelinessMs = 500
        Return r
    End Function
    Public Function Validate() As Boolean
        If TransitionId < 1 OrElse TransitionId > 7 Then Return False
        If TargetStateId < 1 OrElse TargetStateId > 4 Then Return False
        If IntraProcessBit < 0 OrElse IntraProcessBit > 1 Then Return False
        If ExecutorThreads < 1 OrElse ExecutorThreads > 16 Then Return False
        If LivelinessMs < 10 OrElse LivelinessMs > 10000 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, TransitionId)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, TargetStateId)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, IntraProcessBit)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, ExecutorThreads)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, LivelinessMs)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As Ros2LifecycleTransitionCmd
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New Ros2LifecycleTransitionCmd()
        r.TransitionId = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.TargetStateId = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.IntraProcessBit = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.ExecutorThreads = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.LivelinessMs = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class Ros2QosPublishCmd
    Public Const Magic As Integer = 1464999170
    Public ReliabilityCode As Integer
    Public DurabilityCode As Integer
    Public HistoryDepth As Integer
    Public DeadlineMs As Integer
    Public DurationSec As Integer
    Public Shared Function Sample() As Ros2QosPublishCmd
        Dim r As New Ros2QosPublishCmd()
        r.ReliabilityCode = 1
        r.DurabilityCode = 1
        r.HistoryDepth = 10
        r.DeadlineMs = 20
        r.DurationSec = 2
        Return r
    End Function
    Public Function Validate() As Boolean
        If ReliabilityCode < 0 OrElse ReliabilityCode > 2 Then Return False
        If DurabilityCode < 0 OrElse DurabilityCode > 2 Then Return False
        If HistoryDepth < 1 OrElse HistoryDepth > 1024 Then Return False
        If DeadlineMs < 1 OrElse DeadlineMs > 10000 Then Return False
        If DurationSec < 0 OrElse DurationSec > 86400 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, ReliabilityCode)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, DurabilityCode)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, HistoryDepth)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, DeadlineMs)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, DurationSec)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As Ros2QosPublishCmd
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New Ros2QosPublishCmd()
        r.ReliabilityCode = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.DurabilityCode = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.HistoryDepth = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.DeadlineMs = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.DurationSec = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class Ros2ActionGoalCmd
    Public Const Magic As Integer = 1464999171
    Public GoalOpCode As Integer
    Public UuidTagHi As Integer
    Public FeedbackRateHz As Integer
    Public TimeoutMs As Integer
    Public CancelAllBit As Integer
    Public Shared Function Sample() As Ros2ActionGoalCmd
        Dim r As New Ros2ActionGoalCmd()
        r.GoalOpCode = 1
        r.UuidTagHi = 2048
        r.FeedbackRateHz = 50
        r.TimeoutMs = 5000
        r.CancelAllBit = 0
        Return r
    End Function
    Public Function Validate() As Boolean
        If GoalOpCode < 1 OrElse GoalOpCode > 4 Then Return False
        If UuidTagHi < 1 OrElse UuidTagHi > 999999 Then Return False
        If FeedbackRateHz < 1 OrElse FeedbackRateHz > 500 Then Return False
        If TimeoutMs < 10 OrElse TimeoutMs > 60000 Then Return False
        If CancelAllBit < 0 OrElse CancelAllBit > 1 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, GoalOpCode)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, UuidTagHi)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, FeedbackRateHz)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, TimeoutMs)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, CancelAllBit)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As Ros2ActionGoalCmd
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New Ros2ActionGoalCmd()
        r.GoalOpCode = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.UuidTagHi = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.FeedbackRateHz = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.TimeoutMs = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.CancelAllBit = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class Ros2ExecutorTelemetry
    Public Const Magic As Integer = 1464999172
    Public LifecycleStateId As Integer
    Public DurSec As Integer
    Public DurSubsecUs As Integer
    Public QosDeadlineMissed As Integer
    Public ExecutorJitterUs As Integer
    Public Shared Function Sample() As Ros2ExecutorTelemetry
        Dim r As New Ros2ExecutorTelemetry()
        r.LifecycleStateId = 3
        r.DurSec = 4
        r.DurSubsecUs = 50000
        r.QosDeadlineMissed = 0
        r.ExecutorJitterUs = 42
        Return r
    End Function
    Public Function Validate() As Boolean
        If LifecycleStateId < 1 OrElse LifecycleStateId > 4 Then Return False
        If DurSec < -1000000 OrElse DurSec > 1000000 Then Return False
        If DurSubsecUs < 0 OrElse DurSubsecUs > 999999 Then Return False
        If QosDeadlineMissed < 0 OrElse QosDeadlineMissed > 10000 Then Return False
        If ExecutorJitterUs < 0 OrElse ExecutorJitterUs > 50000 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, LifecycleStateId)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, DurSec)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, DurSubsecUs)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, QosDeadlineMissed)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, ExecutorJitterUs)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As Ros2ExecutorTelemetry
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New Ros2ExecutorTelemetry()
        r.LifecycleStateId = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.DurSec = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.DurSubsecUs = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.QosDeadlineMissed = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.ExecutorJitterUs = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class Ros2LifecycleNodeClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function TriggerLifecycleTransition(ByVal cmd As Ros2LifecycleTransitionCmd, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI
        Dim wire(23) As Byte
        If cmd.Encode(wire) <> 24 Then Return 22UI
        Dim seq As ULong = NextSeq
        NextSeq += 1UL
        Return Client.SubmitCommandSeq(seq, wire, dst, written)
    End Function
End Class

Public Class Ros2QosPublisherClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function PublishWithQosProfile(ByVal cmd As Ros2QosPublishCmd, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI
        Dim wire(23) As Byte
        If cmd.Encode(wire) <> 24 Then Return 22UI
        Dim seq As ULong = NextSeq
        NextSeq += 1UL
        Return Client.SubmitCommandSeq(seq, wire, dst, written)
    End Function
End Class

Public Class Ros2ActionServiceClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function SendGoalOrCancelAction(ByVal cmd As Ros2ActionGoalCmd, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI
        Dim wire(23) As Byte
        If cmd.Encode(wire) <> 24 Then Return 22UI
        Dim seq As ULong = NextSeq
        NextSeq += 1UL
        Return Client.SubmitCommandSeq(seq, wire, dst, written)
    End Function
End Class

Public Class Ros2ExecutorTelemetryClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function ReadDurationAndQosMetrics(ByVal cmd As Ros2ExecutorTelemetry, ByVal dst As Byte(), ByRef written As Integer) As UInteger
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
