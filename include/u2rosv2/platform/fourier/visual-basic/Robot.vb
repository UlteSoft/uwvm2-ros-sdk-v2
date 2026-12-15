Option Strict On
Imports System
Imports System.Runtime.InteropServices

Public Class VbObservationRecord
    Friend Wire As Byte()
    Friend Positions(4) As Integer
    Public Timestamp As Long
    Public Q As Double
    Public QDot As Double
    Public LfTouch As Double
    Public RfTouch As Double
End Class

Public Module UwRosV2VbRobot
    Public Const ExtensionModule As String = "uwvm_ros_v2.platform_extension.fourier.v1"
    Public Const DefaultVersion As UInteger = 262401UI
    Public Const DefaultProfileId As UInteger = 2370013281UI
    Public Const HasProfile As Boolean = True
    Public Const HasRt As Boolean = False
    Public Const BigEndianCdrFlag As ULong = 1UL << 32
    Public Const RmwBufferFlag As ULong = 1UL << 33
    Public Const ProfileCount As Integer = 107
    Public Const WireTypeCount As Integer = 45
    Public Const OfficialRecordCount As Integer = 45
    Public Const OfficialConstantCount As Integer = 13
    Public Const RouteCount As Integer = 7172
    Public Const RouteSampleCount As Integer = 16
    Public Const FeedbackRouteCount As Integer = 229
    Public Const CommandRouteCount As Integer = 6943
    Public Const RtOpCount As Integer = 0
    Public Const NativeMethodCount As Integer = 16
    Public Const PROFILE_AURORA_CLIENT_0_1_1 As UInteger = 2892376631UI
    Public Const PROFILE_AURORA_CLIENT_0_1_8 As UInteger = 2741378060UI
    Public Const PROFILE_AURORA_1_3_0 As UInteger = 2011830247UI
    Public Const PROFILE_AURORA_1_3_0_MAIN As UInteger = 2376261751UI
    Public Const PROFILE_AURORA_4_0_6 As UInteger = 3978289731UI
    Public Const PROFILE_AURORA_4_0_6_INTEGRATION As UInteger = 4240708892UI
    Public Const PROFILE_AURORA_4_1_0 As UInteger = 2353235662UI
    Public Const PROFILE_AURORA_4_1_1 As UInteger = 2370013281UI
    Public Const PROFILE_AURORA_4_1_1_PREMERGE As UInteger = 3803469215UI
    Public Const PROFILE_DEXHAND_0_2_2 As UInteger = 2943553531UI
    Public Const PROFILE_DEXHAND_0_2_4 As UInteger = 3044219245UI
    Public Const PROFILE_DHX_0_0_2 As UInteger = 1420821209UI
    Public Const PROFILE_DYNALINK_GR1_0_0_0 As UInteger = 1436029982UI
    Public Const PROFILE_DYNALINK_GR2_0_0_0 As UInteger = 1218649427UI
    Public Const PROFILE_DYNALINK_M4_0_0_0 As UInteger = 1017925311UI
    Public Const PROFILE_DYNALINK_N1_4_0_0 As UInteger = 3786196247UI
    Public Const PROFILE_FSA_CPP_2_0_0_2 As UInteger = 1514622335UI
    Public Const PROFILE_FSA_CPP_3_0_0_15 As UInteger = 411255628UI
    Public Const PROFILE_FSA_0_1_1 As UInteger = 578879137UI
    Public Const PROFILE_FSA_0_2_4 As UInteger = 3668693491UI
    Public Const PROFILE_FSA_0_2_6 As UInteger = 3702248729UI
    Public Const PROFILE_FSA_0_2_7 As UInteger = 3685471110UI
    Public Const PROFILE_FSA_0_2_8 As UInteger = 3870024919UI
    Public Const PROFILE_FSA_0_2_9 As UInteger = 3853247300UI
    Public Const PROFILE_FSA_0_3_1 As UInteger = 4174293867UI
    Public Const PROFILE_FSA_0_3_10 As UInteger = 139968577UI
    Public Const PROFILE_FSA_0_3_11 As UInteger = 123190958UI
    Public Const PROFILE_FSA_0_3_12 As UInteger = 106413339UI
    Public Const PROFILE_FSA_0_3_13 As UInteger = 89635720UI
    Public Const PROFILE_FSA_0_3_14 As UInteger = 207079053UI
    Public Const PROFILE_FSA_0_3_15 As UInteger = 190301434UI
    Public Const PROFILE_FSA_0_3_16 As UInteger = 173523815UI
    Public Const PROFILE_FSA_0_3_17 As UInteger = 156746196UI
    Public Const PROFILE_FSA_0_3_2 As UInteger = 4191071486UI
    Public Const PROFILE_FSA_0_3_3 As UInteger = 4207849105UI
    Public Const PROFILE_FSA_0_3_6 As UInteger = 4258181962UI
    Public Const PROFILE_FSA_0_3_7 As UInteger = 4274959581UI
    Public Const PROFILE_FSA_0_3_8 As UInteger = 4023295296UI
    Public Const PROFILE_FSA_0_3_9 As UInteger = 4040072915UI
    Public Const PROFILE_GRX_CLIENT_0_1_0 As UInteger = 2637727115UI
    Public Const PROFILE_GRX_CLIENT_0_1_1 As UInteger = 2620949496UI
    Public Const PROFILE_GRX_CLIENT_0_1_1_RC_3 As UInteger = 3537502543UI
    Public Const PROFILE_GRX_CLIENT_0_1_1_RC_6 As UInteger = 3453614448UI
    Public Const PROFILE_GRX_CLIENT_0_1_2 As UInteger = 2671282353UI
    Public Const PROFILE_GRX_CLIENT_0_1_3 As UInteger = 2654504734UI
    Public Const PROFILE_GRX_CLIENT_0_1_4 As UInteger = 2704837591UI
    Public Const PROFILE_GRX_CLIENT_0_1_5 As UInteger = 2688059972UI
    Public Const PROFILE_GRX_CLIENT_0_2_0_DEVEL As UInteger = 2570195493UI
    Public Const PROFILE_GRX_CLIENT_0_2_0_MAIN As UInteger = 4250951320UI
    Public Const PROFILE_GRX_CLIENT_0_2_0A1 As UInteger = 2055065136UI
    Public Const PROFILE_GRX_CLIENT_0_2_0A3 As UInteger = 2088620374UI
    Public Const PROFILE_GRX_CLIENT_0_2_0A4 As UInteger = 2138953231UI
    Public Const PROFILE_GRX_CLIENT_0_2_0A5 As UInteger = 2122175612UI
    Public Const PROFILE_GRX_CLIENT_0_2_0A6 As UInteger = 2172508469UI
    Public Const PROFILE_GRX_CLIENT_0_2_0A7 As UInteger = 2155730850UI
    Public Const PROFILE_GRX_CLIENT_0_2_0A8 As UInteger = 2206063707UI
    Public Const PROFILE_GRX_DDS_0_1_0B0 As UInteger = 89502285UI
    Public Const PROFILE_GRX_DDS_0_1_2B0 As UInteger = 3666791687UI
    Public Const PROFILE_GRX_DDS_0_1_3B0 As UInteger = 3818782136UI
    Public Const PROFILE_GRX_DDS_0_1_4B0 As UInteger = 1216222561UI
    Public Const PROFILE_GRX_DDS_0_1_5B0 As UInteger = 3795812666UI
    Public Const PROFILE_GRX_DDS_0_1_6B0 As UInteger = 2645976731UI
    Public Const PROFILE_GRX_DDS_0_1_7B0 As UInteger = 660877708UI
    Public Const PROFILE_GRX_DDS_0_1_8B0 As UInteger = 2353285429UI
    Public Const PROFILE_GRX_DDS_0_1_9B0 As UInteger = 627565646UI
    Public Const PROFILE_GRX_DDS_0_2_1A0 As UInteger = 2549930728UI
    Public Const PROFILE_GRX_DDS_0_2_2A0 As UInteger = 1206630649UI
    Public Const PROFILE_GRX_DDS_0_2_3A0 As UInteger = 986543986UI
    Public Const PROFILE_GRX_DDS_0_2_3B0 As UInteger = 885731177UI
    Public Const PROFILE_GRX_DDS_0_2_4A0 As UInteger = 1643297115UI
    Public Const PROFILE_GRX_DDS_0_2_4B0 As UInteger = 3488290752UI
    Public Const PROFILE_GRX_DDS_0_2_5_DEV1 As UInteger = 3026990059UI
    Public Const PROFILE_GRX_DDS_0_2_5B0 As UInteger = 1178422479UI
    Public Const PROFILE_GRX_DDS_0_2_6_DEV1 As UInteger = 3331445604UI
    Public Const PROFILE_GRX_DDS_0_2_6_DEV2 As UInteger = 3381778461UI
    Public Const PROFILE_GRX_DDS_0_2_6B0 As UInteger = 2328258414UI
    Public Const PROFILE_GRX_DDS_0_2_7A0 As UInteger = 2007358942UI
    Public Const PROFILE_GRX_DDS_0_2_7B0 As UInteger = 1906546133UI
    Public Const PROFILE_GRX_DDS_0_2_8_DEV1 As UInteger = 962966290UI
    Public Const PROFILE_GRX_DDS_0_2_8A0 As UInteger = 2622535367UI
    Public Const PROFILE_GRX_DDS_0_2_8B0 As UInteger = 172561708UI
    Public Const PROFILE_GRX_DEPLOY_0_0_0 As UInteger = 1209231448UI
    Public Const PROFILE_NOETIC_0_0_0 As UInteger = 2478883527UI
    Public Const PROFILE_NOETIC_0_0_0_FEATURE_STAND As UInteger = 3090560993UI
    Public Const PROFILE_ROCS_1_1_3 As UInteger = 2261680913UI
    Public Const PROFILE_ROCS_1_1_4 As UInteger = 2278458532UI
    Public Const PROFILE_ROCS_1_2_0 As UInteger = 341653109UI
    Public Const PROFILE_ROCS_1_2_1 As UInteger = 324875490UI
    Public Const PROFILE_ROCS_1_2_2 As UInteger = 308097871UI
    Public Const PROFILE_ROCS_1_2_3 As UInteger = 291320252UI
    Public Const PROFILE_ROCS_1_2_4 As UInteger = 274542633UI
    Public Const PROFILE_ROCS_1_2_6 As UInteger = 240987395UI
    Public Const PROFILE_ROCS_1_2_7 As UInteger = 224209776UI
    Public Const PROFILE_ROCS_1_2_8 As UInteger = 475874061UI
    Public Const PROFILE_ROCS_1_3_0 As UInteger = 2910900622UI
    Public Const PROFILE_ROCS_1_3_1 As UInteger = 2927678241UI
    Public Const PROFILE_ROCS_1_3_10 As UInteger = 3318498243UI
    Public Const PROFILE_ROCS_1_3_11 As UInteger = 3301720624UI
    Public Const PROFILE_ROCS_1_3_2 As UInteger = 2877345384UI
    Public Const PROFILE_ROCS_1_3_3 As UInteger = 2894123003UI
    Public Const PROFILE_ROCS_1_3_4 As UInteger = 2978011098UI
    Public Const PROFILE_ROCS_1_3_5 As UInteger = 2994788717UI
    Public Const PROFILE_ROCS_1_3_6 As UInteger = 2944455860UI
    Public Const PROFILE_ROCS_1_3_7 As UInteger = 2961233479UI
    Public Const PROFILE_ROCS_1_3_8 As UInteger = 2776679670UI
    Public Const PROFILE_ROCS_1_3_9 As UInteger = 2793457289UI
    Public Const PROFILE_WEBOTS_0_0_1 As UInteger = 2437704512UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE_RESULT As UInteger = 55612778UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND As UInteger = 266683178UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_LEASERESULT As UInteger = 291363906UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES_RESULT As UInteger = 330320585UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODEENTRY As UInteger = 365132990UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND_RESULT As UInteger = 439292324UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTMATCHSTATUS As UInteger = 533032029UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND_RESULT As UInteger = 576723152UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_MESSAGEHEADER As UInteger = 769455799UI
    Public Const WIRE_TYPE_FOURIER_BRIDGE_MSG_RESULT As UInteger = 869664793UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE_RESULT As UInteger = 995209720UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA As UInteger = 1180376929UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES As UInteger = 1188020143UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANSTATEENTRY As UInteger = 1201726192UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA As UInteger = 1260248895UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE As UInteger = 1520577427UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND As UInteger = 1602578552UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE As UInteger = 1616528380UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_ROBOTINFO As UInteger = 1764886989UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLLERPARAM As UInteger = 1799113704UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA_RESULT As UInteger = 1983510070UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATEENTRY As UInteger = 2112844464UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_STATEINFO As UInteger = 2245434116UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE As UInteger = 2283311854UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPSTATE As UInteger = 2375212114UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANCOMMAND As UInteger = 2486149816UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE As UInteger = 2565791024UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND_RESULT As UInteger = 2728161305UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_OPERATIONRESULT As UInteger = 2734410941UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND As UInteger = 2788916863UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE_RESULT As UInteger = 2954359500UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND As UInteger = 3088926404UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA_RESULT As UInteger = 3236017369UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_GROUPOVERRIDEPARAM As UInteger = 3236428031UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTSTATUS As UInteger = 3326552388UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND_RESULT As UInteger = 3355762774UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_CONNECTIONOPTIONS As UInteger = 3577675531UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_LEASEOPTION As UInteger = 3627151910UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_AUTHORITYRESOURCESTATUS As UInteger = 4017605162UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE_RESULT As UInteger = 4069950077UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA_RESULT As UInteger = 4158059459UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_JOINTCOMMAND As UInteger = 4186617398UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPCOMMAND As UInteger = 4189478350UI
    Public Const WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA As UInteger = 4255332106UI
    Public Const WIRE_TYPE_FOURIER_BRIDGE_MSG_ARGUMENTS As UInteger = 4294830324UI
    Public Const CONST_FOURIER_FSMSTATE_PASSIVE As Integer = 0
    Public Const CONST_FOURIER_FSMSTATE_PD_STAND As Integer = 1
    Public Const CONST_FOURIER_FSMSTATE_WALK As Integer = 2
    Public Const CONST_FOURIER_FSMSTATE_RL_LOCOMOTION As Integer = 10
    Public Const CONST_FOURIER_UPPERBODYMODE_IDLE As Integer = 0
    Public Const CONST_FOURIER_UPPERBODYMODE_ACTUATED As Integer = 1
    Public Const CONST_FOURIER_HANDSIDE_LEFT As Integer = 0
    Public Const CONST_FOURIER_HANDSIDE_RIGHT As Integer = 1
    Public Const CONST_FOURIER_CONTROLMODE_TORQUE As Integer = 0
    Public Const CONST_FOURIER_CONTROLMODE_VELOCITY As Integer = 1
    Public Const CONST_FOURIER_CONTROLMODE_POSITION As Integer = 2
    Public Const CONST_FOURIER_CONTROLMODE_PD_IMPEDANCE As Integer = 3
    Public Const CONST_FOURIER_AURORASTATUS_OK As Integer = 0

    Private Function OfficialRecordChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",fourier_aurora/msg/AuroraState,fourier_aurora/msg/AuroraState_Result,fourier_aurora/msg/AuthorityResourceStatus,fourier_aurora/msg/BaseData,fourier_aurora/msg/BaseData_Result,fourier_aurora/msg/CartesianCommand,fourier_aurora/msg/CartesianStateEntry,fourier_aurora/msg/ConnectionOptions,fourier_aurora/msg/ContactData,fourier_aurora/msg/ContactData_Result,fourier_aurora/msg/ControlGroupCommand,fourier_aurora/msg/ControlGroupCommand_Result,fourier_aurora/msg/ControlGroupState,fourier_aurora/msg/ControlGroupStateEntry,fourier_aurora/msg/ControlGroupState_Result,fourier_aurora/msg/ControllerParam,fourier_aurora/msg/EndpointMatchStatus,fourier_aurora/msg/EndpointStatus,fourier_aurora/msg/ErrorCodeEntry,fourier_aurora/msg/ErrorCodes,fourier_aurora/msg/ErrorCodes_Result,fourier_aurora/msg/EstimatorData,fourier_aurora/msg/EstimatorData_Result,fourier_aurora/msg/GroupOverrideParam,fourier_aurora/msg/JointCommand,fourier_aurora/msg/LeaseOption,fourier_aurora/msg/LeaseResult,fourier_aurora/msg/MessageHeader,fourier_aurora/msg/MotionCommand,fourier_aurora/msg/MotionCommand_Result,fourier_aurora/msg/MotionState,fourier_aurora/msg/MotionState_Result,fourier_aurora/msg/MotorConfigurationCommand,fourier_aurora/msg/MotorConfigurationCommand_Result,fourier_aurora/msg/MotorConfigurationGroupCommand,fourier_aurora/msg/MotorConfigurationGroupState,fourier_aurora/msg/MotorConfigurationState,fourier_aurora/msg/MotorConfigurationState_Result,fourier_aurora/msg/OperationResult,fourier_aurora/msg/RobotInfo,fourier_aurora/msg/StateInfo,fourier_aurora/msg/SubControllerCommand,fourier_aurora/msg/SubControllerCommand_Result,fourier_bridge/msg/Arguments,fourier_bridge/msg/Result,"
            Case Else: Return ""
        End Select
    End Function

    Private Function RouteChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",/aurora_state,/base_data_pub,/contact_data_pub,/dds/aurora_state,/dds/base_data_pub,/dds/contact_data_pub,/fourier_aurora_client/AuroraClient/get_base_data,/fourier_aurora_client/AuroraClient/get_cartesian_state,/fourier_aurora_client/AuroraClient/get_contact_data,/fourier_aurora_client/AuroraClient/get_fsm_state,/fourier_aurora_client/AuroraClient/get_group_state,/fourier_aurora_client/AuroraClient/close,/fourier_aurora_client/AuroraClient/set_fsm_state,/fourier_aurora_client/AuroraClient/set_joint_positions,/fourier_aurora_client/AuroraClient/set_motor_cfg,/fourier_aurora_client/AuroraClient/set_stand_pose,"
            Case Else: Return ""
        End Select
    End Function

    Private Function FeedbackRouteChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",/aurora_state,/base_data_pub,/contact_data_pub,/dds/aurora_state,/dds/base_data_pub,/dds/contact_data_pub,"
            Case Else: Return ""
        End Select
    End Function

    Private Function CommandRouteChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",/fourier_aurora_client/AuroraClient/get_base_data,/fourier_aurora_client/AuroraClient/get_cartesian_state,/fourier_aurora_client/AuroraClient/get_contact_data,/fourier_aurora_client/AuroraClient/get_fsm_state,/fourier_aurora_client/AuroraClient/get_group_state,/fourier_aurora_client/AuroraClient/close,/fourier_aurora_client/AuroraClient/set_fsm_state,/fourier_aurora_client/AuroraClient/set_joint_positions,/fourier_aurora_client/AuroraClient/set_motor_cfg,/fourier_aurora_client/AuroraClient/set_stand_pose,"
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

    <DllImport("wros_platform", EntryPoint:="wros_plat_fourier_version")>
    Public Function RawVersion() As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_fourier_profile")>
    Public Function RawProfile() As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_fourier_wire_decode")>
    Public Function RawDecode(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_fourier_wire_encode")>
    Public Function RawEncode(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_fourier_feedback_submit")>
    Public Function RawFeedbackSubmit(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_fourier_feedback_take")>
    Public Function RawFeedbackTake(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_fourier_command_submit")>
    Public Function RawCommandSubmit(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_fourier_command_result")>
    Public Function RawCommandResult(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function

    Public Function SampleObservation() As VbObservationRecord
        Dim rec As New VbObservationRecord()
        rec.Timestamp = 4294967302L
        rec.Q = CDbl(-0.125)
        rec.QDot = CDbl(0.5)
        rec.LfTouch = CDbl(0.25)
        rec.RfTouch = CDbl(0.75)
        Return rec
    End Function

    Public Function DecodeObservation(ByVal data As Byte()) As VbObservationRecord
        If data Is Nothing Then Return Nothing
        Dim rec As New VbObservationRecord()
        data = DirectCast(data.Clone(), Byte())
        rec.Wire = data
        Dim bits As ULong = 0UL
        Dim raw As Byte()
        If Not UwRosV2VbObs.ProjectAt(data, data.Length, 2, 0, 0, bits, rec.Positions(0)) Then Return Nothing
        raw = BitConverter.GetBytes(bits)
        rec.Timestamp = BitConverter.ToInt64(raw, 0)
        If Not UwRosV2VbObs.ProjectAt(data, data.Length, 2, 2, 1, bits, rec.Positions(1)) Then Return Nothing
        raw = BitConverter.GetBytes(bits)
        rec.Q = BitConverter.ToDouble(raw, 0)
        If Not UwRosV2VbObs.ProjectAt(data, data.Length, 2, 3, 1, bits, rec.Positions(2)) Then Return Nothing
        raw = BitConverter.GetBytes(bits)
        rec.QDot = BitConverter.ToDouble(raw, 0)
        If Not UwRosV2VbObs.ProjectAt(data, data.Length, 2, 7, 0, bits, rec.Positions(3)) Then Return Nothing
        raw = BitConverter.GetBytes(bits)
        rec.LfTouch = BitConverter.ToDouble(raw, 0)
        If Not UwRosV2VbObs.ProjectAt(data, data.Length, 2, 8, 0, bits, rec.Positions(4)) Then Return Nothing
        raw = BitConverter.GetBytes(bits)
        rec.RfTouch = BitConverter.ToDouble(raw, 0)
        Return rec
    End Function

    Public Function EncodeObservation(ByVal rec As VbObservationRecord, ByVal dst As Byte()) As Integer
        If rec Is Nothing Then Return -1
        Dim baseFrame As Byte() = If(rec.Wire, UwRosV2VbObs.SampleFrame())
        If rec Is Nothing OrElse dst Is Nothing OrElse dst.Length < baseFrame.Length Then Return -1
        Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length)
        Dim fb As Byte()
        Dim at0 As Integer = If(rec.Wire Is Nothing, 8, rec.Positions(0))
        fb = BitConverter.GetBytes(rec.Timestamp)
        If BitConverter.IsLittleEndian Then Array.Reverse(fb)
        Array.Copy(fb, 0, dst, at0, 8)
        Dim at1 As Integer = If(rec.Wire Is Nothing, 28, rec.Positions(1))
        fb = BitConverter.GetBytes(rec.Q)
        If BitConverter.IsLittleEndian Then Array.Reverse(fb)
        Array.Copy(fb, 0, dst, at1, 8)
        Dim at2 As Integer = If(rec.Wire Is Nothing, 44, rec.Positions(2))
        fb = BitConverter.GetBytes(rec.QDot)
        If BitConverter.IsLittleEndian Then Array.Reverse(fb)
        Array.Copy(fb, 0, dst, at2, 8)
        Dim at3 As Integer = If(rec.Wire Is Nothing, 132, rec.Positions(3))
        fb = BitConverter.GetBytes(rec.LfTouch)
        If BitConverter.IsLittleEndian Then Array.Reverse(fb)
        Array.Copy(fb, 0, dst, at3, 8)
        Dim at4 As Integer = If(rec.Wire Is Nothing, 140, rec.Positions(4))
        fb = BitConverter.GetBytes(rec.RfTouch)
        If BitConverter.IsLittleEndian Then Array.Reverse(fb)
        Array.Copy(fb, 0, dst, at4, 8)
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
    Public Const DomainDof As Integer = 32
    Public Const DomainControlHz As Integer = 500
    Public Const FOURIER_FSM_PASSIVE As Integer = 0
    Public Const FOURIER_FSM_STAND_UP As Integer = 1
    Public Const FOURIER_FSM_WALK As Integer = 2
    Public Const FOURIER_FSM_RL_CONTROL As Integer = 10
    Public Const FOURIER_PD_LOW_LEVEL As Integer = 1
    Public Const FOURIER_HAND_LEFT As Integer = 0
    Public Const FOURIER_HAND_RIGHT As Integer = 1
    Public Const FOURIER_UPPER_ACTIVE As Integer = 1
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
            Case 0: Return ",AuroraClient::Init,AuroraClient::SetFsmState,AuroraClient::GetFsmState,AuroraClient::SetVelocityCommand,AuroraClient::SetJointPosition,AuroraClient::SetJointPd,AuroraClient::SetUpperBodyMode,AuroraClient::GetJointPosition,AuroraClient::GetJointVelocity,AuroraClient::GetJointEffort,AuroraClient::GetBaseRpy,AuroraClient::GetBaseOmega,AuroraClient::SetDexHand,AuroraClient::GetDexHandState,AuroraClient::Close,AuroraClient::GetBatteryState,"
            Case Else: Return ""
        End Select
    End Function
    Private Function NativeGroupChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",fourier_aurora,lcm_wire,"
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

Public Class FourierFsmStateCmd
    Public Const Magic As Integer = 1464995073
    Public FsmStateCode As Integer
    Public UpperModeCode As Integer
    Public VxCmdMmS As Integer
    Public VyawMradS As Integer
    Public SafetyStandBit As Integer
    Public Shared Function Sample() As FourierFsmStateCmd
        Dim r As New FourierFsmStateCmd()
        r.FsmStateCode = 2
        r.UpperModeCode = 1
        r.VxCmdMmS = 500
        r.VyawMradS = 0
        r.SafetyStandBit = 1
        Return r
    End Function
    Public Function Validate() As Boolean
        If FsmStateCode < 0 OrElse FsmStateCode > 12 Then Return False
        If UpperModeCode < 0 OrElse UpperModeCode > 4 Then Return False
        If VxCmdMmS < -1500 OrElse VxCmdMmS > 2000 Then Return False
        If VyawMradS < -1500 OrElse VyawMradS > 1500 Then Return False
        If SafetyStandBit < 0 OrElse SafetyStandBit > 1 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, FsmStateCode)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, UpperModeCode)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, VxCmdMmS)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, VyawMradS)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, SafetyStandBit)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As FourierFsmStateCmd
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New FourierFsmStateCmd()
        r.FsmStateCode = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.UpperModeCode = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.VxCmdMmS = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.VyawMradS = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.SafetyStandBit = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class FourierWholeBodyPdCmd
    Public Const Magic As Integer = 1464995074
    Public BodySegmentCode As Integer
    Public JointIndex As Integer
    Public QDesMrad As Integer
    Public DqDesMradS As Integer
    Public KpGainMilli As Integer
    Public Shared Function Sample() As FourierWholeBodyPdCmd
        Dim r As New FourierWholeBodyPdCmd()
        r.BodySegmentCode = 0
        r.JointIndex = 5
        r.QDesMrad = 250
        r.DqDesMradS = 400
        r.KpGainMilli = 120000
        Return r
    End Function
    Public Function Validate() As Boolean
        If BodySegmentCode < 0 OrElse BodySegmentCode > 4 Then Return False
        If JointIndex < 0 OrElse JointIndex > 31 Then Return False
        If QDesMrad < -3142 OrElse QDesMrad > 3142 Then Return False
        If DqDesMradS < -8000 OrElse DqDesMradS > 8000 Then Return False
        If KpGainMilli < 0 OrElse KpGainMilli > 600000 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, BodySegmentCode)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, JointIndex)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, QDesMrad)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, DqDesMradS)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, KpGainMilli)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As FourierWholeBodyPdCmd
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New FourierWholeBodyPdCmd()
        r.BodySegmentCode = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.JointIndex = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.QDesMrad = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.DqDesMradS = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.KpGainMilli = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class FourierDexHandCmd
    Public Const Magic As Integer = 1464995075
    Public HandSideCode As Integer
    Public FingerIdx As Integer
    Public AnglePermille As Integer
    Public ForceCapMn As Integer
    Public SpeedPermille As Integer
    Public Shared Function Sample() As FourierDexHandCmd
        Dim r As New FourierDexHandCmd()
        r.HandSideCode = 1
        r.FingerIdx = 0
        r.AnglePermille = 650
        r.ForceCapMn = 6000
        r.SpeedPermille = 500
        Return r
    End Function
    Public Function Validate() As Boolean
        If HandSideCode < 0 OrElse HandSideCode > 1 Then Return False
        If FingerIdx < 0 OrElse FingerIdx > 5 Then Return False
        If AnglePermille < 0 OrElse AnglePermille > 1000 Then Return False
        If ForceCapMn < 200 OrElse ForceCapMn > 20000 Then Return False
        If SpeedPermille < 10 OrElse SpeedPermille > 1000 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, HandSideCode)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, FingerIdx)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, AnglePermille)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, ForceCapMn)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, SpeedPermille)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As FourierDexHandCmd
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New FourierDexHandCmd()
        r.HandSideCode = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.FingerIdx = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.AnglePermille = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.ForceCapMn = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.SpeedPermille = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class FourierAuroraTelemetry
    Public Const Magic As Integer = 1464995076
    Public FsmStateCode As Integer
    Public BaseVxMmS As Integer
    Public JointQMrad As Integer
    Public ImuPitchMrad As Integer
    Public BattSocPct As Integer
    Public Shared Function Sample() As FourierAuroraTelemetry
        Dim r As New FourierAuroraTelemetry()
        r.FsmStateCode = 2
        r.BaseVxMmS = 495
        r.JointQMrad = 248
        r.ImuPitchMrad = 15
        r.BattSocPct = 91
        Return r
    End Function
    Public Function Validate() As Boolean
        If FsmStateCode < 0 OrElse FsmStateCode > 12 Then Return False
        If BaseVxMmS < -2000 OrElse BaseVxMmS > 2500 Then Return False
        If JointQMrad < -3142 OrElse JointQMrad > 3142 Then Return False
        If ImuPitchMrad < -1570 OrElse ImuPitchMrad > 1570 Then Return False
        If BattSocPct < 0 OrElse BattSocPct > 100 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, FsmStateCode)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, BaseVxMmS)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, JointQMrad)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, ImuPitchMrad)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, BattSocPct)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As FourierAuroraTelemetry
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New FourierAuroraTelemetry()
        r.FsmStateCode = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.BaseVxMmS = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.JointQMrad = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.ImuPitchMrad = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.BattSocPct = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class FourierFsmLifecycleClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function SetAuroraFsmState(ByVal cmd As FourierFsmStateCmd, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI
        Dim wire(23) As Byte
        If cmd.Encode(wire) <> 24 Then Return 22UI
        Dim seq As ULong = NextSeq
        NextSeq += 1UL
        Return Client.SubmitCommandSeq(seq, wire, dst, written)
    End Function
End Class

Public Class FourierWholeBodyPdClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function SetJointPdCommand(ByVal cmd As FourierWholeBodyPdCmd, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI
        Dim wire(23) As Byte
        If cmd.Encode(wire) <> 24 Then Return 22UI
        Dim seq As ULong = NextSeq
        NextSeq += 1UL
        Return Client.SubmitCommandSeq(seq, wire, dst, written)
    End Function
End Class

Public Class FourierDexHandClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function SetDexHandFingers(ByVal cmd As FourierDexHandCmd, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI
        Dim wire(23) As Byte
        If cmd.Encode(wire) <> 24 Then Return 22UI
        Dim seq As ULong = NextSeq
        NextSeq += 1UL
        Return Client.SubmitCommandSeq(seq, wire, dst, written)
    End Function
End Class

Public Class FourierAuroraTelemetryClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function DecodeAuroraState(ByVal cmd As FourierAuroraTelemetry, ByVal dst As Byte(), ByRef written As Integer) As UInteger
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
