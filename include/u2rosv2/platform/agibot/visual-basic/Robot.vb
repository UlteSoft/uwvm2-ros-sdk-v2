Option Strict On
Imports System
Imports System.Runtime.InteropServices

Public Class VbObservationRecord
    Friend Wire As Byte()
    Friend Positions(3) As Integer
    Public Position As Double
    Public Velocity As Double
    Public Effort As Double
    Public ErrorCode As UShort
End Class

Public Module UwRosV2VbRobot
    Public Const ExtensionModule As String = "uwvm_ros_v2.platform_extension.agibot.v1"
    Public Const DefaultVersion As UInteger = 65536UI
    Public Const DefaultProfileId As UInteger = 0UI
    Public Const HasProfile As Boolean = False
    Public Const HasRt As Boolean = False
    Public Const BigEndianCdrFlag As ULong = 1UL << 32
    Public Const RmwBufferFlag As ULong = 1UL << 33
    Public Const ProfileCount As Integer = 5
    Public Const WireTypeCount As Integer = 133
    Public Const OfficialRecordCount As Integer = 133
    Public Const OfficialConstantCount As Integer = 176
    Public Const RouteCount As Integer = 358
    Public Const RouteSampleCount As Integer = 16
    Public Const FeedbackRouteCount As Integer = 200
    Public Const CommandRouteCount As Integer = 158
    Public Const RtOpCount As Integer = 0
    Public Const NativeMethodCount As Integer = 18
    Public Const PROFILE_N_0_8_1 As UInteger = 2049UI
    Public Const PROFILE_N_0_8_2 As UInteger = 2050UI
    Public Const PROFILE_N_0_9_0 As UInteger = 2304UI
    Public Const PROFILE_N_1_0_0 As UInteger = 65536UI
    Public Const PROFILE_N_1_1_0 As UInteger = 65792UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_REGION As UInteger = 29535449UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_ROBOTRESOURCE As UInteger = 59207127UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_GETMCACTION_RESPONSE As UInteger = 71421425UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_RESPONSE As UInteger = 75493749UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_FOCUSRESPONSE As UInteger = 79372236UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_GETALLJOINTSTATE_RESPONSE As UInteger = 140454523UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_MCINPUTACTION As UInteger = 199554265UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_PMUSTATE As UInteger = 204132558UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_GETVOLUME_RESPONSE As UInteger = 209411637UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYEMOJI_RESPONSE As UInteger = 227481519UI
    Public Const WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE As UInteger = 232456162UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_MIGRATESYSTEMSTATE_REQUEST As UInteger = 244023954UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_SETMCPRESETMOTION_REQUEST As UInteger = 299800460UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_MIGRATESYSTEMSTATE_RESPONSE As UInteger = 302389566UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 As UInteger = 330273489UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_GETALLJOINTSTATE_REQUEST As UInteger = 524795941UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_SETAGENTPROPERTIESREQUEST_RESPONSE As UInteger = 534944956UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEO_RESPONSE As UInteger = 538721688UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_QRPOINT As UInteger = 567892440UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_EXECUTEACTIONRESOURCE_REQUEST As UInteger = 646080136UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_HANDCOMMANDARRAY As UInteger = 650602102UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYAUDIOFILE_RESPONSE As UInteger = 657390085UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_GETSTOREDMAPBYNAME_RESPONSE As UInteger = 704737534UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_EXECUTEACTIONRESOURCE_RESPONSE As UInteger = 717098532UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_COMMONTASKRESPONSE As UInteger = 822121622UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_HANDSTATE As UInteger = 917867841UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_MCPRESETMOTION As UInteger = 954120620UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOINFO As UInteger = 975053605UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_JOINTSTATEARRAY As UInteger = 1023290089UI
    Public Const WIRE_TYPE_STD_MSGS_MSG_HEADER As UInteger = 1051438685UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_GETMUTE_REQUEST As UInteger = 1124432708UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST As UInteger = 1129172276UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_SYSTEMSTATUS As UInteger = 1144187586UI
    Public Const WIRE_TYPE_STD_MSGS_MSG_STRING As UInteger = 1195749121UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_RESPONSEHEADER As UInteger = 1215259315UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_GETSYSTEMSTATE_REQUEST As UInteger = 1231454909UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONINFO As UInteger = 1255583339UI
    Public Const WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO As UInteger = 1264000006UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_GETMCACTION_REQUEST As UInteger = 1281697475UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE As UInteger = 1403995258UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_SLAVEDEVICE As UInteger = 1433127574UI
    Public Const WIRE_TYPE_NAV_MSGS_MSG_MAPMETADATA As UInteger = 1471549179UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_DOMAINERRORSTATE As UInteger = 1490444202UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_HANDTOUCHSENSORDATA As UInteger = 1500866717UI
    Public Const WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2 As UInteger = 1505041768UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_MCINPUTSOURCE As UInteger = 1511014142UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST As UInteger = 1535021743UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_SETMICSOURCEREQUEST_RESPONSE As UInteger = 1541351402UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT As UInteger = 1571244019UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE As UInteger = 1619176545UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32 As UInteger = 1666071670UI
    Public Const WIRE_TYPE_SENSOR_MSGS_MSG_IMU As UInteger = 1719955074UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST As UInteger = 1796012017UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_FOCUSREQUESTER As UInteger = 1854586807UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYTTS_RESPONSE As UInteger = 1916496670UI
    Public Const WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY As UInteger = 1939916691UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_GETSTOREDMAPBYNAME_REQUEST As UInteger = 1991924562UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_GETROBOTRESOURCES_RESPONSE As UInteger = 2008906820UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_MCLOCOMOTIONVELOCITY As UInteger = 2055449551UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_PROCESSEDAUDIOOUTPUT As UInteger = 2078619638UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_PLAYTTSREQUEST As UInteger = 2174867189UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_NAVIPOINT As UInteger = 2202565801UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_GETROBOTRESOURCES_REQUEST As UInteger = 2250876200UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_PATH As UInteger = 2276519290UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL As UInteger = 2338832216UI
    Public Const WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST As UInteger = 2356305858UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_SETMCACTION_REQUEST As UInteger = 2360957751UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_MESSAGEHEADER As UInteger = 2385040157UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONCOMMAND As UInteger = 2400132796UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_SETMUTE_RESPONSE As UInteger = 2408898420UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE As UInteger = 2430634955UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_HANDTYPE As UInteger = 2443046388UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_HRPOINT As UInteger = 2468348579UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_REQUESTHEADER As UInteger = 2542151319UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_GETHANDTYPE_RESPONSE As UInteger = 2549948024UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_GETMICSOURCEREQUEST_REQUEST As UInteger = 2615930930UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_COMMONREQUEST As UInteger = 2631304329UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_SETMICSOURCEREQUEST_REQUEST As UInteger = 2661607062UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_MCACTION As UInteger = 2664722207UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_ABANDONAUDIOFOCUS_REQUEST As UInteger = 2688115674UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST As UInteger = 2728878210UI
    Public Const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME As UInteger = 2749373673UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_SETMCPRESETMOTION_RESPONSE As UInteger = 2771569568UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_TOUCHSTATE As UInteger = 2782404985UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYAUDIOFILE_REQUEST As UInteger = 2799952767UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_SETPMULED_REQUEST As UInteger = 2810698406UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_GETMICSOURCEREQUEST_RESPONSE As UInteger = 2820382046UI
    Public Const WIRE_TYPE_SENSOR_MSGS_MSG_COMPRESSEDIMAGE As UInteger = 2849356969UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_SETVOLUME_REQUEST As UInteger = 2940996771UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_CURRENTVERSION As UInteger = 2986673378UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_COMMONRESPONSE As UInteger = 3049146615UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_PLAYSTATECHANGE As UInteger = 3053830960UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_JOINTSTATE As UInteger = 3065066612UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_GETHANDTYPE_REQUEST As UInteger = 3072700052UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_JOINTCOMMANDARRAY As UInteger = 3098650221UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_ABANDONAUDIOFOCUS_RESPONSE As UInteger = 3124937206UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYTTS_REQUEST As UInteger = 3172073970UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_SETAGENTPROPERTIESREQUEST_REQUEST As UInteger = 3173321840UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_REQUESTAUDIOFOCUS_REQUEST As UInteger = 3293174382UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_SETMUTE_REQUEST As UInteger = 3351576344UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTIESVALUE As UInteger = 3364410748UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_PLAYTTSRESPONSE As UInteger = 3385115211UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_GETSYSTEMSTATE_RESPONSE As UInteger = 3425194979UI
    Public Const WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD As UInteger = 3512663715UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_GETCURRENTINPUTSOURCE_RESPONSE As UInteger = 3515973165UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON As UInteger = 3525738587UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_SETMCINPUTSOURCE_RESPONSE As UInteger = 3528953586UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION As UInteger = 3542516987UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_SETMCINPUTSOURCE_REQUEST As UInteger = 3549054894UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOFILE As UInteger = 3579081571UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE2D As UInteger = 3590124308UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_GETMUTE_RESPONSE As UInteger = 3602996008UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTIES As UInteger = 3612583815UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE As UInteger = 3617021779UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_MCCONTROLAREA As UInteger = 3651527387UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_PLAYSTATETYPE As UInteger = 3835341712UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_GETCURRENTINPUTSOURCE_REQUEST As UInteger = 3848593751UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_SETMCACTION_RESPONSE As UInteger = 3876479885UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_AUDIODATA As UInteger = 3918444229UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE As UInteger = 3921713298UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_FACEEMOJISTATUS As UInteger = 3927029944UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOPLAYBACK As UInteger = 3933543948UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_SETVOLUME_RESPONSE As UInteger = 3968781137UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_COMMONSTATE As UInteger = 3995007133UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_HANDSTATEARRAY As UInteger = 4010840554UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_HANDCOMMAND As UInteger = 4083234805UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_JOINTCOMMAND As UInteger = 4090886800UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_REQUESTAUDIOFOCUS_RESPONSE As UInteger = 4137658290UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_QRCODE As UInteger = 4199916347UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_SETPMULED_RESPONSE As UInteger = 4207122938UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOCAPTURE As UInteger = 4228398433UI
    Public Const WIRE_TYPE_AIMDK_MSGS_SRV_GETVOLUME_REQUEST As UInteger = 4271663983UI
    Public Const WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONSTATUS As UInteger = 4286400681UI
    Public Const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_DUPLEX_TIMEOUT As Integer = 5
    Public Const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_ENVIRONMENT_SWITCH As Integer = 6
    Public Const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_GREET As Integer = 3
    Public Const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_HEAD_FOLLOW As Integer = 4
    Public Const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_LANGUAGE As Integer = 1
    Public Const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_LANGUAGE_LIST As Integer = 9
    Public Const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_RUN_MODE As Integer = 2
    Public Const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_SITE_SWITCH As Integer = 8
    Public Const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_UNDEFINED As Integer = 0
    Public Const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_WELCOME_STATUS As Integer = 7
    Public Const CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_BEGIN As Integer = 1
    Public Const CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_END As Integer = 3
    Public Const CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_NONE As Integer = 0
    Public Const CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_PROCESSING As Integer = 2
    Public Const CONST_AIMDK_MSGS_MSG_COMMONSTATE_ABORTED As Integer = 3
    Public Const CONST_AIMDK_MSGS_MSG_COMMONSTATE_CREATED As Integer = 300
    Public Const CONST_AIMDK_MSGS_MSG_COMMONSTATE_FAILURE As Integer = 2
    Public Const CONST_AIMDK_MSGS_MSG_COMMONSTATE_INVALID As Integer = 5
    Public Const CONST_AIMDK_MSGS_MSG_COMMONSTATE_IN_MANUAL As Integer = 6
    Public Const CONST_AIMDK_MSGS_MSG_COMMONSTATE_NOT_READY As Integer = 100
    Public Const CONST_AIMDK_MSGS_MSG_COMMONSTATE_PENDING As Integer = 200
    Public Const CONST_AIMDK_MSGS_MSG_COMMONSTATE_RUNNING As Integer = 400
    Public Const CONST_AIMDK_MSGS_MSG_COMMONSTATE_SUCCESS As Integer = 1
    Public Const CONST_AIMDK_MSGS_MSG_COMMONSTATE_TIMEOUT As Integer = 4
    Public Const CONST_AIMDK_MSGS_MSG_COMMONSTATE_UNKNOWN As Integer = 0
    Public Const CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DAMPING As Integer = 1
    Public Const CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DISABLE As Integer = 3
    Public Const CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DISCONNECT As Integer = 4
    Public Const CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_NONE As Integer = 0
    Public Const CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_POWERDOWN As Integer = 2
    Public Const CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_FINISHED As Integer = 3
    Public Const CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_IDLE As Integer = 0
    Public Const CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_RUNNING As Integer = 2
    Public Const CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_START As Integer = 1
    Public Const CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_STOPPED As Integer = 4
    Public Const CONST_AIMDK_MSGS_MSG_HANDTYPE_CLAW As Integer = 2
    Public Const CONST_AIMDK_MSGS_MSG_HANDTYPE_ERROR As Integer = 255
    Public Const CONST_AIMDK_MSGS_MSG_HANDTYPE_LEISAI_NIMBLE_HANDS As Integer = 3
    Public Const CONST_AIMDK_MSGS_MSG_HANDTYPE_NIMBLE_HANDS As Integer = 1
    Public Const CONST_AIMDK_MSGS_MSG_HANDTYPE_NONE As Integer = 0
    Public Const CONST_AIMDK_MSGS_MSG_MCACTION_ASCEND_STAIRS As Integer = 2006
    Public Const CONST_AIMDK_MSGS_MSG_MCACTION_CROUCH_DOWN_DEFAULT As Integer = 2002
    Public Const CONST_AIMDK_MSGS_MSG_MCACTION_DAMPING_DEFAULT As Integer = 3
    Public Const CONST_AIMDK_MSGS_MSG_MCACTION_DESCEND_STAIRS As Integer = 2008
    Public Const CONST_AIMDK_MSGS_MSG_MCACTION_JOINT_DEFAULT As Integer = 100
    Public Const CONST_AIMDK_MSGS_MSG_MCACTION_JOINT_FREEZE As Integer = 101
    Public Const CONST_AIMDK_MSGS_MSG_MCACTION_LIE_DOWN_DEFAULT As Integer = 2004
    Public Const CONST_AIMDK_MSGS_MSG_MCACTION_LOCOMOTION_DEFAULT As Integer = 300
    Public Const CONST_AIMDK_MSGS_MSG_MCACTION_LOCOMOTION_STEP As Integer = 302
    Public Const CONST_AIMDK_MSGS_MSG_MCACTION_PASSIVE_DEFAULT As Integer = 1
    Public Const CONST_AIMDK_MSGS_MSG_MCACTION_RUN_DEFAULT As Integer = 301
    Public Const CONST_AIMDK_MSGS_MSG_MCACTION_SIT_DOWN_DEFAULT As Integer = 2000
    Public Const CONST_AIMDK_MSGS_MSG_MCACTION_SOFT_EMERGENCY_STOP As Integer = 2
    Public Const CONST_AIMDK_MSGS_MSG_MCACTION_STAND_BODY_CONTROL As Integer = 201
    Public Const CONST_AIMDK_MSGS_MSG_MCACTION_STAND_DEFAULT As Integer = 200
    Public Const CONST_AIMDK_MSGS_MSG_MCACTION_STAND_UP_DEFAULT As Integer = 2005
    Public Const CONST_AIMDK_MSGS_MSG_MCACTION_VR_REMOTE_CONTROLLER As Integer = 400
    Public Const CONST_AIMDK_MSGS_MSG_MCACTION_ZERO_TORQUE_DEFAULT As Integer = 4
    Public Const CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_IDLE As Integer = 0
    Public Const CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_RUNNING As Integer = 100
    Public Const CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_TRANSITION As Integer = 200
    Public Const CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_HEAD As Integer = 4
    Public Const CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_LEFT_HAND As Integer = 1
    Public Const CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_NONE As Integer = 0
    Public Const CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_RIGHT_HAND As Integer = 2
    Public Const CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_WAIST As Integer = 8
    Public Const CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_ADD As Integer = 1001
    Public Const CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_DELETE As Integer = 1003
    Public Const CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_DISABLE As Integer = 2002
    Public Const CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_ENABLE As Integer = 2001
    Public Const CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_MODIFY As Integer = 1002
    Public Const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_CLAP_HAND As Integer = 1008
    Public Const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_CLIPFIST As Integer = 1009
    Public Const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_FLYING_KISS_HAND As Integer = 1004
    Public Const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_HITCLAP As Integer = 3015
    Public Const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BASSDANCE1 As Integer = 3013
    Public Const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BASSDANCE2 As Integer = 3014
    Public Const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BLOWKISS As Integer = 3012
    Public Const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BOW As Integer = 3001
    Public Const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_CHEER As Integer = 3011
    Public Const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_CHESTWAVE As Integer = 3010
    Public Const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_HANDX As Integer = 3009
    Public Const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_HUG As Integer = 3008
    Public Const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_LIGHTWAVE As Integer = 3007
    Public Const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_LIKE As Integer = 3002
    Public Const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_PHOTOPOSTURE As Integer = 3018
    Public Const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_PHOTOTRIPPLEPOSTURE As Integer = 3019
    Public Const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SAD As Integer = 3006
    Public Const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SPEAK As Integer = 3016
    Public Const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SWEATHEART As Integer = 3004
    Public Const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_YE As Integer = 3003
    Public Const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_POINT_HEAD As Integer = 4001
    Public Const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_RAISE_HAND As Integer = 1001
    Public Const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SALUTE As Integer = 1013
    Public Const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SHAKE_HAND As Integer = 1003
    Public Const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SHAKE_HEAD As Integer = 4002
    Public Const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_TURN_WAVE_HAND As Integer = 2001
    Public Const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_WAVE_HAND As Integer = 1002
    Public Const CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_CLOSED As Integer = 0
    Public Const CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_PLAYING As Integer = 1
    Public Const CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_STOPED As Integer = 2
    Public Const CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_CLOSURE As Integer = 1
    Public Const CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_LINES As Integer = 2
    Public Const CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_UNDEFINED As Integer = 0
    Public Const CONST_AIMDK_MSGS_MSG_REGION_REGION_UNDEFINED As Integer = 0
    Public Const CONST_AIMDK_MSGS_MSG_REGION_REGION_VIRTUAL_WALL As Integer = 2
    Public Const CONST_AIMDK_MSGS_MSG_REGION_REGION_WORKING_SPACE As Integer = 1
    Public Const CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_FALLBACK As Integer = 4
    Public Const CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_FALLBACK_MOVE As Integer = 5
    Public Const CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_INITIAL As Integer = 0
    Public Const CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_MOVE As Integer = 2
    Public Const CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_READY As Integer = 1
    Public Const CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_ROLLBACK As Integer = 3
    Public Const CONST_AIMDK_MSGS_MSG_TOUCHSTATE_IDLE As Integer = 1
    Public Const CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_ONCE As Integer = 4
    Public Const CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_TRIPLE As Integer = 6
    Public Const CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_TWICE As Integer = 5
    Public Const CONST_AIMDK_MSGS_MSG_TOUCHSTATE_SLIDE As Integer = 3
    Public Const CONST_AIMDK_MSGS_MSG_TOUCHSTATE_TOUCH As Integer = 2
    Public Const CONST_AIMDK_MSGS_MSG_TOUCHSTATE_UNKNOWN As Integer = 0
    Public Const CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_BACKGROUND_L1 As Integer = 1
    Public Const CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_INTERACTION_L6 As Integer = 6
    Public Const CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_MISSION_L4 As Integer = 4
    Public Const CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SAFETY_L10 As Integer = 10
    Public Const CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SERVICE_L2 As Integer = 2
    Public Const CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SYSTEM_L7 As Integer = 7
    Public Const CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_UNKNOWN As Integer = 0
    Public Const CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_WARNING_L8 As Integer = 8
    Public Const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ABNORMAL As Integer = 70
    Public Const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ACTCUTE As Integer = 150
    Public Const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ADORE As Integer = 200
    Public Const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ANGRY As Integer = 180
    Public Const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_BORING_1 As Integer = 60
    Public Const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CHARGE As Integer = 220
    Public Const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CLOSE As Integer = 40
    Public Const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CONFUSE As Integer = 130
    Public Const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEADORE As Integer = 210
    Public Const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEANGRY As Integer = 190
    Public Const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEHAPPY_1 As Integer = 100
    Public Const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEHAPPY_2 As Integer = 101
    Public Const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_HAPPY As Integer = 90
    Public Const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_OPEN As Integer = 50
    Public Const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SAD As Integer = 110
    Public Const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SERIOUS As Integer = 160
    Public Const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SHOCK As Integer = 140
    Public Const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SLEEPY As Integer = 80
    Public Const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SYMPATHY As Integer = 120
    Public Const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_THINKING As Integer = 170
    Public Const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_BLINK As Integer = 1
    Public Const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CALM_1 As Integer = 10
    Public Const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CALM_2 As Integer = 11
    Public Const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_1 As Integer = 30
    Public Const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_2 As Integer = 31
    Public Const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_3 As Integer = 32
    Public Const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_4 As Integer = 33
    Public Const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_GAME As Integer = 20
    Public Const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_MODE_LOOP As Integer = 2
    Public Const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_MODE_ONCE As Integer = 1
    Public Const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_UNKNOWN As Integer = 0
    Public Const CONST_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST_EMOTION_MODE_LOOP As Integer = 2
    Public Const CONST_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST_EMOTION_MODE_ONCE As Integer = 1
    Public Const CONST_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST_EMOTION_MODE_LOOP As Integer = 2
    Public Const CONST_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST_EMOTION_MODE_ONCE As Integer = 1
    Public Const CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_BREATH As Integer = 1
    Public Const CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_CONSTANT As Integer = 0
    Public Const CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_FLASH As Integer = 2
    Public Const CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_FLOW As Integer = 3
    Public Const CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_MAX As Integer = 4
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
            Case 0: Return ",aimdk_msgs/msg/AgentProperties,aimdk_msgs/msg/AgentPropertiesValue,aimdk_msgs/msg/AgentPropertyIdType,aimdk_msgs/msg/AudioCapture,aimdk_msgs/msg/AudioData,aimdk_msgs/msg/AudioFile,aimdk_msgs/msg/AudioInfo,aimdk_msgs/msg/AudioPlayback,aimdk_msgs/msg/AudioVadStateType,aimdk_msgs/msg/CommonRequest,aimdk_msgs/msg/CommonResponse,aimdk_msgs/msg/CommonState,aimdk_msgs/msg/CommonTaskResponse,aimdk_msgs/msg/CurrentVersion,aimdk_msgs/msg/DomainErrorState,aimdk_msgs/msg/FaceEmojiStatus,aimdk_msgs/msg/FocusRequester,aimdk_msgs/msg/FocusResponse,aimdk_msgs/msg/HRPoint,aimdk_msgs/msg/HandCommand,aimdk_msgs/msg/HandCommandArray,aimdk_msgs/msg/HandState,aimdk_msgs/msg/HandStateArray,aimdk_msgs/msg/HandTouchSensorData,aimdk_msgs/msg/HandType,aimdk_msgs/msg/JointCommand,aimdk_msgs/msg/JointCommandArray,aimdk_msgs/msg/JointState,aimdk_msgs/msg/JointStateArray,aimdk_msgs/msg/McAction,aimdk_msgs/msg/McActionCommand,aimdk_msgs/msg/McActionInfo,aimdk_msgs/msg/McActionStatus,aimdk_msgs/msg/McControlArea,aimdk_msgs/msg/McInputAction,aimdk_msgs/msg/McInputSource,aimdk_msgs/msg/McLocomotionVelocity,aimdk_msgs/msg/McPresetMotion,aimdk_msgs/msg/MessageHeader,aimdk_msgs/msg/NaviPoint,aimdk_msgs/msg/Path,aimdk_msgs/msg/PlayStateChange,aimdk_msgs/msg/PlayStateType,aimdk_msgs/msg/PlayTtsRequest,aimdk_msgs/msg/PlayTtsResponse,aimdk_msgs/msg/PmuState,aimdk_msgs/msg/ProcessedAudioOutput,aimdk_msgs/msg/QRCode,aimdk_msgs/msg/QRPoint,aimdk_msgs/msg/Region,aimdk_msgs/msg/RequestHeader,aimdk_msgs/msg/ResponseHeader,aimdk_msgs/msg/RobotResource,aimdk_msgs/msg/SlaveDevice,aimdk_msgs/msg/SystemStatus,aimdk_msgs/msg/TouchState,aimdk_msgs/msg/TtsPriorityLevel,aimdk_msgs/srv/AbandonAudioFocus_Request,aimdk_msgs/srv/AbandonAudioFocus_Response,aimdk_msgs/srv/ExecuteActionResource_Request,"
            Case 1: Return ",aimdk_msgs/srv/ExecuteActionResource_Response,aimdk_msgs/srv/GetAllJointState_Request,aimdk_msgs/srv/GetAllJointState_Response,aimdk_msgs/srv/GetCurrentInputSource_Request,aimdk_msgs/srv/GetCurrentInputSource_Response,aimdk_msgs/srv/GetHandType_Request,aimdk_msgs/srv/GetHandType_Response,aimdk_msgs/srv/GetMcAction_Request,aimdk_msgs/srv/GetMcAction_Response,aimdk_msgs/srv/GetMicSourceRequest_Request,aimdk_msgs/srv/GetMicSourceRequest_Response,aimdk_msgs/srv/GetMute_Request,aimdk_msgs/srv/GetMute_Response,aimdk_msgs/srv/GetRobotResources_Request,aimdk_msgs/srv/GetRobotResources_Response,aimdk_msgs/srv/GetStoredMapByName_Request,aimdk_msgs/srv/GetStoredMapByName_Response,aimdk_msgs/srv/GetSystemState_Request,aimdk_msgs/srv/GetSystemState_Response,aimdk_msgs/srv/GetVolume_Request,aimdk_msgs/srv/GetVolume_Response,aimdk_msgs/srv/MigrateSystemState_Request,aimdk_msgs/srv/MigrateSystemState_Response,aimdk_msgs/srv/PlayAudioFile_Request,aimdk_msgs/srv/PlayAudioFile_Response,aimdk_msgs/srv/PlayEmoji_Request,aimdk_msgs/srv/PlayEmoji_Response,aimdk_msgs/srv/PlayTts_Request,aimdk_msgs/srv/PlayTts_Response,aimdk_msgs/srv/PlayVideoGroup_Request,aimdk_msgs/srv/PlayVideoGroup_Response,aimdk_msgs/srv/PlayVideo_Request,aimdk_msgs/srv/PlayVideo_Response,aimdk_msgs/srv/RequestAudioFocus_Request,aimdk_msgs/srv/RequestAudioFocus_Response,aimdk_msgs/srv/SetAgentPropertiesRequest_Request,aimdk_msgs/srv/SetAgentPropertiesRequest_Response,aimdk_msgs/srv/SetMcAction_Request,aimdk_msgs/srv/SetMcAction_Response,aimdk_msgs/srv/SetMcInputSource_Request,aimdk_msgs/srv/SetMcInputSource_Response,aimdk_msgs/srv/SetMcPresetMotion_Request,aimdk_msgs/srv/SetMcPresetMotion_Response,aimdk_msgs/srv/SetMicSourceRequest_Request,aimdk_msgs/srv/SetMicSourceRequest_Response,aimdk_msgs/srv/SetMute_Request,"
            Case 2: Return ",aimdk_msgs/srv/SetMute_Response,aimdk_msgs/srv/SetPmuLed_Request,aimdk_msgs/srv/SetPmuLed_Response,aimdk_msgs/srv/SetVolume_Request,aimdk_msgs/srv/SetVolume_Response,builtin_interfaces/msg/Time,geometry_msgs/msg/Point,geometry_msgs/msg/Point32,geometry_msgs/msg/Polygon,geometry_msgs/msg/Pose,geometry_msgs/msg/Pose2D,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistWithCovariance,geometry_msgs/msg/Vector3,nav_msgs/msg/MapMetaData,nav_msgs/msg/Odometry,sensor_msgs/msg/CameraInfo,sensor_msgs/msg/CompressedImage,sensor_msgs/msg/Image,sensor_msgs/msg/Imu,sensor_msgs/msg/PointCloud2,sensor_msgs/msg/PointField,sensor_msgs/msg/RegionOfInterest,std_msgs/msg/Header,std_msgs/msg/String,"
            Case Else: Return ""
        End Select
    End Function

    Private Function RouteChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",/agent/process_audio_output,/aima/hal/imu/chest/state,/aima/hal/imu/torso/state,/aima/hal/joint/arm/command,/aima/hal/joint/arm/state,/aima/hal/joint/hand/command,/aimdk_5Fmsgs/srv/GetAllJointState,/aimdk_5Fmsgs/srv/GetCurrentInputSource,/aimdk_5Fmsgs/srv/GetHandType,/aimdk_5Fmsgs/srv/GetMcAction,/aimdk_5Fmsgs/srv/GetMute,/aima/hal/joint/arm/command,/aima/hal/joint/hand/command,/aima/hal/joint/head/command,/aima/hal/joint/leg/command,/aima/hal/joint/waist/command,"
            Case Else: Return ""
        End Select
    End Function

    Private Function FeedbackRouteChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",/agent/process_audio_output,/aima/hal/imu/chest/state,/aima/hal/imu/torso/state,/aima/hal/joint/arm/command,/aima/hal/joint/arm/state,/aima/hal/joint/hand/command,"
            Case Else: Return ""
        End Select
    End Function

    Private Function CommandRouteChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",/aimdk_5Fmsgs/srv/GetAllJointState,/aimdk_5Fmsgs/srv/GetCurrentInputSource,/aimdk_5Fmsgs/srv/GetHandType,/aimdk_5Fmsgs/srv/GetMcAction,/aimdk_5Fmsgs/srv/GetMute,/aima/hal/joint/head/command,/aima/hal/joint/leg/command,/aima/hal/joint/waist/command,"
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

    <DllImport("wros_platform", EntryPoint:="wros_plat_agibot_version")>
    Public Function RawVersion() As UInteger
    End Function
    Public Function RawProfile() As UInteger
        Return 0UI
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_agibot_cdr_decode")>
    Public Function RawDecode(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_agibot_cdr_encode")>
    Public Function RawEncode(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_agibot_feedback_submit")>
    Public Function RawFeedbackSubmit(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_agibot_feedback_take")>
    Public Function RawFeedbackTake(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_agibot_command_submit")>
    Public Function RawCommandSubmit(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_agibot_command_result")>
    Public Function RawCommandResult(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function

    Public Function SampleObservation() As VbObservationRecord
        Dim rec As New VbObservationRecord()
        rec.Position = CDbl(0.5)
        rec.Velocity = CDbl(-0.25)
        rec.Effort = CDbl(1.75)
        rec.ErrorCode = CUShort(257)
        Return rec
    End Function

    Public Function DecodeObservation(ByVal data As Byte()) As VbObservationRecord
        If data Is Nothing Then Return Nothing
        Dim rec As New VbObservationRecord()
        data = DirectCast(data.Clone(), Byte())
        rec.Wire = data
        Dim bits As ULong = 0UL
        Dim raw As Byte()
        If Not UwRosV2VbObs.ProjectAt(data, data.Length, 1, 1, 0, bits, rec.Positions(0)) Then Return Nothing
        raw = BitConverter.GetBytes(bits)
        rec.Position = BitConverter.ToDouble(raw, 0)
        If Not UwRosV2VbObs.ProjectAt(data, data.Length, 1, 2, 0, bits, rec.Positions(1)) Then Return Nothing
        raw = BitConverter.GetBytes(bits)
        rec.Velocity = BitConverter.ToDouble(raw, 0)
        If Not UwRosV2VbObs.ProjectAt(data, data.Length, 1, 3, 0, bits, rec.Positions(2)) Then Return Nothing
        raw = BitConverter.GetBytes(bits)
        rec.Effort = BitConverter.ToDouble(raw, 0)
        If Not UwRosV2VbObs.ProjectAt(data, data.Length, 1, 4, 0, bits, rec.Positions(3)) Then Return Nothing
        raw = BitConverter.GetBytes(bits)
        rec.ErrorCode = BitConverter.ToUInt16(raw, 0)
        Return rec
    End Function

    Public Function EncodeObservation(ByVal rec As VbObservationRecord, ByVal dst As Byte()) As Integer
        If rec Is Nothing Then Return -1
        Dim baseFrame As Byte() = If(rec.Wire, UwRosV2VbObs.SampleFrame())
        If rec Is Nothing OrElse dst Is Nothing OrElse dst.Length < baseFrame.Length Then Return -1
        Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length)
        Dim fb As Byte()
        Dim at0 As Integer = If(rec.Wire Is Nothing, 20, rec.Positions(0))
        fb = BitConverter.GetBytes(rec.Position)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(fb)
        Array.Copy(fb, 0, dst, at0, 8)
        If baseFrame(1) = 0 Then Array.Reverse(dst, at0, 8)
        Dim at1 As Integer = If(rec.Wire Is Nothing, 28, rec.Positions(1))
        fb = BitConverter.GetBytes(rec.Velocity)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(fb)
        Array.Copy(fb, 0, dst, at1, 8)
        If baseFrame(1) = 0 Then Array.Reverse(dst, at1, 8)
        Dim at2 As Integer = If(rec.Wire Is Nothing, 36, rec.Positions(2))
        fb = BitConverter.GetBytes(rec.Effort)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(fb)
        Array.Copy(fb, 0, dst, at2, 8)
        If baseFrame(1) = 0 Then Array.Reverse(dst, at2, 8)
        Dim at3 As Integer = If(rec.Wire Is Nothing, 44, rec.Positions(3))
        fb = BitConverter.GetBytes(rec.ErrorCode)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(fb)
        Array.Copy(fb, 0, dst, at3, 2)
        If baseFrame(1) = 0 Then Array.Reverse(dst, at3, 2)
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
    Public Const AIMDK_ACTION_IDLE As Integer = 0
    Public Const AIMDK_ACTION_JOINT_CONTROL As Integer = 1
    Public Const AIMDK_ACTION_WHOLE_BODY As Integer = 2
    Public Const AIMDK_HAND_OMNI As Integer = 1
    Public Const AIMDK_AUDIO_DUPLEX As Integer = 2
    Public Const AIMDK_POWER_ACTIVE As Integer = 1
    Public Const AIMDK_SAFETY_OK As Integer = 0
    Public Const AIMDK_SAFETY_ESTOP As Integer = 3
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
    Public Const MujocoNq As Integer = 38
    Public Const MujocoNv As Integer = 37
    Public Const MujocoNu As Integer = 31
    Public Const MujocoDirectSteps As Integer = 128
    Private Function NativeMethodChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",AimdkClient::GetMcAction,AimdkClient::SetMcAction,AimdkClient::SetMcPreset,AimdkClient::SetMcInputSource,AimdkClient::GetJointState,AimdkClient::SendJointCommand,AimdkClient::SetHandCommand,AimdkClient::GetHandState,AimdkClient::SetWaistMove,AimdkClient::SetLocomotionVel,AimdkClient::GetImuChest,AimdkClient::GetImuTorso,AimdkClient::GetBatteryState,AimdkClient::TriggerEmergencyStop,AimdkClient::SetHeadGaze,AimdkClient::PlayAudioSegment,AimdkClient::GetTouchSensor,AimdkClient::ClearFault,"
            Case Else: Return ""
        End Select
    End Function
    Private Function NativeGroupChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",aimdk_msgs,aimdk_mc,aimdk_hand,aimdk_hal,"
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

Public Class AimdkLifecycleCmd
    Public Const Magic As Integer = 1464992257
    Public ActionModeCode As Integer
    Public PowerDomainIdx As Integer
    Public EnableMotionBit As Integer
    Public HeadFollowBit As Integer
    Public WatchdogMs As Integer
    Public Shared Function Sample() As AimdkLifecycleCmd
        Dim r As New AimdkLifecycleCmd()
        r.ActionModeCode = 2
        r.PowerDomainIdx = 1
        r.EnableMotionBit = 1
        r.HeadFollowBit = 1
        r.WatchdogMs = 100
        Return r
    End Function
    Public Function Validate() As Boolean
        If ActionModeCode < 0 OrElse ActionModeCode > 8 Then Return False
        If PowerDomainIdx < 0 OrElse PowerDomainIdx > 7 Then Return False
        If EnableMotionBit < 0 OrElse EnableMotionBit > 1 Then Return False
        If HeadFollowBit < 0 OrElse HeadFollowBit > 1 Then Return False
        If WatchdogMs < 10 OrElse WatchdogMs > 5000 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, ActionModeCode)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, PowerDomainIdx)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, EnableMotionBit)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, HeadFollowBit)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, WatchdogMs)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As AimdkLifecycleCmd
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New AimdkLifecycleCmd()
        r.ActionModeCode = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.PowerDomainIdx = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.EnableMotionBit = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.HeadFollowBit = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.WatchdogMs = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class AimdkWholeBodyJointCmd
    Public Const Magic As Integer = 1464992258
    Public LimbGroupIdx As Integer
    Public JointSlotIdx As Integer
    Public PosTargetMrad As Integer
    Public VelLimitMradS As Integer
    Public EffortLimitMnm As Integer
    Public Shared Function Sample() As AimdkWholeBodyJointCmd
        Dim r As New AimdkWholeBodyJointCmd()
        r.LimbGroupIdx = 1
        r.JointSlotIdx = 6
        r.PosTargetMrad = 520
        r.VelLimitMradS = 1200
        r.EffortLimitMnm = 22000
        Return r
    End Function
    Public Function Validate() As Boolean
        If LimbGroupIdx < 0 OrElse LimbGroupIdx > 5 Then Return False
        If JointSlotIdx < 0 OrElse JointSlotIdx > 31 Then Return False
        If PosTargetMrad < -3142 OrElse PosTargetMrad > 3142 Then Return False
        If VelLimitMradS < -6000 OrElse VelLimitMradS > 6000 Then Return False
        If EffortLimitMnm < -150000 OrElse EffortLimitMnm > 150000 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, LimbGroupIdx)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, JointSlotIdx)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, PosTargetMrad)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, VelLimitMradS)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, EffortLimitMnm)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As AimdkWholeBodyJointCmd
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New AimdkWholeBodyJointCmd()
        r.LimbGroupIdx = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.JointSlotIdx = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.PosTargetMrad = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.VelLimitMradS = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.EffortLimitMnm = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class AimdkDexHandCmd
    Public Const Magic As Integer = 1464992259
    Public HandSideCode As Integer
    Public FingerMask As Integer
    Public ClosurePermille As Integer
    Public SpeedPermille As Integer
    Public TactileCapMn As Integer
    Public Shared Function Sample() As AimdkDexHandCmd
        Dim r As New AimdkDexHandCmd()
        r.HandSideCode = 1
        r.FingerMask = 31
        r.ClosurePermille = 680
        r.SpeedPermille = 450
        r.TactileCapMn = 8000
        Return r
    End Function
    Public Function Validate() As Boolean
        If HandSideCode < 0 OrElse HandSideCode > 1 Then Return False
        If FingerMask < 0 OrElse FingerMask > 31 Then Return False
        If ClosurePermille < 0 OrElse ClosurePermille > 1000 Then Return False
        If SpeedPermille < 1 OrElse SpeedPermille > 1000 Then Return False
        If TactileCapMn < 100 OrElse TactileCapMn > 25000 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, HandSideCode)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, FingerMask)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, ClosurePermille)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, SpeedPermille)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, TactileCapMn)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As AimdkDexHandCmd
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New AimdkDexHandCmd()
        r.HandSideCode = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.FingerMask = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.ClosurePermille = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.SpeedPermille = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.TactileCapMn = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class AimdkSystemTelemetry
    Public Const Magic As Integer = 1464992260
    Public SystemStateCode As Integer
    Public ActiveDofCnt As Integer
    Public PackVoltageMv As Integer
    Public JointPosMrad As Integer
    Public SafetyFaultMask As Integer
    Public Shared Function Sample() As AimdkSystemTelemetry
        Dim r As New AimdkSystemTelemetry()
        r.SystemStateCode = 2
        r.ActiveDofCnt = 32
        r.PackVoltageMv = 48200
        r.JointPosMrad = 515
        r.SafetyFaultMask = 0
        Return r
    End Function
    Public Function Validate() As Boolean
        If SystemStateCode < 0 OrElse SystemStateCode > 8 Then Return False
        If ActiveDofCnt < 1 OrElse ActiveDofCnt > 32 Then Return False
        If PackVoltageMv < 36000 OrElse PackVoltageMv > 58800 Then Return False
        If JointPosMrad < -3142 OrElse JointPosMrad > 3142 Then Return False
        If SafetyFaultMask < 0 OrElse SafetyFaultMask > 255 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, SystemStateCode)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, ActiveDofCnt)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, PackVoltageMv)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, JointPosMrad)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, SafetyFaultMask)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As AimdkSystemTelemetry
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New AimdkSystemTelemetry()
        r.SystemStateCode = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.ActiveDofCnt = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.PackVoltageMv = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.JointPosMrad = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.SafetyFaultMask = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class AimdkLifecycleClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function TransitionMcAction(ByVal cmd As AimdkLifecycleCmd, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI
        Dim wire(23) As Byte
        If cmd.Encode(wire) <> 24 Then Return 22UI
        Dim seq As ULong = NextSeq
        NextSeq += 1UL
        Return Client.SubmitCommandSeq(seq, wire, dst, written)
    End Function
End Class

Public Class AimdkWholeBodyMotionClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function PublishWholeBodyJoints(ByVal cmd As AimdkWholeBodyJointCmd, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI
        Dim wire(23) As Byte
        If cmd.Encode(wire) <> 24 Then Return 22UI
        Dim seq As ULong = NextSeq
        NextSeq += 1UL
        Return Client.SubmitCommandSeq(seq, wire, dst, written)
    End Function
End Class

Public Class AimdkDexHandEffectorClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function SetDexHandGrasp(ByVal cmd As AimdkDexHandCmd, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI
        Dim wire(23) As Byte
        If cmd.Encode(wire) <> 24 Then Return 22UI
        Dim seq As ULong = NextSeq
        NextSeq += 1UL
        Return Client.SubmitCommandSeq(seq, wire, dst, written)
    End Function
End Class

Public Class AimdkSystemTelemetryClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function DecodeSystemTelemetry(ByVal cmd As AimdkSystemTelemetry, ByVal dst As Byte(), ByRef written As Integer) As UInteger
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
