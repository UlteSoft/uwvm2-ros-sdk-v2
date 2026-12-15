//! Complete dobot Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.

pub const extension_module = "uwvm_ros_v2.platform_extension.dobot.v1";
pub const default_version: u32 = 263685;
pub const default_profile_id: u32 = 1184024337;
pub const has_profile: bool = true;
pub const has_rt: bool = false;
pub const big_endian_cdr_flag: u64 = 1 << 32;
pub const rmw_buffer_flag: u64 = 1 << 33;
pub const wire_type_count: usize = 294;
pub const profile_count: usize = 14;
pub const official_record_count: usize = 294;
pub const official_constant_count: usize = 40;
pub const route_count: usize = 1206;
pub const route_sample_count: usize = 16;
pub const feedback_route_count: usize = 72;
pub const command_route_count: usize = 1134;
pub const rt_op_count: usize = 0;
pub const native_method_count: usize = 16;

pub const profiles = struct {
    pub const PROFILE_ATOM_SDK_0_0_0: u32 = 1904563625;
    pub const PROFILE_ATOM_0_0_0: u32 = 2995682040;
    pub const PROFILE_M1PRO_1_0_0: u32 = 2937013493;
    pub const PROFILE_MAGICIAN_0_0_0: u32 = 3043431004;
    pub const PROFILE_MG400_1_0_0: u32 = 1144540664;
    pub const PROFILE_ROS1_V3_1_0_0: u32 = 1268151081;
    pub const PROFILE_ROS1_V4_1_0_0: u32 = 2738483588;
    pub const PROFILE_ROS2_V3_0_0_0: u32 = 570730689;
    pub const PROFILE_ROS2_V4_SDK_4_6_5: u32 = 200654840;
    pub const PROFILE_ROS2_V4_4_6_5: u32 = 1184024337;
    pub const PROFILE_TCP4_1_0_0: u32 = 29948543;
    pub const PROFILE_TCP6_V3_1_0_0: u32 = 928681657;
    pub const PROFILE_TCP6_V4_4_6_5: u32 = 203463102;
    pub const PROFILE_VISION_0_0_0: u32 = 1097253777;
};

