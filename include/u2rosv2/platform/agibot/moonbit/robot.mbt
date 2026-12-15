// Complete agibot RobotClient, ObservationRecord, Official Parity, and DriverEnvelope for MoonBit
pub let extension_module : String = "uwvm_ros_v2.platform_extension.agibot.v1"
pub let default_version : UInt = 65536U
pub let default_profile_id : UInt = 0U
pub let profile_count : Int = 5
pub let wire_type_count : Int = 133
pub let official_record_count : Int = 133
pub let official_constant_count : Int = 176
pub let route_count : Int = 358
pub let feedback_route_count : Int = 200
pub let command_route_count : Int = 158
pub let rt_op_count : Int = 0
pub let native_method_count : Int = 18
pub let profile_n_0_8_1 : UInt = 2049U
pub let profile_n_0_8_2 : UInt = 2050U
pub let profile_n_0_9_0 : UInt = 2304U
pub let profile_n_1_0_0 : UInt = 65536U
pub let profile_n_1_1_0 : UInt = 65792U
pub let wire_type_aimdk_msgs_msg_region : UInt = 29535449U
pub let wire_type_aimdk_msgs_msg_robotresource : UInt = 59207127U
pub let wire_type_aimdk_msgs_srv_getmcaction_response : UInt = 71421425U
pub let wire_type_aimdk_msgs_srv_playvideogroup_response : UInt = 75493749U
pub let wire_type_aimdk_msgs_msg_focusresponse : UInt = 79372236U
pub let wire_type_aimdk_msgs_srv_getalljointstate_response : UInt = 140454523U
pub let wire_type_aimdk_msgs_msg_mcinputaction : UInt = 199554265U
pub let wire_type_aimdk_msgs_msg_pmustate : UInt = 204132558U
pub let wire_type_aimdk_msgs_srv_getvolume_response : UInt = 209411637U
pub let wire_type_aimdk_msgs_srv_playemoji_response : UInt = 227481519U
pub let wire_type_sensor_msgs_msg_image : UInt = 232456162U
pub let wire_type_aimdk_msgs_srv_migratesystemstate_request : UInt = 244023954U
pub let wire_type_aimdk_msgs_srv_setmcpresetmotion_request : UInt = 299800460U
pub let wire_type_aimdk_msgs_srv_migratesystemstate_response : UInt = 302389566U
pub let wire_type_geometry_msgs_msg_vector3 : UInt = 330273489U
pub let wire_type_aimdk_msgs_srv_getalljointstate_request : UInt = 524795941U
pub let wire_type_aimdk_msgs_srv_setagentpropertiesrequest_response : UInt = 534944956U
pub let wire_type_aimdk_msgs_srv_playvideo_response : UInt = 538721688U
pub let wire_type_aimdk_msgs_msg_qrpoint : UInt = 567892440U
pub let wire_type_aimdk_msgs_srv_executeactionresource_request : UInt = 646080136U
pub let wire_type_aimdk_msgs_msg_handcommandarray : UInt = 650602102U
pub let wire_type_aimdk_msgs_srv_playaudiofile_response : UInt = 657390085U
pub let wire_type_aimdk_msgs_srv_getstoredmapbyname_response : UInt = 704737534U
pub let wire_type_aimdk_msgs_srv_executeactionresource_response : UInt = 717098532U
pub let wire_type_aimdk_msgs_msg_commontaskresponse : UInt = 822121622U
pub let wire_type_aimdk_msgs_msg_handstate : UInt = 917867841U
pub let wire_type_aimdk_msgs_msg_mcpresetmotion : UInt = 954120620U
pub let wire_type_aimdk_msgs_msg_audioinfo : UInt = 975053605U
pub let wire_type_aimdk_msgs_msg_jointstatearray : UInt = 1023290089U
pub let wire_type_std_msgs_msg_header : UInt = 1051438685U
pub let wire_type_aimdk_msgs_srv_getmute_request : UInt = 1124432708U
pub let wire_type_aimdk_msgs_srv_playvideo_request : UInt = 1129172276U
pub let wire_type_aimdk_msgs_msg_systemstatus : UInt = 1144187586U
pub let wire_type_std_msgs_msg_string : UInt = 1195749121U
pub let wire_type_aimdk_msgs_msg_responseheader : UInt = 1215259315U
pub let wire_type_aimdk_msgs_srv_getsystemstate_request : UInt = 1231454909U
pub let wire_type_aimdk_msgs_msg_mcactioninfo : UInt = 1255583339U
pub let wire_type_sensor_msgs_msg_camerainfo : UInt = 1264000006U
pub let wire_type_aimdk_msgs_srv_getmcaction_request : UInt = 1281697475U
pub let wire_type_geometry_msgs_msg_pose : UInt = 1403995258U
pub let wire_type_aimdk_msgs_msg_slavedevice : UInt = 1433127574U
pub let wire_type_nav_msgs_msg_mapmetadata : UInt = 1471549179U
pub let wire_type_aimdk_msgs_msg_domainerrorstate : UInt = 1490444202U
pub let wire_type_aimdk_msgs_msg_handtouchsensordata : UInt = 1500866717U
pub let wire_type_sensor_msgs_msg_pointcloud2 : UInt = 1505041768U
pub let wire_type_aimdk_msgs_msg_mcinputsource : UInt = 1511014142U
pub let wire_type_aimdk_msgs_srv_playvideogroup_request : UInt = 1535021743U
pub let wire_type_aimdk_msgs_srv_setmicsourcerequest_response : UInt = 1541351402U
pub let wire_type_geometry_msgs_msg_point : UInt = 1571244019U
pub let wire_type_aimdk_msgs_msg_audiovadstatetype : UInt = 1619176545U
pub let wire_type_geometry_msgs_msg_point32 : UInt = 1666071670U
pub let wire_type_sensor_msgs_msg_imu : UInt = 1719955074U
pub let wire_type_aimdk_msgs_srv_playemoji_request : UInt = 1796012017U
pub let wire_type_aimdk_msgs_msg_focusrequester : UInt = 1854586807U
pub let wire_type_aimdk_msgs_srv_playtts_response : UInt = 1916496670U
pub let wire_type_nav_msgs_msg_odometry : UInt = 1939916691U
pub let wire_type_aimdk_msgs_srv_getstoredmapbyname_request : UInt = 1991924562U
pub let wire_type_aimdk_msgs_srv_getrobotresources_response : UInt = 2008906820U
pub let wire_type_aimdk_msgs_msg_mclocomotionvelocity : UInt = 2055449551U
pub let wire_type_aimdk_msgs_msg_processedaudiooutput : UInt = 2078619638U
pub let wire_type_aimdk_msgs_msg_playttsrequest : UInt = 2174867189U
pub let wire_type_aimdk_msgs_msg_navipoint : UInt = 2202565801U
pub let wire_type_aimdk_msgs_srv_getrobotresources_request : UInt = 2250876200U
pub let wire_type_aimdk_msgs_msg_path : UInt = 2276519290U
pub let wire_type_aimdk_msgs_msg_ttsprioritylevel : UInt = 2338832216U
pub let wire_type_sensor_msgs_msg_regionofinterest : UInt = 2356305858U
pub let wire_type_aimdk_msgs_srv_setmcaction_request : UInt = 2360957751U
pub let wire_type_aimdk_msgs_msg_messageheader : UInt = 2385040157U
pub let wire_type_aimdk_msgs_msg_mcactioncommand : UInt = 2400132796U
pub let wire_type_aimdk_msgs_srv_setmute_response : UInt = 2408898420U
pub let wire_type_geometry_msgs_msg_twistwithcovariance : UInt = 2430634955U
pub let wire_type_aimdk_msgs_msg_handtype : UInt = 2443046388U
pub let wire_type_aimdk_msgs_msg_hrpoint : UInt = 2468348579U
pub let wire_type_aimdk_msgs_msg_requestheader : UInt = 2542151319U
pub let wire_type_aimdk_msgs_srv_gethandtype_response : UInt = 2549948024U
pub let wire_type_aimdk_msgs_srv_getmicsourcerequest_request : UInt = 2615930930U
pub let wire_type_aimdk_msgs_msg_commonrequest : UInt = 2631304329U
pub let wire_type_aimdk_msgs_srv_setmicsourcerequest_request : UInt = 2661607062U
pub let wire_type_aimdk_msgs_msg_mcaction : UInt = 2664722207U
pub let wire_type_aimdk_msgs_srv_abandonaudiofocus_request : UInt = 2688115674U
pub let wire_type_geometry_msgs_msg_twist : UInt = 2728878210U
pub let wire_type_builtin_interfaces_msg_time : UInt = 2749373673U
pub let wire_type_aimdk_msgs_srv_setmcpresetmotion_response : UInt = 2771569568U
pub let wire_type_aimdk_msgs_msg_touchstate : UInt = 2782404985U
pub let wire_type_aimdk_msgs_srv_playaudiofile_request : UInt = 2799952767U
pub let wire_type_aimdk_msgs_srv_setpmuled_request : UInt = 2810698406U
pub let wire_type_aimdk_msgs_srv_getmicsourcerequest_response : UInt = 2820382046U
pub let wire_type_sensor_msgs_msg_compressedimage : UInt = 2849356969U
pub let wire_type_aimdk_msgs_srv_setvolume_request : UInt = 2940996771U
pub let wire_type_aimdk_msgs_msg_currentversion : UInt = 2986673378U
pub let wire_type_aimdk_msgs_msg_commonresponse : UInt = 3049146615U
pub let wire_type_aimdk_msgs_msg_playstatechange : UInt = 3053830960U
pub let wire_type_aimdk_msgs_msg_jointstate : UInt = 3065066612U
pub let wire_type_aimdk_msgs_srv_gethandtype_request : UInt = 3072700052U
pub let wire_type_aimdk_msgs_msg_jointcommandarray : UInt = 3098650221U
pub let wire_type_aimdk_msgs_srv_abandonaudiofocus_response : UInt = 3124937206U
pub let wire_type_aimdk_msgs_srv_playtts_request : UInt = 3172073970U
pub let wire_type_aimdk_msgs_srv_setagentpropertiesrequest_request : UInt = 3173321840U
pub let wire_type_aimdk_msgs_srv_requestaudiofocus_request : UInt = 3293174382U
pub let wire_type_aimdk_msgs_srv_setmute_request : UInt = 3351576344U
pub let wire_type_aimdk_msgs_msg_agentpropertiesvalue : UInt = 3364410748U
pub let wire_type_aimdk_msgs_msg_playttsresponse : UInt = 3385115211U
pub let wire_type_aimdk_msgs_srv_getsystemstate_response : UInt = 3425194979U
pub let wire_type_sensor_msgs_msg_pointfield : UInt = 3512663715U
pub let wire_type_aimdk_msgs_srv_getcurrentinputsource_response : UInt = 3515973165U
pub let wire_type_geometry_msgs_msg_polygon : UInt = 3525738587U
pub let wire_type_aimdk_msgs_srv_setmcinputsource_response : UInt = 3528953586U
pub let wire_type_geometry_msgs_msg_quaternion : UInt = 3542516987U
pub let wire_type_aimdk_msgs_srv_setmcinputsource_request : UInt = 3549054894U
pub let wire_type_aimdk_msgs_msg_audiofile : UInt = 3579081571U
pub let wire_type_geometry_msgs_msg_pose2d : UInt = 3590124308U
pub let wire_type_aimdk_msgs_srv_getmute_response : UInt = 3602996008U
pub let wire_type_aimdk_msgs_msg_agentproperties : UInt = 3612583815U
pub let wire_type_geometry_msgs_msg_posewithcovariance : UInt = 3617021779U
pub let wire_type_aimdk_msgs_msg_mccontrolarea : UInt = 3651527387U
pub let wire_type_aimdk_msgs_msg_playstatetype : UInt = 3835341712U
pub let wire_type_aimdk_msgs_srv_getcurrentinputsource_request : UInt = 3848593751U
pub let wire_type_aimdk_msgs_srv_setmcaction_response : UInt = 3876479885U
pub let wire_type_aimdk_msgs_msg_audiodata : UInt = 3918444229U
pub let wire_type_aimdk_msgs_msg_agentpropertyidtype : UInt = 3921713298U
pub let wire_type_aimdk_msgs_msg_faceemojistatus : UInt = 3927029944U
pub let wire_type_aimdk_msgs_msg_audioplayback : UInt = 3933543948U
pub let wire_type_aimdk_msgs_srv_setvolume_response : UInt = 3968781137U
pub let wire_type_aimdk_msgs_msg_commonstate : UInt = 3995007133U
pub let wire_type_aimdk_msgs_msg_handstatearray : UInt = 4010840554U
pub let wire_type_aimdk_msgs_msg_handcommand : UInt = 4083234805U
pub let wire_type_aimdk_msgs_msg_jointcommand : UInt = 4090886800U
pub let wire_type_aimdk_msgs_srv_requestaudiofocus_response : UInt = 4137658290U
pub let wire_type_aimdk_msgs_msg_qrcode : UInt = 4199916347U
pub let wire_type_aimdk_msgs_srv_setpmuled_response : UInt = 4207122938U
pub let wire_type_aimdk_msgs_msg_audiocapture : UInt = 4228398433U
pub let wire_type_aimdk_msgs_srv_getvolume_request : UInt = 4271663983U
pub let wire_type_aimdk_msgs_msg_mcactionstatus : UInt = 4286400681U
pub let const_aimdk_msgs_msg_agentpropertyidtype_agent_property_duplex_timeout : Int = 5
pub let const_aimdk_msgs_msg_agentpropertyidtype_agent_property_environment_switch : Int = 6
pub let const_aimdk_msgs_msg_agentpropertyidtype_agent_property_greet : Int = 3
pub let const_aimdk_msgs_msg_agentpropertyidtype_agent_property_head_follow : Int = 4
pub let const_aimdk_msgs_msg_agentpropertyidtype_agent_property_language : Int = 1
pub let const_aimdk_msgs_msg_agentpropertyidtype_agent_property_language_list : Int = 9
pub let const_aimdk_msgs_msg_agentpropertyidtype_agent_property_run_mode : Int = 2
pub let const_aimdk_msgs_msg_agentpropertyidtype_agent_property_site_switch : Int = 8
pub let const_aimdk_msgs_msg_agentpropertyidtype_agent_property_undefined : Int = 0
pub let const_aimdk_msgs_msg_agentpropertyidtype_agent_property_welcome_status : Int = 7
pub let const_aimdk_msgs_msg_audiovadstatetype_audio_vad_state_begin : Int = 1
pub let const_aimdk_msgs_msg_audiovadstatetype_audio_vad_state_end : Int = 3
pub let const_aimdk_msgs_msg_audiovadstatetype_audio_vad_state_none : Int = 0
pub let const_aimdk_msgs_msg_audiovadstatetype_audio_vad_state_processing : Int = 2
pub let const_aimdk_msgs_msg_commonstate_aborted : Int = 3
pub let const_aimdk_msgs_msg_commonstate_created : Int = 300
pub let const_aimdk_msgs_msg_commonstate_failure : Int = 2
pub let const_aimdk_msgs_msg_commonstate_invalid : Int = 5
pub let const_aimdk_msgs_msg_commonstate_in_manual : Int = 6
pub let const_aimdk_msgs_msg_commonstate_not_ready : Int = 100
pub let const_aimdk_msgs_msg_commonstate_pending : Int = 200
pub let const_aimdk_msgs_msg_commonstate_running : Int = 400
pub let const_aimdk_msgs_msg_commonstate_success : Int = 1
pub let const_aimdk_msgs_msg_commonstate_timeout : Int = 4
pub let const_aimdk_msgs_msg_commonstate_unknown : Int = 0
pub let const_aimdk_msgs_msg_domainerrorstate_damping : Int = 1
pub let const_aimdk_msgs_msg_domainerrorstate_disable : Int = 3
pub let const_aimdk_msgs_msg_domainerrorstate_disconnect : Int = 4
pub let const_aimdk_msgs_msg_domainerrorstate_none : Int = 0
pub let const_aimdk_msgs_msg_domainerrorstate_powerdown : Int = 2
pub let const_aimdk_msgs_msg_faceemojistatus_status_finished : Int = 3
pub let const_aimdk_msgs_msg_faceemojistatus_status_idle : Int = 0
pub let const_aimdk_msgs_msg_faceemojistatus_status_running : Int = 2
pub let const_aimdk_msgs_msg_faceemojistatus_status_start : Int = 1
pub let const_aimdk_msgs_msg_faceemojistatus_status_stopped : Int = 4
pub let const_aimdk_msgs_msg_handtype_claw : Int = 2
pub let const_aimdk_msgs_msg_handtype_error : Int = 255
pub let const_aimdk_msgs_msg_handtype_leisai_nimble_hands : Int = 3
pub let const_aimdk_msgs_msg_handtype_nimble_hands : Int = 1
pub let const_aimdk_msgs_msg_handtype_none : Int = 0
pub let const_aimdk_msgs_msg_mcaction_ascend_stairs : Int = 2006
pub let const_aimdk_msgs_msg_mcaction_crouch_down_default : Int = 2002
pub let const_aimdk_msgs_msg_mcaction_damping_default : Int = 3
pub let const_aimdk_msgs_msg_mcaction_descend_stairs : Int = 2008
pub let const_aimdk_msgs_msg_mcaction_joint_default : Int = 100
pub let const_aimdk_msgs_msg_mcaction_joint_freeze : Int = 101
pub let const_aimdk_msgs_msg_mcaction_lie_down_default : Int = 2004
pub let const_aimdk_msgs_msg_mcaction_locomotion_default : Int = 300
pub let const_aimdk_msgs_msg_mcaction_locomotion_step : Int = 302
pub let const_aimdk_msgs_msg_mcaction_passive_default : Int = 1
pub let const_aimdk_msgs_msg_mcaction_run_default : Int = 301
pub let const_aimdk_msgs_msg_mcaction_sit_down_default : Int = 2000
pub let const_aimdk_msgs_msg_mcaction_soft_emergency_stop : Int = 2
pub let const_aimdk_msgs_msg_mcaction_stand_body_control : Int = 201
pub let const_aimdk_msgs_msg_mcaction_stand_default : Int = 200
pub let const_aimdk_msgs_msg_mcaction_stand_up_default : Int = 2005
pub let const_aimdk_msgs_msg_mcaction_vr_remote_controller : Int = 400
pub let const_aimdk_msgs_msg_mcaction_zero_torque_default : Int = 4
pub let const_aimdk_msgs_msg_mcactionstatus_idle : Int = 0
pub let const_aimdk_msgs_msg_mcactionstatus_running : Int = 100
pub let const_aimdk_msgs_msg_mcactionstatus_transition : Int = 200
pub let const_aimdk_msgs_msg_mccontrolarea_head : Int = 4
pub let const_aimdk_msgs_msg_mccontrolarea_left_hand : Int = 1
pub let const_aimdk_msgs_msg_mccontrolarea_none : Int = 0
pub let const_aimdk_msgs_msg_mccontrolarea_right_hand : Int = 2
pub let const_aimdk_msgs_msg_mccontrolarea_waist : Int = 8
pub let const_aimdk_msgs_msg_mcinputaction_inputaction_add : Int = 1001
pub let const_aimdk_msgs_msg_mcinputaction_inputaction_delete : Int = 1003
pub let const_aimdk_msgs_msg_mcinputaction_inputaction_disable : Int = 2002
pub let const_aimdk_msgs_msg_mcinputaction_inputaction_enable : Int = 2001
pub let const_aimdk_msgs_msg_mcinputaction_inputaction_modify : Int = 1002
pub let const_aimdk_msgs_msg_mcpresetmotion_clap_hand : Int = 1008
pub let const_aimdk_msgs_msg_mcpresetmotion_clipfist : Int = 1009
pub let const_aimdk_msgs_msg_mcpresetmotion_flying_kiss_hand : Int = 1004
pub let const_aimdk_msgs_msg_mcpresetmotion_hitclap : Int = 3015
pub let const_aimdk_msgs_msg_mcpresetmotion_interaction_bassdance1 : Int = 3013
pub let const_aimdk_msgs_msg_mcpresetmotion_interaction_bassdance2 : Int = 3014
pub let const_aimdk_msgs_msg_mcpresetmotion_interaction_blowkiss : Int = 3012
pub let const_aimdk_msgs_msg_mcpresetmotion_interaction_bow : Int = 3001
pub let const_aimdk_msgs_msg_mcpresetmotion_interaction_cheer : Int = 3011
pub let const_aimdk_msgs_msg_mcpresetmotion_interaction_chestwave : Int = 3010
pub let const_aimdk_msgs_msg_mcpresetmotion_interaction_handx : Int = 3009
pub let const_aimdk_msgs_msg_mcpresetmotion_interaction_hug : Int = 3008
pub let const_aimdk_msgs_msg_mcpresetmotion_interaction_lightwave : Int = 3007
pub let const_aimdk_msgs_msg_mcpresetmotion_interaction_like : Int = 3002
pub let const_aimdk_msgs_msg_mcpresetmotion_interaction_photoposture : Int = 3018
pub let const_aimdk_msgs_msg_mcpresetmotion_interaction_phototrippleposture : Int = 3019
pub let const_aimdk_msgs_msg_mcpresetmotion_interaction_sad : Int = 3006
pub let const_aimdk_msgs_msg_mcpresetmotion_interaction_speak : Int = 3016
pub let const_aimdk_msgs_msg_mcpresetmotion_interaction_sweatheart : Int = 3004
pub let const_aimdk_msgs_msg_mcpresetmotion_interaction_ye : Int = 3003
pub let const_aimdk_msgs_msg_mcpresetmotion_point_head : Int = 4001
pub let const_aimdk_msgs_msg_mcpresetmotion_raise_hand : Int = 1001
pub let const_aimdk_msgs_msg_mcpresetmotion_salute : Int = 1013
pub let const_aimdk_msgs_msg_mcpresetmotion_shake_hand : Int = 1003
pub let const_aimdk_msgs_msg_mcpresetmotion_shake_head : Int = 4002
pub let const_aimdk_msgs_msg_mcpresetmotion_turn_wave_hand : Int = 2001
pub let const_aimdk_msgs_msg_mcpresetmotion_wave_hand : Int = 1002
pub let const_aimdk_msgs_msg_playstatetype_player_state_closed : Int = 0
pub let const_aimdk_msgs_msg_playstatetype_player_state_playing : Int = 1
pub let const_aimdk_msgs_msg_playstatetype_player_state_stoped : Int = 2
pub let const_aimdk_msgs_msg_region_region_drawing_closure : Int = 1
pub let const_aimdk_msgs_msg_region_region_drawing_lines : Int = 2
pub let const_aimdk_msgs_msg_region_region_drawing_undefined : Int = 0
pub let const_aimdk_msgs_msg_region_region_undefined : Int = 0
pub let const_aimdk_msgs_msg_region_region_virtual_wall : Int = 2
pub let const_aimdk_msgs_msg_region_region_working_space : Int = 1
pub let const_aimdk_msgs_msg_systemstatus_in_fallback : Int = 4
pub let const_aimdk_msgs_msg_systemstatus_in_fallback_move : Int = 5
pub let const_aimdk_msgs_msg_systemstatus_in_initial : Int = 0
pub let const_aimdk_msgs_msg_systemstatus_in_move : Int = 2
pub let const_aimdk_msgs_msg_systemstatus_in_ready : Int = 1
pub let const_aimdk_msgs_msg_systemstatus_in_rollback : Int = 3
pub let const_aimdk_msgs_msg_touchstate_idle : Int = 1
pub let const_aimdk_msgs_msg_touchstate_pat_once : Int = 4
pub let const_aimdk_msgs_msg_touchstate_pat_triple : Int = 6
pub let const_aimdk_msgs_msg_touchstate_pat_twice : Int = 5
pub let const_aimdk_msgs_msg_touchstate_slide : Int = 3
pub let const_aimdk_msgs_msg_touchstate_touch : Int = 2
pub let const_aimdk_msgs_msg_touchstate_unknown : Int = 0
pub let const_aimdk_msgs_msg_ttsprioritylevel_background_l1 : Int = 1
pub let const_aimdk_msgs_msg_ttsprioritylevel_interaction_l6 : Int = 6
pub let const_aimdk_msgs_msg_ttsprioritylevel_mission_l4 : Int = 4
pub let const_aimdk_msgs_msg_ttsprioritylevel_safety_l10 : Int = 10
pub let const_aimdk_msgs_msg_ttsprioritylevel_service_l2 : Int = 2
pub let const_aimdk_msgs_msg_ttsprioritylevel_system_l7 : Int = 7
pub let const_aimdk_msgs_msg_ttsprioritylevel_unknown : Int = 0
pub let const_aimdk_msgs_msg_ttsprioritylevel_warning_l8 : Int = 8
pub let const_aimdk_msgs_srv_playemoji_request_emotion_eye_abnormal : Int = 70
pub let const_aimdk_msgs_srv_playemoji_request_emotion_eye_actcute : Int = 150
pub let const_aimdk_msgs_srv_playemoji_request_emotion_eye_adore : Int = 200
pub let const_aimdk_msgs_srv_playemoji_request_emotion_eye_angry : Int = 180
pub let const_aimdk_msgs_srv_playemoji_request_emotion_eye_boring_1 : Int = 60
pub let const_aimdk_msgs_srv_playemoji_request_emotion_eye_charge : Int = 220
pub let const_aimdk_msgs_srv_playemoji_request_emotion_eye_close : Int = 40
pub let const_aimdk_msgs_srv_playemoji_request_emotion_eye_confuse : Int = 130
pub let const_aimdk_msgs_srv_playemoji_request_emotion_eye_extremeadore : Int = 210
pub let const_aimdk_msgs_srv_playemoji_request_emotion_eye_extremeangry : Int = 190
pub let const_aimdk_msgs_srv_playemoji_request_emotion_eye_extremehappy_1 : Int = 100
pub let const_aimdk_msgs_srv_playemoji_request_emotion_eye_extremehappy_2 : Int = 101
pub let const_aimdk_msgs_srv_playemoji_request_emotion_eye_happy : Int = 90
pub let const_aimdk_msgs_srv_playemoji_request_emotion_eye_open : Int = 50
pub let const_aimdk_msgs_srv_playemoji_request_emotion_eye_sad : Int = 110
pub let const_aimdk_msgs_srv_playemoji_request_emotion_eye_serious : Int = 160
pub let const_aimdk_msgs_srv_playemoji_request_emotion_eye_shock : Int = 140
pub let const_aimdk_msgs_srv_playemoji_request_emotion_eye_sleepy : Int = 80
pub let const_aimdk_msgs_srv_playemoji_request_emotion_eye_sympathy : Int = 120
pub let const_aimdk_msgs_srv_playemoji_request_emotion_eye_thinking : Int = 170
pub let const_aimdk_msgs_srv_playemoji_request_emotion_idle_blink : Int = 1
pub let const_aimdk_msgs_srv_playemoji_request_emotion_idle_calm_1 : Int = 10
pub let const_aimdk_msgs_srv_playemoji_request_emotion_idle_calm_2 : Int = 11
pub let const_aimdk_msgs_srv_playemoji_request_emotion_idle_cute_1 : Int = 30
pub let const_aimdk_msgs_srv_playemoji_request_emotion_idle_cute_2 : Int = 31
pub let const_aimdk_msgs_srv_playemoji_request_emotion_idle_cute_3 : Int = 32
pub let const_aimdk_msgs_srv_playemoji_request_emotion_idle_cute_4 : Int = 33
pub let const_aimdk_msgs_srv_playemoji_request_emotion_idle_game : Int = 20
pub let const_aimdk_msgs_srv_playemoji_request_emotion_mode_loop : Int = 2
pub let const_aimdk_msgs_srv_playemoji_request_emotion_mode_once : Int = 1
pub let const_aimdk_msgs_srv_playemoji_request_emotion_unknown : Int = 0
pub let const_aimdk_msgs_srv_playvideogroup_request_emotion_mode_loop : Int = 2
pub let const_aimdk_msgs_srv_playvideogroup_request_emotion_mode_once : Int = 1
pub let const_aimdk_msgs_srv_playvideo_request_emotion_mode_loop : Int = 2
pub let const_aimdk_msgs_srv_playvideo_request_emotion_mode_once : Int = 1
pub let const_aimdk_msgs_srv_setpmuled_request_led_strip_mode_breath : Int = 1
pub let const_aimdk_msgs_srv_setpmuled_request_led_strip_mode_constant : Int = 0
pub let const_aimdk_msgs_srv_setpmuled_request_led_strip_mode_flash : Int = 2
pub let const_aimdk_msgs_srv_setpmuled_request_led_strip_mode_flow : Int = 3
pub let const_aimdk_msgs_srv_setpmuled_request_led_strip_mode_max : Int = 4
pub let const_sensor_msgs_msg_pointfield_float32 : Int = 7
pub let const_sensor_msgs_msg_pointfield_float64 : Int = 8
pub let const_sensor_msgs_msg_pointfield_int16 : Int = 3
pub let const_sensor_msgs_msg_pointfield_int32 : Int = 5
pub let const_sensor_msgs_msg_pointfield_int8 : Int = 1
pub let const_sensor_msgs_msg_pointfield_uint16 : Int = 4
pub let const_sensor_msgs_msg_pointfield_uint32 : Int = 6
pub let const_sensor_msgs_msg_pointfield_uint8 : Int = 2

