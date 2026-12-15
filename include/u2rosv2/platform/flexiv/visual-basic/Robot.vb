Option Strict On
Imports System
Imports System.Runtime.InteropServices

Public Class VbObservationRecord
    Friend Wire As Byte()
    Friend Positions(1) As Integer
    Public Pin As Byte
    Public State As Boolean
End Class

Public Module UwRosV2VbRobot
    Public Const ExtensionModule As String = "uwvm_ros_v2.platform_extension.flexiv.v1"
    Public Const DefaultVersion As UInteger = 131328UI
    Public Const DefaultProfileId As UInteger = 4005340290UI
    Public Const HasProfile As Boolean = True
    Public Const HasRt As Boolean = False
    Public Const BigEndianCdrFlag As ULong = 1UL << 32
    Public Const RmwBufferFlag As ULong = 1UL << 33
    Public Const ProfileCount As Integer = 38
    Public Const WireTypeCount As Integer = 80
    Public Const OfficialRecordCount As Integer = 80
    Public Const OfficialConstantCount As Integer = 34
    Public Const RouteCount As Integer = 4915
    Public Const RouteSampleCount As Integer = 16
    Public Const FeedbackRouteCount As Integer = 977
    Public Const CommandRouteCount As Integer = 3938
    Public Const RtOpCount As Integer = 0
    Public Const NativeMethodCount As Integer = 55
    Public Const PROFILE_FOXY_HEAD_0_9_0 As UInteger = 1266375369UI
    Public Const PROFILE_FOXY_0_6_0 As UInteger = 1190304571UI
    Public Const PROFILE_FOXY_0_6_1 As UInteger = 1173526952UI
    Public Const PROFILE_FOXY_0_7_0 As UInteger = 1612016852UI
    Public Const PROFILE_FOXY_0_8_0 As UInteger = 3464912213UI
    Public Const PROFILE_FOXY_0_9_0 As UInteger = 3886624494UI
    Public Const PROFILE_HUMBLE_V1_HEAD_1_9_4 As UInteger = 1920793017UI
    Public Const PROFILE_HUMBLE_0_10_0 As UInteger = 2516920271UI
    Public Const PROFILE_HUMBLE_0_8_0 As UInteger = 1324895238UI
    Public Const PROFILE_HUMBLE_0_9_1 As UInteger = 3570721210UI
    Public Const PROFILE_HUMBLE_1_4_0 As UInteger = 1633839325UI
    Public Const PROFILE_HUMBLE_1_5_0 As UInteger = 1508325206UI
    Public Const PROFILE_HUMBLE_1_5_1 As UInteger = 1525102825UI
    Public Const PROFILE_HUMBLE_1_6_0 As UInteger = 3066256519UI
    Public Const PROFILE_HUMBLE_1_7_0 As UInteger = 2956307872UI
    Public Const PROFILE_HUMBLE_1_8_0 As UInteger = 353748297UI
    Public Const PROFILE_HUMBLE_1_9_0 As UInteger = 775460578UI
    Public Const PROFILE_HUMBLE_1_9_1 As UInteger = 792238197UI
    Public Const PROFILE_HUMBLE_1_9_3 As UInteger = 758682959UI
    Public Const PROFILE_HUMBLE_1_9_4 As UInteger = 708350102UI
    Public Const PROFILE_HUMBLE_2_0_0 As UInteger = 3154917560UI
    Public Const PROFILE_HUMBLE_2_1_0 As UInteger = 585670047UI
    Public Const PROFILE_JAZZY_V1_HEAD_1_9_4 As UInteger = 2661580080UI
    Public Const PROFILE_JAZZY_1_8_0 As UInteger = 3577699592UI
    Public Const PROFILE_JAZZY_1_9_0 As UInteger = 998109487UI
    Public Const PROFILE_JAZZY_1_9_1 As UInteger = 981331868UI
    Public Const PROFILE_JAZZY_1_9_3 As UInteger = 1014887106UI
    Public Const PROFILE_JAZZY_1_9_4 As UInteger = 930999011UI
    Public Const PROFILE_JAZZY_2_0_0 As UInteger = 1436092777UI
    Public Const PROFILE_JAZZY_2_1_0 As UInteger = 4005340290UI
    Public Const PROFILE_LYRICAL_V1_HEAD_1_9_4 As UInteger = 84290UI
    Public Const PROFILE_LYRICAL_1_9_4 As UInteger = 373838385UI
    Public Const PROFILE_MAIN_HEAD_0_10_0 As UInteger = 284276998UI
    Public Const PROFILE_NOETIC_0_10_0 As UInteger = 3574946932UI
    Public Const PROFILE_NOETIC_0_6_1 As UInteger = 1762553342UI
    Public Const PROFILE_NOETIC_0_7_0 As UInteger = 53611178UI
    Public Const PROFILE_NOETIC_0_8_0 As UInteger = 2634148287UI
    Public Const PROFILE_NOETIC_0_9_0 As UInteger = 3055860568UI
    Public Const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS As UInteger = 120001644UI
    Public Const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT As UInteger = 190631043UI
    Public Const WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_SENDGOAL_RESPONSE As UInteger = 197772519UI
    Public Const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE As UInteger = 233314272UI
    Public Const WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_FEEDBACKMESSAGE As UInteger = 278190254UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 As UInteger = 330273489UI
    Public Const WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND As UInteger = 386927652UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED As UInteger = 400168000UI
    Public Const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL As UInteger = 406361709UI
    Public Const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE As UInteger = 444847766UI
    Public Const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE As UInteger = 504552599UI
    Public Const WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GETRESULT_REQUEST As UInteger = 584285883UI
    Public Const WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_SENDGOAL_REQUEST As UInteger = 619031929UI
    Public Const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE As UInteger = 674125851UI
    Public Const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE As UInteger = 856739846UI
    Public Const WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_RESULT As UInteger = 946705105UI
    Public Const WIRE_TYPE_FLEXIV_RDK_SRV_INVOKE_REQUEST As UInteger = 953873090UI
    Public Const WIRE_TYPE_FLEXIV_RDK_MSG_JOINTTORQUECOMMAND As UInteger = 962767339UI
    Public Const WIRE_TYPE_STD_MSGS_MSG_HEADER As UInteger = 1051438685UI
    Public Const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST As UInteger = 1082430533UI
    Public Const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE As UInteger = 1127843338UI
    Public Const WIRE_TYPE_FLEXIV_RDK_MSG_ROBOTSTATE As UInteger = 1358283133UI
    Public Const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE As UInteger = 1385888647UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE As UInteger = 1403995258UI
    Public Const WIRE_TYPE_FLEXIV_MSGS_MSG_ROBOTSTATES As UInteger = 1457557399UI
    Public Const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY As UInteger = 1468727807UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT As UInteger = 1571244019UI
    Public Const WIRE_TYPE_FLEXIV_RDK_MSG_CARTESIANCOMMAND As UInteger = 1733319775UI
    Public Const WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GETRESULT_RESPONSE As UInteger = 1788634425UI
    Public Const WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GETRESULT_REQUEST As UInteger = 1797818901UI
    Public Const WIRE_TYPE_FLEXIV_RDK_MSG_JOINTPOSITIONCOMMANDS As UInteger = 1860562381UI
    Public Const WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_RESULT As UInteger = 1896446479UI
    Public Const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT As UInteger = 2062206021UI
    Public Const WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION As UInteger = 2076999440UI
    Public Const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST As UInteger = 2078656193UI
    Public Const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT As UInteger = 2159287147UI
    Public Const WIRE_TYPE_FLEXIV_RDK_MSG_ROBOTSTATES As UInteger = 2162092298UI
    Public Const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST As UInteger = 2164356777UI
    Public Const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY As UInteger = 2170580265UI
    Public Const WIRE_TYPE_FLEXIV_MSGS_MSG_MODE As UInteger = 2190926896UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH As UInteger = 2294980202UI
    Public Const WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_FEEDBACKMESSAGE As UInteger = 2338475580UI
    Public Const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK As UInteger = 2443909577UI
    Public Const WIRE_TYPE_FLEXIV_RDK_MSG_JOINTPOSITIONCOMMAND As UInteger = 2454548332UI
    Public Const WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST As UInteger = 2478991880UI
    Public Const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST As UInteger = 2481692989UI
    Public Const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE As UInteger = 2612483939UI
    Public Const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL As UInteger = 2709551861UI
    Public Const WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GETRESULT_RESPONSE As UInteger = 2710083051UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST As UInteger = 2728878210UI
    Public Const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME As UInteger = 2749373673UI
    Public Const WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_SENDGOAL_RESPONSE As UInteger = 2792403301UI
    Public Const WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE As UInteger = 2793640100UI
    Public Const WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GOAL As UInteger = 2814043129UI
    Public Const WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE As UInteger = 2818941008UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED As UInteger = 2848275800UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED As UInteger = 2868157576UI
    Public Const WIRE_TYPE_STD_MSGS_MSG_BOOL As UInteger = 2889004680UI
    Public Const WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_FEEDBACK As UInteger = 2896592893UI
    Public Const WIRE_TYPE_FLEXIV_MSGS_MSG_JOINTPOSVEL As UInteger = 2917857312UI
    Public Const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST As UInteger = 2975255862UI
    Public Const WIRE_TYPE_FLEXIV_MSGS_MSG_DIGITAL As UInteger = 3018271517UI
    Public Const WIRE_TYPE_FLEXIV_RDK_SRV_INVOKE_RESPONSE As UInteger = 3423280686UI
    Public Const WIRE_TYPE_FLEXIV_RDK_MSG_CARTESIANCOMMANDS As UInteger = 3481344324UI
    Public Const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE As UInteger = 3490289368UI
    Public Const WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GOAL As UInteger = 3495628699UI
    Public Const WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE As UInteger = 3505427558UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION As UInteger = 3542516987UI
    Public Const WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO As UInteger = 3610239674UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM As UInteger = 3634546013UI
    Public Const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE As UInteger = 3637406015UI
    Public Const WIRE_TYPE_FLEXIV_MSGS_MSG_GPIOSTATES As UInteger = 3644633318UI
    Public Const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY As UInteger = 3690838273UI
    Public Const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT As UInteger = 3732943991UI
    Public Const WIRE_TYPE_FLEXIV_RDK_MSG_JOINTTORQUECOMMANDS As UInteger = 3998284360UI
    Public Const WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID As UInteger = 4013926049UI
    Public Const WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_FEEDBACK As UInteger = 4103074159UI
    Public Const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK As UInteger = 4103457345UI
    Public Const WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_SENDGOAL_REQUEST As UInteger = 4120596831UI
    Public Const WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST As UInteger = 4123542794UI
    Public Const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED As Integer = 6
    Public Const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED As Integer = 1
    Public Const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED As Integer = 5
    Public Const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING As Integer = 3
    Public Const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING As Integer = 2
    Public Const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED As Integer = 4
    Public Const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN As Integer = 0
    Public Const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED As Integer = 3
    Public Const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE As Integer = 0
    Public Const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED As Integer = 1
    Public Const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID As Integer = 2
    Public Const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED As Integer = -5
    Public Const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL As Integer = -1
    Public Const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS As Integer = -2
    Public Const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP As Integer = -3
    Public Const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED As Integer = -4
    Public Const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL As Integer = 0
    Public Const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION As Integer = 5
    Public Const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION As Integer = 4
    Public Const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS As Integer = 1
    Public Const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS As Integer = 2
    Public Const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS As Integer = 3
    Public Const CONST_FLEXIV_MSGS_MSG_MODE_MODE_IDLE As Integer = 0
    Public Const CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_CARTESIAN_MOTION_FORCE As Integer = 9
    Public Const CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_JOINT_IMPEDANCE As Integer = 3
    Public Const CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_JOINT_POSITION As Integer = 5
    Public Const CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_PLAN_EXECUTION As Integer = 6
    Public Const CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_PRIMITIVE_EXECUTION As Integer = 7
    Public Const CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_SUPER_PRIMITIVE As Integer = 10
    Public Const CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_CARTESIAN_MOTION_FORCE As Integer = 8
    Public Const CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_IMPEDANCE As Integer = 2
    Public Const CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_POSITION As Integer = 4
    Public Const CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_TORQUE As Integer = 1
    Public Const CONST_FLEXIV_MSGS_MSG_MODE_MODE_UNKNOWN As Integer = -1

    Private Function OfficialRecordChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/action/GripperCommand_Feedback,control_msgs/action/GripperCommand_FeedbackMessage,control_msgs/action/GripperCommand_GetResult_Request,control_msgs/action/GripperCommand_GetResult_Response,control_msgs/action/GripperCommand_Goal,control_msgs/action/GripperCommand_Result,control_msgs/action/GripperCommand_SendGoal_Request,control_msgs/action/GripperCommand_SendGoal_Response,control_msgs/msg/GripperCommand,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,control_msgs/msg/JointTrajectoryControllerState,control_msgs/srv/QueryTrajectoryState_Request,control_msgs/srv/QueryTrajectoryState_Response,flexiv_msgs/action/Grasp_Feedback,flexiv_msgs/action/Grasp_FeedbackMessage,flexiv_msgs/action/Grasp_GetResult_Request,flexiv_msgs/action/Grasp_GetResult_Response,flexiv_msgs/action/Grasp_Goal,flexiv_msgs/action/Grasp_Result,flexiv_msgs/action/Grasp_SendGoal_Request,flexiv_msgs/action/Grasp_SendGoal_Response,flexiv_msgs/action/Move_Feedback,flexiv_msgs/action/Move_FeedbackMessage,flexiv_msgs/action/Move_GetResult_Request,flexiv_msgs/action/Move_GetResult_Response,flexiv_msgs/action/Move_Goal,"
            Case 1: Return ",flexiv_msgs/action/Move_Result,flexiv_msgs/action/Move_SendGoal_Request,flexiv_msgs/action/Move_SendGoal_Response,flexiv_msgs/msg/Digital,flexiv_msgs/msg/GPIOStates,flexiv_msgs/msg/JointPosVel,flexiv_msgs/msg/Mode,flexiv_msgs/msg/RobotStates,flexiv_rdk/msg/CartesianCommand,flexiv_rdk/msg/CartesianCommands,flexiv_rdk/msg/JointPositionCommand,flexiv_rdk/msg/JointPositionCommands,flexiv_rdk/msg/JointTorqueCommand,flexiv_rdk/msg/JointTorqueCommands,flexiv_rdk/msg/RobotState,flexiv_rdk/msg/RobotStates,flexiv_rdk/srv/Invoke_Request,flexiv_rdk/srv/Invoke_Response,geometry_msgs/msg/Point,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseStamped,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistStamped,geometry_msgs/msg/Vector3,geometry_msgs/msg/Wrench,geometry_msgs/msg/WrenchStamped,sensor_msgs/msg/JointState,std_msgs/msg/Bool,std_msgs/msg/Header,std_srvs/srv/Trigger_Request,std_srvs/srv/Trigger_Response,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,"
            Case Else: Return ""
        End Select
    End Function

    Private Function RouteChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",/dynamic_joint_states,/external_wrench_in_base_broadcaster/external_wrench_in_base,/external_wrench_in_tcp_broadcaster/external_wrench_in_tcp,/force_torque_sensor_broadcaster/wrench,/joint_states,/rdk/getRobotStates,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rdk/Gripper/getGripperStates,/rdk/Gripper/grasp,/rdk/Gripper/move,/rdk/Gripper/stop,/rdk/Model/getCoriolisForce,"
            Case Else: Return ""
        End Select
    End Function

    Private Function FeedbackRouteChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",/dynamic_joint_states,/external_wrench_in_base_broadcaster/external_wrench_in_base,/external_wrench_in_tcp_broadcaster/external_wrench_in_tcp,/force_torque_sensor_broadcaster/wrench,/joint_states,/rdk/getRobotStates,"
            Case Else: Return ""
        End Select
    End Function

    Private Function CommandRouteChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rdk/Gripper/getGripperStates,/rdk/Gripper/grasp,/rdk/Gripper/move,/rdk/Gripper/stop,/rdk/Model/getCoriolisForce,"
            Case Else: Return ""
        End Select
    End Function

    Public Function HasOfficialRecord(ByVal name As String) As Boolean
        If String.IsNullOrEmpty(name) OrElse name.IndexOf(","c) >= 0 Then Return False
        Dim needle As String = "," & name & ","
        For i As Integer = 0 To 1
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

    <DllImport("wros_platform", EntryPoint:="wros_plat_flexiv_version")>
    Public Function RawVersion() As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_flexiv_profile")>
    Public Function RawProfile() As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_flexiv_wire_decode")>
    Public Function RawDecode(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_flexiv_wire_encode")>
    Public Function RawEncode(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_flexiv_feedback_submit")>
    Public Function RawFeedbackSubmit(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_flexiv_feedback_take")>
    Public Function RawFeedbackTake(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_flexiv_command_submit")>
    Public Function RawCommandSubmit(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_flexiv_command_result")>
    Public Function RawCommandResult(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function

    Public Function SampleObservation() As VbObservationRecord
        Dim rec As New VbObservationRecord()
        rec.Pin = CByte(6)
        rec.State = True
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
        rec.Pin = raw(0)
        If Not UwRosV2VbObs.ProjectAt(data, data.Length, 1, 1, 0, bits, rec.Positions(1)) Then Return Nothing
        raw = BitConverter.GetBytes(bits)
        rec.State = (raw(0) <> 0)
        Return rec
    End Function

    Public Function EncodeObservation(ByVal rec As VbObservationRecord, ByVal dst As Byte()) As Integer
        If rec Is Nothing Then Return -1
        Dim baseFrame As Byte() = If(rec.Wire, UwRosV2VbObs.SampleFrame())
        If rec Is Nothing OrElse dst Is Nothing OrElse dst.Length < baseFrame.Length Then Return -1
        Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length)
        Dim fb As Byte()
        Dim at0 As Integer = If(rec.Wire Is Nothing, 4, rec.Positions(0))
        dst(at0) = rec.Pin
        Dim at1 As Integer = If(rec.Wire Is Nothing, 5, rec.Positions(1))
        dst(at1) = If(rec.State, CByte(1), CByte(0))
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
    Public Const DomainDof As Integer = 7
    Public Const DomainControlHz As Integer = 1000
    Public Const FLEXIV_MODE_IDLE As Integer = 0
    Public Const FLEXIV_MODE_RT_JOINT_POSITION As Integer = 1
    Public Const FLEXIV_MODE_RT_JOINT_TORQUE As Integer = 2
    Public Const FLEXIV_MODE_NRT_CARTESIAN As Integer = 4
    Public Const FLEXIV_MODE_NRT_PLAN_EXEC As Integer = 5
    Public Const FLEXIV_GRIPPER_MOVE As Integer = 1
    Public Const FLEXIV_GRIPPER_GRASP As Integer = 2
    Public Const FLEXIV_FAULT_NONE As Integer = 0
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
    Public Const MujocoNu As Integer = 7
    Public Const MujocoDirectSteps As Integer = 128
    Private Function NativeMethodChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",Gripper.getGripperStates,Gripper.grasp,Gripper.move,Gripper.stop,Model.getCoriolisForce,Model.getCoriolisMatrix,Model.getGravityForce,Model.getJacobian,Model.getJacobianDot,Model.getMassMatrix,Model.reload,Model.update,Robot.clearFault,Robot.connect,Robot.disconnect,Robot.enable,Robot.executePlan,Robot.executePrimitive,Robot.getGlobalVariables,Robot.getMode,Robot.getPlanInfo,Robot.getPlanNameList,Robot.getPrimitiveStates,Robot.info,Robot.isBusy,Robot.isConnected,Robot.isEnablingButtonPressed,Robot.isEstopReleased,Robot.isFault,Robot.isOperational,Robot.isRecoveryState,Robot.isStopped,Robot.pausePlan,Robot.readDigitalInput,Robot.resetCartesianStiffness,Robot.resetMaxContactWrench,Robot.resetNullSpacePosture,Robot.runAutoRecovery,Robot.sendCartesianMotionForce,Robot.sendJointPosition,Robot.setCartesianStiffness,Robot.setForceControlAxis,Robot.setForceControlFrame,Robot.setGlobalVariables,Robot.setMaxContactWrench,Robot.setMode,Robot.setNullSpacePosture,Robot.setPassiveForceControl,Robot.stop,Robot.switchTcp,Robot.writeDigitalOutput,getRobotStates,streamCartesianMotionForce,streamJointPosition,streamJointTorque,"
            Case Else: Return ""
        End Select
    End Function
    Private Function NativeGroupChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",flexiv_rdk,"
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

Public Class FlexivOperationalModeCmd
    Public Const Magic As Integer = 1464994817
    Public RdkModeCode As Integer
    Public EnableDriveBit As Integer
    Public ClearFaultBit As Integer
    Public PlanIndexId As Integer
    Public WatchdogMs As Integer
    Public Shared Function Sample() As FlexivOperationalModeCmd
        Dim r As New FlexivOperationalModeCmd()
        r.RdkModeCode = 2
        r.EnableDriveBit = 1
        r.ClearFaultBit = 1
        r.PlanIndexId = 0
        r.WatchdogMs = 100
        Return r
    End Function
    Public Function Validate() As Boolean
        If RdkModeCode < 0 OrElse RdkModeCode > 7 Then Return False
        If EnableDriveBit < 0 OrElse EnableDriveBit > 1 Then Return False
        If ClearFaultBit < 0 OrElse ClearFaultBit > 1 Then Return False
        If PlanIndexId < 0 OrElse PlanIndexId > 255 Then Return False
        If WatchdogMs < 1 OrElse WatchdogMs > 2000 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, RdkModeCode)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, EnableDriveBit)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, ClearFaultBit)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, PlanIndexId)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, WatchdogMs)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As FlexivOperationalModeCmd
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New FlexivOperationalModeCmd()
        r.RdkModeCode = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.EnableDriveBit = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.ClearFaultBit = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.PlanIndexId = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.WatchdogMs = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class FlexivRtJointTorqueCmd
    Public Const Magic As Integer = 1464994818
    Public ControlModeCode As Integer
    Public AxisIndex As Integer
    Public PosQMrad As Integer
    Public TorqueMnm As Integer
    Public MaxVelMradS As Integer
    Public Shared Function Sample() As FlexivRtJointTorqueCmd
        Dim r As New FlexivRtJointTorqueCmd()
        r.ControlModeCode = 2
        r.AxisIndex = 3
        r.PosQMrad = 400
        r.TorqueMnm = 6500
        r.MaxVelMradS = 1500
        Return r
    End Function
    Public Function Validate() As Boolean
        If ControlModeCode < 1 OrElse ControlModeCode > 3 Then Return False
        If AxisIndex < 0 OrElse AxisIndex > 6 Then Return False
        If PosQMrad < -3142 OrElse PosQMrad > 3142 Then Return False
        If TorqueMnm < -120000 OrElse TorqueMnm > 120000 Then Return False
        If MaxVelMradS < 50 OrElse MaxVelMradS > 4000 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, ControlModeCode)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, AxisIndex)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, PosQMrad)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, TorqueMnm)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, MaxVelMradS)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As FlexivRtJointTorqueCmd
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New FlexivRtJointTorqueCmd()
        r.ControlModeCode = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.AxisIndex = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.PosQMrad = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.TorqueMnm = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.MaxVelMradS = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class FlexivCartesianImpedanceCmd
    Public Const Magic As Integer = 1464994819
    Public GripperOpCode As Integer
    Public WidthUm As Integer
    Public ForceLimitMn As Integer
    Public TransStiffNM As Integer
    Public DoPortMask As Integer
    Public Shared Function Sample() As FlexivCartesianImpedanceCmd
        Dim r As New FlexivCartesianImpedanceCmd()
        r.GripperOpCode = 2
        r.WidthUm = 42000
        r.ForceLimitMn = 25000
        r.TransStiffNM = 2500
        r.DoPortMask = 1
        Return r
    End Function
    Public Function Validate() As Boolean
        If GripperOpCode < 0 OrElse GripperOpCode > 3 Then Return False
        If WidthUm < 0 OrElse WidthUm > 100000 Then Return False
        If ForceLimitMn < 1000 OrElse ForceLimitMn > 60000 Then Return False
        If TransStiffNM < 100 OrElse TransStiffNM > 10000 Then Return False
        If DoPortMask < 0 OrElse DoPortMask > 65535 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, GripperOpCode)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, WidthUm)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, ForceLimitMn)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, TransStiffNM)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, DoPortMask)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As FlexivCartesianImpedanceCmd
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New FlexivCartesianImpedanceCmd()
        r.GripperOpCode = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.WidthUm = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.ForceLimitMn = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.TransStiffNM = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.DoPortMask = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class FlexivRobotStatesTelemetry
    Public Const Magic As Integer = 1464994820
    Public RdkModeCode As Integer
    Public FaultStateBit As Integer
    Public JointQMrad As Integer
    Public ExtForceMn As Integer
    Public DigitalInMask As Integer
    Public Shared Function Sample() As FlexivRobotStatesTelemetry
        Dim r As New FlexivRobotStatesTelemetry()
        r.RdkModeCode = 2
        r.FaultStateBit = 0
        r.JointQMrad = 398
        r.ExtForceMn = 1250
        r.DigitalInMask = 5
        Return r
    End Function
    Public Function Validate() As Boolean
        If RdkModeCode < 0 OrElse RdkModeCode > 7 Then Return False
        If FaultStateBit < 0 OrElse FaultStateBit > 1 Then Return False
        If JointQMrad < -3142 OrElse JointQMrad > 3142 Then Return False
        If ExtForceMn < -200000 OrElse ExtForceMn > 200000 Then Return False
        If DigitalInMask < 0 OrElse DigitalInMask > 65535 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, RdkModeCode)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, FaultStateBit)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, JointQMrad)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, ExtForceMn)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, DigitalInMask)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As FlexivRobotStatesTelemetry
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New FlexivRobotStatesTelemetry()
        r.RdkModeCode = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.FaultStateBit = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.JointQMrad = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.ExtForceMn = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.DigitalInMask = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class FlexivModeLifecycleClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function EnableAndSetRdkMode(ByVal cmd As FlexivOperationalModeCmd, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI
        Dim wire(23) As Byte
        If cmd.Encode(wire) <> 24 Then Return 22UI
        Dim seq As ULong = NextSeq
        NextSeq += 1UL
        Return Client.SubmitCommandSeq(seq, wire, dst, written)
    End Function
End Class

Public Class FlexivRtTorqueMotionClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function StreamJointTorqueCommand(ByVal cmd As FlexivRtJointTorqueCmd, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI
        Dim wire(23) As Byte
        If cmd.Encode(wire) <> 24 Then Return 22UI
        Dim seq As ULong = NextSeq
        NextSeq += 1UL
        Return Client.SubmitCommandSeq(seq, wire, dst, written)
    End Function
End Class

Public Class FlexivCartesianGripperClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function SetCartesianStiffnessAndGripper(ByVal cmd As FlexivCartesianImpedanceCmd, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI
        Dim wire(23) As Byte
        If cmd.Encode(wire) <> 24 Then Return 22UI
        Dim seq As ULong = NextSeq
        NextSeq += 1UL
        Return Client.SubmitCommandSeq(seq, wire, dst, written)
    End Function
End Class

Public Class FlexivRobotStatesClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function DecodeRobotStatesAndDigitalIo(ByVal cmd As FlexivRobotStatesTelemetry, ByVal dst As Byte(), ByRef written As Integer) As UInteger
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