pub const wire_types = struct {
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DO_REQUEST: u32 = 9043073;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_MULTIDOFJOINTSTATE: u32 = 28441470;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNSCRIPT_REQUEST: u32 = 32177694;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINREGS_REQUEST: u32 = 48299780;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCE_RESPONSE: u32 = 55283760;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOILS_RESPONSE: u32 = 61836880;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CIRCLE_REQUEST: u32 = 63733464;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DI_REQUEST: u32 = 69891711;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTINT_REQUEST: u32 = 78753926;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELJOINTMOVJ_REQUEST: u32 = 80366653;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOJ_REQUEST: u32 = 81295057;
    pub const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS: u32 = 120001644;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCOILS_REQUEST: u32 = 144369512;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_AI_REQUEST: u32 = 172943906;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT: u32 = 190631043;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ARC_REQUEST: u32 = 192690684;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOP_REQUEST: u32 = 195063432;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVJ_RESPONSE: u32 = 217152823;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTINT_RESPONSE: u32 = 272336390;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CONTINUE_RESPONSE: u32 = 291894339;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_EMERGENCYSTOP_REQUEST: u32 = 306691645;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJ_RESPONSE: u32 = 307830680;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: u32 = 330273489;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCL_RESPONSE: u32 = 335992133;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTPATH_RESPONSE: u32 = 355208381;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLUSER_RESPONSE: u32 = 378281934;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETPOSE_REQUEST: u32 = 387314565;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETBACKDISTANCE_REQUEST: u32 = 388774708;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETUSER_RESPONSE: u32 = 407189145;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLTOOL_REQUEST: u32 = 431419619;
    pub const WIRE_TYPE_OBJECT_RECOGNITION_MSGS_MSG_OBJECTTYPE: u32 = 457600839;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETMASS_REQUEST: u32 = 477373489;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOJ_RESPONSE: u32 = 522320911;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELL_RESPONSE: u32 = 531008595;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJIO_REQUEST: u32 = 539761604;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTFLOAT_RESPONSE: u32 = 553559182;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CP_RESPONSE: u32 = 565522125;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_POWERON_RESPONSE: u32 = 570664824;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETAO_RESPONSE: u32 = 576706944;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFESKIN_REQUEST: u32 = 595472316;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETANGLE_RESPONSE: u32 = 596949737;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCOILS_RESPONSE: u32 = 610203524;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SIXFORCEHOME_REQUEST: u32 = 617552712;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERRORID_REQUEST: u32 = 621259579;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLMODE_RESPONSE: u32 = 622616391;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETTOOLDO_RESPONSE: u32 = 631505717;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTBOOL_REQUEST: u32 = 633691301;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTINT_REQUEST: u32 = 654381005;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ROBOTMODE_RESPONSE: u32 = 660950545;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_USER_RESPONSE: u32 = 669448377;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCURRENTCOMMANDID_REQUEST: u32 = 673189959;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE: u32 = 674125851;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTPATH_REQUEST: u32 = 717149479;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFEWALLENABLE_REQUEST: u32 = 724304046;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_AOINSTANT_RESPONSE: u32 = 748835491;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVJ_REQUEST: u32 = 749372105;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_PAUSE_REQUEST: u32 = 788419742;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_BRAKECONTROL_REQUEST: u32 = 791894204;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOL_RESPONSE: u32 = 824773546;
    pub const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE: u32 = 856739846;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPAYLOAD_RESPONSE: u32 = 863656534;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLPOWER_RESPONSE: u32 = 881352601;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOP_REQUEST: u32 = 887424747;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLAI_REQUEST: u32 = 897404920;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDOINSTANT_RESPONSE: u32 = 898549084;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCJ_RESPONSE: u32 = 970398271;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TCPDASHBOARD_RESPONSE: u32 = 1001678167;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCUSER_RESPONSE: u32 = 1044055650;
    pub const WIRE_TYPE_STD_MSGS_MSG_HEADER: u32 = 1051438685;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCL_REQUEST: u32 = 1053991615;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST: u32 = 1082430533;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUPDEC_RESPONSE: u32 = 1086332206;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINBITS_RESPONSE: u32 = 1094423857;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUPDEC_REQUEST: u32 = 1100001144;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCOFF_RESPONSE: u32 = 1112379804;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDAMPING_REQUEST: u32 = 1122697913;
    pub const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE: u32 = 1127843338;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEFTSENSOR_RESPONSE: u32 = 1157711681;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTFLOAT_REQUEST: u32 = 1186745506;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETHOLDREGS_RESPONSE: u32 = 1190505230;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL485_RESPONSE: u32 = 1211896151;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTFLOAT_REQUEST: u32 = 1215205333;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTINT_RESPONSE: u32 = 1241001267;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELJOINTMOVJ_RESPONSE: u32 = 1245612131;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSEKIN_RESPONSE: u32 = 1249941950;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDI_RESPONSE: u32 = 1262288411;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCREATE_REQUEST: u32 = 1274269094;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETFCCOLLISION_REQUEST: u32 = 1325792849;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCUSER_REQUEST: u32 = 1336031518;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPDRAG_RESPONSE: u32 = 1344260786;
    pub const WIRE_TYPE_MOVEIT_MSGS_MSG_COLLISIONOBJECT: u32 = 1358257962;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPDRAG_REQUEST: u32 = 1378552686;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVEMODE_RESPONSE: u32 = 1383486770;
    pub const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE: u32 = 1385888647;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE: u32 = 1403995258;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TCPDASHBOARD_REQUEST: u32 = 1440058985;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETHOLDREGS_REQUEST: u32 = 1460091938;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINBITS_REQUEST: u32 = 1465285635;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY: u32 = 1468727807;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVEJOG_REQUEST: u32 = 1475307339;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SPEEDFACTOR_RESPONSE: u32 = 1478768800;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUPDEC_REQUEST: u32 = 1512921026;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUP_REQUEST: u32 = 1520258264;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_AOINSTANT_REQUEST: u32 = 1526631293;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_PAUSE_RESPONSE: u32 = 1547325666;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLMODE_REQUEST: u32 = 1567373401;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT: u32 = 1571244019;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DRAGSENSIVITY_RESPONSE: u32 = 1574980082;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCFORCEMODE_RESPONSE: u32 = 1584015239;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOILS_REQUEST: u32 = 1602959164;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUP_RESPONSE: u32 = 1613852214;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERRORID_RESPONSE: u32 = 1656648377;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUPDEC_RESPONSE: u32 = 1659579408;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTFLOAT_RESPONSE: u32 = 1661069995;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32: u32 = 1666071670;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUPDEC_RESPONSE: u32 = 1674196052;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDO_REQUEST: u32 = 1689337323;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETFCCOLLISION_RESPONSE: u32 = 1691241103;
    pub const WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTSTATE: u32 = 1706268826;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_POSITIVEKIN_RESPONSE: u32 = 1708474781;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJUSER_RESPONSE: u32 = 1724298780;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL_REQUEST: u32 = 1726949814;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCJ_REQUEST: u32 = 1730998721;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCLOSE_REQUEST: u32 = 1741538374;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETPOSE_RESPONSE: u32 = 1765842779;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETSTARTPOSE_REQUEST: u32 = 1766476325;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_BRAKECONTROL_RESPONSE: u32 = 1767656144;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVLIO_RESPONSE: u32 = 1768452774;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETSTIFFNESS_REQUEST: u32 = 1816824210;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOINSTANT_REQUEST: u32 = 1820942438;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELL_REQUEST: u32 = 1884994413;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVC_RESPONSE: u32 = 1909381618;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINREGS_RESPONSE: u32 = 1938841576;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CONTINUE_REQUEST: u32 = 1952075933;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDO_RESPONSE: u32 = 1990999323;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVL_REQUEST: u32 = 2027839431;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENDRTOFFSET_RESPONSE: u32 = 2048151568;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJIO_RESPONSE: u32 = 2056258728;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT: u32 = 2062206021;
    pub const WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION: u32 = 2076999440;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST: u32 = 2078656193;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTRTOFFSET_RESPONSE: u32 = 2097204487;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEROBOT_RESPONSE: u32 = 2097344339;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTINT_RESPONSE: u32 = 2115233882;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETHOLDREGS_REQUEST: u32 = 2149806870;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_AI_RESPONSE: u32 = 2160891150;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCLOSE_RESPONSE: u32 = 2170570010;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY: u32 = 2170580265;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_POWERON_REQUEST: u32 = 2172559764;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOP_RESPONSE: u32 = 2197258601;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPAYLOAD_REQUEST: u32 = 2212243130;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDI_REQUEST: u32 = 2256213573;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_EMERGENCYSTOP_RESPONSE: u32 = 2260270691;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENDRTOFFSET_REQUEST: u32 = 2268780028;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUP_REQUEST: u32 = 2285739546;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH: u32 = 2294980202;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_MSG_TOOLVECTORACTUAL: u32 = 2310183869;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVL_RESPONSE: u32 = 2317326045;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETSTARTPOSE_RESPONSE: u32 = 2321442939;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPOSTCOLLISIONMODE_RESPONSE: u32 = 2330308279;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTINT_REQUEST: u32 = 2338105386;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSESOLUTION_REQUEST: u32 = 2338118335;
    pub const WIRE_TYPE_SHAPE_MSGS_MSG_MESH: u32 = 2377203833;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERROR_RESPONSE: u32 = 2433970742;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSESOLUTION_RESPONSE: u32 = 2442984773;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDOINSTANT_REQUEST: u32 = 2449005200;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETTOOLDO_REQUEST: u32 = 2450281071;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RESETROBOT_RESPONSE: u32 = 2494782935;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CLEARERROR_REQUEST: u32 = 2499307893;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DRAGSENSIVITY_REQUEST: u32 = 2499772590;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETWORKZONEENABLE_RESPONSE: u32 = 2552830760;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSEKIN_REQUEST: u32 = 2564378642;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETFORCE_RESPONSE: u32 = 2564527705;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTBOOL_RESPONSE: u32 = 2580312184;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELJ_REQUEST: u32 = 2586170131;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERROR_REQUEST: u32 = 2586184218;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTFLOAT_RESPONSE: u32 = 2593188527;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTRTOFFSET_REQUEST: u32 = 2639549209;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTDRAG_RESPONSE: u32 = 2645227634;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPMOVEJOG_REQUEST: u32 = 2658292627;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLTOOL_RESPONSE: u32 = 2659155601;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUP_RESPONSE: u32 = 2665834548;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLPOWER_REQUEST: u32 = 2667727771;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVEMODE_REQUEST: u32 = 2673534702;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEFTSENSOR_REQUEST: u32 = 2704127891;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL: u32 = 2709551861;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL_RESPONSE: u32 = 2719163274;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST: u32 = 2728878210;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_REQUESTCONTROL_REQUEST: u32 = 2743120866;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUPDEC_REQUEST: u32 = 2747402748;
    pub const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: u32 = 2749373673;
    pub const WIRE_TYPE_MOVEIT_MSGS_MSG_ATTACHEDCOLLISIONOBJECT: u32 = 2766414990;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOLLISIONLEVEL_REQUEST: u32 = 2772469970;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETSTIFFNESS_RESPONSE: u32 = 2780700222;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETBACKDISTANCE_RESPONSE: u32 = 2806212504;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CP_REQUEST: u32 = 2808828535;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE: u32 = 2818941008;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUP_RESPONSE: u32 = 2834269640;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETFORCE_REQUEST: u32 = 2858169947;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SIXFORCEHOME_RESPONSE: u32 = 2861265636;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ARC_RESPONSE: u32 = 2902768656;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETUSER_REQUEST: u32 = 2943645851;
    pub const WIRE_TYPE_MOVEIT_MSGS_MSG_DISPLAYTRAJECTORY: u32 = 2960653970;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DISABLEROBOT_REQUEST: u32 = 2967690644;
    pub const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST: u32 = 2975255862;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDEVIATION_RESPONSE: u32 = 2980966252;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVESPEED_RESPONSE: u32 = 3004001984;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELJ_RESPONSE: u32 = 3012858305;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVEJOG_RESPONSE: u32 = 3044920649;
    pub const WIRE_TYPE_SHAPE_MSGS_MSG_MESHTRIANGLE: u32 = 3059935537;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_POSITIVEKIN_REQUEST: u32 = 3086772871;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNTO_REQUEST: u32 = 3086855492;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCFORCEMODE_REQUEST: u32 = 3123191449;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CLEARERROR_RESPONSE: u32 = 3138216395;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCELIMIT_RESPONSE: u32 = 3163264105;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DISABLEROBOT_RESPONSE: u32 = 3180829560;
    pub const WIRE_TYPE_SHAPE_MSGS_MSG_SOLIDPRIMITIVE: u32 = 3186201064;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVESPEED_REQUEST: u32 = 3201024812;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTBOOL_RESPONSE: u32 = 3223095291;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTBOOL_RESPONSE: u32 = 3242965471;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETANGLE_REQUEST: u32 = 3244087147;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDO_RESPONSE: u32 = 3245479529;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETAO_REQUEST: u32 = 3248632812;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCOFF_REQUEST: u32 = 3249660112;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCESPEEDLIMIT_RESPONSE: u32 = 3251624470;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJTOOL_RESPONSE: u32 = 3265482511;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJUSER_REQUEST: u32 = 3267164752;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCTOOL_RESPONSE: u32 = 3278885493;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDO_REQUEST: u32 = 3281140549;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVC_REQUEST: u32 = 3299913902;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLESAFESKIN_REQUEST: u32 = 3302257723;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL485_REQUEST: u32 = 3316298345;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFEWALLENABLE_RESPONSE: u32 = 3320695282;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_MSG_ROBOTSTATUS: u32 = 3359732348;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVLIO_REQUEST: u32 = 3387583818;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCTOOL_REQUEST: u32 = 3397373359;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVL_REQUEST: u32 = 3452729374;
    pub const WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTTRAJECTORY: u32 = 3463828636;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_AO_RESPONSE: u32 = 3474546060;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETMASS_RESPONSE: u32 = 3488061935;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE: u32 = 3490289368;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCREATE_RESPONSE: u32 = 3501400826;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON: u32 = 3525738587;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJ_REQUEST: u32 = 3526533940;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: u32 = 3542516987;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEROBOT_REQUEST: u32 = 3583421549;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETHOLDREGS_RESPONSE: u32 = 3591787882;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCESPEEDLIMIT_REQUEST: u32 = 3603617658;
    pub const WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO: u32 = 3610239674;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOINSTANT_RESPONSE: u32 = 3610316730;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDEVIATION_REQUEST: u32 = 3626445536;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM: u32 = 3634546013;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE: u32 = 3637406015;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOP_RESPONSE: u32 = 3640960548;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTBOOL_REQUEST: u32 = 3648279700;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVL_RESPONSE: u32 = 3669767010;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTFLOAT_REQUEST: u32 = 3677599985;
    pub const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY: u32 = 3690838273;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCCOLLISIONSWITCH_REQUEST: u32 = 3723914641;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT: u32 = 3732943991;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RESETROBOT_REQUEST: u32 = 3761767401;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCCOLLISIONSWITCH_RESPONSE: u32 = 3775785935;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTDRAG_REQUEST: u32 = 3775997998;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLAI_RESPONSE: u32 = 3779780052;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDAMPING_RESPONSE: u32 = 3790544423;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTBOOL_REQUEST: u32 = 3824995553;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNSCRIPT_RESPONSE: u32 = 3871941986;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOLLISIONLEVEL_RESPONSE: u32 = 3879407998;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DO_RESPONSE: u32 = 3880767487;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETWORKZONEENABLE_REQUEST: u32 = 3956718404;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOL_REQUEST: u32 = 3957377878;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_AO_REQUEST: u32 = 3975267712;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCURRENTCOMMANDID_RESPONSE: u32 = 4001919069;
    pub const WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID: u32 = 4013926049;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_USER_REQUEST: u32 = 4029205819;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLESAFESKIN_RESPONSE: u32 = 4062109113;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJTOOL_REQUEST: u32 = 4063344593;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSRTUCREATE_RESPONSE: u32 = 4069416757;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CIRCLE_RESPONSE: u32 = 4096859700;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSRTUCREATE_REQUEST: u32 = 4100064879;
    pub const WIRE_TYPE_SHAPE_MSGS_MSG_PLANE: u32 = 4102875366;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK: u32 = 4103457345;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPOSTCOLLISIONMODE_REQUEST: u32 = 4138367817;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SPEEDFACTOR_REQUEST: u32 = 4143945356;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPMOVEJOG_RESPONSE: u32 = 4160936769;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNTO_RESPONSE: u32 = 4185395496;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLUSER_REQUEST: u32 = 4193700834;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ROBOTMODE_REQUEST: u32 = 4193882979;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCELIMIT_REQUEST: u32 = 4204300267;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_REQUESTCONTROL_RESPONSE: u32 = 4205074382;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUP_REQUEST: u32 = 4212686692;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFESKIN_RESPONSE: u32 = 4214013904;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCE_REQUEST: u32 = 4231576732;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DI_RESPONSE: u32 = 4249379589;
};