extern "c" fn wros_mbt_version() -> UInt = "wros_plat_version"
extern "c" fn wros_mbt_profile() -> UInt = "wros_plat_profile"
extern "c" fn wros_mbt_verify_robot() -> Int = "wros_plat_verify_robot"
extern "c" fn wros_mbt_verify_agp() -> Int = "wros_plat_verify_agp"
extern "c" fn wros_mbt_verify_parity() -> Int = "wros_plat_verify_parity"

pub fn client_version() -> UInt { wros_mbt_version() }
pub fn client_profile() -> UInt { wros_mbt_profile() }
pub fn verify_robot_client() -> Bool { wros_mbt_verify_robot() == 1 }
pub fn verify_agp() -> Bool { wros_mbt_verify_agp() == 1 }
pub fn verify_parity() -> Bool { wros_mbt_verify_parity() == 1 }

pub fn agp_encode_page(flags : UInt, total_len : UInt64, page_offset : UInt, payload : Array[Int]) -> Array[Int]? {
  if page_offset.to_uint64() + payload.length().to_uint64() > total_len { return None }
  let out : Array[Int] = [0x41, 0x47, 0x50, 0x01]
  for i = 0; i < 4; i = i + 1 { out.push(((flags >> (8 * i)) & 0xffU).to_int()) }
  for i = 0; i < 8; i = i + 1 { out.push(((total_len >> (8 * i)) & 0xffUL).to_int()) }
  for i = 0; i < 4; i = i + 1 { out.push(((page_offset >> (8 * i)) & 0xffU).to_int()) }
  let plen = payload.length().to_uint()
  for i = 0; i < 4; i = i + 1 { out.push(((plen >> (8 * i)) & 0xffU).to_int()) }
  for i = 0; i < payload.length(); i = i + 1 { out.push(payload[i] & 0xff) }
  Some(out)
}

