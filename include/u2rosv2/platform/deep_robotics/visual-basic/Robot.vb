Option Strict On
Imports System
Imports System.Runtime.InteropServices

Public Class VbObservationRecord
    Friend Wire As Byte()
    Friend Positions(3) As Integer
    Public Roll As Single
    Public Yaw As Single
    Public OmegaZ As Single
    Public AccZ As Single
End Class

Public Module UwRosV2VbRobot
    Public Const ExtensionModule As String = "uwvm_ros_v2.platform_extension.deep_robotics.v1"
    Public Const DefaultVersion As UInteger = 65792UI
    Public Const DefaultProfileId As UInteger = 247606524UI
    Public Const HasProfile As Boolean = True
    Public Const HasRt As Boolean = False
    Public Const BigEndianCdrFlag As ULong = 1UL << 32
    Public Const RmwBufferFlag As ULong = 1UL << 33
    Public Const ProfileCount As Integer = 21
    Public Const WireTypeCount As Integer = 44
    Public Const OfficialRecordCount As Integer = 44
    Public Const OfficialConstantCount As Integer = 14
    Public Const RouteCount As Integer = 435
    Public Const RouteSampleCount As Integer = 16
    Public Const FeedbackRouteCount As Integer = 197
    Public Const CommandRouteCount As Integer = 238
    Public Const RtOpCount As Integer = 0
    Public Const NativeMethodCount As Integer = 16
    Public Const PROFILE_DR02_MONITOR_1_0_0 As UInteger = 1560655757UI
    Public Const PROFILE_DR02_PRO_SIM_1_2_0 As UInteger = 4030549708UI
    Public Const PROFILE_DR02_PRO_1_4_0 As UInteger = 2278995488UI
    Public Const PROFILE_DR02_STD_SIM_1_2_0 As UInteger = 4005795130UI
    Public Const PROFILE_DR02_STD_1_3_0 As UInteger = 2332643467UI
    Public Const PROFILE_DRDDS_1_1_0 As UInteger = 247606524UI
    Public Const PROFILE_LITE3_TRANSFER_0_0_0 As UInteger = 3410881450UI
    Public Const PROFILE_LITE3_UDP_0_1_0 As UInteger = 2832499959UI
    Public Const PROFILE_LITE3_1_3_0 As UInteger = 3602970516UI
    Public Const PROFILE_M20_MONITOR_1_0_0 As UInteger = 2963382702UI
    Public Const PROFILE_M20_PRO_1_4_1 As UInteger = 2960084068UI
    Public Const PROFILE_M20_1_4_1 As UInteger = 1139889934UI
    Public Const PROFILE_M20S_MONITOR_1_0_0 As UInteger = 3213968151UI
    Public Const PROFILE_M20S_1_4_1 As UInteger = 13283751UI
    Public Const PROFILE_ROBOTSERVER_SDK_MONITOR_0_1_0 As UInteger = 749285645UI
    Public Const PROFILE_S10_MONITOR_1_0_0 As UInteger = 3586260183UI
    Public Const PROFILE_S10_PIPER_1_0_0 As UInteger = 1476170863UI
    Public Const PROFILE_S10_1_4_1 As UInteger = 422194407UI
    Public Const PROFILE_X30_MONITOR_3_0_26 As UInteger = 4011931858UI
    Public Const PROFILE_X30_ROS1_4_0_0 As UInteger = 3741754872UI
    Public Const PROFILE_X30_UDP_2_2_90 As UInteger = 83968907UI
    Public Const WIRE_TYPE_DRDDS_MSG_JOINTSDATACMD As UInteger = 6503542UI
    Public Const WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_RESPONSE As UInteger = 88451506UI
    Public Const WIRE_TYPE_DRDDS_MSG_NAVSAT As UInteger = 320355540UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 As UInteger = 330273489UI
    Public Const WIRE_TYPE_DRDDS_SRV_STDSRVINT32_RESPONSE As UInteger = 455343043UI
    Public Const WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHT As UInteger = 500446598UI
    Public Const WIRE_TYPE_DRDDS_MSG_BATTERYDATAVALUE As UInteger = 898730677UI
    Public Const WIRE_TYPE_STD_MSGS_MSG_HEADER As UInteger = 1051438685UI
    Public Const WIRE_TYPE_DRDDS_MSG_FAULTEVENTARRAY As UInteger = 1169682312UI
    Public Const WIRE_TYPE_STD_MSGS_MSG_STRING As UInteger = 1195749121UI
    Public Const WIRE_TYPE_SENSOR_MSGS_MSG_IMU As UInteger = 1719955074UI
    Public Const WIRE_TYPE_DRDDS_MSG_IMUDATA As UInteger = 1833565664UI
    Public Const WIRE_TYPE_DRDDS_MSG_MOTIONINFO As UInteger = 2075917733UI
    Public Const WIRE_TYPE_DRDDS_MSG_GAITVALUE As UInteger = 2079150903UI
    Public Const WIRE_TYPE_DRDDS_MSG_STDMSGINT32 As UInteger = 2207489839UI
    Public Const WIRE_TYPE_DRDDS_MSG_NAVCMDVALUE As UInteger = 2261145161UI
    Public Const WIRE_TYPE_DRDDS_MSG_JOINTSCMD As UInteger = 2305776406UI
    Public Const WIRE_TYPE_DRDDS_MSG_IMUDATAVALUE As UInteger = 2431855057UI
    Public Const WIRE_TYPE_DRDDS_MSG_JOINTS As UInteger = 2447685958UI
    Public Const WIRE_TYPE_DRDDS_MSG_STEERVALUE As UInteger = 2508219293UI
    Public Const WIRE_TYPE_DRDDS_MSG_JOINTDATACMD As UInteger = 2528055727UI
    Public Const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME As UInteger = 2749373673UI
    Public Const WIRE_TYPE_DRDDS_MSG_JOINTSDATA As UInteger = 2828764262UI
    Public Const WIRE_TYPE_DRDDS_MSG_STEER As UInteger = 2889427812UI
    Public Const WIRE_TYPE_DRDDS_MSG_STDMSGFLOAT32 As UInteger = 2891988608UI
    Public Const WIRE_TYPE_DRDDS_MSG_BATTERYDATA As UInteger = 2960186268UI
    Public Const WIRE_TYPE_DRDDS_MSG_MOTIONINFOVALUE As UInteger = 2985065866UI
    Public Const WIRE_TYPE_DRDDS_MSG_MOTIONSTATEVALUE As UInteger = 3040727479UI
    Public Const WIRE_TYPE_DRDDS_MSG_NAVSATVALUE As UInteger = 3047259309UI
    Public Const WIRE_TYPE_DRDDS_MSG_JOINTCMDVALUE As UInteger = 3090543092UI
    Public Const WIRE_TYPE_DRDDS_MSG_JOINTDATA As UInteger = 3199845825UI
    Public Const WIRE_TYPE_DRDDS_MSG_STDSTATUS As UInteger = 3224625190UI
    Public Const WIRE_TYPE_DRDDS_MSG_JOINTVALUE As UInteger = 3412194622UI
    Public Const WIRE_TYPE_DRDDS_MSG_NAVCMD As UInteger = 3535129880UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION As UInteger = 3542516987UI
    Public Const WIRE_TYPE_DRDDS_MSG_FAULTEVENT As UInteger = 3551257139UI
    Public Const WIRE_TYPE_DRDDS_MSG_JOINTSDATACMDVALUE As UInteger = 3644397911UI
    Public Const WIRE_TYPE_DRDDS_MSG_GAIT As UInteger = 3723199382UI
    Public Const WIRE_TYPE_DRDDS_MSG_METATYPE As UInteger = 3852858626UI
    Public Const WIRE_TYPE_DRDDS_MSG_MOTIONSTATE As UInteger = 3862930198UI
    Public Const WIRE_TYPE_DRDDS_SRV_STDSRVINT32_REQUEST As UInteger = 3865500445UI
    Public Const WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHTVALUE As UInteger = 3920556359UI
    Public Const WIRE_TYPE_DRDDS_MSG_JOINTSDATAVALUE As UInteger = 4030343271UI
    Public Const WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_REQUEST As UInteger = 4082438254UI
    Public Const CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ALERT As Integer = 6
    Public Const CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_CRITICAL As Integer = 5
    Public Const CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_DEBUG As Integer = 0
    Public Const CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_EMERG As Integer = 7
    Public Const CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ERROR As Integer = 4
    Public Const CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_INFO As Integer = 1
    Public Const CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_NOTICE As Integer = 2
    Public Const CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_WARN As Integer = 3
    Public Const CONST_DRDDS_MSG_FAULTEVENT_TYPE_START As Integer = 1
    Public Const CONST_DRDDS_MSG_FAULTEVENT_TYPE_STOP As Integer = 2
    Public Const CONST_DRDDS_MSG_GAIT_GAIT_TROT As Integer = 1
    Public Const CONST_DRDDS_MSG_GAIT_GAIT_PRONK As Integer = 2
    Public Const CONST_DRDDS_MSG_ROBOTSTATE_MODE_STAND As Integer = 1
    Public Const CONST_DRDDS_MSG_ROBOTSTATE_MODE_DAMPING As Integer = 0

    Private Function OfficialRecordChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",builtin_interfaces/msg/Time,drdds/msg/BatteryData,drdds/msg/BatteryDataValue,drdds/msg/FaultEvent,drdds/msg/FaultEventArray,drdds/msg/Gait,drdds/msg/GaitValue,drdds/msg/ImuData,drdds/msg/ImuDataValue,drdds/msg/JointCmdValue,drdds/msg/JointData,drdds/msg/JointDataCmd,drdds/msg/JointValue,drdds/msg/Joints,drdds/msg/JointsCmd,drdds/msg/JointsData,drdds/msg/JointsDataCmd,drdds/msg/JointsDataCmdValue,drdds/msg/JointsDataValue,drdds/msg/LedStatusLight,drdds/msg/LedStatusLightValue,drdds/msg/MetaType,drdds/msg/MotionInfo,drdds/msg/MotionInfoValue,drdds/msg/MotionState,drdds/msg/MotionStateValue,drdds/msg/NavCmd,drdds/msg/NavCmdValue,drdds/msg/NavSat,drdds/msg/NavSatValue,drdds/msg/StdMsgFloat32,drdds/msg/StdMsgInt32,drdds/msg/StdStatus,drdds/msg/Steer,drdds/msg/SteerValue,drdds/srv/StdSrvInt32_Request,drdds/srv/StdSrvInt32_Response,drdds/srv/StdSrvString_Request,drdds/srv/StdSrvString_Response,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Vector3,sensor_msgs/msg/Imu,std_msgs/msg/Header,std_msgs/msg/String,"
            Case Else: Return ""
        End Select
    End Function

    Private Function RouteChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",/monitor/3145729/15728640,/monitor/3145730/15728640,/monitor/3145828/15728640,/monitor/3145855/15728640,/IMU_DATA_BASE,/IMU_DATA_HEAD,/monitor/3145730/4194305,/DEVELOPER_MODE,/site_bind/drdds/srv/StdSrvInt32,/DEVELOPER_MODE,/site_bind/drdds/srv/StdSrvInt32,/monitor/3145729/1048578,/monitor/3145729/2097154,/monitor/3145729/3145730,/monitor/3145730/4194306,/monitor/3145828/5,"
            Case Else: Return ""
        End Select
    End Function

    Private Function FeedbackRouteChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",/monitor/3145729/15728640,/monitor/3145730/15728640,/monitor/3145828/15728640,/monitor/3145855/15728640,/IMU_DATA_BASE,/IMU_DATA_HEAD,"
            Case Else: Return ""
        End Select
    End Function

    Private Function CommandRouteChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",/monitor/3145730/4194305,/DEVELOPER_MODE,/site_bind/drdds/srv/StdSrvInt32,/monitor/3145729/1048578,/monitor/3145729/2097154,/monitor/3145729/3145730,/monitor/3145730/4194306,/monitor/3145828/5,"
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

    <DllImport("wros_platform", EntryPoint:="wros_plat_deep_robotics_version")>
    Public Function RawVersion() As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_deep_robotics_profile")>
    Public Function RawProfile() As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_deep_robotics_wire_decode")>
    Public Function RawDecode(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_deep_robotics_wire_encode")>
    Public Function RawEncode(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_deep_robotics_feedback_submit")>
    Public Function RawFeedbackSubmit(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_deep_robotics_feedback_take")>
    Public Function RawFeedbackTake(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_deep_robotics_command_submit")>
    Public Function RawCommandSubmit(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_deep_robotics_command_result")>
    Public Function RawCommandResult(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function

    Public Function SampleObservation() As VbObservationRecord
        Dim rec As New VbObservationRecord()
        rec.Roll = CSng(0.25)
        rec.Yaw = CSng(-0.75)
        rec.OmegaZ = CSng(1.5)
        rec.AccZ = CSng(9.5)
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
        rec.Roll = BitConverter.ToSingle(raw, 0)
        If Not UwRosV2VbObs.ProjectAt(data, data.Length, 1, 2, 0, bits, rec.Positions(1)) Then Return Nothing
        raw = BitConverter.GetBytes(bits)
        rec.Yaw = BitConverter.ToSingle(raw, 0)
        If Not UwRosV2VbObs.ProjectAt(data, data.Length, 1, 5, 0, bits, rec.Positions(2)) Then Return Nothing
        raw = BitConverter.GetBytes(bits)
        rec.OmegaZ = BitConverter.ToSingle(raw, 0)
        If Not UwRosV2VbObs.ProjectAt(data, data.Length, 1, 8, 0, bits, rec.Positions(3)) Then Return Nothing
        raw = BitConverter.GetBytes(bits)
        rec.AccZ = BitConverter.ToSingle(raw, 0)
        Return rec
    End Function

    Public Function EncodeObservation(ByVal rec As VbObservationRecord, ByVal dst As Byte()) As Integer
        If rec Is Nothing Then Return -1
        Dim baseFrame As Byte() = If(rec.Wire, UwRosV2VbObs.SampleFrame())
        If rec Is Nothing OrElse dst Is Nothing OrElse dst.Length < baseFrame.Length Then Return -1
        Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length)
        Dim fb As Byte()
        Dim at0 As Integer = If(rec.Wire Is Nothing, 4, rec.Positions(0))
        fb = BitConverter.GetBytes(rec.Roll)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(fb)
        Array.Copy(fb, 0, dst, at0, 4)
        If baseFrame(1) = 0 Then Array.Reverse(dst, at0, 4)
        Dim at1 As Integer = If(rec.Wire Is Nothing, 12, rec.Positions(1))
        fb = BitConverter.GetBytes(rec.Yaw)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(fb)
        Array.Copy(fb, 0, dst, at1, 4)
        If baseFrame(1) = 0 Then Array.Reverse(dst, at1, 4)
        Dim at2 As Integer = If(rec.Wire Is Nothing, 24, rec.Positions(2))
        fb = BitConverter.GetBytes(rec.OmegaZ)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(fb)
        Array.Copy(fb, 0, dst, at2, 4)
        If baseFrame(1) = 0 Then Array.Reverse(dst, at2, 4)
        Dim at3 As Integer = If(rec.Wire Is Nothing, 36, rec.Positions(3))
        fb = BitConverter.GetBytes(rec.AccZ)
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
    Public Const DomainDof As Integer = 12
    Public Const DomainControlHz As Integer = 1000
    Public Const DR_MODE_PASSIVE As Integer = 0
    Public Const DR_MODE_STAND_UP As Integer = 1
    Public Const DR_MODE_TROT As Integer = 2
    Public Const DR_MODE_JOINT_RT As Integer = 4
    Public Const DR_GAIT_NORMAL As Integer = 0
    Public Const DR_GAIT_STAIRS As Integer = 1
    Public Const DR_PAYLOAD_POWER_ON As Integer = 1
    Public Const DR_IMU_NOMINAL As Integer = 0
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
    Public Const MujocoNq As Integer = 19
    Public Const MujocoNv As Integer = 18
    Public Const MujocoNu As Integer = 12
    Public Const MujocoDirectSteps As Integer = 128
    Private Function NativeMethodChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",Sender::SendCmd,Sender::RobotCtl,Sender::AllJointBackZero,Receiver::GetRobotData,Receiver::GetImuData,Receiver::GetJointData,ParseCommand::SetGait,ParseCommand::SendMove,ParseCommand::StandUp,ParseCommand::LieDown,ParseCommand::TriggerDamping,ParseCommand::SetPayloadPower,ParseCommand::YawTurn,ParseCommand::RollPitch,Receiver::GetBatteryData,Receiver::GetFaultEvents,"
            Case Else: Return ""
        End Select
    End Function
    Private Function NativeGroupChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",drdds,dr_sdk,"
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

Public Class DeepRoboticsGaitModeCmd
    Public Const Magic As Integer = 1464993537
    Public RobotModeCode As Integer
    Public GaitTypeCode As Integer
    Public BodyHeightMm As Integer
    Public StandEnableBit As Integer
    Public WatchdogMs As Integer
    Public Shared Function Sample() As DeepRoboticsGaitModeCmd
        Dim r As New DeepRoboticsGaitModeCmd()
        r.RobotModeCode = 2
        r.GaitTypeCode = 1
        r.BodyHeightMm = 320
        r.StandEnableBit = 1
        r.WatchdogMs = 100
        Return r
    End Function
    Public Function Validate() As Boolean
        If RobotModeCode < 0 OrElse RobotModeCode > 6 Then Return False
        If GaitTypeCode < 0 OrElse GaitTypeCode > 4 Then Return False
        If BodyHeightMm < 180 OrElse BodyHeightMm > 480 Then Return False
        If StandEnableBit < 0 OrElse StandEnableBit > 1 Then Return False
        If WatchdogMs < 10 OrElse WatchdogMs > 2000 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, RobotModeCode)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, GaitTypeCode)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, BodyHeightMm)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, StandEnableBit)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, WatchdogMs)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As DeepRoboticsGaitModeCmd
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New DeepRoboticsGaitModeCmd()
        r.RobotModeCode = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.GaitTypeCode = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.BodyHeightMm = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.StandEnableBit = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.WatchdogMs = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class DeepRoboticsJointTorqueCmd
    Public Const Magic As Integer = 1464993538
    Public LegIndex As Integer
    Public JointIndex As Integer
    Public PosQMrad As Integer
    Public VelDqMradS As Integer
    Public TorqueFfMnm As Integer
    Public Shared Function Sample() As DeepRoboticsJointTorqueCmd
        Dim r As New DeepRoboticsJointTorqueCmd()
        r.LegIndex = 0
        r.JointIndex = 2
        r.PosQMrad = -780
        r.VelDqMradS = 1500
        r.TorqueFfMnm = 12000
        Return r
    End Function
    Public Function Validate() As Boolean
        If LegIndex < 0 OrElse LegIndex > 3 Then Return False
        If JointIndex < 0 OrElse JointIndex > 11 Then Return False
        If PosQMrad < -3142 OrElse PosQMrad > 3142 Then Return False
        If VelDqMradS < -12000 OrElse VelDqMradS > 12000 Then Return False
        If TorqueFfMnm < -80000 OrElse TorqueFfMnm > 80000 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, LegIndex)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, JointIndex)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, PosQMrad)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, VelDqMradS)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, TorqueFfMnm)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As DeepRoboticsJointTorqueCmd
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New DeepRoboticsJointTorqueCmd()
        r.LegIndex = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.JointIndex = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.PosQMrad = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.VelDqMradS = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.TorqueFfMnm = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class DeepRoboticsPayloadIoCmd
    Public Const Magic As Integer = 1464993539
    Public PayloadRailBit As Integer
    Public LidarPowerBit As Integer
    Public HeadlightPct As Integer
    Public GaitStepHeightMm As Integer
    Public AuxPortIdx As Integer
    Public Shared Function Sample() As DeepRoboticsPayloadIoCmd
        Dim r As New DeepRoboticsPayloadIoCmd()
        r.PayloadRailBit = 1
        r.LidarPowerBit = 1
        r.HeadlightPct = 75
        r.GaitStepHeightMm = 90
        r.AuxPortIdx = 1
        Return r
    End Function
    Public Function Validate() As Boolean
        If PayloadRailBit < 0 OrElse PayloadRailBit > 1 Then Return False
        If LidarPowerBit < 0 OrElse LidarPowerBit > 1 Then Return False
        If HeadlightPct < 0 OrElse HeadlightPct > 100 Then Return False
        If GaitStepHeightMm < 20 OrElse GaitStepHeightMm > 180 Then Return False
        If AuxPortIdx < 0 OrElse AuxPortIdx > 7 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, PayloadRailBit)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, LidarPowerBit)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, HeadlightPct)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, GaitStepHeightMm)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, AuxPortIdx)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As DeepRoboticsPayloadIoCmd
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New DeepRoboticsPayloadIoCmd()
        r.PayloadRailBit = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.LidarPowerBit = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.HeadlightPct = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.GaitStepHeightMm = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.AuxPortIdx = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class DeepRoboticsStateTelemetry
    Public Const Magic As Integer = 1464993540
    Public RobotModeCode As Integer
    Public ImuRollMrad As Integer
    Public FootContactMask As Integer
    Public BattVoltageMv As Integer
    Public JointTempMc As Integer
    Public Shared Function Sample() As DeepRoboticsStateTelemetry
        Dim r As New DeepRoboticsStateTelemetry()
        r.RobotModeCode = 2
        r.ImuRollMrad = 8
        r.FootContactMask = 10
        r.BattVoltageMv = 49500
        r.JointTempMc = 43000
        Return r
    End Function
    Public Function Validate() As Boolean
        If RobotModeCode < 0 OrElse RobotModeCode > 6 Then Return False
        If ImuRollMrad < -1570 OrElse ImuRollMrad > 1570 Then Return False
        If FootContactMask < 0 OrElse FootContactMask > 15 Then Return False
        If BattVoltageMv < 36000 OrElse BattVoltageMv > 58800 Then Return False
        If JointTempMc < -10000 OrElse JointTempMc > 95000 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, RobotModeCode)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, ImuRollMrad)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, FootContactMask)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, BattVoltageMv)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, JointTempMc)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As DeepRoboticsStateTelemetry
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New DeepRoboticsStateTelemetry()
        r.RobotModeCode = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.ImuRollMrad = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.FootContactMask = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.BattVoltageMv = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.JointTempMc = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class DeepRoboticsGaitModeClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function SetLocomotionGait(ByVal cmd As DeepRoboticsGaitModeCmd, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI
        Dim wire(23) As Byte
        If cmd.Encode(wire) <> 24 Then Return 22UI
        Dim seq As ULong = NextSeq
        NextSeq += 1UL
        Return Client.SubmitCommandSeq(seq, wire, dst, written)
    End Function
End Class

Public Class DeepRoboticsJointTorqueClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function SendLegJointCommand(ByVal cmd As DeepRoboticsJointTorqueCmd, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI
        Dim wire(23) As Byte
        If cmd.Encode(wire) <> 24 Then Return 22UI
        Dim seq As ULong = NextSeq
        NextSeq += 1UL
        Return Client.SubmitCommandSeq(seq, wire, dst, written)
    End Function
End Class

Public Class DeepRoboticsPayloadIoClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function ConfigurePayloadRails(ByVal cmd As DeepRoboticsPayloadIoCmd, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI
        Dim wire(23) As Byte
        If cmd.Encode(wire) <> 24 Then Return 22UI
        Dim seq As ULong = NextSeq
        NextSeq += 1UL
        Return Client.SubmitCommandSeq(seq, wire, dst, written)
    End Function
End Class

Public Class DeepRoboticsStateTelemetryClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function DecodeImuAndContact(ByVal cmd As DeepRoboticsStateTelemetry, ByVal dst As Byte(), ByRef written As Integer) As UInteger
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