pub const official_constants = struct {
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED: i32 = 6;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED: i32 = 1;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED: i32 = 5;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING: i32 = 3;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING: i32 = 2;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED: i32 = 4;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN: i32 = 0;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED: i32 = 3;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE: i32 = 0;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED: i32 = 1;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID: i32 = 2;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED: i32 = -5;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL: i32 = -1;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS: i32 = -2;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP: i32 = -3;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED: i32 = -4;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL: i32 = 0;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION: i32 = 5;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION: i32 = 4;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS: i32 = 1;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS: i32 = 2;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS: i32 = 3;
    pub const CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_ADD: i32 = 0;
    pub const CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_APPEND: i32 = 2;
    pub const CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_MOVE: i32 = 3;
    pub const CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_REMOVE: i32 = 1;
    pub const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX: i32 = 1;
    pub const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_X: i32 = 0;
    pub const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_Y: i32 = 1;
    pub const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_Z: i32 = 2;
    pub const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE: i32 = 4;
    pub const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE_HEIGHT: i32 = 0;
    pub const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE_RADIUS: i32 = 1;
    pub const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER: i32 = 3;
    pub const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER_HEIGHT: i32 = 0;
    pub const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER_RADIUS: i32 = 1;
    pub const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_PRISM: i32 = 5;
    pub const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_PRISM_HEIGHT: i32 = 0;
    pub const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_SPHERE: i32 = 2;
    pub const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_SPHERE_RADIUS: i32 = 0;
};

