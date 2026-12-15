/** Self-contained Wasm64/WasmMTE platform bindings, ObservationRecord, DriverEnvelope, and RobotClient for dobot. */

export const EXTENSION_MODULE: string = "uwvm_ros_v2.platform_extension.dobot.v1";
export const DEFAULT_VERSION: u32 = 263685;
export const DEFAULT_PROFILE_ID: u32 = 1184024337;
export const HAS_PROFILE: bool = true;
export const HAS_RT: bool = false;
export const BIG_ENDIAN_CDR_FLAG: u64 = (<u64>1) << 32;
export const RMW_BUFFER_FLAG: u64 = (<u64>1) << 33;
export const PROFILE_COUNT: i32 = 14;
export const WIRE_TYPE_COUNT: i32 = 294;
export const OFFICIAL_RECORD_COUNT: i32 = 294;
export const OFFICIAL_CONSTANT_COUNT: i32 = 40;
export const ROUTE_COUNT: i32 = 1206;
export const ROUTE_SAMPLE_COUNT: i32 = 16;
export const FEEDBACK_ROUTE_COUNT: i32 = 72;
export const COMMAND_ROUTE_COUNT: i32 = 1134;
export const RT_OP_COUNT: i32 = 0;
export const NATIVE_METHOD_COUNT: i32 = 16;
export const PROFILE_ATOM_SDK_0_0_0: u32 = 1904563625;
export const PROFILE_ATOM_0_0_0: u32 = 2995682040;
export const PROFILE_M1PRO_1_0_0: u32 = 2937013493;
export const PROFILE_MAGICIAN_0_0_0: u32 = 3043431004;
export const PROFILE_MG400_1_0_0: u32 = 1144540664;
export const PROFILE_ROS1_V3_1_0_0: u32 = 1268151081;
export const PROFILE_ROS1_V4_1_0_0: u32 = 2738483588;
export const PROFILE_ROS2_V3_0_0_0: u32 = 570730689;
export const PROFILE_ROS2_V4_SDK_4_6_5: u32 = 200654840;
export const PROFILE_ROS2_V4_4_6_5: u32 = 1184024337;
export const PROFILE_TCP4_1_0_0: u32 = 29948543;
export const PROFILE_TCP6_V3_1_0_0: u32 = 928681657;
export const PROFILE_TCP6_V4_4_6_5: u32 = 203463102;
export const PROFILE_VISION_0_0_0: u32 = 1097253777;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DO_REQUEST: u32 = 9043073;
export const WIRE_TYPE_SENSOR_MSGS_MSG_MULTIDOFJOINTSTATE: u32 = 28441470;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNSCRIPT_REQUEST: u32 = 32177694;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINREGS_REQUEST: u32 = 48299780;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCE_RESPONSE: u32 = 55283760;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOILS_RESPONSE: u32 = 61836880;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CIRCLE_REQUEST: u32 = 63733464;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DI_REQUEST: u32 = 69891711;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTINT_REQUEST: u32 = 78753926;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELJOINTMOVJ_REQUEST: u32 = 80366653;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOJ_REQUEST: u32 = 81295057;
export const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS: u32 = 120001644;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCOILS_REQUEST: u32 = 144369512;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_AI_REQUEST: u32 = 172943906;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT: u32 = 190631043;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ARC_REQUEST: u32 = 192690684;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOP_REQUEST: u32 = 195063432;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVJ_RESPONSE: u32 = 217152823;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTINT_RESPONSE: u32 = 272336390;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CONTINUE_RESPONSE: u32 = 291894339;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_EMERGENCYSTOP_REQUEST: u32 = 306691645;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJ_RESPONSE: u32 = 307830680;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: u32 = 330273489;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCL_RESPONSE: u32 = 335992133;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTPATH_RESPONSE: u32 = 355208381;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLUSER_RESPONSE: u32 = 378281934;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETPOSE_REQUEST: u32 = 387314565;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETBACKDISTANCE_REQUEST: u32 = 388774708;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETUSER_RESPONSE: u32 = 407189145;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLTOOL_REQUEST: u32 = 431419619;
export const WIRE_TYPE_OBJECT_RECOGNITION_MSGS_MSG_OBJECTTYPE: u32 = 457600839;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETMASS_REQUEST: u32 = 477373489;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOJ_RESPONSE: u32 = 522320911;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELL_RESPONSE: u32 = 531008595;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJIO_REQUEST: u32 = 539761604;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTFLOAT_RESPONSE: u32 = 553559182;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CP_RESPONSE: u32 = 565522125;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_POWERON_RESPONSE: u32 = 570664824;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETAO_RESPONSE: u32 = 576706944;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFESKIN_REQUEST: u32 = 595472316;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETANGLE_RESPONSE: u32 = 596949737;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCOILS_RESPONSE: u32 = 610203524;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SIXFORCEHOME_REQUEST: u32 = 617552712;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERRORID_REQUEST: u32 = 621259579;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLMODE_RESPONSE: u32 = 622616391;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETTOOLDO_RESPONSE: u32 = 631505717;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTBOOL_REQUEST: u32 = 633691301;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTINT_REQUEST: u32 = 654381005;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ROBOTMODE_RESPONSE: u32 = 660950545;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_USER_RESPONSE: u32 = 669448377;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCURRENTCOMMANDID_REQUEST: u32 = 673189959;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE: u32 = 674125851;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTPATH_REQUEST: u32 = 717149479;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFEWALLENABLE_REQUEST: u32 = 724304046;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_AOINSTANT_RESPONSE: u32 = 748835491;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVJ_REQUEST: u32 = 749372105;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_PAUSE_REQUEST: u32 = 788419742;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_BRAKECONTROL_REQUEST: u32 = 791894204;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOL_RESPONSE: u32 = 824773546;
export const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE: u32 = 856739846;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPAYLOAD_RESPONSE: u32 = 863656534;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLPOWER_RESPONSE: u32 = 881352601;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOP_REQUEST: u32 = 887424747;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLAI_REQUEST: u32 = 897404920;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDOINSTANT_RESPONSE: u32 = 898549084;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCJ_RESPONSE: u32 = 970398271;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TCPDASHBOARD_RESPONSE: u32 = 1001678167;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCUSER_RESPONSE: u32 = 1044055650;
export const WIRE_TYPE_STD_MSGS_MSG_HEADER: u32 = 1051438685;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCL_REQUEST: u32 = 1053991615;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST: u32 = 1082430533;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUPDEC_RESPONSE: u32 = 1086332206;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINBITS_RESPONSE: u32 = 1094423857;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUPDEC_REQUEST: u32 = 1100001144;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCOFF_RESPONSE: u32 = 1112379804;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDAMPING_REQUEST: u32 = 1122697913;
export const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE: u32 = 1127843338;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEFTSENSOR_RESPONSE: u32 = 1157711681;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTFLOAT_REQUEST: u32 = 1186745506;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETHOLDREGS_RESPONSE: u32 = 1190505230;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL485_RESPONSE: u32 = 1211896151;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTFLOAT_REQUEST: u32 = 1215205333;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTINT_RESPONSE: u32 = 1241001267;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELJOINTMOVJ_RESPONSE: u32 = 1245612131;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSEKIN_RESPONSE: u32 = 1249941950;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDI_RESPONSE: u32 = 1262288411;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCREATE_REQUEST: u32 = 1274269094;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETFCCOLLISION_REQUEST: u32 = 1325792849;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCUSER_REQUEST: u32 = 1336031518;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPDRAG_RESPONSE: u32 = 1344260786;
export const WIRE_TYPE_MOVEIT_MSGS_MSG_COLLISIONOBJECT: u32 = 1358257962;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPDRAG_REQUEST: u32 = 1378552686;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVEMODE_RESPONSE: u32 = 1383486770;
export const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE: u32 = 1385888647;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE: u32 = 1403995258;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TCPDASHBOARD_REQUEST: u32 = 1440058985;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETHOLDREGS_REQUEST: u32 = 1460091938;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINBITS_REQUEST: u32 = 1465285635;
export const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY: u32 = 1468727807;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVEJOG_REQUEST: u32 = 1475307339;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SPEEDFACTOR_RESPONSE: u32 = 1478768800;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUPDEC_REQUEST: u32 = 1512921026;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUP_REQUEST: u32 = 1520258264;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_AOINSTANT_REQUEST: u32 = 1526631293;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_PAUSE_RESPONSE: u32 = 1547325666;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLMODE_REQUEST: u32 = 1567373401;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT: u32 = 1571244019;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DRAGSENSIVITY_RESPONSE: u32 = 1574980082;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCFORCEMODE_RESPONSE: u32 = 1584015239;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOILS_REQUEST: u32 = 1602959164;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUP_RESPONSE: u32 = 1613852214;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERRORID_RESPONSE: u32 = 1656648377;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUPDEC_RESPONSE: u32 = 1659579408;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTFLOAT_RESPONSE: u32 = 1661069995;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32: u32 = 1666071670;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUPDEC_RESPONSE: u32 = 1674196052;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDO_REQUEST: u32 = 1689337323;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETFCCOLLISION_RESPONSE: u32 = 1691241103;
export const WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTSTATE: u32 = 1706268826;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_POSITIVEKIN_RESPONSE: u32 = 1708474781;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJUSER_RESPONSE: u32 = 1724298780;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL_REQUEST: u32 = 1726949814;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCJ_REQUEST: u32 = 1730998721;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCLOSE_REQUEST: u32 = 1741538374;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETPOSE_RESPONSE: u32 = 1765842779;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETSTARTPOSE_REQUEST: u32 = 1766476325;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_BRAKECONTROL_RESPONSE: u32 = 1767656144;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVLIO_RESPONSE: u32 = 1768452774;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETSTIFFNESS_REQUEST: u32 = 1816824210;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOINSTANT_REQUEST: u32 = 1820942438;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELL_REQUEST: u32 = 1884994413;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVC_RESPONSE: u32 = 1909381618;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINREGS_RESPONSE: u32 = 1938841576;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CONTINUE_REQUEST: u32 = 1952075933;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDO_RESPONSE: u32 = 1990999323;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVL_REQUEST: u32 = 2027839431;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENDRTOFFSET_RESPONSE: u32 = 2048151568;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJIO_RESPONSE: u32 = 2056258728;
export const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT: u32 = 2062206021;
export const WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION: u32 = 2076999440;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST: u32 = 2078656193;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTRTOFFSET_RESPONSE: u32 = 2097204487;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEROBOT_RESPONSE: u32 = 2097344339;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTINT_RESPONSE: u32 = 2115233882;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETHOLDREGS_REQUEST: u32 = 2149806870;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_AI_RESPONSE: u32 = 2160891150;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCLOSE_RESPONSE: u32 = 2170570010;
export const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY: u32 = 2170580265;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_POWERON_REQUEST: u32 = 2172559764;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOP_RESPONSE: u32 = 2197258601;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPAYLOAD_REQUEST: u32 = 2212243130;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDI_REQUEST: u32 = 2256213573;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_EMERGENCYSTOP_RESPONSE: u32 = 2260270691;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENDRTOFFSET_REQUEST: u32 = 2268780028;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUP_REQUEST: u32 = 2285739546;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH: u32 = 2294980202;
export const WIRE_TYPE_DOBOT_MSGS_V4_MSG_TOOLVECTORACTUAL: u32 = 2310183869;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVL_RESPONSE: u32 = 2317326045;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETSTARTPOSE_RESPONSE: u32 = 2321442939;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPOSTCOLLISIONMODE_RESPONSE: u32 = 2330308279;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTINT_REQUEST: u32 = 2338105386;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSESOLUTION_REQUEST: u32 = 2338118335;
export const WIRE_TYPE_SHAPE_MSGS_MSG_MESH: u32 = 2377203833;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERROR_RESPONSE: u32 = 2433970742;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSESOLUTION_RESPONSE: u32 = 2442984773;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDOINSTANT_REQUEST: u32 = 2449005200;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETTOOLDO_REQUEST: u32 = 2450281071;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RESETROBOT_RESPONSE: u32 = 2494782935;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CLEARERROR_REQUEST: u32 = 2499307893;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DRAGSENSIVITY_REQUEST: u32 = 2499772590;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETWORKZONEENABLE_RESPONSE: u32 = 2552830760;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSEKIN_REQUEST: u32 = 2564378642;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETFORCE_RESPONSE: u32 = 2564527705;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTBOOL_RESPONSE: u32 = 2580312184;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELJ_REQUEST: u32 = 2586170131;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERROR_REQUEST: u32 = 2586184218;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTFLOAT_RESPONSE: u32 = 2593188527;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTRTOFFSET_REQUEST: u32 = 2639549209;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTDRAG_RESPONSE: u32 = 2645227634;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPMOVEJOG_REQUEST: u32 = 2658292627;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLTOOL_RESPONSE: u32 = 2659155601;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUP_RESPONSE: u32 = 2665834548;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLPOWER_REQUEST: u32 = 2667727771;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVEMODE_REQUEST: u32 = 2673534702;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEFTSENSOR_REQUEST: u32 = 2704127891;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL: u32 = 2709551861;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL_RESPONSE: u32 = 2719163274;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST: u32 = 2728878210;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_REQUESTCONTROL_REQUEST: u32 = 2743120866;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUPDEC_REQUEST: u32 = 2747402748;
export const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: u32 = 2749373673;
export const WIRE_TYPE_MOVEIT_MSGS_MSG_ATTACHEDCOLLISIONOBJECT: u32 = 2766414990;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOLLISIONLEVEL_REQUEST: u32 = 2772469970;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETSTIFFNESS_RESPONSE: u32 = 2780700222;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETBACKDISTANCE_RESPONSE: u32 = 2806212504;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CP_REQUEST: u32 = 2808828535;
export const WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE: u32 = 2818941008;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUP_RESPONSE: u32 = 2834269640;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETFORCE_REQUEST: u32 = 2858169947;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SIXFORCEHOME_RESPONSE: u32 = 2861265636;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ARC_RESPONSE: u32 = 2902768656;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETUSER_REQUEST: u32 = 2943645851;
export const WIRE_TYPE_MOVEIT_MSGS_MSG_DISPLAYTRAJECTORY: u32 = 2960653970;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DISABLEROBOT_REQUEST: u32 = 2967690644;
export const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST: u32 = 2975255862;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDEVIATION_RESPONSE: u32 = 2980966252;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVESPEED_RESPONSE: u32 = 3004001984;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELJ_RESPONSE: u32 = 3012858305;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVEJOG_RESPONSE: u32 = 3044920649;
export const WIRE_TYPE_SHAPE_MSGS_MSG_MESHTRIANGLE: u32 = 3059935537;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_POSITIVEKIN_REQUEST: u32 = 3086772871;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNTO_REQUEST: u32 = 3086855492;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCFORCEMODE_REQUEST: u32 = 3123191449;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CLEARERROR_RESPONSE: u32 = 3138216395;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCELIMIT_RESPONSE: u32 = 3163264105;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DISABLEROBOT_RESPONSE: u32 = 3180829560;
export const WIRE_TYPE_SHAPE_MSGS_MSG_SOLIDPRIMITIVE: u32 = 3186201064;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVESPEED_REQUEST: u32 = 3201024812;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTBOOL_RESPONSE: u32 = 3223095291;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTBOOL_RESPONSE: u32 = 3242965471;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETANGLE_REQUEST: u32 = 3244087147;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDO_RESPONSE: u32 = 3245479529;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETAO_REQUEST: u32 = 3248632812;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCOFF_REQUEST: u32 = 3249660112;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCESPEEDLIMIT_RESPONSE: u32 = 3251624470;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJTOOL_RESPONSE: u32 = 3265482511;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJUSER_REQUEST: u32 = 3267164752;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCTOOL_RESPONSE: u32 = 3278885493;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDO_REQUEST: u32 = 3281140549;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVC_REQUEST: u32 = 3299913902;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLESAFESKIN_REQUEST: u32 = 3302257723;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL485_REQUEST: u32 = 3316298345;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFEWALLENABLE_RESPONSE: u32 = 3320695282;
export const WIRE_TYPE_DOBOT_MSGS_V4_MSG_ROBOTSTATUS: u32 = 3359732348;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVLIO_REQUEST: u32 = 3387583818;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCTOOL_REQUEST: u32 = 3397373359;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVL_REQUEST: u32 = 3452729374;
export const WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTTRAJECTORY: u32 = 3463828636;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_AO_RESPONSE: u32 = 3474546060;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETMASS_RESPONSE: u32 = 3488061935;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE: u32 = 3490289368;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCREATE_RESPONSE: u32 = 3501400826;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON: u32 = 3525738587;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJ_REQUEST: u32 = 3526533940;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: u32 = 3542516987;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEROBOT_REQUEST: u32 = 3583421549;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETHOLDREGS_RESPONSE: u32 = 3591787882;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCESPEEDLIMIT_REQUEST: u32 = 3603617658;
export const WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO: u32 = 3610239674;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOINSTANT_RESPONSE: u32 = 3610316730;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDEVIATION_REQUEST: u32 = 3626445536;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM: u32 = 3634546013;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE: u32 = 3637406015;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOP_RESPONSE: u32 = 3640960548;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTBOOL_REQUEST: u32 = 3648279700;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVL_RESPONSE: u32 = 3669767010;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTFLOAT_REQUEST: u32 = 3677599985;
export const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY: u32 = 3690838273;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCCOLLISIONSWITCH_REQUEST: u32 = 3723914641;
export const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT: u32 = 3732943991;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RESETROBOT_REQUEST: u32 = 3761767401;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCCOLLISIONSWITCH_RESPONSE: u32 = 3775785935;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTDRAG_REQUEST: u32 = 3775997998;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLAI_RESPONSE: u32 = 3779780052;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDAMPING_RESPONSE: u32 = 3790544423;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTBOOL_REQUEST: u32 = 3824995553;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNSCRIPT_RESPONSE: u32 = 3871941986;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOLLISIONLEVEL_RESPONSE: u32 = 3879407998;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DO_RESPONSE: u32 = 3880767487;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETWORKZONEENABLE_REQUEST: u32 = 3956718404;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOL_REQUEST: u32 = 3957377878;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_AO_REQUEST: u32 = 3975267712;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCURRENTCOMMANDID_RESPONSE: u32 = 4001919069;
export const WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID: u32 = 4013926049;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_USER_REQUEST: u32 = 4029205819;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLESAFESKIN_RESPONSE: u32 = 4062109113;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJTOOL_REQUEST: u32 = 4063344593;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSRTUCREATE_RESPONSE: u32 = 4069416757;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CIRCLE_RESPONSE: u32 = 4096859700;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSRTUCREATE_REQUEST: u32 = 4100064879;
export const WIRE_TYPE_SHAPE_MSGS_MSG_PLANE: u32 = 4102875366;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK: u32 = 4103457345;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPOSTCOLLISIONMODE_REQUEST: u32 = 4138367817;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SPEEDFACTOR_REQUEST: u32 = 4143945356;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPMOVEJOG_RESPONSE: u32 = 4160936769;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNTO_RESPONSE: u32 = 4185395496;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLUSER_REQUEST: u32 = 4193700834;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ROBOTMODE_REQUEST: u32 = 4193882979;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCELIMIT_REQUEST: u32 = 4204300267;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_REQUESTCONTROL_RESPONSE: u32 = 4205074382;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUP_REQUEST: u32 = 4212686692;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFESKIN_RESPONSE: u32 = 4214013904;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCE_REQUEST: u32 = 4231576732;
export const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DI_RESPONSE: u32 = 4249379589;
export const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED: i32 = 6;
export const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED: i32 = 1;
export const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED: i32 = 5;
export const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING: i32 = 3;
export const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING: i32 = 2;
export const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED: i32 = 4;
export const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN: i32 = 0;
export const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED: i32 = 3;
export const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE: i32 = 0;
export const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED: i32 = 1;
export const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID: i32 = 2;
export const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED: i32 = -5;
export const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL: i32 = -1;
export const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS: i32 = -2;
export const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP: i32 = -3;
export const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED: i32 = -4;
export const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL: i32 = 0;
export const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION: i32 = 5;
export const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION: i32 = 4;
export const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS: i32 = 1;
export const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS: i32 = 2;
export const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS: i32 = 3;
export const CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_ADD: i32 = 0;
export const CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_APPEND: i32 = 2;
export const CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_MOVE: i32 = 3;
export const CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_REMOVE: i32 = 1;
export const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX: i32 = 1;
export const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_X: i32 = 0;
export const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_Y: i32 = 1;
export const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_Z: i32 = 2;
export const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE: i32 = 4;
export const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE_HEIGHT: i32 = 0;
export const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE_RADIUS: i32 = 1;
export const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER: i32 = 3;
export const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER_HEIGHT: i32 = 0;
export const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER_RADIUS: i32 = 1;
export const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_PRISM: i32 = 5;
export const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_PRISM_HEIGHT: i32 = 0;
export const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_SPHERE: i32 = 2;
export const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_SPHERE_RADIUS: i32 = 0;

function officialRecordChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,dobot_msgs_v4/msg/RobotStatus,dobot_msgs_v4/msg/ToolVectorActual,dobot_msgs_v4/srv/AI_Request,dobot_msgs_v4/srv/AI_Response,dobot_msgs_v4/srv/AOInstant_Request,dobot_msgs_v4/srv/AOInstant_Response,dobot_msgs_v4/srv/AO_Request,dobot_msgs_v4/srv/AO_Response,dobot_msgs_v4/srv/AccJ_Request,dobot_msgs_v4/srv/AccJ_Response,dobot_msgs_v4/srv/AccL_Request,dobot_msgs_v4/srv/AccL_Response,dobot_msgs_v4/srv/Arc_Request,dobot_msgs_v4/srv/Arc_Response,dobot_msgs_v4/srv/BrakeControl_Request,dobot_msgs_v4/srv/BrakeControl_Response,dobot_msgs_v4/srv/CP_Request,dobot_msgs_v4/srv/CP_Response,dobot_msgs_v4/srv/CalcTool_Request,dobot_msgs_v4/srv/CalcTool_Response,dobot_msgs_v4/srv/CalcUser_Request,dobot_msgs_v4/srv/CalcUser_Response,dobot_msgs_v4/srv/CheckOddMovC_Request,dobot_msgs_v4/srv/CheckOddMovC_Response,dobot_msgs_v4/srv/CheckOddMovJ_Request,dobot_msgs_v4/srv/CheckOddMovJ_Response,dobot_msgs_v4/srv/CheckOddMovL_Request,dobot_msgs_v4/srv/CheckOddMovL_Response,dobot_msgs_v4/srv/Circle_Request,dobot_msgs_v4/srv/Circle_Response,dobot_msgs_v4/srv/ClearError_Request,";
        case 1: return ",dobot_msgs_v4/srv/ClearError_Response,dobot_msgs_v4/srv/Continue_Request,dobot_msgs_v4/srv/Continue_Response,dobot_msgs_v4/srv/DIGroupDEC_Request,dobot_msgs_v4/srv/DIGroupDEC_Response,dobot_msgs_v4/srv/DIGroup_Request,dobot_msgs_v4/srv/DIGroup_Response,dobot_msgs_v4/srv/DI_Request,dobot_msgs_v4/srv/DI_Response,dobot_msgs_v4/srv/DOGroupDEC_Request,dobot_msgs_v4/srv/DOGroupDEC_Response,dobot_msgs_v4/srv/DOGroup_Request,dobot_msgs_v4/srv/DOGroup_Response,dobot_msgs_v4/srv/DOInstant_Request,dobot_msgs_v4/srv/DOInstant_Response,dobot_msgs_v4/srv/DO_Request,dobot_msgs_v4/srv/DO_Response,dobot_msgs_v4/srv/DisableRobot_Request,dobot_msgs_v4/srv/DisableRobot_Response,dobot_msgs_v4/srv/DragSensivity_Request,dobot_msgs_v4/srv/DragSensivity_Response,dobot_msgs_v4/srv/EmergencyStop_Request,dobot_msgs_v4/srv/EmergencyStop_Response,dobot_msgs_v4/srv/EnableFTSensor_Request,dobot_msgs_v4/srv/EnableFTSensor_Response,dobot_msgs_v4/srv/EnableRobot_Request,dobot_msgs_v4/srv/EnableRobot_Response,dobot_msgs_v4/srv/EnableSafeSkin_Request,dobot_msgs_v4/srv/EnableSafeSkin_Response,dobot_msgs_v4/srv/EndRTOffset_Request,dobot_msgs_v4/srv/EndRTOffset_Response,dobot_msgs_v4/srv/FCCollisionSwitch_Request,dobot_msgs_v4/srv/FCCollisionSwitch_Response,dobot_msgs_v4/srv/FCForceMode_Request,dobot_msgs_v4/srv/FCForceMode_Response,dobot_msgs_v4/srv/FCOff_Request,dobot_msgs_v4/srv/FCOff_Response,dobot_msgs_v4/srv/FCSetDamping_Request,dobot_msgs_v4/srv/FCSetDamping_Response,dobot_msgs_v4/srv/FCSetDeviation_Request,dobot_msgs_v4/srv/FCSetDeviation_Response,dobot_msgs_v4/srv/FCSetForceLimit_Request,dobot_msgs_v4/srv/FCSetForceLimit_Response,dobot_msgs_v4/srv/FCSetForceSpeedLimit_Request,dobot_msgs_v4/srv/FCSetForceSpeedLimit_Response,dobot_msgs_v4/srv/FCSetForce_Request,dobot_msgs_v4/srv/FCSetForce_Response,";
        case 2: return ",dobot_msgs_v4/srv/FCSetMass_Request,dobot_msgs_v4/srv/FCSetMass_Response,dobot_msgs_v4/srv/FCSetStiffness_Request,dobot_msgs_v4/srv/FCSetStiffness_Response,dobot_msgs_v4/srv/ForceDriveMode_Request,dobot_msgs_v4/srv/ForceDriveMode_Response,dobot_msgs_v4/srv/ForceDriveSpeed_Request,dobot_msgs_v4/srv/ForceDriveSpeed_Response,dobot_msgs_v4/srv/GetAO_Request,dobot_msgs_v4/srv/GetAO_Response,dobot_msgs_v4/srv/GetAngle_Request,dobot_msgs_v4/srv/GetAngle_Response,dobot_msgs_v4/srv/GetCoils_Request,dobot_msgs_v4/srv/GetCoils_Response,dobot_msgs_v4/srv/GetCurrentCommandId_Request,dobot_msgs_v4/srv/GetCurrentCommandId_Response,dobot_msgs_v4/srv/GetDOGroupDEC_Request,dobot_msgs_v4/srv/GetDOGroupDEC_Response,dobot_msgs_v4/srv/GetDOGroup_Request,dobot_msgs_v4/srv/GetDOGroup_Response,dobot_msgs_v4/srv/GetDO_Request,dobot_msgs_v4/srv/GetDO_Response,dobot_msgs_v4/srv/GetErrorID_Request,dobot_msgs_v4/srv/GetErrorID_Response,dobot_msgs_v4/srv/GetError_Request,dobot_msgs_v4/srv/GetError_Response,dobot_msgs_v4/srv/GetForce_Request,dobot_msgs_v4/srv/GetForce_Response,dobot_msgs_v4/srv/GetHoldRegs_Request,dobot_msgs_v4/srv/GetHoldRegs_Response,dobot_msgs_v4/srv/GetInBits_Request,dobot_msgs_v4/srv/GetInBits_Response,dobot_msgs_v4/srv/GetInRegs_Request,dobot_msgs_v4/srv/GetInRegs_Response,dobot_msgs_v4/srv/GetInputBool_Request,dobot_msgs_v4/srv/GetInputBool_Response,dobot_msgs_v4/srv/GetInputFloat_Request,dobot_msgs_v4/srv/GetInputFloat_Response,dobot_msgs_v4/srv/GetInputInt_Request,dobot_msgs_v4/srv/GetInputInt_Response,dobot_msgs_v4/srv/GetOutputBool_Request,dobot_msgs_v4/srv/GetOutputBool_Response,dobot_msgs_v4/srv/GetOutputFloat_Request,dobot_msgs_v4/srv/GetOutputFloat_Response,dobot_msgs_v4/srv/GetOutputInt_Request,dobot_msgs_v4/srv/GetOutputInt_Response,dobot_msgs_v4/srv/GetPose_Request,";
        case 3: return ",dobot_msgs_v4/srv/GetPose_Response,dobot_msgs_v4/srv/GetStartPose_Request,dobot_msgs_v4/srv/GetStartPose_Response,dobot_msgs_v4/srv/GetToolDO_Request,dobot_msgs_v4/srv/GetToolDO_Response,dobot_msgs_v4/srv/InverseKin_Request,dobot_msgs_v4/srv/InverseKin_Response,dobot_msgs_v4/srv/InverseSolution_Request,dobot_msgs_v4/srv/InverseSolution_Response,dobot_msgs_v4/srv/ModbusClose_Request,dobot_msgs_v4/srv/ModbusClose_Response,dobot_msgs_v4/srv/ModbusCreate_Request,dobot_msgs_v4/srv/ModbusCreate_Response,dobot_msgs_v4/srv/ModbusRTUCreate_Request,dobot_msgs_v4/srv/ModbusRTUCreate_Response,dobot_msgs_v4/srv/MovJIO_Request,dobot_msgs_v4/srv/MovJIO_Response,dobot_msgs_v4/srv/MovJ_Request,dobot_msgs_v4/srv/MovJ_Response,dobot_msgs_v4/srv/MovLIO_Request,dobot_msgs_v4/srv/MovLIO_Response,dobot_msgs_v4/srv/MovL_Request,dobot_msgs_v4/srv/MovL_Response,dobot_msgs_v4/srv/MoveJog_Request,dobot_msgs_v4/srv/MoveJog_Response,dobot_msgs_v4/srv/Pause_Request,dobot_msgs_v4/srv/Pause_Response,dobot_msgs_v4/srv/PositiveKin_Request,dobot_msgs_v4/srv/PositiveKin_Response,dobot_msgs_v4/srv/PowerOn_Request,dobot_msgs_v4/srv/PowerOn_Response,dobot_msgs_v4/srv/RelJointMovJ_Request,dobot_msgs_v4/srv/RelJointMovJ_Response,dobot_msgs_v4/srv/RelMovJTool_Request,dobot_msgs_v4/srv/RelMovJTool_Response,dobot_msgs_v4/srv/RelMovJUser_Request,dobot_msgs_v4/srv/RelMovJUser_Response,dobot_msgs_v4/srv/RelMovLTool_Request,dobot_msgs_v4/srv/RelMovLTool_Response,dobot_msgs_v4/srv/RelMovLUser_Request,dobot_msgs_v4/srv/RelMovLUser_Response,dobot_msgs_v4/srv/RequestControl_Request,dobot_msgs_v4/srv/RequestControl_Response,dobot_msgs_v4/srv/ResetRobot_Request,dobot_msgs_v4/srv/ResetRobot_Response,dobot_msgs_v4/srv/RobotMode_Request,dobot_msgs_v4/srv/RobotMode_Response,dobot_msgs_v4/srv/RunScript_Request,";
        case 4: return ",dobot_msgs_v4/srv/RunScript_Response,dobot_msgs_v4/srv/RunTo_Request,dobot_msgs_v4/srv/RunTo_Response,dobot_msgs_v4/srv/ServoJ_Request,dobot_msgs_v4/srv/ServoJ_Response,dobot_msgs_v4/srv/ServoP_Request,dobot_msgs_v4/srv/ServoP_Response,dobot_msgs_v4/srv/SetBackDistance_Request,dobot_msgs_v4/srv/SetBackDistance_Response,dobot_msgs_v4/srv/SetCoils_Request,dobot_msgs_v4/srv/SetCoils_Response,dobot_msgs_v4/srv/SetCollisionLevel_Request,dobot_msgs_v4/srv/SetCollisionLevel_Response,dobot_msgs_v4/srv/SetFCCollision_Request,dobot_msgs_v4/srv/SetFCCollision_Response,dobot_msgs_v4/srv/SetHoldRegs_Request,dobot_msgs_v4/srv/SetHoldRegs_Response,dobot_msgs_v4/srv/SetOutputBool_Request,dobot_msgs_v4/srv/SetOutputBool_Response,dobot_msgs_v4/srv/SetOutputFloat_Request,dobot_msgs_v4/srv/SetOutputFloat_Response,dobot_msgs_v4/srv/SetOutputInt_Request,dobot_msgs_v4/srv/SetOutputInt_Response,dobot_msgs_v4/srv/SetPayload_Request,dobot_msgs_v4/srv/SetPayload_Response,dobot_msgs_v4/srv/SetPostCollisionMode_Request,dobot_msgs_v4/srv/SetPostCollisionMode_Response,dobot_msgs_v4/srv/SetSafeSkin_Request,dobot_msgs_v4/srv/SetSafeSkin_Response,dobot_msgs_v4/srv/SetSafeWallEnable_Request,dobot_msgs_v4/srv/SetSafeWallEnable_Response,dobot_msgs_v4/srv/SetTool485_Request,dobot_msgs_v4/srv/SetTool485_Response,dobot_msgs_v4/srv/SetToolMode_Request,dobot_msgs_v4/srv/SetToolMode_Response,dobot_msgs_v4/srv/SetToolPower_Request,dobot_msgs_v4/srv/SetToolPower_Response,dobot_msgs_v4/srv/SetTool_Request,dobot_msgs_v4/srv/SetTool_Response,dobot_msgs_v4/srv/SetUser_Request,dobot_msgs_v4/srv/SetUser_Response,dobot_msgs_v4/srv/SetWorkZoneEnable_Request,dobot_msgs_v4/srv/SetWorkZoneEnable_Response,dobot_msgs_v4/srv/SixForceHome_Request,dobot_msgs_v4/srv/SixForceHome_Response,dobot_msgs_v4/srv/SpeedFactor_Request,";
        case 5: return ",dobot_msgs_v4/srv/SpeedFactor_Response,dobot_msgs_v4/srv/StartDrag_Request,dobot_msgs_v4/srv/StartDrag_Response,dobot_msgs_v4/srv/StartPath_Request,dobot_msgs_v4/srv/StartPath_Response,dobot_msgs_v4/srv/StartRTOffset_Request,dobot_msgs_v4/srv/StartRTOffset_Response,dobot_msgs_v4/srv/StopDrag_Request,dobot_msgs_v4/srv/StopDrag_Response,dobot_msgs_v4/srv/StopMoveJog_Request,dobot_msgs_v4/srv/StopMoveJog_Response,dobot_msgs_v4/srv/Stop_Request,dobot_msgs_v4/srv/Stop_Response,dobot_msgs_v4/srv/TcpDashboard_Request,dobot_msgs_v4/srv/TcpDashboard_Response,dobot_msgs_v4/srv/ToolAI_Request,dobot_msgs_v4/srv/ToolAI_Response,dobot_msgs_v4/srv/ToolDI_Request,dobot_msgs_v4/srv/ToolDI_Response,dobot_msgs_v4/srv/ToolDOInstant_Request,dobot_msgs_v4/srv/ToolDOInstant_Response,dobot_msgs_v4/srv/ToolDO_Request,dobot_msgs_v4/srv/ToolDO_Response,dobot_msgs_v4/srv/Tool_Request,dobot_msgs_v4/srv/Tool_Response,dobot_msgs_v4/srv/User_Request,dobot_msgs_v4/srv/User_Response,dobot_msgs_v4/srv/VelJ_Request,dobot_msgs_v4/srv/VelJ_Response,dobot_msgs_v4/srv/VelL_Request,dobot_msgs_v4/srv/VelL_Response,geometry_msgs/msg/Point,geometry_msgs/msg/Point32,geometry_msgs/msg/Polygon,geometry_msgs/msg/Pose,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/Vector3,geometry_msgs/msg/Wrench,moveit_msgs/msg/AttachedCollisionObject,moveit_msgs/msg/CollisionObject,moveit_msgs/msg/DisplayTrajectory,moveit_msgs/msg/RobotState,moveit_msgs/msg/RobotTrajectory,object_recognition_msgs/msg/ObjectType,sensor_msgs/msg/JointState,sensor_msgs/msg/MultiDOFJointState,shape_msgs/msg/Mesh,shape_msgs/msg/MeshTriangle,shape_msgs/msg/Plane,shape_msgs/msg/SolidPrimitive,std_msgs/msg/Header,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,";
        case 6: return ",trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,";
        default: return "";
    }
}
function routeChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",/amr/state,/emergency/state,/hands/state,/lower/state,/main/nodes/state,/posctl/state,/algs/GetFsmId,/algs/ReloadArmSkillsData,/algs/SendActionMapping,/algs/SetControlMode,/algs/SetFsmId,/algs/SetVel,/algs/executeAction,/gcontrol/AMRNavigateToTag,/amr/cmd,/clear/errors,";
        default: return "";
    }
}
function feedbackRouteChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",/amr/state,/emergency/state,/hands/state,/lower/state,/main/nodes/state,/posctl/state,";
        default: return "";
    }
}
function commandRouteChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",/algs/GetFsmId,/algs/ReloadArmSkillsData,/algs/SendActionMapping,/algs/SetControlMode,/algs/SetFsmId,/algs/SetVel,/algs/executeAction,/gcontrol/AMRNavigateToTag,/amr/cmd,/clear/errors,";
        default: return "";
    }
}
export function hasOfficialRecord(name: string): bool {
    if (name.length == 0 || name.includes(",")) return false;
    const needle = "," + name + ",";
    for (let i: i32 = 0; i < 7; ++i) if (officialRecordChunk(i).includes(needle)) return true;
    return false;
}
export function hasRoute(endpoint: string): bool {
    if (endpoint.length == 0 || endpoint.includes(",")) return false;
    const needle = "," + endpoint + ",";
    for (let i: i32 = 0; i < 1; ++i) if (routeChunk(i).includes(needle)) return true;
    return false;
}
export function routeRole(endpoint: string): string {
    if (endpoint.length == 0 || endpoint.includes(",")) return "";
    const needle = "," + endpoint + ",";
    for (let i: i32 = 0; i < 1; ++i) if (feedbackRouteChunk(i).includes(needle)) return "feedback";
    for (let i: i32 = 0; i < 1; ++i) if (commandRouteChunk(i).includes(needle)) return "command";
    return "";
}
export function agpPageCount(totalLen: u64, pageCap: u32): u64 {
    if (totalLen == 0 || pageCap == 0) return 0;
    const c: u64 = <u64>pageCap;
    return (totalLen - 1) / c + 1;
}
export function rtOpName(typeId: u32): string {
    return "";
}

