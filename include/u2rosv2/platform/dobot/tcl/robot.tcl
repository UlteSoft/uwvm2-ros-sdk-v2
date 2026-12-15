if {![namespace exists ::uwrosv2_obs]} {
    source [file join [file dirname [info script]] observation.tcl]
}
namespace eval ::uwrosv2_robot {
    variable extension_module "uwvm_ros_v2.platform_extension.dobot.v1"
    variable default_version 263685
    variable default_profile_id 1184024337
    variable has_profile 1
    variable has_rt 0
    variable profile_count 14
    variable wire_type_count 294
    variable official_record_count 294
    variable official_constant_count 40
    variable route_count 1206
    variable route_sample_count 16
    variable feedback_route_count 72
    variable command_route_count 1134
    variable rt_op_count 0
    variable native_method_count 16
    variable operations [list \
        [list dobot.version] \
        [list dobot.profile] \
        [list dobot.wire.decode] \
        [list dobot.wire.encode] \
        [list dobot.feedback.submit] \
        [list dobot.feedback.take] \
        [list dobot.command.submit] \
        [list dobot.command.result] \
    ]
    variable sample_frame [list 0 1 0 0 0 1]
    variable record_fields [list {is_enable 0 0 4 1 0 {0}} {is_connected 1 0 5 1 0 {1}}]
    array set profiles {
        PROFILE_ATOM_SDK_0_0_0 1904563625 PROFILE_ATOM_0_0_0 2995682040 PROFILE_M1PRO_1_0_0 2937013493 PROFILE_MAGICIAN_0_0_0 3043431004
        PROFILE_MG400_1_0_0 1144540664 PROFILE_ROS1_V3_1_0_0 1268151081 PROFILE_ROS1_V4_1_0_0 2738483588 PROFILE_ROS2_V3_0_0_0 570730689
        PROFILE_ROS2_V4_SDK_4_6_5 200654840 PROFILE_ROS2_V4_4_6_5 1184024337 PROFILE_TCP4_1_0_0 29948543 PROFILE_TCP6_V3_1_0_0 928681657
        PROFILE_TCP6_V4_4_6_5 203463102 PROFILE_VISION_0_0_0 1097253777
    }
    array set wire_types {
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_DO_REQUEST 9043073 WIRE_TYPE_SENSOR_MSGS_MSG_MULTIDOFJOINTSTATE 28441470 WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNSCRIPT_REQUEST 32177694 WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINREGS_REQUEST 48299780
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCE_RESPONSE 55283760 WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOILS_RESPONSE 61836880 WIRE_TYPE_DOBOT_MSGS_V4_SRV_CIRCLE_REQUEST 63733464 WIRE_TYPE_DOBOT_MSGS_V4_SRV_DI_REQUEST 69891711
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTINT_REQUEST 78753926 WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELJOINTMOVJ_REQUEST 80366653 WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOJ_REQUEST 81295057 WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS 120001644
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCOILS_REQUEST 144369512 WIRE_TYPE_DOBOT_MSGS_V4_SRV_AI_REQUEST 172943906 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT 190631043 WIRE_TYPE_DOBOT_MSGS_V4_SRV_ARC_REQUEST 192690684
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOP_REQUEST 195063432 WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVJ_RESPONSE 217152823 WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTINT_RESPONSE 272336390 WIRE_TYPE_DOBOT_MSGS_V4_SRV_CONTINUE_RESPONSE 291894339
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_EMERGENCYSTOP_REQUEST 306691645 WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJ_RESPONSE 307830680 WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 330273489 WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCL_RESPONSE 335992133
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTPATH_RESPONSE 355208381 WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLUSER_RESPONSE 378281934 WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETPOSE_REQUEST 387314565 WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETBACKDISTANCE_REQUEST 388774708
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETUSER_RESPONSE 407189145 WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLTOOL_REQUEST 431419619 WIRE_TYPE_OBJECT_RECOGNITION_MSGS_MSG_OBJECTTYPE 457600839 WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETMASS_REQUEST 477373489
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOJ_RESPONSE 522320911 WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELL_RESPONSE 531008595 WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJIO_REQUEST 539761604 WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTFLOAT_RESPONSE 553559182
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_CP_RESPONSE 565522125 WIRE_TYPE_DOBOT_MSGS_V4_SRV_POWERON_RESPONSE 570664824 WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETAO_RESPONSE 576706944 WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFESKIN_REQUEST 595472316
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETANGLE_RESPONSE 596949737 WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCOILS_RESPONSE 610203524 WIRE_TYPE_DOBOT_MSGS_V4_SRV_SIXFORCEHOME_REQUEST 617552712 WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERRORID_REQUEST 621259579
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLMODE_RESPONSE 622616391 WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETTOOLDO_RESPONSE 631505717 WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTBOOL_REQUEST 633691301 WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTINT_REQUEST 654381005
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_ROBOTMODE_RESPONSE 660950545 WIRE_TYPE_DOBOT_MSGS_V4_SRV_USER_RESPONSE 669448377 WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCURRENTCOMMANDID_REQUEST 673189959 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE 674125851
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTPATH_REQUEST 717149479 WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFEWALLENABLE_REQUEST 724304046 WIRE_TYPE_DOBOT_MSGS_V4_SRV_AOINSTANT_RESPONSE 748835491 WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVJ_REQUEST 749372105
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_PAUSE_REQUEST 788419742 WIRE_TYPE_DOBOT_MSGS_V4_SRV_BRAKECONTROL_REQUEST 791894204 WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOL_RESPONSE 824773546 WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE 856739846
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPAYLOAD_RESPONSE 863656534 WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLPOWER_RESPONSE 881352601 WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOP_REQUEST 887424747 WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLAI_REQUEST 897404920
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDOINSTANT_RESPONSE 898549084 WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCJ_RESPONSE 970398271 WIRE_TYPE_DOBOT_MSGS_V4_SRV_TCPDASHBOARD_RESPONSE 1001678167 WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCUSER_RESPONSE 1044055650
        WIRE_TYPE_STD_MSGS_MSG_HEADER 1051438685 WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCL_REQUEST 1053991615 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST 1082430533 WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUPDEC_RESPONSE 1086332206
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINBITS_RESPONSE 1094423857 WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUPDEC_REQUEST 1100001144 WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCOFF_RESPONSE 1112379804 WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDAMPING_REQUEST 1122697913
        WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE 1127843338 WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEFTSENSOR_RESPONSE 1157711681 WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTFLOAT_REQUEST 1186745506 WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETHOLDREGS_RESPONSE 1190505230
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL485_RESPONSE 1211896151 WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTFLOAT_REQUEST 1215205333 WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTINT_RESPONSE 1241001267 WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELJOINTMOVJ_RESPONSE 1245612131
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSEKIN_RESPONSE 1249941950 WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDI_RESPONSE 1262288411 WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCREATE_REQUEST 1274269094 WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETFCCOLLISION_REQUEST 1325792849
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCUSER_REQUEST 1336031518 WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPDRAG_RESPONSE 1344260786 WIRE_TYPE_MOVEIT_MSGS_MSG_COLLISIONOBJECT 1358257962 WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPDRAG_REQUEST 1378552686
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVEMODE_RESPONSE 1383486770 WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE 1385888647 WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE 1403995258 WIRE_TYPE_DOBOT_MSGS_V4_SRV_TCPDASHBOARD_REQUEST 1440058985
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETHOLDREGS_REQUEST 1460091938 WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINBITS_REQUEST 1465285635 WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY 1468727807 WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVEJOG_REQUEST 1475307339
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_SPEEDFACTOR_RESPONSE 1478768800 WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUPDEC_REQUEST 1512921026 WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUP_REQUEST 1520258264 WIRE_TYPE_DOBOT_MSGS_V4_SRV_AOINSTANT_REQUEST 1526631293
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_PAUSE_RESPONSE 1547325666 WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLMODE_REQUEST 1567373401 WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT 1571244019 WIRE_TYPE_DOBOT_MSGS_V4_SRV_DRAGSENSIVITY_RESPONSE 1574980082
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCFORCEMODE_RESPONSE 1584015239 WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOILS_REQUEST 1602959164 WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUP_RESPONSE 1613852214 WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERRORID_RESPONSE 1656648377
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUPDEC_RESPONSE 1659579408 WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTFLOAT_RESPONSE 1661069995 WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32 1666071670 WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUPDEC_RESPONSE 1674196052
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDO_REQUEST 1689337323 WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETFCCOLLISION_RESPONSE 1691241103 WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTSTATE 1706268826 WIRE_TYPE_DOBOT_MSGS_V4_SRV_POSITIVEKIN_RESPONSE 1708474781
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJUSER_RESPONSE 1724298780 WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL_REQUEST 1726949814 WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCJ_REQUEST 1730998721 WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCLOSE_REQUEST 1741538374
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETPOSE_RESPONSE 1765842779 WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETSTARTPOSE_REQUEST 1766476325 WIRE_TYPE_DOBOT_MSGS_V4_SRV_BRAKECONTROL_RESPONSE 1767656144 WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVLIO_RESPONSE 1768452774
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETSTIFFNESS_REQUEST 1816824210 WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOINSTANT_REQUEST 1820942438 WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELL_REQUEST 1884994413 WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVC_RESPONSE 1909381618
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINREGS_RESPONSE 1938841576 WIRE_TYPE_DOBOT_MSGS_V4_SRV_CONTINUE_REQUEST 1952075933 WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDO_RESPONSE 1990999323 WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVL_REQUEST 2027839431
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENDRTOFFSET_RESPONSE 2048151568 WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJIO_RESPONSE 2056258728 WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT 2062206021 WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION 2076999440
        WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST 2078656193 WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTRTOFFSET_RESPONSE 2097204487 WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEROBOT_RESPONSE 2097344339 WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTINT_RESPONSE 2115233882
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETHOLDREGS_REQUEST 2149806870 WIRE_TYPE_DOBOT_MSGS_V4_SRV_AI_RESPONSE 2160891150 WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCLOSE_RESPONSE 2170570010 WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY 2170580265
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_POWERON_REQUEST 2172559764 WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOP_RESPONSE 2197258601 WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPAYLOAD_REQUEST 2212243130 WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDI_REQUEST 2256213573
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_EMERGENCYSTOP_RESPONSE 2260270691 WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENDRTOFFSET_REQUEST 2268780028 WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUP_REQUEST 2285739546 WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH 2294980202
        WIRE_TYPE_DOBOT_MSGS_V4_MSG_TOOLVECTORACTUAL 2310183869 WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVL_RESPONSE 2317326045 WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETSTARTPOSE_RESPONSE 2321442939 WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPOSTCOLLISIONMODE_RESPONSE 2330308279
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTINT_REQUEST 2338105386 WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSESOLUTION_REQUEST 2338118335 WIRE_TYPE_SHAPE_MSGS_MSG_MESH 2377203833 WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERROR_RESPONSE 2433970742
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSESOLUTION_RESPONSE 2442984773 WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDOINSTANT_REQUEST 2449005200 WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETTOOLDO_REQUEST 2450281071 WIRE_TYPE_DOBOT_MSGS_V4_SRV_RESETROBOT_RESPONSE 2494782935
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_CLEARERROR_REQUEST 2499307893 WIRE_TYPE_DOBOT_MSGS_V4_SRV_DRAGSENSIVITY_REQUEST 2499772590 WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETWORKZONEENABLE_RESPONSE 2552830760 WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSEKIN_REQUEST 2564378642
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETFORCE_RESPONSE 2564527705 WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTBOOL_RESPONSE 2580312184 WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELJ_REQUEST 2586170131 WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERROR_REQUEST 2586184218
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTFLOAT_RESPONSE 2593188527 WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTRTOFFSET_REQUEST 2639549209 WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTDRAG_RESPONSE 2645227634 WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPMOVEJOG_REQUEST 2658292627
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLTOOL_RESPONSE 2659155601 WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUP_RESPONSE 2665834548 WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLPOWER_REQUEST 2667727771 WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVEMODE_REQUEST 2673534702
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEFTSENSOR_REQUEST 2704127891 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL 2709551861 WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL_RESPONSE 2719163274 WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST 2728878210
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_REQUESTCONTROL_REQUEST 2743120866 WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUPDEC_REQUEST 2747402748 WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME 2749373673 WIRE_TYPE_MOVEIT_MSGS_MSG_ATTACHEDCOLLISIONOBJECT 2766414990
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOLLISIONLEVEL_REQUEST 2772469970 WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETSTIFFNESS_RESPONSE 2780700222 WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETBACKDISTANCE_RESPONSE 2806212504 WIRE_TYPE_DOBOT_MSGS_V4_SRV_CP_REQUEST 2808828535
        WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE 2818941008 WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUP_RESPONSE 2834269640 WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETFORCE_REQUEST 2858169947 WIRE_TYPE_DOBOT_MSGS_V4_SRV_SIXFORCEHOME_RESPONSE 2861265636
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_ARC_RESPONSE 2902768656 WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETUSER_REQUEST 2943645851 WIRE_TYPE_MOVEIT_MSGS_MSG_DISPLAYTRAJECTORY 2960653970 WIRE_TYPE_DOBOT_MSGS_V4_SRV_DISABLEROBOT_REQUEST 2967690644
        WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST 2975255862 WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDEVIATION_RESPONSE 2980966252 WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVESPEED_RESPONSE 3004001984 WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELJ_RESPONSE 3012858305
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVEJOG_RESPONSE 3044920649 WIRE_TYPE_SHAPE_MSGS_MSG_MESHTRIANGLE 3059935537 WIRE_TYPE_DOBOT_MSGS_V4_SRV_POSITIVEKIN_REQUEST 3086772871 WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNTO_REQUEST 3086855492
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCFORCEMODE_REQUEST 3123191449 WIRE_TYPE_DOBOT_MSGS_V4_SRV_CLEARERROR_RESPONSE 3138216395 WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCELIMIT_RESPONSE 3163264105 WIRE_TYPE_DOBOT_MSGS_V4_SRV_DISABLEROBOT_RESPONSE 3180829560
        WIRE_TYPE_SHAPE_MSGS_MSG_SOLIDPRIMITIVE 3186201064 WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVESPEED_REQUEST 3201024812 WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTBOOL_RESPONSE 3223095291 WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTBOOL_RESPONSE 3242965471
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETANGLE_REQUEST 3244087147 WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDO_RESPONSE 3245479529 WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETAO_REQUEST 3248632812 WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCOFF_REQUEST 3249660112
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCESPEEDLIMIT_RESPONSE 3251624470 WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJTOOL_RESPONSE 3265482511 WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJUSER_REQUEST 3267164752 WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCTOOL_RESPONSE 3278885493
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDO_REQUEST 3281140549 WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVC_REQUEST 3299913902 WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLESAFESKIN_REQUEST 3302257723 WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL485_REQUEST 3316298345
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFEWALLENABLE_RESPONSE 3320695282 WIRE_TYPE_DOBOT_MSGS_V4_MSG_ROBOTSTATUS 3359732348 WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVLIO_REQUEST 3387583818 WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCTOOL_REQUEST 3397373359
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVL_REQUEST 3452729374 WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTTRAJECTORY 3463828636 WIRE_TYPE_DOBOT_MSGS_V4_SRV_AO_RESPONSE 3474546060 WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETMASS_RESPONSE 3488061935
        WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE 3490289368 WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCREATE_RESPONSE 3501400826 WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON 3525738587 WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJ_REQUEST 3526533940
        WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION 3542516987 WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEROBOT_REQUEST 3583421549 WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETHOLDREGS_RESPONSE 3591787882 WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCESPEEDLIMIT_REQUEST 3603617658
        WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO 3610239674 WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOINSTANT_RESPONSE 3610316730 WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDEVIATION_REQUEST 3626445536 WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM 3634546013
        WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE 3637406015 WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOP_RESPONSE 3640960548 WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTBOOL_REQUEST 3648279700 WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVL_RESPONSE 3669767010
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTFLOAT_REQUEST 3677599985 WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY 3690838273 WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCCOLLISIONSWITCH_REQUEST 3723914641 WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT 3732943991
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_RESETROBOT_REQUEST 3761767401 WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCCOLLISIONSWITCH_RESPONSE 3775785935 WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTDRAG_REQUEST 3775997998 WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLAI_RESPONSE 3779780052
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDAMPING_RESPONSE 3790544423 WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTBOOL_REQUEST 3824995553 WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNSCRIPT_RESPONSE 3871941986 WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOLLISIONLEVEL_RESPONSE 3879407998
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_DO_RESPONSE 3880767487 WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETWORKZONEENABLE_REQUEST 3956718404 WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOL_REQUEST 3957377878 WIRE_TYPE_DOBOT_MSGS_V4_SRV_AO_REQUEST 3975267712
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCURRENTCOMMANDID_RESPONSE 4001919069 WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID 4013926049 WIRE_TYPE_DOBOT_MSGS_V4_SRV_USER_REQUEST 4029205819 WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLESAFESKIN_RESPONSE 4062109113
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJTOOL_REQUEST 4063344593 WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSRTUCREATE_RESPONSE 4069416757 WIRE_TYPE_DOBOT_MSGS_V4_SRV_CIRCLE_RESPONSE 4096859700 WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSRTUCREATE_REQUEST 4100064879
        WIRE_TYPE_SHAPE_MSGS_MSG_PLANE 4102875366 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK 4103457345 WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPOSTCOLLISIONMODE_REQUEST 4138367817 WIRE_TYPE_DOBOT_MSGS_V4_SRV_SPEEDFACTOR_REQUEST 4143945356
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPMOVEJOG_RESPONSE 4160936769 WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNTO_RESPONSE 4185395496 WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLUSER_REQUEST 4193700834 WIRE_TYPE_DOBOT_MSGS_V4_SRV_ROBOTMODE_REQUEST 4193882979
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCELIMIT_REQUEST 4204300267 WIRE_TYPE_DOBOT_MSGS_V4_SRV_REQUESTCONTROL_RESPONSE 4205074382 WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUP_REQUEST 4212686692 WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFESKIN_RESPONSE 4214013904
        WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCE_REQUEST 4231576732 WIRE_TYPE_DOBOT_MSGS_V4_SRV_DI_RESPONSE 4249379589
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
        "dobot_msgs_v4/msg/RobotStatus" \
        "dobot_msgs_v4/msg/ToolVectorActual" \
        "dobot_msgs_v4/srv/AI_Request" \
        "dobot_msgs_v4/srv/AI_Response" \
        "dobot_msgs_v4/srv/AOInstant_Request" \
        "dobot_msgs_v4/srv/AOInstant_Response" \
        "dobot_msgs_v4/srv/AO_Request" \
        "dobot_msgs_v4/srv/AO_Response" \
        "dobot_msgs_v4/srv/AccJ_Request" \
        "dobot_msgs_v4/srv/AccJ_Response" \
        "dobot_msgs_v4/srv/AccL_Request" \
        "dobot_msgs_v4/srv/AccL_Response" \
        "dobot_msgs_v4/srv/Arc_Request" \
        "dobot_msgs_v4/srv/Arc_Response" \
        "dobot_msgs_v4/srv/BrakeControl_Request" \
        "dobot_msgs_v4/srv/BrakeControl_Response" \
        "dobot_msgs_v4/srv/CP_Request" \
        "dobot_msgs_v4/srv/CP_Response" \
        "dobot_msgs_v4/srv/CalcTool_Request" \
        "dobot_msgs_v4/srv/CalcTool_Response" \
        "dobot_msgs_v4/srv/CalcUser_Request" \
        "dobot_msgs_v4/srv/CalcUser_Response" \
        "dobot_msgs_v4/srv/CheckOddMovC_Request" \
        "dobot_msgs_v4/srv/CheckOddMovC_Response" \
        "dobot_msgs_v4/srv/CheckOddMovJ_Request" \
        "dobot_msgs_v4/srv/CheckOddMovJ_Response" \
        "dobot_msgs_v4/srv/CheckOddMovL_Request" \
        "dobot_msgs_v4/srv/CheckOddMovL_Response" \
        "dobot_msgs_v4/srv/Circle_Request" \
        "dobot_msgs_v4/srv/Circle_Response" \
        "dobot_msgs_v4/srv/ClearError_Request" \
        "dobot_msgs_v4/srv/ClearError_Response" \
        "dobot_msgs_v4/srv/Continue_Request" \
        "dobot_msgs_v4/srv/Continue_Response" \
        "dobot_msgs_v4/srv/DIGroupDEC_Request" \
        "dobot_msgs_v4/srv/DIGroupDEC_Response" \
        "dobot_msgs_v4/srv/DIGroup_Request" \
        "dobot_msgs_v4/srv/DIGroup_Response" \
        "dobot_msgs_v4/srv/DI_Request" \
        "dobot_msgs_v4/srv/DI_Response" \
        "dobot_msgs_v4/srv/DOGroupDEC_Request" \
        "dobot_msgs_v4/srv/DOGroupDEC_Response" \
        "dobot_msgs_v4/srv/DOGroup_Request" \
        "dobot_msgs_v4/srv/DOGroup_Response" \
        "dobot_msgs_v4/srv/DOInstant_Request" \
        "dobot_msgs_v4/srv/DOInstant_Response" \
        "dobot_msgs_v4/srv/DO_Request" \
        "dobot_msgs_v4/srv/DO_Response" \
        "dobot_msgs_v4/srv/DisableRobot_Request" \
        "dobot_msgs_v4/srv/DisableRobot_Response" \
        "dobot_msgs_v4/srv/DragSensivity_Request" \
        "dobot_msgs_v4/srv/DragSensivity_Response" \
        "dobot_msgs_v4/srv/EmergencyStop_Request" \
        "dobot_msgs_v4/srv/EmergencyStop_Response" \
        "dobot_msgs_v4/srv/EnableFTSensor_Request" \
        "dobot_msgs_v4/srv/EnableFTSensor_Response" \
        "dobot_msgs_v4/srv/EnableRobot_Request" \
        "dobot_msgs_v4/srv/EnableRobot_Response" \
        "dobot_msgs_v4/srv/EnableSafeSkin_Request" \
        "dobot_msgs_v4/srv/EnableSafeSkin_Response" \
        "dobot_msgs_v4/srv/EndRTOffset_Request" \
        "dobot_msgs_v4/srv/EndRTOffset_Response" \
        "dobot_msgs_v4/srv/FCCollisionSwitch_Request" \
        "dobot_msgs_v4/srv/FCCollisionSwitch_Response" \
        "dobot_msgs_v4/srv/FCForceMode_Request" \
        "dobot_msgs_v4/srv/FCForceMode_Response" \
        "dobot_msgs_v4/srv/FCOff_Request" \
        "dobot_msgs_v4/srv/FCOff_Response" \
        "dobot_msgs_v4/srv/FCSetDamping_Request" \
        "dobot_msgs_v4/srv/FCSetDamping_Response" \
        "dobot_msgs_v4/srv/FCSetDeviation_Request" \
        "dobot_msgs_v4/srv/FCSetDeviation_Response" \
        "dobot_msgs_v4/srv/FCSetForceLimit_Request" \
        "dobot_msgs_v4/srv/FCSetForceLimit_Response" \
        "dobot_msgs_v4/srv/FCSetForceSpeedLimit_Request" \
        "dobot_msgs_v4/srv/FCSetForceSpeedLimit_Response" \
        "dobot_msgs_v4/srv/FCSetForce_Request" \
        "dobot_msgs_v4/srv/FCSetForce_Response" \
        "dobot_msgs_v4/srv/FCSetMass_Request" \
        "dobot_msgs_v4/srv/FCSetMass_Response" \
        "dobot_msgs_v4/srv/FCSetStiffness_Request" \
        "dobot_msgs_v4/srv/FCSetStiffness_Response" \
        "dobot_msgs_v4/srv/ForceDriveMode_Request" \
        "dobot_msgs_v4/srv/ForceDriveMode_Response" \
        "dobot_msgs_v4/srv/ForceDriveSpeed_Request" \
        "dobot_msgs_v4/srv/ForceDriveSpeed_Response" \
        "dobot_msgs_v4/srv/GetAO_Request" \
        "dobot_msgs_v4/srv/GetAO_Response" \
        "dobot_msgs_v4/srv/GetAngle_Request" \
        "dobot_msgs_v4/srv/GetAngle_Response" \
        "dobot_msgs_v4/srv/GetCoils_Request" \
        "dobot_msgs_v4/srv/GetCoils_Response" \
        "dobot_msgs_v4/srv/GetCurrentCommandId_Request" \
        "dobot_msgs_v4/srv/GetCurrentCommandId_Response" \
        "dobot_msgs_v4/srv/GetDOGroupDEC_Request" \
        "dobot_msgs_v4/srv/GetDOGroupDEC_Response" \
        "dobot_msgs_v4/srv/GetDOGroup_Request" \
        "dobot_msgs_v4/srv/GetDOGroup_Response" \
        "dobot_msgs_v4/srv/GetDO_Request" \
        "dobot_msgs_v4/srv/GetDO_Response" \
        "dobot_msgs_v4/srv/GetErrorID_Request" \
        "dobot_msgs_v4/srv/GetErrorID_Response" \
        "dobot_msgs_v4/srv/GetError_Request" \
        "dobot_msgs_v4/srv/GetError_Response" \
        "dobot_msgs_v4/srv/GetForce_Request" \
        "dobot_msgs_v4/srv/GetForce_Response" \
        "dobot_msgs_v4/srv/GetHoldRegs_Request" \
        "dobot_msgs_v4/srv/GetHoldRegs_Response" \
        "dobot_msgs_v4/srv/GetInBits_Request" \
        "dobot_msgs_v4/srv/GetInBits_Response" \
        "dobot_msgs_v4/srv/GetInRegs_Request" \
        "dobot_msgs_v4/srv/GetInRegs_Response" \
        "dobot_msgs_v4/srv/GetInputBool_Request" \
        "dobot_msgs_v4/srv/GetInputBool_Response" \
        "dobot_msgs_v4/srv/GetInputFloat_Request" \
        "dobot_msgs_v4/srv/GetInputFloat_Response" \
        "dobot_msgs_v4/srv/GetInputInt_Request" \
        "dobot_msgs_v4/srv/GetInputInt_Response" \
        "dobot_msgs_v4/srv/GetOutputBool_Request" \
        "dobot_msgs_v4/srv/GetOutputBool_Response" \
        "dobot_msgs_v4/srv/GetOutputFloat_Request" \
        "dobot_msgs_v4/srv/GetOutputFloat_Response" \
        "dobot_msgs_v4/srv/GetOutputInt_Request" \
        "dobot_msgs_v4/srv/GetOutputInt_Response" \
        "dobot_msgs_v4/srv/GetPose_Request" \
        "dobot_msgs_v4/srv/GetPose_Response" \
        "dobot_msgs_v4/srv/GetStartPose_Request" \
        "dobot_msgs_v4/srv/GetStartPose_Response" \
        "dobot_msgs_v4/srv/GetToolDO_Request" \
        "dobot_msgs_v4/srv/GetToolDO_Response" \
        "dobot_msgs_v4/srv/InverseKin_Request" \
        "dobot_msgs_v4/srv/InverseKin_Response" \
        "dobot_msgs_v4/srv/InverseSolution_Request" \
        "dobot_msgs_v4/srv/InverseSolution_Response" \
        "dobot_msgs_v4/srv/ModbusClose_Request" \
        "dobot_msgs_v4/srv/ModbusClose_Response" \
        "dobot_msgs_v4/srv/ModbusCreate_Request" \
        "dobot_msgs_v4/srv/ModbusCreate_Response" \
        "dobot_msgs_v4/srv/ModbusRTUCreate_Request" \
        "dobot_msgs_v4/srv/ModbusRTUCreate_Response" \
        "dobot_msgs_v4/srv/MovJIO_Request" \
        "dobot_msgs_v4/srv/MovJIO_Response" \
        "dobot_msgs_v4/srv/MovJ_Request" \
        "dobot_msgs_v4/srv/MovJ_Response" \
        "dobot_msgs_v4/srv/MovLIO_Request" \
        "dobot_msgs_v4/srv/MovLIO_Response" \
        "dobot_msgs_v4/srv/MovL_Request" \
        "dobot_msgs_v4/srv/MovL_Response" \
        "dobot_msgs_v4/srv/MoveJog_Request" \
        "dobot_msgs_v4/srv/MoveJog_Response" \
        "dobot_msgs_v4/srv/Pause_Request" \
        "dobot_msgs_v4/srv/Pause_Response" \
        "dobot_msgs_v4/srv/PositiveKin_Request" \
        "dobot_msgs_v4/srv/PositiveKin_Response" \
        "dobot_msgs_v4/srv/PowerOn_Request" \
        "dobot_msgs_v4/srv/PowerOn_Response" \
        "dobot_msgs_v4/srv/RelJointMovJ_Request" \
        "dobot_msgs_v4/srv/RelJointMovJ_Response" \
        "dobot_msgs_v4/srv/RelMovJTool_Request" \
        "dobot_msgs_v4/srv/RelMovJTool_Response" \
        "dobot_msgs_v4/srv/RelMovJUser_Request" \
        "dobot_msgs_v4/srv/RelMovJUser_Response" \
        "dobot_msgs_v4/srv/RelMovLTool_Request" \
        "dobot_msgs_v4/srv/RelMovLTool_Response" \
        "dobot_msgs_v4/srv/RelMovLUser_Request" \
        "dobot_msgs_v4/srv/RelMovLUser_Response" \
        "dobot_msgs_v4/srv/RequestControl_Request" \
        "dobot_msgs_v4/srv/RequestControl_Response" \
        "dobot_msgs_v4/srv/ResetRobot_Request" \
        "dobot_msgs_v4/srv/ResetRobot_Response" \
        "dobot_msgs_v4/srv/RobotMode_Request" \
        "dobot_msgs_v4/srv/RobotMode_Response" \
        "dobot_msgs_v4/srv/RunScript_Request" \
        "dobot_msgs_v4/srv/RunScript_Response" \
        "dobot_msgs_v4/srv/RunTo_Request" \
        "dobot_msgs_v4/srv/RunTo_Response" \
        "dobot_msgs_v4/srv/ServoJ_Request" \
        "dobot_msgs_v4/srv/ServoJ_Response" \
        "dobot_msgs_v4/srv/ServoP_Request" \
        "dobot_msgs_v4/srv/ServoP_Response" \
        "dobot_msgs_v4/srv/SetBackDistance_Request" \
        "dobot_msgs_v4/srv/SetBackDistance_Response" \
        "dobot_msgs_v4/srv/SetCoils_Request" \
        "dobot_msgs_v4/srv/SetCoils_Response" \
        "dobot_msgs_v4/srv/SetCollisionLevel_Request" \
        "dobot_msgs_v4/srv/SetCollisionLevel_Response" \
        "dobot_msgs_v4/srv/SetFCCollision_Request" \
        "dobot_msgs_v4/srv/SetFCCollision_Response" \
        "dobot_msgs_v4/srv/SetHoldRegs_Request" \
        "dobot_msgs_v4/srv/SetHoldRegs_Response" \
        "dobot_msgs_v4/srv/SetOutputBool_Request" \
        "dobot_msgs_v4/srv/SetOutputBool_Response" \
        "dobot_msgs_v4/srv/SetOutputFloat_Request" \
        "dobot_msgs_v4/srv/SetOutputFloat_Response" \
        "dobot_msgs_v4/srv/SetOutputInt_Request" \
        "dobot_msgs_v4/srv/SetOutputInt_Response" \
        "dobot_msgs_v4/srv/SetPayload_Request" \
        "dobot_msgs_v4/srv/SetPayload_Response" \
        "dobot_msgs_v4/srv/SetPostCollisionMode_Request" \
        "dobot_msgs_v4/srv/SetPostCollisionMode_Response" \
        "dobot_msgs_v4/srv/SetSafeSkin_Request" \
        "dobot_msgs_v4/srv/SetSafeSkin_Response" \
        "dobot_msgs_v4/srv/SetSafeWallEnable_Request" \
        "dobot_msgs_v4/srv/SetSafeWallEnable_Response" \
        "dobot_msgs_v4/srv/SetTool485_Request" \
        "dobot_msgs_v4/srv/SetTool485_Response" \
        "dobot_msgs_v4/srv/SetToolMode_Request" \
        "dobot_msgs_v4/srv/SetToolMode_Response" \
        "dobot_msgs_v4/srv/SetToolPower_Request" \
        "dobot_msgs_v4/srv/SetToolPower_Response" \
        "dobot_msgs_v4/srv/SetTool_Request" \
        "dobot_msgs_v4/srv/SetTool_Response" \
        "dobot_msgs_v4/srv/SetUser_Request" \
        "dobot_msgs_v4/srv/SetUser_Response" \
        "dobot_msgs_v4/srv/SetWorkZoneEnable_Request" \
        "dobot_msgs_v4/srv/SetWorkZoneEnable_Response" \
        "dobot_msgs_v4/srv/SixForceHome_Request" \
        "dobot_msgs_v4/srv/SixForceHome_Response" \
        "dobot_msgs_v4/srv/SpeedFactor_Request" \
        "dobot_msgs_v4/srv/SpeedFactor_Response" \
        "dobot_msgs_v4/srv/StartDrag_Request" \
        "dobot_msgs_v4/srv/StartDrag_Response" \
        "dobot_msgs_v4/srv/StartPath_Request" \
        "dobot_msgs_v4/srv/StartPath_Response" \
        "dobot_msgs_v4/srv/StartRTOffset_Request" \
        "dobot_msgs_v4/srv/StartRTOffset_Response" \
        "dobot_msgs_v4/srv/StopDrag_Request" \
        "dobot_msgs_v4/srv/StopDrag_Response" \
        "dobot_msgs_v4/srv/StopMoveJog_Request" \
        "dobot_msgs_v4/srv/StopMoveJog_Response" \
        "dobot_msgs_v4/srv/Stop_Request" \
        "dobot_msgs_v4/srv/Stop_Response" \
        "dobot_msgs_v4/srv/TcpDashboard_Request" \
        "dobot_msgs_v4/srv/TcpDashboard_Response" \
        "dobot_msgs_v4/srv/ToolAI_Request" \
        "dobot_msgs_v4/srv/ToolAI_Response" \
        "dobot_msgs_v4/srv/ToolDI_Request" \
        "dobot_msgs_v4/srv/ToolDI_Response" \
        "dobot_msgs_v4/srv/ToolDOInstant_Request" \
        "dobot_msgs_v4/srv/ToolDOInstant_Response" \
        "dobot_msgs_v4/srv/ToolDO_Request" \
        "dobot_msgs_v4/srv/ToolDO_Response" \
        "dobot_msgs_v4/srv/Tool_Request" \
        "dobot_msgs_v4/srv/Tool_Response" \
        "dobot_msgs_v4/srv/User_Request" \
        "dobot_msgs_v4/srv/User_Response" \
        "dobot_msgs_v4/srv/VelJ_Request" \
        "dobot_msgs_v4/srv/VelJ_Response" \
        "dobot_msgs_v4/srv/VelL_Request" \
        "dobot_msgs_v4/srv/VelL_Response" \
        "geometry_msgs/msg/Point" \
        "geometry_msgs/msg/Point32" \
        "geometry_msgs/msg/Polygon" \
        "geometry_msgs/msg/Pose" \
        "geometry_msgs/msg/Quaternion" \
        "geometry_msgs/msg/Transform" \
        "geometry_msgs/msg/Twist" \
        "geometry_msgs/msg/Vector3" \
        "geometry_msgs/msg/Wrench" \
        "moveit_msgs/msg/AttachedCollisionObject" \
        "moveit_msgs/msg/CollisionObject" \
        "moveit_msgs/msg/DisplayTrajectory" \
        "moveit_msgs/msg/RobotState" \
        "moveit_msgs/msg/RobotTrajectory" \
        "object_recognition_msgs/msg/ObjectType" \
        "sensor_msgs/msg/JointState" \
        "sensor_msgs/msg/MultiDOFJointState" \
        "shape_msgs/msg/Mesh" \
        "shape_msgs/msg/MeshTriangle" \
        "shape_msgs/msg/Plane" \
        "shape_msgs/msg/SolidPrimitive" \
        "std_msgs/msg/Header" \
        "trajectory_msgs/msg/JointTrajectory" \
        "trajectory_msgs/msg/JointTrajectoryPoint" \
        "trajectory_msgs/msg/MultiDOFJointTrajectory" \
        "trajectory_msgs/msg/MultiDOFJointTrajectoryPoint" \
        "unique_identifier_msgs/msg/UUID" \
    ]
    variable routes [list \
        "/amr/state" \
        "/emergency/state" \
        "/hands/state" \
        "/lower/state" \
        "/main/nodes/state" \
        "/posctl/state" \
        "/algs/GetFsmId" \
        "/algs/ReloadArmSkillsData" \
        "/algs/SendActionMapping" \
        "/algs/SetControlMode" \
        "/algs/SetFsmId" \
        "/algs/SetVel" \
        "/algs/executeAction" \
        "/gcontrol/AMRNavigateToTag" \
        "/amr/cmd" \
        "/clear/errors" \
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
        CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_ADD 0
        CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_APPEND 2
        CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_MOVE 3
        CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_REMOVE 1
        CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX 1
        CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_X 0
        CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_Y 1
        CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_Z 2
        CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE 4
        CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE_HEIGHT 0
        CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE_RADIUS 1
        CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER 3
        CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER_HEIGHT 0
        CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER_RADIUS 1
        CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_PRISM 5
        CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_PRISM_HEIGHT 0
        CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_SPHERE 2
        CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_SPHERE_RADIUS 0
    }
    array set rt_operations {
    }
    array set route_roles {
        "/amr/state" feedback
        "/emergency/state" feedback
        "/hands/state" feedback
        "/lower/state" feedback
        "/main/nodes/state" feedback
        "/posctl/state" feedback
        "/algs/GetFsmId" command
        "/algs/ReloadArmSkillsData" command
        "/algs/SendActionMapping" command
        "/algs/SetControlMode" command
        "/algs/SetFsmId" command
        "/algs/SetVel" command
        "/algs/executeAction" command
        "/gcontrol/AMRNavigateToTag" command
        "/amr/cmd" command
        "/clear/errors" command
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
        if {$transport ne ""} { return [uplevel #0 [list $transport "dobot.version"]] }
        return $default_version
    }
    proc profile {{transport {}}} {
        variable has_profile; variable default_profile_id
        if {!$has_profile} { return 0 }
        if {$transport ne ""} { return [uplevel #0 [list $transport "dobot.profile"]] }
        return $default_profile_id
    }
    proc encode_wire {tid payload {big 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "dobot.wire.encode" $tid $big $mem $payload]] }
        return [list 0 $payload]
    }
    proc decode_wire {tid wire {rmw 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "dobot.wire.decode" $tid $rmw $mem $wire]] }
        return [list 0 $wire]
    }
    proc feedback_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "dobot.feedback.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc feedback_take {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "dobot.feedback.take" $cap $mem $req]] }
        return [list 0 {}]
    }
    proc command_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "dobot.command.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc command_result {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "dobot.command.result" $cap $mem $req]] }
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
    variable domain_control_hz 250
    variable domain_records [list DobotDashboardModeCmd DobotMovJServoCmd DobotToolIoCmd DobotRealtimeTelemetry]
    variable domain_subsystems [list DobotDashboardClient DobotMotionMoveClient DobotToolIoGripperClient DobotRealtimeTelemetryClient]
    array set domain_enums {
        DOBOT_MODE_INIT 1
        DOBOT_MODE_BRAKE_OPEN 2
        DOBOT_MODE_POWEROFF 3
        DOBOT_MODE_DISABLED 4
        DOBOT_MODE_ENABLE 5
        DOBOT_MODE_RUNNING 7
        DOBOT_MODE_ERROR 9
        DOBOT_SERVOJ_READY 1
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
    proc dobot_dashboard_mode_cmd_sample {} { return [dict create dashboard_op_code 5 speed_factor_pct 60 payload_g 1500 user_frame_idx 0 clear_alarm_bit 1] }
    proc dobot_dashboard_mode_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r dashboard_op_code] || ![is_int_in [dict get $r dashboard_op_code] 1 11]} { return 0 }
        if {![dict exists $r speed_factor_pct] || ![is_int_in [dict get $r speed_factor_pct] 1 100]} { return 0 }
        if {![dict exists $r payload_g] || ![is_int_in [dict get $r payload_g] 0 20000]} { return 0 }
        if {![dict exists $r user_frame_idx] || ![is_int_in [dict get $r user_frame_idx] 0 9]} { return 0 }
        if {![dict exists $r clear_alarm_bit] || ![is_int_in [dict get $r clear_alarm_bit] 0 1]} { return 0 }
        return 1
    }
    proc dobot_dashboard_mode_cmd_encode {r} {
        if {![dobot_dashboard_mode_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464993793]
        foreach _wb [write_i32_le [dict get $r dashboard_op_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r speed_factor_pct]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r payload_g]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r user_frame_idx]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r clear_alarm_bit]] { lappend out $_wb }
        return $out
    }
    proc dobot_dashboard_mode_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464993793} { return {} }
        set r [dict create dashboard_op_code [read_i32_le $b 4] speed_factor_pct [read_i32_le $b 8] payload_g [read_i32_le $b 12] user_frame_idx [read_i32_le $b 16] clear_alarm_bit [read_i32_le $b 20]]
        if {[dobot_dashboard_mode_cmd_validate $r]} { return $r }; return {}
    }
    proc dobot_mov_j_servo_cmd_sample {} { return [dict create motion_cmd_code 1 axis_index 1 target_mdeg 30000 vel_ratio_pct 50 acc_ratio_pct 45] }
    proc dobot_mov_j_servo_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r motion_cmd_code] || ![is_int_in [dict get $r motion_cmd_code] 0 5]} { return 0 }
        if {![dict exists $r axis_index] || ![is_int_in [dict get $r axis_index] 0 5]} { return 0 }
        if {![dict exists $r target_mdeg] || ![is_int_in [dict get $r target_mdeg] -360000 360000]} { return 0 }
        if {![dict exists $r vel_ratio_pct] || ![is_int_in [dict get $r vel_ratio_pct] 1 100]} { return 0 }
        if {![dict exists $r acc_ratio_pct] || ![is_int_in [dict get $r acc_ratio_pct] 1 100]} { return 0 }
        return 1
    }
    proc dobot_mov_j_servo_cmd_encode {r} {
        if {![dobot_mov_j_servo_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464993794]
        foreach _wb [write_i32_le [dict get $r motion_cmd_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r axis_index]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r target_mdeg]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r vel_ratio_pct]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r acc_ratio_pct]] { lappend out $_wb }
        return $out
    }
    proc dobot_mov_j_servo_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464993794} { return {} }
        set r [dict create motion_cmd_code [read_i32_le $b 4] axis_index [read_i32_le $b 8] target_mdeg [read_i32_le $b 12] vel_ratio_pct [read_i32_le $b 16] acc_ratio_pct [read_i32_le $b 20]]
        if {[dobot_mov_j_servo_cmd_validate $r]} { return $r }; return {}
    }
    proc dobot_tool_io_cmd_sample {} { return [dict create tool_do_idx 1 tool_do_state 1 tool_ao_mv 5000 collision_lvl 3 suction_enable_bit 1] }
    proc dobot_tool_io_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r tool_do_idx] || ![is_int_in [dict get $r tool_do_idx] 0 15]} { return 0 }
        if {![dict exists $r tool_do_state] || ![is_int_in [dict get $r tool_do_state] 0 1]} { return 0 }
        if {![dict exists $r tool_ao_mv] || ![is_int_in [dict get $r tool_ao_mv] 0 10000]} { return 0 }
        if {![dict exists $r collision_lvl] || ![is_int_in [dict get $r collision_lvl] 0 5]} { return 0 }
        if {![dict exists $r suction_enable_bit] || ![is_int_in [dict get $r suction_enable_bit] 0 1]} { return 0 }
        return 1
    }
    proc dobot_tool_io_cmd_encode {r} {
        if {![dobot_tool_io_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464993795]
        foreach _wb [write_i32_le [dict get $r tool_do_idx]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r tool_do_state]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r tool_ao_mv]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r collision_lvl]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r suction_enable_bit]] { lappend out $_wb }
        return $out
    }
    proc dobot_tool_io_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464993795} { return {} }
        set r [dict create tool_do_idx [read_i32_le $b 4] tool_do_state [read_i32_le $b 8] tool_ao_mv [read_i32_le $b 12] collision_lvl [read_i32_le $b 16] suction_enable_bit [read_i32_le $b 20]]
        if {[dobot_tool_io_cmd_validate $r]} { return $r }; return {}
    }
    proc dobot_realtime_telemetry_sample {} { return [dict create robot_mode_code 5 error_status_flag 0 speed_scaling_pct 60 actual_q_mdeg 29980 tool_di_mask 3] }
    proc dobot_realtime_telemetry_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r robot_mode_code] || ![is_int_in [dict get $r robot_mode_code] 1 11]} { return 0 }
        if {![dict exists $r error_status_flag] || ![is_int_in [dict get $r error_status_flag] 0 1]} { return 0 }
        if {![dict exists $r speed_scaling_pct] || ![is_int_in [dict get $r speed_scaling_pct] 0 100]} { return 0 }
        if {![dict exists $r actual_q_mdeg] || ![is_int_in [dict get $r actual_q_mdeg] -360000 360000]} { return 0 }
        if {![dict exists $r tool_di_mask] || ![is_int_in [dict get $r tool_di_mask] 0 255]} { return 0 }
        return 1
    }
    proc dobot_realtime_telemetry_encode {r} {
        if {![dobot_realtime_telemetry_validate $r]} { return {} }
        set out [write_i32_le 1464993796]
        foreach _wb [write_i32_le [dict get $r robot_mode_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r error_status_flag]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r speed_scaling_pct]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r actual_q_mdeg]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r tool_di_mask]] { lappend out $_wb }
        return $out
    }
    proc dobot_realtime_telemetry_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464993796} { return {} }
        set r [dict create robot_mode_code [read_i32_le $b 4] error_status_flag [read_i32_le $b 8] speed_scaling_pct [read_i32_le $b 12] actual_q_mdeg [read_i32_le $b 16] tool_di_mask [read_i32_le $b 20]]
        if {[dobot_realtime_telemetry_validate $r]} { return $r }; return {}
    }
    variable _dobot_dashboard_client_seq 1
    proc dobot_dashboard_client_enable_and_clear_error {cmd {cap 0} {mem 0} {transport {}}} {
        variable _dobot_dashboard_client_seq
        set wire [dobot_dashboard_mode_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_dobot_dashboard_client_seq; incr _dobot_dashboard_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _dobot_motion_move_client_seq 1
    proc dobot_motion_move_client_send_mov_j_or_servo_j {cmd {cap 0} {mem 0} {transport {}}} {
        variable _dobot_motion_move_client_seq
        set wire [dobot_mov_j_servo_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_dobot_motion_move_client_seq; incr _dobot_motion_move_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _dobot_tool_io_gripper_client_seq 1
    proc dobot_tool_io_gripper_client_set_tool_digital_output {cmd {cap 0} {mem 0} {transport {}}} {
        variable _dobot_tool_io_gripper_client_seq
        set wire [dobot_tool_io_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_dobot_tool_io_gripper_client_seq; incr _dobot_tool_io_gripper_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _dobot_realtime_telemetry_client_seq 1
    proc dobot_realtime_telemetry_client_read_robot_status_packet {cmd {cap 0} {mem 0} {transport {}}} {
        variable _dobot_realtime_telemetry_client_seq
        set wire [dobot_realtime_telemetry_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_dobot_realtime_telemetry_client_seq; incr _dobot_realtime_telemetry_client_seq
        return [submit_feedback_seq $seq $wire $cap $mem $transport]
    }
    variable mujoco_submit_bytes 288
    variable mujoco_result_bytes 40
    variable mujoco_status_out_of_range 13
    variable mujoco_nq 6
    variable mujoco_nv 6
    variable mujoco_nu 0
    variable mujoco_direct_steps 128
    variable native_method_chunks [list \
        ",DobotDashboard::EnableRobot,DobotDashboard::DisableRobot,DobotDashboard::ClearError,DobotDashboard::ResetRobot,DobotDashboard::SpeedFactor,DobotDashboard::SetPayload,DobotDashboard::EmergencyStop,DobotDashboard::RobotMode,DobotMotion::MovJ,DobotMotion::MovL,DobotMotion::ServoJ,DobotMotion::ServoP,DobotMotion::Sync,DobotIO::ToolDO,DobotIO::DO,DobotFeed::GetFeedBackStatus," \
    ]
    variable native_group_chunks [list \
        ",dobot_msgs_v4,dobot_tcp4,dobot_tcp6," \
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