const official_record_chunks = [_][]const u8{
    ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,dobot_msgs_v4/msg/RobotStatus,dobot_msgs_v4/msg/ToolVectorActual,dobot_msgs_v4/srv/AI_Request,dobot_msgs_v4/srv/AI_Response,dobot_msgs_v4/srv/AOInstant_Request,dobot_msgs_v4/srv/AOInstant_Response,dobot_msgs_v4/srv/AO_Request,dobot_msgs_v4/srv/AO_Response,dobot_msgs_v4/srv/AccJ_Request,dobot_msgs_v4/srv/AccJ_Response,dobot_msgs_v4/srv/AccL_Request,dobot_msgs_v4/srv/AccL_Response,dobot_msgs_v4/srv/Arc_Request,dobot_msgs_v4/srv/Arc_Response,dobot_msgs_v4/srv/BrakeControl_Request,dobot_msgs_v4/srv/BrakeControl_Response,dobot_msgs_v4/srv/CP_Request,dobot_msgs_v4/srv/CP_Response,dobot_msgs_v4/srv/CalcTool_Request,dobot_msgs_v4/srv/CalcTool_Response,dobot_msgs_v4/srv/CalcUser_Request,dobot_msgs_v4/srv/CalcUser_Response,dobot_msgs_v4/srv/CheckOddMovC_Request,dobot_msgs_v4/srv/CheckOddMovC_Response,dobot_msgs_v4/srv/CheckOddMovJ_Request,dobot_msgs_v4/srv/CheckOddMovJ_Response,dobot_msgs_v4/srv/CheckOddMovL_Request,dobot_msgs_v4/srv/CheckOddMovL_Response,dobot_msgs_v4/srv/Circle_Request,dobot_msgs_v4/srv/Circle_Response,dobot_msgs_v4/srv/ClearError_Request,",
    ",dobot_msgs_v4/srv/ClearError_Response,dobot_msgs_v4/srv/Continue_Request,dobot_msgs_v4/srv/Continue_Response,dobot_msgs_v4/srv/DIGroupDEC_Request,dobot_msgs_v4/srv/DIGroupDEC_Response,dobot_msgs_v4/srv/DIGroup_Request,dobot_msgs_v4/srv/DIGroup_Response,dobot_msgs_v4/srv/DI_Request,dobot_msgs_v4/srv/DI_Response,dobot_msgs_v4/srv/DOGroupDEC_Request,dobot_msgs_v4/srv/DOGroupDEC_Response,dobot_msgs_v4/srv/DOGroup_Request,dobot_msgs_v4/srv/DOGroup_Response,dobot_msgs_v4/srv/DOInstant_Request,dobot_msgs_v4/srv/DOInstant_Response,dobot_msgs_v4/srv/DO_Request,dobot_msgs_v4/srv/DO_Response,dobot_msgs_v4/srv/DisableRobot_Request,dobot_msgs_v4/srv/DisableRobot_Response,dobot_msgs_v4/srv/DragSensivity_Request,dobot_msgs_v4/srv/DragSensivity_Response,dobot_msgs_v4/srv/EmergencyStop_Request,dobot_msgs_v4/srv/EmergencyStop_Response,dobot_msgs_v4/srv/EnableFTSensor_Request,dobot_msgs_v4/srv/EnableFTSensor_Response,dobot_msgs_v4/srv/EnableRobot_Request,dobot_msgs_v4/srv/EnableRobot_Response,dobot_msgs_v4/srv/EnableSafeSkin_Request,dobot_msgs_v4/srv/EnableSafeSkin_Response,dobot_msgs_v4/srv/EndRTOffset_Request,dobot_msgs_v4/srv/EndRTOffset_Response,dobot_msgs_v4/srv/FCCollisionSwitch_Request,dobot_msgs_v4/srv/FCCollisionSwitch_Response,dobot_msgs_v4/srv/FCForceMode_Request,dobot_msgs_v4/srv/FCForceMode_Response,dobot_msgs_v4/srv/FCOff_Request,dobot_msgs_v4/srv/FCOff_Response,dobot_msgs_v4/srv/FCSetDamping_Request,dobot_msgs_v4/srv/FCSetDamping_Response,dobot_msgs_v4/srv/FCSetDeviation_Request,dobot_msgs_v4/srv/FCSetDeviation_Response,dobot_msgs_v4/srv/FCSetForceLimit_Request,dobot_msgs_v4/srv/FCSetForceLimit_Response,dobot_msgs_v4/srv/FCSetForceSpeedLimit_Request,dobot_msgs_v4/srv/FCSetForceSpeedLimit_Response,dobot_msgs_v4/srv/FCSetForce_Request,dobot_msgs_v4/srv/FCSetForce_Response,",
    ",dobot_msgs_v4/srv/FCSetMass_Request,dobot_msgs_v4/srv/FCSetMass_Response,dobot_msgs_v4/srv/FCSetStiffness_Request,dobot_msgs_v4/srv/FCSetStiffness_Response,dobot_msgs_v4/srv/ForceDriveMode_Request,dobot_msgs_v4/srv/ForceDriveMode_Response,dobot_msgs_v4/srv/ForceDriveSpeed_Request,dobot_msgs_v4/srv/ForceDriveSpeed_Response,dobot_msgs_v4/srv/GetAO_Request,dobot_msgs_v4/srv/GetAO_Response,dobot_msgs_v4/srv/GetAngle_Request,dobot_msgs_v4/srv/GetAngle_Response,dobot_msgs_v4/srv/GetCoils_Request,dobot_msgs_v4/srv/GetCoils_Response,dobot_msgs_v4/srv/GetCurrentCommandId_Request,dobot_msgs_v4/srv/GetCurrentCommandId_Response,dobot_msgs_v4/srv/GetDOGroupDEC_Request,dobot_msgs_v4/srv/GetDOGroupDEC_Response,dobot_msgs_v4/srv/GetDOGroup_Request,dobot_msgs_v4/srv/GetDOGroup_Response,dobot_msgs_v4/srv/GetDO_Request,dobot_msgs_v4/srv/GetDO_Response,dobot_msgs_v4/srv/GetErrorID_Request,dobot_msgs_v4/srv/GetErrorID_Response,dobot_msgs_v4/srv/GetError_Request,dobot_msgs_v4/srv/GetError_Response,dobot_msgs_v4/srv/GetForce_Request,dobot_msgs_v4/srv/GetForce_Response,dobot_msgs_v4/srv/GetHoldRegs_Request,dobot_msgs_v4/srv/GetHoldRegs_Response,dobot_msgs_v4/srv/GetInBits_Request,dobot_msgs_v4/srv/GetInBits_Response,dobot_msgs_v4/srv/GetInRegs_Request,dobot_msgs_v4/srv/GetInRegs_Response,dobot_msgs_v4/srv/GetInputBool_Request,dobot_msgs_v4/srv/GetInputBool_Response,dobot_msgs_v4/srv/GetInputFloat_Request,dobot_msgs_v4/srv/GetInputFloat_Response,dobot_msgs_v4/srv/GetInputInt_Request,dobot_msgs_v4/srv/GetInputInt_Response,dobot_msgs_v4/srv/GetOutputBool_Request,dobot_msgs_v4/srv/GetOutputBool_Response,dobot_msgs_v4/srv/GetOutputFloat_Request,dobot_msgs_v4/srv/GetOutputFloat_Response,dobot_msgs_v4/srv/GetOutputInt_Request,dobot_msgs_v4/srv/GetOutputInt_Response,dobot_msgs_v4/srv/GetPose_Request,",
    ",dobot_msgs_v4/srv/GetPose_Response,dobot_msgs_v4/srv/GetStartPose_Request,dobot_msgs_v4/srv/GetStartPose_Response,dobot_msgs_v4/srv/GetToolDO_Request,dobot_msgs_v4/srv/GetToolDO_Response,dobot_msgs_v4/srv/InverseKin_Request,dobot_msgs_v4/srv/InverseKin_Response,dobot_msgs_v4/srv/InverseSolution_Request,dobot_msgs_v4/srv/InverseSolution_Response,dobot_msgs_v4/srv/ModbusClose_Request,dobot_msgs_v4/srv/ModbusClose_Response,dobot_msgs_v4/srv/ModbusCreate_Request,dobot_msgs_v4/srv/ModbusCreate_Response,dobot_msgs_v4/srv/ModbusRTUCreate_Request,dobot_msgs_v4/srv/ModbusRTUCreate_Response,dobot_msgs_v4/srv/MovJIO_Request,dobot_msgs_v4/srv/MovJIO_Response,dobot_msgs_v4/srv/MovJ_Request,dobot_msgs_v4/srv/MovJ_Response,dobot_msgs_v4/srv/MovLIO_Request,dobot_msgs_v4/srv/MovLIO_Response,dobot_msgs_v4/srv/MovL_Request,dobot_msgs_v4/srv/MovL_Response,dobot_msgs_v4/srv/MoveJog_Request,dobot_msgs_v4/srv/MoveJog_Response,dobot_msgs_v4/srv/Pause_Request,dobot_msgs_v4/srv/Pause_Response,dobot_msgs_v4/srv/PositiveKin_Request,dobot_msgs_v4/srv/PositiveKin_Response,dobot_msgs_v4/srv/PowerOn_Request,dobot_msgs_v4/srv/PowerOn_Response,dobot_msgs_v4/srv/RelJointMovJ_Request,dobot_msgs_v4/srv/RelJointMovJ_Response,dobot_msgs_v4/srv/RelMovJTool_Request,dobot_msgs_v4/srv/RelMovJTool_Response,dobot_msgs_v4/srv/RelMovJUser_Request,dobot_msgs_v4/srv/RelMovJUser_Response,dobot_msgs_v4/srv/RelMovLTool_Request,dobot_msgs_v4/srv/RelMovLTool_Response,dobot_msgs_v4/srv/RelMovLUser_Request,dobot_msgs_v4/srv/RelMovLUser_Response,dobot_msgs_v4/srv/RequestControl_Request,dobot_msgs_v4/srv/RequestControl_Response,dobot_msgs_v4/srv/ResetRobot_Request,dobot_msgs_v4/srv/ResetRobot_Response,dobot_msgs_v4/srv/RobotMode_Request,dobot_msgs_v4/srv/RobotMode_Response,dobot_msgs_v4/srv/RunScript_Request,",
    ",dobot_msgs_v4/srv/RunScript_Response,dobot_msgs_v4/srv/RunTo_Request,dobot_msgs_v4/srv/RunTo_Response,dobot_msgs_v4/srv/ServoJ_Request,dobot_msgs_v4/srv/ServoJ_Response,dobot_msgs_v4/srv/ServoP_Request,dobot_msgs_v4/srv/ServoP_Response,dobot_msgs_v4/srv/SetBackDistance_Request,dobot_msgs_v4/srv/SetBackDistance_Response,dobot_msgs_v4/srv/SetCoils_Request,dobot_msgs_v4/srv/SetCoils_Response,dobot_msgs_v4/srv/SetCollisionLevel_Request,dobot_msgs_v4/srv/SetCollisionLevel_Response,dobot_msgs_v4/srv/SetFCCollision_Request,dobot_msgs_v4/srv/SetFCCollision_Response,dobot_msgs_v4/srv/SetHoldRegs_Request,dobot_msgs_v4/srv/SetHoldRegs_Response,dobot_msgs_v4/srv/SetOutputBool_Request,dobot_msgs_v4/srv/SetOutputBool_Response,dobot_msgs_v4/srv/SetOutputFloat_Request,dobot_msgs_v4/srv/SetOutputFloat_Response,dobot_msgs_v4/srv/SetOutputInt_Request,dobot_msgs_v4/srv/SetOutputInt_Response,dobot_msgs_v4/srv/SetPayload_Request,dobot_msgs_v4/srv/SetPayload_Response,dobot_msgs_v4/srv/SetPostCollisionMode_Request,dobot_msgs_v4/srv/SetPostCollisionMode_Response,dobot_msgs_v4/srv/SetSafeSkin_Request,dobot_msgs_v4/srv/SetSafeSkin_Response,dobot_msgs_v4/srv/SetSafeWallEnable_Request,dobot_msgs_v4/srv/SetSafeWallEnable_Response,dobot_msgs_v4/srv/SetTool485_Request,dobot_msgs_v4/srv/SetTool485_Response,dobot_msgs_v4/srv/SetToolMode_Request,dobot_msgs_v4/srv/SetToolMode_Response,dobot_msgs_v4/srv/SetToolPower_Request,dobot_msgs_v4/srv/SetToolPower_Response,dobot_msgs_v4/srv/SetTool_Request,dobot_msgs_v4/srv/SetTool_Response,dobot_msgs_v4/srv/SetUser_Request,dobot_msgs_v4/srv/SetUser_Response,dobot_msgs_v4/srv/SetWorkZoneEnable_Request,dobot_msgs_v4/srv/SetWorkZoneEnable_Response,dobot_msgs_v4/srv/SixForceHome_Request,dobot_msgs_v4/srv/SixForceHome_Response,dobot_msgs_v4/srv/SpeedFactor_Request,",
    ",dobot_msgs_v4/srv/SpeedFactor_Response,dobot_msgs_v4/srv/StartDrag_Request,dobot_msgs_v4/srv/StartDrag_Response,dobot_msgs_v4/srv/StartPath_Request,dobot_msgs_v4/srv/StartPath_Response,dobot_msgs_v4/srv/StartRTOffset_Request,dobot_msgs_v4/srv/StartRTOffset_Response,dobot_msgs_v4/srv/StopDrag_Request,dobot_msgs_v4/srv/StopDrag_Response,dobot_msgs_v4/srv/StopMoveJog_Request,dobot_msgs_v4/srv/StopMoveJog_Response,dobot_msgs_v4/srv/Stop_Request,dobot_msgs_v4/srv/Stop_Response,dobot_msgs_v4/srv/TcpDashboard_Request,dobot_msgs_v4/srv/TcpDashboard_Response,dobot_msgs_v4/srv/ToolAI_Request,dobot_msgs_v4/srv/ToolAI_Response,dobot_msgs_v4/srv/ToolDI_Request,dobot_msgs_v4/srv/ToolDI_Response,dobot_msgs_v4/srv/ToolDOInstant_Request,dobot_msgs_v4/srv/ToolDOInstant_Response,dobot_msgs_v4/srv/ToolDO_Request,dobot_msgs_v4/srv/ToolDO_Response,dobot_msgs_v4/srv/Tool_Request,dobot_msgs_v4/srv/Tool_Response,dobot_msgs_v4/srv/User_Request,dobot_msgs_v4/srv/User_Response,dobot_msgs_v4/srv/VelJ_Request,dobot_msgs_v4/srv/VelJ_Response,dobot_msgs_v4/srv/VelL_Request,dobot_msgs_v4/srv/VelL_Response,geometry_msgs/msg/Point,geometry_msgs/msg/Point32,geometry_msgs/msg/Polygon,geometry_msgs/msg/Pose,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/Vector3,geometry_msgs/msg/Wrench,moveit_msgs/msg/AttachedCollisionObject,moveit_msgs/msg/CollisionObject,moveit_msgs/msg/DisplayTrajectory,moveit_msgs/msg/RobotState,moveit_msgs/msg/RobotTrajectory,object_recognition_msgs/msg/ObjectType,sensor_msgs/msg/JointState,sensor_msgs/msg/MultiDOFJointState,shape_msgs/msg/Mesh,shape_msgs/msg/MeshTriangle,shape_msgs/msg/Plane,shape_msgs/msg/SolidPrimitive,std_msgs/msg/Header,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,",
    ",trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,",
};
const route_chunks = [_][]const u8{
    ",/amr/state,/emergency/state,/hands/state,/lower/state,/main/nodes/state,/posctl/state,/algs/GetFsmId,/algs/ReloadArmSkillsData,/algs/SendActionMapping,/algs/SetControlMode,/algs/SetFsmId,/algs/SetVel,/algs/executeAction,/gcontrol/AMRNavigateToTag,/amr/cmd,/clear/errors,",
};
const feedback_route_chunks = [_][]const u8{
    ",/amr/state,/emergency/state,/hands/state,/lower/state,/main/nodes/state,/posctl/state,",
};
const command_route_chunks = [_][]const u8{
    ",/algs/GetFsmId,/algs/ReloadArmSkillsData,/algs/SendActionMapping,/algs/SetControlMode,/algs/SetFsmId,/algs/SetVel,/algs/executeAction,/gcontrol/AMRNavigateToTag,/amr/cmd,/clear/errors,",
};

