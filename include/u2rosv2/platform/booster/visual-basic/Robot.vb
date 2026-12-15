Option Strict On
Imports System
Imports System.Runtime.InteropServices

Public Class VbObservationRecord
    Friend Wire As Byte()
    Friend Positions(2) As Integer
    Public Rpy As Single
    Public Gyro As Single
    Public Acc As Single
End Class

Public Module UwRosV2VbRobot
    Public Const ExtensionModule As String = "uwvm_ros_v2.platform_extension.booster.v1"
    Public Const DefaultVersion As UInteger = 0UI
    Public Const DefaultProfileId As UInteger = 1381128135UI
    Public Const HasProfile As Boolean = True
    Public Const HasRt As Boolean = False
    Public Const BigEndianCdrFlag As ULong = 1UL << 32
    Public Const RmwBufferFlag As ULong = 1UL << 33
    Public Const ProfileCount As Integer = 3
    Public Const WireTypeCount As Integer = 44
    Public Const OfficialRecordCount As Integer = 44
    Public Const OfficialConstantCount As Integer = 22
    Public Const RouteCount As Integer = 256
    Public Const RouteSampleCount As Integer = 16
    Public Const FeedbackRouteCount As Integer = 77
    Public Const CommandRouteCount As Integer = 179
    Public Const RtOpCount As Integer = 0
    Public Const NativeMethodCount As Integer = 16
    Public Const PROFILE_DDS_0_1_0 As UInteger = 2156572553UI
    Public Const PROFILE_ROBOCUP_0_0_0 As UInteger = 3719475107UI
    Public Const PROFILE_ROS2_0_0_0 As UInteger = 1381128135UI
    Public Const WIRE_TYPE_BOOSTER_INTERFACE_MSG_ODOMETER As UInteger = 133884411UI
    Public Const WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE As UInteger = 232456162UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 As UInteger = 330273489UI
    Public Const WIRE_TYPE_BOOSTER_INTERFACE_MSG_ROBOTSTATESMSG As UInteger = 921379441UI
    Public Const WIRE_TYPE_STD_MSGS_MSG_HEADER As UInteger = 1051438685UI
    Public Const WIRE_TYPE_BOOSTER_INTERFACE_SRV_AGENTSERVICE_RESPONSE As UInteger = 1212298560UI
    Public Const WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO As UInteger = 1264000006UI
    Public Const WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDCOMMAND As UInteger = 1328383740UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE As UInteger = 1403995258UI
    Public Const WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2 As UInteger = 1505041768UI
    Public Const WIRE_TYPE_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG As UInteger = 1539807115UI
    Public Const WIRE_TYPE_BOOSTER_INTERFACE_MSG_MOTORSTATE As UInteger = 1566055396UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT As UInteger = 1571244019UI
    Public Const WIRE_TYPE_BOOSTER_INTERFACE_MSG_LOWCMD As UInteger = 1574650312UI
    Public Const WIRE_TYPE_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE As UInteger = 1590628540UI
    Public Const WIRE_TYPE_SENSOR_MSGS_MSG_IMU As UInteger = 1719955074UI
    Public Const WIRE_TYPE_BOOSTER_INTERFACE_MSG_MOTORCMD As UInteger = 1741710169UI
    Public Const WIRE_TYPE_BOOSTER_INTERFACE_MSG_BOOSTERAPIRESPMSG As UInteger = 1759816953UI
    Public Const WIRE_TYPE_BOOSTER_INTERFACE_MSG_ROBOTREPLAYTRAJID As UInteger = 1794595277UI
    Public Const WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE As UInteger = 1872740098UI
    Public Const WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDACTIONSTATUS As UInteger = 1896550415UI
    Public Const WIRE_TYPE_BOOSTER_INTERFACE_MSG_REMOTECONTROLLERSTATE As UInteger = 1912194301UI
    Public Const WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY As UInteger = 1939916691UI
    Public Const WIRE_TYPE_BOOSTER_INTERFACE_MSG_PRONEBODYCONTROLSTATUS As UInteger = 2035415419UI
    Public Const WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST As UInteger = 2356305858UI
    Public Const WIRE_TYPE_BOOSTER_INTERFACE_SRV_AGENTSERVICE_REQUEST As UInteger = 2423911084UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE As UInteger = 2430634955UI
    Public Const WIRE_TYPE_BOOSTER_INTERFACE_MSG_BOOSTERAPIREQMSG As UInteger = 2625770875UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST As UInteger = 2728878210UI
    Public Const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME As UInteger = 2749373673UI
    Public Const WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE As UInteger = 2818941008UI
    Public Const WIRE_TYPE_BOOSTER_INTERFACE_SRV_RPCSERVICE_REQUEST As UInteger = 2949663358UI
    Public Const WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDDDSMSG As UInteger = 3202059037UI
    Public Const WIRE_TYPE_BOOSTER_INTERFACE_MSG_IMUSTATE As UInteger = 3345205692UI
    Public Const WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDPARAM As UInteger = 3398891788UI
    Public Const WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD As UInteger = 3512663715UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION As UInteger = 3542516987UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE As UInteger = 3617021779UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM As UInteger = 3634546013UI
    Public Const WIRE_TYPE_BOOSTER_INTERFACE_MSG_LOWSTATE As UInteger = 3714408117UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED As UInteger = 3741478445UI
    Public Const WIRE_TYPE_BOOSTER_INTERFACE_MSG_SUBTITLE As UInteger = 3785134926UI
    Public Const WIRE_TYPE_BOOSTER_INTERFACE_SRV_RPCSERVICE_RESPONSE As UInteger = 3951959874UI
    Public Const WIRE_TYPE_BOOSTER_INTERFACE_MSG_RAWBYTESMSG As UInteger = 4207518768UI
    Public Const CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_DOUBLE_CLICK As Integer = 1
    Public Const CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_END As Integer = 1
    Public Const CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_HOLD As Integer = 0
    Public Const CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_START As Integer = 1
    Public Const CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_PRESS_DOWN As Integer = 0
    Public Const CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_PRESS_UP As Integer = 1
    Public Const CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_SINGLE_CLICK As Integer = 0
    Public Const CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_TRIPLE_CLICK As Integer = 0
    Public Const CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_HAS_FALLEN As Integer = 2
    Public Const CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_FALLING As Integer = 1
    Public Const CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_GETTING_UP As Integer = 3
    Public Const CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_READY As Integer = 0
    Public Const CONST_BOOSTER_INTERFACE_MSG_LOWCMD_CMD_TYPE_PARALLEL As Integer = 0
    Public Const CONST_BOOSTER_INTERFACE_MSG_LOWCMD_CMD_TYPE_SERIAL As Integer = 1
    Public Const CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32 As Integer = 7
    Public Const CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64 As Integer = 8
    Public Const CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16 As Integer = 3
    Public Const CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32 As Integer = 5
    Public Const CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8 As Integer = 1
    Public Const CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16 As Integer = 4
    Public Const CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32 As Integer = 6
    Public Const CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8 As Integer = 2

    Private Function OfficialRecordChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",booster_interface/msg/BoosterApiReqMsg,booster_interface/msg/BoosterApiRespMsg,booster_interface/msg/ButtonEventMsg,booster_interface/msg/FallDownState,booster_interface/msg/HandActionStatus,booster_interface/msg/HandCommand,booster_interface/msg/HandDdsMsg,booster_interface/msg/HandParam,booster_interface/msg/ImuState,booster_interface/msg/LowCmd,booster_interface/msg/LowState,booster_interface/msg/MotorCmd,booster_interface/msg/MotorState,booster_interface/msg/Odometer,booster_interface/msg/ProneBodyControlStatus,booster_interface/msg/RawBytesMsg,booster_interface/msg/RemoteControllerState,booster_interface/msg/RobotReplayTrajID,booster_interface/msg/RobotStatesMsg,booster_interface/msg/Subtitle,booster_interface/srv/AgentService_Request,booster_interface/srv/AgentService_Response,booster_interface/srv/RpcService_Request,booster_interface/srv/RpcService_Response,builtin_interfaces/msg/Time,geometry_msgs/msg/Point,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistWithCovariance,geometry_msgs/msg/Vector3,nav_msgs/msg/Odometry,sensor_msgs/msg/CameraInfo,sensor_msgs/msg/Image,sensor_msgs/msg/Imu,sensor_msgs/msg/JointState,sensor_msgs/msg/PointCloud2,sensor_msgs/msg/PointField,sensor_msgs/msg/RegionOfInterest,std_msgs/msg/Header,tf2_msgs/msg/TFMessage,"
            Case Else: Return ""
        End Select
    End Function

    Private Function RouteChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",/ai_subtitle,/battery_state,/booster/audio/bluetooth_events,/booster/audio/errors,/booster/audio/events,/booster/audio/progress,/CameraApiTopic,/HandEyeCalibApiTopic,/HandEyeCalibApiTopic,/HandEyeCalibApiTopic,/LightControlApiTopic,/HandEyeCalibApiTopic,/HandEyeCalibApiTopic,/booster_rpc_service,/booster_rpc_service,/booster_rpc_service,"
            Case Else: Return ""
        End Select
    End Function

    Private Function FeedbackRouteChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",/ai_subtitle,/battery_state,/booster/audio/bluetooth_events,/booster/audio/errors,/booster/audio/events,/booster/audio/progress,"
            Case Else: Return ""
        End Select
    End Function

    Private Function CommandRouteChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",/CameraApiTopic,/HandEyeCalibApiTopic,/LightControlApiTopic,/booster_rpc_service,"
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

    <DllImport("wros_platform", EntryPoint:="wros_plat_booster_version")>
    Public Function RawVersion() As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_booster_profile")>
    Public Function RawProfile() As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_booster_wire_decode")>
    Public Function RawDecode(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_booster_wire_encode")>
    Public Function RawEncode(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_booster_feedback_submit")>
    Public Function RawFeedbackSubmit(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_booster_feedback_take")>
    Public Function RawFeedbackTake(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_booster_command_submit")>
    Public Function RawCommandSubmit(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_booster_command_result")>
    Public Function RawCommandResult(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function

    Public Function SampleObservation() As VbObservationRecord
        Dim rec As New VbObservationRecord()
        rec.Rpy = CSng(0.25)
        rec.Gyro = CSng(-1.5)
        rec.Acc = CSng(9.75)
        Return rec
    End Function

    Public Function DecodeObservation(ByVal data As Byte()) As VbObservationRecord
        If data Is Nothing Then Return Nothing
        Dim rec As New VbObservationRecord()
        data = DirectCast(data.Clone(), Byte())
        rec.Wire = data
        Dim bits As ULong = 0UL
        Dim raw As Byte()
        If Not UwRosV2VbObs.ProjectAt(data, data.Length, 1, 0, 1, bits, rec.Positions(0)) Then Return Nothing
        raw = BitConverter.GetBytes(bits)
        rec.Rpy = BitConverter.ToSingle(raw, 0)
        If Not UwRosV2VbObs.ProjectAt(data, data.Length, 1, 1, 1, bits, rec.Positions(1)) Then Return Nothing
        raw = BitConverter.GetBytes(bits)
        rec.Gyro = BitConverter.ToSingle(raw, 0)
        If Not UwRosV2VbObs.ProjectAt(data, data.Length, 1, 2, 1, bits, rec.Positions(2)) Then Return Nothing
        raw = BitConverter.GetBytes(bits)
        rec.Acc = BitConverter.ToSingle(raw, 0)
        Return rec
    End Function

    Public Function EncodeObservation(ByVal rec As VbObservationRecord, ByVal dst As Byte()) As Integer
        If rec Is Nothing Then Return -1
        Dim baseFrame As Byte() = If(rec.Wire, UwRosV2VbObs.SampleFrame())
        If rec Is Nothing OrElse dst Is Nothing OrElse dst.Length < baseFrame.Length Then Return -1
        Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length)
        Dim fb As Byte()
        Dim at0 As Integer = If(rec.Wire Is Nothing, 8, rec.Positions(0))
        fb = BitConverter.GetBytes(rec.Rpy)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(fb)
        Array.Copy(fb, 0, dst, at0, 4)
        If baseFrame(1) = 0 Then Array.Reverse(dst, at0, 4)
        Dim at1 As Integer = If(rec.Wire Is Nothing, 20, rec.Positions(1))
        fb = BitConverter.GetBytes(rec.Gyro)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(fb)
        Array.Copy(fb, 0, dst, at1, 4)
        If baseFrame(1) = 0 Then Array.Reverse(dst, at1, 4)
        Dim at2 As Integer = If(rec.Wire Is Nothing, 32, rec.Positions(2))
        fb = BitConverter.GetBytes(rec.Acc)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(fb)
        Array.Copy(fb, 0, dst, at2, 4)
        If baseFrame(1) = 0 Then Array.Reverse(dst, at2, 4)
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
    Public Const DomainDof As Integer = 23
    Public Const DomainControlHz As Integer = 500
    Public Const BOOSTER_MODE_DAMPING As Integer = 0
    Public Const BOOSTER_MODE_PREPARE As Integer = 1
    Public Const BOOSTER_MODE_WALKING As Integer = 2
    Public Const BOOSTER_MODE_CUSTOM As Integer = 3
    Public Const BOOSTER_HAND_LEFT As Integer = 0
    Public Const BOOSTER_HAND_RIGHT As Integer = 1
    Public Const BOOSTER_LED_READY As Integer = 2
    Public Const BOOSTER_SUBTITLE_EN As Integer = 1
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
    Public Const MujocoNq As Integer = 30
    Public Const MujocoNv As Integer = 29
    Public Const MujocoNu As Integer = 23
    Public Const MujocoDirectSteps As Integer = 128
    Private Function NativeMethodChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",B1LocoClient::Init,B1LocoClient::ChangeMode,B1LocoClient::Move,B1LocoClient::RotateHead,B1LocoClient::GetMode,B1LocoClient::ControlDexterousHand,B1LocoClient::WaveHand,B1LocoClient::Handshake,B1LocoClient::SwitchHandEndEffectorControlMode,B1LocoClient::SendApiRequest,B1LowClient::Init,B1LowClient::PublishLowCmd,B1LowClient::SubscribeLowState,B1LowClient::SubscribeImu,B1LowClient::SubscribeOdometer,B1AudioClient::SubscribeSubtitle,"
            Case Else: Return ""
        End Select
    End Function
    Private Function NativeGroupChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",booster_interface,booster_robotics_sdk,"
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

Public Class BoosterLocoModeCmd
    Public Const Magic As Integer = 1464992769
    Public LocoModeCode As Integer
    Public PrepareHeightMm As Integer
    Public GaitEnableBit As Integer
    Public RecoverTriggerBit As Integer
    Public ApiTokenId As Integer
    Public Shared Function Sample() As BoosterLocoModeCmd
        Dim r As New BoosterLocoModeCmd()
        r.LocoModeCode = 2
        r.PrepareHeightMm = 680
        r.GaitEnableBit = 1
        r.RecoverTriggerBit = 0
        r.ApiTokenId = 2001
        Return r
    End Function
    Public Function Validate() As Boolean
        If LocoModeCode < 0 OrElse LocoModeCode > 5 Then Return False
        If PrepareHeightMm < 200 OrElse PrepareHeightMm > 900 Then Return False
        If GaitEnableBit < 0 OrElse GaitEnableBit > 1 Then Return False
        If RecoverTriggerBit < 0 OrElse RecoverTriggerBit > 1 Then Return False
        If ApiTokenId < 1000 OrElse ApiTokenId > 9999 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, LocoModeCode)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, PrepareHeightMm)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, GaitEnableBit)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, RecoverTriggerBit)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, ApiTokenId)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As BoosterLocoModeCmd
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New BoosterLocoModeCmd()
        r.LocoModeCode = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.PrepareHeightMm = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.GaitEnableBit = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.RecoverTriggerBit = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.ApiTokenId = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class BoosterLowMotorCmd
    Public Const Magic As Integer = 1464992770
    Public MotorSlotIdx As Integer
    Public PosQMrad As Integer
    Public VelDqMradS As Integer
    Public KpGainMilli As Integer
    Public KdGainMilli As Integer
    Public Shared Function Sample() As BoosterLowMotorCmd
        Dim r As New BoosterLowMotorCmd()
        r.MotorSlotIdx = 4
        r.PosQMrad = 350
        r.VelDqMradS = 900
        r.KpGainMilli = 45000
        r.KdGainMilli = 2500
        Return r
    End Function
    Public Function Validate() As Boolean
        If MotorSlotIdx < 0 OrElse MotorSlotIdx > 22 Then Return False
        If PosQMrad < -3142 OrElse PosQMrad > 3142 Then Return False
        If VelDqMradS < -8000 OrElse VelDqMradS > 8000 Then Return False
        If KpGainMilli < 0 OrElse KpGainMilli > 500000 Then Return False
        If KdGainMilli < 0 OrElse KdGainMilli > 50000 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, MotorSlotIdx)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, PosQMrad)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, VelDqMradS)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, KpGainMilli)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, KdGainMilli)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As BoosterLowMotorCmd
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New BoosterLowMotorCmd()
        r.MotorSlotIdx = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.PosQMrad = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.VelDqMradS = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.KpGainMilli = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.KdGainMilli = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class BoosterHeadHandAuxCmd
    Public Const Magic As Integer = 1464992771
    Public HandSideCode As Integer
    Public HeadPitchMrad As Integer
    Public HeadYawMrad As Integer
    Public HandClosePermille As Integer
    Public LedPatternCode As Integer
    Public Shared Function Sample() As BoosterHeadHandAuxCmd
        Dim r As New BoosterHeadHandAuxCmd()
        r.HandSideCode = 0
        r.HeadPitchMrad = 150
        r.HeadYawMrad = -100
        r.HandClosePermille = 500
        r.LedPatternCode = 2
        Return r
    End Function
    Public Function Validate() As Boolean
        If HandSideCode < 0 OrElse HandSideCode > 1 Then Return False
        If HeadPitchMrad < -600 OrElse HeadPitchMrad > 600 Then Return False
        If HeadYawMrad < -1200 OrElse HeadYawMrad > 1200 Then Return False
        If HandClosePermille < 0 OrElse HandClosePermille > 1000 Then Return False
        If LedPatternCode < 0 OrElse LedPatternCode > 7 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, HandSideCode)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, HeadPitchMrad)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, HeadYawMrad)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, HandClosePermille)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, LedPatternCode)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As BoosterHeadHandAuxCmd
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New BoosterHeadHandAuxCmd()
        r.HandSideCode = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.HeadPitchMrad = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.HeadYawMrad = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.HandClosePermille = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.LedPatternCode = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class BoosterDiagTelemetry
    Public Const Magic As Integer = 1464992772
    Public LocoModeCode As Integer
    Public ImuPitchMrad As Integer
    Public BodyVxMmS As Integer
    Public BattSocPct As Integer
    Public TempMaxMc As Integer
    Public Shared Function Sample() As BoosterDiagTelemetry
        Dim r As New BoosterDiagTelemetry()
        r.LocoModeCode = 2
        r.ImuPitchMrad = 12
        r.BodyVxMmS = 800
        r.BattSocPct = 89
        r.TempMaxMc = 41200
        Return r
    End Function
    Public Function Validate() As Boolean
        If LocoModeCode < 0 OrElse LocoModeCode > 5 Then Return False
        If ImuPitchMrad < -1570 OrElse ImuPitchMrad > 1570 Then Return False
        If BodyVxMmS < -2000 OrElse BodyVxMmS > 2500 Then Return False
        If BattSocPct < 0 OrElse BattSocPct > 100 Then Return False
        If TempMaxMc < -10000 OrElse TempMaxMc > 95000 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, LocoModeCode)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, ImuPitchMrad)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, BodyVxMmS)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, BattSocPct)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, TempMaxMc)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As BoosterDiagTelemetry
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New BoosterDiagTelemetry()
        r.LocoModeCode = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.ImuPitchMrad = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.BodyVxMmS = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.BattSocPct = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.TempMaxMc = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class BoosterLocoModeClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function ChangeLocomotionMode(ByVal cmd As BoosterLocoModeCmd, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI
        Dim wire(23) As Byte
        If cmd.Encode(wire) <> 24 Then Return 22UI
        Dim seq As ULong = NextSeq
        NextSeq += 1UL
        Return Client.SubmitCommandSeq(seq, wire, dst, written)
    End Function
End Class

Public Class BoosterLowMotorClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function PublishLowLevelMotorCmd(ByVal cmd As BoosterLowMotorCmd, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI
        Dim wire(23) As Byte
        If cmd.Encode(wire) <> 24 Then Return 22UI
        Dim seq As ULong = NextSeq
        NextSeq += 1UL
        Return Client.SubmitCommandSeq(seq, wire, dst, written)
    End Function
End Class

Public Class BoosterHeadHandAuxClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function RotateHeadAndControlHand(ByVal cmd As BoosterHeadHandAuxCmd, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI
        Dim wire(23) As Byte
        If cmd.Encode(wire) <> 24 Then Return 22UI
        Dim seq As ULong = NextSeq
        NextSeq += 1UL
        Return Client.SubmitCommandSeq(seq, wire, dst, written)
    End Function
End Class

Public Class BoosterDiagTelemetryClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function DecodeImuAndMotorDiag(ByVal cmd As BoosterDiagTelemetry, ByVal dst As Byte(), ByRef written As Integer) As UInteger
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