export class AgpPage {
    flags: u32 = 0;
    totalLen: u64 = 0;
    pageOffset: u32 = 0;
    pageLen: u32 = 0;
    payload: Uint8Array = new Uint8Array(0);

    static encode(flags: u32, totalLen: u64, pageOffset: u32, payload: Uint8Array, out: Uint8Array): i32 {
        const plen = payload.length;
        if ((<u64>pageOffset) + (<u64>plen) > totalLen) return -1;
        const need = 24 + plen;
        if (out.length < need) return -1;
        out[0] = 0x41; out[1] = 0x47; out[2] = 0x50; out[3] = 0x01;
        for (let i = 0; i < 4; ++i) out[4 + i] = <u8>((flags >> (<u32>(i * 8))) & 0xff);
        for (let i = 0; i < 8; ++i) out[8 + i] = <u8>((totalLen >> (<u64>(i * 8))) & 0xff);
        for (let i = 0; i < 4; ++i) out[16 + i] = <u8>((pageOffset >> (<u32>(i * 8))) & 0xff);
        for (let i = 0; i < 4; ++i) out[20 + i] = <u8>(((<u32>plen) >> (<u32>(i * 8))) & 0xff);
        for (let i = 0; i < plen; ++i) out[24 + i] = payload[i];
        return need;
    }

