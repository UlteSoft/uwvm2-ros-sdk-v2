# Complete agibot Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.
import wros_platform_obs

const ExtensionModule* = "uwvm_ros_v2.platform_extension.agibot.v1"
const DefaultVersion* = 65536'u32
const DefaultProfileId* = 0'u32
const HasProfile* = false
const HasRt* = false
const BigEndianCdrFlag* = 1'u64 shl 32
const RmwBufferFlag* = 1'u64 shl 33
const WireTypeCount* = 133
const ProfileCount* = 5
const OfficialRecordCount* = 133
const OfficialConstantCount* = 176
const RouteCount* = 358
const RouteSampleCount* = 16
const FeedbackRouteCount* = 200
const CommandRouteCount* = 158
const RtOpCount* = 0
const NativeMethodCount* = 18

const PROFILE_N_0_8_1* = 2049'u32
const PROFILE_N_0_8_2* = 2050'u32
const PROFILE_N_0_9_0* = 2304'u32
const PROFILE_N_1_0_0* = 65536'u32
const PROFILE_N_1_1_0* = 65792'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_REGION* = 29535449'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_ROBOTRESOURCE* = 59207127'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_GETMCACTION_RESPONSE* = 71421425'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_RESPONSE* = 75493749'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_FOCUSRESPONSE* = 79372236'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_GETALLJOINTSTATE_RESPONSE* = 140454523'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_MCINPUTACTION* = 199554265'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_PMUSTATE* = 204132558'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_GETVOLUME_RESPONSE* = 209411637'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYEMOJI_RESPONSE* = 227481519'u32
const WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE* = 232456162'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_MIGRATESYSTEMSTATE_REQUEST* = 244023954'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_SETMCPRESETMOTION_REQUEST* = 299800460'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_MIGRATESYSTEMSTATE_RESPONSE* = 302389566'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3* = 330273489'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_GETALLJOINTSTATE_REQUEST* = 524795941'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_SETAGENTPROPERTIESREQUEST_RESPONSE* = 534944956'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEO_RESPONSE* = 538721688'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_QRPOINT* = 567892440'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_EXECUTEACTIONRESOURCE_REQUEST* = 646080136'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_HANDCOMMANDARRAY* = 650602102'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYAUDIOFILE_RESPONSE* = 657390085'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_GETSTOREDMAPBYNAME_RESPONSE* = 704737534'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_EXECUTEACTIONRESOURCE_RESPONSE* = 717098532'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_COMMONTASKRESPONSE* = 822121622'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_HANDSTATE* = 917867841'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_MCPRESETMOTION* = 954120620'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOINFO* = 975053605'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_JOINTSTATEARRAY* = 1023290089'u32
const WIRE_TYPE_STD_MSGS_MSG_HEADER* = 1051438685'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_GETMUTE_REQUEST* = 1124432708'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST* = 1129172276'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_SYSTEMSTATUS* = 1144187586'u32
const WIRE_TYPE_STD_MSGS_MSG_STRING* = 1195749121'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_RESPONSEHEADER* = 1215259315'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_GETSYSTEMSTATE_REQUEST* = 1231454909'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONINFO* = 1255583339'u32
const WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO* = 1264000006'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_GETMCACTION_REQUEST* = 1281697475'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE* = 1403995258'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_SLAVEDEVICE* = 1433127574'u32
const WIRE_TYPE_NAV_MSGS_MSG_MAPMETADATA* = 1471549179'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_DOMAINERRORSTATE* = 1490444202'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_HANDTOUCHSENSORDATA* = 1500866717'u32
const WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2* = 1505041768'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_MCINPUTSOURCE* = 1511014142'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST* = 1535021743'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_SETMICSOURCEREQUEST_RESPONSE* = 1541351402'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT* = 1571244019'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE* = 1619176545'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32* = 1666071670'u32
const WIRE_TYPE_SENSOR_MSGS_MSG_IMU* = 1719955074'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST* = 1796012017'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_FOCUSREQUESTER* = 1854586807'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYTTS_RESPONSE* = 1916496670'u32
const WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY* = 1939916691'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_GETSTOREDMAPBYNAME_REQUEST* = 1991924562'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_GETROBOTRESOURCES_RESPONSE* = 2008906820'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_MCLOCOMOTIONVELOCITY* = 2055449551'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_PROCESSEDAUDIOOUTPUT* = 2078619638'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_PLAYTTSREQUEST* = 2174867189'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_NAVIPOINT* = 2202565801'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_GETROBOTRESOURCES_REQUEST* = 2250876200'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_PATH* = 2276519290'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL* = 2338832216'u32
const WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST* = 2356305858'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_SETMCACTION_REQUEST* = 2360957751'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_MESSAGEHEADER* = 2385040157'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONCOMMAND* = 2400132796'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_SETMUTE_RESPONSE* = 2408898420'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE* = 2430634955'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_HANDTYPE* = 2443046388'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_HRPOINT* = 2468348579'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_REQUESTHEADER* = 2542151319'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_GETHANDTYPE_RESPONSE* = 2549948024'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_GETMICSOURCEREQUEST_REQUEST* = 2615930930'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_COMMONREQUEST* = 2631304329'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_SETMICSOURCEREQUEST_REQUEST* = 2661607062'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_MCACTION* = 2664722207'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_ABANDONAUDIOFOCUS_REQUEST* = 2688115674'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST* = 2728878210'u32
const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME* = 2749373673'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_SETMCPRESETMOTION_RESPONSE* = 2771569568'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_TOUCHSTATE* = 2782404985'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYAUDIOFILE_REQUEST* = 2799952767'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_SETPMULED_REQUEST* = 2810698406'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_GETMICSOURCEREQUEST_RESPONSE* = 2820382046'u32
const WIRE_TYPE_SENSOR_MSGS_MSG_COMPRESSEDIMAGE* = 2849356969'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_SETVOLUME_REQUEST* = 2940996771'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_CURRENTVERSION* = 2986673378'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_COMMONRESPONSE* = 3049146615'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_PLAYSTATECHANGE* = 3053830960'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_JOINTSTATE* = 3065066612'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_GETHANDTYPE_REQUEST* = 3072700052'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_JOINTCOMMANDARRAY* = 3098650221'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_ABANDONAUDIOFOCUS_RESPONSE* = 3124937206'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYTTS_REQUEST* = 3172073970'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_SETAGENTPROPERTIESREQUEST_REQUEST* = 3173321840'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_REQUESTAUDIOFOCUS_REQUEST* = 3293174382'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_SETMUTE_REQUEST* = 3351576344'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTIESVALUE* = 3364410748'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_PLAYTTSRESPONSE* = 3385115211'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_GETSYSTEMSTATE_RESPONSE* = 3425194979'u32
const WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD* = 3512663715'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_GETCURRENTINPUTSOURCE_RESPONSE* = 3515973165'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON* = 3525738587'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_SETMCINPUTSOURCE_RESPONSE* = 3528953586'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION* = 3542516987'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_SETMCINPUTSOURCE_REQUEST* = 3549054894'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOFILE* = 3579081571'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE2D* = 3590124308'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_GETMUTE_RESPONSE* = 3602996008'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTIES* = 3612583815'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE* = 3617021779'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_MCCONTROLAREA* = 3651527387'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_PLAYSTATETYPE* = 3835341712'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_GETCURRENTINPUTSOURCE_REQUEST* = 3848593751'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_SETMCACTION_RESPONSE* = 3876479885'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_AUDIODATA* = 3918444229'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE* = 3921713298'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_FACEEMOJISTATUS* = 3927029944'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOPLAYBACK* = 3933543948'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_SETVOLUME_RESPONSE* = 3968781137'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_COMMONSTATE* = 3995007133'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_HANDSTATEARRAY* = 4010840554'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_HANDCOMMAND* = 4083234805'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_JOINTCOMMAND* = 4090886800'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_REQUESTAUDIOFOCUS_RESPONSE* = 4137658290'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_QRCODE* = 4199916347'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_SETPMULED_RESPONSE* = 4207122938'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOCAPTURE* = 4228398433'u32
const WIRE_TYPE_AIMDK_MSGS_SRV_GETVOLUME_REQUEST* = 4271663983'u32
const WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONSTATUS* = 4286400681'u32
const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_DUPLEX_TIMEOUT* = 5'i32
const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_ENVIRONMENT_SWITCH* = 6'i32
const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_GREET* = 3'i32
const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_HEAD_FOLLOW* = 4'i32
const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_LANGUAGE* = 1'i32
const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_LANGUAGE_LIST* = 9'i32
const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_RUN_MODE* = 2'i32
const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_SITE_SWITCH* = 8'i32
const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_UNDEFINED* = 0'i32
const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_WELCOME_STATUS* = 7'i32
const CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_BEGIN* = 1'i32
const CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_END* = 3'i32
const CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_NONE* = 0'i32
const CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_PROCESSING* = 2'i32
const CONST_AIMDK_MSGS_MSG_COMMONSTATE_ABORTED* = 3'i32
const CONST_AIMDK_MSGS_MSG_COMMONSTATE_CREATED* = 300'i32
const CONST_AIMDK_MSGS_MSG_COMMONSTATE_FAILURE* = 2'i32
const CONST_AIMDK_MSGS_MSG_COMMONSTATE_INVALID* = 5'i32
const CONST_AIMDK_MSGS_MSG_COMMONSTATE_IN_MANUAL* = 6'i32
const CONST_AIMDK_MSGS_MSG_COMMONSTATE_NOT_READY* = 100'i32
const CONST_AIMDK_MSGS_MSG_COMMONSTATE_PENDING* = 200'i32
const CONST_AIMDK_MSGS_MSG_COMMONSTATE_RUNNING* = 400'i32
const CONST_AIMDK_MSGS_MSG_COMMONSTATE_SUCCESS* = 1'i32
const CONST_AIMDK_MSGS_MSG_COMMONSTATE_TIMEOUT* = 4'i32
const CONST_AIMDK_MSGS_MSG_COMMONSTATE_UNKNOWN* = 0'i32
const CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DAMPING* = 1'i32
const CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DISABLE* = 3'i32
const CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DISCONNECT* = 4'i32
const CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_NONE* = 0'i32
const CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_POWERDOWN* = 2'i32
const CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_FINISHED* = 3'i32
const CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_IDLE* = 0'i32
const CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_RUNNING* = 2'i32
const CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_START* = 1'i32
const CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_STOPPED* = 4'i32
const CONST_AIMDK_MSGS_MSG_HANDTYPE_CLAW* = 2'i32
const CONST_AIMDK_MSGS_MSG_HANDTYPE_ERROR* = 255'i32
const CONST_AIMDK_MSGS_MSG_HANDTYPE_LEISAI_NIMBLE_HANDS* = 3'i32
const CONST_AIMDK_MSGS_MSG_HANDTYPE_NIMBLE_HANDS* = 1'i32
const CONST_AIMDK_MSGS_MSG_HANDTYPE_NONE* = 0'i32
const CONST_AIMDK_MSGS_MSG_MCACTION_ASCEND_STAIRS* = 2006'i32
const CONST_AIMDK_MSGS_MSG_MCACTION_CROUCH_DOWN_DEFAULT* = 2002'i32
const CONST_AIMDK_MSGS_MSG_MCACTION_DAMPING_DEFAULT* = 3'i32
const CONST_AIMDK_MSGS_MSG_MCACTION_DESCEND_STAIRS* = 2008'i32
const CONST_AIMDK_MSGS_MSG_MCACTION_JOINT_DEFAULT* = 100'i32
const CONST_AIMDK_MSGS_MSG_MCACTION_JOINT_FREEZE* = 101'i32
const CONST_AIMDK_MSGS_MSG_MCACTION_LIE_DOWN_DEFAULT* = 2004'i32
const CONST_AIMDK_MSGS_MSG_MCACTION_LOCOMOTION_DEFAULT* = 300'i32
const CONST_AIMDK_MSGS_MSG_MCACTION_LOCOMOTION_STEP* = 302'i32
const CONST_AIMDK_MSGS_MSG_MCACTION_PASSIVE_DEFAULT* = 1'i32
const CONST_AIMDK_MSGS_MSG_MCACTION_RUN_DEFAULT* = 301'i32
const CONST_AIMDK_MSGS_MSG_MCACTION_SIT_DOWN_DEFAULT* = 2000'i32
const CONST_AIMDK_MSGS_MSG_MCACTION_SOFT_EMERGENCY_STOP* = 2'i32
const CONST_AIMDK_MSGS_MSG_MCACTION_STAND_BODY_CONTROL* = 201'i32
const CONST_AIMDK_MSGS_MSG_MCACTION_STAND_DEFAULT* = 200'i32
const CONST_AIMDK_MSGS_MSG_MCACTION_STAND_UP_DEFAULT* = 2005'i32
const CONST_AIMDK_MSGS_MSG_MCACTION_VR_REMOTE_CONTROLLER* = 400'i32
const CONST_AIMDK_MSGS_MSG_MCACTION_ZERO_TORQUE_DEFAULT* = 4'i32
const CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_IDLE* = 0'i32
const CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_RUNNING* = 100'i32
const CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_TRANSITION* = 200'i32
const CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_HEAD* = 4'i32
const CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_LEFT_HAND* = 1'i32
const CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_NONE* = 0'i32
const CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_RIGHT_HAND* = 2'i32
const CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_WAIST* = 8'i32
const CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_ADD* = 1001'i32
const CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_DELETE* = 1003'i32
const CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_DISABLE* = 2002'i32
const CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_ENABLE* = 2001'i32
const CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_MODIFY* = 1002'i32
const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_CLAP_HAND* = 1008'i32
const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_CLIPFIST* = 1009'i32
const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_FLYING_KISS_HAND* = 1004'i32
const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_HITCLAP* = 3015'i32
const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BASSDANCE1* = 3013'i32
const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BASSDANCE2* = 3014'i32
const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BLOWKISS* = 3012'i32
const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BOW* = 3001'i32
const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_CHEER* = 3011'i32
const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_CHESTWAVE* = 3010'i32
const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_HANDX* = 3009'i32
const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_HUG* = 3008'i32
const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_LIGHTWAVE* = 3007'i32
const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_LIKE* = 3002'i32
const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_PHOTOPOSTURE* = 3018'i32
const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_PHOTOTRIPPLEPOSTURE* = 3019'i32
const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SAD* = 3006'i32
const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SPEAK* = 3016'i32
const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SWEATHEART* = 3004'i32
const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_YE* = 3003'i32
const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_POINT_HEAD* = 4001'i32
const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_RAISE_HAND* = 1001'i32
const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SALUTE* = 1013'i32
const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SHAKE_HAND* = 1003'i32
const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SHAKE_HEAD* = 4002'i32
const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_TURN_WAVE_HAND* = 2001'i32
const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_WAVE_HAND* = 1002'i32
const CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_CLOSED* = 0'i32
const CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_PLAYING* = 1'i32
const CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_STOPED* = 2'i32
const CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_CLOSURE* = 1'i32
const CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_LINES* = 2'i32
const CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_UNDEFINED* = 0'i32
const CONST_AIMDK_MSGS_MSG_REGION_REGION_UNDEFINED* = 0'i32
const CONST_AIMDK_MSGS_MSG_REGION_REGION_VIRTUAL_WALL* = 2'i32
const CONST_AIMDK_MSGS_MSG_REGION_REGION_WORKING_SPACE* = 1'i32
const CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_FALLBACK* = 4'i32
const CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_FALLBACK_MOVE* = 5'i32
const CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_INITIAL* = 0'i32
const CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_MOVE* = 2'i32
const CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_READY* = 1'i32
const CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_ROLLBACK* = 3'i32
const CONST_AIMDK_MSGS_MSG_TOUCHSTATE_IDLE* = 1'i32
const CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_ONCE* = 4'i32
const CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_TRIPLE* = 6'i32
const CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_TWICE* = 5'i32
const CONST_AIMDK_MSGS_MSG_TOUCHSTATE_SLIDE* = 3'i32
const CONST_AIMDK_MSGS_MSG_TOUCHSTATE_TOUCH* = 2'i32
const CONST_AIMDK_MSGS_MSG_TOUCHSTATE_UNKNOWN* = 0'i32
const CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_BACKGROUND_L1* = 1'i32
const CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_INTERACTION_L6* = 6'i32
const CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_MISSION_L4* = 4'i32
const CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SAFETY_L10* = 10'i32
const CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SERVICE_L2* = 2'i32
const CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SYSTEM_L7* = 7'i32
const CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_UNKNOWN* = 0'i32
const CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_WARNING_L8* = 8'i32
const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ABNORMAL* = 70'i32
const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ACTCUTE* = 150'i32
const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ADORE* = 200'i32
const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ANGRY* = 180'i32
const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_BORING_1* = 60'i32
const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CHARGE* = 220'i32
const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CLOSE* = 40'i32
const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CONFUSE* = 130'i32
const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEADORE* = 210'i32
const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEANGRY* = 190'i32
const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEHAPPY_1* = 100'i32
const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEHAPPY_2* = 101'i32
const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_HAPPY* = 90'i32
const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_OPEN* = 50'i32
const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SAD* = 110'i32
const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SERIOUS* = 160'i32
const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SHOCK* = 140'i32
const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SLEEPY* = 80'i32
const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SYMPATHY* = 120'i32
const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_THINKING* = 170'i32
const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_BLINK* = 1'i32
const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CALM_1* = 10'i32
const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CALM_2* = 11'i32
const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_1* = 30'i32
const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_2* = 31'i32
const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_3* = 32'i32
const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_4* = 33'i32
const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_GAME* = 20'i32
const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_MODE_LOOP* = 2'i32
const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_MODE_ONCE* = 1'i32
const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_UNKNOWN* = 0'i32
const CONST_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST_EMOTION_MODE_LOOP* = 2'i32
const CONST_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST_EMOTION_MODE_ONCE* = 1'i32
const CONST_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST_EMOTION_MODE_LOOP* = 2'i32
const CONST_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST_EMOTION_MODE_ONCE* = 1'i32
const CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_BREATH* = 1'i32
const CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_CONSTANT* = 0'i32
const CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_FLASH* = 2'i32
const CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_FLOW* = 3'i32
const CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_MAX* = 4'i32
const CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32* = 7'i32
const CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64* = 8'i32
const CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16* = 3'i32
const CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32* = 5'i32
const CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8* = 1'i32
const CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16* = 4'i32
const CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32* = 6'i32
const CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8* = 2'i32

