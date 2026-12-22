// Complete fanuc RobotClient, ObservationRecord, Official Parity, and DriverEnvelope for MoonBit
pub let extension_module : String = "uwvm_ros_v2.platform_extension.fanuc.v1"
pub let default_version : UInt = 132352U
pub let default_profile_id : UInt = 1130163310U
pub let profile_count : Int = 28
pub let wire_type_count : Int = 151
pub let official_record_count : Int = 151
pub let official_constant_count : Int = 102
pub let route_count : Int = 1274
pub let feedback_route_count : Int = 449
pub let command_route_count : Int = 825
pub let rt_op_count : Int = 0
pub let native_method_count : Int = 65
pub let profile_groovy_0_1_0 : UInt = 2064046720U
pub let profile_humble_1_0_0 : UInt = 2366703953U
pub let profile_humble_1_0_1 : UInt = 2349926334U
pub let profile_humble_1_0_2 : UInt = 2333148715U
pub let profile_humble_1_0_3 : UInt = 2316371096U
pub let profile_humble_1_0_4 : UInt = 2433814429U
pub let profile_humble_1_1_0 : UInt = 640984170U
pub let profile_humble_1_1_1 : UInt = 657761789U
pub let profile_humble_1_2_0 : UInt = 3793898267U
pub let profile_humble_1_2_1 : UInt = 3777120648U
pub let profile_humble_1_2_2 : UInt = 3827453505U
pub let profile_humble_1_2_3 : UInt = 3810675886U
pub let profile_humble_1_3_0 : UInt = 2068178484U
pub let profile_humble_1_4_0 : UInt = 1633839325U
pub let profile_humble_1_5_0 : UInt = 1508325206U
pub let profile_humble_1_6_0 : UInt = 3066256519U
pub let profile_humble_1_7_0 : UInt = 2956307872U
pub let profile_hydro_0_3_2 : UInt = 835905910U
pub let profile_indigo_0_5_0 : UInt = 159277864U
pub let profile_jazzy_2_0_0 : UInt = 1436092777U
pub let profile_jazzy_2_1_0 : UInt = 4005340290U
pub let profile_jazzy_2_2_0 : UInt = 2878852563U
pub let profile_jazzy_2_3_0 : UInt = 3290222252U
pub let profile_jazzy_2_4_0 : UInt = 708451029U
pub let profile_jazzy_2_5_0 : UInt = 1130163310U
pub let profile_kinetic_0_5_1 : UInt = 2777073044U
pub let profile_melodic_0_5_1 : UInt = 2169937686U
pub let profile_noetic_0_6_0 : UInt = 1779330961U
pub let wire_type_fanuc_msgs_msg_numregcmd : UInt = 7549850U
pub let wire_type_fanuc_stream_msg_stoppacket : UInt = 4217298U
pub let wire_type_fanuc_msgs_srv_setpayloadvalue_response : UInt = 76365647U
pub let wire_type_rmi_msgs_srv_addmotioninstruction_response : UInt = 91557056U
pub let wire_type_fanuc_msgs_srv_getpayloadcomp_response : UInt = 98146261U
pub let wire_type_action_msgs_msg_goalstatus : UInt = 120001644U
pub let wire_type_std_msgs_msg_int32 : UInt = 122833988U
pub let wire_type_fanuc_msgs_srv_getpayloadid_request : UInt = 128706345U
pub let wire_type_fanuc_msgs_srv_getpayloadvalue_request : UInt = 188206925U
pub let wire_type_control_msgs_action_followjointtrajectory_result : UInt = 190631043U
pub let wire_type_fanuc_msgs_srv_getpayloadvalue_response : UInt = 203924403U
pub let wire_type_fanuc_stream_msg_controllercapabilitypacket : UInt = 309950424U
pub let wire_type_fanuc_msgs_msg_forcesensor : UInt = 327343621U
pub let wire_type_geometry_msgs_msg_vector3 : UInt = 330273489U
pub let wire_type_fanuc_stream_msg_thresholdpacket : UInt = 360963097U
pub let wire_type_fanuc_msgs_srv_cfgforcesensor_response : UInt = 364947643U
pub let wire_type_control_msgs_msg_jointtrajectorycontrollerstate : UInt = 444847766U
pub let wire_type_fanuc_msgs_srv_getutooldata_request : UInt = 468073363U
pub let wire_type_fanuc_msgs_srv_getnumreg_request : UInt = 510452556U
pub let wire_type_rmi_msgs_srv_addwaitdin_request : UInt = 555678950U
pub let wire_type_fanuc_msgs_srv_setboolio_request : UInt = 597069742U
pub let wire_type_fanuc_msgs_srv_setpayloadcomp_request : UInt = 597920491U
pub let wire_type_fanuc_msgs_srv_setanalogio_response : UInt = 610618826U
pub let wire_type_fanuc_msgs_msg_analogiostate : UInt = 629255185U
pub let wire_type_fanuc_msgs_msg_numregstate : UInt = 629370855U
pub let wire_type_fanuc_msgs_srv_setuframeutool_response : UInt = 657640201U
pub let wire_type_control_msgs_action_followjointtrajectory_sendgoal_response : UInt = 674125851U
pub let wire_type_fanuc_msgs_srv_getanalogio_request : UInt = 694009218U
pub let wire_type_fanuc_msgs_msg_robotstatusext : UInt = 726096617U
pub let wire_type_fanuc_msgs_srv_setposreg_response : UInt = 759866790U
pub let wire_type_fanuc_msgs_srv_getanalogio_response : UInt = 828454894U
pub let wire_type_control_msgs_msg_jointcomponenttolerance : UInt = 856739846U
pub let wire_type_fanuc_msgs_msg_connectionstatus : UInt = 874311890U
pub let wire_type_fanuc_msgs_srv_cfgforcesensor_request : UInt = 881556581U
pub let wire_type_fanuc_msgs_srv_setnumreg_response : UInt = 950062172U
pub let wire_type_rmi_msgs_msg_commandoptions : UInt = 1010178396U
pub let wire_type_std_msgs_msg_header : UInt = 1051438685U
pub let wire_type_rmi_msgs_srv_addsetutool_request : UInt = 1059825103U
pub let wire_type_control_msgs_action_followjointtrajectory_sendgoal_request : UInt = 1082430533U
pub let wire_type_action_msgs_srv_cancelgoal_response : UInt = 1127843338U
pub let wire_type_fanuc_msgs_srv_getuframeutool_response : UInt = 1146895861U
pub let wire_type_fanuc_msgs_srv_reset_request : UInt = 1218254545U
pub let wire_type_fanuc_stream_msg_startpacket : UInt = 1218665202U
pub let wire_type_rmi_msgs_msg_callparam : UInt = 1258377254U
pub let wire_type_std_msgs_msg_float64multiarray : UInt = 1303890382U
pub let wire_type_control_msgs_msg_jointtolerance : UInt = 1385888647U
pub let wire_type_fanuc_msgs_srv_setuframedata_response : UInt = 1393132770U
pub let wire_type_fanuc_msgs_msg_iocmd : UInt = 1454616436U
pub let wire_type_fanuc_msgs_srv_setgroupio_response : UInt = 1466235283U
pub let wire_type_trajectory_msgs_msg_jointtrajectory : UInt = 1468727807U
pub let wire_type_fanuc_msgs_srv_setuframedata_request : UInt = 1480773790U
pub let wire_type_fanuc_msgs_srv_getpayloadcomp_request : UInt = 1489170575U
pub let wire_type_fanuc_msgs_srv_setpayloadcomp_response : UInt = 1491160425U
pub let wire_type_fanuc_msgs_srv_setuframeutool_request : UInt = 1600041227U
pub let wire_type_rmi_msgs_srv_addcall_response : UInt = 1699882006U
pub let wire_type_rmi_msgs_msg_joint : UInt = 1711735479U
pub let wire_type_rmi_msgs_srv_addsetuframe_response : UInt = 1728292410U
pub let wire_type_fanuc_msgs_msg_numreg : UInt = 1748400066U
pub let wire_type_fanuc_msgs_srv_setpayloadid_response : UInt = 1772975811U
pub let wire_type_rmi_msgs_msg_motioninstructionoptions : UInt = 1776930149U
pub let wire_type_fanuc_msgs_msg_boolio : UInt = 1798212948U
pub let wire_type_fanuc_msgs_srv_setgroupio_request : UInt = 1819070637U
pub let wire_type_fanuc_stream_msg_robotstatuspacket : UInt = 1831910208U
pub let wire_type_rmi_msgs_srv_addmotioninstruction_request : UInt = 1904241964U
pub let wire_type_fanuc_msgs_srv_getutooldata_response : UInt = 1970869057U
pub let wire_type_fanuc_msgs_srv_readerror_response : UInt = 1992671492U
pub let wire_type_std_msgs_msg_multiarraydimension : UInt = 2007778622U
pub let wire_type_fanuc_msgs_srv_getuframedata_response : UInt = 2054636750U
pub let wire_type_trajectory_msgs_msg_multidofjointtrajectorypoint : UInt = 2062206021U
pub let wire_type_fanuc_msgs_srv_getuframedata_request : UInt = 2066363106U
pub let wire_type_fanuc_msgs_srv_setnumreg_request : UInt = 2076120976U
pub let wire_type_builtin_interfaces_msg_duration : UInt = 2076999440U
pub let wire_type_control_msgs_action_followjointtrajectory_getresult_request : UInt = 2078656193U
pub let wire_type_fanuc_msgs_msg_iotype : UInt = 2148974604U
pub let wire_type_trajectory_msgs_msg_multidofjointtrajectory : UInt = 2170580265U
pub let wire_type_fanuc_msgs_msg_robotstatus : UInt = 2192752418U
pub let wire_type_fanuc_stream_msg_robotthresholdpacket : UInt = 2193604909U
pub let wire_type_fanuc_msgs_srv_setutooldata_request : UInt = 2215336735U
pub let wire_type_fanuc_msgs_srv_gettcpspeed_request : UInt = 2216444508U
pub let wire_type_fanuc_msgs_srv_readerror_request : UInt = 2220681192U
pub let wire_type_geometry_msgs_msg_wrench : UInt = 2294980202U
pub let wire_type_rmi_msgs_srv_addcall_request : UInt = 2320868730U
pub let wire_type_fanuc_msgs_srv_setposreg_request : UInt = 2372619850U
pub let wire_type_fanuc_msgs_srv_setpayloadvalue_request : UInt = 2419850257U
pub let wire_type_fanuc_msgs_srv_switchcontrolstate_response : UInt = 2427441892U
pub let wire_type_control_msgs_srv_querytrajectorystate_request : UInt = 2478991880U
pub let wire_type_fanuc_msgs_msg_collaborativespeedscaling : UInt = 2498559081U
pub let wire_type_rmi_msgs_srv_addsetpayload_response : UInt = 2561557520U
pub let wire_type_fanuc_msgs_srv_getpayloadid_response : UInt = 2623665687U
pub let wire_type_rmi_msgs_srv_addwaitdin_response : UInt = 2662755642U
pub let wire_type_fanuc_msgs_srv_gettcpspeed_response : UInt = 2692536560U
pub let wire_type_control_msgs_action_followjointtrajectory_goal : UInt = 2709551861U
pub let wire_type_fanuc_msgs_srv_getboolio_response : UInt = 2726697022U
pub let wire_type_geometry_msgs_msg_twist : UInt = 2728878210U
pub let wire_type_rmi_msgs_srv_addsetpayload_request : UInt = 2738983420U
pub let wire_type_builtin_interfaces_msg_time : UInt = 2749373673U
pub let wire_type_fanuc_msgs_msg_iostate : UInt = 2750721497U
pub let wire_type_fanuc_msgs_srv_switchcontrolstate_request : UInt = 2790603592U
pub let wire_type_control_msgs_srv_querytrajectorystate_response : UInt = 2793640100U
pub let wire_type_rmi_msgs_srv_addsetutool_response : UInt = 2796348693U
pub let wire_type_rmi_msgs_srv_addsetuframe_request : UInt = 2802089958U
pub let wire_type_sensor_msgs_msg_jointstate : UInt = 2818941008U
pub let wire_type_fanuc_msgs_srv_getuframeutool_request : UInt = 2821907503U
pub let wire_type_rmi_msgs_msg_command : UInt = 2832082930U
pub let wire_type_geometry_msgs_msg_wrenchstamped : UInt = 2868157576U
pub let wire_type_fanuc_msgs_srv_setutooldata_response : UInt = 2891020581U
pub let wire_type_rmi_msgs_msg_cartesian : UInt = 2917943325U
pub let wire_type_fanuc_stream_msg_gpioconfigresultpacket : UInt = 2918260762U
pub let wire_type_rmi_msgs_msg_speedtype : UInt = 2926392392U
pub let wire_type_fanuc_msgs_srv_setgenoverride_response : UInt = 2969017396U
pub let wire_type_action_msgs_srv_cancelgoal_request : UInt = 2975255862U
pub let wire_type_rmi_msgs_srv_callcommand_response : UInt = 2982272796U
pub let wire_type_fanuc_msgs_srv_getposreg_response : UInt = 3013927690U
pub let wire_type_fanuc_msgs_msg_analogio : UInt = 3018025292U
pub let wire_type_fanuc_msgs_srv_getgroupio_response : UInt = 3035031639U
pub let wire_type_std_msgs_msg_multiarraylayout : UInt = 3073711352U
pub let wire_type_fanuc_stream_msg_commandpacket : UInt = 3181249567U
pub let wire_type_rmi_msgs_msg_motiontype : UInt = 3206014239U
pub let wire_type_rmi_msgs_msg_termtype : UInt = 3258959983U
pub let wire_type_fanuc_msgs_msg_frame : UInt = 3415778373U
pub let wire_type_fanuc_msgs_srv_reset_response : UInt = 3450461199U
pub let wire_type_fanuc_stream_msg_gpioconfigpacket : UInt = 3467115303U
pub let wire_type_fanuc_stream_msg_controllercapabilityresultpacket : UInt = 3473914469U
pub let wire_type_control_msgs_action_followjointtrajectory_feedbackmessage : UInt = 3490289368U
pub let wire_type_fanuc_msgs_srv_setgenoverride_request : UInt = 3513960664U
pub let wire_type_rmi_msgs_srv_addwaittime_request : UInt = 3524519714U
pub let wire_type_geometry_msgs_msg_quaternion : UInt = 3542516987U
pub let wire_type_rmi_msgs_msg_representation : UInt = 3581477712U
pub let wire_type_fanuc_msgs_srv_setboolio_response : UInt = 3584878322U
pub let wire_type_action_msgs_msg_goalinfo : UInt = 3610239674U
pub let wire_type_fanuc_msgs_srv_getnumreg_response : UInt = 3622615904U
pub let wire_type_geometry_msgs_msg_transform : UInt = 3634546013U
pub let wire_type_control_msgs_action_followjointtrajectory_getresult_response : UInt = 3637406015U
pub let wire_type_rmi_msgs_srv_callcommand_request : UInt = 3685928272U
pub let wire_type_action_msgs_msg_goalstatusarray : UInt = 3690838273U
pub let wire_type_trajectory_msgs_msg_jointtrajectorypoint : UInt = 3732943991U
pub let wire_type_fanuc_msgs_srv_getcartesianposition_request : UInt = 3840958099U
pub let wire_type_fanuc_msgs_msg_rmistatus : UInt = 3864657474U
pub let wire_type_fanuc_msgs_srv_setpayloadid_request : UInt = 3964687389U
pub let wire_type_fanuc_stream_msg_gpiocontrolconfig : UInt = 3987074524U
pub let wire_type_unique_identifier_msgs_msg_uuid : UInt = 4013926049U
pub let wire_type_fanuc_msgs_srv_getboolio_request : UInt = 4022790034U
pub let wire_type_fanuc_msgs_srv_getcartesianposition_response : UInt = 4033752129U
pub let wire_type_fanuc_msgs_srv_setanalogio_request : UInt = 4063221494U
pub let wire_type_fanuc_msgs_msg_analogiocmd : UInt = 4066166876U
pub let wire_type_fanuc_msgs_srv_getposreg_request : UInt = 4077657142U
pub let wire_type_control_msgs_action_followjointtrajectory_feedback : UInt = 4103457345U
pub let wire_type_fanuc_msgs_srv_getgroupio_request : UInt = 4130791273U
pub let wire_type_fanuc_stream_msg_forcesensorconfigpacket : UInt = 4133314337U
pub let wire_type_rmi_msgs_srv_addwaittime_response : UInt = 4226210830U
pub let wire_type_fanuc_stream_msg_v3robotstatuspacket : UInt = 4271244445U
pub let const_action_msgs_msg_goalstatus_status_aborted : Int = 6
pub let const_action_msgs_msg_goalstatus_status_accepted : Int = 1
pub let const_action_msgs_msg_goalstatus_status_canceled : Int = 5
pub let const_action_msgs_msg_goalstatus_status_canceling : Int = 3
pub let const_action_msgs_msg_goalstatus_status_executing : Int = 2
pub let const_action_msgs_msg_goalstatus_status_succeeded : Int = 4
pub let const_action_msgs_msg_goalstatus_status_unknown : Int = 0
pub let const_action_msgs_srv_cancelgoal_response_error_goal_terminated : Int = 3
pub let const_action_msgs_srv_cancelgoal_response_error_none : Int = 0
pub let const_action_msgs_srv_cancelgoal_response_error_rejected : Int = 1
pub let const_action_msgs_srv_cancelgoal_response_error_unknown_goal_id : Int = 2
pub let const_control_msgs_action_followjointtrajectory_result_goal_tolerance_violated : Int = -5
pub let const_control_msgs_action_followjointtrajectory_result_invalid_goal : Int = -1
pub let const_control_msgs_action_followjointtrajectory_result_invalid_joints : Int = -2
pub let const_control_msgs_action_followjointtrajectory_result_old_header_timestamp : Int = -3
pub let const_control_msgs_action_followjointtrajectory_result_path_tolerance_violated : Int = -4
pub let const_control_msgs_action_followjointtrajectory_result_successful : Int = 0
pub let const_control_msgs_msg_jointcomponenttolerance_rotation : Int = 5
pub let const_control_msgs_msg_jointcomponenttolerance_translation : Int = 4
pub let const_control_msgs_msg_jointcomponenttolerance_x_axis : Int = 1
pub let const_control_msgs_msg_jointcomponenttolerance_y_axis : Int = 2
pub let const_control_msgs_msg_jointcomponenttolerance_z_axis : Int = 3
pub let const_fanuc_msgs_msg_iotype_ai : String = "AI"
pub let const_fanuc_msgs_msg_iotype_ao : String = "AO"
pub let const_fanuc_msgs_msg_iotype_di : String = "DI"
pub let const_fanuc_msgs_msg_iotype_do : String = "DO"
pub let const_fanuc_msgs_msg_iotype_f : String = "F"
pub let const_fanuc_msgs_msg_iotype_gi : String = "GI"
pub let const_fanuc_msgs_msg_iotype_go : String = "GO"
pub let const_fanuc_msgs_msg_iotype_m : String = "M"
pub let const_fanuc_msgs_msg_iotype_ri : String = "RI"
pub let const_fanuc_msgs_msg_iotype_ro : String = "RO"
pub let const_fanuc_msgs_msg_iotype_si : String = "SI"
pub let const_fanuc_msgs_msg_iotype_so : String = "SO"
pub let const_fanuc_msgs_msg_iotype_ui : String = "UI"
pub let const_fanuc_msgs_msg_iotype_uo : String = "UO"
pub let const_fanuc_msgs_msg_iotype_wi : String = "WI"
pub let const_fanuc_msgs_msg_iotype_wo : String = "WO"
pub let const_fanuc_msgs_msg_iotype_wsi : String = "WSI"
pub let const_fanuc_msgs_msg_iotype_wso : String = "WSO"
pub let const_fanuc_msgs_msg_robotstatus_contact_stop_mode_dsbl : Int = 3
pub let const_fanuc_msgs_msg_robotstatus_contact_stop_mode_escp : Int = 4
pub let const_fanuc_msgs_msg_robotstatus_contact_stop_mode_none : Int = 0
pub let const_fanuc_msgs_msg_robotstatus_contact_stop_mode_safe : Int = 1
pub let const_fanuc_msgs_msg_robotstatus_contact_stop_mode_stop : Int = 2
pub let const_fanuc_msgs_srv_switchcontrolstate_request_start : Int = 1
pub let const_fanuc_msgs_srv_switchcontrolstate_request_stop : Int = 0
pub let const_rmi_msgs_msg_callparam_ar : String = "AR"
pub let const_rmi_msgs_msg_callparam_float : String = "FLOAT"
pub let const_rmi_msgs_msg_callparam_int : String = "INT"
pub let const_rmi_msgs_msg_callparam_integer : String = "INT"
pub let const_rmi_msgs_msg_callparam_p : String = "P"
pub let const_rmi_msgs_msg_callparam_pr : String = "PR"
pub let const_rmi_msgs_msg_callparam_r : String = "R"
pub let const_rmi_msgs_msg_callparam_sr : String = "SR"
pub let const_rmi_msgs_msg_callparam_str : String = "String"
pub let const_rmi_msgs_msg_callparam_string : String = "String"
pub let const_rmi_msgs_msg_command_abort : String = "ABORT"
pub let const_rmi_msgs_msg_command_init : String = "INITIALIZE"
pub let const_rmi_msgs_msg_command_initiazlie : String = "INITIALIZE"
pub let const_rmi_msgs_msg_command_pause : String = "PAUSE"
pub let const_rmi_msgs_msg_command_resume : String = "RESUME"
pub let const_rmi_msgs_msg_commandoptions_pltz_mspidn : String = "MSPIDN"
pub let const_rmi_msgs_msg_commandoptions_pltz_mspiup : String = "MSPIUP"
pub let const_rmi_msgs_msg_commandoptions_pltz_pspidn : String = "PSPIDN"
pub let const_rmi_msgs_msg_commandoptions_pltz_pspiup : String = "PSPIUP"
pub let const_rmi_msgs_msg_commandoptions_pltz_zerodn : String = "ZERODN"
pub let const_rmi_msgs_msg_commandoptions_pltz_zeroup : String = "ZEROUP"
pub let const_rmi_msgs_msg_commandoptions_rtsa_off : String = "OFF"
pub let const_rmi_msgs_msg_commandoptions_rtsa_on : String = "ON"
pub let const_rmi_msgs_msg_motioninstructionoptions_lcb_type_db : String = "DB"
pub let const_rmi_msgs_msg_motioninstructionoptions_lcb_type_ta : String = "TA"
pub let const_rmi_msgs_msg_motioninstructionoptions_lcb_type_tb : String = "TB"
pub let const_rmi_msgs_msg_motioninstructionoptions_port_type_do : Int = 1
pub let const_rmi_msgs_msg_motioninstructionoptions_port_type_dout : Int = 1
pub let const_rmi_msgs_msg_motioninstructionoptions_port_type_ro : Int = 2
pub let const_rmi_msgs_msg_motioninstructionoptions_port_type_rout : Int = 2
pub let const_rmi_msgs_msg_motiontype_c : String = "C"
pub let const_rmi_msgs_msg_motiontype_circular : String = "C"
pub let const_rmi_msgs_msg_motiontype_j : String = "J"
pub let const_rmi_msgs_msg_motiontype_joint : String = "J"
pub let const_rmi_msgs_msg_motiontype_l : String = "L"
pub let const_rmi_msgs_msg_motiontype_linear : String = "L"
pub let const_rmi_msgs_msg_motiontype_s : String = "S"
pub let const_rmi_msgs_msg_motiontype_spline : String = "S"
pub let const_rmi_msgs_msg_representation_c : String = "CARTESIAN"
pub let const_rmi_msgs_msg_representation_cart : String = "CARTESIAN"
pub let const_rmi_msgs_msg_representation_cartesian : String = "CARTESIAN"
pub let const_rmi_msgs_msg_representation_j : String = "JOINT"
pub let const_rmi_msgs_msg_representation_joint : String = "JOINT"
pub let const_rmi_msgs_msg_speedtype_inchmin : String = "InchMin"
pub let const_rmi_msgs_msg_speedtype_mmsec : String = "mmSec"
pub let const_rmi_msgs_msg_speedtype_msec : String = "mSec"
pub let const_rmi_msgs_msg_speedtype_percent : String = "Percent"
pub let const_rmi_msgs_msg_speedtype_percentage : String = "Percent"
pub let const_rmi_msgs_msg_speedtype_sec : String = "Time"
pub let const_rmi_msgs_msg_speedtype_seconds : String = "Time"
pub let const_rmi_msgs_msg_speedtype_time : String = "Time"
pub let const_rmi_msgs_msg_termtype_cd : String = "CD"
pub let const_rmi_msgs_msg_termtype_cnt : String = "CNT"
pub let const_rmi_msgs_msg_termtype_cr : String = "CR"
pub let const_rmi_msgs_msg_termtype_fine : String = "FINE"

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