pub fn agp_decode_page(frame : Array[Int]) -> (UInt, UInt64, UInt, Array[Int])? {
  if frame.length() < 24 || frame[0] != 0x41 || frame[1] != 0x47 || frame[2] != 0x50 || frame[3] != 0x01 { return None }
  let mut fl : UInt = 0U; let mut tl : UInt64 = 0UL; let mut off : UInt = 0U; let mut pl : UInt = 0U
  for i = 0; i < 4; i = i + 1 { fl = fl | ((frame[4 + i] & 0xff).to_uint() << (8 * i)) }
  for i = 0; i < 8; i = i + 1 { tl = tl | ((frame[8 + i] & 0xff).to_uint64() << (8 * i)) }
  for i = 0; i < 4; i = i + 1 { off = off | ((frame[16 + i] & 0xff).to_uint() << (8 * i)) }
  for i = 0; i < 4; i = i + 1 { pl = pl | ((frame[20 + i] & 0xff).to_uint() << (8 * i)) }
  if 24UL + pl.to_uint64() != frame.length().to_uint64() { return None }
  if off.to_uint64() + pl.to_uint64() > tl { return None }
  let pay : Array[Int] = []
  for i = 24; i < frame.length(); i = i + 1 { pay.push(frame[i] & 0xff) }
  Some((fl, tl, off, pay))
}