fn chunkContains(chunks: []const []const u8, name: []const u8) bool {
    if (name.len == 0 or std.mem.indexOfScalar(u8, name, ',') != null) return false;
    for (chunks) |ch| {
        if (ch.len < name.len + 2) continue;
        const limit = ch.len - name.len - 1;
        var pos: usize = 0;
        while (pos < limit) {
            const rel = std.mem.indexOfScalar(u8, ch[pos..limit], ',') orelse break;
            const idx = pos + rel;
            if (std.mem.eql(u8, ch[idx + 1 .. idx + 1 + name.len], name) and ch[idx + 1 + name.len] == ',') return true;
            pos = idx + 1;
        }
    }
    return false;
}

pub fn hasOfficialRecord(name: []const u8) bool { return chunkContains(&official_record_chunks, name); }
pub fn hasRoute(endpoint: []const u8) bool { return chunkContains(&route_chunks, endpoint); }
pub fn routeRole(endpoint: []const u8) ?[]const u8 {
    if (chunkContains(&feedback_route_chunks, endpoint)) return "feedback";
    if (chunkContains(&command_route_chunks, endpoint)) return "command";
    return null;
}
pub fn agpPageCount(total_len: u64, page_cap: u32) u64 {
    if (total_len == 0 or page_cap == 0) return 0;
    const cap: u64 = @intCast(page_cap);
    return (total_len - 1) / cap + 1;
}

pub fn rtOpName(type_id: u32) ?[]const u8 {
    _ = type_id; return null;
}

pub const AgpPage = struct {
    pub const header_len: usize = 24;
    flags: u32,
    total_len: u64,
    page_offset: u32,
    page_len: u32,
    payload: []const u8,

    pub fn encode(flags: u32, total_len: u64, page_offset: u32, payload: []const u8, out: []u8) ?usize {
        if (@as(u64, payload.len) > 0xffffffff) return null;
        if (@as(u64, page_offset) + @as(u64, payload.len) > total_len) return null;
        if (@as(u64, out.len) < 24 + @as(u64, payload.len)) return null;
        const need: usize = 24 + payload.len;
        out[0] = 0x41; out[1] = 0x47; out[2] = 0x50; out[3] = 0x01;
        std.mem.writeInt(u32, out[4..8], flags, .little);
        std.mem.writeInt(u64, out[8..16], total_len, .little);
        std.mem.writeInt(u32, out[16..20], page_offset, .little);
        std.mem.writeInt(u32, out[20..24], @intCast(payload.len), .little);
        if (payload.len > 0) @memcpy(out[24..need], payload);
        return need;
    }

    pub fn decode(frame: []const u8) ?AgpPage {
        if (frame.len < 24 or frame[0] != 0x41 or frame[1] != 0x47 or frame[2] != 0x50 or frame[3] != 0x01) return null;
        const flags = std.mem.readInt(u32, frame[4..8], .little);
        const total_len = std.mem.readInt(u64, frame[8..16], .little);
        const off = std.mem.readInt(u32, frame[16..20], .little);
        const plen = std.mem.readInt(u32, frame[20..24], .little);
        if (24 + @as(u64, plen) != @as(u64, frame.len)) return null;
        if (@as(u64, off) + @as(u64, plen) > total_len) return null;
        return .{ .flags = flags, .total_len = total_len, .page_offset = off, .page_len = plen, .payload = frame[24..] };
    }
};

pub const ext = struct {
    pub extern "uwvm_ros_v2.platform_extension.dobot.v1" fn version() u32;
    pub extern "uwvm_ros_v2.platform_extension.dobot.v1" fn profile() u32;
    pub extern "uwvm_ros_v2.platform_extension.dobot.v1" fn @"wire.decode"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.dobot.v1" fn @"wire.encode"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub const decode = @"wire.decode";
    pub const encode = @"wire.encode";
    pub extern "uwvm_ros_v2.platform_extension.dobot.v1" fn @"feedback.submit"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.dobot.v1" fn @"feedback.take"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.dobot.v1" fn @"command.submit"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.dobot.v1" fn @"command.result"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub const feedbackSubmit = @"feedback.submit";
    pub const feedbackTake = @"feedback.take";
    pub const commandSubmit = @"command.submit";
    pub const commandResult = @"command.result";
};

const Field = struct { w: u8, r: i16, k: u8 };
const layout = [_]Field{ .{ .w = 1, .r = 1, .k = 1 }, .{ .w = 1, .r = 1, .k = 1 } };
pub const sample_frame = [_]u8{ 0x00, 0x01, 0x00, 0x00, 0x00, 0x01 };

fn word(b: []const u8, w: usize, big_e: bool) u64 {
    const end: std.builtin.Endian = if (big_e) .big else .little;
    return switch (w) {
        1 => b[0],
        2 => std.mem.readInt(u16, b[0..2], end),
        4 => std.mem.readInt(u32, b[0..4], end),
        8 => std.mem.readInt(u64, b[0..8], end),
        else => blk: {
            var res: u64 = 0;
            var i: usize = 0;
            while (i < w) : (i += 1) {
                const byte = b[if (big_e) w - 1 - i else i];
                res |= (@as(u64, byte) << @intCast(8 * i));
            }
            break :blk res;
        },
    };
}

fn obsValidUtf8(s: []const u8, forbid_nul: bool) bool {
    var i: usize = 0;
    while (i + 8 <= s.len) {
        const w = @as(*align(1) const u64, @ptrCast(s[i..][0..8])).*; 
        if ((w & 0x8080808080808080) != 0) break;
        if (forbid_nul and ((~(w +% 0x7f7f7f7f7f7f7f7f) & 0x8080808080808080) != 0)) return false;
        i += 8;
    }
    while (i < s.len) {
        const b = s[i];
        if (b < 0x80) {
            if (forbid_nul and b == 0) return false;
            i += 1;
        } else if (b >= 0xc2 and b <= 0xdf) {
            if (i + 2 > s.len or (s[i + 1] & 0xc0) != 0x80) return false;
            i += 2;
        } else if (b >= 0xe0 and b <= 0xef) {
            if (i + 3 > s.len) return false;
            const b1 = s[i + 1];
            if ((b1 & 0xc0) != 0x80 or (s[i + 2] & 0xc0) != 0x80) return false;
            if ((b == 0xe0 and b1 < 0xa0) or (b == 0xed and b1 >= 0xa0)) return false;
            i += 3;
        } else if (b >= 0xf0 and b <= 0xf4) {
            if (i + 4 > s.len) return false;
            const b1 = s[i + 1];
            if ((b1 & 0xc0) != 0x80 or (s[i + 2] & 0xc0) != 0x80 or (s[i + 3] & 0xc0) != 0x80) return false;
            if ((b == 0xf0 and b1 < 0x90) or (b == 0xf4 and b1 > 0x8f)) return false;
            i += 4;
        } else return false;
    }
    return true;
}

