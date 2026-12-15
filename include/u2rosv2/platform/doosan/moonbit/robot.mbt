// Complete doosan RobotClient, ObservationRecord, Official Parity, and DriverEnvelope for MoonBit
pub let extension_module : String = "uwvm_ros_v2.platform_extension.doosan.v1"
pub let default_version : UInt = 65792U
pub let default_profile_id : UInt = 3011065143U
pub let profile_count : Int = 15
pub let wire_type_count : Int = 356
pub let official_record_count : Int = 356
pub let official_constant_count : Int = 27
pub let route_count : Int = 3854
pub let feedback_route_count : Int = 302
pub let command_route_count : Int = 3552
pub let rt_op_count : Int = 0
pub let native_method_count : Int = 688
pub let profile_aws_sim_1_0_0 : UInt = 2393308467U
pub let profile_aws_1_0_0 : UInt = 551018681U
pub let profile_drfl_legacy_1_30_0 : UInt = 2592698543U
pub let profile_drfl_v2_1_33_5 : UInt = 15899192U
pub let profile_drfl_v3_1_33_5 : UInt = 2037117761U
pub let profile_humble_1_1_0 : UInt = 640984170U
pub let profile_jazzy_1_1_0 : UInt = 3011065143U
pub let profile_kinetic_1_2_0 : UInt = 2363414045U
pub let profile_lyrical_1_1_0 : UInt = 601436501U
pub let profile_melodic_1_2_0 : UInt = 1896939019U
pub let profile_noetic_devel_1_2_0 : UInt = 1251597141U
pub let profile_noetic_1_2_0 : UInt = 3325809546U
pub let profile_ros1_release_1_3_0 : UInt = 3516862524U
pub let profile_ros2_early_0_1_1 : UInt = 2709452385U
pub let profile_ros2_release_1_1_0 : UInt = 4082636059U
pub let wire_type_dsr_msgs2_srv_getoutputregisterint_request : UInt = 5509679U
pub let wire_type_dsr_msgs2_srv_getoutputregisterint_response : UInt = 9938933U
pub let wire_type_dsr_msgs2_srv_robotiq2fopen_request : UInt = 27562760U
pub let wire_type_dsr_msgs2_msg_roboterror : UInt = 29038346U
pub let wire_type_dsr_msgs2_srv_setaccxrt_response : UInt = 44508773U
pub let wire_type_dsr_msgs2_srv_servooff_response : UInt = 62439252U
pub let wire_type_dsr_msgs2_srv_disconnectrtcontrol_response : UInt = 100506353U
pub let wire_type_dsr_msgs2_srv_gettooldigitalinput_request : UInt = 118719260U
pub let wire_type_action_msgs_msg_goalstatus : UInt = 120001644U
pub let wire_type_dsr_msgs2_srv_setrefcoord_response : UInt = 143346316U
pub let wire_type_dsr_msgs2_srv_getorientationerror_request : UInt = 161600190U
pub let wire_type_dsr_msgs2_srv_coordtransform_request : UInt = 189789445U
pub let wire_type_control_msgs_action_followjointtrajectory_result : UInt = 190631043U
pub let wire_type_dsr_msgs2_srv_getctrlboxdigitaloutput_response : UInt = 211929703U
pub let wire_type_dsr_msgs2_srv_getdrlstate_request : UInt = 213983049U
pub let wire_type_dsr_msgs2_srv_drlstop_response : UInt = 215368344U
pub let wire_type_dsr_msgs2_srv_moveperiodic_response : UInt = 218488934U
pub let wire_type_dsr_msgs2_srv_drlstop_request : UInt = 222483508U
pub let wire_type_dsr_msgs2_srv_movesplinetask_request : UInt = 247515891U
pub let wire_type_dsr_msgs2_srv_getcurrentposx_request : UInt = 260122717U
pub let wire_type_dsr_msgs2_srv_setcurrenttcp_request : UInt = 279273686U
pub let wire_type_dsr_msgs2_srv_getcontrolmode_response : UInt = 300399508U
pub let wire_type_dsr_msgs2_srv_movepause_response : UInt = 311582141U
pub let wire_type_dsr_msgs2_srv_setusercartcoord3_request : UInt = 318316285U
pub let wire_type_dsr_msgs2_srv_setsafetymode_request : UInt = 320086263U
pub let wire_type_geometry_msgs_msg_vector3 : UInt = 330273489U
pub let wire_type_dsr_msgs2_srv_checkorientationcondition2_response : UInt = 335519395U
pub let wire_type_dsr_msgs2_srv_calccoord_response : UInt = 339289476U
pub let wire_type_dsr_msgs2_srv_getcurrenttoolflangeposx_response : UInt = 351241518U
pub let wire_type_dsr_msgs2_srv_altermotion_request : UInt = 351520484U
pub let wire_type_dsr_msgs2_action_movelh2r_result : UInt = 385917988U
pub let wire_type_dsr_msgs2_srv_getrobotmode_response : UInt = 412663819U
pub let wire_type_dsr_msgs2_srv_setrobotsystem_response : UInt = 438910601U
pub let wire_type_dsr_msgs2_srv_moveblending_request : UInt = 463248190U
pub let wire_type_dsr_msgs2_srv_getcurrentvelj_response : UInt = 465272072U
pub let wire_type_dsr_msgs2_srv_changecollisionsensitivity_request : UInt = 467216641U
pub let wire_type_dsr_msgs2_srv_setsafetymode_response : UInt = 477250125U
pub let wire_type_dsr_msgs2_srv_writedatart_response : UInt = 480211465U
pub let wire_type_dsr_msgs2_srv_getcurrentpose_request : UInt = 515167718U
pub let wire_type_dsr_msgs2_srv_movejoint_response : UInt = 523132851U
pub let wire_type_dsr_msgs2_srv_gettoolforce_request : UInt = 537051527U
pub let wire_type_dsr_msgs2_srv_parallelaxis1_request : UInt = 542243835U
pub let wire_type_dsr_msgs2_srv_checkorientationcondition1_request : UInt = 554340324U
pub let wire_type_dsr_msgs2_srv_movepause_request : UInt = 557178919U
pub let wire_type_dsr_msgs2_srv_getrobotlinkinfo_response : UInt = 580020426U
pub let wire_type_dsr_msgs2_msg_robotstop : UInt = 635376212U
pub let wire_type_dsr_msgs2_srv_configcreatetcp_request : UInt = 651755195U
pub let wire_type_dsr_msgs2_srv_disconnectrtcontrol_request : UInt = 663635395U
pub let wire_type_dsr_msgs2_action_jogh2r_getresult_response : UInt = 665305027U
pub let wire_type_dsr_msgs2_srv_gettoolforce_response : UInt = 667956893U
pub let wire_type_dsr_msgs2_srv_servooff_request : UInt = 669702264U
pub let wire_type_dsr_msgs2_srv_robotiq2fmove_request : UInt = 670071257U
pub let wire_type_dsr_msgs2_srv_setsingularhandlingforce_request : UInt = 671468637U
pub let wire_type_control_msgs_action_followjointtrajectory_sendgoal_response : UInt = 674125851U
pub let wire_type_dsr_msgs2_srv_setstiffnessx_request : UInt = 726724893U
pub let wire_type_dsr_msgs2_srv_overwriteusercartcoord_request : UInt = 752223083U
pub let wire_type_dsr_msgs2_srv_getworkpieceweight_response : UInt = 762195165U
pub let wire_type_dsr_msgs2_srv_drlresume_request : UInt = 766883903U
pub let wire_type_dsr_msgs2_srv_alignaxis1_response : UInt = 767067955U
pub let wire_type_dsr_msgs2_srv_getcurrentrotm_request : UInt = 770503375U
pub let wire_type_dsr_msgs2_srv_checkforcecondition_response : UInt = 775031262U
pub let wire_type_dsr_msgs2_srv_movecircle_request : UInt = 775186115U
pub let wire_type_dsr_msgs2_action_movejh2r_sendgoal_request : UInt = 780869028U
pub let wire_type_dsr_msgs2_action_jogh2r_goal : UInt = 785678385U
pub let wire_type_dsr_msgs2_srv_readdatart_request : UInt = 826398772U
pub let wire_type_dsr_msgs2_msg_jogmultiaxis : UInt = 842670540U
pub let wire_type_dsr_msgs2_msg_speedjstream : UInt = 847318271U
pub let wire_type_dsr_msgs2_srv_ikin_request : UInt = 850131989U
pub let wire_type_control_msgs_msg_jointcomponenttolerance : UInt = 856739846U
pub let wire_type_dsr_msgs2_action_jogh2r_feedback : UInt = 867783429U
pub let wire_type_dsr_msgs2_srv_getrobotmode_request : UInt = 879339957U
pub let wire_type_dsr_msgs2_srv_parallelaxis1_response : UInt = 910291321U
pub let wire_type_dsr_msgs2_srv_settooldigitaloutput_request : UInt = 915698121U
pub let wire_type_dsr_msgs2_srv_releasecompliancectrl_response : UInt = 917693503U
pub let wire_type_dsr_msgs2_srv_configdeletetool_response : UInt = 918575551U
pub let wire_type_dsr_msgs2_srv_getcurrentposx_response : UInt = 919872515U
pub let wire_type_dsr_msgs2_srv_setcurrenttool_response : UInt = 949817787U
pub let wire_type_dsr_msgs2_srv_moveblending_response : UInt = 962796034U
pub let wire_type_dsr_msgs2_srv_getrtcontrolinputdatalist_response : UInt = 971303825U
pub let wire_type_dsr_msgs2_srv_getdesiredvelx_response : UInt = 975479799U
pub let wire_type_dsr_msgs2_srv_startrtcontrol_response : UInt = 980806787U
pub let wire_type_dsr_msgs2_msg_speedjrtstream : UInt = 1012913185U
pub let wire_type_dsr_msgs2_srv_setsafestopresettype_response : UInt = 1023835874U
pub let wire_type_dsr_msgs2_srv_setoutputregisterint_response : UInt = 1035554673U
pub let wire_type_dsr_msgs2_srv_calccoord_request : UInt = 1038926184U
pub let wire_type_std_msgs_msg_header : UInt = 1051438685U
pub let wire_type_dsr_msgs2_srv_drlpause_request : UInt = 1058100114U
pub let wire_type_dsr_msgs2_srv_setoutputregisterint_request : UInt = 1076268867U
pub let wire_type_dsr_msgs2_srv_setrtcontroloutput_response : UInt = 1077319172U
pub let wire_type_dsr_msgs2_srv_setrtcontroloutput_request : UInt = 1078058728U
pub let wire_type_control_msgs_action_followjointtrajectory_sendgoal_request : UInt = 1082430533U
pub let wire_type_dsr_msgs2_srv_getjointtorque_request : UInt = 1089343696U
pub let wire_type_dsr_msgs2_srv_checkpositioncondition_request : UInt = 1093127490U
pub let wire_type_dsr_msgs2_action_movejh2r_feedbackmessage : UInt = 1096060191U
pub let wire_type_action_msgs_srv_cancelgoal_response : UInt = 1127843338U
pub let wire_type_dsr_msgs2_srv_getlastalarm_response : UInt = 1143413193U
pub let wire_type_dsr_msgs2_srv_getrobotlinkinfo_request : UInt = 1185624054U
pub let wire_type_dsr_msgs2_srv_setoutputregisterfloat_response : UInt = 1188698144U
pub let wire_type_dsr_msgs2_srv_trans_request : UInt = 1233810996U
pub let wire_type_dsr_msgs2_srv_setusercartcoord3_response : UInt = 1276675363U
pub let wire_type_dsr_msgs2_srv_getcontrolmode_request : UInt = 1277538744U
pub let wire_type_std_msgs_msg_float64multiarray : UInt = 1303890382U
pub let wire_type_dsr_msgs2_srv_moveperiodic_request : UInt = 1323125002U
pub let wire_type_dsr_msgs2_srv_getrobotstate_response : UInt = 1328798297U
pub let wire_type_dsr_msgs2_srv_getdrlstate_response : UInt = 1351211703U
pub let wire_type_dsr_msgs2_srv_getrobotspeedmode_response : UInt = 1357277362U
pub let wire_type_dsr_msgs2_action_movejh2r_getresult_request : UInt = 1368711902U
pub let wire_type_dsr_msgs2_srv_fkin_request : UInt = 1381202766U
pub let wire_type_control_msgs_msg_jointtolerance : UInt = 1385888647U
pub let wire_type_dsr_msgs2_srv_setaccjrt_response : UInt = 1387896691U
pub let wire_type_dsr_msgs2_srv_overwriteusercartcoord_response : UInt = 1398079209U
pub let wire_type_dsr_msgs2_srv_serialsenddata_response : UInt = 1429570424U
pub let wire_type_dsr_msgs2_srv_jog_request : UInt = 1459351506U
pub let wire_type_dsr_msgs2_srv_stoprtcontrol_response : UInt = 1466003295U
pub let wire_type_trajectory_msgs_msg_jointtrajectory : UInt = 1468727807U
pub let wire_type_dsr_msgs2_srv_getdesiredposx_request : UInt = 1476599466U
pub let wire_type_dsr_msgs2_srv_getrobotsystem_response : UInt = 1500513461U
pub let wire_type_dsr_msgs2_srv_alignaxis2_response : UInt = 1508900184U
pub let wire_type_dsr_msgs2_msg_robotdisconnection : UInt = 1560456920U
pub let wire_type_dsr_msgs2_srv_checkpositioncondition_response : UInt = 1560745390U
pub let wire_type_dsr_msgs2_srv_getmodbusinput_request : UInt = 1574789908U
pub let wire_type_dsr_msgs2_srv_movespiral_request : UInt = 1577715262U
pub let wire_type_dsr_msgs2_srv_checkforcecondition_request : UInt = 1582408114U
pub let wire_type_dsr_msgs2_srv_setctrlboxanalogoutput_request : UInt = 1607035449U
pub let wire_type_dsr_msgs2_action_movejh2r_getresult_response : UInt = 1619131426U
pub let wire_type_dsr_msgs2_srv_coordtransform_response : UInt = 1620114395U
pub let wire_type_dsr_msgs2_srv_getcurrentvelx_request : UInt = 1625257722U
pub let wire_type_dsr_msgs2_srv_getdesiredvelj_response : UInt = 1627287001U
pub let wire_type_dsr_msgs2_srv_getrtcontroloutputdatalist_request : UInt = 1652255112U
pub let wire_type_dsr_msgs2_srv_movejointx_response : UInt = 1670400941U
pub let wire_type_dsr_msgs2_srv_setrefcoord_request : UInt = 1675641984U
pub let wire_type_dsr_msgs2_srv_setrtthreadpriority_request : UInt = 1678171864U
pub let wire_type_dsr_msgs2_srv_changecollisionsensitivity_response : UInt = 1693638015U
pub let wire_type_dsr_msgs2_srv_getctrlboxdigitalinput_request : UInt = 1716174216U
pub let wire_type_dsr_msgs2_srv_enablealtermotion_request : UInt = 1724126669U
pub let wire_type_dsr_msgs2_srv_getcurrentposj_response : UInt = 1744454485U
pub let wire_type_dsr_msgs2_srv_setmodbusoutput_response : UInt = 1781157991U
pub let wire_type_dsr_msgs2_srv_getdesiredvelx_request : UInt = 1794874761U
pub let wire_type_dsr_msgs2_srv_getorientationerror_response : UInt = 1805219970U
pub let wire_type_dsr_msgs2_srv_getdesiredposj_request : UInt = 1825536628U
pub let wire_type_dsr_msgs2_srv_setveljrt_response : UInt = 1869953773U
pub let wire_type_dsr_msgs2_srv_setrtthreadpriority_response : UInt = 1880505908U
pub let wire_type_dsr_msgs2_srv_fkin_response : UInt = 1885127954U
pub let wire_type_dsr_msgs2_srv_setmodbusoutput_request : UInt = 1885873145U
pub let wire_type_dsr_msgs2_msg_robotstate : UInt = 1893153377U
pub let wire_type_dsr_msgs2_srv_getcurrenttcp_response : UInt = 1910407622U
pub let wire_type_dsr_msgs2_srv_getcurrentposj_request : UInt = 1914226447U
pub let wire_type_dsr_msgs2_srv_configcreatetool_response : UInt = 1920849110U
pub let wire_type_dsr_msgs2_srv_robotiq2fmove_response : UInt = 1934588871U
pub let wire_type_dsr_msgs2_srv_disablealtermotion_response : UInt = 1950419308U
pub let wire_type_dsr_msgs2_srv_drlpause_response : UInt = 1957567550U
pub let wire_type_dsr_msgs2_srv_configdeletetcp_request : UInt = 1987903362U
pub let wire_type_dsr_msgs2_action_movelh2r_goal : UInt = 1987929718U
pub let wire_type_std_msgs_msg_multiarraydimension : UInt = 2007778622U
pub let wire_type_dsr_msgs2_srv_getsolutionspace_request : UInt = 2023330133U
pub let wire_type_trajectory_msgs_msg_multidofjointtrajectorypoint : UInt = 2062206021U
pub let wire_type_dsr_msgs2_srv_connectrtcontrol_request : UInt = 2069964687U
pub let wire_type_dsr_msgs2_action_movelh2r_getresult_response : UInt = 2071782032U
pub let wire_type_builtin_interfaces_msg_duration : UInt = 2076999440U
pub let wire_type_control_msgs_action_followjointtrajectory_getresult_request : UInt = 2078656193U
pub let wire_type_dsr_msgs2_msg_modbusstate : UInt = 2082769483U
pub let wire_type_dsr_msgs2_srv_getusercartcoord_request : UInt = 2097845004U
pub let wire_type_dsr_msgs2_srv_movecircle_response : UInt = 2105773553U
pub let wire_type_dsr_msgs2_srv_getcurrentsolutionspace_response : UInt = 2128729726U
pub let wire_type_dsr_msgs2_srv_releaseforce_response : UInt = 2141251662U
pub let wire_type_dsr_msgs2_srv_taskcompliancectrl_request : UInt = 2148816249U
pub let wire_type_dsr_msgs2_srv_changeoperationspeed_response : UInt = 2150448046U
pub let wire_type_dsr_msgs2_srv_setoutputregisterfloat_request : UInt = 2155604236U
pub let wire_type_dsr_msgs2_srv_setrobotspeedmode_response : UInt = 2157995214U
pub let wire_type_dsr_msgs2_srv_getcurrentrotm_response : UInt = 2163809301U
pub let wire_type_dsr_msgs2_srv_configcreatemodbus_response : UInt = 2165577538U
pub let wire_type_trajectory_msgs_msg_multidofjointtrajectory : UInt = 2170580265U
pub let wire_type_dsr_msgs2_srv_getoutputregisterfloat_response : UInt = 2178397956U
pub let wire_type_dsr_msgs2_srv_setdesiredforce_request : UInt = 2195949771U
pub let wire_type_dsr_msgs2_srv_drlstart_response : UInt = 2218025648U
pub let wire_type_dsr_msgs2_srv_getinputregisterint_response : UInt = 2223402184U
pub let wire_type_dsr_msgs2_srv_setctrlboxdigitaloutput_request : UInt = 2223935693U
pub let wire_type_dsr_msgs2_srv_connectrtcontrol_response : UInt = 2229939413U
pub let wire_type_dsr_msgs2_srv_setoutputregisterbit_response : UInt = 2248239335U
pub let wire_type_dsr_msgs2_srv_settoolshape_request : UInt = 2248641293U
pub let wire_type_dsr_msgs2_action_movelh2r_feedbackmessage : UInt = 2275110729U
pub let wire_type_dsr_msgs2_srv_checkorientationcondition2_request : UInt = 2292944765U
pub let wire_type_dsr_msgs2_srv_getrobotsystem_request : UInt = 2297903855U
pub let wire_type_dsr_msgs2_srv_robotiq2fclose_request : UInt = 2333104564U
pub let wire_type_dsr_msgs2_srv_getmodbusinput_response : UInt = 2335065080U
pub let wire_type_dsr_msgs2_msg_servojrtstream : UInt = 2347104091U
pub let wire_type_dsr_msgs2_srv_gettooldigitaloutput_response : UInt = 2362913083U
pub let wire_type_dsr_msgs2_srv_setvelxrt_request : UInt = 2364139653U
pub let wire_type_dsr_msgs2_srv_getrtcontrolinputdatalist_request : UInt = 2366894051U
pub let wire_type_dsr_msgs2_srv_setaccxrt_request : UInt = 2376607839U
pub let wire_type_dsr_msgs2_srv_getjointtorque_response : UInt = 2383225244U
pub let wire_type_dsr_msgs2_srv_setsafestopresettype_request : UInt = 2396401310U
pub let wire_type_dsr_msgs2_srv_setusercartcoord2_response : UInt = 2406246886U
pub let wire_type_dsr_msgs2_srv_setctrlboxdigitaloutput_response : UInt = 2411348019U
pub let wire_type_dsr_msgs2_srv_movestop_request : UInt = 2415341975U
pub let wire_type_dsr_msgs2_action_jogh2r_sendgoal_request : UInt = 2416837169U
pub let wire_type_dsr_msgs2_srv_setrtcontrolinput_response : UInt = 2430416473U
pub let wire_type_dsr_msgs2_srv_disablealtermotion_request : UInt = 2451564768U
pub let wire_type_dsr_msgs2_srv_setcurrenttcp_response : UInt = 2459984938U
pub let wire_type_dsr_msgs2_action_movejh2r_sendgoal_response : UInt = 2463668744U
pub let wire_type_dsr_msgs2_srv_getctrlboxdigitalinput_response : UInt = 2468283172U
pub let wire_type_dsr_msgs2_srv_getrtcontroloutputdatalist_response : UInt = 2478688036U
pub let wire_type_dsr_msgs2_srv_setveljrt_request : UInt = 2502798103U
pub let wire_type_dsr_msgs2_srv_taskcompliancectrl_response : UInt = 2520530151U
pub let wire_type_dsr_msgs2_srv_movesplinejoint_response : UInt = 2533040082U
pub let wire_type_dsr_msgs2_srv_robotiq2fclose_response : UInt = 2539612952U
pub let wire_type_dsr_msgs2_srv_setstiffnessx_response : UInt = 2544147907U
pub let wire_type_dsr_msgs2_srv_checkmotion_request : UInt = 2558742100U
pub let wire_type_dsr_msgs2_srv_writedatart_request : UInt = 2558774795U
pub let wire_type_dsr_msgs2_srv_configdeletetcp_response : UInt = 2576752110U
pub let wire_type_dsr_msgs2_srv_gettooldigitalinput_response : UInt = 2578582448U
pub let wire_type_dsr_msgs2_srv_parallelaxis2_response : UInt = 2581563866U
pub let wire_type_dsr_msgs2_srv_configdeletemodbus_request : UInt = 2603942805U
pub let wire_type_dsr_msgs2_srv_setctrlboxanaloginputtype_response : UInt = 2616654644U
pub let wire_type_dsr_msgs2_srv_movewait_response : UInt = 2635206642U
pub let wire_type_dsr_msgs2_srv_checkmotion_response : UInt = 2657116984U
pub let wire_type_dsr_msgs2_srv_settoolshape_response : UInt = 2662400115U
pub let wire_type_dsr_msgs2_srv_moveresume_response : UInt = 2666337144U
pub let wire_type_dsr_msgs2_srv_getcurrentvelx_response : UInt = 2689003670U
pub let wire_type_dsr_msgs2_srv_resetworkpieceweight_response : UInt = 2698224550U
pub let wire_type_dsr_msgs2_srv_getworkpieceweight_request : UInt = 2706059719U
pub let wire_type_dsr_msgs2_srv_stoprtcontrol_request : UInt = 2706878817U
pub let wire_type_control_msgs_action_followjointtrajectory_goal : UInt = 2709551861U
pub let wire_type_dsr_msgs2_srv_robotiq2fopen_response : UInt = 2710182820U
pub let wire_type_dsr_msgs2_srv_setrobotspeedmode_request : UInt = 2727383778U
pub let wire_type_geometry_msgs_msg_twist : UInt = 2728878210U
pub let wire_type_dsr_msgs2_srv_isdonebolttightening_request : UInt = 2733566248U
pub let wire_type_dsr_msgs2_srv_drlresume_response : UInt = 2743184837U
pub let wire_type_dsr_msgs2_action_movelh2r_sendgoal_response : UInt = 2744547766U
pub let wire_type_builtin_interfaces_msg_time : UInt = 2749373673U
pub let wire_type_dsr_msgs2_srv_setsingularityhandling_response : UInt = 2749380932U
pub let wire_type_dsr_msgs2_srv_setrobotcontrol_response : UInt = 2761640069U
pub let wire_type_dsr_msgs2_srv_getcurrenttool_request : UInt = 2762003849U
pub let wire_type_dsr_msgs2_msg_servojstream : UInt = 2773924997U
pub let wire_type_dsr_msgs2_srv_setsingularityhandling_request : UInt = 2774930472U
pub let wire_type_dsr_msgs2_srv_drlstart_request : UInt = 2803511324U
pub let wire_type_dsr_msgs2_action_movejh2r_result : UInt = 2814533194U
pub let wire_type_sensor_msgs_msg_jointstate : UInt = 2818941008U
pub let wire_type_dsr_msgs2_srv_settooldigitaloutput_response : UInt = 2822027831U
pub let wire_type_dsr_msgs2_srv_getcurrentvelj_request : UInt = 2822147748U
pub let wire_type_dsr_msgs2_action_jogh2r_feedbackmessage : UInt = 2829656516U
pub let wire_type_dsr_msgs2_srv_enablealtermotion_response : UInt = 2851774259U
pub let wire_type_dsr_msgs2_srv_resetworkpieceweight_request : UInt = 2899646538U
pub let wire_type_dsr_msgs2_srv_getinputregisterfloat_response : UInt = 2908382041U
pub let wire_type_dsr_msgs2_srv_getinputregisterfloat_request : UInt = 2912310619U
pub let wire_type_dsr_msgs2_srv_configdeletetool_request : UInt = 2940494913U
pub let wire_type_dsr_msgs2_action_movelh2r_sendgoal_request : UInt = 2943980698U
pub let wire_type_dsr_msgs2_srv_getctrlboxanaloginput_response : UInt = 2948096968U
pub let wire_type_dsr_msgs2_action_movelh2r_feedback : UInt = 2968814594U
pub let wire_type_dsr_msgs2_srv_jog_response : UInt = 2973644414U
pub let wire_type_action_msgs_srv_cancelgoal_request : UInt = 2975255862U
pub let wire_type_dsr_msgs2_msg_altermotionstream : UInt = 2989013190U
pub let wire_type_dsr_msgs2_srv_getdesiredposj_response : UInt = 2991158488U
pub let wire_type_dsr_msgs2_srv_setrobotcontrol_request : UInt = 2991680255U
pub let wire_type_dsr_msgs2_srv_movejointx_request : UInt = 3007401431U
pub let wire_type_dsr_msgs2_srv_jogmulti_response : UInt = 3020700377U
pub let wire_type_dsr_msgs2_msg_logalarm : UInt = 3040375387U
pub let wire_type_dsr_msgs2_srv_movehome_request : UInt = 3040418616U
pub let wire_type_dsr_msgs2_srv_ikin_response : UInt = 3044346859U
pub let wire_type_dsr_msgs2_srv_setaccjrt_request : UInt = 3044790285U
pub let wire_type_dsr_msgs2_srv_getsolutionspace_response : UInt = 3065333547U
pub let wire_type_std_msgs_msg_multiarraylayout : UInt = 3073711352U
pub let wire_type_dsr_msgs2_srv_readdatart_response : UInt = 3075051160U
pub let wire_type_dsr_msgs2_srv_movewait_request : UInt = 3099222702U
pub let wire_type_dsr_msgs2_srv_getctrlboxanaloginput_request : UInt = 3115247972U
pub let wire_type_dsr_msgs2_srv_getdesiredposx_response : UInt = 3125285254U
pub let wire_type_dsr_msgs2_msg_speedlstream : UInt = 3128456353U
pub let wire_type_dsr_msgs2_srv_movestop_response : UInt = 3132356205U
pub let wire_type_dsr_msgs2_srv_getrtcontroloutputversionlist_request : UInt = 3132619012U
pub let wire_type_dsr_msgs2_srv_movesplinetask_response : UInt = 3158403361U
pub let wire_type_dsr_msgs2_srv_configcreatetool_request : UInt = 3179369018U
pub let wire_type_dsr_msgs2_srv_configcreatetcp_response : UInt = 3208963385U
pub let wire_type_dsr_msgs2_srv_setrtcontrolinput_request : UInt = 3252164187U
pub let wire_type_dsr_msgs2_srv_isdonebolttightening_response : UInt = 3259467844U
pub let wire_type_dsr_msgs2_srv_getrtcontrolinputversionlist_request : UInt = 3274354613U
pub let wire_type_dsr_msgs2_srv_configdeletemodbus_response : UInt = 3307985515U
pub let wire_type_dsr_msgs2_srv_setctrlboxanalogoutputtype_request : UInt = 3330900577U
pub let wire_type_dsr_msgs2_action_jogh2r_result : UInt = 3354397015U
pub let wire_type_dsr_msgs2_srv_getinputregisterint_request : UInt = 3369229412U
pub let wire_type_dsr_msgs2_srv_setusercartcoord2_request : UInt = 3380119946U
pub let wire_type_dsr_msgs2_msg_torquertstream : UInt = 3381833172U
pub let wire_type_dsr_msgs2_srv_getinputregisterbit_request : UInt = 3391513090U
pub let wire_type_dsr_msgs2_srv_getcurrenttoolflangeposx_request : UInt = 3397472194U
pub let wire_type_dsr_msgs2_srv_jogmulti_request : UInt = 3397504987U
pub let wire_type_dsr_msgs2_srv_moveline_request : UInt = 3405989493U
pub let wire_type_dsr_msgs2_action_jogh2r_sendgoal_response : UInt = 3407877103U
pub let wire_type_dsr_msgs2_srv_movespiral_response : UInt = 3416427266U
pub let wire_type_dsr_msgs2_srv_releaseforce_request : UInt = 3436065122U
pub let wire_type_dsr_msgs2_srv_getexternaltorque_request : UInt = 3440394515U
pub let wire_type_dsr_msgs2_srv_getinputregisterbit_response : UInt = 3443273070U
pub let wire_type_dsr_msgs2_srv_moveline_response : UInt = 3458681035U
pub let wire_type_dsr_msgs2_srv_getlastalarm_request : UInt = 3468867787U
pub let wire_type_dsr_msgs2_srv_serialsenddata_request : UInt = 3474904468U
pub let wire_type_dsr_msgs2_srv_getcurrentsolutionspace_request : UInt = 3482177490U
pub let wire_type_dsr_msgs2_srv_setsingularhandlingforce_response : UInt = 3483521027U
pub let wire_type_control_msgs_action_followjointtrajectory_feedbackmessage : UInt = 3490289368U
pub let wire_type_dsr_msgs2_srv_getcurrentpose_response : UInt = 3516598330U
pub let wire_type_dsr_msgs2_msg_speedlrtstream : UInt = 3524011391U
pub let wire_type_dsr_msgs2_srv_getrtcontrolinputversionlist_response : UInt = 3530895883U
pub let wire_type_geometry_msgs_msg_quaternion : UInt = 3542516987U
pub let wire_type_dsr_msgs2_srv_setrobotsystem_request : UInt = 3544489867U
pub let wire_type_dsr_msgs2_srv_setctrlboxanaloginputtype_request : UInt = 3545058776U
pub let wire_type_dsr_msgs2_srv_changeoperationspeed_request : UInt = 3545812802U
pub let wire_type_dsr_msgs2_srv_setdesiredforce_response : UInt = 3553528265U
pub let wire_type_dsr_msgs2_srv_setctrlboxanalogoutput_response : UInt = 3557559463U
pub let wire_type_dsr_msgs2_srv_getrobotspeedmode_request : UInt = 3563369838U
pub let wire_type_dsr_msgs2_msg_robotstatert : UInt = 3563657735U
pub let wire_type_action_msgs_msg_goalinfo : UInt = 3610239674U
pub let wire_type_dsr_msgs2_srv_setcurrenttool_request : UInt = 3621982053U
pub let wire_type_geometry_msgs_msg_transform : UInt = 3634546013U
pub let wire_type_control_msgs_action_followjointtrajectory_getresult_response : UInt = 3637406015U
pub let wire_type_dsr_msgs2_srv_alignaxis2_request : UInt = 3638960116U
pub let wire_type_dsr_msgs2_action_movejh2r_feedback : UInt = 3644891656U
pub let wire_type_dsr_msgs2_srv_parallelaxis2_request : UInt = 3655497990U
pub let wire_type_dsr_msgs2_srv_getexternaltorque_response : UInt = 3667901377U
pub let wire_type_dsr_msgs2_srv_getrtcontroloutputversionlist_response : UInt = 3673943528U
pub let wire_type_dsr_msgs2_srv_setusercartcoord1_request : UInt = 3679305791U
pub let wire_type_dsr_msgs2_srv_getusercartcoord_response : UInt = 3681531424U
pub let wire_type_action_msgs_msg_goalstatusarray : UInt = 3690838273U
pub let wire_type_dsr_msgs2_srv_getoutputregisterbit_request : UInt = 3692599325U
pub let wire_type_dsr_msgs2_srv_setoutputregisterbit_request : UInt = 3693476217U
pub let wire_type_dsr_msgs2_srv_altermotion_response : UInt = 3709932616U
pub let wire_type_trajectory_msgs_msg_jointtrajectorypoint : UInt = 3732943991U
pub let wire_type_dsr_msgs2_srv_getcontrolspace_request : UInt = 3746825651U
pub let wire_type_dsr_msgs2_srv_getoutputregisterbit_response : UInt = 3790635715U
pub let wire_type_dsr_msgs2_srv_getctrlboxdigitaloutput_request : UInt = 3810984441U
pub let wire_type_dsr_msgs2_srv_setctrlboxanalogoutputtype_response : UInt = 3838669407U
pub let wire_type_dsr_msgs2_srv_checkorientationcondition1_response : UInt = 3841949512U
pub let wire_type_dsr_msgs2_srv_getoutputregisterfloat_request : UInt = 3851737576U
pub let wire_type_dsr_msgs2_srv_setvelxrt_response : UInt = 3857403483U
pub let wire_type_dsr_msgs2_srv_startrtcontrol_request : UInt = 3921120733U
pub let wire_type_dsr_msgs2_srv_setusercartcoord1_response : UInt = 3923133893U
pub let wire_type_dsr_msgs2_srv_movejoint_request : UInt = 3929776973U
pub let wire_type_dsr_msgs2_action_jogh2r_getresult_request : UInt = 3929966365U
pub let wire_type_dsr_msgs2_srv_getdesiredvelj_request : UInt = 3937579227U
pub let wire_type_dsr_msgs2_srv_configcreatemodbus_request : UInt = 3989664382U
pub let wire_type_dsr_msgs2_action_movelh2r_getresult_request : UInt = 4000680316U
pub let wire_type_unique_identifier_msgs_msg_uuid : UInt = 4013926049U
pub let wire_type_dsr_msgs2_srv_setrobotmode_response : UInt = 4032603047U
pub let wire_type_dsr_msgs2_msg_servolrtstream : UInt = 4034776101U
pub let wire_type_dsr_msgs2_srv_setrobotmode_request : UInt = 4038121273U
pub let wire_type_dsr_msgs2_srv_trans_response : UInt = 4053420184U
pub let wire_type_dsr_msgs2_srv_getcurrenttcp_request : UInt = 4079316202U
pub let wire_type_dsr_msgs2_srv_moveresume_request : UInt = 4085450132U
pub let wire_type_dsr_msgs2_srv_getrobotstate_request : UInt = 4091372123U
pub let wire_type_control_msgs_action_followjointtrajectory_feedback : UInt = 4103457345U
pub let wire_type_dsr_msgs2_action_movejh2r_goal : UInt = 4176490700U
pub let wire_type_dsr_msgs2_srv_getcurrenttool_response : UInt = 4181445623U
pub let wire_type_dsr_msgs2_srv_gettooldigitaloutput_request : UInt = 4185006565U
pub let wire_type_std_msgs_msg_uint8multiarray : UInt = 4190970934U
pub let wire_type_dsr_msgs2_srv_releasecompliancectrl_request : UInt = 4192747457U
pub let wire_type_dsr_msgs2_srv_getcontrolspace_response : UInt = 4216184545U
pub let wire_type_dsr_msgs2_srv_movehome_response : UInt = 4218867732U
pub let wire_type_dsr_msgs2_srv_alignaxis1_request : UInt = 4234120653U
pub let wire_type_dsr_msgs2_msg_servolstream : UInt = 4251587547U
pub let wire_type_dsr_msgs2_srv_movesplinejoint_request : UInt = 4254077454U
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
pub let const_dsr_msgs2_srv_servooff_request_stop_type_emergency : Int = 3
pub let const_dsr_msgs2_srv_servooff_request_stop_type_hold : Int = 3
pub let const_dsr_msgs2_srv_servooff_request_stop_type_quick : Int = 1
pub let const_dsr_msgs2_srv_servooff_request_stop_type_quick_sto : Int = 0
pub let const_dsr_msgs2_srv_servooff_request_stop_type_slow : Int = 2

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
pub let domain_control_hz : Int = 1000
pub let dr_state_initializing : Int = 0
pub let dr_state_standby : Int = 1
pub let dr_state_moving : Int = 2
pub let dr_state_safe_stop : Int = 3
pub let dr_ctrl_access_granted : Int = 1
pub let dr_move_mode_joint : Int = 0
pub let dr_compliance_on : Int = 1
pub let dr_tool_output_on : Int = 1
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