const OfficialRecordChunks = [
  ",aimdk_msgs/msg/AgentProperties,aimdk_msgs/msg/AgentPropertiesValue,aimdk_msgs/msg/AgentPropertyIdType,aimdk_msgs/msg/AudioCapture,aimdk_msgs/msg/AudioData,aimdk_msgs/msg/AudioFile,aimdk_msgs/msg/AudioInfo,aimdk_msgs/msg/AudioPlayback,aimdk_msgs/msg/AudioVadStateType,aimdk_msgs/msg/CommonRequest,aimdk_msgs/msg/CommonResponse,aimdk_msgs/msg/CommonState,aimdk_msgs/msg/CommonTaskResponse,aimdk_msgs/msg/CurrentVersion,aimdk_msgs/msg/DomainErrorState,aimdk_msgs/msg/FaceEmojiStatus,aimdk_msgs/msg/FocusRequester,aimdk_msgs/msg/FocusResponse,aimdk_msgs/msg/HRPoint,aimdk_msgs/msg/HandCommand,aimdk_msgs/msg/HandCommandArray,aimdk_msgs/msg/HandState,aimdk_msgs/msg/HandStateArray,aimdk_msgs/msg/HandTouchSensorData,aimdk_msgs/msg/HandType,aimdk_msgs/msg/JointCommand,aimdk_msgs/msg/JointCommandArray,aimdk_msgs/msg/JointState,aimdk_msgs/msg/JointStateArray,aimdk_msgs/msg/McAction,aimdk_msgs/msg/McActionCommand,aimdk_msgs/msg/McActionInfo,aimdk_msgs/msg/McActionStatus,aimdk_msgs/msg/McControlArea,aimdk_msgs/msg/McInputAction,aimdk_msgs/msg/McInputSource,aimdk_msgs/msg/McLocomotionVelocity,aimdk_msgs/msg/McPresetMotion,aimdk_msgs/msg/MessageHeader,aimdk_msgs/msg/NaviPoint,aimdk_msgs/msg/Path,aimdk_msgs/msg/PlayStateChange,aimdk_msgs/msg/PlayStateType,aimdk_msgs/msg/PlayTtsRequest,aimdk_msgs/msg/PlayTtsResponse,aimdk_msgs/msg/PmuState,aimdk_msgs/msg/ProcessedAudioOutput,aimdk_msgs/msg/QRCode,aimdk_msgs/msg/QRPoint,aimdk_msgs/msg/Region,aimdk_msgs/msg/RequestHeader,aimdk_msgs/msg/ResponseHeader,aimdk_msgs/msg/RobotResource,aimdk_msgs/msg/SlaveDevice,aimdk_msgs/msg/SystemStatus,aimdk_msgs/msg/TouchState,aimdk_msgs/msg/TtsPriorityLevel,aimdk_msgs/srv/AbandonAudioFocus_Request,aimdk_msgs/srv/AbandonAudioFocus_Response,aimdk_msgs/srv/ExecuteActionResource_Request,",
  ",aimdk_msgs/srv/ExecuteActionResource_Response,aimdk_msgs/srv/GetAllJointState_Request,aimdk_msgs/srv/GetAllJointState_Response,aimdk_msgs/srv/GetCurrentInputSource_Request,aimdk_msgs/srv/GetCurrentInputSource_Response,aimdk_msgs/srv/GetHandType_Request,aimdk_msgs/srv/GetHandType_Response,aimdk_msgs/srv/GetMcAction_Request,aimdk_msgs/srv/GetMcAction_Response,aimdk_msgs/srv/GetMicSourceRequest_Request,aimdk_msgs/srv/GetMicSourceRequest_Response,aimdk_msgs/srv/GetMute_Request,aimdk_msgs/srv/GetMute_Response,aimdk_msgs/srv/GetRobotResources_Request,aimdk_msgs/srv/GetRobotResources_Response,aimdk_msgs/srv/GetStoredMapByName_Request,aimdk_msgs/srv/GetStoredMapByName_Response,aimdk_msgs/srv/GetSystemState_Request,aimdk_msgs/srv/GetSystemState_Response,aimdk_msgs/srv/GetVolume_Request,aimdk_msgs/srv/GetVolume_Response,aimdk_msgs/srv/MigrateSystemState_Request,aimdk_msgs/srv/MigrateSystemState_Response,aimdk_msgs/srv/PlayAudioFile_Request,aimdk_msgs/srv/PlayAudioFile_Response,aimdk_msgs/srv/PlayEmoji_Request,aimdk_msgs/srv/PlayEmoji_Response,aimdk_msgs/srv/PlayTts_Request,aimdk_msgs/srv/PlayTts_Response,aimdk_msgs/srv/PlayVideoGroup_Request,aimdk_msgs/srv/PlayVideoGroup_Response,aimdk_msgs/srv/PlayVideo_Request,aimdk_msgs/srv/PlayVideo_Response,aimdk_msgs/srv/RequestAudioFocus_Request,aimdk_msgs/srv/RequestAudioFocus_Response,aimdk_msgs/srv/SetAgentPropertiesRequest_Request,aimdk_msgs/srv/SetAgentPropertiesRequest_Response,aimdk_msgs/srv/SetMcAction_Request,aimdk_msgs/srv/SetMcAction_Response,aimdk_msgs/srv/SetMcInputSource_Request,aimdk_msgs/srv/SetMcInputSource_Response,aimdk_msgs/srv/SetMcPresetMotion_Request,aimdk_msgs/srv/SetMcPresetMotion_Response,aimdk_msgs/srv/SetMicSourceRequest_Request,aimdk_msgs/srv/SetMicSourceRequest_Response,aimdk_msgs/srv/SetMute_Request,",
  ",aimdk_msgs/srv/SetMute_Response,aimdk_msgs/srv/SetPmuLed_Request,aimdk_msgs/srv/SetPmuLed_Response,aimdk_msgs/srv/SetVolume_Request,aimdk_msgs/srv/SetVolume_Response,builtin_interfaces/msg/Time,geometry_msgs/msg/Point,geometry_msgs/msg/Point32,geometry_msgs/msg/Polygon,geometry_msgs/msg/Pose,geometry_msgs/msg/Pose2D,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistWithCovariance,geometry_msgs/msg/Vector3,nav_msgs/msg/MapMetaData,nav_msgs/msg/Odometry,sensor_msgs/msg/CameraInfo,sensor_msgs/msg/CompressedImage,sensor_msgs/msg/Image,sensor_msgs/msg/Imu,sensor_msgs/msg/PointCloud2,sensor_msgs/msg/PointField,sensor_msgs/msg/RegionOfInterest,std_msgs/msg/Header,std_msgs/msg/String,",
]
const RouteChunks = [
  ",/agent/process_audio_output,/aima/hal/imu/chest/state,/aima/hal/imu/torso/state,/aima/hal/joint/arm/command,/aima/hal/joint/arm/state,/aima/hal/joint/hand/command,/aimdk_5Fmsgs/srv/GetAllJointState,/aimdk_5Fmsgs/srv/GetCurrentInputSource,/aimdk_5Fmsgs/srv/GetHandType,/aimdk_5Fmsgs/srv/GetMcAction,/aimdk_5Fmsgs/srv/GetMute,/aima/hal/joint/arm/command,/aima/hal/joint/hand/command,/aima/hal/joint/head/command,/aima/hal/joint/leg/command,/aima/hal/joint/waist/command,",
]
const FeedbackRouteChunks = [
  ",/agent/process_audio_output,/aima/hal/imu/chest/state,/aima/hal/imu/torso/state,/aima/hal/joint/arm/command,/aima/hal/joint/arm/state,/aima/hal/joint/hand/command,",
]
const CommandRouteChunks = [
  ",/aimdk_5Fmsgs/srv/GetAllJointState,/aimdk_5Fmsgs/srv/GetCurrentInputSource,/aimdk_5Fmsgs/srv/GetHandType,/aimdk_5Fmsgs/srv/GetMcAction,/aimdk_5Fmsgs/srv/GetMute,/aima/hal/joint/head/command,/aima/hal/joint/leg/command,/aima/hal/joint/waist/command,",
]