pub let domain_dof : Int = 6
pub let domain_control_hz : Int = 125
pub let fanuc_rmi_connect : Int = 1
pub let fanuc_rmi_init : Int = 2
pub let fanuc_stream_start : Int = 1
pub let fanuc_stream_stop : Int = 2
pub let fanuc_motion_joint : Int = 0
pub let fanuc_motion_cartesian : Int = 1
pub let fanuc_do_on : Int = 1
pub let fanuc_safety_normal : Int = 0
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

pub struct FanucRmiModeCmd {
  rmi_op_code : Int
  stream_mode_bit : Int
  motion_group_idx : Int
  speed_override_pct : Int
  seq_sync_id : Int
}
pub fn FanucRmiModeCmd::sample() -> FanucRmiModeCmd {
  { rmi_op_code: 2, stream_mode_bit: 1, motion_group_idx: 1, speed_override_pct: 60, seq_sync_id: 100 }
}
pub fn FanucRmiModeCmd::validate(self : FanucRmiModeCmd) -> Bool {
  if self.rmi_op_code < 0 || self.rmi_op_code > 5 { return false }
  if self.stream_mode_bit < 0 || self.stream_mode_bit > 1 { return false }
  if self.motion_group_idx < 1 || self.motion_group_idx > 4 { return false }
  if self.speed_override_pct < 1 || self.speed_override_pct > 100 { return false }
  if self.seq_sync_id < 1 || self.seq_sync_id > 999999 { return false }
  true
}
pub fn FanucRmiModeCmd::encode(self : FanucRmiModeCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464994561)
  wros_push_i32_le(out, self.rmi_op_code)
  wros_push_i32_le(out, self.stream_mode_bit)
  wros_push_i32_le(out, self.motion_group_idx)
  wros_push_i32_le(out, self.speed_override_pct)
  wros_push_i32_le(out, self.seq_sync_id)
  Some(out)
}
pub fn FanucRmiModeCmd::decode(data : Array[Int]) -> FanucRmiModeCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464994561 { return None }
  let rec : FanucRmiModeCmd = { rmi_op_code: wros_read_i32_le(data, 4), stream_mode_bit: wros_read_i32_le(data, 8), motion_group_idx: wros_read_i32_le(data, 12), speed_override_pct: wros_read_i32_le(data, 16), seq_sync_id: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct FanucStreamJointCmd {
  coord_select_code : Int
  axis_index : Int
  joint_cmd_mdeg : Int
  io_type_code : Int
  last_packet_flag : Int
}
pub fn FanucStreamJointCmd::sample() -> FanucStreamJointCmd {
  { coord_select_code: 0, axis_index: 1, joint_cmd_mdeg: 25000, io_type_code: 0, last_packet_flag: 0 }
}
pub fn FanucStreamJointCmd::validate(self : FanucStreamJointCmd) -> Bool {
  if self.coord_select_code < 0 || self.coord_select_code > 1 { return false }
  if self.axis_index < 0 || self.axis_index > 5 { return false }
  if self.joint_cmd_mdeg < -360000 || self.joint_cmd_mdeg > 360000 { return false }
  if self.io_type_code < 0 || self.io_type_code > 4 { return false }
  if self.last_packet_flag < 0 || self.last_packet_flag > 1 { return false }
  true
}
pub fn FanucStreamJointCmd::encode(self : FanucStreamJointCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464994562)
  wros_push_i32_le(out, self.coord_select_code)
  wros_push_i32_le(out, self.axis_index)
  wros_push_i32_le(out, self.joint_cmd_mdeg)
  wros_push_i32_le(out, self.io_type_code)
  wros_push_i32_le(out, self.last_packet_flag)
  Some(out)
}
pub fn FanucStreamJointCmd::decode(data : Array[Int]) -> FanucStreamJointCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464994562 { return None }
  let rec : FanucStreamJointCmd = { coord_select_code: wros_read_i32_le(data, 4), axis_index: wros_read_i32_le(data, 8), joint_cmd_mdeg: wros_read_i32_le(data, 12), io_type_code: wros_read_i32_le(data, 16), last_packet_flag: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct FanucToolIoRegCmd {
  reg_kind_code : Int
  port_index : Int
  reg_int_val : Int
  do_bit_val : Int
  group_mask : Int
}
pub fn FanucToolIoRegCmd::sample() -> FanucToolIoRegCmd {
  { reg_kind_code: 1, port_index: 10, reg_int_val: 250, do_bit_val: 1, group_mask: 1 }
}
pub fn FanucToolIoRegCmd::validate(self : FanucToolIoRegCmd) -> Bool {
  if self.reg_kind_code < 0 || self.reg_kind_code > 3 { return false }
  if self.port_index < 1 || self.port_index > 512 { return false }
  if self.reg_int_val < -100000 || self.reg_int_val > 100000 { return false }
  if self.do_bit_val < 0 || self.do_bit_val > 1 { return false }
  if self.group_mask < 1 || self.group_mask > 15 { return false }
  true
}
pub fn FanucToolIoRegCmd::encode(self : FanucToolIoRegCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464994563)
  wros_push_i32_le(out, self.reg_kind_code)
  wros_push_i32_le(out, self.port_index)
  wros_push_i32_le(out, self.reg_int_val)
  wros_push_i32_le(out, self.do_bit_val)
  wros_push_i32_le(out, self.group_mask)
  Some(out)
}
pub fn FanucToolIoRegCmd::decode(data : Array[Int]) -> FanucToolIoRegCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464994563 { return None }
  let rec : FanucToolIoRegCmd = { reg_kind_code: wros_read_i32_le(data, 4), port_index: wros_read_i32_le(data, 8), reg_int_val: wros_read_i32_le(data, 12), do_bit_val: wros_read_i32_le(data, 16), group_mask: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct FanucStreamStatusTelemetry {
  stream_status_code : Int
  servo_ready_bit : Int
  meas_force_mn : Int
  meas_joint_mdeg : Int
  fault_code : Int
}
pub fn FanucStreamStatusTelemetry::sample() -> FanucStreamStatusTelemetry {
  { stream_status_code: 1, servo_ready_bit: 1, meas_force_mn: 4200, meas_joint_mdeg: 24980, fault_code: 0 }
}
pub fn FanucStreamStatusTelemetry::validate(self : FanucStreamStatusTelemetry) -> Bool {
  if self.stream_status_code < 0 || self.stream_status_code > 8 { return false }
  if self.servo_ready_bit < 0 || self.servo_ready_bit > 1 { return false }
  if self.meas_force_mn < -500000 || self.meas_force_mn > 500000 { return false }
  if self.meas_joint_mdeg < -360000 || self.meas_joint_mdeg > 360000 { return false }
  if self.fault_code < 0 || self.fault_code > 99999 { return false }
  true
}
pub fn FanucStreamStatusTelemetry::encode(self : FanucStreamStatusTelemetry) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464994564)
  wros_push_i32_le(out, self.stream_status_code)
  wros_push_i32_le(out, self.servo_ready_bit)
  wros_push_i32_le(out, self.meas_force_mn)
  wros_push_i32_le(out, self.meas_joint_mdeg)
  wros_push_i32_le(out, self.fault_code)
  Some(out)
}
pub fn FanucStreamStatusTelemetry::decode(data : Array[Int]) -> FanucStreamStatusTelemetry? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464994564 { return None }
  let rec : FanucStreamStatusTelemetry = { stream_status_code: wros_read_i32_le(data, 4), servo_ready_bit: wros_read_i32_le(data, 8), meas_force_mn: wros_read_i32_le(data, 12), meas_joint_mdeg: wros_read_i32_le(data, 16), fault_code: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct FanucRmiControllerClient {
  mut next_seq : UInt64
}
pub fn FanucRmiControllerClient::new() -> FanucRmiControllerClient { { next_seq: 1UL } }
pub fn FanucRmiControllerClient::initialize_rmi_and_start_stream(self : FanucRmiControllerClient, cmd : FanucRmiModeCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn FanucRmiControllerClient::initialize_rmi_and_start_stream_submit(self : FanucRmiControllerClient, cmd : FanucRmiModeCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.initialize_rmi_and_start_stream(cmd) {
    None => (22, [])
    Some(req) => transport("fanuc.command.submit", capability, memory_index, req)
  }
}

pub struct FanucStreamMotionClient {
  mut next_seq : UInt64
}
pub fn FanucStreamMotionClient::new() -> FanucStreamMotionClient { { next_seq: 1UL } }
pub fn FanucStreamMotionClient::send_stream_joint_command(self : FanucStreamMotionClient, cmd : FanucStreamJointCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn FanucStreamMotionClient::send_stream_joint_command_submit(self : FanucStreamMotionClient, cmd : FanucStreamJointCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.send_stream_joint_command(cmd) {
    None => (22, [])
    Some(req) => transport("fanuc.command.submit", capability, memory_index, req)
  }
}

pub struct FanucToolIoRegisterClient {
  mut next_seq : UInt64
}
pub fn FanucToolIoRegisterClient::new() -> FanucToolIoRegisterClient { { next_seq: 1UL } }
pub fn FanucToolIoRegisterClient::write_register_or_dout(self : FanucToolIoRegisterClient, cmd : FanucToolIoRegCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn FanucToolIoRegisterClient::write_register_or_dout_submit(self : FanucToolIoRegisterClient, cmd : FanucToolIoRegCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.write_register_or_dout(cmd) {
    None => (22, [])
    Some(req) => transport("fanuc.command.submit", capability, memory_index, req)
  }
}

pub struct FanucStreamStatusClient {
  mut next_seq : UInt64
}
pub fn FanucStreamStatusClient::new() -> FanucStreamStatusClient { { next_seq: 1UL } }
pub fn FanucStreamStatusClient::read_force_and_stream_status(self : FanucStreamStatusClient, cmd : FanucStreamStatusTelemetry) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn FanucStreamStatusClient::read_force_and_stream_status_submit(self : FanucStreamStatusClient, cmd : FanucStreamStatusTelemetry, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.read_force_and_stream_status(cmd) {
    None => (22, [])
    Some(req) => transport("fanuc.feedback.submit", capability, memory_index, req)
  }
}

pub let mujoco_submit_bytes : Int = 288
pub let mujoco_result_bytes : Int = 40
pub let mujoco_status_out_of_range : UInt64 = 13UL
pub let mujoco_nq : Int = 6
pub let mujoco_nv : Int = 6
pub let mujoco_nu : Int = 6
pub let mujoco_direct_steps : Int = 128
pub let native_method_list : Array[String] = [
  "fanuc_stream/msg/CommandPacket", "fanuc_stream/msg/ControllerCapabilityPacket", "fanuc_stream/msg/ControllerCapabilityResultPacket",
  "fanuc_stream/msg/ForceSensorConfigPacket", "fanuc_stream/msg/GPIOConfigPacket", "fanuc_stream/msg/GPIOConfigResultPacket",
  "fanuc_stream/msg/RobotStatusPacket", "fanuc_stream/msg/RobotThresholdPacket", "fanuc_stream/msg/StartPacket",
  "fanuc_stream/msg/StopPacket", "fanuc_stream/msg/ThresholdPacket", "fanuc_stream/msg/V3RobotStatusPacket",
  "action_msgs/srv/CancelGoal", "control_msgs/action/FollowJointTrajectory_GetResult", "control_msgs/action/FollowJointTrajectory_SendGoal",
  "control_msgs/srv/QueryTrajectoryState", "fanuc_msgs/srv/CfgForceSensor", "fanuc_msgs/srv/GetAnalogIO",
  "fanuc_msgs/srv/GetBoolIO", "fanuc_msgs/srv/GetCartesianPosition", "fanuc_msgs/srv/GetGroupIO",
  "fanuc_msgs/srv/GetNumReg", "fanuc_msgs/srv/GetPayloadComp", "fanuc_msgs/srv/GetPayloadID",
  "fanuc_msgs/srv/GetPayloadValue", "fanuc_msgs/srv/GetPosReg", "fanuc_msgs/srv/GetTCPSpeed",
  "fanuc_msgs/srv/GetUFrameData", "fanuc_msgs/srv/GetUFrameUTool", "fanuc_msgs/srv/GetUToolData",
  "fanuc_msgs/srv/ReadError", "fanuc_msgs/srv/Reset", "fanuc_msgs/srv/SetAnalogIO",
  "fanuc_msgs/srv/SetBoolIO", "fanuc_msgs/srv/SetGenOverride", "fanuc_msgs/srv/SetGroupIO",
  "fanuc_msgs/srv/SetNumReg", "fanuc_msgs/srv/SetPayloadComp", "fanuc_msgs/srv/SetPayloadID",
  "fanuc_msgs/srv/SetPayloadValue", "fanuc_msgs/srv/SetPosReg", "fanuc_msgs/srv/SetUFrameData",
  "fanuc_msgs/srv/SetUFrameUTool", "fanuc_msgs/srv/SetUToolData", "fanuc_msgs/srv/SwitchControlState",
  "industrial_msgs/srv/CmdJointTrajectory", "industrial_msgs/srv/GetRobotInfo", "industrial_msgs/srv/SetDrivePower",
  "industrial_msgs/srv/SetRemoteLoggerLevel", "industrial_msgs/srv/StartMotion", "industrial_msgs/srv/StopMotion",
  "rmi_msgs/srv/AddCall", "rmi_msgs/srv/AddMotionInstruction", "rmi_msgs/srv/AddSetPayload",
  "rmi_msgs/srv/AddSetUFrame", "rmi_msgs/srv/AddSetUTool", "rmi_msgs/srv/AddWaitDIN",
  "rmi_msgs/srv/AddWaitTime", "rmi_msgs/srv/CallCommand", "fanuc_rmi::Connect",
  "fanuc_rmi::Initialize", "fanuc_rmi::ReadJointAngles", "fanuc_rmi::SetSpeedOverride",
  "fanuc_rmi::Abort", "fanuc_rmi::Reset"
]
pub let native_group_list : Array[String] = [
  "fanuc_stream"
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