pub fn agp_page_count(total_len : UInt64, page_cap : UInt) -> UInt64 {
  if total_len == 0UL || page_cap == 0U { return 0UL }
  let c = page_cap.to_uint64()
  (total_len + c - 1UL) / c
}

pub fn driver_encode_command(seq : UInt64, payload : Array[Int]) -> Array[Int] {
  let out : Array[Int] = []
  for i = 0; i < 8; i = i + 1 {
    out.push(((seq >> (8 * i)) & 0xffUL).to_int())
  }
  for i = 0; i < payload.length(); i = i + 1 {
    out.push(payload[i] & 0xff)
  }
  out
}

pub fn driver_decode_feedback(frame : Array[Int]) -> (UInt64, Array[Int])? {
  if frame.length() < 8 { return None }
  let mut seq : UInt64 = 0
  for i = 0; i < 8; i = i + 1 {
    seq = seq | ((frame[i] & 0xff).to_uint64() << (8 * i))
  }
  let payload : Array[Int] = []
  for i = 8; i < frame.length(); i = i + 1 {
    payload.push(frame[i] & 0xff)
  }
  Some((seq, payload))
}

pub let domain_dof : Int = 32
pub let domain_control_hz : Int = 500
pub let aimdk_action_idle : Int = 0
pub let aimdk_action_joint_control : Int = 1
pub let aimdk_action_whole_body : Int = 2
pub let aimdk_hand_omni : Int = 1
pub let aimdk_audio_duplex : Int = 2
pub let aimdk_power_active : Int = 1
pub let aimdk_safety_ok : Int = 0
pub let aimdk_safety_estop : Int = 3
extern "c" fn wros_mbt_dom_dof() -> UInt = "wros_plat_dom_dof"
extern "c" fn wros_mbt_dom_hz() -> UInt = "wros_plat_dom_control_hz"
extern "c" fn wros_mbt_verify_domain_workflow() -> Int = "wros_plat_verify_domain_workflow"
pub fn domain_dof_query() -> UInt { wros_mbt_dom_dof() }
pub fn domain_hz_query() -> UInt { wros_mbt_dom_hz() }
pub fn verify_domain_workflow() -> Bool { wros_mbt_verify_domain_workflow() == 1 }