fn projectBatch(data: []const u8, fmt: u8, reqs: []const [2]usize, results: []u64, positions: ?[]usize) bool {
    if (results.len < reqs.len) return false;
    const cdr = (fmt == 1) or (fmt == 3 and data.len != 32);
    var big_e = (fmt == 2);
    var prefix: usize = 0;
    var tail: usize = 0;
    if (cdr) {
        if (data.len < 4 or data[0] != 0 or data[1] > 1 or data[2] != 0 or data[3] > 3) return false;
        big_e = (data[1] == 0);
        prefix = 4;
        tail = data[3];
    } else if (fmt == 2) {
        if (data.len < 8 or word(data[0..8], 8, true) != 0x4abec52f17edd11f) return false;
        prefix = 8;
    }
    const body = data[prefix..];
    var off: usize = 0;
    var saved: usize = 0;
    var found_total: usize = 0;
    for (layout, 0..) |f, j| {
        if (f.w != 0 and f.w != 1 and f.w != 2 and f.w != 4 and f.w != 8) return false;
        var count: usize = 0;
        if (f.r > 0) { count = @intCast(f.r); }
        else if (f.r == 0) {
            const pad = if (cdr) (0 -% off) & 3 else 0;
            if (pad > body.len - off) return false;
            off += pad;
            if (4 > body.len - off) return false;
            const cu = word(body[off..off+4], 4, big_e);
            if (cu > 0x7fffffff) return false;
            count = @intCast(cu);
            off += 4;
        } else if (f.r == -1) { count = saved; }
        else {
            if (f.w == 0 or f.r == -32768) return false;
            const stride: usize = @as(usize, @intCast(-1 - @as(i32, f.r))) * f.w;
            if (stride == 0 or (body.len - off) % stride != 0) return false;
            count = (body.len - off) / f.w;
        }
        if (f.w == 0) {
            var s: usize = 0;
            while (s < count) : (s += 1) {
                const pad = if (cdr) (0 -% off) & 3 else 0;
                if (pad > body.len - off) return false;
                off += pad;
                if (4 > body.len - off) return false;
                const slen_u = word(body[off..off+4], 4, big_e);
                off += 4;
                if (slen_u > body.len - off) return false;
                const slen: usize = @intCast(slen_u);
                if (cdr) {
                    if (slen == 0 or body[off + slen - 1] != 0) return false;
                    if (!obsValidUtf8(body[off .. off + slen - 1], true)) return false;
                } else if (!obsValidUtf8(body[off .. off + slen], false)) return false;
                off += slen;
            }
            continue;
        }
        if (count == 0) continue;
        const pad = if (cdr) (0 -% off) & (f.w - 1) else 0;
        if (pad > body.len - off) return false;
        off += pad;
        if (count > (body.len - off) / f.w) return false;
        const elems = body[off .. off + count * f.w];
        off += count * f.w;
        if (f.k == 2) {
            if (f.w != 4) return false;
            const c = word(elems[0..4], 4, big_e);
            if (c > 0x7fffffff) return false;
            saved = @intCast(c);
        } else if (f.k == 1) {
            for (elems) |eb| { if (eb > 1) return false; }
        }
        for (reqs, 0..) |req, q| {
            if (req[0] == j and req[1] < count) {
                results[q] = word(elems[req[1] * f.w .. req[1] * f.w + f.w], f.w, big_e);
                if (positions) |pos| pos[q] = prefix + off - elems.len + req[1] * f.w;
                found_total += 1;
            }
        }
    }
    const left = body.len - off;
    const exp_tail = (0 -% off) & 3;
    if (found_total != reqs.len or left != tail or (tail != 0 and tail != exp_tail)) return false;
    return true;
}

fn project(data: []const u8, fmt: u8, wanted: usize, index: usize) ?u64 {
    var res = [_]u64{0};
    const reqs = [_][2]usize{.{ wanted, index }};
    if (!projectBatch(data, fmt, &reqs, &res, null)) return null;
    return res[0];
}

pub const ObservationRecord = struct {
    wire: [9]u8 = @splat(0),
    positions: [2]usize = @splat(0),
    wire_len: usize = 0,
    is_enable: bool,
    is_connected: bool,

    pub fn sample() ObservationRecord {
        return .{
            .is_enable = false,
            .is_connected = true,
        };
    }

    pub fn decode(data: []const u8) ?ObservationRecord {
        const reqs = [_][2]usize{ .{ 0, 0 }, .{ 1, 0 } };
        var bits: [2]u64 = undefined;
        var positions: [2]usize = undefined;
        var wire: [9]u8 = @splat(0);
        if (data.len > wire.len) return null;
        @memcpy(wire[0..data.len], data);
        if (!projectBatch(data, 1, &reqs, &bits, &positions)) return null;
        return .{
            .wire = wire, .positions = positions, .wire_len = data.len,
            .is_enable = (bits[0] != 0),
            .is_connected = (bits[1] != 0),
        };
    }

    pub fn encode(self: ObservationRecord, out: []u8) ?usize {
        if (self.wire_len > self.wire.len) return null;
        const frame: []const u8 = if (self.wire_len == 0) &sample_frame else self.wire[0..self.wire_len];
        if (out.len < frame.len) return null;
        @memcpy(out[0..frame.len], frame);
        const at0: usize = if (self.wire_len == 0) 4 else self.positions[0];
        if (at0 > frame.len or 1 > frame.len - at0) return null;
        out[at0] = if (self.is_enable) 1 else 0;
        const at1: usize = if (self.wire_len == 0) 5 else self.positions[1];
        if (at1 > frame.len or 1 > frame.len - at1) return null;
        out[at1] = if (self.is_connected) 1 else 0;
        return frame.len;
    }
};

const std = @import("std");

pub const DriverEnvelope = struct {
    pub fn encodeCommand(sequence: u64, payload: []const u8, out: []u8) ?usize {
        if (out.len < 8 or payload.len > out.len - 8) return null;
        std.mem.writeInt(u64, out[0..8], sequence, .little);
        if (payload.len > 0) @memcpy(out[8 .. 8 + payload.len], payload);
        return 8 + payload.len;
    }

    pub fn decodeFeedback(frame: []const u8) ?struct { seq: u64, payload: []const u8 } {
        if (frame.len < 8) return null;
        const seq = std.mem.readInt(u64, frame[0..8], .little);
        return .{ .seq = seq, .payload = frame[8..] };
    }
};

pub const IoResult = struct {
    status: u32,
    written: usize,
};

