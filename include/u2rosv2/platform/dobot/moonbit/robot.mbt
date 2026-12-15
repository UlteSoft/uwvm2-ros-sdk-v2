// Complete dobot RobotClient, ObservationRecord, Official Parity, and DriverEnvelope for MoonBit
pub let extension_module : String = "uwvm_ros_v2.platform_extension.dobot.v1"
pub let default_version : UInt = 263685U
pub let default_profile_id : UInt = 1184024337U
pub let profile_count : Int = 14
pub let wire_type_count : Int = 294
pub let official_record_count : Int = 294
pub let official_constant_count : Int = 40
pub let route_count : Int = 1206
pub let feedback_route_count : Int = 72
pub let command_route_count : Int = 1134
pub let rt_op_count : Int = 0
pub let native_method_count : Int = 16
pub let profile_atom_sdk_0_0_0 : UInt = 1904563625U
pub let profile_atom_0_0_0 : UInt = 2995682040U
pub let profile_m1pro_1_0_0 : UInt = 2937013493U
pub let profile_magician_0_0_0 : UInt = 3043431004U
pub let profile_mg400_1_0_0 : UInt = 1144540664U
pub let profile_ros1_v3_1_0_0 : UInt = 1268151081U
pub let profile_ros1_v4_1_0_0 : UInt = 2738483588U
pub let profile_ros2_v3_0_0_0 : UInt = 570730689U
pub let profile_ros2_v4_sdk_4_6_5 : UInt = 200654840U
pub let profile_ros2_v4_4_6_5 : UInt = 1184024337U
pub let profile_tcp4_1_0_0 : UInt = 29948543U
pub let profile_tcp6_v3_1_0_0 : UInt = 928681657U
pub let profile_tcp6_v4_4_6_5 : UInt = 203463102U
pub let profile_vision_0_0_0 : UInt = 1097253777U
pub let wire_type_dobot_msgs_v4_srv_do_request : UInt = 9043073U
pub let wire_type_sensor_msgs_msg_multidofjointstate : UInt = 28441470U
pub let wire_type_dobot_msgs_v4_srv_runscript_request : UInt = 32177694U
pub let wire_type_dobot_msgs_v4_srv_getinregs_request : UInt = 48299780U
pub let wire_type_dobot_msgs_v4_srv_fcsetforce_response : UInt = 55283760U
pub let wire_type_dobot_msgs_v4_srv_setcoils_response : UInt = 61836880U
pub let wire_type_dobot_msgs_v4_srv_circle_request : UInt = 63733464U
pub let wire_type_dobot_msgs_v4_srv_di_request : UInt = 69891711U
pub let wire_type_dobot_msgs_v4_srv_setoutputint_request : UInt = 78753926U
pub let wire_type_dobot_msgs_v4_srv_reljointmovj_request : UInt = 80366653U
pub let wire_type_dobot_msgs_v4_srv_servoj_request : UInt = 81295057U
pub let wire_type_action_msgs_msg_goalstatus : UInt = 120001644U
pub let wire_type_dobot_msgs_v4_srv_getcoils_request : UInt = 144369512U
pub let wire_type_dobot_msgs_v4_srv_ai_request : UInt = 172943906U
pub let wire_type_control_msgs_action_followjointtrajectory_result : UInt = 190631043U
pub let wire_type_dobot_msgs_v4_srv_arc_request : UInt = 192690684U
pub let wire_type_dobot_msgs_v4_srv_stop_request : UInt = 195063432U
pub let wire_type_dobot_msgs_v4_srv_checkoddmovj_response : UInt = 217152823U
pub let wire_type_dobot_msgs_v4_srv_getoutputint_response : UInt = 272336390U
pub let wire_type_dobot_msgs_v4_srv_continue_response : UInt = 291894339U
pub let wire_type_dobot_msgs_v4_srv_emergencystop_request : UInt = 306691645U
pub let wire_type_dobot_msgs_v4_srv_movj_response : UInt = 307830680U
pub let wire_type_geometry_msgs_msg_vector3 : UInt = 330273489U
pub let wire_type_dobot_msgs_v4_srv_accl_response : UInt = 335992133U
pub let wire_type_dobot_msgs_v4_srv_startpath_response : UInt = 355208381U
pub let wire_type_dobot_msgs_v4_srv_relmovluser_response : UInt = 378281934U
pub let wire_type_dobot_msgs_v4_srv_getpose_request : UInt = 387314565U
pub let wire_type_dobot_msgs_v4_srv_setbackdistance_request : UInt = 388774708U
pub let wire_type_dobot_msgs_v4_srv_setuser_response : UInt = 407189145U
pub let wire_type_dobot_msgs_v4_srv_relmovltool_request : UInt = 431419619U
pub let wire_type_object_recognition_msgs_msg_objecttype : UInt = 457600839U
pub let wire_type_dobot_msgs_v4_srv_fcsetmass_request : UInt = 477373489U
pub let wire_type_dobot_msgs_v4_srv_servoj_response : UInt = 522320911U
pub let wire_type_dobot_msgs_v4_srv_vell_response : UInt = 531008595U
pub let wire_type_dobot_msgs_v4_srv_movjio_request : UInt = 539761604U
pub let wire_type_dobot_msgs_v4_srv_getinputfloat_response : UInt = 553559182U
pub let wire_type_dobot_msgs_v4_srv_cp_response : UInt = 565522125U
pub let wire_type_dobot_msgs_v4_srv_poweron_response : UInt = 570664824U
pub let wire_type_dobot_msgs_v4_srv_getao_response : UInt = 576706944U
pub let wire_type_dobot_msgs_v4_srv_setsafeskin_request : UInt = 595472316U
pub let wire_type_dobot_msgs_v4_srv_getangle_response : UInt = 596949737U
pub let wire_type_dobot_msgs_v4_srv_getcoils_response : UInt = 610203524U
pub let wire_type_dobot_msgs_v4_srv_sixforcehome_request : UInt = 617552712U
pub let wire_type_dobot_msgs_v4_srv_geterrorid_request : UInt = 621259579U
pub let wire_type_dobot_msgs_v4_srv_settoolmode_response : UInt = 622616391U
pub let wire_type_dobot_msgs_v4_srv_gettooldo_response : UInt = 631505717U
pub let wire_type_dobot_msgs_v4_srv_getoutputbool_request : UInt = 633691301U
pub let wire_type_dobot_msgs_v4_srv_getinputint_request : UInt = 654381005U
pub let wire_type_dobot_msgs_v4_srv_robotmode_response : UInt = 660950545U
pub let wire_type_dobot_msgs_v4_srv_user_response : UInt = 669448377U
pub let wire_type_dobot_msgs_v4_srv_getcurrentcommandid_request : UInt = 673189959U
pub let wire_type_control_msgs_action_followjointtrajectory_sendgoal_response : UInt = 674125851U
pub let wire_type_dobot_msgs_v4_srv_startpath_request : UInt = 717149479U
pub let wire_type_dobot_msgs_v4_srv_setsafewallenable_request : UInt = 724304046U
pub let wire_type_dobot_msgs_v4_srv_aoinstant_response : UInt = 748835491U
pub let wire_type_dobot_msgs_v4_srv_checkoddmovj_request : UInt = 749372105U
pub let wire_type_dobot_msgs_v4_srv_pause_request : UInt = 788419742U
pub let wire_type_dobot_msgs_v4_srv_brakecontrol_request : UInt = 791894204U
pub let wire_type_dobot_msgs_v4_srv_tool_response : UInt = 824773546U
pub let wire_type_control_msgs_msg_jointcomponenttolerance : UInt = 856739846U
pub let wire_type_dobot_msgs_v4_srv_setpayload_response : UInt = 863656534U
pub let wire_type_dobot_msgs_v4_srv_settoolpower_response : UInt = 881352601U
pub let wire_type_dobot_msgs_v4_srv_servop_request : UInt = 887424747U
pub let wire_type_dobot_msgs_v4_srv_toolai_request : UInt = 897404920U
pub let wire_type_dobot_msgs_v4_srv_tooldoinstant_response : UInt = 898549084U
pub let wire_type_dobot_msgs_v4_srv_accj_response : UInt = 970398271U
pub let wire_type_dobot_msgs_v4_srv_tcpdashboard_response : UInt = 1001678167U
pub let wire_type_dobot_msgs_v4_srv_calcuser_response : UInt = 1044055650U
pub let wire_type_std_msgs_msg_header : UInt = 1051438685U
pub let wire_type_dobot_msgs_v4_srv_accl_request : UInt = 1053991615U
pub let wire_type_control_msgs_action_followjointtrajectory_sendgoal_request : UInt = 1082430533U
pub let wire_type_dobot_msgs_v4_srv_digroupdec_response : UInt = 1086332206U
pub let wire_type_dobot_msgs_v4_srv_getinbits_response : UInt = 1094423857U
pub let wire_type_dobot_msgs_v4_srv_getdogroupdec_request : UInt = 1100001144U
pub let wire_type_dobot_msgs_v4_srv_fcoff_response : UInt = 1112379804U
pub let wire_type_dobot_msgs_v4_srv_fcsetdamping_request : UInt = 1122697913U
pub let wire_type_action_msgs_srv_cancelgoal_response : UInt = 1127843338U
pub let wire_type_dobot_msgs_v4_srv_enableftsensor_response : UInt = 1157711681U
pub let wire_type_dobot_msgs_v4_srv_getinputfloat_request : UInt = 1186745506U
pub let wire_type_dobot_msgs_v4_srv_getholdregs_response : UInt = 1190505230U
pub let wire_type_dobot_msgs_v4_srv_settool485_response : UInt = 1211896151U
pub let wire_type_dobot_msgs_v4_srv_getoutputfloat_request : UInt = 1215205333U
pub let wire_type_dobot_msgs_v4_srv_getinputint_response : UInt = 1241001267U
pub let wire_type_dobot_msgs_v4_srv_reljointmovj_response : UInt = 1245612131U
pub let wire_type_dobot_msgs_v4_srv_inversekin_response : UInt = 1249941950U
pub let wire_type_dobot_msgs_v4_srv_tooldi_response : UInt = 1262288411U
pub let wire_type_dobot_msgs_v4_srv_modbuscreate_request : UInt = 1274269094U
pub let wire_type_dobot_msgs_v4_srv_setfccollision_request : UInt = 1325792849U
pub let wire_type_dobot_msgs_v4_srv_calcuser_request : UInt = 1336031518U
pub let wire_type_dobot_msgs_v4_srv_stopdrag_response : UInt = 1344260786U
pub let wire_type_moveit_msgs_msg_collisionobject : UInt = 1358257962U
pub let wire_type_dobot_msgs_v4_srv_stopdrag_request : UInt = 1378552686U
pub let wire_type_dobot_msgs_v4_srv_forcedrivemode_response : UInt = 1383486770U
pub let wire_type_control_msgs_msg_jointtolerance : UInt = 1385888647U
pub let wire_type_geometry_msgs_msg_pose : UInt = 1403995258U
pub let wire_type_dobot_msgs_v4_srv_tcpdashboard_request : UInt = 1440058985U
pub let wire_type_dobot_msgs_v4_srv_getholdregs_request : UInt = 1460091938U
pub let wire_type_dobot_msgs_v4_srv_getinbits_request : UInt = 1465285635U
pub let wire_type_trajectory_msgs_msg_jointtrajectory : UInt = 1468727807U
pub let wire_type_dobot_msgs_v4_srv_movejog_request : UInt = 1475307339U
pub let wire_type_dobot_msgs_v4_srv_speedfactor_response : UInt = 1478768800U
pub let wire_type_dobot_msgs_v4_srv_digroupdec_request : UInt = 1512921026U
pub let wire_type_dobot_msgs_v4_srv_getdogroup_request : UInt = 1520258264U
pub let wire_type_dobot_msgs_v4_srv_aoinstant_request : UInt = 1526631293U
pub let wire_type_dobot_msgs_v4_srv_pause_response : UInt = 1547325666U
pub let wire_type_dobot_msgs_v4_srv_settoolmode_request : UInt = 1567373401U
pub let wire_type_geometry_msgs_msg_point : UInt = 1571244019U
pub let wire_type_dobot_msgs_v4_srv_dragsensivity_response : UInt = 1574980082U
pub let wire_type_dobot_msgs_v4_srv_fcforcemode_response : UInt = 1584015239U
pub let wire_type_dobot_msgs_v4_srv_setcoils_request : UInt = 1602959164U
pub let wire_type_dobot_msgs_v4_srv_digroup_response : UInt = 1613852214U
pub let wire_type_dobot_msgs_v4_srv_geterrorid_response : UInt = 1656648377U
pub let wire_type_dobot_msgs_v4_srv_dogroupdec_response : UInt = 1659579408U
pub let wire_type_dobot_msgs_v4_srv_getoutputfloat_response : UInt = 1661069995U
pub let wire_type_geometry_msgs_msg_point32 : UInt = 1666071670U
pub let wire_type_dobot_msgs_v4_srv_getdogroupdec_response : UInt = 1674196052U
pub let wire_type_dobot_msgs_v4_srv_tooldo_request : UInt = 1689337323U
pub let wire_type_dobot_msgs_v4_srv_setfccollision_response : UInt = 1691241103U
pub let wire_type_moveit_msgs_msg_robotstate : UInt = 1706268826U
pub let wire_type_dobot_msgs_v4_srv_positivekin_response : UInt = 1708474781U
pub let wire_type_dobot_msgs_v4_srv_relmovjuser_response : UInt = 1724298780U
pub let wire_type_dobot_msgs_v4_srv_settool_request : UInt = 1726949814U
pub let wire_type_dobot_msgs_v4_srv_accj_request : UInt = 1730998721U
pub let wire_type_dobot_msgs_v4_srv_modbusclose_request : UInt = 1741538374U
pub let wire_type_dobot_msgs_v4_srv_getpose_response : UInt = 1765842779U
pub let wire_type_dobot_msgs_v4_srv_getstartpose_request : UInt = 1766476325U
pub let wire_type_dobot_msgs_v4_srv_brakecontrol_response : UInt = 1767656144U
pub let wire_type_dobot_msgs_v4_srv_movlio_response : UInt = 1768452774U
pub let wire_type_dobot_msgs_v4_srv_fcsetstiffness_request : UInt = 1816824210U
pub let wire_type_dobot_msgs_v4_srv_doinstant_request : UInt = 1820942438U
pub let wire_type_dobot_msgs_v4_srv_vell_request : UInt = 1884994413U
pub let wire_type_dobot_msgs_v4_srv_checkoddmovc_response : UInt = 1909381618U
pub let wire_type_dobot_msgs_v4_srv_getinregs_response : UInt = 1938841576U
pub let wire_type_dobot_msgs_v4_srv_continue_request : UInt = 1952075933U
pub let wire_type_dobot_msgs_v4_srv_getdo_response : UInt = 1990999323U
pub let wire_type_dobot_msgs_v4_srv_checkoddmovl_request : UInt = 2027839431U
pub let wire_type_dobot_msgs_v4_srv_endrtoffset_response : UInt = 2048151568U
pub let wire_type_dobot_msgs_v4_srv_movjio_response : UInt = 2056258728U
pub let wire_type_trajectory_msgs_msg_multidofjointtrajectorypoint : UInt = 2062206021U
pub let wire_type_builtin_interfaces_msg_duration : UInt = 2076999440U
pub let wire_type_control_msgs_action_followjointtrajectory_getresult_request : UInt = 2078656193U
pub let wire_type_dobot_msgs_v4_srv_startrtoffset_response : UInt = 2097204487U
pub let wire_type_dobot_msgs_v4_srv_enablerobot_response : UInt = 2097344339U
pub let wire_type_dobot_msgs_v4_srv_setoutputint_response : UInt = 2115233882U
pub let wire_type_dobot_msgs_v4_srv_setholdregs_request : UInt = 2149806870U
pub let wire_type_dobot_msgs_v4_srv_ai_response : UInt = 2160891150U
pub let wire_type_dobot_msgs_v4_srv_modbusclose_response : UInt = 2170570010U
pub let wire_type_trajectory_msgs_msg_multidofjointtrajectory : UInt = 2170580265U
pub let wire_type_dobot_msgs_v4_srv_poweron_request : UInt = 2172559764U
pub let wire_type_dobot_msgs_v4_srv_servop_response : UInt = 2197258601U
pub let wire_type_dobot_msgs_v4_srv_setpayload_request : UInt = 2212243130U
pub let wire_type_dobot_msgs_v4_srv_tooldi_request : UInt = 2256213573U
pub let wire_type_dobot_msgs_v4_srv_emergencystop_response : UInt = 2260270691U
pub let wire_type_dobot_msgs_v4_srv_endrtoffset_request : UInt = 2268780028U
pub let wire_type_dobot_msgs_v4_srv_digroup_request : UInt = 2285739546U
pub let wire_type_geometry_msgs_msg_wrench : UInt = 2294980202U
pub let wire_type_dobot_msgs_v4_msg_toolvectoractual : UInt = 2310183869U
pub let wire_type_dobot_msgs_v4_srv_checkoddmovl_response : UInt = 2317326045U
pub let wire_type_dobot_msgs_v4_srv_getstartpose_response : UInt = 2321442939U
pub let wire_type_dobot_msgs_v4_srv_setpostcollisionmode_response : UInt = 2330308279U
pub let wire_type_dobot_msgs_v4_srv_getoutputint_request : UInt = 2338105386U
pub let wire_type_dobot_msgs_v4_srv_inversesolution_request : UInt = 2338118335U
pub let wire_type_shape_msgs_msg_mesh : UInt = 2377203833U
pub let wire_type_dobot_msgs_v4_srv_geterror_response : UInt = 2433970742U
pub let wire_type_dobot_msgs_v4_srv_inversesolution_response : UInt = 2442984773U
pub let wire_type_dobot_msgs_v4_srv_tooldoinstant_request : UInt = 2449005200U
pub let wire_type_dobot_msgs_v4_srv_gettooldo_request : UInt = 2450281071U
pub let wire_type_dobot_msgs_v4_srv_resetrobot_response : UInt = 2494782935U
pub let wire_type_dobot_msgs_v4_srv_clearerror_request : UInt = 2499307893U
pub let wire_type_dobot_msgs_v4_srv_dragsensivity_request : UInt = 2499772590U
pub let wire_type_dobot_msgs_v4_srv_setworkzoneenable_response : UInt = 2552830760U
pub let wire_type_dobot_msgs_v4_srv_inversekin_request : UInt = 2564378642U
pub let wire_type_dobot_msgs_v4_srv_getforce_response : UInt = 2564527705U
pub let wire_type_dobot_msgs_v4_srv_getinputbool_response : UInt = 2580312184U
pub let wire_type_dobot_msgs_v4_srv_velj_request : UInt = 2586170131U
pub let wire_type_dobot_msgs_v4_srv_geterror_request : UInt = 2586184218U
pub let wire_type_dobot_msgs_v4_srv_setoutputfloat_response : UInt = 2593188527U
pub let wire_type_dobot_msgs_v4_srv_startrtoffset_request : UInt = 2639549209U
pub let wire_type_dobot_msgs_v4_srv_startdrag_response : UInt = 2645227634U
pub let wire_type_dobot_msgs_v4_srv_stopmovejog_request : UInt = 2658292627U
pub let wire_type_dobot_msgs_v4_srv_relmovltool_response : UInt = 2659155601U
pub let wire_type_dobot_msgs_v4_srv_getdogroup_response : UInt = 2665834548U
pub let wire_type_dobot_msgs_v4_srv_settoolpower_request : UInt = 2667727771U
pub let wire_type_dobot_msgs_v4_srv_forcedrivemode_request : UInt = 2673534702U
pub let wire_type_dobot_msgs_v4_srv_enableftsensor_request : UInt = 2704127891U
pub let wire_type_control_msgs_action_followjointtrajectory_goal : UInt = 2709551861U
pub let wire_type_dobot_msgs_v4_srv_settool_response : UInt = 2719163274U
pub let wire_type_geometry_msgs_msg_twist : UInt = 2728878210U
pub let wire_type_dobot_msgs_v4_srv_requestcontrol_request : UInt = 2743120866U
pub let wire_type_dobot_msgs_v4_srv_dogroupdec_request : UInt = 2747402748U
pub let wire_type_builtin_interfaces_msg_time : UInt = 2749373673U
pub let wire_type_moveit_msgs_msg_attachedcollisionobject : UInt = 2766414990U
pub let wire_type_dobot_msgs_v4_srv_setcollisionlevel_request : UInt = 2772469970U
pub let wire_type_dobot_msgs_v4_srv_fcsetstiffness_response : UInt = 2780700222U
pub let wire_type_dobot_msgs_v4_srv_setbackdistance_response : UInt = 2806212504U
pub let wire_type_dobot_msgs_v4_srv_cp_request : UInt = 2808828535U
pub let wire_type_sensor_msgs_msg_jointstate : UInt = 2818941008U
pub let wire_type_dobot_msgs_v4_srv_dogroup_response : UInt = 2834269640U
pub let wire_type_dobot_msgs_v4_srv_getforce_request : UInt = 2858169947U
pub let wire_type_dobot_msgs_v4_srv_sixforcehome_response : UInt = 2861265636U
pub let wire_type_dobot_msgs_v4_srv_arc_response : UInt = 2902768656U
pub let wire_type_dobot_msgs_v4_srv_setuser_request : UInt = 2943645851U
pub let wire_type_moveit_msgs_msg_displaytrajectory : UInt = 2960653970U
pub let wire_type_dobot_msgs_v4_srv_disablerobot_request : UInt = 2967690644U
pub let wire_type_action_msgs_srv_cancelgoal_request : UInt = 2975255862U
pub let wire_type_dobot_msgs_v4_srv_fcsetdeviation_response : UInt = 2980966252U
pub let wire_type_dobot_msgs_v4_srv_forcedrivespeed_response : UInt = 3004001984U
pub let wire_type_dobot_msgs_v4_srv_velj_response : UInt = 3012858305U
pub let wire_type_dobot_msgs_v4_srv_movejog_response : UInt = 3044920649U
pub let wire_type_shape_msgs_msg_meshtriangle : UInt = 3059935537U
pub let wire_type_dobot_msgs_v4_srv_positivekin_request : UInt = 3086772871U
pub let wire_type_dobot_msgs_v4_srv_runto_request : UInt = 3086855492U
pub let wire_type_dobot_msgs_v4_srv_fcforcemode_request : UInt = 3123191449U
pub let wire_type_dobot_msgs_v4_srv_clearerror_response : UInt = 3138216395U
pub let wire_type_dobot_msgs_v4_srv_fcsetforcelimit_response : UInt = 3163264105U
pub let wire_type_dobot_msgs_v4_srv_disablerobot_response : UInt = 3180829560U
pub let wire_type_shape_msgs_msg_solidprimitive : UInt = 3186201064U
pub let wire_type_dobot_msgs_v4_srv_forcedrivespeed_request : UInt = 3201024812U
pub let wire_type_dobot_msgs_v4_srv_getoutputbool_response : UInt = 3223095291U
pub let wire_type_dobot_msgs_v4_srv_setoutputbool_response : UInt = 3242965471U
pub let wire_type_dobot_msgs_v4_srv_getangle_request : UInt = 3244087147U
pub let wire_type_dobot_msgs_v4_srv_tooldo_response : UInt = 3245479529U
pub let wire_type_dobot_msgs_v4_srv_getao_request : UInt = 3248632812U
pub let wire_type_dobot_msgs_v4_srv_fcoff_request : UInt = 3249660112U
pub let wire_type_dobot_msgs_v4_srv_fcsetforcespeedlimit_response : UInt = 3251624470U
pub let wire_type_dobot_msgs_v4_srv_relmovjtool_response : UInt = 3265482511U
pub let wire_type_dobot_msgs_v4_srv_relmovjuser_request : UInt = 3267164752U
pub let wire_type_dobot_msgs_v4_srv_calctool_response : UInt = 3278885493U
pub let wire_type_dobot_msgs_v4_srv_getdo_request : UInt = 3281140549U
pub let wire_type_dobot_msgs_v4_srv_checkoddmovc_request : UInt = 3299913902U
pub let wire_type_dobot_msgs_v4_srv_enablesafeskin_request : UInt = 3302257723U
pub let wire_type_dobot_msgs_v4_srv_settool485_request : UInt = 3316298345U
pub let wire_type_dobot_msgs_v4_srv_setsafewallenable_response : UInt = 3320695282U
pub let wire_type_dobot_msgs_v4_msg_robotstatus : UInt = 3359732348U
pub let wire_type_dobot_msgs_v4_srv_movlio_request : UInt = 3387583818U
pub let wire_type_dobot_msgs_v4_srv_calctool_request : UInt = 3397373359U
pub let wire_type_dobot_msgs_v4_srv_movl_request : UInt = 3452729374U
pub let wire_type_moveit_msgs_msg_robottrajectory : UInt = 3463828636U
pub let wire_type_dobot_msgs_v4_srv_ao_response : UInt = 3474546060U
pub let wire_type_dobot_msgs_v4_srv_fcsetmass_response : UInt = 3488061935U
pub let wire_type_control_msgs_action_followjointtrajectory_feedbackmessage : UInt = 3490289368U
pub let wire_type_dobot_msgs_v4_srv_modbuscreate_response : UInt = 3501400826U
pub let wire_type_geometry_msgs_msg_polygon : UInt = 3525738587U
pub let wire_type_dobot_msgs_v4_srv_movj_request : UInt = 3526533940U
pub let wire_type_geometry_msgs_msg_quaternion : UInt = 3542516987U
pub let wire_type_dobot_msgs_v4_srv_enablerobot_request : UInt = 3583421549U
pub let wire_type_dobot_msgs_v4_srv_setholdregs_response : UInt = 3591787882U
pub let wire_type_dobot_msgs_v4_srv_fcsetforcespeedlimit_request : UInt = 3603617658U
pub let wire_type_action_msgs_msg_goalinfo : UInt = 3610239674U
pub let wire_type_dobot_msgs_v4_srv_doinstant_response : UInt = 3610316730U
pub let wire_type_dobot_msgs_v4_srv_fcsetdeviation_request : UInt = 3626445536U
pub let wire_type_geometry_msgs_msg_transform : UInt = 3634546013U
pub let wire_type_control_msgs_action_followjointtrajectory_getresult_response : UInt = 3637406015U
pub let wire_type_dobot_msgs_v4_srv_stop_response : UInt = 3640960548U
pub let wire_type_dobot_msgs_v4_srv_getinputbool_request : UInt = 3648279700U
pub let wire_type_dobot_msgs_v4_srv_movl_response : UInt = 3669767010U
pub let wire_type_dobot_msgs_v4_srv_setoutputfloat_request : UInt = 3677599985U
pub let wire_type_action_msgs_msg_goalstatusarray : UInt = 3690838273U
pub let wire_type_dobot_msgs_v4_srv_fccollisionswitch_request : UInt = 3723914641U
pub let wire_type_trajectory_msgs_msg_jointtrajectorypoint : UInt = 3732943991U
pub let wire_type_dobot_msgs_v4_srv_resetrobot_request : UInt = 3761767401U
pub let wire_type_dobot_msgs_v4_srv_fccollisionswitch_response : UInt = 3775785935U
pub let wire_type_dobot_msgs_v4_srv_startdrag_request : UInt = 3775997998U
pub let wire_type_dobot_msgs_v4_srv_toolai_response : UInt = 3779780052U
pub let wire_type_dobot_msgs_v4_srv_fcsetdamping_response : UInt = 3790544423U
pub let wire_type_dobot_msgs_v4_srv_setoutputbool_request : UInt = 3824995553U
pub let wire_type_dobot_msgs_v4_srv_runscript_response : UInt = 3871941986U
pub let wire_type_dobot_msgs_v4_srv_setcollisionlevel_response : UInt = 3879407998U
pub let wire_type_dobot_msgs_v4_srv_do_response : UInt = 3880767487U
pub let wire_type_dobot_msgs_v4_srv_setworkzoneenable_request : UInt = 3956718404U
pub let wire_type_dobot_msgs_v4_srv_tool_request : UInt = 3957377878U
pub let wire_type_dobot_msgs_v4_srv_ao_request : UInt = 3975267712U
pub let wire_type_dobot_msgs_v4_srv_getcurrentcommandid_response : UInt = 4001919069U
pub let wire_type_unique_identifier_msgs_msg_uuid : UInt = 4013926049U
pub let wire_type_dobot_msgs_v4_srv_user_request : UInt = 4029205819U
pub let wire_type_dobot_msgs_v4_srv_enablesafeskin_response : UInt = 4062109113U
pub let wire_type_dobot_msgs_v4_srv_relmovjtool_request : UInt = 4063344593U
pub let wire_type_dobot_msgs_v4_srv_modbusrtucreate_response : UInt = 4069416757U
pub let wire_type_dobot_msgs_v4_srv_circle_response : UInt = 4096859700U
pub let wire_type_dobot_msgs_v4_srv_modbusrtucreate_request : UInt = 4100064879U
pub let wire_type_shape_msgs_msg_plane : UInt = 4102875366U
pub let wire_type_control_msgs_action_followjointtrajectory_feedback : UInt = 4103457345U
pub let wire_type_dobot_msgs_v4_srv_setpostcollisionmode_request : UInt = 4138367817U
pub let wire_type_dobot_msgs_v4_srv_speedfactor_request : UInt = 4143945356U
pub let wire_type_dobot_msgs_v4_srv_stopmovejog_response : UInt = 4160936769U
pub let wire_type_dobot_msgs_v4_srv_runto_response : UInt = 4185395496U
pub let wire_type_dobot_msgs_v4_srv_relmovluser_request : UInt = 4193700834U
pub let wire_type_dobot_msgs_v4_srv_robotmode_request : UInt = 4193882979U
pub let wire_type_dobot_msgs_v4_srv_fcsetforcelimit_request : UInt = 4204300267U
pub let wire_type_dobot_msgs_v4_srv_requestcontrol_response : UInt = 4205074382U
pub let wire_type_dobot_msgs_v4_srv_dogroup_request : UInt = 4212686692U
pub let wire_type_dobot_msgs_v4_srv_setsafeskin_response : UInt = 4214013904U
pub let wire_type_dobot_msgs_v4_srv_fcsetforce_request : UInt = 4231576732U
pub let wire_type_dobot_msgs_v4_srv_di_response : UInt = 4249379589U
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
pub let const_moveit_msgs_msg_collisionobject_add : Int = 0
pub let const_moveit_msgs_msg_collisionobject_append : Int = 2
pub let const_moveit_msgs_msg_collisionobject_move : Int = 3
pub let const_moveit_msgs_msg_collisionobject_remove : Int = 1
pub let const_shape_msgs_msg_solidprimitive_box : Int = 1
pub let const_shape_msgs_msg_solidprimitive_box_x : Int = 0
pub let const_shape_msgs_msg_solidprimitive_box_y : Int = 1
pub let const_shape_msgs_msg_solidprimitive_box_z : Int = 2
pub let const_shape_msgs_msg_solidprimitive_cone : Int = 4
pub let const_shape_msgs_msg_solidprimitive_cone_height : Int = 0
pub let const_shape_msgs_msg_solidprimitive_cone_radius : Int = 1
pub let const_shape_msgs_msg_solidprimitive_cylinder : Int = 3
pub let const_shape_msgs_msg_solidprimitive_cylinder_height : Int = 0
pub let const_shape_msgs_msg_solidprimitive_cylinder_radius : Int = 1
pub let const_shape_msgs_msg_solidprimitive_prism : Int = 5
pub let const_shape_msgs_msg_solidprimitive_prism_height : Int = 0
pub let const_shape_msgs_msg_solidprimitive_sphere : Int = 2
pub let const_shape_msgs_msg_solidprimitive_sphere_radius : Int = 0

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
pub let domain_control_hz : Int = 250
pub let dobot_mode_init : Int = 1
pub let dobot_mode_brake_open : Int = 2
pub let dobot_mode_poweroff : Int = 3
pub let dobot_mode_disabled : Int = 4
pub let dobot_mode_enable : Int = 5
pub let dobot_mode_running : Int = 7
pub let dobot_mode_error : Int = 9
pub let dobot_servoj_ready : Int = 1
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

