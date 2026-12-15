Option Strict On
Imports System
Imports System.Runtime.InteropServices

Public Class VbObservationRecord
    Friend Wire As Byte()
    Friend Positions(3) As Integer
    Public Soc As Double
    Public BatteryVoltage As Double
    Public BatteryCurrent As Double
    Public AlarmStatus1 As Byte
End Class

Public Module UwRosV2VbRobot
    Public Const ExtensionModule As String = "uwvm_ros_v2.platform_extension.agilex.v1"
    Public Const DefaultVersion As UInteger = 771UI
    Public Const DefaultProfileId As UInteger = 3566125322UI
    Public Const HasProfile As Boolean = True
    Public Const HasRt As Boolean = False
    Public Const BigEndianCdrFlag As ULong = 1UL << 32
    Public Const RmwBufferFlag As ULong = 1UL << 33
    Public Const ProfileCount As Integer = 14
    Public Const WireTypeCount As Integer = 20
    Public Const OfficialRecordCount As Integer = 20
    Public Const OfficialConstantCount As Integer = 14
    Public Const RouteCount As Integer = 89
    Public Const RouteSampleCount As Integer = 16
    Public Const FeedbackRouteCount As Integer = 66
    Public Const CommandRouteCount As Integer = 23
    Public Const RtOpCount As Integer = 0
    Public Const NativeMethodCount As Integer = 16
    Public Const PROFILE_BUNKER_ROS2_0_1_0 As UInteger = 4088204024UI
    Public Const PROFILE_BUNKER_ROS_0_3_3 As UInteger = 1158266563UI
    Public Const PROFILE_HUNTER_ROS2_0_0_0 As UInteger = 602953770UI
    Public Const PROFILE_HUNTER_ROS_0_0_0 As UInteger = 2556491372UI
    Public Const PROFILE_LIMO_ROS2_0_0_1 As UInteger = 1803409470UI
    Public Const PROFILE_LIMO_ROS_0_0_0 As UInteger = 2011160489UI
    Public Const PROFILE_RANGER_ROS2_0_0_1 As UInteger = 3843848140UI
    Public Const PROFILE_RANGER_ROS_0_1_0 As UInteger = 1994716960UI
    Public Const PROFILE_SCOUT_MINI_OMNI_ROS_0_3_3 As UInteger = 3115481864UI
    Public Const PROFILE_SCOUT_ROS2_0_1_0 As UInteger = 2966649747UI
    Public Const PROFILE_SCOUT_ROS_0_3_3 As UInteger = 3566125322UI
    Public Const PROFILE_TITAN_ROS_0_1_0 As UInteger = 371417601UI
    Public Const PROFILE_TRACER_ROS2_0_1_0 As UInteger = 3984242740UI
    Public Const PROFILE_TRACER_ROS_0_0_0 As UInteger = 1704217659UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 As UInteger = 330273489UI
    Public Const WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTBMSSTATUS As UInteger = 756478153UI
    Public Const WIRE_TYPE_STD_MSGS_MSG_HEADER As UInteger = 1051438685UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE As UInteger = 1403995258UI
    Public Const WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTSTATUS As UInteger = 1545351409UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT As UInteger = 1571244019UI
    Public Const WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE As UInteger = 1872740098UI
    Public Const WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTLIGHTSTATE As UInteger = 1904982770UI
    Public Const WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY As UInteger = 1939916691UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE As UInteger = 2430634955UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST As UInteger = 2728878210UI
    Public Const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME As UInteger = 2749373673UI
    Public Const WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTMOTORSTATE As UInteger = 3246500489UI
    Public Const WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTLIGHTCMD As UInteger = 3284720527UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION As UInteger = 3542516987UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE As UInteger = 3617021779UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM As UInteger = 3634546013UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED As UInteger = 3741478445UI
    Public Const WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTDRIVERSTATE As UInteger = 3772078606UI
    Public Const WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTRSSTATUS As UInteger = 4263365726UI
    Public Const CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_BREATH As Integer = 2
    Public Const CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CONST_OFF As Integer = 0
    Public Const CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CONST_ON As Integer = 1
    Public Const CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CUSTOM As Integer = 3
    Public Const CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_LIGHT_ID_FRONT As Integer = 0
    Public Const CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_LIGHT_ID_REAR As Integer = 1
    Public Const CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_FRONT_LEFT As Integer = 1
    Public Const CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_FRONT_RIGHT As Integer = 0
    Public Const CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_REAR_LEFT As Integer = 3
    Public Const CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_REAR_RIGHT As Integer = 2
    Public Const CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_BASE_STATE_NORMAL As Integer = 0
    Public Const CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_BASE_STATE_ESTOP As Integer = 1
    Public Const CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_CONTROL_MODE_RC As Integer = 0
    Public Const CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_CONTROL_MODE_CAN As Integer = 1

    Private Function OfficialRecordChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",builtin_interfaces/msg/Time,geometry_msgs/msg/Point,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistWithCovariance,geometry_msgs/msg/Vector3,nav_msgs/msg/Odometry,scout_msgs/msg/ScoutBmsStatus,scout_msgs/msg/ScoutDriverState,scout_msgs/msg/ScoutLightCmd,scout_msgs/msg/ScoutLightState,scout_msgs/msg/ScoutMotorState,scout_msgs/msg/ScoutRsStatus,scout_msgs/msg/ScoutStatus,std_msgs/msg/Header,tf2_msgs/msg/TFMessage,"
            Case Else: Return ""
        End Select
    End Function

    Private Function RouteChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",/bunker_rc_state,/bunker_status,/odom,/tf,/bms_status_msg,/bunker_status,/reset_odom_integrator,/ranger_light_control,/scout_light_control,/light_control,/scout_light_control,/cmd_vel,/cmd_vel,/cmd_vel,/cmd_vel,/cmd_vel,"
            Case Else: Return ""
        End Select
    End Function

    Private Function FeedbackRouteChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",/bunker_rc_state,/bunker_status,/odom,/tf,/bms_status_msg,"
            Case Else: Return ""
        End Select
    End Function

    Private Function CommandRouteChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",/reset_odom_integrator,/ranger_light_control,/scout_light_control,/light_control,/cmd_vel,"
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

    <DllImport("wros_platform", EntryPoint:="wros_plat_agilex_version")>
    Public Function RawVersion() As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_agilex_profile")>
    Public Function RawProfile() As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_agilex_wire_decode")>
    Public Function RawDecode(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_agilex_wire_encode")>
    Public Function RawEncode(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_agilex_feedback_submit")>
    Public Function RawFeedbackSubmit(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_agilex_feedback_take")>
    Public Function RawFeedbackTake(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_agilex_command_submit")>
    Public Function RawCommandSubmit(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_agilex_command_result")>
    Public Function RawCommandResult(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function

    Public Function SampleObservation() As VbObservationRecord
        Dim rec As New VbObservationRecord()
        rec.Soc = CDbl(73.5)
        rec.BatteryVoltage = CDbl(48.25)
        rec.BatteryCurrent = CDbl(-1.5)
        rec.AlarmStatus1 = CByte(2)
        Return rec
    End Function

    Public Function DecodeObservation(ByVal data As Byte()) As VbObservationRecord
        If data Is Nothing Then Return Nothing
        Dim rec As New VbObservationRecord()
        data = DirectCast(data.Clone(), Byte())
        rec.Wire = data
        Dim bits As ULong = 0UL
        Dim raw As Byte()
        If Not UwRosV2VbObs.ProjectAt(data, data.Length, 0, 0, 0, bits, rec.Positions(0)) Then Return Nothing
        raw = BitConverter.GetBytes(bits)
        rec.Soc = BitConverter.ToDouble(raw, 0)
        If Not UwRosV2VbObs.ProjectAt(data, data.Length, 0, 2, 0, bits, rec.Positions(1)) Then Return Nothing
        raw = BitConverter.GetBytes(bits)
        rec.BatteryVoltage = BitConverter.ToDouble(raw, 0)
        If Not UwRosV2VbObs.ProjectAt(data, data.Length, 0, 3, 0, bits, rec.Positions(2)) Then Return Nothing
        raw = BitConverter.GetBytes(bits)
        rec.BatteryCurrent = BitConverter.ToDouble(raw, 0)
        If Not UwRosV2VbObs.ProjectAt(data, data.Length, 0, 5, 0, bits, rec.Positions(3)) Then Return Nothing
        raw = BitConverter.GetBytes(bits)
        rec.AlarmStatus1 = raw(0)
        Return rec
    End Function

    Public Function EncodeObservation(ByVal rec As VbObservationRecord, ByVal dst As Byte()) As Integer
        If rec Is Nothing Then Return -1
        Dim baseFrame As Byte() = If(rec.Wire, UwRosV2VbObs.SampleFrame())
        If rec Is Nothing OrElse dst Is Nothing OrElse dst.Length < baseFrame.Length Then Return -1
        Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length)
        Dim fb As Byte()
        Dim at0 As Integer = If(rec.Wire Is Nothing, 0, rec.Positions(0))
        fb = BitConverter.GetBytes(rec.Soc)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(fb)
        Array.Copy(fb, 0, dst, at0, 8)
        Dim at1 As Integer = If(rec.Wire Is Nothing, 16, rec.Positions(1))
        fb = BitConverter.GetBytes(rec.BatteryVoltage)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(fb)
        Array.Copy(fb, 0, dst, at1, 8)
        Dim at2 As Integer = If(rec.Wire Is Nothing, 24, rec.Positions(2))
        fb = BitConverter.GetBytes(rec.BatteryCurrent)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(fb)
        Array.Copy(fb, 0, dst, at2, 8)
        Dim at3 As Integer = If(rec.Wire Is Nothing, 40, rec.Positions(3))
        dst(at3) = rec.AlarmStatus1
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
    Public Const DomainControlHz As Integer = 200
    Public Const AGILEX_CTRL_IDLE As Integer = 0
    Public Const AGILEX_CTRL_CAN As Integer = 1
    Public Const AGILEX_CTRL_RC As Integer = 2
    Public Const AGILEX_LIGHT_CONST_ON As Integer = 1
    Public Const AGILEX_LIGHT_BREATH As Integer = 2
    Public Const AGILEX_PARK_OFF As Integer = 0
    Public Const AGILEX_PARK_ON As Integer = 1
    Public Const AGILEX_GRIPPER_ENABLE As Integer = 1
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
    Public Const MujocoNq As Integer = 8
    Public Const MujocoNv As Integer = 8
    Public Const MujocoNu As Integer = 7
    Public Const MujocoDirectSteps As Integer = 128
    Private Function NativeMethodChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",ScoutBase::Connect,ScoutBase::EnableCommandedMode,ScoutBase::SetMotionCommand,ScoutBase::SetLightCommand,ScoutBase::GetRobotState,ScoutBase::GetActuatorState,ScoutBase::GetBmsStatus,ScoutBase::ResetErrorStatus,PiperInterface::EnableArm,PiperInterface::DisableArm,PiperInterface::JointCtrl,PiperInterface::EndPoseCtrl,PiperInterface::GripperCtrl,PiperInterface::EmergencyStop,PiperInterface::GetArmStatus,PiperInterface::GetJointFeedback,"
            Case Else: Return ""
        End Select
    End Function
    Private Function NativeGroupChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",scout_msgs,piper_msgs,ugv_sdk,"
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

Public Class AgilexChassisModeCmd
    Public Const Magic As Integer = 1464992513
    Public CtrlModeCode As Integer
    Public ParkBrakeFlag As Integer
    Public CanBusIdx As Integer
    Public BaseStateReq As Integer
    Public WatchdogMs As Integer
    Public Shared Function Sample() As AgilexChassisModeCmd
        Dim r As New AgilexChassisModeCmd()
        r.CtrlModeCode = 1
        r.ParkBrakeFlag = 0
        r.CanBusIdx = 0
        r.BaseStateReq = 1
        r.WatchdogMs = 100
        Return r
    End Function
    Public Function Validate() As Boolean
        If CtrlModeCode < 0 OrElse CtrlModeCode > 3 Then Return False
        If ParkBrakeFlag < 0 OrElse ParkBrakeFlag > 1 Then Return False
        If CanBusIdx < 0 OrElse CanBusIdx > 3 Then Return False
        If BaseStateReq < 0 OrElse BaseStateReq > 4 Then Return False
        If WatchdogMs < 20 OrElse WatchdogMs > 2000 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, CtrlModeCode)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, ParkBrakeFlag)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, CanBusIdx)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, BaseStateReq)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, WatchdogMs)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As AgilexChassisModeCmd
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New AgilexChassisModeCmd()
        r.CtrlModeCode = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.ParkBrakeFlag = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.CanBusIdx = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.BaseStateReq = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.WatchdogMs = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class AgilexTwistArmCmd
    Public Const Magic As Integer = 1464992514
    Public DriveModeCode As Integer
    Public ArmJointIdx As Integer
    Public LinearXMmS As Integer
    Public AngularZMradS As Integer
    Public JointPosMrad As Integer
    Public Shared Function Sample() As AgilexTwistArmCmd
        Dim r As New AgilexTwistArmCmd()
        r.DriveModeCode = 1
        r.ArmJointIdx = 0
        r.LinearXMmS = 600
        r.AngularZMradS = 300
        r.JointPosMrad = 420
        Return r
    End Function
    Public Function Validate() As Boolean
        If DriveModeCode < 0 OrElse DriveModeCode > 3 Then Return False
        If ArmJointIdx < 0 OrElse ArmJointIdx > 5 Then Return False
        If LinearXMmS < -3000 OrElse LinearXMmS > 3000 Then Return False
        If AngularZMradS < -2500 OrElse AngularZMradS > 2500 Then Return False
        If JointPosMrad < -3142 OrElse JointPosMrad > 3142 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, DriveModeCode)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, ArmJointIdx)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, LinearXMmS)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, AngularZMradS)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, JointPosMrad)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As AgilexTwistArmCmd
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New AgilexTwistArmCmd()
        r.DriveModeCode = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.ArmJointIdx = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.LinearXMmS = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.AngularZMradS = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.JointPosMrad = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class AgilexPiperGripperCmd
    Public Const Magic As Integer = 1464992515
    Public GripperEnableFlag As Integer
    Public StrokeUm As Integer
    Public EffortMn As Integer
    Public LightModeCode As Integer
    Public LightPct As Integer
    Public Shared Function Sample() As AgilexPiperGripperCmd
        Dim r As New AgilexPiperGripperCmd()
        r.GripperEnableFlag = 1
        r.StrokeUm = 35000
        r.EffortMn = 15000
        r.LightModeCode = 1
        r.LightPct = 80
        Return r
    End Function
    Public Function Validate() As Boolean
        If GripperEnableFlag < 0 OrElse GripperEnableFlag > 1 Then Return False
        If StrokeUm < 0 OrElse StrokeUm > 70000 Then Return False
        If EffortMn < 500 OrElse EffortMn > 50000 Then Return False
        If LightModeCode < 0 OrElse LightModeCode > 3 Then Return False
        If LightPct < 0 OrElse LightPct > 100 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, GripperEnableFlag)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, StrokeUm)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, EffortMn)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, LightModeCode)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, LightPct)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As AgilexPiperGripperCmd
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New AgilexPiperGripperCmd()
        r.GripperEnableFlag = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.StrokeUm = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.EffortMn = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.LightModeCode = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.LightPct = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class AgilexPlatformTelemetry
    Public Const Magic As Integer = 1464992516
    Public CtrlModeCode As Integer
    Public BmsVoltageMv As Integer
    Public BmsCurrentMa As Integer
    Public MeasVelMmS As Integer
    Public FaultCodeWord As Integer
    Public Shared Function Sample() As AgilexPlatformTelemetry
        Dim r As New AgilexPlatformTelemetry()
        r.CtrlModeCode = 1
        r.BmsVoltageMv = 26400
        r.BmsCurrentMa = 3200
        r.MeasVelMmS = 595
        r.FaultCodeWord = 0
        Return r
    End Function
    Public Function Validate() As Boolean
        If CtrlModeCode < 0 OrElse CtrlModeCode > 3 Then Return False
        If BmsVoltageMv < 20000 OrElse BmsVoltageMv > 30500 Then Return False
        If BmsCurrentMa < -50000 OrElse BmsCurrentMa > 50000 Then Return False
        If MeasVelMmS < -3000 OrElse MeasVelMmS > 3000 Then Return False
        If FaultCodeWord < 0 OrElse FaultCodeWord > 65535 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, CtrlModeCode)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, BmsVoltageMv)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, BmsCurrentMa)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, MeasVelMmS)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, FaultCodeWord)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As AgilexPlatformTelemetry
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New AgilexPlatformTelemetry()
        r.CtrlModeCode = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.BmsVoltageMv = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.BmsCurrentMa = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.MeasVelMmS = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.FaultCodeWord = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class AgilexChassisModeClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function EnableCanControlMode(ByVal cmd As AgilexChassisModeCmd, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI
        Dim wire(23) As Byte
        If cmd.Encode(wire) <> 24 Then Return 22UI
        Dim seq As ULong = NextSeq
        NextSeq += 1UL
        Return Client.SubmitCommandSeq(seq, wire, dst, written)
    End Function
End Class

Public Class AgilexMobilityArmClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function SendMotionTwistOrJoint(ByVal cmd As AgilexTwistArmCmd, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI
        Dim wire(23) As Byte
        If cmd.Encode(wire) <> 24 Then Return 22UI
        Dim seq As ULong = NextSeq
        NextSeq += 1UL
        Return Client.SubmitCommandSeq(seq, wire, dst, written)
    End Function
End Class

Public Class AgilexPiperGripperClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function SetGripperAndLights(ByVal cmd As AgilexPiperGripperCmd, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI
        Dim wire(23) As Byte
        If cmd.Encode(wire) <> 24 Then Return 22UI
        Dim seq As ULong = NextSeq
        NextSeq += 1UL
        Return Client.SubmitCommandSeq(seq, wire, dst, written)
    End Function
End Class

Public Class AgilexPlatformTelemetryClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function DecodeBmsAndMotion(ByVal cmd As AgilexPlatformTelemetry, ByVal dst As Byte(), ByRef written As Integer) As UInteger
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
