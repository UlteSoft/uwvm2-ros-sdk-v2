Option Strict On
Imports System
Imports System.Runtime.InteropServices

Public Class VbObservationRecord
    Friend Wire As Byte()
    Friend Positions(0) As Integer
    Public Status As SByte
End Class

Public Module UwRosV2VbRobot
    Public Const ExtensionModule As String = "uwvm_ros_v2.platform_extension.universal_robots.v1"
    Public Const DefaultVersion As UInteger = 459520UI
    Public Const DefaultProfileId As UInteger = 3501097133UI
    Public Const HasProfile As Boolean = True
    Public Const HasRt As Boolean = False
    Public Const BigEndianCdrFlag As ULong = 1UL << 32
    Public Const RmwBufferFlag As ULong = 1UL << 33
    Public Const ProfileCount As Integer = 1
    Public Const WireTypeCount As Integer = 3
    Public Const OfficialRecordCount As Integer = 96
    Public Const OfficialConstantCount As Integer = 114
    Public Const RouteCount As Integer = 3
    Public Const RouteSampleCount As Integer = 3
    Public Const FeedbackRouteCount As Integer = 1
    Public Const CommandRouteCount As Integer = 2
    Public Const RtOpCount As Integer = 0
    Public Const NativeMethodCount As Integer = 16
    Public Const PROFILE_UR_ROS2_7_3_0 As UInteger = 3501097133UI
    Public Const WIRE_TYPE_UR_DASHBOARD_MSGS_SAFETYSTATUS As UInteger = 1UI
    Public Const WIRE_TYPE_UR_DASHBOARD_MSGS_ROBOTMODE As UInteger = 2UI
    Public Const WIRE_TYPE_UR_DASHBOARD_MSGS_PROGRAMSTATE As UInteger = 3UI
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_OPERATIONALMODE_MANUAL As String = "MANUAL"
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_OPERATIONALMODE_AUTOMATIC As String = "AUTOMATIC"
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMINFORMATION_PROGRAM_STATE_DRAFT As String = "DRAFT"
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMINFORMATION_PROGRAM_STATE_FINAL As String = "FINAL"
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_STOPPED As String = "STOPPED"
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_PLAYING As String = "PLAYING"
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_PAUSED As String = "PAUSED"
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_NO_CONTROLLER As Integer = -1
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_DISCONNECTED As Integer = 0
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_CONFIRM_SAFETY As Integer = 1
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_BOOTING As Integer = 2
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_POWER_OFF As Integer = 3
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_POWER_ON As Integer = 4
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_IDLE As Integer = 5
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_BACKDRIVE As Integer = 6
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_RUNNING As Integer = 7
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_UPDATING_FIRMWARE As Integer = 8
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_NORMAL As Integer = 1
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_REDUCED As Integer = 2
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_PROTECTIVE_STOP As Integer = 3
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_RECOVERY As Integer = 4
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SAFEGUARD_STOP As Integer = 5
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SYSTEM_EMERGENCY_STOP As Integer = 6
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_ROBOT_EMERGENCY_STOP As Integer = 7
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_VIOLATION As Integer = 8
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_FAULT As Integer = 9
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_VALIDATE_JOINT_ID As Integer = 10
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_UNDEFINED_SAFETY_MODE As Integer = 11
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_AUTOMATIC_MODE_SAFEGUARD_STOP As Integer = 12
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SYSTEM_THREE_POSITION_ENABLING_STOP As Integer = 13
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_NORMAL As Integer = 1
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_REDUCED As Integer = 2
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROTECTIVE_STOP As Integer = 3
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_RECOVERY As Integer = 4
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SAFEGUARD_STOP As Integer = 5
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SYSTEM_EMERGENCY_STOP As Integer = 6
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_ROBOT_EMERGENCY_STOP As Integer = 7
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_VIOLATION As Integer = 8
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_FAULT As Integer = 9
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_VALIDATE_JOINT_ID As Integer = 10
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_UNDEFINED_SAFETY_MODE As Integer = 11
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_AUTOMATIC_MODE_SAFEGUARD_STOP As Integer = 12
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SYSTEM_THREE_POSITION_ENABLING_STOP As Integer = 13
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_TP_THREE_POSITION_ENABLING_STOP As Integer = 14
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IMMI_EMERGENCY_STOP As Integer = 15
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IMMI_SAFEGUARD_STOP As Integer = 16
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_WAITING_FOR_PARAMETERS As Integer = 17
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_AUTOMATIC_MODE_SAFEGUARD_STOP As Integer = 18
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_SAFEGUARD_STOP As Integer = 19
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_EMERGENCY_STOP As Integer = 20
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SAFETY_API_SAFEGUARD_STOP As Integer = 22
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IO_PLANE_STOP As Integer = 23
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_PROGRAMMER As String = "PROGRAMMER"
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_OPERATOR As String = "OPERATOR"
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_NONE As String = "NONE"
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_LOCKED As String = "LOCKED"
    Public Const CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_RESTRICTED As String = "RESTRICTED"
    Public Const CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_CONTROLLER As String = "controller"
    Public Const CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_SOFTWARE As String = "software"
    Public Const CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_SYSTEM As String = "system"
    Public Const CONST_UR_MSGS_MSG_ANALOG_CURRENT As Integer = 0
    Public Const CONST_UR_MSGS_MSG_ANALOG_VOLTAGE As Integer = 1
    Public Const CONST_UR_MSGS_MSG_TOOLDATAMSG_ANALOG_INPUT_RANGE_CURRENT As Integer = 0
    Public Const CONST_UR_MSGS_MSG_TOOLDATAMSG_ANALOG_INPUT_RANGE_VOLTAGE As Integer = 1
    Public Const CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_BOOTLOADER_MODE As Integer = 249
    Public Const CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_RUNNING_MODE As Integer = 253
    Public Const CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_IDLE_MODE As Integer = 255
    Public Const CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_TCP_TO_ORIGIN As Integer = 1
    Public Const CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_NO_TRANSFORM As Integer = 2
    Public Const CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_TCP_VELOCITY_TO_X_Y As Integer = 3
    Public Const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_AOUT0 As Integer = 0
    Public Const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_AOUT1 As Integer = 1
    Public Const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT0 As Integer = 0
    Public Const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT1 As Integer = 1
    Public Const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT2 As Integer = 2
    Public Const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT3 As Integer = 3
    Public Const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT4 As Integer = 4
    Public Const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT5 As Integer = 5
    Public Const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT6 As Integer = 6
    Public Const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT7 As Integer = 7
    Public Const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT0 As Integer = 8
    Public Const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT1 As Integer = 9
    Public Const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT2 As Integer = 10
    Public Const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT3 As Integer = 11
    Public Const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT4 As Integer = 12
    Public Const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT5 As Integer = 13
    Public Const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT6 As Integer = 14
    Public Const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT7 As Integer = 15
    Public Const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_DOUT0 As Integer = 16
    Public Const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_DOUT1 As Integer = 17
    Public Const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT0 As Integer = 18
    Public Const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT1 As Integer = 19
    Public Const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT2 As Integer = 20
    Public Const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT3 As Integer = 21
    Public Const CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_DIGITAL_OUT As Integer = 1
    Public Const CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_FLAG As Integer = 2
    Public Const CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_ANALOG_OUT As Integer = 3
    Public Const CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_TOOL_VOLTAGE As Integer = 4
    Public Const CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_TOOL_VOLTAGE_T2 As Integer = 5
    Public Const CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_OFF As Integer = 0
    Public Const CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_ON As Integer = 1
    Public Const CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_0V As Integer = 0
    Public Const CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_12V As Integer = 12
    Public Const CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_24V As Integer = 24
    Public Const CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_48V As Integer = 48
    Public Const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_GOAL_TOOL_CONTACT As Integer = 0
    Public Const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_SUCCESSFUL As Integer = 0
    Public Const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_INVALID_GOAL As Integer = -1
    Public Const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_INVALID_JOINTS As Integer = -2
    Public Const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_OLD_HEADER_TIMESTAMP As Integer = -3
    Public Const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_PATH_TOLERANCE_VIOLATED As Integer = -4
    Public Const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_GOAL_TOLERANCE_VIOLATED As Integer = -5
    Public Const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_TRIGGERED As Integer = 0
    Public Const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_NOT_TRIGGERED As Integer = 1

    Private Function OfficialRecordChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",ur_dashboard_msgs/msg/OperationalMode,ur_dashboard_msgs/msg/ProgramInformation,ur_dashboard_msgs/msg/ProgramState,ur_dashboard_msgs/msg/RobotMode,ur_dashboard_msgs/msg/SafetyMode,ur_dashboard_msgs/msg/SafetyStatus,ur_dashboard_msgs/msg/UserRole,ur_dashboard_msgs/msg/VersionInformation,ur_dashboard_msgs/srv/AddToLog_Request,ur_dashboard_msgs/srv/AddToLog_Response,ur_dashboard_msgs/srv/DownloadProgram_Request,ur_dashboard_msgs/srv/DownloadProgram_Response,ur_dashboard_msgs/srv/DownloadSupportFile_Request,ur_dashboard_msgs/srv/DownloadSupportFile_Response,ur_dashboard_msgs/srv/GenerateFlightReport_Request,ur_dashboard_msgs/srv/GenerateFlightReport_Response,ur_dashboard_msgs/srv/GenerateSupportFile_Request,ur_dashboard_msgs/srv/GenerateSupportFile_Response,ur_dashboard_msgs/srv/GetLoadedProgram_Request,ur_dashboard_msgs/srv/GetLoadedProgram_Response,ur_dashboard_msgs/srv/GetOperationalMode_Request,ur_dashboard_msgs/srv/GetOperationalMode_Response,ur_dashboard_msgs/srv/GetPolyScopeVersion_Request,ur_dashboard_msgs/srv/GetPolyScopeVersion_Response,ur_dashboard_msgs/srv/GetProgramState_Request,ur_dashboard_msgs/srv/GetProgramState_Response,ur_dashboard_msgs/srv/GetPrograms_Request,ur_dashboard_msgs/srv/GetPrograms_Response,ur_dashboard_msgs/srv/GetRobotMode_Request,ur_dashboard_msgs/srv/GetRobotMode_Response,ur_dashboard_msgs/srv/GetRobotModel_Request,ur_dashboard_msgs/srv/GetRobotModel_Response,ur_dashboard_msgs/srv/GetSafetyMode_Request,ur_dashboard_msgs/srv/GetSafetyMode_Response,ur_dashboard_msgs/srv/GetSafetyStatus_Request,ur_dashboard_msgs/srv/GetSafetyStatus_Response,ur_dashboard_msgs/srv/GetSerialNumber_Request,ur_dashboard_msgs/srv/GetSerialNumber_Response,ur_dashboard_msgs/srv/GetUserRole_Request,ur_dashboard_msgs/srv/GetUserRole_Response,"
            Case 1: Return ",ur_dashboard_msgs/srv/IsInRemoteControl_Request,ur_dashboard_msgs/srv/IsInRemoteControl_Response,ur_dashboard_msgs/srv/IsProgramRunning_Request,ur_dashboard_msgs/srv/IsProgramRunning_Response,ur_dashboard_msgs/srv/IsProgramSaved_Request,ur_dashboard_msgs/srv/IsProgramSaved_Response,ur_dashboard_msgs/srv/Load_Request,ur_dashboard_msgs/srv/Load_Response,ur_dashboard_msgs/srv/Popup_Request,ur_dashboard_msgs/srv/Popup_Response,ur_dashboard_msgs/srv/RawRequest_Request,ur_dashboard_msgs/srv/RawRequest_Response,ur_dashboard_msgs/srv/SetOperationalMode_Request,ur_dashboard_msgs/srv/SetOperationalMode_Response,ur_dashboard_msgs/srv/SetUserRole_Request,ur_dashboard_msgs/srv/SetUserRole_Response,ur_dashboard_msgs/srv/UploadProgram_Request,ur_dashboard_msgs/srv/UploadProgram_Response,ur_dashboard_msgs/action/SetMode_Goal,ur_dashboard_msgs/action/SetMode_Result,ur_dashboard_msgs/action/SetMode_Feedback,ur_msgs/msg/Analog,ur_msgs/msg/Digital,ur_msgs/msg/FrictionModelParameters,ur_msgs/msg/IOStates,ur_msgs/msg/MasterboardDataMsg,ur_msgs/msg/RobotModeDataMsg,ur_msgs/msg/RobotStateRTMsg,ur_msgs/msg/ToolDataMsg,ur_msgs/msg/ToolDataT1Msg,ur_msgs/msg/ToolDataT2Msg,ur_msgs/srv/GetRobotSoftwareVersion_Request,ur_msgs/srv/GetRobotSoftwareVersion_Response,ur_msgs/srv/SetAnalogOutput_Request,ur_msgs/srv/SetAnalogOutput_Response,ur_msgs/srv/SetForceMode_Request,ur_msgs/srv/SetForceMode_Response,ur_msgs/srv/SetFrictionModelParameters_Request,ur_msgs/srv/SetFrictionModelParameters_Response,ur_msgs/srv/SetGravity_Request,ur_msgs/srv/SetGravity_Response,ur_msgs/srv/SetIO_Request,ur_msgs/srv/SetIO_Response,ur_msgs/srv/SetPayload_Request,ur_msgs/srv/SetPayload_Response,ur_msgs/srv/SetSpeedSliderFraction_Request,ur_msgs/srv/SetSpeedSliderFraction_Response,"
            Case 2: Return ",ur_msgs/action/FollowJointTrajectoryUntil_Goal,ur_msgs/action/FollowJointTrajectoryUntil_Result,ur_msgs/action/FollowJointTrajectoryUntil_Feedback,ur_msgs/action/SendScript_Goal,ur_msgs/action/SendScript_Result,ur_msgs/action/SendScript_Feedback,ur_msgs/action/ToolContact_Goal,ur_msgs/action/ToolContact_Result,ur_msgs/action/ToolContact_Feedback,"
            Case Else: Return ""
        End Select
    End Function

    Private Function RouteChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",/universal_robots/read,/universal_robots/call,/universal_robots/publish,"
            Case Else: Return ""
        End Select
    End Function

    Private Function FeedbackRouteChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",/universal_robots/read,"
            Case Else: Return ""
        End Select
    End Function

    Private Function CommandRouteChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",/universal_robots/call,/universal_robots/publish,"
            Case Else: Return ""
        End Select
    End Function

    Public Function HasOfficialRecord(ByVal name As String) As Boolean
        If String.IsNullOrEmpty(name) OrElse name.IndexOf(","c) >= 0 Then Return False
        Dim needle As String = "," & name & ","
        For i As Integer = 0 To 2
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

    <DllImport("wros_platform", EntryPoint:="wros_plat_universal_robots_version")>
    Public Function RawVersion() As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_universal_robots_profile")>
    Public Function RawProfile() As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_universal_robots_wire_decode")>
    Public Function RawDecode(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_universal_robots_wire_encode")>
    Public Function RawEncode(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_universal_robots_feedback_submit")>
    Public Function RawFeedbackSubmit(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_universal_robots_feedback_take")>
    Public Function RawFeedbackTake(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_universal_robots_command_submit")>
    Public Function RawCommandSubmit(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_universal_robots_command_result")>
    Public Function RawCommandResult(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function

    Public Function SampleObservation() As VbObservationRecord
        Dim rec As New VbObservationRecord()
        rec.Status = CSByte(3)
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
        rec.Status = If(raw(0) >= 128, CSByte(CInt(raw(0)) - 256), CSByte(raw(0)))
        Return rec
    End Function

    Public Function EncodeObservation(ByVal rec As VbObservationRecord, ByVal dst As Byte()) As Integer
        If rec Is Nothing Then Return -1
        Dim baseFrame As Byte() = If(rec.Wire, UwRosV2VbObs.SampleFrame())
        If rec Is Nothing OrElse dst Is Nothing OrElse dst.Length < baseFrame.Length Then Return -1
        Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length)
        Dim fb As Byte()
        Dim at0 As Integer = If(rec.Wire Is Nothing, 4, rec.Positions(0))
        dst(at0) = If(rec.Status < 0, CByte(CInt(rec.Status) + 256), CByte(rec.Status))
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
    Public Const DomainControlHz As Integer = 500
    Public Const UR_MODE_POWER_OFF As Integer = 3
    Public Const UR_MODE_IDLE As Integer = 5
    Public Const UR_MODE_RUNNING As Integer = 7
    Public Const UR_SAFETY_NORMAL As Integer = 1
    Public Const UR_SAFETY_PROTECTIVE_STOP As Integer = 3
    Public Const UR_PROG_STOPPED As Integer = 0
    Public Const UR_PROG_PLAYING As Integer = 1
    Public Const UR_TOOL_VOLTAGE_24V As Integer = 24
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
    Public Const MujocoNq As Integer = 6
    Public Const MujocoNv As Integer = 6
    Public Const MujocoNu As Integer = 6
    Public Const MujocoDirectSteps As Integer = 128
    Private Function NativeMethodChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",RTDEControlInterface::moveJ,RTDEControlInterface::moveL,RTDEControlInterface::servoJ,RTDEControlInterface::speedJ,RTDEControlInterface::stopJ,RTDEControlInterface::setPayload,RTDEControlInterface::zeroFtSensor,RTDEReceiveInterface::getActualQ,RTDEReceiveInterface::getRobotMode,RTDEReceiveInterface::getSafetyMode,DashboardClient::powerOn,DashboardClient::brakeRelease,DashboardClient::play,DashboardClient::stop,DashboardClient::unlockProtectiveStop,RTDEIOInterface::setStandardDigitalOut,"
            Case Else: Return ""
        End Select
    End Function
    Private Function NativeGroupChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",ur_dashboard_msgs,ur_msgs,"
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

Public Class UrDashboardModeCmd
    Public Const Magic As Integer = 1465000449
    Public DashboardOpCode As Integer
    Public RobotModeTarget As Integer
    Public SafetyResetBit As Integer
    Public ProgramSlotId As Integer
    Public SpeedSliderPct As Integer
    Public Shared Function Sample() As UrDashboardModeCmd
        Dim r As New UrDashboardModeCmd()
        r.DashboardOpCode = 1
        r.RobotModeTarget = 7
        r.SafetyResetBit = 1
        r.ProgramSlotId = 12
        r.SpeedSliderPct = 80
        Return r
    End Function
    Public Function Validate() As Boolean
        If DashboardOpCode < 0 OrElse DashboardOpCode > 8 Then Return False
        If RobotModeTarget < 0 OrElse RobotModeTarget > 8 Then Return False
        If SafetyResetBit < 0 OrElse SafetyResetBit > 1 Then Return False
        If ProgramSlotId < 0 OrElse ProgramSlotId > 1024 Then Return False
        If SpeedSliderPct < 1 OrElse SpeedSliderPct > 100 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, DashboardOpCode)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, RobotModeTarget)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, SafetyResetBit)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, ProgramSlotId)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, SpeedSliderPct)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As UrDashboardModeCmd
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New UrDashboardModeCmd()
        r.DashboardOpCode = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.RobotModeTarget = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.SafetyResetBit = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.ProgramSlotId = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.SpeedSliderPct = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class UrRtdeServoJCmd
    Public Const Magic As Integer = 1465000450
    Public AxisIndex As Integer
    Public QDesMrad As Integer
    Public DqDesMradS As Integer
    Public LookaheadMs As Integer
    Public GainP As Integer
    Public Shared Function Sample() As UrRtdeServoJCmd
        Dim r As New UrRtdeServoJCmd()
        r.AxisIndex = 2
        r.QDesMrad = 1570
        r.DqDesMradS = 900
        r.LookaheadMs = 100
        r.GainP = 300
        Return r
    End Function
    Public Function Validate() As Boolean
        If AxisIndex < 0 OrElse AxisIndex > 5 Then Return False
        If QDesMrad < -6283 OrElse QDesMrad > 6283 Then Return False
        If DqDesMradS < -3300 OrElse DqDesMradS > 3300 Then Return False
        If LookaheadMs < 30 OrElse LookaheadMs > 200 Then Return False
        If GainP < 100 OrElse GainP > 2000 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, AxisIndex)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, QDesMrad)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, DqDesMradS)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, LookaheadMs)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, GainP)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As UrRtdeServoJCmd
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New UrRtdeServoJCmd()
        r.AxisIndex = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.QDesMrad = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.DqDesMradS = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.LookaheadMs = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.GainP = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class UrToolIoPayloadCmd
    Public Const Magic As Integer = 1465000451
    Public ToolVoltageV As Integer
    Public DoutPinIdx As Integer
    Public DoutLevelBit As Integer
    Public PayloadMassG As Integer
    Public AoutPermille As Integer
    Public Shared Function Sample() As UrToolIoPayloadCmd
        Dim r As New UrToolIoPayloadCmd()
        r.ToolVoltageV = 24
        r.DoutPinIdx = 2
        r.DoutLevelBit = 1
        r.PayloadMassG = 1250
        r.AoutPermille = 500
        Return r
    End Function
    Public Function Validate() As Boolean
        If ToolVoltageV < 0 OrElse ToolVoltageV > 24 Then Return False
        If DoutPinIdx < 0 OrElse DoutPinIdx > 17 Then Return False
        If DoutLevelBit < 0 OrElse DoutLevelBit > 1 Then Return False
        If PayloadMassG < 0 OrElse PayloadMassG > 20000 Then Return False
        If AoutPermille < 0 OrElse AoutPermille > 1000 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, ToolVoltageV)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, DoutPinIdx)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, DoutLevelBit)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, PayloadMassG)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, AoutPermille)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As UrToolIoPayloadCmd
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New UrToolIoPayloadCmd()
        r.ToolVoltageV = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.DoutPinIdx = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.DoutLevelBit = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.PayloadMassG = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.AoutPermille = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class UrRtdeReceiveTelemetry
    Public Const Magic As Integer = 1465000452
    Public RobotModeCode As Integer
    Public SafetyModeCode As Integer
    Public ProgramRunning As Integer
    Public ActualQMrad As Integer
    Public SpeedScalingPct As Integer
    Public Shared Function Sample() As UrRtdeReceiveTelemetry
        Dim r As New UrRtdeReceiveTelemetry()
        r.RobotModeCode = 7
        r.SafetyModeCode = 1
        r.ProgramRunning = 1
        r.ActualQMrad = 1569
        r.SpeedScalingPct = 80
        Return r
    End Function
    Public Function Validate() As Boolean
        If RobotModeCode < 0 OrElse RobotModeCode > 8 Then Return False
        If SafetyModeCode < 1 OrElse SafetyModeCode > 11 Then Return False
        If ProgramRunning < 0 OrElse ProgramRunning > 1 Then Return False
        If ActualQMrad < -6283 OrElse ActualQMrad > 6283 Then Return False
        If SpeedScalingPct < 0 OrElse SpeedScalingPct > 100 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, RobotModeCode)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, SafetyModeCode)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, ProgramRunning)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, ActualQMrad)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, SpeedScalingPct)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As UrRtdeReceiveTelemetry
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New UrRtdeReceiveTelemetry()
        r.RobotModeCode = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.SafetyModeCode = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.ProgramRunning = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.ActualQMrad = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.SpeedScalingPct = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class UrDashboardClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function PowerOnAndReleaseBrakes(ByVal cmd As UrDashboardModeCmd, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI
        Dim wire(23) As Byte
        If cmd.Encode(wire) <> 24 Then Return 22UI
        Dim seq As ULong = NextSeq
        NextSeq += 1UL
        Return Client.SubmitCommandSeq(seq, wire, dst, written)
    End Function
End Class

Public Class UrRtdeControlClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function SendRtdeServoJ(ByVal cmd As UrRtdeServoJCmd, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI
        Dim wire(23) As Byte
        If cmd.Encode(wire) <> 24 Then Return 22UI
        Dim seq As ULong = NextSeq
        NextSeq += 1UL
        Return Client.SubmitCommandSeq(seq, wire, dst, written)
    End Function
End Class

Public Class UrToolIoClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function SetToolVoltageAndPayload(ByVal cmd As UrToolIoPayloadCmd, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI
        Dim wire(23) As Byte
        If cmd.Encode(wire) <> 24 Then Return 22UI
        Dim seq As ULong = NextSeq
        NextSeq += 1UL
        Return Client.SubmitCommandSeq(seq, wire, dst, written)
    End Function
End Class

Public Class UrRtdeReceiveClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function ReadRtdeAndSafetyStatus(ByVal cmd As UrRtdeReceiveTelemetry, ByVal dst As Byte(), ByRef written As Integer) As UInteger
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