proc wrosChunkContains(chunks: openArray[string], name: string): bool =
  if name.len == 0: return false
  for k in 0 ..< name.len:
    if name[k] == ',': return false
  for ch in chunks:
    if ch.len < name.len + 2: continue
    for pos in 0 ..< ch.len - name.len - 1:
      if ch[pos] == ',' and ch[pos + 1 + name.len] == ',':
        var ok = true
        for k in 0 ..< name.len:
          if ch[pos + 1 + k] != name[k]:
            ok = false
            break
        if ok: return true
  false

proc hasOfficialRecord*(name: string): bool = wrosChunkContains(OfficialRecordChunks, name)
proc hasRoute*(endpoint: string): bool = wrosChunkContains(RouteChunks, endpoint)
proc routeRole*(endpoint: string): string =
  if wrosChunkContains(FeedbackRouteChunks, endpoint): return "feedback"
  if wrosChunkContains(CommandRouteChunks, endpoint): return "command"
  ""
proc agpPageCount*(totalLen: uint64, pageCap: uint32): uint64 =
  if totalLen == 0'u64 or pageCap == 0'u32: return 0'u64
  let c = uint64(pageCap)
  (totalLen - 1'u64) div c + 1'u64

proc rtOpName*(typeId: uint32): string =
  ""

type AgpPage* = object
  flags*: uint32
  totalLen*: uint64
  pageOffset*: uint32
  pageLen*: uint32
  payload*: seq[byte]

proc agpEncodePage*(flags: uint32, totalLen: uint64, pageOffset: uint32, payload: openArray[byte], outBuf: var openArray[byte]): int =
  if uint64(payload.len) > 0xffffffff'u64: return 0
  if uint64(pageOffset) + uint64(payload.len) > totalLen: return 0
  if uint64(outBuf.len) < 24'u64 + uint64(payload.len): return 0
  outBuf[0] = 0x41'u8; outBuf[1] = 0x47'u8; outBuf[2] = 0x50'u8; outBuf[3] = 0x01'u8
  for i in 0 ..< 4: outBuf[4 + i] = uint8((flags shr (8 * i)) and 0xff'u32)
  for i in 0 ..< 8: outBuf[8 + i] = uint8((totalLen shr (8 * i)) and 0xff'u64)
  for i in 0 ..< 4: outBuf[16 + i] = uint8((pageOffset shr (8 * i)) and 0xff'u32)
  let plen = uint32(payload.len)
  for i in 0 ..< 4: outBuf[20 + i] = uint8((plen shr (8 * i)) and 0xff'u32)
  for i in 0 ..< payload.len: outBuf[24 + i] = payload[i]
  24 + payload.len

proc agpDecodePage*(frame: openArray[byte], pageOut: var AgpPage): bool =
  if frame.len < 24 or frame[0] != 0x41'u8 or frame[1] != 0x47'u8 or frame[2] != 0x50'u8 or frame[3] != 0x01'u8: return false
  var fl = 0'u32; var tl = 0'u64; var off = 0'u32; var pl = 0'u32
  for i in 0 ..< 4: fl = fl or (uint32(frame[4 + i]) shl (8 * i))
  for i in 0 ..< 8: tl = tl or (uint64(frame[8 + i]) shl (8 * i))
  for i in 0 ..< 4: off = off or (uint32(frame[16 + i]) shl (8 * i))
  for i in 0 ..< 4: pl = pl or (uint32(frame[20 + i]) shl (8 * i))
  if 24'u64 + uint64(pl) != uint64(frame.len): return false
  if uint64(off) + uint64(pl) > tl: return false
  var pay: seq[byte] = @[]
  for i in 24 ..< frame.len: pay.add(frame[i])
  pageOut = AgpPage(flags: fl, totalLen: tl, pageOffset: off, pageLen: pl, payload: pay)
  true

{.emit: "#include <stdint.h>".}
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.agibot.v1"), import_name("version"))) extern uint32_t uwrosv2_nim_plat_agibot_version(void);""".}
proc rawVersionImpl(): uint32 {.importc: "uwrosv2_nim_plat_agibot_version", cdecl.}
proc rawVersion*(): uint32 {.cdecl.} = rawVersionImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.agibot.v1"), import_name("cdr.encode"))) extern uint32_t uwrosv2_nim_plat_agibot_cdr_encode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawEncodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_agibot_cdr_encode", cdecl.}
proc rawEncode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawEncodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.agibot.v1"), import_name("cdr.decode"))) extern uint32_t uwrosv2_nim_plat_agibot_cdr_decode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawDecodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_agibot_cdr_decode", cdecl.}
proc rawDecode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawDecodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.agibot.v1"), import_name("feedback.submit"))) extern uint32_t uwrosv2_nim_plat_agibot_feedback_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_agibot_feedback_submit", cdecl.}
proc rawFeedbackSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.agibot.v1"), import_name("feedback.take"))) extern uint32_t uwrosv2_nim_plat_agibot_feedback_take(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackTakeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_agibot_feedback_take", cdecl.}
proc rawFeedbackTake*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackTakeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.agibot.v1"), import_name("command.submit"))) extern uint32_t uwrosv2_nim_plat_agibot_command_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_agibot_command_submit", cdecl.}
proc rawCommandSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.agibot.v1"), import_name("command.result"))) extern uint32_t uwrosv2_nim_plat_agibot_command_result(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandResultImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_agibot_command_result", cdecl.}
proc rawCommandResult*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandResultImpl(a0, a1, a2, a3, a4, a5, a6)