fn wros_is_byte(x : Int) -> Bool { x >= 0 && x <= 255 }
fn wros_read_i32_le(b : Array[Int], off : Int) -> Int {
  let u = (b[off] & 0xff) | ((b[off + 1] & 0xff) << 8) | ((b[off + 2] & 0xff) << 16) | ((b[off + 3] & 0xff) << 24)
  u
}
fn wros_push_i32_le(out : Array[Int], v : Int) -> Unit {
  for i = 0; i < 4; i = i + 1 { out.push((v >> (8 * i)) & 0xff) }
}

pub struct AimdkLifecycleCmd {
  action_mode_code : Int
  power_domain_idx : Int
  enable_motion_bit : Int
  head_follow_bit : Int
  watchdog_ms : Int
}
pub fn AimdkLifecycleCmd::sample() -> AimdkLifecycleCmd {
  { action_mode_code: 2, power_domain_idx: 1, enable_motion_bit: 1, head_follow_bit: 1, watchdog_ms: 100 }
}
pub fn AimdkLifecycleCmd::validate(self : AimdkLifecycleCmd) -> Bool {
  if self.action_mode_code < 0 || self.action_mode_code > 8 { return false }
  if self.power_domain_idx < 0 || self.power_domain_idx > 7 { return false }
  if self.enable_motion_bit < 0 || self.enable_motion_bit > 1 { return false }
  if self.head_follow_bit < 0 || self.head_follow_bit > 1 { return false }
  if self.watchdog_ms < 10 || self.watchdog_ms > 5000 { return false }
  true
}
pub fn AimdkLifecycleCmd::encode(self : AimdkLifecycleCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464992257)
  wros_push_i32_le(out, self.action_mode_code)
  wros_push_i32_le(out, self.power_domain_idx)
  wros_push_i32_le(out, self.enable_motion_bit)
  wros_push_i32_le(out, self.head_follow_bit)
  wros_push_i32_le(out, self.watchdog_ms)
  Some(out)
}
pub fn AimdkLifecycleCmd::decode(data : Array[Int]) -> AimdkLifecycleCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464992257 { return None }
  let rec : AimdkLifecycleCmd = { action_mode_code: wros_read_i32_le(data, 4), power_domain_idx: wros_read_i32_le(data, 8), enable_motion_bit: wros_read_i32_le(data, 12), head_follow_bit: wros_read_i32_le(data, 16), watchdog_ms: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct AimdkWholeBodyJointCmd {
  limb_group_idx : Int
  joint_slot_idx : Int
  pos_target_mrad : Int
  vel_limit_mrad_s : Int
  effort_limit_mnm : Int
}
pub fn AimdkWholeBodyJointCmd::sample() -> AimdkWholeBodyJointCmd {
  { limb_group_idx: 1, joint_slot_idx: 6, pos_target_mrad: 520, vel_limit_mrad_s: 1200, effort_limit_mnm: 22000 }
}
pub fn AimdkWholeBodyJointCmd::validate(self : AimdkWholeBodyJointCmd) -> Bool {
  if self.limb_group_idx < 0 || self.limb_group_idx > 5 { return false }
  if self.joint_slot_idx < 0 || self.joint_slot_idx > 31 { return false }
  if self.pos_target_mrad < -3142 || self.pos_target_mrad > 3142 { return false }
  if self.vel_limit_mrad_s < -6000 || self.vel_limit_mrad_s > 6000 { return false }
  if self.effort_limit_mnm < -150000 || self.effort_limit_mnm > 150000 { return false }
  true
}
pub fn AimdkWholeBodyJointCmd::encode(self : AimdkWholeBodyJointCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464992258)
  wros_push_i32_le(out, self.limb_group_idx)
  wros_push_i32_le(out, self.joint_slot_idx)
  wros_push_i32_le(out, self.pos_target_mrad)
  wros_push_i32_le(out, self.vel_limit_mrad_s)
  wros_push_i32_le(out, self.effort_limit_mnm)
  Some(out)
}
pub fn AimdkWholeBodyJointCmd::decode(data : Array[Int]) -> AimdkWholeBodyJointCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464992258 { return None }
  let rec : AimdkWholeBodyJointCmd = { limb_group_idx: wros_read_i32_le(data, 4), joint_slot_idx: wros_read_i32_le(data, 8), pos_target_mrad: wros_read_i32_le(data, 12), vel_limit_mrad_s: wros_read_i32_le(data, 16), effort_limit_mnm: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct AimdkDexHandCmd {
  hand_side_code : Int
  finger_mask : Int
  closure_permille : Int
  speed_permille : Int
  tactile_cap_mn : Int
}
pub fn AimdkDexHandCmd::sample() -> AimdkDexHandCmd {
  { hand_side_code: 1, finger_mask: 31, closure_permille: 680, speed_permille: 450, tactile_cap_mn: 8000 }
}
pub fn AimdkDexHandCmd::validate(self : AimdkDexHandCmd) -> Bool {
  if self.hand_side_code < 0 || self.hand_side_code > 1 { return false }
  if self.finger_mask < 0 || self.finger_mask > 31 { return false }
  if self.closure_permille < 0 || self.closure_permille > 1000 { return false }
  if self.speed_permille < 1 || self.speed_permille > 1000 { return false }
  if self.tactile_cap_mn < 100 || self.tactile_cap_mn > 25000 { return false }
  true
}
pub fn AimdkDexHandCmd::encode(self : AimdkDexHandCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464992259)
  wros_push_i32_le(out, self.hand_side_code)
  wros_push_i32_le(out, self.finger_mask)
  wros_push_i32_le(out, self.closure_permille)
  wros_push_i32_le(out, self.speed_permille)
  wros_push_i32_le(out, self.tactile_cap_mn)
  Some(out)
}
pub fn AimdkDexHandCmd::decode(data : Array[Int]) -> AimdkDexHandCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464992259 { return None }
  let rec : AimdkDexHandCmd = { hand_side_code: wros_read_i32_le(data, 4), finger_mask: wros_read_i32_le(data, 8), closure_permille: wros_read_i32_le(data, 12), speed_permille: wros_read_i32_le(data, 16), tactile_cap_mn: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct AimdkSystemTelemetry {
  system_state_code : Int
  active_dof_cnt : Int
  pack_voltage_mv : Int
  joint_pos_mrad : Int
  safety_fault_mask : Int
}
pub fn AimdkSystemTelemetry::sample() -> AimdkSystemTelemetry {
  { system_state_code: 2, active_dof_cnt: 32, pack_voltage_mv: 48200, joint_pos_mrad: 515, safety_fault_mask: 0 }
}
pub fn AimdkSystemTelemetry::validate(self : AimdkSystemTelemetry) -> Bool {
  if self.system_state_code < 0 || self.system_state_code > 8 { return false }
  if self.active_dof_cnt < 1 || self.active_dof_cnt > 32 { return false }
  if self.pack_voltage_mv < 36000 || self.pack_voltage_mv > 58800 { return false }
  if self.joint_pos_mrad < -3142 || self.joint_pos_mrad > 3142 { return false }
  if self.safety_fault_mask < 0 || self.safety_fault_mask > 255 { return false }
  true
}
pub fn AimdkSystemTelemetry::encode(self : AimdkSystemTelemetry) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464992260)
  wros_push_i32_le(out, self.system_state_code)
  wros_push_i32_le(out, self.active_dof_cnt)
  wros_push_i32_le(out, self.pack_voltage_mv)
  wros_push_i32_le(out, self.joint_pos_mrad)
  wros_push_i32_le(out, self.safety_fault_mask)
  Some(out)
}
pub fn AimdkSystemTelemetry::decode(data : Array[Int]) -> AimdkSystemTelemetry? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464992260 { return None }
  let rec : AimdkSystemTelemetry = { system_state_code: wros_read_i32_le(data, 4), active_dof_cnt: wros_read_i32_le(data, 8), pack_voltage_mv: wros_read_i32_le(data, 12), joint_pos_mrad: wros_read_i32_le(data, 16), safety_fault_mask: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct AimdkLifecycleClient {
  mut next_seq : UInt64
}
pub fn AimdkLifecycleClient::new() -> AimdkLifecycleClient { { next_seq: 1UL } }
pub fn AimdkLifecycleClient::transition_mc_action(self : AimdkLifecycleClient, cmd : AimdkLifecycleCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn AimdkLifecycleClient::transition_mc_action_submit(self : AimdkLifecycleClient, cmd : AimdkLifecycleCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.transition_mc_action(cmd) {
    None => (22, [])
    Some(req) => transport("agibot.command.submit", capability, memory_index, req)
  }
}

pub struct AimdkWholeBodyMotionClient {
  mut next_seq : UInt64
}
pub fn AimdkWholeBodyMotionClient::new() -> AimdkWholeBodyMotionClient { { next_seq: 1UL } }
pub fn AimdkWholeBodyMotionClient::publish_whole_body_joints(self : AimdkWholeBodyMotionClient, cmd : AimdkWholeBodyJointCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn AimdkWholeBodyMotionClient::publish_whole_body_joints_submit(self : AimdkWholeBodyMotionClient, cmd : AimdkWholeBodyJointCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.publish_whole_body_joints(cmd) {
    None => (22, [])
    Some(req) => transport("agibot.command.submit", capability, memory_index, req)
  }
}

pub struct AimdkDexHandEffectorClient {
  mut next_seq : UInt64
}
pub fn AimdkDexHandEffectorClient::new() -> AimdkDexHandEffectorClient { { next_seq: 1UL } }
pub fn AimdkDexHandEffectorClient::set_dex_hand_grasp(self : AimdkDexHandEffectorClient, cmd : AimdkDexHandCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn AimdkDexHandEffectorClient::set_dex_hand_grasp_submit(self : AimdkDexHandEffectorClient, cmd : AimdkDexHandCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.set_dex_hand_grasp(cmd) {
    None => (22, [])
    Some(req) => transport("agibot.command.submit", capability, memory_index, req)
  }
}

pub struct AimdkSystemTelemetryClient {
  mut next_seq : UInt64
}
pub fn AimdkSystemTelemetryClient::new() -> AimdkSystemTelemetryClient { { next_seq: 1UL } }
pub fn AimdkSystemTelemetryClient::decode_system_telemetry(self : AimdkSystemTelemetryClient, cmd : AimdkSystemTelemetry) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn AimdkSystemTelemetryClient::decode_system_telemetry_submit(self : AimdkSystemTelemetryClient, cmd : AimdkSystemTelemetry, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.decode_system_telemetry(cmd) {
    None => (22, [])
    Some(req) => transport("agibot.feedback.submit", capability, memory_index, req)
  }
}

pub let mujoco_submit_bytes : Int = 288
pub let mujoco_result_bytes : Int = 40
pub let mujoco_status_out_of_range : UInt64 = 13UL
pub let mujoco_nq : Int = 38
pub let mujoco_nv : Int = 37
pub let mujoco_nu : Int = 31
pub let mujoco_direct_steps : Int = 128
pub let native_method_list : Array[String] = [
  "AimdkClient::GetMcAction", "AimdkClient::SetMcAction", "AimdkClient::SetMcPreset",
  "AimdkClient::SetMcInputSource", "AimdkClient::GetJointState", "AimdkClient::SendJointCommand",
  "AimdkClient::SetHandCommand", "AimdkClient::GetHandState", "AimdkClient::SetWaistMove",
  "AimdkClient::SetLocomotionVel", "AimdkClient::GetImuChest", "AimdkClient::GetImuTorso",
  "AimdkClient::GetBatteryState", "AimdkClient::TriggerEmergencyStop", "AimdkClient::SetHeadGaze",
  "AimdkClient::PlayAudioSegment", "AimdkClient::GetTouchSensor", "AimdkClient::ClearFault"
]
pub let native_group_list : Array[String] = [
  "aimdk_msgs", "aimdk_mc", "aimdk_hand",
  "aimdk_hal"
]
extern "c" fn wros_mbt_has_first_native_method() -> Int = "wros_plat_has_first_native_method"
extern "c" fn wros_mbt_verify_mujoco_protocol() -> Int = "wros_plat_verify_mujoco_protocol"
pub fn has_first_native_method() -> Bool { wros_mbt_has_first_native_method() == 1 }
pub fn verify_mujoco_protocol() -> Bool { wros_mbt_verify_mujoco_protocol() == 1 }
pub fn has_native_method(name : String) -> Bool {
  for i = 0; i < native_method_list.length(); i = i + 1 {
    if native_method_list[i] == name { return true }
  }
  false
}
pub fn has_native_group(name : String) -> Bool {
  for i = 0; i < native_group_list.length(); i = i + 1 {
    if native_group_list[i] == name { return true }
  }
  false
}
pub fn mujoco_admit_target_mrad(angle_mrad : Int) -> Bool {
  angle_mrad >= -1000 && angle_mrad <= 1000
}
pub fn mujoco_compute_pd_milli(target_mrad : Int, qpos_mrad : Int, qvel_mrad_s : Int) -> Int {
  let diff = target_mrad.to_int64() - qpos_mrad.to_int64()
  let num = 2000L * diff - 100L * qvel_mrad_s.to_int64()
  let q = num / 1000L
  if q > 1000L { return 1000 }
  if q < -1000L { return -1000 }
  q.to_int()
}
let mujoco_submit_template_288 : Array[Int] = [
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
]
fn wros_write_u64_le_arr(out : Array[Int], off : Int, v : UInt64) -> Unit {
  for i = 0; i < 8; i = i + 1 {
    out[off + i] = ((v >> (8 * i)) & 0xffUL).to_int()
  }
}
fn wros_mrad_f64_le_bytes(angle_mrad : Int) -> Array[Int] {
  if angle_mrad == 0 { return [0, 0, 0, 0, 0, 0, 0, 0] }
  let sign = if angle_mrad < 0 { 1 } else { 0 }
  let mut n = if angle_mrad < 0 { -angle_mrad } else { angle_mrad }
  let mut d = 1000
  let mut e = 0
  while n >= d * 2 { d = d * 2; e = e + 1 }
  while n < d { n = n * 2; e = e - 1 }
  n = n - d
  let mut hi20 = 0
  for _i = 0; _i < 20; _i = _i + 1 { n = n * 2; hi20 = hi20 * 2; if n >= d { hi20 = hi20 + 1; n = n - d } }
  let mut mid16 = 0
  for _i = 0; _i < 16; _i = _i + 1 { n = n * 2; mid16 = mid16 * 2; if n >= d { mid16 = mid16 + 1; n = n - d } }
  let mut lo16 = 0
  for _i = 0; _i < 16; _i = _i + 1 { n = n * 2; lo16 = lo16 * 2; if n >= d { lo16 = lo16 + 1; n = n - d } }
  if n * 2 > d || (n * 2 == d && (lo16 & 1) == 1) {
    lo16 = lo16 + 1
    if lo16 == 65536 {
      lo16 = 0; mid16 = mid16 + 1
      if mid16 == 65536 { mid16 = 0; hi20 = hi20 + 1; if hi20 == 1048576 { hi20 = 0; e = e + 1 } }
    }
  }
  let b45 = hi20 & 65535
  let b67 = (sign * 2048 + (e + 1023)) * 16 + ((hi20 >> 16) & 15)
  [lo16 & 255, (lo16 >> 8) & 255, mid16 & 255, (mid16 >> 8) & 255, b45 & 255, (b45 >> 8) & 255, b67 & 255, (b67 >> 8) & 255]
}
pub fn mujoco_encode_driver_submit(seq : UInt64, deadline_ns : UInt64, angle_mrad : Int) -> Array[Int]? {
  if !mujoco_admit_target_mrad(angle_mrad) { return None }
  let out : Array[Int] = []
  for i = 0; i < 288; i = i + 1 { out.push(mujoco_submit_template_288[i]) }
  wros_write_u64_le_arr(out, 0, seq)
  wros_write_u64_le_arr(out, 8, deadline_ns)
  wros_write_u64_le_arr(out, 32, seq)
  let fb = wros_mrad_f64_le_bytes(angle_mrad)
  for i = 0; i < 8; i = i + 1 { out[256 + i] = fb[i] }
  wros_write_u64_le_arr(out, 280, deadline_ns)
  Some(out)
}
pub fn mujoco_decode_driver_result(frame : Array[Int]) -> (UInt64, UInt64, UInt64)? {
  if frame.length() < 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(frame[i]) { return None } }
  let mut st = 0UL; let mut bl = 0UL; let mut sq = 0UL
  for i = 0; i < 8; i = i + 1 {
    st = st | ((frame[i] & 0xff).to_uint64() << (8 * i))
    bl = bl | ((frame[8 + i] & 0xff).to_uint64() << (8 * i))
    sq = sq | ((frame[16 + i] & 0xff).to_uint64() << (8 * i))
  }
  Some((st, bl, sq))
}

pub extern "C" fn wros_plat_encode_at(key : UInt64, memory : UInt, req : UInt64, n : UInt64, dst : UInt64, capacity : UInt64, written : UInt64) -> UInt = "wros_plat_encode_at"
pub extern "C" fn wros_plat_decode_at(key : UInt64, memory : UInt, req : UInt64, n : UInt64, dst : UInt64, capacity : UInt64, written : UInt64) -> UInt = "wros_plat_decode_at"
pub extern "C" fn wros_plat_feedback_submit_at(key : UInt64, memory : UInt, req : UInt64, n : UInt64, dst : UInt64, capacity : UInt64, written : UInt64) -> UInt = "wros_plat_feedback_submit_at"
pub extern "C" fn wros_plat_feedback_take_at(key : UInt64, memory : UInt, req : UInt64, n : UInt64, dst : UInt64, capacity : UInt64, written : UInt64) -> UInt = "wros_plat_feedback_take_at"
pub extern "C" fn wros_plat_command_submit_at(key : UInt64, memory : UInt, req : UInt64, n : UInt64, dst : UInt64, capacity : UInt64, written : UInt64) -> UInt = "wros_plat_command_submit_at"
pub extern "C" fn wros_plat_command_result_at(key : UInt64, memory : UInt, req : UInt64, n : UInt64, dst : UInt64, capacity : UInt64, written : UInt64) -> UInt = "wros_plat_command_result_at"