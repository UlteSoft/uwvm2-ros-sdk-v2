if {![namespace exists ::uwrosv2_obs]} {
    source [file join [file dirname [info script]] observation.tcl]
}
namespace eval ::uwrosv2_robot {
    variable extension_module "uwvm_ros_v2.platform_extension.agibot.v1"
    variable default_version 65536
    variable default_profile_id 0
    variable has_profile 0
    variable has_rt 0
    variable profile_count 5
    variable wire_type_count 133
    variable official_record_count 133
    variable official_constant_count 176
    variable route_count 358
    variable route_sample_count 16
    variable feedback_route_count 200
    variable command_route_count 158
    variable rt_op_count 0
    variable native_method_count 18
    variable operations [list \
        [list agibot.version] \
        [list agibot.cdr.decode] \
        [list agibot.cdr.encode] \
        [list agibot.feedback.submit] \
        [list agibot.feedback.take] \
        [list agibot.command.submit] \
        [list agibot.command.result] \
    ]
    variable sample_frame [list 0 1 0 0 6 0 0 0 102 114 97 109 101 0 0 0 0 0 0 0 0 0 0 0 0 0 224 63 0 0 0 0 0 0 208 191 0 0 0 0 0 0 252 63 1 1]
    variable record_fields [list {position 1 0 20 8 0 {0 0 0 0 0 0 224 63}} {velocity 2 0 28 8 0 {0 0 0 0 0 0 208 191}} {effort 3 0 36 8 0 {0 0 0 0 0 0 252 63}} {error_code 4 0 44 2 0 {1 1}}]
    array set profiles {
        PROFILE_N_0_8_1 2049 PROFILE_N_0_8_2 2050 PROFILE_N_0_9_0 2304 PROFILE_N_1_0_0 65536
        PROFILE_N_1_1_0 65792
    }
    array set wire_types {
        WIRE_TYPE_AIMDK_MSGS_MSG_REGION 29535449 WIRE_TYPE_AIMDK_MSGS_MSG_ROBOTRESOURCE 59207127 WIRE_TYPE_AIMDK_MSGS_SRV_GETMCACTION_RESPONSE 71421425 WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_RESPONSE 75493749
        WIRE_TYPE_AIMDK_MSGS_MSG_FOCUSRESPONSE 79372236 WIRE_TYPE_AIMDK_MSGS_SRV_GETALLJOINTSTATE_RESPONSE 140454523 WIRE_TYPE_AIMDK_MSGS_MSG_MCINPUTACTION 199554265 WIRE_TYPE_AIMDK_MSGS_MSG_PMUSTATE 204132558
        WIRE_TYPE_AIMDK_MSGS_SRV_GETVOLUME_RESPONSE 209411637 WIRE_TYPE_AIMDK_MSGS_SRV_PLAYEMOJI_RESPONSE 227481519 WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE 232456162 WIRE_TYPE_AIMDK_MSGS_SRV_MIGRATESYSTEMSTATE_REQUEST 244023954
        WIRE_TYPE_AIMDK_MSGS_SRV_SETMCPRESETMOTION_REQUEST 299800460 WIRE_TYPE_AIMDK_MSGS_SRV_MIGRATESYSTEMSTATE_RESPONSE 302389566 WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 330273489 WIRE_TYPE_AIMDK_MSGS_SRV_GETALLJOINTSTATE_REQUEST 524795941
        WIRE_TYPE_AIMDK_MSGS_SRV_SETAGENTPROPERTIESREQUEST_RESPONSE 534944956 WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEO_RESPONSE 538721688 WIRE_TYPE_AIMDK_MSGS_MSG_QRPOINT 567892440 WIRE_TYPE_AIMDK_MSGS_SRV_EXECUTEACTIONRESOURCE_REQUEST 646080136
        WIRE_TYPE_AIMDK_MSGS_MSG_HANDCOMMANDARRAY 650602102 WIRE_TYPE_AIMDK_MSGS_SRV_PLAYAUDIOFILE_RESPONSE 657390085 WIRE_TYPE_AIMDK_MSGS_SRV_GETSTOREDMAPBYNAME_RESPONSE 704737534 WIRE_TYPE_AIMDK_MSGS_SRV_EXECUTEACTIONRESOURCE_RESPONSE 717098532
        WIRE_TYPE_AIMDK_MSGS_MSG_COMMONTASKRESPONSE 822121622 WIRE_TYPE_AIMDK_MSGS_MSG_HANDSTATE 917867841 WIRE_TYPE_AIMDK_MSGS_MSG_MCPRESETMOTION 954120620 WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOINFO 975053605
        WIRE_TYPE_AIMDK_MSGS_MSG_JOINTSTATEARRAY 1023290089 WIRE_TYPE_STD_MSGS_MSG_HEADER 1051438685 WIRE_TYPE_AIMDK_MSGS_SRV_GETMUTE_REQUEST 1124432708 WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST 1129172276
        WIRE_TYPE_AIMDK_MSGS_MSG_SYSTEMSTATUS 1144187586 WIRE_TYPE_STD_MSGS_MSG_STRING 1195749121 WIRE_TYPE_AIMDK_MSGS_MSG_RESPONSEHEADER 1215259315 WIRE_TYPE_AIMDK_MSGS_SRV_GETSYSTEMSTATE_REQUEST 1231454909
        WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONINFO 1255583339 WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO 1264000006 WIRE_TYPE_AIMDK_MSGS_SRV_GETMCACTION_REQUEST 1281697475 WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE 1403995258
        WIRE_TYPE_AIMDK_MSGS_MSG_SLAVEDEVICE 1433127574 WIRE_TYPE_NAV_MSGS_MSG_MAPMETADATA 1471549179 WIRE_TYPE_AIMDK_MSGS_MSG_DOMAINERRORSTATE 1490444202 WIRE_TYPE_AIMDK_MSGS_MSG_HANDTOUCHSENSORDATA 1500866717
        WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2 1505041768 WIRE_TYPE_AIMDK_MSGS_MSG_MCINPUTSOURCE 1511014142 WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST 1535021743 WIRE_TYPE_AIMDK_MSGS_SRV_SETMICSOURCEREQUEST_RESPONSE 1541351402
        WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT 1571244019 WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE 1619176545 WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32 1666071670 WIRE_TYPE_SENSOR_MSGS_MSG_IMU 1719955074
        WIRE_TYPE_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST 1796012017 WIRE_TYPE_AIMDK_MSGS_MSG_FOCUSREQUESTER 1854586807 WIRE_TYPE_AIMDK_MSGS_SRV_PLAYTTS_RESPONSE 1916496670 WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY 1939916691
        WIRE_TYPE_AIMDK_MSGS_SRV_GETSTOREDMAPBYNAME_REQUEST 1991924562 WIRE_TYPE_AIMDK_MSGS_SRV_GETROBOTRESOURCES_RESPONSE 2008906820 WIRE_TYPE_AIMDK_MSGS_MSG_MCLOCOMOTIONVELOCITY 2055449551 WIRE_TYPE_AIMDK_MSGS_MSG_PROCESSEDAUDIOOUTPUT 2078619638
        WIRE_TYPE_AIMDK_MSGS_MSG_PLAYTTSREQUEST 2174867189 WIRE_TYPE_AIMDK_MSGS_MSG_NAVIPOINT 2202565801 WIRE_TYPE_AIMDK_MSGS_SRV_GETROBOTRESOURCES_REQUEST 2250876200 WIRE_TYPE_AIMDK_MSGS_MSG_PATH 2276519290
        WIRE_TYPE_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL 2338832216 WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST 2356305858 WIRE_TYPE_AIMDK_MSGS_SRV_SETMCACTION_REQUEST 2360957751 WIRE_TYPE_AIMDK_MSGS_MSG_MESSAGEHEADER 2385040157
        WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONCOMMAND 2400132796 WIRE_TYPE_AIMDK_MSGS_SRV_SETMUTE_RESPONSE 2408898420 WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE 2430634955 WIRE_TYPE_AIMDK_MSGS_MSG_HANDTYPE 2443046388
        WIRE_TYPE_AIMDK_MSGS_MSG_HRPOINT 2468348579 WIRE_TYPE_AIMDK_MSGS_MSG_REQUESTHEADER 2542151319 WIRE_TYPE_AIMDK_MSGS_SRV_GETHANDTYPE_RESPONSE 2549948024 WIRE_TYPE_AIMDK_MSGS_SRV_GETMICSOURCEREQUEST_REQUEST 2615930930
        WIRE_TYPE_AIMDK_MSGS_MSG_COMMONREQUEST 2631304329 WIRE_TYPE_AIMDK_MSGS_SRV_SETMICSOURCEREQUEST_REQUEST 2661607062 WIRE_TYPE_AIMDK_MSGS_MSG_MCACTION 2664722207 WIRE_TYPE_AIMDK_MSGS_SRV_ABANDONAUDIOFOCUS_REQUEST 2688115674
        WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST 2728878210 WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME 2749373673 WIRE_TYPE_AIMDK_MSGS_SRV_SETMCPRESETMOTION_RESPONSE 2771569568 WIRE_TYPE_AIMDK_MSGS_MSG_TOUCHSTATE 2782404985
        WIRE_TYPE_AIMDK_MSGS_SRV_PLAYAUDIOFILE_REQUEST 2799952767 WIRE_TYPE_AIMDK_MSGS_SRV_SETPMULED_REQUEST 2810698406 WIRE_TYPE_AIMDK_MSGS_SRV_GETMICSOURCEREQUEST_RESPONSE 2820382046 WIRE_TYPE_SENSOR_MSGS_MSG_COMPRESSEDIMAGE 2849356969
        WIRE_TYPE_AIMDK_MSGS_SRV_SETVOLUME_REQUEST 2940996771 WIRE_TYPE_AIMDK_MSGS_MSG_CURRENTVERSION 2986673378 WIRE_TYPE_AIMDK_MSGS_MSG_COMMONRESPONSE 3049146615 WIRE_TYPE_AIMDK_MSGS_MSG_PLAYSTATECHANGE 3053830960
        WIRE_TYPE_AIMDK_MSGS_MSG_JOINTSTATE 3065066612 WIRE_TYPE_AIMDK_MSGS_SRV_GETHANDTYPE_REQUEST 3072700052 WIRE_TYPE_AIMDK_MSGS_MSG_JOINTCOMMANDARRAY 3098650221 WIRE_TYPE_AIMDK_MSGS_SRV_ABANDONAUDIOFOCUS_RESPONSE 3124937206
        WIRE_TYPE_AIMDK_MSGS_SRV_PLAYTTS_REQUEST 3172073970 WIRE_TYPE_AIMDK_MSGS_SRV_SETAGENTPROPERTIESREQUEST_REQUEST 3173321840 WIRE_TYPE_AIMDK_MSGS_SRV_REQUESTAUDIOFOCUS_REQUEST 3293174382 WIRE_TYPE_AIMDK_MSGS_SRV_SETMUTE_REQUEST 3351576344
        WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTIESVALUE 3364410748 WIRE_TYPE_AIMDK_MSGS_MSG_PLAYTTSRESPONSE 3385115211 WIRE_TYPE_AIMDK_MSGS_SRV_GETSYSTEMSTATE_RESPONSE 3425194979 WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD 3512663715
        WIRE_TYPE_AIMDK_MSGS_SRV_GETCURRENTINPUTSOURCE_RESPONSE 3515973165 WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON 3525738587 WIRE_TYPE_AIMDK_MSGS_SRV_SETMCINPUTSOURCE_RESPONSE 3528953586 WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION 3542516987
        WIRE_TYPE_AIMDK_MSGS_SRV_SETMCINPUTSOURCE_REQUEST 3549054894 WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOFILE 3579081571 WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE2D 3590124308 WIRE_TYPE_AIMDK_MSGS_SRV_GETMUTE_RESPONSE 3602996008
        WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTIES 3612583815 WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE 3617021779 WIRE_TYPE_AIMDK_MSGS_MSG_MCCONTROLAREA 3651527387 WIRE_TYPE_AIMDK_MSGS_MSG_PLAYSTATETYPE 3835341712
        WIRE_TYPE_AIMDK_MSGS_SRV_GETCURRENTINPUTSOURCE_REQUEST 3848593751 WIRE_TYPE_AIMDK_MSGS_SRV_SETMCACTION_RESPONSE 3876479885 WIRE_TYPE_AIMDK_MSGS_MSG_AUDIODATA 3918444229 WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE 3921713298
        WIRE_TYPE_AIMDK_MSGS_MSG_FACEEMOJISTATUS 3927029944 WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOPLAYBACK 3933543948 WIRE_TYPE_AIMDK_MSGS_SRV_SETVOLUME_RESPONSE 3968781137 WIRE_TYPE_AIMDK_MSGS_MSG_COMMONSTATE 3995007133
        WIRE_TYPE_AIMDK_MSGS_MSG_HANDSTATEARRAY 4010840554 WIRE_TYPE_AIMDK_MSGS_MSG_HANDCOMMAND 4083234805 WIRE_TYPE_AIMDK_MSGS_MSG_JOINTCOMMAND 4090886800 WIRE_TYPE_AIMDK_MSGS_SRV_REQUESTAUDIOFOCUS_RESPONSE 4137658290
        WIRE_TYPE_AIMDK_MSGS_MSG_QRCODE 4199916347 WIRE_TYPE_AIMDK_MSGS_SRV_SETPMULED_RESPONSE 4207122938 WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOCAPTURE 4228398433 WIRE_TYPE_AIMDK_MSGS_SRV_GETVOLUME_REQUEST 4271663983
        WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONSTATUS 4286400681
    }
    variable official_records [list \
        "aimdk_msgs/msg/AgentProperties" \
        "aimdk_msgs/msg/AgentPropertiesValue" \
        "aimdk_msgs/msg/AgentPropertyIdType" \
        "aimdk_msgs/msg/AudioCapture" \
        "aimdk_msgs/msg/AudioData" \
        "aimdk_msgs/msg/AudioFile" \
        "aimdk_msgs/msg/AudioInfo" \
        "aimdk_msgs/msg/AudioPlayback" \
        "aimdk_msgs/msg/AudioVadStateType" \
        "aimdk_msgs/msg/CommonRequest" \
        "aimdk_msgs/msg/CommonResponse" \
        "aimdk_msgs/msg/CommonState" \
        "aimdk_msgs/msg/CommonTaskResponse" \
        "aimdk_msgs/msg/CurrentVersion" \
        "aimdk_msgs/msg/DomainErrorState" \
        "aimdk_msgs/msg/FaceEmojiStatus" \
        "aimdk_msgs/msg/FocusRequester" \
        "aimdk_msgs/msg/FocusResponse" \
        "aimdk_msgs/msg/HRPoint" \
        "aimdk_msgs/msg/HandCommand" \
        "aimdk_msgs/msg/HandCommandArray" \
        "aimdk_msgs/msg/HandState" \
        "aimdk_msgs/msg/HandStateArray" \
        "aimdk_msgs/msg/HandTouchSensorData" \
        "aimdk_msgs/msg/HandType" \
        "aimdk_msgs/msg/JointCommand" \
        "aimdk_msgs/msg/JointCommandArray" \
        "aimdk_msgs/msg/JointState" \
        "aimdk_msgs/msg/JointStateArray" \
        "aimdk_msgs/msg/McAction" \
        "aimdk_msgs/msg/McActionCommand" \
        "aimdk_msgs/msg/McActionInfo" \
        "aimdk_msgs/msg/McActionStatus" \
        "aimdk_msgs/msg/McControlArea" \
        "aimdk_msgs/msg/McInputAction" \
        "aimdk_msgs/msg/McInputSource" \
        "aimdk_msgs/msg/McLocomotionVelocity" \
        "aimdk_msgs/msg/McPresetMotion" \
        "aimdk_msgs/msg/MessageHeader" \
        "aimdk_msgs/msg/NaviPoint" \
        "aimdk_msgs/msg/Path" \
        "aimdk_msgs/msg/PlayStateChange" \
        "aimdk_msgs/msg/PlayStateType" \
        "aimdk_msgs/msg/PlayTtsRequest" \
        "aimdk_msgs/msg/PlayTtsResponse" \
        "aimdk_msgs/msg/PmuState" \
        "aimdk_msgs/msg/ProcessedAudioOutput" \
        "aimdk_msgs/msg/QRCode" \
        "aimdk_msgs/msg/QRPoint" \
        "aimdk_msgs/msg/Region" \
        "aimdk_msgs/msg/RequestHeader" \
        "aimdk_msgs/msg/ResponseHeader" \
        "aimdk_msgs/msg/RobotResource" \
        "aimdk_msgs/msg/SlaveDevice" \
        "aimdk_msgs/msg/SystemStatus" \
        "aimdk_msgs/msg/TouchState" \
        "aimdk_msgs/msg/TtsPriorityLevel" \
        "aimdk_msgs/srv/AbandonAudioFocus_Request" \
        "aimdk_msgs/srv/AbandonAudioFocus_Response" \
        "aimdk_msgs/srv/ExecuteActionResource_Request" \
        "aimdk_msgs/srv/ExecuteActionResource_Response" \
        "aimdk_msgs/srv/GetAllJointState_Request" \
        "aimdk_msgs/srv/GetAllJointState_Response" \
        "aimdk_msgs/srv/GetCurrentInputSource_Request" \
        "aimdk_msgs/srv/GetCurrentInputSource_Response" \
        "aimdk_msgs/srv/GetHandType_Request" \
        "aimdk_msgs/srv/GetHandType_Response" \
        "aimdk_msgs/srv/GetMcAction_Request" \
        "aimdk_msgs/srv/GetMcAction_Response" \
        "aimdk_msgs/srv/GetMicSourceRequest_Request" \
        "aimdk_msgs/srv/GetMicSourceRequest_Response" \
        "aimdk_msgs/srv/GetMute_Request" \
        "aimdk_msgs/srv/GetMute_Response" \
        "aimdk_msgs/srv/GetRobotResources_Request" \
        "aimdk_msgs/srv/GetRobotResources_Response" \
        "aimdk_msgs/srv/GetStoredMapByName_Request" \
        "aimdk_msgs/srv/GetStoredMapByName_Response" \
        "aimdk_msgs/srv/GetSystemState_Request" \
        "aimdk_msgs/srv/GetSystemState_Response" \
        "aimdk_msgs/srv/GetVolume_Request" \
        "aimdk_msgs/srv/GetVolume_Response" \
        "aimdk_msgs/srv/MigrateSystemState_Request" \
        "aimdk_msgs/srv/MigrateSystemState_Response" \
        "aimdk_msgs/srv/PlayAudioFile_Request" \
        "aimdk_msgs/srv/PlayAudioFile_Response" \
        "aimdk_msgs/srv/PlayEmoji_Request" \
        "aimdk_msgs/srv/PlayEmoji_Response" \
        "aimdk_msgs/srv/PlayTts_Request" \
        "aimdk_msgs/srv/PlayTts_Response" \
        "aimdk_msgs/srv/PlayVideoGroup_Request" \
        "aimdk_msgs/srv/PlayVideoGroup_Response" \
        "aimdk_msgs/srv/PlayVideo_Request" \
        "aimdk_msgs/srv/PlayVideo_Response" \
        "aimdk_msgs/srv/RequestAudioFocus_Request" \
        "aimdk_msgs/srv/RequestAudioFocus_Response" \
        "aimdk_msgs/srv/SetAgentPropertiesRequest_Request" \
        "aimdk_msgs/srv/SetAgentPropertiesRequest_Response" \
        "aimdk_msgs/srv/SetMcAction_Request" \
        "aimdk_msgs/srv/SetMcAction_Response" \
        "aimdk_msgs/srv/SetMcInputSource_Request" \
        "aimdk_msgs/srv/SetMcInputSource_Response" \
        "aimdk_msgs/srv/SetMcPresetMotion_Request" \
        "aimdk_msgs/srv/SetMcPresetMotion_Response" \
        "aimdk_msgs/srv/SetMicSourceRequest_Request" \
        "aimdk_msgs/srv/SetMicSourceRequest_Response" \
        "aimdk_msgs/srv/SetMute_Request" \
        "aimdk_msgs/srv/SetMute_Response" \
        "aimdk_msgs/srv/SetPmuLed_Request" \
        "aimdk_msgs/srv/SetPmuLed_Response" \
        "aimdk_msgs/srv/SetVolume_Request" \
        "aimdk_msgs/srv/SetVolume_Response" \
        "builtin_interfaces/msg/Time" \
        "geometry_msgs/msg/Point" \
        "geometry_msgs/msg/Point32" \
        "geometry_msgs/msg/Polygon" \
        "geometry_msgs/msg/Pose" \
        "geometry_msgs/msg/Pose2D" \
        "geometry_msgs/msg/PoseWithCovariance" \
        "geometry_msgs/msg/Quaternion" \
        "geometry_msgs/msg/Twist" \
        "geometry_msgs/msg/TwistWithCovariance" \
        "geometry_msgs/msg/Vector3" \
        "nav_msgs/msg/MapMetaData" \
        "nav_msgs/msg/Odometry" \
        "sensor_msgs/msg/CameraInfo" \
        "sensor_msgs/msg/CompressedImage" \
        "sensor_msgs/msg/Image" \
        "sensor_msgs/msg/Imu" \
        "sensor_msgs/msg/PointCloud2" \
        "sensor_msgs/msg/PointField" \
        "sensor_msgs/msg/RegionOfInterest" \
        "std_msgs/msg/Header" \
        "std_msgs/msg/String" \
    ]
    variable routes [list \
        "/agent/process_audio_output" \
        "/aima/hal/imu/chest/state" \
        "/aima/hal/imu/torso/state" \
        "/aima/hal/joint/arm/command" \
        "/aima/hal/joint/arm/state" \
        "/aima/hal/joint/hand/command" \
        "/aimdk_5Fmsgs/srv/GetAllJointState" \
        "/aimdk_5Fmsgs/srv/GetCurrentInputSource" \
        "/aimdk_5Fmsgs/srv/GetHandType" \
        "/aimdk_5Fmsgs/srv/GetMcAction" \
        "/aimdk_5Fmsgs/srv/GetMute" \
        "/aima/hal/joint/arm/command" \
        "/aima/hal/joint/hand/command" \
        "/aima/hal/joint/head/command" \
        "/aima/hal/joint/leg/command" \
        "/aima/hal/joint/waist/command" \
    ]
    array set official_constants {
        CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_DUPLEX_TIMEOUT 5
        CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_ENVIRONMENT_SWITCH 6
        CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_GREET 3
        CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_HEAD_FOLLOW 4
        CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_LANGUAGE 1
        CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_LANGUAGE_LIST 9
        CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_RUN_MODE 2
        CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_SITE_SWITCH 8
        CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_UNDEFINED 0
        CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_WELCOME_STATUS 7
        CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_BEGIN 1
        CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_END 3
        CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_NONE 0
        CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_PROCESSING 2
        CONST_AIMDK_MSGS_MSG_COMMONSTATE_ABORTED 3
        CONST_AIMDK_MSGS_MSG_COMMONSTATE_CREATED 300
        CONST_AIMDK_MSGS_MSG_COMMONSTATE_FAILURE 2
        CONST_AIMDK_MSGS_MSG_COMMONSTATE_INVALID 5
        CONST_AIMDK_MSGS_MSG_COMMONSTATE_IN_MANUAL 6
        CONST_AIMDK_MSGS_MSG_COMMONSTATE_NOT_READY 100
        CONST_AIMDK_MSGS_MSG_COMMONSTATE_PENDING 200
        CONST_AIMDK_MSGS_MSG_COMMONSTATE_RUNNING 400
        CONST_AIMDK_MSGS_MSG_COMMONSTATE_SUCCESS 1
        CONST_AIMDK_MSGS_MSG_COMMONSTATE_TIMEOUT 4
        CONST_AIMDK_MSGS_MSG_COMMONSTATE_UNKNOWN 0
        CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DAMPING 1
        CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DISABLE 3
        CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DISCONNECT 4
        CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_NONE 0
        CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_POWERDOWN 2
        CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_FINISHED 3
        CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_IDLE 0
        CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_RUNNING 2
        CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_START 1
        CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_STOPPED 4
        CONST_AIMDK_MSGS_MSG_HANDTYPE_CLAW 2
        CONST_AIMDK_MSGS_MSG_HANDTYPE_ERROR 255
        CONST_AIMDK_MSGS_MSG_HANDTYPE_LEISAI_NIMBLE_HANDS 3
        CONST_AIMDK_MSGS_MSG_HANDTYPE_NIMBLE_HANDS 1
        CONST_AIMDK_MSGS_MSG_HANDTYPE_NONE 0
        CONST_AIMDK_MSGS_MSG_MCACTION_ASCEND_STAIRS 2006
        CONST_AIMDK_MSGS_MSG_MCACTION_CROUCH_DOWN_DEFAULT 2002
        CONST_AIMDK_MSGS_MSG_MCACTION_DAMPING_DEFAULT 3
        CONST_AIMDK_MSGS_MSG_MCACTION_DESCEND_STAIRS 2008
        CONST_AIMDK_MSGS_MSG_MCACTION_JOINT_DEFAULT 100
        CONST_AIMDK_MSGS_MSG_MCACTION_JOINT_FREEZE 101
        CONST_AIMDK_MSGS_MSG_MCACTION_LIE_DOWN_DEFAULT 2004
        CONST_AIMDK_MSGS_MSG_MCACTION_LOCOMOTION_DEFAULT 300
        CONST_AIMDK_MSGS_MSG_MCACTION_LOCOMOTION_STEP 302
        CONST_AIMDK_MSGS_MSG_MCACTION_PASSIVE_DEFAULT 1
        CONST_AIMDK_MSGS_MSG_MCACTION_RUN_DEFAULT 301
        CONST_AIMDK_MSGS_MSG_MCACTION_SIT_DOWN_DEFAULT 2000
        CONST_AIMDK_MSGS_MSG_MCACTION_SOFT_EMERGENCY_STOP 2
        CONST_AIMDK_MSGS_MSG_MCACTION_STAND_BODY_CONTROL 201
        CONST_AIMDK_MSGS_MSG_MCACTION_STAND_DEFAULT 200
        CONST_AIMDK_MSGS_MSG_MCACTION_STAND_UP_DEFAULT 2005
        CONST_AIMDK_MSGS_MSG_MCACTION_VR_REMOTE_CONTROLLER 400
        CONST_AIMDK_MSGS_MSG_MCACTION_ZERO_TORQUE_DEFAULT 4
        CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_IDLE 0
        CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_RUNNING 100
        CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_TRANSITION 200
        CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_HEAD 4
        CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_LEFT_HAND 1
        CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_NONE 0
        CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_RIGHT_HAND 2
        CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_WAIST 8
        CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_ADD 1001
        CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_DELETE 1003
        CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_DISABLE 2002
        CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_ENABLE 2001
        CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_MODIFY 1002
        CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_CLAP_HAND 1008
        CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_CLIPFIST 1009
        CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_FLYING_KISS_HAND 1004
        CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_HITCLAP 3015
        CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BASSDANCE1 3013
        CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BASSDANCE2 3014
        CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BLOWKISS 3012
        CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BOW 3001
        CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_CHEER 3011
        CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_CHESTWAVE 3010
        CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_HANDX 3009
        CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_HUG 3008
        CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_LIGHTWAVE 3007
        CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_LIKE 3002
        CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_PHOTOPOSTURE 3018
        CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_PHOTOTRIPPLEPOSTURE 3019
        CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SAD 3006
        CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SPEAK 3016
        CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SWEATHEART 3004
        CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_YE 3003
        CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_POINT_HEAD 4001
        CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_RAISE_HAND 1001
        CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SALUTE 1013
        CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SHAKE_HAND 1003
        CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SHAKE_HEAD 4002
        CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_TURN_WAVE_HAND 2001
        CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_WAVE_HAND 1002
        CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_CLOSED 0
        CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_PLAYING 1
        CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_STOPED 2
        CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_CLOSURE 1
        CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_LINES 2
        CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_UNDEFINED 0
        CONST_AIMDK_MSGS_MSG_REGION_REGION_UNDEFINED 0
        CONST_AIMDK_MSGS_MSG_REGION_REGION_VIRTUAL_WALL 2
        CONST_AIMDK_MSGS_MSG_REGION_REGION_WORKING_SPACE 1
        CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_FALLBACK 4
        CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_FALLBACK_MOVE 5
        CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_INITIAL 0
        CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_MOVE 2
        CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_READY 1
        CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_ROLLBACK 3
        CONST_AIMDK_MSGS_MSG_TOUCHSTATE_IDLE 1
        CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_ONCE 4
        CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_TRIPLE 6
        CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_TWICE 5
        CONST_AIMDK_MSGS_MSG_TOUCHSTATE_SLIDE 3
        CONST_AIMDK_MSGS_MSG_TOUCHSTATE_TOUCH 2
        CONST_AIMDK_MSGS_MSG_TOUCHSTATE_UNKNOWN 0
        CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_BACKGROUND_L1 1
        CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_INTERACTION_L6 6
        CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_MISSION_L4 4
        CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SAFETY_L10 10
        CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SERVICE_L2 2
        CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SYSTEM_L7 7
        CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_UNKNOWN 0
        CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_WARNING_L8 8
        CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ABNORMAL 70
        CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ACTCUTE 150
        CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ADORE 200
        CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ANGRY 180
        CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_BORING_1 60
        CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CHARGE 220
        CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CLOSE 40
        CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CONFUSE 130
        CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEADORE 210
        CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEANGRY 190
        CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEHAPPY_1 100
        CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEHAPPY_2 101
        CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_HAPPY 90
        CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_OPEN 50
        CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SAD 110
        CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SERIOUS 160
        CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SHOCK 140
        CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SLEEPY 80
        CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SYMPATHY 120
        CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_THINKING 170
        CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_BLINK 1
        CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CALM_1 10
        CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CALM_2 11
        CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_1 30
        CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_2 31
        CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_3 32
        CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_4 33
        CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_GAME 20
        CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_MODE_LOOP 2
        CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_MODE_ONCE 1
        CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_UNKNOWN 0
        CONST_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST_EMOTION_MODE_LOOP 2
        CONST_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST_EMOTION_MODE_ONCE 1
        CONST_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST_EMOTION_MODE_LOOP 2
        CONST_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST_EMOTION_MODE_ONCE 1
        CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_BREATH 1
        CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_CONSTANT 0
        CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_FLASH 2
        CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_FLOW 3
        CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_MAX 4
        CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32 7
        CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64 8
        CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16 3
        CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32 5
        CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8 1
        CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16 4
        CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32 6
        CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8 2
    }
    array set rt_operations {
    }
    array set route_roles {
        "/agent/process_audio_output" feedback
        "/aima/hal/imu/chest/state" feedback
        "/aima/hal/imu/torso/state" feedback
        "/aima/hal/joint/arm/command" feedback
        "/aima/hal/joint/arm/state" feedback
        "/aima/hal/joint/hand/command" feedback
        "/aimdk_5Fmsgs/srv/GetAllJointState" command
        "/aimdk_5Fmsgs/srv/GetCurrentInputSource" command
        "/aimdk_5Fmsgs/srv/GetHandType" command
        "/aimdk_5Fmsgs/srv/GetMcAction" command
        "/aimdk_5Fmsgs/srv/GetMute" command
        "/aima/hal/joint/head/command" command
        "/aima/hal/joint/leg/command" command
        "/aima/hal/joint/waist/command" command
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
        if {$transport ne ""} { return [uplevel #0 [list $transport "agibot.version"]] }
        return $default_version
    }
    proc profile {{transport {}}} {
        variable has_profile; variable default_profile_id
        if {!$has_profile} { return 0 }
        if {$transport ne ""} { return [uplevel #0 [list $transport "agibot.profile"]] }
        return $default_profile_id
    }
    proc encode_wire {tid payload {big 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "agibot.cdr.encode" $tid $big $mem $payload]] }
        return [list 0 $payload]
    }
    proc decode_wire {tid wire {rmw 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "agibot.cdr.decode" $tid $rmw $mem $wire]] }
        return [list 0 $wire]
    }
    proc feedback_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "agibot.feedback.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc feedback_take {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "agibot.feedback.take" $cap $mem $req]] }
        return [list 0 {}]
    }
    proc command_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "agibot.command.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc command_result {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "agibot.command.result" $cap $mem $req]] }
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
    variable domain_dof 32
    variable domain_control_hz 500
    variable domain_records [list AimdkLifecycleCmd AimdkWholeBodyJointCmd AimdkDexHandCmd AimdkSystemTelemetry]
    variable domain_subsystems [list AimdkLifecycleClient AimdkWholeBodyMotionClient AimdkDexHandEffectorClient AimdkSystemTelemetryClient]
    array set domain_enums {
        AIMDK_ACTION_IDLE 0
        AIMDK_ACTION_JOINT_CONTROL 1
        AIMDK_ACTION_WHOLE_BODY 2
        AIMDK_HAND_OMNI 1
        AIMDK_AUDIO_DUPLEX 2
        AIMDK_POWER_ACTIVE 1
        AIMDK_SAFETY_OK 0
        AIMDK_SAFETY_ESTOP 3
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
    proc aimdk_lifecycle_cmd_sample {} { return [dict create action_mode_code 2 power_domain_idx 1 enable_motion_bit 1 head_follow_bit 1 watchdog_ms 100] }
    proc aimdk_lifecycle_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r action_mode_code] || ![is_int_in [dict get $r action_mode_code] 0 8]} { return 0 }
        if {![dict exists $r power_domain_idx] || ![is_int_in [dict get $r power_domain_idx] 0 7]} { return 0 }
        if {![dict exists $r enable_motion_bit] || ![is_int_in [dict get $r enable_motion_bit] 0 1]} { return 0 }
        if {![dict exists $r head_follow_bit] || ![is_int_in [dict get $r head_follow_bit] 0 1]} { return 0 }
        if {![dict exists $r watchdog_ms] || ![is_int_in [dict get $r watchdog_ms] 10 5000]} { return 0 }
        return 1
    }
    proc aimdk_lifecycle_cmd_encode {r} {
        if {![aimdk_lifecycle_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464992257]
        foreach _wb [write_i32_le [dict get $r action_mode_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r power_domain_idx]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r enable_motion_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r head_follow_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r watchdog_ms]] { lappend out $_wb }
        return $out
    }
    proc aimdk_lifecycle_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464992257} { return {} }
        set r [dict create action_mode_code [read_i32_le $b 4] power_domain_idx [read_i32_le $b 8] enable_motion_bit [read_i32_le $b 12] head_follow_bit [read_i32_le $b 16] watchdog_ms [read_i32_le $b 20]]
        if {[aimdk_lifecycle_cmd_validate $r]} { return $r }; return {}
    }
    proc aimdk_whole_body_joint_cmd_sample {} { return [dict create limb_group_idx 1 joint_slot_idx 6 pos_target_mrad 520 vel_limit_mrad_s 1200 effort_limit_mnm 22000] }
    proc aimdk_whole_body_joint_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r limb_group_idx] || ![is_int_in [dict get $r limb_group_idx] 0 5]} { return 0 }
        if {![dict exists $r joint_slot_idx] || ![is_int_in [dict get $r joint_slot_idx] 0 31]} { return 0 }
        if {![dict exists $r pos_target_mrad] || ![is_int_in [dict get $r pos_target_mrad] -3142 3142]} { return 0 }
        if {![dict exists $r vel_limit_mrad_s] || ![is_int_in [dict get $r vel_limit_mrad_s] -6000 6000]} { return 0 }
        if {![dict exists $r effort_limit_mnm] || ![is_int_in [dict get $r effort_limit_mnm] -150000 150000]} { return 0 }
        return 1
    }
    proc aimdk_whole_body_joint_cmd_encode {r} {
        if {![aimdk_whole_body_joint_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464992258]
        foreach _wb [write_i32_le [dict get $r limb_group_idx]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r joint_slot_idx]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r pos_target_mrad]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r vel_limit_mrad_s]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r effort_limit_mnm]] { lappend out $_wb }
        return $out
    }
    proc aimdk_whole_body_joint_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464992258} { return {} }
        set r [dict create limb_group_idx [read_i32_le $b 4] joint_slot_idx [read_i32_le $b 8] pos_target_mrad [read_i32_le $b 12] vel_limit_mrad_s [read_i32_le $b 16] effort_limit_mnm [read_i32_le $b 20]]
        if {[aimdk_whole_body_joint_cmd_validate $r]} { return $r }; return {}
    }
    proc aimdk_dex_hand_cmd_sample {} { return [dict create hand_side_code 1 finger_mask 31 closure_permille 680 speed_permille 450 tactile_cap_mn 8000] }
    proc aimdk_dex_hand_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r hand_side_code] || ![is_int_in [dict get $r hand_side_code] 0 1]} { return 0 }
        if {![dict exists $r finger_mask] || ![is_int_in [dict get $r finger_mask] 0 31]} { return 0 }
        if {![dict exists $r closure_permille] || ![is_int_in [dict get $r closure_permille] 0 1000]} { return 0 }
        if {![dict exists $r speed_permille] || ![is_int_in [dict get $r speed_permille] 1 1000]} { return 0 }
        if {![dict exists $r tactile_cap_mn] || ![is_int_in [dict get $r tactile_cap_mn] 100 25000]} { return 0 }
        return 1
    }
    proc aimdk_dex_hand_cmd_encode {r} {
        if {![aimdk_dex_hand_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464992259]
        foreach _wb [write_i32_le [dict get $r hand_side_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r finger_mask]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r closure_permille]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r speed_permille]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r tactile_cap_mn]] { lappend out $_wb }
        return $out
    }
    proc aimdk_dex_hand_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464992259} { return {} }
        set r [dict create hand_side_code [read_i32_le $b 4] finger_mask [read_i32_le $b 8] closure_permille [read_i32_le $b 12] speed_permille [read_i32_le $b 16] tactile_cap_mn [read_i32_le $b 20]]
        if {[aimdk_dex_hand_cmd_validate $r]} { return $r }; return {}
    }
    proc aimdk_system_telemetry_sample {} { return [dict create system_state_code 2 active_dof_cnt 32 pack_voltage_mv 48200 joint_pos_mrad 515 safety_fault_mask 0] }
    proc aimdk_system_telemetry_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r system_state_code] || ![is_int_in [dict get $r system_state_code] 0 8]} { return 0 }
        if {![dict exists $r active_dof_cnt] || ![is_int_in [dict get $r active_dof_cnt] 1 32]} { return 0 }
        if {![dict exists $r pack_voltage_mv] || ![is_int_in [dict get $r pack_voltage_mv] 36000 58800]} { return 0 }
        if {![dict exists $r joint_pos_mrad] || ![is_int_in [dict get $r joint_pos_mrad] -3142 3142]} { return 0 }
        if {![dict exists $r safety_fault_mask] || ![is_int_in [dict get $r safety_fault_mask] 0 255]} { return 0 }
        return 1
    }
    proc aimdk_system_telemetry_encode {r} {
        if {![aimdk_system_telemetry_validate $r]} { return {} }
        set out [write_i32_le 1464992260]
        foreach _wb [write_i32_le [dict get $r system_state_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r active_dof_cnt]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r pack_voltage_mv]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r joint_pos_mrad]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r safety_fault_mask]] { lappend out $_wb }
        return $out
    }
    proc aimdk_system_telemetry_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464992260} { return {} }
        set r [dict create system_state_code [read_i32_le $b 4] active_dof_cnt [read_i32_le $b 8] pack_voltage_mv [read_i32_le $b 12] joint_pos_mrad [read_i32_le $b 16] safety_fault_mask [read_i32_le $b 20]]
        if {[aimdk_system_telemetry_validate $r]} { return $r }; return {}
    }
    variable _aimdk_lifecycle_client_seq 1
    proc aimdk_lifecycle_client_transition_mc_action {cmd {cap 0} {mem 0} {transport {}}} {
        variable _aimdk_lifecycle_client_seq
        set wire [aimdk_lifecycle_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_aimdk_lifecycle_client_seq; incr _aimdk_lifecycle_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _aimdk_whole_body_motion_client_seq 1
    proc aimdk_whole_body_motion_client_publish_whole_body_joints {cmd {cap 0} {mem 0} {transport {}}} {
        variable _aimdk_whole_body_motion_client_seq
        set wire [aimdk_whole_body_joint_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_aimdk_whole_body_motion_client_seq; incr _aimdk_whole_body_motion_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _aimdk_dex_hand_effector_client_seq 1
    proc aimdk_dex_hand_effector_client_set_dex_hand_grasp {cmd {cap 0} {mem 0} {transport {}}} {
        variable _aimdk_dex_hand_effector_client_seq
        set wire [aimdk_dex_hand_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_aimdk_dex_hand_effector_client_seq; incr _aimdk_dex_hand_effector_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _aimdk_system_telemetry_client_seq 1
    proc aimdk_system_telemetry_client_decode_system_telemetry {cmd {cap 0} {mem 0} {transport {}}} {
        variable _aimdk_system_telemetry_client_seq
        set wire [aimdk_system_telemetry_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_aimdk_system_telemetry_client_seq; incr _aimdk_system_telemetry_client_seq
        return [submit_feedback_seq $seq $wire $cap $mem $transport]
    }
    variable mujoco_submit_bytes 288
    variable mujoco_result_bytes 40
    variable mujoco_status_out_of_range 13
    variable mujoco_nq 38
    variable mujoco_nv 37
    variable mujoco_nu 31
    variable mujoco_direct_steps 128
    variable native_method_chunks [list \
        ",AimdkClient::GetMcAction,AimdkClient::SetMcAction,AimdkClient::SetMcPreset,AimdkClient::SetMcInputSource,AimdkClient::GetJointState,AimdkClient::SendJointCommand,AimdkClient::SetHandCommand,AimdkClient::GetHandState,AimdkClient::SetWaistMove,AimdkClient::SetLocomotionVel,AimdkClient::GetImuChest,AimdkClient::GetImuTorso,AimdkClient::GetBatteryState,AimdkClient::TriggerEmergencyStop,AimdkClient::SetHeadGaze,AimdkClient::PlayAudioSegment,AimdkClient::GetTouchSensor,AimdkClient::ClearFault," \
    ]
    variable native_group_chunks [list \
        ",aimdk_msgs,aimdk_mc,aimdk_hand,aimdk_hal," \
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