type
  ObservationRecord* = object
    wire: array[2048, byte]
    positions: array[4, int]
    wireSize: int
    position*: float64
    velocity*: float64
    effort*: float64
    error_code*: uint16
  RobotClient* = object
    memoryIndex*: uint32
    capability*: uint64

proc sampleObservation*(): ObservationRecord =
  result.position = 0.5'f64
  result.velocity = -0.25'f64
  result.effort = 1.75'f64
  result.error_code = uint16(257)

proc decodeObservation*(data: openArray[byte], recOut: var ObservationRecord): bool =
  if data.len > recOut.wire.len: return false
  recOut.wireSize = data.len
  for i in 0 ..< data.len: recOut.wire[i] = data[i]
  var v_position: float64
  if not read_position(data, v_position, addr recOut.positions[0]): return false
  recOut.position = v_position
  var v_velocity: float64
  if not read_velocity(data, v_velocity, addr recOut.positions[1]): return false
  recOut.velocity = v_velocity
  var v_effort: float64
  if not read_effort(data, v_effort, addr recOut.positions[2]): return false
  recOut.effort = v_effort
  var v_error_code: uint16
  if not read_error_code(data, v_error_code, addr recOut.positions[3]): return false
  recOut.error_code = v_error_code
  return true

proc encodeObservation*(rec: ObservationRecord, outBuf: var openArray[byte]): int =
  let size = if rec.wireSize == 0: sampleFrame.len else: rec.wireSize
  if outBuf.len < size: return 0
  for i in 0 ..< size: outBuf[i] = if rec.wireSize == 0: sampleFrame[i] else: rec.wire[i]
  let at0 = if rec.wireSize == 0: 20 else: rec.positions[0]
  let u_position = cast[uint64](rec.position)
  outBuf[at0 + 0] = uint8((u_position shr 0) and 0xff'u64)
  outBuf[at0 + 1] = uint8((u_position shr 8) and 0xff'u64)
  outBuf[at0 + 2] = uint8((u_position shr 16) and 0xff'u64)
  outBuf[at0 + 3] = uint8((u_position shr 24) and 0xff'u64)
  outBuf[at0 + 4] = uint8((u_position shr 32) and 0xff'u64)
  outBuf[at0 + 5] = uint8((u_position shr 40) and 0xff'u64)
  outBuf[at0 + 6] = uint8((u_position shr 48) and 0xff'u64)
  outBuf[at0 + 7] = uint8((u_position shr 56) and 0xff'u64)
  if outBuf[1] == 0:
    for k in 0 ..< 4: swap(outBuf[at0+k], outBuf[at0+7-k])
  let at1 = if rec.wireSize == 0: 28 else: rec.positions[1]
  let u_velocity = cast[uint64](rec.velocity)
  outBuf[at1 + 0] = uint8((u_velocity shr 0) and 0xff'u64)
  outBuf[at1 + 1] = uint8((u_velocity shr 8) and 0xff'u64)
  outBuf[at1 + 2] = uint8((u_velocity shr 16) and 0xff'u64)
  outBuf[at1 + 3] = uint8((u_velocity shr 24) and 0xff'u64)
  outBuf[at1 + 4] = uint8((u_velocity shr 32) and 0xff'u64)
  outBuf[at1 + 5] = uint8((u_velocity shr 40) and 0xff'u64)
  outBuf[at1 + 6] = uint8((u_velocity shr 48) and 0xff'u64)
  outBuf[at1 + 7] = uint8((u_velocity shr 56) and 0xff'u64)
  if outBuf[1] == 0:
    for k in 0 ..< 4: swap(outBuf[at1+k], outBuf[at1+7-k])
  let at2 = if rec.wireSize == 0: 36 else: rec.positions[2]
  let u_effort = cast[uint64](rec.effort)
  outBuf[at2 + 0] = uint8((u_effort shr 0) and 0xff'u64)
  outBuf[at2 + 1] = uint8((u_effort shr 8) and 0xff'u64)
  outBuf[at2 + 2] = uint8((u_effort shr 16) and 0xff'u64)
  outBuf[at2 + 3] = uint8((u_effort shr 24) and 0xff'u64)
  outBuf[at2 + 4] = uint8((u_effort shr 32) and 0xff'u64)
  outBuf[at2 + 5] = uint8((u_effort shr 40) and 0xff'u64)
  outBuf[at2 + 6] = uint8((u_effort shr 48) and 0xff'u64)
  outBuf[at2 + 7] = uint8((u_effort shr 56) and 0xff'u64)
  if outBuf[1] == 0:
    for k in 0 ..< 4: swap(outBuf[at2+k], outBuf[at2+7-k])
  let at3 = if rec.wireSize == 0: 44 else: rec.positions[3]
  let u_error_code = uint64(rec.error_code)
  outBuf[at3 + 0] = uint8((u_error_code shr 0) and 0xff'u64)
  outBuf[at3 + 1] = uint8((u_error_code shr 8) and 0xff'u64)
  if outBuf[1] == 0:
    for k in 0 ..< 1: swap(outBuf[at3+k], outBuf[at3+1-k])
  return size

proc driverEncodeCommand*(sequence: uint64, payload: openArray[byte], outBuf: var openArray[byte]): int =
  if outBuf.len < 8 or payload.len > outBuf.len - 8: return 0
  for i in 0 ..< 8: outBuf[i] = uint8((sequence shr (8 * i)) and 0xff'u64)
  for i in 0 ..< payload.len: outBuf[8 + i] = payload[i]
  return 8 + payload.len

proc driverDecodeFeedback*(frame: openArray[byte], seqOut: var uint64, payloadOut: var seq[byte]): bool =
  if frame.len < 8: return false
  var sq = 0'u64
  for i in 0 ..< 8: sq = sq or (uint64(frame[i]) shl (8 * i))
  seqOut = sq
  payloadOut = @[]
  for i in 8 ..< frame.len: payloadOut.add(frame[i])
  return true

proc initRobotClient*(memoryIndex: uint32 = 0'u32, capability: uint64 = 0'u64): RobotClient =
  RobotClient(memoryIndex: memoryIndex, capability: capability)

proc version*(c: RobotClient): uint32 = rawVersion()
proc profile*(c: RobotClient): uint32 = 0'u32

proc encodeWire*(c: RobotClient, typeId: uint32, bigEndian: bool, src: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if src.len > 0: cast[uint64](unsafeAddr src[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  let sel = uint64(typeId) or (if bigEndian: BigEndianCdrFlag else: 0'u64)
  if c.memoryIndex != 0: return 22
  rawEncode(sel, c.memoryIndex, sp, uint64(src.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc decodeWire*(c: RobotClient, typeId: uint32, rmwBuffer: bool, src: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if src.len > 0: cast[uint64](unsafeAddr src[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  let sel = uint64(typeId) or (if rmwBuffer: RmwBufferFlag else: 0'u64)
  if c.memoryIndex != 0: return 22
  rawDecode(sel, c.memoryIndex, sp, uint64(src.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc feedbackSubmit*(c: RobotClient, req: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if req.len > 0: cast[uint64](unsafeAddr req[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  if c.memoryIndex != 0: return 22
  rawFeedbackSubmit(c.capability, c.memoryIndex, sp, uint64(req.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc feedbackTake*(c: RobotClient, req: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if req.len > 0: cast[uint64](unsafeAddr req[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  if c.memoryIndex != 0: return 22
  rawFeedbackTake(c.capability, c.memoryIndex, sp, uint64(req.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc commandSubmit*(c: RobotClient, req: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if req.len > 0: cast[uint64](unsafeAddr req[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  if c.memoryIndex != 0: return 22
  rawCommandSubmit(c.capability, c.memoryIndex, sp, uint64(req.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc commandResult*(c: RobotClient, req: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if req.len > 0: cast[uint64](unsafeAddr req[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  if c.memoryIndex != 0: return 22
  rawCommandResult(c.capability, c.memoryIndex, sp, uint64(req.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc submitCommandSeq*(c: RobotClient, seq: uint64, payload: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  if payload.len > 512: return 22'u32
  var env: array[520, byte]
  let n = driverEncodeCommand(seq, payload, env)
  if n <= 0: return 22'u32
  c.commandSubmit(env[0 ..< n], dst, writtenOut)

proc submitFeedbackSeq*(c: RobotClient, seq: uint64, payload: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  if payload.len > 512: return 22'u32
  var env: array[520, byte]
  let n = driverEncodeCommand(seq, payload, env)
  if n <= 0: return 22'u32
  c.feedbackSubmit(env[0 ..< n], dst, writtenOut)

proc encodeObservationWire*(c: RobotClient, rec: ObservationRecord, typeId: uint32, bigEndian: bool, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var raw: array[2048, byte]
  let n = encodeObservation(rec, raw)
  if n <= 0: return 22'u32
  c.encodeWire(typeId, bigEndian, raw[0 ..< n], dst, writtenOut)

const DomainDof* = 32
const DomainControlHz* = 500'u32
const AIMDK_ACTION_IDLE* = 0'i32
const AIMDK_ACTION_JOINT_CONTROL* = 1'i32
const AIMDK_ACTION_WHOLE_BODY* = 2'i32
const AIMDK_HAND_OMNI* = 1'i32
const AIMDK_AUDIO_DUPLEX* = 2'i32
const AIMDK_POWER_ACTIVE* = 1'i32
const AIMDK_SAFETY_OK* = 0'i32
const AIMDK_SAFETY_ESTOP* = 3'i32

proc wrosReadI32Le(b: openArray[byte], off: int): int32 =
  let u = uint32(b[off]) or (uint32(b[off + 1]) shl 8) or (uint32(b[off + 2]) shl 16) or (uint32(b[off + 3]) shl 24)
  cast[int32](u)

proc wrosWriteI32Le(b: var openArray[byte], off: int, v: int32) =
  let u = cast[uint32](v)
  b[off] = uint8(u and 0xff'u32); b[off + 1] = uint8((u shr 8) and 0xff'u32)
  b[off + 2] = uint8((u shr 16) and 0xff'u32); b[off + 3] = uint8((u shr 24) and 0xff'u32)

type
  AimdkLifecycleCmd* = object
    actionModeCode*: int32
    powerDomainIdx*: int32
    enableMotionBit*: int32
    headFollowBit*: int32
    watchdogMs*: int32
  AimdkWholeBodyJointCmd* = object
    limbGroupIdx*: int32
    jointSlotIdx*: int32
    posTargetMrad*: int32
    velLimitMradS*: int32
    effortLimitMnm*: int32
  AimdkDexHandCmd* = object
    handSideCode*: int32
    fingerMask*: int32
    closurePermille*: int32
    speedPermille*: int32
    tactileCapMn*: int32
  AimdkSystemTelemetry* = object
    systemStateCode*: int32
    activeDofCnt*: int32
    packVoltageMv*: int32
    jointPosMrad*: int32
    safetyFaultMask*: int32
  AimdkLifecycleClient* = object
    client*: RobotClient
    nextSeq*: uint64
  AimdkWholeBodyMotionClient* = object
    client*: RobotClient
    nextSeq*: uint64
  AimdkDexHandEffectorClient* = object
    client*: RobotClient
    nextSeq*: uint64
  AimdkSystemTelemetryClient* = object
    client*: RobotClient
    nextSeq*: uint64
  MujocoDriverResult* = object
    remoteStatus*: uint64
    bodyLen*: uint64
    echoedSeq*: uint64

proc sampleAimdkLifecycleCmd*(): AimdkLifecycleCmd =
  result.actionModeCode = 2'i32
  result.powerDomainIdx = 1'i32
  result.enableMotionBit = 1'i32
  result.headFollowBit = 1'i32
  result.watchdogMs = 100'i32

proc validate*(r: AimdkLifecycleCmd): bool =
  if r.actionModeCode < 0'i32 or r.actionModeCode > 8'i32: return false
  if r.powerDomainIdx < 0'i32 or r.powerDomainIdx > 7'i32: return false
  if r.enableMotionBit < 0'i32 or r.enableMotionBit > 1'i32: return false
  if r.headFollowBit < 0'i32 or r.headFollowBit > 1'i32: return false
  if r.watchdogMs < 10'i32 or r.watchdogMs > 5000'i32: return false
  true

proc encode*(r: AimdkLifecycleCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464992257'i32)
  wrosWriteI32Le(outBuf, 4, r.actionModeCode)
  wrosWriteI32Le(outBuf, 8, r.powerDomainIdx)
  wrosWriteI32Le(outBuf, 12, r.enableMotionBit)
  wrosWriteI32Le(outBuf, 16, r.headFollowBit)
  wrosWriteI32Le(outBuf, 20, r.watchdogMs)
  24

proc decodeAimdkLifecycleCmd*(data: openArray[byte], recOut: var AimdkLifecycleCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464992257'i32: return false
  recOut.actionModeCode = wrosReadI32Le(data, 4)
  recOut.powerDomainIdx = wrosReadI32Le(data, 8)
  recOut.enableMotionBit = wrosReadI32Le(data, 12)
  recOut.headFollowBit = wrosReadI32Le(data, 16)
  recOut.watchdogMs = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleAimdkWholeBodyJointCmd*(): AimdkWholeBodyJointCmd =
  result.limbGroupIdx = 1'i32
  result.jointSlotIdx = 6'i32
  result.posTargetMrad = 520'i32
  result.velLimitMradS = 1200'i32
  result.effortLimitMnm = 22000'i32

proc validate*(r: AimdkWholeBodyJointCmd): bool =
  if r.limbGroupIdx < 0'i32 or r.limbGroupIdx > 5'i32: return false
  if r.jointSlotIdx < 0'i32 or r.jointSlotIdx > 31'i32: return false
  if r.posTargetMrad < -3142'i32 or r.posTargetMrad > 3142'i32: return false
  if r.velLimitMradS < -6000'i32 or r.velLimitMradS > 6000'i32: return false
  if r.effortLimitMnm < -150000'i32 or r.effortLimitMnm > 150000'i32: return false
  true

proc encode*(r: AimdkWholeBodyJointCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464992258'i32)
  wrosWriteI32Le(outBuf, 4, r.limbGroupIdx)
  wrosWriteI32Le(outBuf, 8, r.jointSlotIdx)
  wrosWriteI32Le(outBuf, 12, r.posTargetMrad)
  wrosWriteI32Le(outBuf, 16, r.velLimitMradS)
  wrosWriteI32Le(outBuf, 20, r.effortLimitMnm)
  24

proc decodeAimdkWholeBodyJointCmd*(data: openArray[byte], recOut: var AimdkWholeBodyJointCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464992258'i32: return false
  recOut.limbGroupIdx = wrosReadI32Le(data, 4)
  recOut.jointSlotIdx = wrosReadI32Le(data, 8)
  recOut.posTargetMrad = wrosReadI32Le(data, 12)
  recOut.velLimitMradS = wrosReadI32Le(data, 16)
  recOut.effortLimitMnm = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleAimdkDexHandCmd*(): AimdkDexHandCmd =
  result.handSideCode = 1'i32
  result.fingerMask = 31'i32
  result.closurePermille = 680'i32
  result.speedPermille = 450'i32
  result.tactileCapMn = 8000'i32

proc validate*(r: AimdkDexHandCmd): bool =
  if r.handSideCode < 0'i32 or r.handSideCode > 1'i32: return false
  if r.fingerMask < 0'i32 or r.fingerMask > 31'i32: return false
  if r.closurePermille < 0'i32 or r.closurePermille > 1000'i32: return false
  if r.speedPermille < 1'i32 or r.speedPermille > 1000'i32: return false
  if r.tactileCapMn < 100'i32 or r.tactileCapMn > 25000'i32: return false
  true

proc encode*(r: AimdkDexHandCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464992259'i32)
  wrosWriteI32Le(outBuf, 4, r.handSideCode)
  wrosWriteI32Le(outBuf, 8, r.fingerMask)
  wrosWriteI32Le(outBuf, 12, r.closurePermille)
  wrosWriteI32Le(outBuf, 16, r.speedPermille)
  wrosWriteI32Le(outBuf, 20, r.tactileCapMn)
  24

proc decodeAimdkDexHandCmd*(data: openArray[byte], recOut: var AimdkDexHandCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464992259'i32: return false
  recOut.handSideCode = wrosReadI32Le(data, 4)
  recOut.fingerMask = wrosReadI32Le(data, 8)
  recOut.closurePermille = wrosReadI32Le(data, 12)
  recOut.speedPermille = wrosReadI32Le(data, 16)
  recOut.tactileCapMn = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleAimdkSystemTelemetry*(): AimdkSystemTelemetry =
  result.systemStateCode = 2'i32
  result.activeDofCnt = 32'i32
  result.packVoltageMv = 48200'i32
  result.jointPosMrad = 515'i32
  result.safetyFaultMask = 0'i32

proc validate*(r: AimdkSystemTelemetry): bool =
  if r.systemStateCode < 0'i32 or r.systemStateCode > 8'i32: return false
  if r.activeDofCnt < 1'i32 or r.activeDofCnt > 32'i32: return false
  if r.packVoltageMv < 36000'i32 or r.packVoltageMv > 58800'i32: return false
  if r.jointPosMrad < -3142'i32 or r.jointPosMrad > 3142'i32: return false
  if r.safetyFaultMask < 0'i32 or r.safetyFaultMask > 255'i32: return false
  true

proc encode*(r: AimdkSystemTelemetry, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464992260'i32)
  wrosWriteI32Le(outBuf, 4, r.systemStateCode)
  wrosWriteI32Le(outBuf, 8, r.activeDofCnt)
  wrosWriteI32Le(outBuf, 12, r.packVoltageMv)
  wrosWriteI32Le(outBuf, 16, r.jointPosMrad)
  wrosWriteI32Le(outBuf, 20, r.safetyFaultMask)
  24

proc decodeAimdkSystemTelemetry*(data: openArray[byte], recOut: var AimdkSystemTelemetry): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464992260'i32: return false
  recOut.systemStateCode = wrosReadI32Le(data, 4)
  recOut.activeDofCnt = wrosReadI32Le(data, 8)
  recOut.packVoltageMv = wrosReadI32Le(data, 12)
  recOut.jointPosMrad = wrosReadI32Le(data, 16)
  recOut.safetyFaultMask = wrosReadI32Le(data, 20)
  recOut.validate()

proc initAimdkLifecycleClient*(client: RobotClient): AimdkLifecycleClient =
  AimdkLifecycleClient(client: client, nextSeq: 1'u64)

proc transitionMcAction*(s: var AimdkLifecycleClient, cmd: AimdkLifecycleCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initAimdkWholeBodyMotionClient*(client: RobotClient): AimdkWholeBodyMotionClient =
  AimdkWholeBodyMotionClient(client: client, nextSeq: 1'u64)

proc publishWholeBodyJoints*(s: var AimdkWholeBodyMotionClient, cmd: AimdkWholeBodyJointCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initAimdkDexHandEffectorClient*(client: RobotClient): AimdkDexHandEffectorClient =
  AimdkDexHandEffectorClient(client: client, nextSeq: 1'u64)

proc setDexHandGrasp*(s: var AimdkDexHandEffectorClient, cmd: AimdkDexHandCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initAimdkSystemTelemetryClient*(client: RobotClient): AimdkSystemTelemetryClient =
  AimdkSystemTelemetryClient(client: client, nextSeq: 1'u64)

proc decodeSystemTelemetry*(s: var AimdkSystemTelemetryClient, cmd: AimdkSystemTelemetry, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitFeedbackSeq(seq, wire, dst, writtenOut)

const NativeMethodChunks = [
  ",AimdkClient::GetMcAction,AimdkClient::SetMcAction,AimdkClient::SetMcPreset,AimdkClient::SetMcInputSource,AimdkClient::GetJointState,AimdkClient::SendJointCommand,AimdkClient::SetHandCommand,AimdkClient::GetHandState,AimdkClient::SetWaistMove,AimdkClient::SetLocomotionVel,AimdkClient::GetImuChest,AimdkClient::GetImuTorso,AimdkClient::GetBatteryState,AimdkClient::TriggerEmergencyStop,AimdkClient::SetHeadGaze,AimdkClient::PlayAudioSegment,AimdkClient::GetTouchSensor,AimdkClient::ClearFault,",
]
const NativeGroupChunks = [
  ",aimdk_msgs,aimdk_mc,aimdk_hand,aimdk_hal,",
]
proc hasNativeMethod*(name: string): bool = wrosChunkContains(NativeMethodChunks, name)
proc hasNativeGroup*(name: string): bool = wrosChunkContains(NativeGroupChunks, name)
const MujocoSubmitBytes* = 288
const MujocoResultBytes* = 40
const MujocoStatusOutOfRange* = 13'u64
const MujocoNq* = 38
const MujocoNv* = 37
const MujocoNu* = 31
const MujocoDirectSteps* = 128
const MujocoSubmitTemplate288: array[288, byte] = [
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x08'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x13'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x73'u8, 0x69'u8, 0x6d'u8, 0x75'u8,
  0x6c'u8, 0x61'u8, 0x74'u8, 0x69'u8, 0x6f'u8, 0x6e'u8, 0x2e'u8, 0x70'u8, 0x6f'u8, 0x73'u8, 0x69'u8, 0x74'u8,
  0x69'u8, 0x6f'u8, 0x6e'u8, 0x20'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x24'u8,
  0xae'u8, 0x95'u8, 0x88'u8, 0x42'u8, 0x51'u8, 0x20'u8, 0xe8'u8, 0xf9'u8, 0x80'u8, 0x6a'u8, 0x7c'u8, 0xb1'u8,
  0x67'u8, 0x77'u8, 0x99'u8, 0xb1'u8, 0x4c'u8, 0xe7'u8, 0xd9'u8, 0x15'u8, 0xe8'u8, 0x2f'u8, 0xc3'u8, 0x3b'u8,
  0x7e'u8, 0xf6'u8, 0xb1'u8, 0x69'u8, 0x7e'u8, 0xbc'u8, 0xc4'u8, 0x19'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x73'u8, 0x69'u8, 0x6d'u8, 0x75'u8, 0x6c'u8, 0x61'u8, 0x74'u8, 0x69'u8, 0x6f'u8,
  0x6e'u8, 0x2e'u8, 0x72'u8, 0x61'u8, 0x64'u8, 0x69'u8, 0x61'u8, 0x6e'u8, 0x2e'u8, 0x6c'u8, 0x6f'u8, 0x67'u8,
  0x69'u8, 0x63'u8, 0x61'u8, 0x6c'u8, 0x20'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0xdd'u8, 0x64'u8, 0x8e'u8, 0xc1'u8, 0xe0'u8, 0x0b'u8, 0xb0'u8, 0xac'u8, 0x63'u8, 0x44'u8, 0x0e'u8, 0x21'u8,
  0x22'u8, 0xc9'u8, 0xe3'u8, 0xdc'u8, 0x9b'u8, 0xe9'u8, 0xe6'u8, 0x35'u8, 0xff'u8, 0x3b'u8, 0xb2'u8, 0xf7'u8,
  0x7c'u8, 0x8a'u8, 0x45'u8, 0x3a'u8, 0x20'u8, 0x04'u8, 0xaa'u8, 0x24'u8, 0x10'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x73'u8, 0x69'u8, 0x6d'u8, 0x75'u8, 0x6c'u8, 0x61'u8, 0x74'u8, 0x69'u8,
  0x6f'u8, 0x6e'u8, 0x2e'u8, 0x6a'u8, 0x6f'u8, 0x69'u8, 0x6e'u8, 0x74'u8, 0x04'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x6c'u8, 0x65'u8, 0x36'u8, 0x34'u8, 0x08'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8
]

proc wrosWriteU64Le(b: var openArray[byte], off: int, v: uint64) =
  for i in 0 ..< 8:
    b[off + i] = uint8((v shr (8 * i)) and 0xff'u64)

proc wrosReadU64Le(b: openArray[byte], off: int): uint64 =
  result = 0'u64
  for i in 0 ..< 8:
    result = result or (uint64(b[off + i]) shl (8 * i))

proc mujocoAdmitTargetMrad*(angleMrad: int32): bool =
  angleMrad >= -1000'i32 and angleMrad <= 1000'i32

proc mujocoComputePdMilli*(targetMrad, qposMrad, qvelMradS: int32): int32 =
  let diff = int64(targetMrad) - int64(qposMrad)
  let num = 2000'i64 * diff - 100'i64 * int64(qvelMradS)
  var q = num div 1000'i64
  if q > 1000'i64: q = 1000'i64
  if q < -1000'i64: q = -1000'i64
  int32(q)

proc mujocoEncodeDriverSubmit*(seq, deadlineNs: uint64, angleMrad: int32, outBuf: var openArray[byte]): int =
  if outBuf.len < 288 or not mujocoAdmitTargetMrad(angleMrad): return 0
  for i in 0 ..< 288: outBuf[i] = MujocoSubmitTemplate288[i]
  wrosWriteU64Le(outBuf, 0, seq)
  wrosWriteU64Le(outBuf, 8, deadlineNs)
  wrosWriteU64Le(outBuf, 32, seq)
  let ang = float64(angleMrad) / 1000.0
  let abits = cast[uint64](ang)
  wrosWriteU64Le(outBuf, 256, abits)
  wrosWriteU64Le(outBuf, 280, deadlineNs)
  288

proc mujocoDecodeDriverResult*(data: openArray[byte], resOut: var MujocoDriverResult): bool =
  if data.len < 24: return false
  resOut.remoteStatus = wrosReadU64Le(data, 0)
  resOut.bodyLen = wrosReadU64Le(data, 8)
  resOut.echoedSeq = wrosReadU64Le(data, 16)
  true
