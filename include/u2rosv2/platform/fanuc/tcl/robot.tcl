if {![namespace exists ::uwrosv2_obs]} {
    source [file join [file dirname [info script]] observation.tcl]
}
namespace eval ::uwrosv2_robot {
    variable extension_module "uwvm_ros_v2.platform_extension.fanuc.v1"
    variable default_version 132352
    variable default_profile_id 1130163310
    variable has_profile 1
    variable has_rt 0
    variable profile_count 28
    variable wire_type_count 151
    variable official_record_count 151
    variable official_constant_count 102
    variable route_count 1274
    variable route_sample_count 16
    variable feedback_route_count 449
    variable command_route_count 825
    variable rt_op_count 0
    variable native_method_count 65
    variable operations [list \
        [list fanuc.version] \
        [list fanuc.profile] \
        [list fanuc.wire.decode] \
        [list fanuc.wire.encode] \
        [list fanuc.feedback.submit] \
        [list fanuc.feedback.take] \
        [list fanuc.command.submit] \
        [list fanuc.command.result] \
    ]
    variable sample_frame [list 0 1 0 0 0 0 32 192 0 0 0 0 0 0 4 65 0 0 0 0 0 0 0 0 0 0 0 190 2 0 0 0]
    variable record_fields [list {force_x 0 0 4 4 0 {0 0 32 192}} {force_z 2 0 12 4 0 {0 0 4 65}} {moment_z 5 0 24 4 0 {0 0 0 190}} {fs_type 6 0 28 4 0 {2 0 0 0}}]
    array set profiles {
        PROFILE_GROOVY_0_1_0 2064046720 PROFILE_HUMBLE_1_0_0 2366703953 PROFILE_HUMBLE_1_0_1 2349926334 PROFILE_HUMBLE_1_0_2 2333148715
        PROFILE_HUMBLE_1_0_3 2316371096 PROFILE_HUMBLE_1_0_4 2433814429 PROFILE_HUMBLE_1_1_0 640984170 PROFILE_HUMBLE_1_1_1 657761789
        PROFILE_HUMBLE_1_2_0 3793898267 PROFILE_HUMBLE_1_2_1 3777120648 PROFILE_HUMBLE_1_2_2 3827453505 PROFILE_HUMBLE_1_2_3 3810675886
        PROFILE_HUMBLE_1_3_0 2068178484 PROFILE_HUMBLE_1_4_0 1633839325 PROFILE_HUMBLE_1_5_0 1508325206 PROFILE_HUMBLE_1_6_0 3066256519
        PROFILE_HUMBLE_1_7_0 2956307872 PROFILE_HYDRO_0_3_2 835905910 PROFILE_INDIGO_0_5_0 159277864 PROFILE_JAZZY_2_0_0 1436092777
        PROFILE_JAZZY_2_1_0 4005340290 PROFILE_JAZZY_2_2_0 2878852563 PROFILE_JAZZY_2_3_0 3290222252 PROFILE_JAZZY_2_4_0 708451029
        PROFILE_JAZZY_2_5_0 1130163310 PROFILE_KINETIC_0_5_1 2777073044 PROFILE_MELODIC_0_5_1 2169937686 PROFILE_NOETIC_0_6_0 1779330961
    }
    array set wire_types {
        WIRE_TYPE_FANUC_MSGS_MSG_NUMREGCMD 7549850 WIRE_TYPE_FANUC_STREAM_MSG_STOPPACKET 4217298 WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADVALUE_RESPONSE 76365647 WIRE_TYPE_RMI_MSGS_SRV_ADDMOTIONINSTRUCTION_RESPONSE 91557056
        WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADCOMP_RESPONSE 98146261 WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS 120001644 WIRE_TYPE_STD_MSGS_MSG_INT32 122833988 WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADID_REQUEST 128706345
        WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADVALUE_REQUEST 188206925 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT 190631043 WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADVALUE_RESPONSE 203924403 WIRE_TYPE_FANUC_STREAM_MSG_CONTROLLERCAPABILITYPACKET 309950424
        WIRE_TYPE_FANUC_MSGS_MSG_FORCESENSOR 327343621 WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 330273489 WIRE_TYPE_FANUC_STREAM_MSG_THRESHOLDPACKET 360963097 WIRE_TYPE_FANUC_MSGS_SRV_CFGFORCESENSOR_RESPONSE 364947643
        WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE 444847766 WIRE_TYPE_FANUC_MSGS_SRV_GETUTOOLDATA_REQUEST 468073363 WIRE_TYPE_FANUC_MSGS_SRV_GETNUMREG_REQUEST 510452556 WIRE_TYPE_RMI_MSGS_SRV_ADDWAITDIN_REQUEST 555678950
        WIRE_TYPE_FANUC_MSGS_SRV_SETBOOLIO_REQUEST 597069742 WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADCOMP_REQUEST 597920491 WIRE_TYPE_FANUC_MSGS_SRV_SETANALOGIO_RESPONSE 610618826 WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIOSTATE 629255185
        WIRE_TYPE_FANUC_MSGS_MSG_NUMREGSTATE 629370855 WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEUTOOL_RESPONSE 657640201 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE 674125851 WIRE_TYPE_FANUC_MSGS_SRV_GETANALOGIO_REQUEST 694009218
        WIRE_TYPE_FANUC_MSGS_MSG_ROBOTSTATUSEXT 726096617 WIRE_TYPE_FANUC_MSGS_SRV_SETPOSREG_RESPONSE 759866790 WIRE_TYPE_FANUC_MSGS_SRV_GETANALOGIO_RESPONSE 828454894 WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE 856739846
        WIRE_TYPE_FANUC_MSGS_MSG_CONNECTIONSTATUS 874311890 WIRE_TYPE_FANUC_MSGS_SRV_CFGFORCESENSOR_REQUEST 881556581 WIRE_TYPE_FANUC_MSGS_SRV_SETNUMREG_RESPONSE 950062172 WIRE_TYPE_RMI_MSGS_MSG_COMMANDOPTIONS 1010178396
        WIRE_TYPE_STD_MSGS_MSG_HEADER 1051438685 WIRE_TYPE_RMI_MSGS_SRV_ADDSETUTOOL_REQUEST 1059825103 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST 1082430533 WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE 1127843338
        WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEUTOOL_RESPONSE 1146895861 WIRE_TYPE_FANUC_MSGS_SRV_RESET_REQUEST 1218254545 WIRE_TYPE_FANUC_STREAM_MSG_STARTPACKET 1218665202 WIRE_TYPE_RMI_MSGS_MSG_CALLPARAM 1258377254
        WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY 1303890382 WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE 1385888647 WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEDATA_RESPONSE 1393132770 WIRE_TYPE_FANUC_MSGS_MSG_IOCMD 1454616436
        WIRE_TYPE_FANUC_MSGS_SRV_SETGROUPIO_RESPONSE 1466235283 WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY 1468727807 WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEDATA_REQUEST 1480773790 WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADCOMP_REQUEST 1489170575
        WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADCOMP_RESPONSE 1491160425 WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEUTOOL_REQUEST 1600041227 WIRE_TYPE_RMI_MSGS_SRV_ADDCALL_RESPONSE 1699882006 WIRE_TYPE_RMI_MSGS_MSG_JOINT 1711735479
        WIRE_TYPE_RMI_MSGS_SRV_ADDSETUFRAME_RESPONSE 1728292410 WIRE_TYPE_FANUC_MSGS_MSG_NUMREG 1748400066 WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADID_RESPONSE 1772975811 WIRE_TYPE_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS 1776930149
        WIRE_TYPE_FANUC_MSGS_MSG_BOOLIO 1798212948 WIRE_TYPE_FANUC_MSGS_SRV_SETGROUPIO_REQUEST 1819070637 WIRE_TYPE_FANUC_STREAM_MSG_ROBOTSTATUSPACKET 1831910208 WIRE_TYPE_RMI_MSGS_SRV_ADDMOTIONINSTRUCTION_REQUEST 1904241964
        WIRE_TYPE_FANUC_MSGS_SRV_GETUTOOLDATA_RESPONSE 1970869057 WIRE_TYPE_FANUC_MSGS_SRV_READERROR_RESPONSE 1992671492 WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION 2007778622 WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEDATA_RESPONSE 2054636750
        WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT 2062206021 WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEDATA_REQUEST 2066363106 WIRE_TYPE_FANUC_MSGS_SRV_SETNUMREG_REQUEST 2076120976 WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION 2076999440
        WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST 2078656193 WIRE_TYPE_FANUC_MSGS_MSG_IOTYPE 2148974604 WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY 2170580265 WIRE_TYPE_FANUC_MSGS_MSG_ROBOTSTATUS 2192752418
        WIRE_TYPE_FANUC_STREAM_MSG_ROBOTTHRESHOLDPACKET 2193604909 WIRE_TYPE_FANUC_MSGS_SRV_SETUTOOLDATA_REQUEST 2215336735 WIRE_TYPE_FANUC_MSGS_SRV_GETTCPSPEED_REQUEST 2216444508 WIRE_TYPE_FANUC_MSGS_SRV_READERROR_REQUEST 2220681192
        WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH 2294980202 WIRE_TYPE_RMI_MSGS_SRV_ADDCALL_REQUEST 2320868730 WIRE_TYPE_FANUC_MSGS_SRV_SETPOSREG_REQUEST 2372619850 WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADVALUE_REQUEST 2419850257
        WIRE_TYPE_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_RESPONSE 2427441892 WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST 2478991880 WIRE_TYPE_FANUC_MSGS_MSG_COLLABORATIVESPEEDSCALING 2498559081 WIRE_TYPE_RMI_MSGS_SRV_ADDSETPAYLOAD_RESPONSE 2561557520
        WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADID_RESPONSE 2623665687 WIRE_TYPE_RMI_MSGS_SRV_ADDWAITDIN_RESPONSE 2662755642 WIRE_TYPE_FANUC_MSGS_SRV_GETTCPSPEED_RESPONSE 2692536560 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL 2709551861
        WIRE_TYPE_FANUC_MSGS_SRV_GETBOOLIO_RESPONSE 2726697022 WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST 2728878210 WIRE_TYPE_RMI_MSGS_SRV_ADDSETPAYLOAD_REQUEST 2738983420 WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME 2749373673
        WIRE_TYPE_FANUC_MSGS_MSG_IOSTATE 2750721497 WIRE_TYPE_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST 2790603592 WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE 2793640100 WIRE_TYPE_RMI_MSGS_SRV_ADDSETUTOOL_RESPONSE 2796348693
        WIRE_TYPE_RMI_MSGS_SRV_ADDSETUFRAME_REQUEST 2802089958 WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE 2818941008 WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEUTOOL_REQUEST 2821907503 WIRE_TYPE_RMI_MSGS_MSG_COMMAND 2832082930
        WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED 2868157576 WIRE_TYPE_FANUC_MSGS_SRV_SETUTOOLDATA_RESPONSE 2891020581 WIRE_TYPE_RMI_MSGS_MSG_CARTESIAN 2917943325 WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONFIGRESULTPACKET 2918260762
        WIRE_TYPE_RMI_MSGS_MSG_SPEEDTYPE 2926392392 WIRE_TYPE_FANUC_MSGS_SRV_SETGENOVERRIDE_RESPONSE 2969017396 WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST 2975255862 WIRE_TYPE_RMI_MSGS_SRV_CALLCOMMAND_RESPONSE 2982272796
        WIRE_TYPE_FANUC_MSGS_SRV_GETPOSREG_RESPONSE 3013927690 WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIO 3018025292 WIRE_TYPE_FANUC_MSGS_SRV_GETGROUPIO_RESPONSE 3035031639 WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT 3073711352
        WIRE_TYPE_FANUC_STREAM_MSG_COMMANDPACKET 3181249567 WIRE_TYPE_RMI_MSGS_MSG_MOTIONTYPE 3206014239 WIRE_TYPE_RMI_MSGS_MSG_TERMTYPE 3258959983 WIRE_TYPE_FANUC_MSGS_MSG_FRAME 3415778373
        WIRE_TYPE_FANUC_MSGS_SRV_RESET_RESPONSE 3450461199 WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONFIGPACKET 3467115303 WIRE_TYPE_FANUC_STREAM_MSG_CONTROLLERCAPABILITYRESULTPACKET 3473914469 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE 3490289368
        WIRE_TYPE_FANUC_MSGS_SRV_SETGENOVERRIDE_REQUEST 3513960664 WIRE_TYPE_RMI_MSGS_SRV_ADDWAITTIME_REQUEST 3524519714 WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION 3542516987 WIRE_TYPE_RMI_MSGS_MSG_REPRESENTATION 3581477712
        WIRE_TYPE_FANUC_MSGS_SRV_SETBOOLIO_RESPONSE 3584878322 WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO 3610239674 WIRE_TYPE_FANUC_MSGS_SRV_GETNUMREG_RESPONSE 3622615904 WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM 3634546013
        WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE 3637406015 WIRE_TYPE_RMI_MSGS_SRV_CALLCOMMAND_REQUEST 3685928272 WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY 3690838273 WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT 3732943991
        WIRE_TYPE_FANUC_MSGS_SRV_GETCARTESIANPOSITION_REQUEST 3840958099 WIRE_TYPE_FANUC_MSGS_MSG_RMISTATUS 3864657474 WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADID_REQUEST 3964687389 WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONTROLCONFIG 3987074524
        WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID 4013926049 WIRE_TYPE_FANUC_MSGS_SRV_GETBOOLIO_REQUEST 4022790034 WIRE_TYPE_FANUC_MSGS_SRV_GETCARTESIANPOSITION_RESPONSE 4033752129 WIRE_TYPE_FANUC_MSGS_SRV_SETANALOGIO_REQUEST 4063221494
        WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIOCMD 4066166876 WIRE_TYPE_FANUC_MSGS_SRV_GETPOSREG_REQUEST 4077657142 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK 4103457345 WIRE_TYPE_FANUC_MSGS_SRV_GETGROUPIO_REQUEST 4130791273
        WIRE_TYPE_FANUC_STREAM_MSG_FORCESENSORCONFIGPACKET 4133314337 WIRE_TYPE_RMI_MSGS_SRV_ADDWAITTIME_RESPONSE 4226210830 WIRE_TYPE_FANUC_STREAM_MSG_V3ROBOTSTATUSPACKET 4271244445
    }
    variable official_records [list \
        "action_msgs/msg/GoalInfo" \
        "action_msgs/msg/GoalStatus" \
        "action_msgs/msg/GoalStatusArray" \
        "action_msgs/srv/CancelGoal_Request" \
        "action_msgs/srv/CancelGoal_Response" \
        "builtin_interfaces/msg/Duration" \
        "builtin_interfaces/msg/Time" \
        "control_msgs/action/FollowJointTrajectory_Feedback" \
        "control_msgs/action/FollowJointTrajectory_FeedbackMessage" \
        "control_msgs/action/FollowJointTrajectory_GetResult_Request" \
        "control_msgs/action/FollowJointTrajectory_GetResult_Response" \
        "control_msgs/action/FollowJointTrajectory_Goal" \
        "control_msgs/action/FollowJointTrajectory_Result" \
        "control_msgs/action/FollowJointTrajectory_SendGoal_Request" \
        "control_msgs/action/FollowJointTrajectory_SendGoal_Response" \
        "control_msgs/msg/JointComponentTolerance" \
        "control_msgs/msg/JointTolerance" \
        "control_msgs/msg/JointTrajectoryControllerState" \
        "control_msgs/srv/QueryTrajectoryState_Request" \
        "control_msgs/srv/QueryTrajectoryState_Response" \
        "fanuc_msgs/msg/AnalogIO" \
        "fanuc_msgs/msg/AnalogIOCmd" \
        "fanuc_msgs/msg/AnalogIOState" \
        "fanuc_msgs/msg/BoolIO" \
        "fanuc_msgs/msg/CollaborativeSpeedScaling" \
        "fanuc_msgs/msg/ConnectionStatus" \
        "fanuc_msgs/msg/ForceSensor" \
        "fanuc_msgs/msg/Frame" \
        "fanuc_msgs/msg/IOCmd" \
        "fanuc_msgs/msg/IOState" \
        "fanuc_msgs/msg/IOType" \
        "fanuc_msgs/msg/NumReg" \
        "fanuc_msgs/msg/NumRegCmd" \
        "fanuc_msgs/msg/NumRegState" \
        "fanuc_msgs/msg/RMIStatus" \
        "fanuc_msgs/msg/RobotStatus" \
        "fanuc_msgs/msg/RobotStatusExt" \
        "fanuc_msgs/srv/CfgForceSensor_Request" \
        "fanuc_msgs/srv/CfgForceSensor_Response" \
        "fanuc_msgs/srv/GetAnalogIO_Request" \
        "fanuc_msgs/srv/GetAnalogIO_Response" \
        "fanuc_msgs/srv/GetBoolIO_Request" \
        "fanuc_msgs/srv/GetBoolIO_Response" \
        "fanuc_msgs/srv/GetCartesianPosition_Request" \
        "fanuc_msgs/srv/GetCartesianPosition_Response" \
        "fanuc_msgs/srv/GetGroupIO_Request" \
        "fanuc_msgs/srv/GetGroupIO_Response" \
        "fanuc_msgs/srv/GetNumReg_Request" \
        "fanuc_msgs/srv/GetNumReg_Response" \
        "fanuc_msgs/srv/GetPayloadComp_Request" \
        "fanuc_msgs/srv/GetPayloadComp_Response" \
        "fanuc_msgs/srv/GetPayloadID_Request" \
        "fanuc_msgs/srv/GetPayloadID_Response" \
        "fanuc_msgs/srv/GetPayloadValue_Request" \
        "fanuc_msgs/srv/GetPayloadValue_Response" \
        "fanuc_msgs/srv/GetPosReg_Request" \
        "fanuc_msgs/srv/GetPosReg_Response" \
        "fanuc_msgs/srv/GetTCPSpeed_Request" \
        "fanuc_msgs/srv/GetTCPSpeed_Response" \
        "fanuc_msgs/srv/GetUFrameData_Request" \
        "fanuc_msgs/srv/GetUFrameData_Response" \
        "fanuc_msgs/srv/GetUFrameUTool_Request" \
        "fanuc_msgs/srv/GetUFrameUTool_Response" \
        "fanuc_msgs/srv/GetUToolData_Request" \
        "fanuc_msgs/srv/GetUToolData_Response" \
        "fanuc_msgs/srv/ReadError_Request" \
        "fanuc_msgs/srv/ReadError_Response" \
        "fanuc_msgs/srv/Reset_Request" \
        "fanuc_msgs/srv/Reset_Response" \
        "fanuc_msgs/srv/SetAnalogIO_Request" \
        "fanuc_msgs/srv/SetAnalogIO_Response" \
        "fanuc_msgs/srv/SetBoolIO_Request" \
        "fanuc_msgs/srv/SetBoolIO_Response" \
        "fanuc_msgs/srv/SetGenOverride_Request" \
        "fanuc_msgs/srv/SetGenOverride_Response" \
        "fanuc_msgs/srv/SetGroupIO_Request" \
        "fanuc_msgs/srv/SetGroupIO_Response" \
        "fanuc_msgs/srv/SetNumReg_Request" \
        "fanuc_msgs/srv/SetNumReg_Response" \
        "fanuc_msgs/srv/SetPayloadComp_Request" \
        "fanuc_msgs/srv/SetPayloadComp_Response" \
        "fanuc_msgs/srv/SetPayloadID_Request" \
        "fanuc_msgs/srv/SetPayloadID_Response" \
        "fanuc_msgs/srv/SetPayloadValue_Request" \
        "fanuc_msgs/srv/SetPayloadValue_Response" \
        "fanuc_msgs/srv/SetPosReg_Request" \
        "fanuc_msgs/srv/SetPosReg_Response" \
        "fanuc_msgs/srv/SetUFrameData_Request" \
        "fanuc_msgs/srv/SetUFrameData_Response" \
        "fanuc_msgs/srv/SetUFrameUTool_Request" \
        "fanuc_msgs/srv/SetUFrameUTool_Response" \
        "fanuc_msgs/srv/SetUToolData_Request" \
        "fanuc_msgs/srv/SetUToolData_Response" \
        "fanuc_msgs/srv/SwitchControlState_Request" \
        "fanuc_msgs/srv/SwitchControlState_Response" \
        "fanuc_stream/msg/CommandPacket" \
        "fanuc_stream/msg/ControllerCapabilityPacket" \
        "fanuc_stream/msg/ControllerCapabilityResultPacket" \
        "fanuc_stream/msg/ForceSensorConfigPacket" \
        "fanuc_stream/msg/GPIOConfigPacket" \
        "fanuc_stream/msg/GPIOConfigResultPacket" \
        "fanuc_stream/msg/GPIOControlConfig" \
        "fanuc_stream/msg/RobotStatusPacket" \
        "fanuc_stream/msg/RobotThresholdPacket" \
        "fanuc_stream/msg/StartPacket" \
        "fanuc_stream/msg/StopPacket" \
        "fanuc_stream/msg/ThresholdPacket" \
        "fanuc_stream/msg/V3RobotStatusPacket" \
        "geometry_msgs/msg/Quaternion" \
        "geometry_msgs/msg/Transform" \
        "geometry_msgs/msg/Twist" \
        "geometry_msgs/msg/Vector3" \
        "geometry_msgs/msg/Wrench" \
        "geometry_msgs/msg/WrenchStamped" \
        "rmi_msgs/msg/CallParam" \
        "rmi_msgs/msg/Cartesian" \
        "rmi_msgs/msg/Command" \
        "rmi_msgs/msg/CommandOptions" \
        "rmi_msgs/msg/Joint" \
        "rmi_msgs/msg/MotionInstructionOptions" \
        "rmi_msgs/msg/MotionType" \
        "rmi_msgs/msg/Representation" \
        "rmi_msgs/msg/SpeedType" \
        "rmi_msgs/msg/TermType" \
        "rmi_msgs/srv/AddCall_Request" \
        "rmi_msgs/srv/AddCall_Response" \
        "rmi_msgs/srv/AddMotionInstruction_Request" \
        "rmi_msgs/srv/AddMotionInstruction_Response" \
        "rmi_msgs/srv/AddSetPayload_Request" \
        "rmi_msgs/srv/AddSetPayload_Response" \
        "rmi_msgs/srv/AddSetUFrame_Request" \
        "rmi_msgs/srv/AddSetUFrame_Response" \
        "rmi_msgs/srv/AddSetUTool_Request" \
        "rmi_msgs/srv/AddSetUTool_Response" \
        "rmi_msgs/srv/AddWaitDIN_Request" \
        "rmi_msgs/srv/AddWaitDIN_Response" \
        "rmi_msgs/srv/AddWaitTime_Request" \
        "rmi_msgs/srv/AddWaitTime_Response" \
        "rmi_msgs/srv/CallCommand_Request" \
        "rmi_msgs/srv/CallCommand_Response" \
        "sensor_msgs/msg/JointState" \
        "std_msgs/msg/Float64MultiArray" \
        "std_msgs/msg/Header" \
        "std_msgs/msg/Int32" \
        "std_msgs/msg/MultiArrayDimension" \
        "std_msgs/msg/MultiArrayLayout" \
        "trajectory_msgs/msg/JointTrajectory" \
        "trajectory_msgs/msg/JointTrajectoryPoint" \
        "trajectory_msgs/msg/MultiDOFJointTrajectory" \
        "trajectory_msgs/msg/MultiDOFJointTrajectoryPoint" \
        "unique_identifier_msgs/msg/UUID" \
    ]
    variable routes [list \
        "/feedback_states" \
        "/joint_states" \
        "/joint_trajectory_action/feedback" \
        "/joint_trajectory_action/result" \
        "/joint_trajectory_action/status" \
        "/robot_status" \
        "/fanuc_gpio_controller/get_analog_io" \
        "/fanuc_gpio_controller/get_bool_io" \
        "/fanuc_gpio_controller/get_group_io" \
        "/fanuc_gpio_controller/get_num_reg" \
        "/joint_trajectory_controller/follow_joint_trajectory/_action/get_result" \
        "/joint_path_command" \
        "/stop_motion" \
        "/joint_path_command" \
        "/joint_trajectory_action/cancel" \
        "/joint_trajectory_action/goal" \
    ]
    array set official_constants {
        CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED 6
        CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED 1
        CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED 5
        CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING 3
        CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING 2
        CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED 4
        CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN 0
        CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED 3
        CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE 0
        CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED 1
        CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID 2
        CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED -5
        CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL -1
        CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS -2
        CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP -3
        CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED -4
        CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL 0
        CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION 5
        CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION 4
        CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS 1
        CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS 2
        CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS 3
        CONST_FANUC_MSGS_MSG_IOTYPE_AI "AI"
        CONST_FANUC_MSGS_MSG_IOTYPE_AO "AO"
        CONST_FANUC_MSGS_MSG_IOTYPE_DI "DI"
        CONST_FANUC_MSGS_MSG_IOTYPE_DO "DO"
        CONST_FANUC_MSGS_MSG_IOTYPE_F "F"
        CONST_FANUC_MSGS_MSG_IOTYPE_GI "GI"
        CONST_FANUC_MSGS_MSG_IOTYPE_GO "GO"
        CONST_FANUC_MSGS_MSG_IOTYPE_M "M"
        CONST_FANUC_MSGS_MSG_IOTYPE_RI "RI"
        CONST_FANUC_MSGS_MSG_IOTYPE_RO "RO"
        CONST_FANUC_MSGS_MSG_IOTYPE_SI "SI"
        CONST_FANUC_MSGS_MSG_IOTYPE_SO "SO"
        CONST_FANUC_MSGS_MSG_IOTYPE_UI "UI"
        CONST_FANUC_MSGS_MSG_IOTYPE_UO "UO"
        CONST_FANUC_MSGS_MSG_IOTYPE_WI "WI"
        CONST_FANUC_MSGS_MSG_IOTYPE_WO "WO"
        CONST_FANUC_MSGS_MSG_IOTYPE_WSI "WSI"
        CONST_FANUC_MSGS_MSG_IOTYPE_WSO "WSO"
        CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_DSBL 3
        CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_ESCP 4
        CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_NONE 0
        CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_SAFE 1
        CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_STOP 2
        CONST_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST_START 1
        CONST_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST_STOP 0
        CONST_RMI_MSGS_MSG_CALLPARAM_AR "AR"
        CONST_RMI_MSGS_MSG_CALLPARAM_FLOAT "FLOAT"
        CONST_RMI_MSGS_MSG_CALLPARAM_INT "INT"
        CONST_RMI_MSGS_MSG_CALLPARAM_INTEGER "INT"
        CONST_RMI_MSGS_MSG_CALLPARAM_P "P"
        CONST_RMI_MSGS_MSG_CALLPARAM_PR "PR"
        CONST_RMI_MSGS_MSG_CALLPARAM_R "R"
        CONST_RMI_MSGS_MSG_CALLPARAM_SR "SR"
        CONST_RMI_MSGS_MSG_CALLPARAM_STR "String"
        CONST_RMI_MSGS_MSG_CALLPARAM_STRING "String"
        CONST_RMI_MSGS_MSG_COMMAND_ABORT "ABORT"
        CONST_RMI_MSGS_MSG_COMMAND_INIT "INITIALIZE"
        CONST_RMI_MSGS_MSG_COMMAND_INITIAZLIE "INITIALIZE"
        CONST_RMI_MSGS_MSG_COMMAND_PAUSE "PAUSE"
        CONST_RMI_MSGS_MSG_COMMAND_RESUME "RESUME"
        CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_MSPIDN "MSPIDN"
        CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_MSPIUP "MSPIUP"
        CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_PSPIDN "PSPIDN"
        CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_PSPIUP "PSPIUP"
        CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_ZERODN "ZERODN"
        CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_ZEROUP "ZEROUP"
        CONST_RMI_MSGS_MSG_COMMANDOPTIONS_RTSA_OFF "OFF"
        CONST_RMI_MSGS_MSG_COMMANDOPTIONS_RTSA_ON "ON"
        CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_DB "DB"
        CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_TA "TA"
        CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_TB "TB"
        CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_DO 1
        CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_DOUT 1
        CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_RO 2
        CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_ROUT 2
        CONST_RMI_MSGS_MSG_MOTIONTYPE_C "C"
        CONST_RMI_MSGS_MSG_MOTIONTYPE_CIRCULAR "C"
        CONST_RMI_MSGS_MSG_MOTIONTYPE_J "J"
        CONST_RMI_MSGS_MSG_MOTIONTYPE_JOINT "J"
        CONST_RMI_MSGS_MSG_MOTIONTYPE_L "L"
        CONST_RMI_MSGS_MSG_MOTIONTYPE_LINEAR "L"
        CONST_RMI_MSGS_MSG_MOTIONTYPE_S "S"
        CONST_RMI_MSGS_MSG_MOTIONTYPE_SPLINE "S"
        CONST_RMI_MSGS_MSG_REPRESENTATION_C "CARTESIAN"
        CONST_RMI_MSGS_MSG_REPRESENTATION_CART "CARTESIAN"
        CONST_RMI_MSGS_MSG_REPRESENTATION_CARTESIAN "CARTESIAN"
        CONST_RMI_MSGS_MSG_REPRESENTATION_J "JOINT"
        CONST_RMI_MSGS_MSG_REPRESENTATION_JOINT "JOINT"
        CONST_RMI_MSGS_MSG_SPEEDTYPE_INCHMIN "InchMin"
        CONST_RMI_MSGS_MSG_SPEEDTYPE_MMSEC "mmSec"
        CONST_RMI_MSGS_MSG_SPEEDTYPE_MSEC "mSec"
        CONST_RMI_MSGS_MSG_SPEEDTYPE_PERCENT "Percent"
        CONST_RMI_MSGS_MSG_SPEEDTYPE_PERCENTAGE "Percent"
        CONST_RMI_MSGS_MSG_SPEEDTYPE_SEC "Time"
        CONST_RMI_MSGS_MSG_SPEEDTYPE_SECONDS "Time"
        CONST_RMI_MSGS_MSG_SPEEDTYPE_TIME "Time"
        CONST_RMI_MSGS_MSG_TERMTYPE_CD "CD"
        CONST_RMI_MSGS_MSG_TERMTYPE_CNT "CNT"
        CONST_RMI_MSGS_MSG_TERMTYPE_CR "CR"
        CONST_RMI_MSGS_MSG_TERMTYPE_FINE "FINE"
    }
    array set rt_operations {
    }
    array set route_roles {
        "/feedback_states" feedback
        "/joint_states" feedback
        "/joint_trajectory_action/feedback" feedback
        "/joint_trajectory_action/result" feedback
        "/joint_trajectory_action/status" feedback
        "/robot_status" feedback
        "/fanuc_gpio_controller/get_analog_io" command
        "/fanuc_gpio_controller/get_bool_io" command
        "/fanuc_gpio_controller/get_group_io" command
        "/fanuc_gpio_controller/get_num_reg" command
        "/joint_trajectory_controller/follow_joint_trajectory/_action/get_result" command
        "/joint_path_command" command
        "/stop_motion" command
        "/joint_trajectory_action/cancel" command
        "/joint_trajectory_action/goal" command
    }
    array set official_record_set {}
    foreach _k $official_records { set official_record_set($_k) 1 }
    array set route_set {}
    foreach _k $routes { set route_set($_k) 1 }
    proc _plat_is_u32 {v} { expr {[regexp {^(?:0|[1-9][0-9]*)$} $v] && $v <= 4294967295} }
    proc _plat_is_u64 {v} { expr {[regexp {^(?:0|[1-9][0-9]*)$} $v] && $v <= 18446744073709551615} }
    proc _plat_is_bytes {b min} { if {[catch {llength $b} len] || $len < $min} { return 0 }; foreach x $b { if {![regexp {^(?:0|[1-9][0-9]*)$} $x] || $x > 255} { return 0 } }; return 1 }
    proc has_official_record {name} { variable official_record_set; info exists official_record_set($name) }
    proc has_route {ep} { variable route_set; info exists route_set($ep) }
    proc route_role {ep} { variable route_roles; if {[info exists route_roles($ep)]} { return $route_roles($ep) }; return {} }
    proc agp_page_count {total_len page_cap} { if {![_plat_is_u64 $total_len] || $total_len == 0 || ![_plat_is_u32 $page_cap] || $page_cap == 0} { return 0 }; expr {($total_len - 1) / $page_cap + 1} }
    proc rt_op_name {tid} { variable rt_operations; if {[info exists rt_operations($tid)]} { return $rt_operations($tid) }; return {} }
    proc agp_encode_page {flags total_len page_offset payload} {
        if {![_plat_is_u32 $flags] || ![_plat_is_u64 $total_len] || ![_plat_is_u32 $page_offset] || ![_plat_is_bytes $payload 0]} { return {} }
        set plen [llength $payload]
        if {$plen > 4294967295 || ($page_offset + $plen) > $total_len} { return {} }
        set out {65 71 80 1}
        set fl [expr {$flags}]; for {set i 0} {$i < 4} {incr i} { lappend out [expr {($fl >> ($i * 8)) & 0xff}] }
        set tl [expr {$total_len}]; for {set i 0} {$i < 8} {incr i} { lappend out [expr {($tl >> ($i * 8)) & 0xff}] }
        set off [expr {$page_offset}]; for {set i 0} {$i < 4} {incr i} { lappend out [expr {($off >> ($i * 8)) & 0xff}] }
        for {set i 0} {$i < 4} {incr i} { lappend out [expr {($plen >> ($i * 8)) & 0xff}] }
        foreach b $payload { lappend out $b }
        return $out
    }
    proc agp_decode_page {frame} {
        if {![_plat_is_bytes $frame 24]} { return {} }
        set n [llength $frame]
        if {[lindex $frame 0] != 65 || [lindex $frame 1] != 71 || [lindex $frame 2] != 80 || [lindex $frame 3] != 1} { return {} }
        set fl 0; for {set i 0} {$i < 4} {incr i} { set fl [expr {$fl | ([lindex $frame [expr {4 + $i}]] << ($i * 8))}] }
        set tl 0; for {set i 0} {$i < 8} {incr i} { set tl [expr {$tl | ([lindex $frame [expr {8 + $i}]] << ($i * 8))}] }
        set off 0; for {set i 0} {$i < 4} {incr i} { set off [expr {$off | ([lindex $frame [expr {16 + $i}]] << ($i * 8))}] }
        set pl 0; for {set i 0} {$i < 4} {incr i} { set pl [expr {$pl | ([lindex $frame [expr {20 + $i}]] << ($i * 8))}] }
        if {(24 + $pl) != $n || ($off + $pl) > $tl} { return {} }
        return [list $fl $tl $off $pl [lrange $frame 24 end]]
    }