pub struct DobotDashboardModeCmd {
  dashboard_op_code : Int
  speed_factor_pct : Int
  payload_g : Int
  user_frame_idx : Int
  clear_alarm_bit : Int
}
pub fn DobotDashboardModeCmd::sample() -> DobotDashboardModeCmd {
  { dashboard_op_code: 5, speed_factor_pct: 60, payload_g: 1500, user_frame_idx: 0, clear_alarm_bit: 1 }
}
pub fn DobotDashboardModeCmd::validate(self : DobotDashboardModeCmd) -> Bool {
  if self.dashboard_op_code < 1 || self.dashboard_op_code > 11 { return false }
  if self.speed_factor_pct < 1 || self.speed_factor_pct > 100 { return false }
  if self.payload_g < 0 || self.payload_g > 20000 { return false }
  if self.user_frame_idx < 0 || self.user_frame_idx > 9 { return false }
  if self.clear_alarm_bit < 0 || self.clear_alarm_bit > 1 { return false }
  true
}
pub fn DobotDashboardModeCmd::encode(self : DobotDashboardModeCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464993793)
  wros_push_i32_le(out, self.dashboard_op_code)
  wros_push_i32_le(out, self.speed_factor_pct)
  wros_push_i32_le(out, self.payload_g)
  wros_push_i32_le(out, self.user_frame_idx)
  wros_push_i32_le(out, self.clear_alarm_bit)
  Some(out)
}
pub fn DobotDashboardModeCmd::decode(data : Array[Int]) -> DobotDashboardModeCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464993793 { return None }
  let rec : DobotDashboardModeCmd = { dashboard_op_code: wros_read_i32_le(data, 4), speed_factor_pct: wros_read_i32_le(data, 8), payload_g: wros_read_i32_le(data, 12), user_frame_idx: wros_read_i32_le(data, 16), clear_alarm_bit: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct DobotMovJServoCmd {
  motion_cmd_code : Int
  axis_index : Int
  target_mdeg : Int
  vel_ratio_pct : Int
  acc_ratio_pct : Int
}
pub fn DobotMovJServoCmd::sample() -> DobotMovJServoCmd {
  { motion_cmd_code: 1, axis_index: 1, target_mdeg: 30000, vel_ratio_pct: 50, acc_ratio_pct: 45 }
}
pub fn DobotMovJServoCmd::validate(self : DobotMovJServoCmd) -> Bool {
  if self.motion_cmd_code < 0 || self.motion_cmd_code > 5 { return false }
  if self.axis_index < 0 || self.axis_index > 5 { return false }
  if self.target_mdeg < -360000 || self.target_mdeg > 360000 { return false }
  if self.vel_ratio_pct < 1 || self.vel_ratio_pct > 100 { return false }
  if self.acc_ratio_pct < 1 || self.acc_ratio_pct > 100 { return false }
  true
}
pub fn DobotMovJServoCmd::encode(self : DobotMovJServoCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464993794)
  wros_push_i32_le(out, self.motion_cmd_code)
  wros_push_i32_le(out, self.axis_index)
  wros_push_i32_le(out, self.target_mdeg)
  wros_push_i32_le(out, self.vel_ratio_pct)
  wros_push_i32_le(out, self.acc_ratio_pct)
  Some(out)
}
pub fn DobotMovJServoCmd::decode(data : Array[Int]) -> DobotMovJServoCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464993794 { return None }
  let rec : DobotMovJServoCmd = { motion_cmd_code: wros_read_i32_le(data, 4), axis_index: wros_read_i32_le(data, 8), target_mdeg: wros_read_i32_le(data, 12), vel_ratio_pct: wros_read_i32_le(data, 16), acc_ratio_pct: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct DobotToolIoCmd {
  tool_do_idx : Int
  tool_do_state : Int
  tool_ao_mv : Int
  collision_lvl : Int
  suction_enable_bit : Int
}
pub fn DobotToolIoCmd::sample() -> DobotToolIoCmd {
  { tool_do_idx: 1, tool_do_state: 1, tool_ao_mv: 5000, collision_lvl: 3, suction_enable_bit: 1 }
}
pub fn DobotToolIoCmd::validate(self : DobotToolIoCmd) -> Bool {
  if self.tool_do_idx < 0 || self.tool_do_idx > 15 { return false }
  if self.tool_do_state < 0 || self.tool_do_state > 1 { return false }
  if self.tool_ao_mv < 0 || self.tool_ao_mv > 10000 { return false }
  if self.collision_lvl < 0 || self.collision_lvl > 5 { return false }
  if self.suction_enable_bit < 0 || self.suction_enable_bit > 1 { return false }
  true
}
pub fn DobotToolIoCmd::encode(self : DobotToolIoCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464993795)
  wros_push_i32_le(out, self.tool_do_idx)
  wros_push_i32_le(out, self.tool_do_state)
  wros_push_i32_le(out, self.tool_ao_mv)
  wros_push_i32_le(out, self.collision_lvl)
  wros_push_i32_le(out, self.suction_enable_bit)
  Some(out)
}
pub fn DobotToolIoCmd::decode(data : Array[Int]) -> DobotToolIoCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464993795 { return None }
  let rec : DobotToolIoCmd = { tool_do_idx: wros_read_i32_le(data, 4), tool_do_state: wros_read_i32_le(data, 8), tool_ao_mv: wros_read_i32_le(data, 12), collision_lvl: wros_read_i32_le(data, 16), suction_enable_bit: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct DobotRealtimeTelemetry {
  robot_mode_code : Int
  error_status_flag : Int
  speed_scaling_pct : Int
  actual_q_mdeg : Int
  tool_di_mask : Int
}
pub fn DobotRealtimeTelemetry::sample() -> DobotRealtimeTelemetry {
  { robot_mode_code: 5, error_status_flag: 0, speed_scaling_pct: 60, actual_q_mdeg: 29980, tool_di_mask: 3 }
}
pub fn DobotRealtimeTelemetry::validate(self : DobotRealtimeTelemetry) -> Bool {
  if self.robot_mode_code < 1 || self.robot_mode_code > 11 { return false }
  if self.error_status_flag < 0 || self.error_status_flag > 1 { return false }
  if self.speed_scaling_pct < 0 || self.speed_scaling_pct > 100 { return false }
  if self.actual_q_mdeg < -360000 || self.actual_q_mdeg > 360000 { return false }
  if self.tool_di_mask < 0 || self.tool_di_mask > 255 { return false }
  true
}
pub fn DobotRealtimeTelemetry::encode(self : DobotRealtimeTelemetry) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464993796)
  wros_push_i32_le(out, self.robot_mode_code)
  wros_push_i32_le(out, self.error_status_flag)
  wros_push_i32_le(out, self.speed_scaling_pct)
  wros_push_i32_le(out, self.actual_q_mdeg)
  wros_push_i32_le(out, self.tool_di_mask)
  Some(out)
}
pub fn DobotRealtimeTelemetry::decode(data : Array[Int]) -> DobotRealtimeTelemetry? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464993796 { return None }
  let rec : DobotRealtimeTelemetry = { robot_mode_code: wros_read_i32_le(data, 4), error_status_flag: wros_read_i32_le(data, 8), speed_scaling_pct: wros_read_i32_le(data, 12), actual_q_mdeg: wros_read_i32_le(data, 16), tool_di_mask: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct DobotDashboardClient {
  mut next_seq : UInt64
}
pub fn DobotDashboardClient::new() -> DobotDashboardClient { { next_seq: 1UL } }
pub fn DobotDashboardClient::enable_and_clear_error(self : DobotDashboardClient, cmd : DobotDashboardModeCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn DobotDashboardClient::enable_and_clear_error_submit(self : DobotDashboardClient, cmd : DobotDashboardModeCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.enable_and_clear_error(cmd) {
    None => (22, [])
    Some(req) => transport("dobot.command.submit", capability, memory_index, req)
  }
}

pub struct DobotMotionMoveClient {
  mut next_seq : UInt64
}
pub fn DobotMotionMoveClient::new() -> DobotMotionMoveClient { { next_seq: 1UL } }
pub fn DobotMotionMoveClient::send_mov_j_or_servo_j(self : DobotMotionMoveClient, cmd : DobotMovJServoCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn DobotMotionMoveClient::send_mov_j_or_servo_j_submit(self : DobotMotionMoveClient, cmd : DobotMovJServoCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.send_mov_j_or_servo_j(cmd) {
    None => (22, [])
    Some(req) => transport("dobot.command.submit", capability, memory_index, req)
  }
}

pub struct DobotToolIoGripperClient {
  mut next_seq : UInt64
}
pub fn DobotToolIoGripperClient::new() -> DobotToolIoGripperClient { { next_seq: 1UL } }
pub fn DobotToolIoGripperClient::set_tool_digital_output(self : DobotToolIoGripperClient, cmd : DobotToolIoCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn DobotToolIoGripperClient::set_tool_digital_output_submit(self : DobotToolIoGripperClient, cmd : DobotToolIoCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.set_tool_digital_output(cmd) {
    None => (22, [])
    Some(req) => transport("dobot.command.submit", capability, memory_index, req)
  }
}

pub struct DobotRealtimeTelemetryClient {
  mut next_seq : UInt64
}
pub fn DobotRealtimeTelemetryClient::new() -> DobotRealtimeTelemetryClient { { next_seq: 1UL } }
pub fn DobotRealtimeTelemetryClient::read_robot_status_packet(self : DobotRealtimeTelemetryClient, cmd : DobotRealtimeTelemetry) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn DobotRealtimeTelemetryClient::read_robot_status_packet_submit(self : DobotRealtimeTelemetryClient, cmd : DobotRealtimeTelemetry, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.read_robot_status_packet(cmd) {
    None => (22, [])
    Some(req) => transport("dobot.feedback.submit", capability, memory_index, req)
  }
}

pub let mujoco_submit_bytes : Int = 288
pub let mujoco_result_bytes : Int = 40
pub let mujoco_status_out_of_range : UInt64 = 13UL
pub let mujoco_nq : Int = 6
pub let mujoco_nv : Int = 6
pub let mujoco_nu : Int = 0
pub let mujoco_direct_steps : Int = 128
pub let native_method_list : Array[String] = [
  "DobotDashboard::EnableRobot", "DobotDashboard::DisableRobot", "DobotDashboard::ClearError",
  "DobotDashboard::ResetRobot", "DobotDashboard::SpeedFactor", "DobotDashboard::SetPayload",
  "DobotDashboard::EmergencyStop", "DobotDashboard::RobotMode", "DobotMotion::MovJ",
  "DobotMotion::MovL", "DobotMotion::ServoJ", "DobotMotion::ServoP",
  "DobotMotion::Sync", "DobotIO::ToolDO", "DobotIO::DO",
  "DobotFeed::GetFeedBackStatus"
]
pub let native_group_list : Array[String] = [
  "dobot_msgs_v4", "dobot_tcp4", "dobot_tcp6"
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