pub struct DoosanAccessModeCmd {
  access_ctrl_code : Int
  robot_mode_code : Int
  safety_mode_code : Int
  servo_power_bit : Int
  speed_mode_pct : Int
}
pub fn DoosanAccessModeCmd::sample() -> DoosanAccessModeCmd {
  { access_ctrl_code: 1, robot_mode_code: 1, safety_mode_code: 0, servo_power_bit: 1, speed_mode_pct: 50 }
}
pub fn DoosanAccessModeCmd::validate(self : DoosanAccessModeCmd) -> Bool {
  if self.access_ctrl_code < 0 || self.access_ctrl_code > 3 { return false }
  if self.robot_mode_code < 0 || self.robot_mode_code > 2 { return false }
  if self.safety_mode_code < 0 || self.safety_mode_code > 4 { return false }
  if self.servo_power_bit < 0 || self.servo_power_bit > 1 { return false }
  if self.speed_mode_pct < 1 || self.speed_mode_pct > 100 { return false }
  true
}
pub fn DoosanAccessModeCmd::encode(self : DoosanAccessModeCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464994049)
  wros_push_i32_le(out, self.access_ctrl_code)
  wros_push_i32_le(out, self.robot_mode_code)
  wros_push_i32_le(out, self.safety_mode_code)
  wros_push_i32_le(out, self.servo_power_bit)
  wros_push_i32_le(out, self.speed_mode_pct)
  Some(out)
}
pub fn DoosanAccessModeCmd::decode(data : Array[Int]) -> DoosanAccessModeCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464994049 { return None }
  let rec : DoosanAccessModeCmd = { access_ctrl_code: wros_read_i32_le(data, 4), robot_mode_code: wros_read_i32_le(data, 8), safety_mode_code: wros_read_i32_le(data, 12), servo_power_bit: wros_read_i32_le(data, 16), speed_mode_pct: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct DoosanMoveJRtCmd {
  traj_coord_mode : Int
  axis_index : Int
  pos_j_mdeg : Int
  vel_j_mdeg_s : Int
  acc_j_mdeg_s2 : Int
}
pub fn DoosanMoveJRtCmd::sample() -> DoosanMoveJRtCmd {
  { traj_coord_mode: 0, axis_index: 2, pos_j_mdeg: 45000, vel_j_mdeg_s: 30000, acc_j_mdeg_s2: 60000 }
}
pub fn DoosanMoveJRtCmd::validate(self : DoosanMoveJRtCmd) -> Bool {
  if self.traj_coord_mode < 0 || self.traj_coord_mode > 3 { return false }
  if self.axis_index < 0 || self.axis_index > 5 { return false }
  if self.pos_j_mdeg < -360000 || self.pos_j_mdeg > 360000 { return false }
  if self.vel_j_mdeg_s < 100 || self.vel_j_mdeg_s > 180000 { return false }
  if self.acc_j_mdeg_s2 < 100 || self.acc_j_mdeg_s2 > 360000 { return false }
  true
}
pub fn DoosanMoveJRtCmd::encode(self : DoosanMoveJRtCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464994050)
  wros_push_i32_le(out, self.traj_coord_mode)
  wros_push_i32_le(out, self.axis_index)
  wros_push_i32_le(out, self.pos_j_mdeg)
  wros_push_i32_le(out, self.vel_j_mdeg_s)
  wros_push_i32_le(out, self.acc_j_mdeg_s2)
  Some(out)
}
pub fn DoosanMoveJRtCmd::decode(data : Array[Int]) -> DoosanMoveJRtCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464994050 { return None }
  let rec : DoosanMoveJRtCmd = { traj_coord_mode: wros_read_i32_le(data, 4), axis_index: wros_read_i32_le(data, 8), pos_j_mdeg: wros_read_i32_le(data, 12), vel_j_mdeg_s: wros_read_i32_le(data, 16), acc_j_mdeg_s2: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct DoosanForceControlCmd {
  compliance_enable : Int
  force_axis_mask : Int
  target_force_mn : Int
  stiffness_n_m : Int
  tool_do_idx : Int
}
pub fn DoosanForceControlCmd::sample() -> DoosanForceControlCmd {
  { compliance_enable: 1, force_axis_mask: 4, target_force_mn: 10000, stiffness_n_m: 3000, tool_do_idx: 1 }
}
pub fn DoosanForceControlCmd::validate(self : DoosanForceControlCmd) -> Bool {
  if self.compliance_enable < 0 || self.compliance_enable > 1 { return false }
  if self.force_axis_mask < 0 || self.force_axis_mask > 63 { return false }
  if self.target_force_mn < -80000 || self.target_force_mn > 80000 { return false }
  if self.stiffness_n_m < 100 || self.stiffness_n_m > 20000 { return false }
  if self.tool_do_idx < 1 || self.tool_do_idx > 6 { return false }
  true
}
pub fn DoosanForceControlCmd::encode(self : DoosanForceControlCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464994051)
  wros_push_i32_le(out, self.compliance_enable)
  wros_push_i32_le(out, self.force_axis_mask)
  wros_push_i32_le(out, self.target_force_mn)
  wros_push_i32_le(out, self.stiffness_n_m)
  wros_push_i32_le(out, self.tool_do_idx)
  Some(out)
}
pub fn DoosanForceControlCmd::decode(data : Array[Int]) -> DoosanForceControlCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464994051 { return None }
  let rec : DoosanForceControlCmd = { compliance_enable: wros_read_i32_le(data, 4), force_axis_mask: wros_read_i32_le(data, 8), target_force_mn: wros_read_i32_le(data, 12), stiffness_n_m: wros_read_i32_le(data, 16), tool_do_idx: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct DoosanMonitoringTelemetry {
  robot_state_code : Int
  alarm_level_code : Int
  joint_pos_mdeg : Int
  joint_torque_mnm : Int
  safety_stop_bit : Int
}
pub fn DoosanMonitoringTelemetry::sample() -> DoosanMonitoringTelemetry {
  { robot_state_code: 1, alarm_level_code: 0, joint_pos_mdeg: 44990, joint_torque_mnm: 18500, safety_stop_bit: 0 }
}
pub fn DoosanMonitoringTelemetry::validate(self : DoosanMonitoringTelemetry) -> Bool {
  if self.robot_state_code < 0 || self.robot_state_code > 10 { return false }
  if self.alarm_level_code < 0 || self.alarm_level_code > 3 { return false }
  if self.joint_pos_mdeg < -360000 || self.joint_pos_mdeg > 360000 { return false }
  if self.joint_torque_mnm < -250000 || self.joint_torque_mnm > 250000 { return false }
  if self.safety_stop_bit < 0 || self.safety_stop_bit > 1 { return false }
  true
}
pub fn DoosanMonitoringTelemetry::encode(self : DoosanMonitoringTelemetry) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464994052)
  wros_push_i32_le(out, self.robot_state_code)
  wros_push_i32_le(out, self.alarm_level_code)
  wros_push_i32_le(out, self.joint_pos_mdeg)
  wros_push_i32_le(out, self.joint_torque_mnm)
  wros_push_i32_le(out, self.safety_stop_bit)
  Some(out)
}
pub fn DoosanMonitoringTelemetry::decode(data : Array[Int]) -> DoosanMonitoringTelemetry? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464994052 { return None }
  let rec : DoosanMonitoringTelemetry = { robot_state_code: wros_read_i32_le(data, 4), alarm_level_code: wros_read_i32_le(data, 8), joint_pos_mdeg: wros_read_i32_le(data, 12), joint_torque_mnm: wros_read_i32_le(data, 16), safety_stop_bit: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct DoosanAccessControlClient {
  mut next_seq : UInt64
}
pub fn DoosanAccessControlClient::new() -> DoosanAccessControlClient { { next_seq: 1UL } }
pub fn DoosanAccessControlClient::request_access_and_mode(self : DoosanAccessControlClient, cmd : DoosanAccessModeCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn DoosanAccessControlClient::request_access_and_mode_submit(self : DoosanAccessControlClient, cmd : DoosanAccessModeCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.request_access_and_mode(cmd) {
    None => (22, [])
    Some(req) => transport("doosan.command.submit", capability, memory_index, req)
  }
}

pub struct DoosanRtMotionClient {
  mut next_seq : UInt64
}
pub fn DoosanRtMotionClient::new() -> DoosanRtMotionClient { { next_seq: 1UL } }
pub fn DoosanRtMotionClient::send_rt_servo_joint(self : DoosanRtMotionClient, cmd : DoosanMoveJRtCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn DoosanRtMotionClient::send_rt_servo_joint_submit(self : DoosanRtMotionClient, cmd : DoosanMoveJRtCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.send_rt_servo_joint(cmd) {
    None => (22, [])
    Some(req) => transport("doosan.command.submit", capability, memory_index, req)
  }
}

pub struct DoosanForceComplianceClient {
  mut next_seq : UInt64
}
pub fn DoosanForceComplianceClient::new() -> DoosanForceComplianceClient { { next_seq: 1UL } }
pub fn DoosanForceComplianceClient::configure_task_compliance(self : DoosanForceComplianceClient, cmd : DoosanForceControlCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn DoosanForceComplianceClient::configure_task_compliance_submit(self : DoosanForceComplianceClient, cmd : DoosanForceControlCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.configure_task_compliance(cmd) {
    None => (22, [])
    Some(req) => transport("doosan.command.submit", capability, memory_index, req)
  }
}

pub struct DoosanMonitoringTelemetryClient {
  mut next_seq : UInt64
}
pub fn DoosanMonitoringTelemetryClient::new() -> DoosanMonitoringTelemetryClient { { next_seq: 1UL } }
pub fn DoosanMonitoringTelemetryClient::poll_monitoring_and_alarm(self : DoosanMonitoringTelemetryClient, cmd : DoosanMonitoringTelemetry) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn DoosanMonitoringTelemetryClient::poll_monitoring_and_alarm_submit(self : DoosanMonitoringTelemetryClient, cmd : DoosanMonitoringTelemetry, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.poll_monitoring_and_alarm(cmd) {
    None => (22, [])
    Some(req) => transport("doosan.feedback.submit", capability, memory_index, req)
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
  "c/CheckNewFlange", "c/PrintFParam", "c/PrintUCParam",
  "c/_CloseConnection", "c/_ConfigCreateModbus", "c/_ConfigCreateTCP",
  "c/_ConfigCreateTool", "c/_ConfigDeleteModbus", "c/_ConfigDeleteTCP",
  "c/_ConfigDeleteTool", "c/_CreateRobotControl", "c/_DestroyRobotControl",
  "c/_GetCtrlBoxAnalogInput", "c/_GetCtrlBoxDigitalInput", "c/_GetCurrentPose",
  "c/_GetCurrentSolutionSpace", "c/_GetCurrentTCP", "c/_GetCurrentTool",
  "c/_GetLastAlarm", "c/_GetLibraryVersion", "c/_GetModbusValue",
  "c/_GetProgramState", "c/_GetRobotMode", "c/_GetRobotSpeedMode",
  "c/_GetRobotState", "c/_GetRobotSystem", "c/_GetSystemVersion",
  "c/_GetToolDigitalInput", "c/_Home", "c/_Jog",
  "c/_ManageAccessControl", "c/_MoveB", "c/_MoveBAsync",
  "c/_MoveC", "c/_MoveCAsync", "c/_MoveJ",
  "c/_MoveJAsync", "c/_MoveJAsync_ex", "c/_MoveJX",
  "c/_MoveJXAsync", "c/_MoveJXAsync_ex", "c/_MoveJX_ex",
  "c/_MoveJ_ex", "c/_MoveL", "c/_MoveLAsync",
  "c/_MovePause", "c/_MovePeriodic", "c/_MovePeriodicAsync",
  "c/_MoveResume", "c/_MoveSJ", "c/_MoveSJAsync",
  "c/_MoveSJAsync_ex", "c/_MoveSJ_ex", "c/_MoveSX",
  "c/_MoveSXAsync", "c/_MoveSpiral", "c/_MoveSpiralAsync",
  "c/_MoveStop", "c/_MoveWait", "c/_MultiJog",
  "c/_OpenConnection", "c/_PlayDrlPause", "c/_PlayDrlResume",
  "c/_PlayDrlStart"
]
pub let native_group_list : Array[String] = [
  "drfl"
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