    proc sample_observation {} {
        variable record_fields
        set rec [dict create]
        foreach f $record_fields {
            lassign $f name num idx off w big smp
            dict set rec $name $smp
        }
        return $rec
    }

    proc decode_observation {data} {
        variable record_fields
        set n [llength $data]
        if {$n == 0} { return {} }
        set rec [dict create _wire $data]
        foreach f $record_fields {
            lassign $f name num idx off w big smp
            set v [::uwrosv2_obs::project_bytes $data $n 1 $num $idx loc]
            if {[llength $v] == 0} { return {} }
            dict set rec $name $v
            dict set rec _positions $name $loc
        }
        return $rec
    }

    proc encode_observation {rec} {
        variable sample_frame; variable record_fields
        set out $sample_frame
        if {[dict exists $rec _wire]} { set out [dict get $rec _wire] }
        foreach f $record_fields {
            lassign $f name num idx off w big smp
            if {[catch {dict exists $rec $name} ok] || !$ok} { return {} }
            if {[dict exists $rec _positions $name]} { lassign [dict get $rec _positions $name] off big }
            set v [dict get $rec $name]
            if {[catch {llength $v} vlen] || $vlen != $w} { return {} }
            for {set k 0} {$k < $w} {incr k} {
                set si [expr {$big ? ($w - 1 - $k) : $k}]
                lset out [expr {$off + $k}] [expr {[lindex $v $si] & 0xff}]
            }
        }
        return $out
    }