    static decode(frame: Uint8Array): AgpPage | null {
        if (frame.length < 24 || frame[0] != 0x41 || frame[1] != 0x47 || frame[2] != 0x50 || frame[3] != 0x01) return null;
        let fl: u32 = 0; let tl: u64 = 0; let off: u32 = 0; let pl: u32 = 0;
        for (let i = 0; i < 4; ++i) fl |= (<u32>frame[4 + i]) << (<u32>(i * 8));
        for (let i = 0; i < 8; ++i) tl |= (<u64>frame[8 + i]) << (<u64>(i * 8));
        for (let i = 0; i < 4; ++i) off |= (<u32>frame[16 + i]) << (<u32>(i * 8));
        for (let i = 0; i < 4; ++i) pl |= (<u32>frame[20 + i]) << (<u32>(i * 8));
        if (<u64>24 + <u64>pl != <u64>frame.length || <u64>off + <u64>pl > tl) return null;
        const res = new AgpPage();
        res.flags = fl; res.totalLen = tl; res.pageOffset = off; res.pageLen = pl;
        const pay = new Uint8Array(frame.length - 24);
        for (let i = 0; i < pay.length; ++i) pay[i] = frame[24 + i];
        res.payload = pay;
        return res;
    }
}

@external("uwvm_ros_v2.platform_extension.dobot.v1", "version")
export declare function rawVersion(): u32;
@external("uwvm_ros_v2.platform_extension.dobot.v1", "profile")
export declare function rawProfile(): u32;
@external("uwvm_ros_v2.platform_extension.dobot.v1", "wire.decode")
export declare function rawDecode(typeId: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.dobot.v1", "wire.encode")
export declare function rawEncode(sel: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.dobot.v1", "feedback.submit")
export declare function rawFeedbackSubmit(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.dobot.v1", "feedback.take")
export declare function rawFeedbackTake(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.dobot.v1", "command.submit")
export declare function rawCommandSubmit(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.dobot.v1", "command.result")
export declare function rawCommandResult(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;

const LAYOUT_W: StaticArray<i32> = [1, 1];
const LAYOUT_R: StaticArray<i32> = [1, 1];
const LAYOUT_K: StaticArray<i32> = [1, 1];
const SAMPLE_STATIC: StaticArray<u8> = [0x00, 0x01, 0x00, 0x00, 0x00, 0x01];
let lastProjectedBits: u64 = 0;
const _dummyBuf = new Uint8Array(1);
const _wBuf8 = new Uint8Array(8);

export function sampleFrame(): Uint8Array {
    const out = new Uint8Array(SAMPLE_STATIC.length);
    for (let i = 0; i < SAMPLE_STATIC.length; ++i) out[i] = unchecked(SAMPLE_STATIC[i]);
    return out;
}

function readWord(data: Uint8Array, off: i32, w: i32, big: bool): u64 {
    let res: u64 = 0;
    for (let i = 0; i < w; ++i) {
        const idx = big ? (off + w - 1 - i) : (off + i);
        res |= (<u64>data[idx]) << (<u64>(8 * i));
    }
    return res;
}

function obsValidUtf8(data: Uint8Array, start: i32, slen: i32, forbidNul: bool): bool {
    let i: i32 = 0;
    while (i < slen) {
        const b = data[start + i];
        if (b < 0x80) {
            if (forbidNul && b == 0) return false;
            i += 1;
        } else if (b >= 0xc2 && b <= 0xdf) {
            if (i + 2 > slen || (data[start + i + 1] & 0xc0) != 0x80) return false;
            i += 2;
        } else if (b >= 0xe0 && b <= 0xef) {
            if (i + 3 > slen) return false;
            const b1 = data[start + i + 1];
            if ((b1 & 0xc0) != 0x80 || (data[start + i + 2] & 0xc0) != 0x80) return false;
            if ((b == 0xe0 && b1 < 0xa0) || (b == 0xed && b1 >= 0xa0)) return false;
            i += 3;
        } else if (b >= 0xf0 && b <= 0xf4) {
            if (i + 4 > slen) return false;
            const b1 = data[start + i + 1];
            if ((b1 & 0xc0) != 0x80 || (data[start + i + 2] & 0xc0) != 0x80 || (data[start + i + 3] & 0xc0) != 0x80) return false;
            if ((b == 0xf0 && b1 < 0x90) || (b == 0xf4 && b1 > 0x8f)) return false;
            i += 4;
        } else return false;
    }
    return true;
}

let lastPosition: i32 = 0;
export function projectBits(data: Uint8Array, fmt: i32, wanted: i32, index: i32): bool {
    const len = data.length;
    if (index < 0) return false;
    const cdr = (fmt == 1) || (fmt == 3 && len != 32);
    let big = (fmt == 2);
    let prefix = 0;
    let tail = 0;
    if (cdr) {
        if (len < 4 || data[0] != 0 || data[1] > 1 || data[2] != 0 || data[3] > 3) return false;
        big = (data[1] == 0); prefix = 4; tail = <i32>data[3];
    } else if (fmt == 2) {
        if (len < 8 || readWord(data, 0, 8, true) != 0x4abec52f17edd11f) return false;
        prefix = 8;
    }
    const bodyLen = len - prefix;
    let off = 0;
    let saved = 0;
    let val: u64 = 0;
    let found = false;
    for (let j = 0; j < LAYOUT_W.length; ++j) {
        const fw = unchecked(LAYOUT_W[j]);
        const fr = unchecked(LAYOUT_R[j]);
        const fk = unchecked(LAYOUT_K[j]);
        if (fw != 0 && fw != 1 && fw != 2 && fw != 4 && fw != 8) return false;
        let count = 0;
        if (fr > 0) count = fr;
        else if (fr == 0) {
            const pad = cdr ? ((4 - (off & 3)) & 3) : 0;
            if (pad > bodyLen - off) return false; off += pad;
            if (4 > bodyLen - off) return false;
            const c = readWord(data, prefix + off, 4, big); off += 4;
            if (c > 0x7fffffff) return false;
            count = <i32>c;
        } else if (fr == -1) count = saved;
        else {
            if (fw == 0 || fr < -32767) return false;
            const stride = (-1 - fr) * fw;
            if (stride <= 0 || (bodyLen - off) % stride != 0) return false;
            count = (bodyLen - off) / fw;
        }
        if (fw == 0) {
            for (let s = 0; s < count; ++s) {
                const pad = cdr ? ((4 - (off & 3)) & 3) : 0;
                if (pad > bodyLen - off) return false; off += pad;
                if (4 > bodyLen - off) return false;
                const sl = readWord(data, prefix + off, 4, big); off += 4;
                if (sl > <u64>(bodyLen - off)) return false;
                const slen = <i32>sl;
                if (cdr) {
                    if (slen == 0 || data[prefix + off + slen - 1] != 0) return false;
                    if (!obsValidUtf8(data, prefix + off, slen - 1, true)) return false;
                } else if (!obsValidUtf8(data, prefix + off, slen, false)) return false;
                off += slen;
            }
            continue;
        }
        if (count == 0) continue;
        const pad2 = cdr ? ((fw - (off & (fw - 1))) & (fw - 1)) : 0;
        if (pad2 > bodyLen - off) return false; off += pad2;
        if (count > (bodyLen - off) / fw) return false;
        const baseOff = prefix + off; off += count * fw;
        if (fk == 2) {
            if (fw != 4) return false;
            const sc = readWord(data, baseOff, 4, big);
            if (sc > 0x7fffffff) return false;
            saved = <i32>sc;
        } else if (fk == 1) {
            for (let k = 0; k < count * fw; ++k) if (data[baseOff + k] > 1) return false;
        }
        if (j == wanted && index < count) {
            val = readWord(data, baseOff + index * fw, fw, big);
            lastPosition = baseOff + index * fw;
            found = true;
        }
    }
    const left = bodyLen - off;
    const expTail = (4 - (off & 3)) & 3;
    if (!found || left != tail || (tail != 0 && tail != expTail)) return false;
    lastProjectedBits = val;
    return true;
}

export class ObservationRecord {
    private wire: Uint8Array | null = null;
    encodedSize(): i32 { const w = this.wire; return w ? w.length : SAMPLE_STATIC.length; }
    private positions: StaticArray<i32> = new StaticArray<i32>(2);
    is_enable: bool = <bool>false;
    is_connected: bool = <bool>false;

    static sample(): ObservationRecord {
        const rec = new ObservationRecord();
        rec.is_enable = false;
        rec.is_connected = true;
        return rec;
    }

    static decode(data: Uint8Array): ObservationRecord | null {
        const rec = new ObservationRecord();
        data = data.slice();
        rec.wire = data;
        if (!projectBits(data, 1, 0, 0)) return null;
        rec.positions[0] = lastPosition;
        rec.is_enable = (lastProjectedBits != 0);
        if (!projectBits(data, 1, 1, 0)) return null;
        rec.positions[1] = lastPosition;
        rec.is_connected = (lastProjectedBits != 0);
        return rec;
    }

    encode(out: Uint8Array): i32 {
        const frame = this.wire;
        const size = this.encodedSize();
        if (out.length < size) return -1;
        if (frame) out.set(frame!);
        else for (let i = 0; i < size; ++i) out[i] = unchecked(SAMPLE_STATIC[i]);
        const at0 = frame ? this.positions[0] : 4;
        out[at0] = this.is_enable ? 1 : 0;
        const at1 = frame ? this.positions[1] : 5;
        out[at1] = this.is_connected ? 1 : 0;
        return size;
    }
}

export class DriverEnvelope {
    static encodeCommand(seq: u64, payload: Uint8Array, out: Uint8Array): i32 {
        const need = 8 + payload.length;
        if (out.length < need) return -1;
        for (let i = 0; i < 8; ++i) out[i] = <u8>((seq >> (<u64>(i * 8))) & 0xff);
        for (let i = 0; i < payload.length; ++i) out[8 + i] = payload[i];
        return need;
    }

    static decodeFeedbackSeq(frame: Uint8Array): u64 {
        if (frame.length < 8) return 0;
        let seq: u64 = 0;
        for (let i = 0; i < 8; ++i) seq |= (<u64>frame[i]) << (<u64>(i * 8));
        return seq;
    }

    static decodeFeedbackPayload(frame: Uint8Array): Uint8Array | null {
        if (frame.length < 8) return null;
        const out = new Uint8Array(frame.length - 8);
        for (let i = 0; i < out.length; ++i) out[i] = frame[8 + i];
        return out;
    }
}

export class IoResult {
    status: u32;
    written: i32;
    constructor(status: u32, written: i32) { this.status = status; this.written = written; }
}

export class RobotClient {
    memoryIndex: u32;
    capability: u64;
    lastStatus: u32 = 0;
    lastWritten: i32 = 0;

    constructor(memoryIndex: u32 = 0, capability: u64 = 0) {
        this.memoryIndex = memoryIndex;
        this.capability = capability;
    }

    version(): u32 { return rawVersion(); }
    profile(): u32 { return rawProfile(); }

    private readWritten(wBuf: Uint8Array): i32 {
        let w: u64 = 0;
        for (let i = 0; i < 8; ++i) w |= (<u64>wBuf[i]) << (<u64>(i * 8));
        return <i32>w;
    }

    encodeWire(typeId: u32, bigEndian: bool, src: Uint8Array, dst: Uint8Array): i32 {
        const s = src.length > 0 ? src : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        const sel: u64 = (<u64>typeId) | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0);
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return -22; }
        const st = rawEncode(sel, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>src.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return st == 0 ? this.lastWritten : -(<i32>st);
    }

    decodeWire(typeId: u32, rmwBuffer: bool, src: Uint8Array, dst: Uint8Array): i32 {
        const s = src.length > 0 ? src : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        const sel: u64 = (<u64>typeId) | (rmwBuffer ? RMW_BUFFER_FLAG : 0);
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return -22; }
        const st = rawDecode(sel, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>src.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return st == 0 ? this.lastWritten : -(<i32>st);
    }

    feedbackSubmitIo(req: Uint8Array, dst: Uint8Array): IoResult {
        const s = req.length > 0 ? req : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        const st = rawFeedbackSubmit(this.capability, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>req.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return new IoResult(st, this.lastWritten);
    }

    feedbackSubmit(req: Uint8Array, dst: Uint8Array): i32 {
        const r = this.feedbackSubmitIo(req, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }

    feedbackTakeIo(req: Uint8Array, dst: Uint8Array): IoResult {
        const s = req.length > 0 ? req : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        const st = rawFeedbackTake(this.capability, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>req.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return new IoResult(st, this.lastWritten);
    }

    feedbackTake(req: Uint8Array, dst: Uint8Array): i32 {
        const r = this.feedbackTakeIo(req, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }

    commandSubmitIo(req: Uint8Array, dst: Uint8Array): IoResult {
        const s = req.length > 0 ? req : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        const st = rawCommandSubmit(this.capability, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>req.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return new IoResult(st, this.lastWritten);
    }

    commandSubmit(req: Uint8Array, dst: Uint8Array): i32 {
        const r = this.commandSubmitIo(req, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }

    commandResultIo(req: Uint8Array, dst: Uint8Array): IoResult {
        const s = req.length > 0 ? req : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        const st = rawCommandResult(this.capability, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>req.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return new IoResult(st, this.lastWritten);
    }

    commandResult(req: Uint8Array, dst: Uint8Array): i32 {
        const r = this.commandResultIo(req, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }

    decodeObservation(data: Uint8Array): ObservationRecord | null { return ObservationRecord.decode(data); }
    encodeObservation(rec: ObservationRecord, out: Uint8Array): i32 { return rec.encode(out); }
    submitCommandSeqIo(seq: u64, payload: Uint8Array, dst: Uint8Array): IoResult {
        const env = new Uint8Array(8 + payload.length);
        const n = DriverEnvelope.encodeCommand(seq, payload, env);
        if (n <= 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        return this.commandSubmitIo(env, dst);
    }
    submitFeedbackSeqIo(seq: u64, payload: Uint8Array, dst: Uint8Array): IoResult {
        const env = new Uint8Array(8 + payload.length);
        const n = DriverEnvelope.encodeCommand(seq, payload, env);
        if (n <= 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        return this.feedbackSubmitIo(env, dst);
    }
    submitCommandSeq(seq: u64, payload: Uint8Array, dst: Uint8Array): i32 {
        const r = this.submitCommandSeqIo(seq, payload, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
    submitFeedbackSeq(seq: u64, payload: Uint8Array, dst: Uint8Array): i32 {
        const r = this.submitFeedbackSeqIo(seq, payload, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
    encodeObservationWire(rec: ObservationRecord, typeId: u32, bigEndian: bool, dst: Uint8Array): i32 {
        const raw = new Uint8Array(rec.encodedSize());
        const n = rec.encode(raw);
        if (n <= 0) { this.lastStatus = 22; return -22; }
        return this.encodeWire(typeId, bigEndian, raw, dst);
    }
}

export const DOMAIN_DOF: i32 = 6;
export const DOMAIN_CONTROL_HZ: i32 = 250;
export const DOBOT_MODE_INIT: i32 = 1;
export const DOBOT_MODE_BRAKE_OPEN: i32 = 2;
export const DOBOT_MODE_POWEROFF: i32 = 3;
export const DOBOT_MODE_DISABLED: i32 = 4;
export const DOBOT_MODE_ENABLE: i32 = 5;
export const DOBOT_MODE_RUNNING: i32 = 7;
export const DOBOT_MODE_ERROR: i32 = 9;
export const DOBOT_SERVOJ_READY: i32 = 1;

function readI32Le(b: Uint8Array, off: i32): i32 {
    const u: u32 = (<u32>b[off]) | ((<u32>b[off + 1]) << 8) | ((<u32>b[off + 2]) << 16) | ((<u32>b[off + 3]) << 24);
    return <i32>u;
}
function writeI32Le(b: Uint8Array, off: i32, v: i32): void {
    const u: u32 = <u32>v;
    b[off] = <u8>(u & 0xff); b[off + 1] = <u8>((u >> 8) & 0xff);
    b[off + 2] = <u8>((u >> 16) & 0xff); b[off + 3] = <u8>((u >> 24) & 0xff);
}

export class DobotDashboardModeCmd {
    static readonly MAGIC: i32 = 1464993793;
    dashboardOpCode: i32 = 5;
    speedFactorPct: i32 = 60;
    payloadG: i32 = 1500;
    userFrameIdx: i32 = 0;
    clearAlarmBit: i32 = 1;
    static sample(): DobotDashboardModeCmd { return new DobotDashboardModeCmd(); }
    validate(): bool {
        if (this.dashboardOpCode < 1 || this.dashboardOpCode > 11) return false;
        if (this.speedFactorPct < 1 || this.speedFactorPct > 100) return false;
        if (this.payloadG < 0 || this.payloadG > 20000) return false;
        if (this.userFrameIdx < 0 || this.userFrameIdx > 9) return false;
        if (this.clearAlarmBit < 0 || this.clearAlarmBit > 1) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, DobotDashboardModeCmd.MAGIC);
        writeI32Le(out, 4, this.dashboardOpCode);
        writeI32Le(out, 8, this.speedFactorPct);
        writeI32Le(out, 12, this.payloadG);
        writeI32Le(out, 16, this.userFrameIdx);
        writeI32Le(out, 20, this.clearAlarmBit);
        return 24;
    }
    static decode(data: Uint8Array): DobotDashboardModeCmd | null {
        if (data.length != 24 || readI32Le(data, 0) != DobotDashboardModeCmd.MAGIC) return null;
        const r = new DobotDashboardModeCmd();
        r.dashboardOpCode = readI32Le(data, 4);
        r.speedFactorPct = readI32Le(data, 8);
        r.payloadG = readI32Le(data, 12);
        r.userFrameIdx = readI32Le(data, 16);
        r.clearAlarmBit = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class DobotMovJServoCmd {
    static readonly MAGIC: i32 = 1464993794;
    motionCmdCode: i32 = 1;
    axisIndex: i32 = 1;
    targetMdeg: i32 = 30000;
    velRatioPct: i32 = 50;
    accRatioPct: i32 = 45;
    static sample(): DobotMovJServoCmd { return new DobotMovJServoCmd(); }
    validate(): bool {
        if (this.motionCmdCode < 0 || this.motionCmdCode > 5) return false;
        if (this.axisIndex < 0 || this.axisIndex > 5) return false;
        if (this.targetMdeg < -360000 || this.targetMdeg > 360000) return false;
        if (this.velRatioPct < 1 || this.velRatioPct > 100) return false;
        if (this.accRatioPct < 1 || this.accRatioPct > 100) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, DobotMovJServoCmd.MAGIC);
        writeI32Le(out, 4, this.motionCmdCode);
        writeI32Le(out, 8, this.axisIndex);
        writeI32Le(out, 12, this.targetMdeg);
        writeI32Le(out, 16, this.velRatioPct);
        writeI32Le(out, 20, this.accRatioPct);
        return 24;
    }
    static decode(data: Uint8Array): DobotMovJServoCmd | null {
        if (data.length != 24 || readI32Le(data, 0) != DobotMovJServoCmd.MAGIC) return null;
        const r = new DobotMovJServoCmd();
        r.motionCmdCode = readI32Le(data, 4);
        r.axisIndex = readI32Le(data, 8);
        r.targetMdeg = readI32Le(data, 12);
        r.velRatioPct = readI32Le(data, 16);
        r.accRatioPct = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class DobotToolIoCmd {
    static readonly MAGIC: i32 = 1464993795;
    toolDoIdx: i32 = 1;
    toolDoState: i32 = 1;
    toolAoMv: i32 = 5000;
    collisionLvl: i32 = 3;
    suctionEnableBit: i32 = 1;
    static sample(): DobotToolIoCmd { return new DobotToolIoCmd(); }
    validate(): bool {
        if (this.toolDoIdx < 0 || this.toolDoIdx > 15) return false;
        if (this.toolDoState < 0 || this.toolDoState > 1) return false;
        if (this.toolAoMv < 0 || this.toolAoMv > 10000) return false;
        if (this.collisionLvl < 0 || this.collisionLvl > 5) return false;
        if (this.suctionEnableBit < 0 || this.suctionEnableBit > 1) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, DobotToolIoCmd.MAGIC);
        writeI32Le(out, 4, this.toolDoIdx);
        writeI32Le(out, 8, this.toolDoState);
        writeI32Le(out, 12, this.toolAoMv);
        writeI32Le(out, 16, this.collisionLvl);
        writeI32Le(out, 20, this.suctionEnableBit);
        return 24;
    }
    static decode(data: Uint8Array): DobotToolIoCmd | null {
        if (data.length != 24 || readI32Le(data, 0) != DobotToolIoCmd.MAGIC) return null;
        const r = new DobotToolIoCmd();
        r.toolDoIdx = readI32Le(data, 4);
        r.toolDoState = readI32Le(data, 8);
        r.toolAoMv = readI32Le(data, 12);
        r.collisionLvl = readI32Le(data, 16);
        r.suctionEnableBit = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class DobotRealtimeTelemetry {
    static readonly MAGIC: i32 = 1464993796;
    robotModeCode: i32 = 5;
    errorStatusFlag: i32 = 0;
    speedScalingPct: i32 = 60;
    actualQMdeg: i32 = 29980;
    toolDiMask: i32 = 3;
    static sample(): DobotRealtimeTelemetry { return new DobotRealtimeTelemetry(); }
    validate(): bool {
        if (this.robotModeCode < 1 || this.robotModeCode > 11) return false;
        if (this.errorStatusFlag < 0 || this.errorStatusFlag > 1) return false;
        if (this.speedScalingPct < 0 || this.speedScalingPct > 100) return false;
        if (this.actualQMdeg < -360000 || this.actualQMdeg > 360000) return false;
        if (this.toolDiMask < 0 || this.toolDiMask > 255) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, DobotRealtimeTelemetry.MAGIC);
        writeI32Le(out, 4, this.robotModeCode);
        writeI32Le(out, 8, this.errorStatusFlag);
        writeI32Le(out, 12, this.speedScalingPct);
        writeI32Le(out, 16, this.actualQMdeg);
        writeI32Le(out, 20, this.toolDiMask);
        return 24;
    }
    static decode(data: Uint8Array): DobotRealtimeTelemetry | null {
        if (data.length != 24 || readI32Le(data, 0) != DobotRealtimeTelemetry.MAGIC) return null;
        const r = new DobotRealtimeTelemetry();
        r.robotModeCode = readI32Le(data, 4);
        r.errorStatusFlag = readI32Le(data, 8);
        r.speedScalingPct = readI32Le(data, 12);
        r.actualQMdeg = readI32Le(data, 16);
        r.toolDiMask = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class DobotDashboardClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    enableAndClearErrorIo(cmd: DobotDashboardModeCmd, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitCommandSeqIo(seq, wire, dst);
    }
    enableAndClearError(cmd: DobotDashboardModeCmd, dst: Uint8Array): i32 {
        const r = this.enableAndClearErrorIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export class DobotMotionMoveClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    sendMovJOrServoJIo(cmd: DobotMovJServoCmd, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitCommandSeqIo(seq, wire, dst);
    }
    sendMovJOrServoJ(cmd: DobotMovJServoCmd, dst: Uint8Array): i32 {
        const r = this.sendMovJOrServoJIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export class DobotToolIoGripperClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    setToolDigitalOutputIo(cmd: DobotToolIoCmd, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitCommandSeqIo(seq, wire, dst);
    }
    setToolDigitalOutput(cmd: DobotToolIoCmd, dst: Uint8Array): i32 {
        const r = this.setToolDigitalOutputIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export class DobotRealtimeTelemetryClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    readRobotStatusPacketIo(cmd: DobotRealtimeTelemetry, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitFeedbackSeqIo(seq, wire, dst);
    }
    readRobotStatusPacket(cmd: DobotRealtimeTelemetry, dst: Uint8Array): i32 {
        const r = this.readRobotStatusPacketIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export const MUJOCO_SUBMIT_BYTES: i32 = 288;
export const MUJOCO_RESULT_BYTES: i32 = 40;
export const MUJOCO_STATUS_OUT_OF_RANGE: u64 = 13;
export const MUJOCO_NQ: i32 = 6;
export const MUJOCO_NV: i32 = 6;
export const MUJOCO_NU: i32 = 0;
export const MUJOCO_DIRECT_STEPS: i32 = 128;
function nativeMethodChunk(idx: i32): string {
    if (idx == 0) return ",DobotDashboard::EnableRobot,DobotDashboard::DisableRobot,DobotDashboard::ClearError,DobotDashboard::ResetRobot,DobotDashboard::SpeedFactor,DobotDashboard::SetPayload,DobotDashboard::EmergencyStop,DobotDashboard::RobotMode,DobotMotion::MovJ,DobotMotion::MovL,DobotMotion::ServoJ,DobotMotion::ServoP,DobotMotion::Sync,DobotIO::ToolDO,DobotIO::DO,DobotFeed::GetFeedBackStatus,";
    return "";
}
function nativeGroupChunk(idx: i32): string {
    if (idx == 0) return ",dobot_msgs_v4,dobot_tcp4,dobot_tcp6,";
    return "";
}
export function hasNativeMethod(name: string): bool {
    if (name.length == 0 || name.indexOf(",") >= 0) return false;
    const needle = "," + name + ",";
    for (let i: i32 = 0; i < 1; i++) { if (nativeMethodChunk(i).indexOf(needle) >= 0) return true; }
    return false;
}
export function hasNativeGroup(name: string): bool {
    if (name.length == 0 || name.indexOf(",") >= 0) return false;
    const needle = "," + name + ",";
    for (let i: i32 = 0; i < 1; i++) { if (nativeGroupChunk(i).indexOf(needle) >= 0) return true; }
    return false;
}
const MUJOCO_SUBMIT_TEMPLATE_288: StaticArray<u8> = [
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x08, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x13, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x73, 0x69, 0x6d, 0x75, 0x6c, 0x61, 0x74, 0x69, 0x6f, 0x6e, 0x2e, 0x70, 0x6f, 0x73, 0x69, 0x74,
    0x69, 0x6f, 0x6e, 0x20, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x24, 0xae, 0x95, 0x88, 0x42,
    0x51, 0x20, 0xe8, 0xf9, 0x80, 0x6a, 0x7c, 0xb1, 0x67, 0x77, 0x99, 0xb1, 0x4c, 0xe7, 0xd9, 0x15,
    0xe8, 0x2f, 0xc3, 0x3b, 0x7e, 0xf6, 0xb1, 0x69, 0x7e, 0xbc, 0xc4, 0x19, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x73, 0x69, 0x6d, 0x75, 0x6c, 0x61, 0x74, 0x69, 0x6f, 0x6e, 0x2e, 0x72, 0x61,
    0x64, 0x69, 0x61, 0x6e, 0x2e, 0x6c, 0x6f, 0x67, 0x69, 0x63, 0x61, 0x6c, 0x20, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0xdd, 0x64, 0x8e, 0xc1, 0xe0, 0x0b, 0xb0, 0xac, 0x63, 0x44, 0x0e, 0x21,
    0x22, 0xc9, 0xe3, 0xdc, 0x9b, 0xe9, 0xe6, 0x35, 0xff, 0x3b, 0xb2, 0xf7, 0x7c, 0x8a, 0x45, 0x3a,
    0x20, 0x04, 0xaa, 0x24, 0x10, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x73, 0x69, 0x6d, 0x75,
    0x6c, 0x61, 0x74, 0x69, 0x6f, 0x6e, 0x2e, 0x6a, 0x6f, 0x69, 0x6e, 0x74, 0x04, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x6c, 0x65, 0x36, 0x34, 0x08, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
];
function writeU64Le(b: Uint8Array, off: i32, v: u64): void {
    for (let i: i32 = 0; i < 8; i++) b[off + i] = <u8>((v >> (<u64>(i * 8))) & 0xff);
}
function readU64Le(b: Uint8Array, off: i32): u64 {
    let r: u64 = 0;
    for (let i: i32 = 0; i < 8; i++) r |= (<u64>b[off + i]) << (<u64>(i * 8));
    return r;
}
export class MujocoDriverResult {
    remoteStatus: u64;
    bodyLen: u64;
    echoedSeq: u64;
    constructor(remoteStatus: u64, bodyLen: u64, echoedSeq: u64) {
        this.remoteStatus = remoteStatus; this.bodyLen = bodyLen; this.echoedSeq = echoedSeq;
    }
}
export function mujocoAdmitTargetMrad(angleMrad: i32): bool {
    return angleMrad >= -1000 && angleMrad <= 1000;
}
export function mujocoComputePdMilli(targetMrad: i32, qposMrad: i32, qvelMradS: i32): i32 {
    const diff: i64 = <i64>targetMrad - <i64>qposMrad;
    const num: i64 = (<i64>2000) * diff - (<i64>100) * <i64>qvelMradS;
    const q: i64 = num / (<i64>1000);
    if (q > 1000) return 1000;
    if (q < -1000) return -1000;
    return <i32>q;
}
export function mujocoEncodeDriverSubmit(seq: u64, deadlineNs: u64, angleMrad: i32, out: Uint8Array): i32 {
    if (out.length < 288 || !mujocoAdmitTargetMrad(angleMrad)) return -1;
    for (let i: i32 = 0; i < 288; i++) out[i] = unchecked(MUJOCO_SUBMIT_TEMPLATE_288[i]);
    writeU64Le(out, 0, seq);
    writeU64Le(out, 8, deadlineNs);
    writeU64Le(out, 32, seq);
    const bits: u64 = reinterpret<u64>((<f64>angleMrad) / 1000.0);
    writeU64Le(out, 256, bits);
    writeU64Le(out, 280, deadlineNs);
    return 288;
}
export function mujocoDecodeDriverResult(frame: Uint8Array): MujocoDriverResult | null {
    if (frame.length < 24) return null;
    return new MujocoDriverResult(readU64Le(frame, 0), readU64Le(frame, 8), readU64Le(frame, 16));
}