pub const RobotClient = struct {
    memory_index: u32 = 0,
    capability: u64 = 0,

    pub fn init(memory_index: u32, capability: u64) RobotClient {
        return .{ .memory_index = memory_index, .capability = capability };
    }

    pub fn version(_: RobotClient) u32 {
        return ext.version();
    }

    pub fn profile(_: RobotClient) u32 {
        return ext.profile();
    }

    pub fn encodeWire(self: RobotClient, type_id: u32, big_endian: bool, src: []const u8, dst: []u8) !usize {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (src.len == 0) &dummy[0] else &src[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        const sel: u64 = @as(u64, type_id) | (if (big_endian) big_endian_cdr_flag else 0);
        if (self.memory_index != 0) return error.HostError;
        const st = ext.encode(sel, self.memory_index, sp, src.len, dp, dst.len, @intFromPtr(&written));
        if (st != 0) return error.HostError;
        return @intCast(written);
    }

    pub fn decodeWire(self: RobotClient, type_id: u32, rmw_buffer: bool, src: []const u8, dst: []u8) !usize {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (src.len == 0) &dummy[0] else &src[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        const sel: u64 = @as(u64, type_id) | (if (rmw_buffer) rmw_buffer_flag else 0);
        if (self.memory_index != 0) return error.HostError;
        const st = ext.decode(sel, self.memory_index, sp, src.len, dp, dst.len, @intFromPtr(&written));
        if (st != 0) return error.HostError;
        return @intCast(written);
    }

    pub fn feedbackSubmitIo(self: RobotClient, req: []const u8, dst: []u8) IoResult {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        if (self.memory_index != 0) return .{ .status = 22, .written = 0 };
        const st = ext.feedbackSubmit(self.capability, self.memory_index, sp, req.len, dp, dst.len, @intFromPtr(&written));
        return .{ .status = st, .written = @intCast(written) };
    }

    pub fn feedbackSubmit(self: RobotClient, req: []const u8, dst: []u8) !usize {
        const r = self.feedbackSubmitIo(req, dst);
        if (r.status != 0) return error.HostError;
        return r.written;
    }

    pub fn feedbackTakeIo(self: RobotClient, req: []const u8, dst: []u8) IoResult {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        if (self.memory_index != 0) return .{ .status = 22, .written = 0 };
        const st = ext.feedbackTake(self.capability, self.memory_index, sp, req.len, dp, dst.len, @intFromPtr(&written));
        return .{ .status = st, .written = @intCast(written) };
    }

    pub fn feedbackTake(self: RobotClient, req: []const u8, dst: []u8) !usize {
        const r = self.feedbackTakeIo(req, dst);
        if (r.status != 0) return error.HostError;
        return r.written;
    }

    pub fn commandSubmitIo(self: RobotClient, req: []const u8, dst: []u8) IoResult {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        if (self.memory_index != 0) return .{ .status = 22, .written = 0 };
        const st = ext.commandSubmit(self.capability, self.memory_index, sp, req.len, dp, dst.len, @intFromPtr(&written));
        return .{ .status = st, .written = @intCast(written) };
    }

    pub fn commandSubmit(self: RobotClient, req: []const u8, dst: []u8) !usize {
        const r = self.commandSubmitIo(req, dst);
        if (r.status != 0) return error.HostError;
        return r.written;
    }

    pub fn commandResultIo(self: RobotClient, req: []const u8, dst: []u8) IoResult {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        if (self.memory_index != 0) return .{ .status = 22, .written = 0 };
        const st = ext.commandResult(self.capability, self.memory_index, sp, req.len, dp, dst.len, @intFromPtr(&written));
        return .{ .status = st, .written = @intCast(written) };
    }

    pub fn commandResult(self: RobotClient, req: []const u8, dst: []u8) !usize {
        const r = self.commandResultIo(req, dst);
        if (r.status != 0) return error.HostError;
        return r.written;
    }

    pub fn submitCommandSeqIo(self: RobotClient, seq: u64, payload: []const u8, dst: []u8) IoResult {
        var env: [520]u8 = undefined;
        const n = DriverEnvelope.encodeCommand(seq, payload, &env) orelse return .{ .status = 22, .written = 0 };
        return self.commandSubmitIo(env[0..n], dst);
    }

    pub fn submitFeedbackSeqIo(self: RobotClient, seq: u64, payload: []const u8, dst: []u8) IoResult {
        var env: [520]u8 = undefined;
        const n = DriverEnvelope.encodeCommand(seq, payload, &env) orelse return .{ .status = 22, .written = 0 };
        return self.feedbackSubmitIo(env[0..n], dst);
    }

    pub fn submitCommandSeq(self: RobotClient, seq: u64, payload: []const u8, dst: []u8) !usize {
        var env: [520]u8 = undefined;
        const n = DriverEnvelope.encodeCommand(seq, payload, &env) orelse return error.InvalidInput;
        return self.commandSubmit(env[0..n], dst);
    }

    pub fn submitFeedbackSeq(self: RobotClient, seq: u64, payload: []const u8, dst: []u8) !usize {
        var env: [520]u8 = undefined;
        const n = DriverEnvelope.encodeCommand(seq, payload, &env) orelse return error.InvalidInput;
        return self.feedbackSubmit(env[0..n], dst);
    }

    pub fn encodeObservationWire(self: RobotClient, rec: ObservationRecord, type_id: u32, big_endian: bool, dst: []u8) !usize {
        var raw: [9]u8 = undefined;
        const n = rec.encode(&raw) orelse return error.InvalidInput;
        return self.encodeWire(type_id, big_endian, raw[0..n], dst);
    }

    pub fn decodeObservation(_: RobotClient, data: []const u8) ?ObservationRecord {
        return ObservationRecord.decode(data);
    }

    pub fn encodeObservation(_: RobotClient, rec: ObservationRecord, out: []u8) ?usize {
        return rec.encode(out);
    }
};

pub const domain_dof: usize = 6;
pub const domain_control_hz: u32 = 250;
pub const domain_enums = struct {
    pub const DOBOT_MODE_INIT: i32 = 1;
    pub const DOBOT_MODE_BRAKE_OPEN: i32 = 2;
    pub const DOBOT_MODE_POWEROFF: i32 = 3;
    pub const DOBOT_MODE_DISABLED: i32 = 4;
    pub const DOBOT_MODE_ENABLE: i32 = 5;
    pub const DOBOT_MODE_RUNNING: i32 = 7;
    pub const DOBOT_MODE_ERROR: i32 = 9;
    pub const DOBOT_SERVOJ_READY: i32 = 1;
};

fn readI32Le(b: []const u8, off: usize) i32 {
    const u: u32 = @as(u32, b[off]) | (@as(u32, b[off + 1]) << 8) | (@as(u32, b[off + 2]) << 16) | (@as(u32, b[off + 3]) << 24);
    return @bitCast(u);
}
fn writeI32Le(b: []u8, off: usize, v: i32) void {
    const u: u32 = @bitCast(v);
    b[off] = @truncate(u);
    b[off + 1] = @truncate(u >> 8);
    b[off + 2] = @truncate(u >> 16);
    b[off + 3] = @truncate(u >> 24);
}

pub const DobotDashboardModeCmd = struct {
    pub const magic: i32 = 1464993793;
    pub const wire_bytes: usize = 24;
    dashboard_op_code: i32,
    speed_factor_pct: i32,
    payload_g: i32,
    user_frame_idx: i32,
    clear_alarm_bit: i32,

    pub fn sample() DobotDashboardModeCmd {
        return .{
            .dashboard_op_code = 5,
            .speed_factor_pct = 60,
            .payload_g = 1500,
            .user_frame_idx = 0,
            .clear_alarm_bit = 1,
        };
    }
    pub fn invalidSample() DobotDashboardModeCmd {
        return .{
            .dashboard_op_code = 99,
            .speed_factor_pct = 60,
            .payload_g = 1500,
            .user_frame_idx = 0,
            .clear_alarm_bit = 1,
        };
    }
    pub fn validate(self: DobotDashboardModeCmd) bool {
        if (self.dashboard_op_code < 1 or self.dashboard_op_code > 11) return false;
        if (self.speed_factor_pct < 1 or self.speed_factor_pct > 100) return false;
        if (self.payload_g < 0 or self.payload_g > 20000) return false;
        if (self.user_frame_idx < 0 or self.user_frame_idx > 9) return false;
        if (self.clear_alarm_bit < 0 or self.clear_alarm_bit > 1) return false;
        return true;
    }
    pub fn encode(self: DobotDashboardModeCmd, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.dashboard_op_code);
        writeI32Le(out, 8, self.speed_factor_pct);
        writeI32Le(out, 12, self.payload_g);
        writeI32Le(out, 16, self.user_frame_idx);
        writeI32Le(out, 20, self.clear_alarm_bit);
        return 24;
    }
    pub fn decode(data: []const u8) ?DobotDashboardModeCmd {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = DobotDashboardModeCmd{
            .dashboard_op_code = readI32Le(data, 4),
            .speed_factor_pct = readI32Le(data, 8),
            .payload_g = readI32Le(data, 12),
            .user_frame_idx = readI32Le(data, 16),
            .clear_alarm_bit = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const DobotMovJServoCmd = struct {
    pub const magic: i32 = 1464993794;
    pub const wire_bytes: usize = 24;
    motion_cmd_code: i32,
    axis_index: i32,
    target_mdeg: i32,
    vel_ratio_pct: i32,
    acc_ratio_pct: i32,

    pub fn sample() DobotMovJServoCmd {
        return .{
            .motion_cmd_code = 1,
            .axis_index = 1,
            .target_mdeg = 30000,
            .vel_ratio_pct = 50,
            .acc_ratio_pct = 45,
        };
    }
    pub fn invalidSample() DobotMovJServoCmd {
        return .{
            .motion_cmd_code = 40,
            .axis_index = 1,
            .target_mdeg = 30000,
            .vel_ratio_pct = 50,
            .acc_ratio_pct = 45,
        };
    }
    pub fn validate(self: DobotMovJServoCmd) bool {
        if (self.motion_cmd_code < 0 or self.motion_cmd_code > 5) return false;
        if (self.axis_index < 0 or self.axis_index > 5) return false;
        if (self.target_mdeg < -360000 or self.target_mdeg > 360000) return false;
        if (self.vel_ratio_pct < 1 or self.vel_ratio_pct > 100) return false;
        if (self.acc_ratio_pct < 1 or self.acc_ratio_pct > 100) return false;
        return true;
    }
    pub fn encode(self: DobotMovJServoCmd, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.motion_cmd_code);
        writeI32Le(out, 8, self.axis_index);
        writeI32Le(out, 12, self.target_mdeg);
        writeI32Le(out, 16, self.vel_ratio_pct);
        writeI32Le(out, 20, self.acc_ratio_pct);
        return 24;
    }
    pub fn decode(data: []const u8) ?DobotMovJServoCmd {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = DobotMovJServoCmd{
            .motion_cmd_code = readI32Le(data, 4),
            .axis_index = readI32Le(data, 8),
            .target_mdeg = readI32Le(data, 12),
            .vel_ratio_pct = readI32Le(data, 16),
            .acc_ratio_pct = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const DobotToolIoCmd = struct {
    pub const magic: i32 = 1464993795;
    pub const wire_bytes: usize = 24;
    tool_do_idx: i32,
    tool_do_state: i32,
    tool_ao_mv: i32,
    collision_lvl: i32,
    suction_enable_bit: i32,

    pub fn sample() DobotToolIoCmd {
        return .{
            .tool_do_idx = 1,
            .tool_do_state = 1,
            .tool_ao_mv = 5000,
            .collision_lvl = 3,
            .suction_enable_bit = 1,
        };
    }
    pub fn invalidSample() DobotToolIoCmd {
        return .{
            .tool_do_idx = 128,
            .tool_do_state = 1,
            .tool_ao_mv = 5000,
            .collision_lvl = 3,
            .suction_enable_bit = 1,
        };
    }
    pub fn validate(self: DobotToolIoCmd) bool {
        if (self.tool_do_idx < 0 or self.tool_do_idx > 15) return false;
        if (self.tool_do_state < 0 or self.tool_do_state > 1) return false;
        if (self.tool_ao_mv < 0 or self.tool_ao_mv > 10000) return false;
        if (self.collision_lvl < 0 or self.collision_lvl > 5) return false;
        if (self.suction_enable_bit < 0 or self.suction_enable_bit > 1) return false;
        return true;
    }
    pub fn encode(self: DobotToolIoCmd, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.tool_do_idx);
        writeI32Le(out, 8, self.tool_do_state);
        writeI32Le(out, 12, self.tool_ao_mv);
        writeI32Le(out, 16, self.collision_lvl);
        writeI32Le(out, 20, self.suction_enable_bit);
        return 24;
    }
    pub fn decode(data: []const u8) ?DobotToolIoCmd {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = DobotToolIoCmd{
            .tool_do_idx = readI32Le(data, 4),
            .tool_do_state = readI32Le(data, 8),
            .tool_ao_mv = readI32Le(data, 12),
            .collision_lvl = readI32Le(data, 16),
            .suction_enable_bit = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const DobotRealtimeTelemetry = struct {
    pub const magic: i32 = 1464993796;
    pub const wire_bytes: usize = 24;
    robot_mode_code: i32,
    error_status_flag: i32,
    speed_scaling_pct: i32,
    actual_q_mdeg: i32,
    tool_di_mask: i32,

    pub fn sample() DobotRealtimeTelemetry {
        return .{
            .robot_mode_code = 5,
            .error_status_flag = 0,
            .speed_scaling_pct = 60,
            .actual_q_mdeg = 29980,
            .tool_di_mask = 3,
        };
    }
    pub fn invalidSample() DobotRealtimeTelemetry {
        return .{
            .robot_mode_code = 99,
            .error_status_flag = 0,
            .speed_scaling_pct = 60,
            .actual_q_mdeg = 29980,
            .tool_di_mask = 3,
        };
    }
    pub fn validate(self: DobotRealtimeTelemetry) bool {
        if (self.robot_mode_code < 1 or self.robot_mode_code > 11) return false;
        if (self.error_status_flag < 0 or self.error_status_flag > 1) return false;
        if (self.speed_scaling_pct < 0 or self.speed_scaling_pct > 100) return false;
        if (self.actual_q_mdeg < -360000 or self.actual_q_mdeg > 360000) return false;
        if (self.tool_di_mask < 0 or self.tool_di_mask > 255) return false;
        return true;
    }
    pub fn encode(self: DobotRealtimeTelemetry, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.robot_mode_code);
        writeI32Le(out, 8, self.error_status_flag);
        writeI32Le(out, 12, self.speed_scaling_pct);
        writeI32Le(out, 16, self.actual_q_mdeg);
        writeI32Le(out, 20, self.tool_di_mask);
        return 24;
    }
    pub fn decode(data: []const u8) ?DobotRealtimeTelemetry {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = DobotRealtimeTelemetry{
            .robot_mode_code = readI32Le(data, 4),
            .error_status_flag = readI32Le(data, 8),
            .speed_scaling_pct = readI32Le(data, 12),
            .actual_q_mdeg = readI32Le(data, 16),
            .tool_di_mask = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const DobotDashboardClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) DobotDashboardClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn enableAndClearErrorIo(self: *DobotDashboardClient, cmd: DobotDashboardModeCmd, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeqIo(seq, &wire, dst);
    }
    pub fn enableAndClearError(self: *DobotDashboardClient, cmd: DobotDashboardModeCmd, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeq(seq, &wire, dst);
    }
};

pub const DobotMotionMoveClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) DobotMotionMoveClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn sendMovJOrServoJIo(self: *DobotMotionMoveClient, cmd: DobotMovJServoCmd, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeqIo(seq, &wire, dst);
    }
    pub fn sendMovJOrServoJ(self: *DobotMotionMoveClient, cmd: DobotMovJServoCmd, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeq(seq, &wire, dst);
    }
};

pub const DobotToolIoGripperClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) DobotToolIoGripperClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn setToolDigitalOutputIo(self: *DobotToolIoGripperClient, cmd: DobotToolIoCmd, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeqIo(seq, &wire, dst);
    }
    pub fn setToolDigitalOutput(self: *DobotToolIoGripperClient, cmd: DobotToolIoCmd, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeq(seq, &wire, dst);
    }
};

pub const DobotRealtimeTelemetryClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) DobotRealtimeTelemetryClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn readRobotStatusPacketIo(self: *DobotRealtimeTelemetryClient, cmd: DobotRealtimeTelemetry, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitFeedbackSeqIo(seq, &wire, dst);
    }
    pub fn readRobotStatusPacket(self: *DobotRealtimeTelemetryClient, cmd: DobotRealtimeTelemetry, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitFeedbackSeq(seq, &wire, dst);
    }
};

const native_method_chunks = [_][]const u8{
    ",DobotDashboard::EnableRobot,DobotDashboard::DisableRobot,DobotDashboard::ClearError,DobotDashboard::ResetRobot,DobotDashboard::SpeedFactor,DobotDashboard::SetPayload,DobotDashboard::EmergencyStop,DobotDashboard::RobotMode,DobotMotion::MovJ,DobotMotion::MovL,DobotMotion::ServoJ,DobotMotion::ServoP,DobotMotion::Sync,DobotIO::ToolDO,DobotIO::DO,DobotFeed::GetFeedBackStatus,",
};
const native_group_chunks = [_][]const u8{
    ",dobot_msgs_v4,dobot_tcp4,dobot_tcp6,",
};
pub fn hasNativeMethod(name: []const u8) bool { return chunkContains(&native_method_chunks, name); }
pub fn hasNativeGroup(name: []const u8) bool { return chunkContains(&native_group_chunks, name); }
pub const native_group_count: usize = 3;
pub const mujoco_submit_bytes: usize = 288;
pub const mujoco_result_bytes: usize = 40;
pub const mujoco_status_out_of_range: u64 = 13;
pub const mujoco_model: []const u8 = "urdf/cr16_robot.urdf";
pub const mujoco_joint: []const u8 = "joint1";
pub const mujoco_actuator: []const u8 = "";
pub const mujoco_actuation: []const u8 = "urdf-joint-effort";
pub const mujoco_nq: usize = 6;
pub const mujoco_nv: usize = 6;
pub const mujoco_nu: usize = 0;
pub const mujoco_direct_steps: u32 = 128;
pub const mujoco_direct_pos_urad: i64 = -3247;

const mujoco_submit_template_288 = [288]u8{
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
};

pub fn mujocoAdmitTargetMrad(angle_mrad: i32) bool {
    return angle_mrad >= -1000 and angle_mrad <= 1000;
}

pub fn mujocoComputePdMilli(target_mrad: i32, qpos_mrad: i32, qvel_mrad_s: i32) i32 {
    const diff: i64 = @as(i64, target_mrad) - @as(i64, qpos_mrad);
    const num: i64 = 2000 * diff - 100 * @as(i64, qvel_mrad_s);
    const q: i64 = @divTrunc(num, 1000);
    if (q > 1000) return 1000;
    if (q < -1000) return -1000;
    return @intCast(q);
}

pub fn mujocoEncodeDriverSubmit(seq: u64, deadline_ns: u64, angle_mrad: i32, out: []u8) ?usize {
    if (out.len < 288 or !mujocoAdmitTargetMrad(angle_mrad)) return null;
    @memcpy(out[0..288], &mujoco_submit_template_288);
    std.mem.writeInt(u64, out[0..8], seq, .little);
    std.mem.writeInt(u64, out[8..16], deadline_ns, .little);
    std.mem.writeInt(u64, out[32..40], seq, .little);
    const abits: u64 = @bitCast(@as(f64, @floatFromInt(angle_mrad)) / 1000.0);
    std.mem.writeInt(u64, out[256..264], abits, .little);
    std.mem.writeInt(u64, out[280..288], deadline_ns, .little);
    return 288;
}

pub const MujocoDriverResult = struct {
    remote_status: u64,
    body_len: u64,
    echoed_seq: u64,
};

pub fn mujocoDecodeDriverResult(frame: []const u8) ?MujocoDriverResult {
    if (frame.len < 24) return null;
    return .{
        .remote_status = std.mem.readInt(u64, frame[0..8], .little),
        .body_len = std.mem.readInt(u64, frame[8..16], .little),
        .echoed_seq = std.mem.readInt(u64, frame[16..24], .little),
    };
}