    proc encode_command_envelope {seq payload} {
        if {![_plat_is_u64 $seq] || ![_plat_is_bytes $payload 0]} { return {} }
        set out {}
        set s [expr {$seq}]
        for {set i 0} {$i < 8} {incr i} {
            lappend out [expr {($s >> ($i * 8)) & 0xff}]
        }
        foreach b $payload { lappend out $b }
        return $out
    }

    proc decode_feedback_envelope {frame} {
        if {![_plat_is_bytes $frame 8]} { return {} }
        set seq 0
        for {set i 0} {$i < 8} {incr i} {
            set b [lindex $frame $i]
            set seq [expr {$seq | ($b << ($i * 8))}]
        }
        set payload [lrange $frame 8 end]
        return [list $seq $payload]
    }

    proc version {{transport {}}} {
        variable default_version
        if {$transport ne ""} { return [uplevel #0 [list $transport "fanuc.version"]] }
        return $default_version
    }
    proc profile {{transport {}}} {
        variable has_profile; variable default_profile_id
        if {!$has_profile} { return 0 }
        if {$transport ne ""} { return [uplevel #0 [list $transport "fanuc.profile"]] }
        return $default_profile_id
    }
    proc encode_wire {tid payload {big 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "fanuc.wire.encode" $tid $big $mem $payload]] }
        return [list 0 $payload]
    }
    proc decode_wire {tid wire {rmw 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "fanuc.wire.decode" $tid $rmw $mem $wire]] }
        return [list 0 $wire]
    }
    proc feedback_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "fanuc.feedback.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc feedback_take {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "fanuc.feedback.take" $cap $mem $req]] }
        return [list 0 {}]
    }
    proc command_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "fanuc.command.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc command_result {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "fanuc.command.result" $cap $mem $req]] }
        return [list 0 {}]
    }
    proc submit_command_seq {seq payload {cap 0} {mem 0} {transport {}}} {
        set env [encode_command_envelope $seq $payload]
        if {[llength $env] == 0} { return [list 22 {}] }
        return [command_submit $env $cap $mem $transport]
    }
    proc submit_feedback_seq {seq payload {cap 0} {mem 0} {transport {}}} {
        set env [encode_command_envelope $seq $payload]
        if {[llength $env] == 0} { return [list 22 {}] }
        return [feedback_submit $env $cap $mem $transport]
    }
    proc encode_observation_wire {rec {tid 0} {big 0} {mem 0} {transport {}}} {
        set raw [encode_observation $rec]
        if {[llength $raw] == 0} { return [list 22 {}] }
        return [encode_wire $tid $raw $big $mem $transport]
    }
    variable domain_dof 6
    variable domain_control_hz 125
    variable domain_records [list FanucRmiModeCmd FanucStreamJointCmd FanucToolIoRegCmd FanucStreamStatusTelemetry]
    variable domain_subsystems [list FanucRmiControllerClient FanucStreamMotionClient FanucToolIoRegisterClient FanucStreamStatusClient]
    array set domain_enums {
        FANUC_RMI_CONNECT 1
        FANUC_RMI_INIT 2
        FANUC_STREAM_START 1
        FANUC_STREAM_STOP 2
        FANUC_MOTION_JOINT 0
        FANUC_MOTION_CARTESIAN 1
        FANUC_DO_ON 1
        FANUC_SAFETY_NORMAL 0
    }
    proc write_i32_le {v} {
        set u [expr {wide($v) & 0xffffffff}]
        return [list [expr {$u & 0xff}] [expr {($u >> 8) & 0xff}] [expr {($u >> 16) & 0xff}] [expr {($u >> 24) & 0xff}]]
    }
    proc read_i32_le {b o} {
        set u [expr {([lindex $b $o] & 0xff) | (([lindex $b [expr {$o+1}]] & 0xff) << 8) | (([lindex $b [expr {$o+2}]] & 0xff) << 16) | (([lindex $b [expr {$o+3}]] & 0xff) << 24)}]
        if {$u >= 2147483648} { return [expr {$u - 4294967296}] }
        return $u
    }
    proc is_int_in {v lo hi} {
        return [expr {[regexp {^-?(?:0|[1-9][0-9]*)$} $v] && wide($v) >= $lo && wide($v) <= $hi}]
    }
    proc is_bytes24 {b} {
        if {[catch {llength $b} n] || $n != 24} { return 0 }
        foreach x $b {
            if {![regexp {^(?:0|[1-9][0-9]*)$} $x] || $x > 255} { return 0 }
        }
        return 1
    }
    proc fanuc_rmi_mode_cmd_sample {} { return [dict create rmi_op_code 2 stream_mode_bit 1 motion_group_idx 1 speed_override_pct 60 seq_sync_id 100] }
    proc fanuc_rmi_mode_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r rmi_op_code] || ![is_int_in [dict get $r rmi_op_code] 0 5]} { return 0 }
        if {![dict exists $r stream_mode_bit] || ![is_int_in [dict get $r stream_mode_bit] 0 1]} { return 0 }
        if {![dict exists $r motion_group_idx] || ![is_int_in [dict get $r motion_group_idx] 1 4]} { return 0 }
        if {![dict exists $r speed_override_pct] || ![is_int_in [dict get $r speed_override_pct] 1 100]} { return 0 }
        if {![dict exists $r seq_sync_id] || ![is_int_in [dict get $r seq_sync_id] 1 999999]} { return 0 }
        return 1
    }
    proc fanuc_rmi_mode_cmd_encode {r} {
        if {![fanuc_rmi_mode_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464994561]
        foreach _wb [write_i32_le [dict get $r rmi_op_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r stream_mode_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r motion_group_idx]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r speed_override_pct]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r seq_sync_id]] { lappend out $_wb }
        return $out
    }
    proc fanuc_rmi_mode_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464994561} { return {} }
        set r [dict create rmi_op_code [read_i32_le $b 4] stream_mode_bit [read_i32_le $b 8] motion_group_idx [read_i32_le $b 12] speed_override_pct [read_i32_le $b 16] seq_sync_id [read_i32_le $b 20]]
        if {[fanuc_rmi_mode_cmd_validate $r]} { return $r }; return {}
    }
    proc fanuc_stream_joint_cmd_sample {} { return [dict create coord_select_code 0 axis_index 1 joint_cmd_mdeg 25000 io_type_code 0 last_packet_flag 0] }
    proc fanuc_stream_joint_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r coord_select_code] || ![is_int_in [dict get $r coord_select_code] 0 1]} { return 0 }
        if {![dict exists $r axis_index] || ![is_int_in [dict get $r axis_index] 0 5]} { return 0 }
        if {![dict exists $r joint_cmd_mdeg] || ![is_int_in [dict get $r joint_cmd_mdeg] -360000 360000]} { return 0 }
        if {![dict exists $r io_type_code] || ![is_int_in [dict get $r io_type_code] 0 4]} { return 0 }
        if {![dict exists $r last_packet_flag] || ![is_int_in [dict get $r last_packet_flag] 0 1]} { return 0 }
        return 1
    }
    proc fanuc_stream_joint_cmd_encode {r} {
        if {![fanuc_stream_joint_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464994562]
        foreach _wb [write_i32_le [dict get $r coord_select_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r axis_index]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r joint_cmd_mdeg]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r io_type_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r last_packet_flag]] { lappend out $_wb }
        return $out
    }
    proc fanuc_stream_joint_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464994562} { return {} }
        set r [dict create coord_select_code [read_i32_le $b 4] axis_index [read_i32_le $b 8] joint_cmd_mdeg [read_i32_le $b 12] io_type_code [read_i32_le $b 16] last_packet_flag [read_i32_le $b 20]]
        if {[fanuc_stream_joint_cmd_validate $r]} { return $r }; return {}
    }
    proc fanuc_tool_io_reg_cmd_sample {} { return [dict create reg_kind_code 1 port_index 10 reg_int_val 250 do_bit_val 1 group_mask 1] }
    proc fanuc_tool_io_reg_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r reg_kind_code] || ![is_int_in [dict get $r reg_kind_code] 0 3]} { return 0 }
        if {![dict exists $r port_index] || ![is_int_in [dict get $r port_index] 1 512]} { return 0 }
        if {![dict exists $r reg_int_val] || ![is_int_in [dict get $r reg_int_val] -100000 100000]} { return 0 }
        if {![dict exists $r do_bit_val] || ![is_int_in [dict get $r do_bit_val] 0 1]} { return 0 }
        if {![dict exists $r group_mask] || ![is_int_in [dict get $r group_mask] 1 15]} { return 0 }
        return 1
    }
    proc fanuc_tool_io_reg_cmd_encode {r} {
        if {![fanuc_tool_io_reg_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464994563]
        foreach _wb [write_i32_le [dict get $r reg_kind_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r port_index]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r reg_int_val]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r do_bit_val]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r group_mask]] { lappend out $_wb }
        return $out
    }
    proc fanuc_tool_io_reg_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464994563} { return {} }
        set r [dict create reg_kind_code [read_i32_le $b 4] port_index [read_i32_le $b 8] reg_int_val [read_i32_le $b 12] do_bit_val [read_i32_le $b 16] group_mask [read_i32_le $b 20]]
        if {[fanuc_tool_io_reg_cmd_validate $r]} { return $r }; return {}
    }
    proc fanuc_stream_status_telemetry_sample {} { return [dict create stream_status_code 1 servo_ready_bit 1 meas_force_mn 4200 meas_joint_mdeg 24980 fault_code 0] }
    proc fanuc_stream_status_telemetry_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r stream_status_code] || ![is_int_in [dict get $r stream_status_code] 0 8]} { return 0 }
        if {![dict exists $r servo_ready_bit] || ![is_int_in [dict get $r servo_ready_bit] 0 1]} { return 0 }
        if {![dict exists $r meas_force_mn] || ![is_int_in [dict get $r meas_force_mn] -500000 500000]} { return 0 }
        if {![dict exists $r meas_joint_mdeg] || ![is_int_in [dict get $r meas_joint_mdeg] -360000 360000]} { return 0 }
        if {![dict exists $r fault_code] || ![is_int_in [dict get $r fault_code] 0 99999]} { return 0 }
        return 1
    }
    proc fanuc_stream_status_telemetry_encode {r} {
        if {![fanuc_stream_status_telemetry_validate $r]} { return {} }
        set out [write_i32_le 1464994564]
        foreach _wb [write_i32_le [dict get $r stream_status_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r servo_ready_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r meas_force_mn]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r meas_joint_mdeg]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r fault_code]] { lappend out $_wb }
        return $out
    }
    proc fanuc_stream_status_telemetry_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464994564} { return {} }
        set r [dict create stream_status_code [read_i32_le $b 4] servo_ready_bit [read_i32_le $b 8] meas_force_mn [read_i32_le $b 12] meas_joint_mdeg [read_i32_le $b 16] fault_code [read_i32_le $b 20]]
        if {[fanuc_stream_status_telemetry_validate $r]} { return $r }; return {}
    }
    variable _fanuc_rmi_controller_client_seq 1
    proc fanuc_rmi_controller_client_initialize_rmi_and_start_stream {cmd {cap 0} {mem 0} {transport {}}} {
        variable _fanuc_rmi_controller_client_seq
        set wire [fanuc_rmi_mode_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_fanuc_rmi_controller_client_seq; incr _fanuc_rmi_controller_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _fanuc_stream_motion_client_seq 1
    proc fanuc_stream_motion_client_send_stream_joint_command {cmd {cap 0} {mem 0} {transport {}}} {
        variable _fanuc_stream_motion_client_seq
        set wire [fanuc_stream_joint_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_fanuc_stream_motion_client_seq; incr _fanuc_stream_motion_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _fanuc_tool_io_register_client_seq 1
    proc fanuc_tool_io_register_client_write_register_or_dout {cmd {cap 0} {mem 0} {transport {}}} {
        variable _fanuc_tool_io_register_client_seq
        set wire [fanuc_tool_io_reg_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_fanuc_tool_io_register_client_seq; incr _fanuc_tool_io_register_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _fanuc_stream_status_client_seq 1
    proc fanuc_stream_status_client_read_force_and_stream_status {cmd {cap 0} {mem 0} {transport {}}} {
        variable _fanuc_stream_status_client_seq
        set wire [fanuc_stream_status_telemetry_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_fanuc_stream_status_client_seq; incr _fanuc_stream_status_client_seq
        return [submit_feedback_seq $seq $wire $cap $mem $transport]
    }
    variable mujoco_submit_bytes 288
    variable mujoco_result_bytes 40
    variable mujoco_status_out_of_range 13
    variable mujoco_nq 6
    variable mujoco_nv 6
    variable mujoco_nu 6
    variable mujoco_direct_steps 128
    variable native_method_chunks [list \
        ",fanuc_stream/msg/CommandPacket,fanuc_stream/msg/ControllerCapabilityPacket,fanuc_stream/msg/ControllerCapabilityResultPacket,fanuc_stream/msg/ForceSensorConfigPacket,fanuc_stream/msg/GPIOConfigPacket,fanuc_stream/msg/GPIOConfigResultPacket,fanuc_stream/msg/RobotStatusPacket,fanuc_stream/msg/RobotThresholdPacket,fanuc_stream/msg/StartPacket,fanuc_stream/msg/StopPacket,fanuc_stream/msg/ThresholdPacket,fanuc_stream/msg/V3RobotStatusPacket,action_msgs/srv/CancelGoal,control_msgs/action/FollowJointTrajectory_GetResult,control_msgs/action/FollowJointTrajectory_SendGoal,control_msgs/srv/QueryTrajectoryState,fanuc_msgs/srv/CfgForceSensor,fanuc_msgs/srv/GetAnalogIO,fanuc_msgs/srv/GetBoolIO,fanuc_msgs/srv/GetCartesianPosition,fanuc_msgs/srv/GetGroupIO,fanuc_msgs/srv/GetNumReg,fanuc_msgs/srv/GetPayloadComp,fanuc_msgs/srv/GetPayloadID,fanuc_msgs/srv/GetPayloadValue,fanuc_msgs/srv/GetPosReg,fanuc_msgs/srv/GetTCPSpeed,fanuc_msgs/srv/GetUFrameData,fanuc_msgs/srv/GetUFrameUTool,fanuc_msgs/srv/GetUToolData,fanuc_msgs/srv/ReadError,fanuc_msgs/srv/Reset,fanuc_msgs/srv/SetAnalogIO,fanuc_msgs/srv/SetBoolIO,fanuc_msgs/srv/SetGenOverride,fanuc_msgs/srv/SetGroupIO,fanuc_msgs/srv/SetNumReg,fanuc_msgs/srv/SetPayloadComp,fanuc_msgs/srv/SetPayloadID,fanuc_msgs/srv/SetPayloadValue,fanuc_msgs/srv/SetPosReg,fanuc_msgs/srv/SetUFrameData,fanuc_msgs/srv/SetUFrameUTool,fanuc_msgs/srv/SetUToolData,fanuc_msgs/srv/SwitchControlState,industrial_msgs/srv/CmdJointTrajectory,industrial_msgs/srv/GetRobotInfo,industrial_msgs/srv/SetDrivePower,industrial_msgs/srv/SetRemoteLoggerLevel,industrial_msgs/srv/StartMotion,industrial_msgs/srv/StopMotion,rmi_msgs/srv/AddCall,rmi_msgs/srv/AddMotionInstruction,rmi_msgs/srv/AddSetPayload,rmi_msgs/srv/AddSetUFrame,rmi_msgs/srv/AddSetUTool,rmi_msgs/srv/AddWaitDIN," \
        ",rmi_msgs/srv/AddWaitTime,rmi_msgs/srv/CallCommand,fanuc_rmi::Connect,fanuc_rmi::Initialize,fanuc_rmi::ReadJointAngles,fanuc_rmi::SetSpeedOverride,fanuc_rmi::Abort,fanuc_rmi::Reset," \
    ]
    variable native_group_chunks [list \
        ",fanuc_stream," \
    ]
    array set native_method_set {}
    foreach _ch $native_method_chunks { foreach _k [split [string trim $_ch ","] ","] { if {$_k ne ""} { set native_method_set($_k) 1 } } }
    array set native_group_set {}
    foreach _ch $native_group_chunks { foreach _k [split [string trim $_ch ","] ","] { if {$_k ne ""} { set native_group_set($_k) 1 } } }
    proc has_native_method {name} {
        variable native_method_set
        return [info exists native_method_set($name)]
    }
    proc has_native_group {name} {
        variable native_group_set
        return [info exists native_group_set($name)]
    }
    variable mujoco_submit_template_288 [list \
        0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 \
        8 1 0 0 0 0 0 0 1 0 0 0 0 0 0 0 \
        1 0 0 0 0 0 0 0 1 0 0 0 0 0 0 0 \
        1 0 0 0 0 0 0 0 1 0 0 0 0 0 0 0 \
        1 0 0 0 0 0 0 0 19 0 0 0 0 0 0 0 \
        115 105 109 117 108 97 116 105 111 110 46 112 111 115 105 116 \
        105 111 110 32 0 0 0 0 0 0 0 36 174 149 136 66 \
        81 32 232 249 128 106 124 177 103 119 153 177 76 231 217 21 \
        232 47 195 59 126 246 177 105 126 188 196 25 0 0 0 0 \
        0 0 0 115 105 109 117 108 97 116 105 111 110 46 114 97 \
        100 105 97 110 46 108 111 103 105 99 97 108 32 0 0 0 \
        0 0 0 0 221 100 142 193 224 11 176 172 99 68 14 33 \
        34 201 227 220 155 233 230 53 255 59 178 247 124 138 69 58 \
        32 4 170 36 16 0 0 0 0 0 0 0 115 105 109 117 \
        108 97 116 105 111 110 46 106 111 105 110 116 4 0 0 0 \
        0 0 0 0 108 101 54 52 8 0 0 0 0 0 0 0 \
        0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 \
        0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 \
    ]
    proc write_u64_le_list {outVar off v} {
        upvar 1 $outVar out
        set wv [expr {$v}]
        for {set i 0} {$i < 8} {incr i} {
            lset out [expr {$off + $i}] [expr {($wv >> (8 * $i)) & 0xff}]
        }
    }
    proc read_u64_le {b o} {
        set r 0
        for {set i 0} {$i < 8} {incr i} {
            set r [expr {$r | (([lindex $b [expr {$o + $i}]] & 0xff) << (8 * $i))}]
        }
        return $r
    }
    proc is_int_any {v} { return [regexp {^-?(?:0|[1-9][0-9]*)$} $v] }
    proc is_u64 {v} {
        if {![regexp {^(?:0|[1-9][0-9]*)$} $v]} { return 0 }
        return [expr {$v <= 18446744073709551615}]
    }
    proc is_bytes_min {b n} {
        if {[catch {llength $b} len] || $len < $n} { return 0 }
        foreach x [lrange $b 0 [expr {$n - 1}]] {
            if {![regexp {^(?:0|[1-9][0-9]*)$} $x] || $x > 255} { return 0 }
        }
        return 1
    }
    proc mrad_f64_le_bytes {angle_mrad} {
        set a [expr {wide($angle_mrad)}]
        if {$a == 0} { return {0 0 0 0 0 0 0 0} }
        set sign [expr {$a < 0 ? 1 : 0}]
        set n [expr {$a < 0 ? -$a : $a}]
        set d 1000; set e 0
        while {$n >= ($d * 2)} { set d [expr {$d * 2}]; incr e }
        while {$n < $d} { set n [expr {$n * 2}]; incr e -1 }
        set n [expr {$n - $d}]
        set hi20 0; set mid16 0; set lo16 0
        for {set i 0} {$i < 20} {incr i} { set n [expr {$n * 2}]; set hi20 [expr {$hi20 * 2}]; if {$n >= $d} { incr hi20; set n [expr {$n - $d}] } }
        for {set i 0} {$i < 16} {incr i} { set n [expr {$n * 2}]; set mid16 [expr {$mid16 * 2}]; if {$n >= $d} { incr mid16; set n [expr {$n - $d}] } }
        for {set i 0} {$i < 16} {incr i} { set n [expr {$n * 2}]; set lo16 [expr {$lo16 * 2}]; if {$n >= $d} { incr lo16; set n [expr {$n - $d}] } }
        if {($n * 2) > $d || (($n * 2) == $d && ($lo16 & 1) == 1)} {
            incr lo16
            if {$lo16 == 65536} { set lo16 0; incr mid16; if {$mid16 == 65536} { set mid16 0; incr hi20; if {$hi20 == 1048576} { set hi20 0; incr e } } }
        }
        set b45 [expr {$hi20 & 65535}]
        set b67 [expr {(($sign * 2048 + ($e + 1023)) * 16) + ($hi20 >> 16)}]
        return [list [expr {$lo16 & 255}] [expr {($lo16 >> 8) & 255}] [expr {$mid16 & 255}] [expr {($mid16 >> 8) & 255}] [expr {$b45 & 255}] [expr {($b45 >> 8) & 255}] [expr {$b67 & 255}] [expr {($b67 >> 8) & 255}]]
    }
    proc mujoco_admit_target_mrad {angle_mrad} {
        return [is_int_in $angle_mrad -1000 1000]
    }
    proc mujoco_compute_pd_milli {target_mrad qpos_mrad qvel_mrad_s} {
        if {![is_int_any $target_mrad] || ![is_int_any $qpos_mrad] || ![is_int_any $qvel_mrad_s]} { return {} }
        set num [expr {2000 * ($target_mrad - $qpos_mrad) - 100 * $qvel_mrad_s}]
        set pos [expr {$num < 0 ? -$num : $num}]
        set mag [expr {$pos / 1000}]
        set q [expr {$num < 0 ? -$mag : $mag}]
        if {$q > 1000} { return 1000 }
        if {$q < -1000} { return -1000 }
        return $q
    }
    proc mujoco_encode_driver_submit {seq deadline_ns angle_mrad} {
        variable mujoco_submit_template_288
        if {![is_u64 $seq] || ![is_u64 $deadline_ns] || ![mujoco_admit_target_mrad $angle_mrad]} { return {} }
        set out $mujoco_submit_template_288
        write_u64_le_list out 0 $seq
        write_u64_le_list out 8 $deadline_ns
        write_u64_le_list out 32 $seq
        set fb [mrad_f64_le_bytes $angle_mrad]
        for {set i 0} {$i < 8} {incr i} { lset out [expr {256 + $i}] [lindex $fb $i] }
        write_u64_le_list out 280 $deadline_ns
        return $out
    }
    proc mujoco_decode_driver_result {frame} {
        if {![is_bytes_min $frame 24]} { return {} }
        return [dict create remote_status [read_u64_le $frame 0] body_len [read_u64_le $frame 8] echoed_seq [read_u64_le $frame 16]]
    }
}
