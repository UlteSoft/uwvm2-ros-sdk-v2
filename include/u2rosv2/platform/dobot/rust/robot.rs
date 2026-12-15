//! Complete dobot Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.

pub const EXTENSION_MODULE: &str = "uwvm_ros_v2.platform_extension.dobot.v1";
pub const DEFAULT_VERSION: u32 = 263685u32;
pub const DEFAULT_PROFILE_ID: u32 = 1184024337u32;
pub const HAS_PROFILE: bool = true;
pub const HAS_RT: bool = false;
pub const BIG_ENDIAN_CDR_FLAG: u64 = 1u64 << 32;
pub const RMW_BUFFER_FLAG: u64 = 1u64 << 33;
pub const WIRE_TYPE_COUNT: usize = 294;
pub const PROFILE_COUNT: usize = 14;
pub const OFFICIAL_RECORD_COUNT: usize = 294;
pub const OFFICIAL_CONSTANT_COUNT: usize = 40;
pub const ROUTE_COUNT: usize = 1206;
pub const ROUTE_SAMPLE_COUNT: usize = 16;
pub const FEEDBACK_ROUTE_COUNT: usize = 72;
pub const COMMAND_ROUTE_COUNT: usize = 1134;
pub const RT_OP_COUNT: usize = 0;
pub const NATIVE_METHOD_COUNT: usize = 16;

pub mod profiles {
    //! Pinned driver profile identifiers for this platform.
    pub const PROFILE_ATOM_SDK_0_0_0: u32 = 1904563625u32;
    pub const PROFILE_ATOM_0_0_0: u32 = 2995682040u32;
    pub const PROFILE_M1PRO_1_0_0: u32 = 2937013493u32;
    pub const PROFILE_MAGICIAN_0_0_0: u32 = 3043431004u32;
    pub const PROFILE_MG400_1_0_0: u32 = 1144540664u32;
    pub const PROFILE_ROS1_V3_1_0_0: u32 = 1268151081u32;
    pub const PROFILE_ROS1_V4_1_0_0: u32 = 2738483588u32;
    pub const PROFILE_ROS2_V3_0_0_0: u32 = 570730689u32;
    pub const PROFILE_ROS2_V4_SDK_4_6_5: u32 = 200654840u32;
    pub const PROFILE_ROS2_V4_4_6_5: u32 = 1184024337u32;
    pub const PROFILE_TCP4_1_0_0: u32 = 29948543u32;
    pub const PROFILE_TCP6_V3_1_0_0: u32 = 928681657u32;
    pub const PROFILE_TCP6_V4_4_6_5: u32 = 203463102u32;
    pub const PROFILE_VISION_0_0_0: u32 = 1097253777u32;
}

pub mod wire_types {
    //! Pinned ROS / vendor wire type identifiers for this platform.
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DO_REQUEST: u32 = 9043073u32;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_MULTIDOFJOINTSTATE: u32 = 28441470u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNSCRIPT_REQUEST: u32 = 32177694u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINREGS_REQUEST: u32 = 48299780u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCE_RESPONSE: u32 = 55283760u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOILS_RESPONSE: u32 = 61836880u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CIRCLE_REQUEST: u32 = 63733464u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DI_REQUEST: u32 = 69891711u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTINT_REQUEST: u32 = 78753926u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELJOINTMOVJ_REQUEST: u32 = 80366653u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOJ_REQUEST: u32 = 81295057u32;
    pub const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS: u32 = 120001644u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCOILS_REQUEST: u32 = 144369512u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_AI_REQUEST: u32 = 172943906u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT: u32 = 190631043u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ARC_REQUEST: u32 = 192690684u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOP_REQUEST: u32 = 195063432u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVJ_RESPONSE: u32 = 217152823u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTINT_RESPONSE: u32 = 272336390u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CONTINUE_RESPONSE: u32 = 291894339u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_EMERGENCYSTOP_REQUEST: u32 = 306691645u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJ_RESPONSE: u32 = 307830680u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: u32 = 330273489u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCL_RESPONSE: u32 = 335992133u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTPATH_RESPONSE: u32 = 355208381u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLUSER_RESPONSE: u32 = 378281934u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETPOSE_REQUEST: u32 = 387314565u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETBACKDISTANCE_REQUEST: u32 = 388774708u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETUSER_RESPONSE: u32 = 407189145u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLTOOL_REQUEST: u32 = 431419619u32;
    pub const WIRE_TYPE_OBJECT_RECOGNITION_MSGS_MSG_OBJECTTYPE: u32 = 457600839u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETMASS_REQUEST: u32 = 477373489u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOJ_RESPONSE: u32 = 522320911u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELL_RESPONSE: u32 = 531008595u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJIO_REQUEST: u32 = 539761604u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTFLOAT_RESPONSE: u32 = 553559182u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CP_RESPONSE: u32 = 565522125u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_POWERON_RESPONSE: u32 = 570664824u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETAO_RESPONSE: u32 = 576706944u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFESKIN_REQUEST: u32 = 595472316u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETANGLE_RESPONSE: u32 = 596949737u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCOILS_RESPONSE: u32 = 610203524u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SIXFORCEHOME_REQUEST: u32 = 617552712u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERRORID_REQUEST: u32 = 621259579u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLMODE_RESPONSE: u32 = 622616391u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETTOOLDO_RESPONSE: u32 = 631505717u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTBOOL_REQUEST: u32 = 633691301u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTINT_REQUEST: u32 = 654381005u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ROBOTMODE_RESPONSE: u32 = 660950545u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_USER_RESPONSE: u32 = 669448377u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCURRENTCOMMANDID_REQUEST: u32 = 673189959u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE: u32 = 674125851u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTPATH_REQUEST: u32 = 717149479u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFEWALLENABLE_REQUEST: u32 = 724304046u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_AOINSTANT_RESPONSE: u32 = 748835491u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVJ_REQUEST: u32 = 749372105u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_PAUSE_REQUEST: u32 = 788419742u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_BRAKECONTROL_REQUEST: u32 = 791894204u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOL_RESPONSE: u32 = 824773546u32;
    pub const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE: u32 = 856739846u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPAYLOAD_RESPONSE: u32 = 863656534u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLPOWER_RESPONSE: u32 = 881352601u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOP_REQUEST: u32 = 887424747u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLAI_REQUEST: u32 = 897404920u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDOINSTANT_RESPONSE: u32 = 898549084u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCJ_RESPONSE: u32 = 970398271u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TCPDASHBOARD_RESPONSE: u32 = 1001678167u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCUSER_RESPONSE: u32 = 1044055650u32;
    pub const WIRE_TYPE_STD_MSGS_MSG_HEADER: u32 = 1051438685u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCL_REQUEST: u32 = 1053991615u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST: u32 = 1082430533u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUPDEC_RESPONSE: u32 = 1086332206u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINBITS_RESPONSE: u32 = 1094423857u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUPDEC_REQUEST: u32 = 1100001144u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCOFF_RESPONSE: u32 = 1112379804u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDAMPING_REQUEST: u32 = 1122697913u32;
    pub const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE: u32 = 1127843338u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEFTSENSOR_RESPONSE: u32 = 1157711681u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTFLOAT_REQUEST: u32 = 1186745506u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETHOLDREGS_RESPONSE: u32 = 1190505230u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL485_RESPONSE: u32 = 1211896151u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTFLOAT_REQUEST: u32 = 1215205333u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTINT_RESPONSE: u32 = 1241001267u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELJOINTMOVJ_RESPONSE: u32 = 1245612131u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSEKIN_RESPONSE: u32 = 1249941950u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDI_RESPONSE: u32 = 1262288411u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCREATE_REQUEST: u32 = 1274269094u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETFCCOLLISION_REQUEST: u32 = 1325792849u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCUSER_REQUEST: u32 = 1336031518u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPDRAG_RESPONSE: u32 = 1344260786u32;
    pub const WIRE_TYPE_MOVEIT_MSGS_MSG_COLLISIONOBJECT: u32 = 1358257962u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPDRAG_REQUEST: u32 = 1378552686u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVEMODE_RESPONSE: u32 = 1383486770u32;
    pub const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE: u32 = 1385888647u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE: u32 = 1403995258u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TCPDASHBOARD_REQUEST: u32 = 1440058985u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETHOLDREGS_REQUEST: u32 = 1460091938u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINBITS_REQUEST: u32 = 1465285635u32;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY: u32 = 1468727807u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVEJOG_REQUEST: u32 = 1475307339u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SPEEDFACTOR_RESPONSE: u32 = 1478768800u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUPDEC_REQUEST: u32 = 1512921026u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUP_REQUEST: u32 = 1520258264u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_AOINSTANT_REQUEST: u32 = 1526631293u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_PAUSE_RESPONSE: u32 = 1547325666u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLMODE_REQUEST: u32 = 1567373401u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT: u32 = 1571244019u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DRAGSENSIVITY_RESPONSE: u32 = 1574980082u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCFORCEMODE_RESPONSE: u32 = 1584015239u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOILS_REQUEST: u32 = 1602959164u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUP_RESPONSE: u32 = 1613852214u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERRORID_RESPONSE: u32 = 1656648377u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUPDEC_RESPONSE: u32 = 1659579408u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTFLOAT_RESPONSE: u32 = 1661069995u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32: u32 = 1666071670u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUPDEC_RESPONSE: u32 = 1674196052u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDO_REQUEST: u32 = 1689337323u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETFCCOLLISION_RESPONSE: u32 = 1691241103u32;
    pub const WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTSTATE: u32 = 1706268826u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_POSITIVEKIN_RESPONSE: u32 = 1708474781u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJUSER_RESPONSE: u32 = 1724298780u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL_REQUEST: u32 = 1726949814u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCJ_REQUEST: u32 = 1730998721u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCLOSE_REQUEST: u32 = 1741538374u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETPOSE_RESPONSE: u32 = 1765842779u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETSTARTPOSE_REQUEST: u32 = 1766476325u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_BRAKECONTROL_RESPONSE: u32 = 1767656144u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVLIO_RESPONSE: u32 = 1768452774u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETSTIFFNESS_REQUEST: u32 = 1816824210u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOINSTANT_REQUEST: u32 = 1820942438u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELL_REQUEST: u32 = 1884994413u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVC_RESPONSE: u32 = 1909381618u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINREGS_RESPONSE: u32 = 1938841576u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CONTINUE_REQUEST: u32 = 1952075933u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDO_RESPONSE: u32 = 1990999323u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVL_REQUEST: u32 = 2027839431u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENDRTOFFSET_RESPONSE: u32 = 2048151568u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJIO_RESPONSE: u32 = 2056258728u32;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT: u32 = 2062206021u32;
    pub const WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION: u32 = 2076999440u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST: u32 = 2078656193u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTRTOFFSET_RESPONSE: u32 = 2097204487u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEROBOT_RESPONSE: u32 = 2097344339u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTINT_RESPONSE: u32 = 2115233882u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETHOLDREGS_REQUEST: u32 = 2149806870u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_AI_RESPONSE: u32 = 2160891150u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCLOSE_RESPONSE: u32 = 2170570010u32;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY: u32 = 2170580265u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_POWERON_REQUEST: u32 = 2172559764u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOP_RESPONSE: u32 = 2197258601u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPAYLOAD_REQUEST: u32 = 2212243130u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDI_REQUEST: u32 = 2256213573u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_EMERGENCYSTOP_RESPONSE: u32 = 2260270691u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENDRTOFFSET_REQUEST: u32 = 2268780028u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUP_REQUEST: u32 = 2285739546u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH: u32 = 2294980202u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_MSG_TOOLVECTORACTUAL: u32 = 2310183869u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVL_RESPONSE: u32 = 2317326045u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETSTARTPOSE_RESPONSE: u32 = 2321442939u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPOSTCOLLISIONMODE_RESPONSE: u32 = 2330308279u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTINT_REQUEST: u32 = 2338105386u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSESOLUTION_REQUEST: u32 = 2338118335u32;
    pub const WIRE_TYPE_SHAPE_MSGS_MSG_MESH: u32 = 2377203833u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERROR_RESPONSE: u32 = 2433970742u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSESOLUTION_RESPONSE: u32 = 2442984773u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDOINSTANT_REQUEST: u32 = 2449005200u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETTOOLDO_REQUEST: u32 = 2450281071u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RESETROBOT_RESPONSE: u32 = 2494782935u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CLEARERROR_REQUEST: u32 = 2499307893u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DRAGSENSIVITY_REQUEST: u32 = 2499772590u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETWORKZONEENABLE_RESPONSE: u32 = 2552830760u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSEKIN_REQUEST: u32 = 2564378642u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETFORCE_RESPONSE: u32 = 2564527705u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTBOOL_RESPONSE: u32 = 2580312184u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELJ_REQUEST: u32 = 2586170131u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERROR_REQUEST: u32 = 2586184218u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTFLOAT_RESPONSE: u32 = 2593188527u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTRTOFFSET_REQUEST: u32 = 2639549209u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTDRAG_RESPONSE: u32 = 2645227634u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPMOVEJOG_REQUEST: u32 = 2658292627u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLTOOL_RESPONSE: u32 = 2659155601u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUP_RESPONSE: u32 = 2665834548u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLPOWER_REQUEST: u32 = 2667727771u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVEMODE_REQUEST: u32 = 2673534702u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEFTSENSOR_REQUEST: u32 = 2704127891u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL: u32 = 2709551861u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL_RESPONSE: u32 = 2719163274u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST: u32 = 2728878210u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_REQUESTCONTROL_REQUEST: u32 = 2743120866u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUPDEC_REQUEST: u32 = 2747402748u32;
    pub const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: u32 = 2749373673u32;
    pub const WIRE_TYPE_MOVEIT_MSGS_MSG_ATTACHEDCOLLISIONOBJECT: u32 = 2766414990u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOLLISIONLEVEL_REQUEST: u32 = 2772469970u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETSTIFFNESS_RESPONSE: u32 = 2780700222u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETBACKDISTANCE_RESPONSE: u32 = 2806212504u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CP_REQUEST: u32 = 2808828535u32;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE: u32 = 2818941008u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUP_RESPONSE: u32 = 2834269640u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETFORCE_REQUEST: u32 = 2858169947u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SIXFORCEHOME_RESPONSE: u32 = 2861265636u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ARC_RESPONSE: u32 = 2902768656u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETUSER_REQUEST: u32 = 2943645851u32;
    pub const WIRE_TYPE_MOVEIT_MSGS_MSG_DISPLAYTRAJECTORY: u32 = 2960653970u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DISABLEROBOT_REQUEST: u32 = 2967690644u32;
    pub const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST: u32 = 2975255862u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDEVIATION_RESPONSE: u32 = 2980966252u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVESPEED_RESPONSE: u32 = 3004001984u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELJ_RESPONSE: u32 = 3012858305u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVEJOG_RESPONSE: u32 = 3044920649u32;
    pub const WIRE_TYPE_SHAPE_MSGS_MSG_MESHTRIANGLE: u32 = 3059935537u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_POSITIVEKIN_REQUEST: u32 = 3086772871u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNTO_REQUEST: u32 = 3086855492u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCFORCEMODE_REQUEST: u32 = 3123191449u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CLEARERROR_RESPONSE: u32 = 3138216395u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCELIMIT_RESPONSE: u32 = 3163264105u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DISABLEROBOT_RESPONSE: u32 = 3180829560u32;
    pub const WIRE_TYPE_SHAPE_MSGS_MSG_SOLIDPRIMITIVE: u32 = 3186201064u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVESPEED_REQUEST: u32 = 3201024812u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTBOOL_RESPONSE: u32 = 3223095291u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTBOOL_RESPONSE: u32 = 3242965471u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETANGLE_REQUEST: u32 = 3244087147u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDO_RESPONSE: u32 = 3245479529u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETAO_REQUEST: u32 = 3248632812u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCOFF_REQUEST: u32 = 3249660112u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCESPEEDLIMIT_RESPONSE: u32 = 3251624470u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJTOOL_RESPONSE: u32 = 3265482511u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJUSER_REQUEST: u32 = 3267164752u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCTOOL_RESPONSE: u32 = 3278885493u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDO_REQUEST: u32 = 3281140549u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVC_REQUEST: u32 = 3299913902u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLESAFESKIN_REQUEST: u32 = 3302257723u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL485_REQUEST: u32 = 3316298345u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFEWALLENABLE_RESPONSE: u32 = 3320695282u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_MSG_ROBOTSTATUS: u32 = 3359732348u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVLIO_REQUEST: u32 = 3387583818u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCTOOL_REQUEST: u32 = 3397373359u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVL_REQUEST: u32 = 3452729374u32;
    pub const WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTTRAJECTORY: u32 = 3463828636u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_AO_RESPONSE: u32 = 3474546060u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETMASS_RESPONSE: u32 = 3488061935u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE: u32 = 3490289368u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCREATE_RESPONSE: u32 = 3501400826u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON: u32 = 3525738587u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJ_REQUEST: u32 = 3526533940u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: u32 = 3542516987u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEROBOT_REQUEST: u32 = 3583421549u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETHOLDREGS_RESPONSE: u32 = 3591787882u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCESPEEDLIMIT_REQUEST: u32 = 3603617658u32;
    pub const WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO: u32 = 3610239674u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOINSTANT_RESPONSE: u32 = 3610316730u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDEVIATION_REQUEST: u32 = 3626445536u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM: u32 = 3634546013u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE: u32 = 3637406015u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOP_RESPONSE: u32 = 3640960548u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTBOOL_REQUEST: u32 = 3648279700u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVL_RESPONSE: u32 = 3669767010u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTFLOAT_REQUEST: u32 = 3677599985u32;
    pub const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY: u32 = 3690838273u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCCOLLISIONSWITCH_REQUEST: u32 = 3723914641u32;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT: u32 = 3732943991u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RESETROBOT_REQUEST: u32 = 3761767401u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCCOLLISIONSWITCH_RESPONSE: u32 = 3775785935u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTDRAG_REQUEST: u32 = 3775997998u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLAI_RESPONSE: u32 = 3779780052u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDAMPING_RESPONSE: u32 = 3790544423u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTBOOL_REQUEST: u32 = 3824995553u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNSCRIPT_RESPONSE: u32 = 3871941986u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOLLISIONLEVEL_RESPONSE: u32 = 3879407998u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DO_RESPONSE: u32 = 3880767487u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETWORKZONEENABLE_REQUEST: u32 = 3956718404u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOL_REQUEST: u32 = 3957377878u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_AO_REQUEST: u32 = 3975267712u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCURRENTCOMMANDID_RESPONSE: u32 = 4001919069u32;
    pub const WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID: u32 = 4013926049u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_USER_REQUEST: u32 = 4029205819u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLESAFESKIN_RESPONSE: u32 = 4062109113u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJTOOL_REQUEST: u32 = 4063344593u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSRTUCREATE_RESPONSE: u32 = 4069416757u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CIRCLE_RESPONSE: u32 = 4096859700u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSRTUCREATE_REQUEST: u32 = 4100064879u32;
    pub const WIRE_TYPE_SHAPE_MSGS_MSG_PLANE: u32 = 4102875366u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK: u32 = 4103457345u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPOSTCOLLISIONMODE_REQUEST: u32 = 4138367817u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SPEEDFACTOR_REQUEST: u32 = 4143945356u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPMOVEJOG_RESPONSE: u32 = 4160936769u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNTO_RESPONSE: u32 = 4185395496u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLUSER_REQUEST: u32 = 4193700834u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ROBOTMODE_REQUEST: u32 = 4193882979u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCELIMIT_REQUEST: u32 = 4204300267u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_REQUESTCONTROL_RESPONSE: u32 = 4205074382u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUP_REQUEST: u32 = 4212686692u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFESKIN_RESPONSE: u32 = 4214013904u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCE_REQUEST: u32 = 4231576732u32;
    pub const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DI_RESPONSE: u32 = 4249379589u32;
}

pub mod official_constants {
    //! All official IDL / SDK constants registered for this platform.
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED: i32 = 6i32;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED: i32 = 1i32;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED: i32 = 5i32;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING: i32 = 3i32;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING: i32 = 2i32;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED: i32 = 4i32;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN: i32 = 0i32;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED: i32 = 3i32;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE: i32 = 0i32;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED: i32 = 1i32;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID: i32 = 2i32;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED: i32 = -5i32;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL: i32 = -1i32;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS: i32 = -2i32;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP: i32 = -3i32;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED: i32 = -4i32;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL: i32 = 0i32;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION: i32 = 5i32;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION: i32 = 4i32;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS: i32 = 1i32;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS: i32 = 2i32;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS: i32 = 3i32;
    pub const CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_ADD: i32 = 0i32;
    pub const CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_APPEND: i32 = 2i32;
    pub const CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_MOVE: i32 = 3i32;
    pub const CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_REMOVE: i32 = 1i32;
    pub const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX: i32 = 1i32;
    pub const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_X: i32 = 0i32;
    pub const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_Y: i32 = 1i32;
    pub const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_Z: i32 = 2i32;
    pub const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE: i32 = 4i32;
    pub const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE_HEIGHT: i32 = 0i32;
    pub const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE_RADIUS: i32 = 1i32;
    pub const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER: i32 = 3i32;
    pub const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER_HEIGHT: i32 = 0i32;
    pub const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER_RADIUS: i32 = 1i32;
    pub const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_PRISM: i32 = 5i32;
    pub const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_PRISM_HEIGHT: i32 = 0i32;
    pub const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_SPHERE: i32 = 2i32;
    pub const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_SPHERE_RADIUS: i32 = 0i32;
}

const OFFICIAL_RECORD_CHUNKS: &[&str] = &[
    ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,dobot_msgs_v4/msg/RobotStatus,dobot_msgs_v4/msg/ToolVectorActual,dobot_msgs_v4/srv/AI_Request,dobot_msgs_v4/srv/AI_Response,dobot_msgs_v4/srv/AOInstant_Request,dobot_msgs_v4/srv/AOInstant_Response,dobot_msgs_v4/srv/AO_Request,dobot_msgs_v4/srv/AO_Response,dobot_msgs_v4/srv/AccJ_Request,dobot_msgs_v4/srv/AccJ_Response,dobot_msgs_v4/srv/AccL_Request,dobot_msgs_v4/srv/AccL_Response,dobot_msgs_v4/srv/Arc_Request,dobot_msgs_v4/srv/Arc_Response,dobot_msgs_v4/srv/BrakeControl_Request,dobot_msgs_v4/srv/BrakeControl_Response,dobot_msgs_v4/srv/CP_Request,dobot_msgs_v4/srv/CP_Response,dobot_msgs_v4/srv/CalcTool_Request,dobot_msgs_v4/srv/CalcTool_Response,dobot_msgs_v4/srv/CalcUser_Request,dobot_msgs_v4/srv/CalcUser_Response,dobot_msgs_v4/srv/CheckOddMovC_Request,dobot_msgs_v4/srv/CheckOddMovC_Response,dobot_msgs_v4/srv/CheckOddMovJ_Request,dobot_msgs_v4/srv/CheckOddMovJ_Response,dobot_msgs_v4/srv/CheckOddMovL_Request,dobot_msgs_v4/srv/CheckOddMovL_Response,dobot_msgs_v4/srv/Circle_Request,dobot_msgs_v4/srv/Circle_Response,dobot_msgs_v4/srv/ClearError_Request,",
    ",dobot_msgs_v4/srv/ClearError_Response,dobot_msgs_v4/srv/Continue_Request,dobot_msgs_v4/srv/Continue_Response,dobot_msgs_v4/srv/DIGroupDEC_Request,dobot_msgs_v4/srv/DIGroupDEC_Response,dobot_msgs_v4/srv/DIGroup_Request,dobot_msgs_v4/srv/DIGroup_Response,dobot_msgs_v4/srv/DI_Request,dobot_msgs_v4/srv/DI_Response,dobot_msgs_v4/srv/DOGroupDEC_Request,dobot_msgs_v4/srv/DOGroupDEC_Response,dobot_msgs_v4/srv/DOGroup_Request,dobot_msgs_v4/srv/DOGroup_Response,dobot_msgs_v4/srv/DOInstant_Request,dobot_msgs_v4/srv/DOInstant_Response,dobot_msgs_v4/srv/DO_Request,dobot_msgs_v4/srv/DO_Response,dobot_msgs_v4/srv/DisableRobot_Request,dobot_msgs_v4/srv/DisableRobot_Response,dobot_msgs_v4/srv/DragSensivity_Request,dobot_msgs_v4/srv/DragSensivity_Response,dobot_msgs_v4/srv/EmergencyStop_Request,dobot_msgs_v4/srv/EmergencyStop_Response,dobot_msgs_v4/srv/EnableFTSensor_Request,dobot_msgs_v4/srv/EnableFTSensor_Response,dobot_msgs_v4/srv/EnableRobot_Request,dobot_msgs_v4/srv/EnableRobot_Response,dobot_msgs_v4/srv/EnableSafeSkin_Request,dobot_msgs_v4/srv/EnableSafeSkin_Response,dobot_msgs_v4/srv/EndRTOffset_Request,dobot_msgs_v4/srv/EndRTOffset_Response,dobot_msgs_v4/srv/FCCollisionSwitch_Request,dobot_msgs_v4/srv/FCCollisionSwitch_Response,dobot_msgs_v4/srv/FCForceMode_Request,dobot_msgs_v4/srv/FCForceMode_Response,dobot_msgs_v4/srv/FCOff_Request,dobot_msgs_v4/srv/FCOff_Response,dobot_msgs_v4/srv/FCSetDamping_Request,dobot_msgs_v4/srv/FCSetDamping_Response,dobot_msgs_v4/srv/FCSetDeviation_Request,dobot_msgs_v4/srv/FCSetDeviation_Response,dobot_msgs_v4/srv/FCSetForceLimit_Request,dobot_msgs_v4/srv/FCSetForceLimit_Response,dobot_msgs_v4/srv/FCSetForceSpeedLimit_Request,dobot_msgs_v4/srv/FCSetForceSpeedLimit_Response,dobot_msgs_v4/srv/FCSetForce_Request,dobot_msgs_v4/srv/FCSetForce_Response,",
    ",dobot_msgs_v4/srv/FCSetMass_Request,dobot_msgs_v4/srv/FCSetMass_Response,dobot_msgs_v4/srv/FCSetStiffness_Request,dobot_msgs_v4/srv/FCSetStiffness_Response,dobot_msgs_v4/srv/ForceDriveMode_Request,dobot_msgs_v4/srv/ForceDriveMode_Response,dobot_msgs_v4/srv/ForceDriveSpeed_Request,dobot_msgs_v4/srv/ForceDriveSpeed_Response,dobot_msgs_v4/srv/GetAO_Request,dobot_msgs_v4/srv/GetAO_Response,dobot_msgs_v4/srv/GetAngle_Request,dobot_msgs_v4/srv/GetAngle_Response,dobot_msgs_v4/srv/GetCoils_Request,dobot_msgs_v4/srv/GetCoils_Response,dobot_msgs_v4/srv/GetCurrentCommandId_Request,dobot_msgs_v4/srv/GetCurrentCommandId_Response,dobot_msgs_v4/srv/GetDOGroupDEC_Request,dobot_msgs_v4/srv/GetDOGroupDEC_Response,dobot_msgs_v4/srv/GetDOGroup_Request,dobot_msgs_v4/srv/GetDOGroup_Response,dobot_msgs_v4/srv/GetDO_Request,dobot_msgs_v4/srv/GetDO_Response,dobot_msgs_v4/srv/GetErrorID_Request,dobot_msgs_v4/srv/GetErrorID_Response,dobot_msgs_v4/srv/GetError_Request,dobot_msgs_v4/srv/GetError_Response,dobot_msgs_v4/srv/GetForce_Request,dobot_msgs_v4/srv/GetForce_Response,dobot_msgs_v4/srv/GetHoldRegs_Request,dobot_msgs_v4/srv/GetHoldRegs_Response,dobot_msgs_v4/srv/GetInBits_Request,dobot_msgs_v4/srv/GetInBits_Response,dobot_msgs_v4/srv/GetInRegs_Request,dobot_msgs_v4/srv/GetInRegs_Response,dobot_msgs_v4/srv/GetInputBool_Request,dobot_msgs_v4/srv/GetInputBool_Response,dobot_msgs_v4/srv/GetInputFloat_Request,dobot_msgs_v4/srv/GetInputFloat_Response,dobot_msgs_v4/srv/GetInputInt_Request,dobot_msgs_v4/srv/GetInputInt_Response,dobot_msgs_v4/srv/GetOutputBool_Request,dobot_msgs_v4/srv/GetOutputBool_Response,dobot_msgs_v4/srv/GetOutputFloat_Request,dobot_msgs_v4/srv/GetOutputFloat_Response,dobot_msgs_v4/srv/GetOutputInt_Request,dobot_msgs_v4/srv/GetOutputInt_Response,dobot_msgs_v4/srv/GetPose_Request,",
    ",dobot_msgs_v4/srv/GetPose_Response,dobot_msgs_v4/srv/GetStartPose_Request,dobot_msgs_v4/srv/GetStartPose_Response,dobot_msgs_v4/srv/GetToolDO_Request,dobot_msgs_v4/srv/GetToolDO_Response,dobot_msgs_v4/srv/InverseKin_Request,dobot_msgs_v4/srv/InverseKin_Response,dobot_msgs_v4/srv/InverseSolution_Request,dobot_msgs_v4/srv/InverseSolution_Response,dobot_msgs_v4/srv/ModbusClose_Request,dobot_msgs_v4/srv/ModbusClose_Response,dobot_msgs_v4/srv/ModbusCreate_Request,dobot_msgs_v4/srv/ModbusCreate_Response,dobot_msgs_v4/srv/ModbusRTUCreate_Request,dobot_msgs_v4/srv/ModbusRTUCreate_Response,dobot_msgs_v4/srv/MovJIO_Request,dobot_msgs_v4/srv/MovJIO_Response,dobot_msgs_v4/srv/MovJ_Request,dobot_msgs_v4/srv/MovJ_Response,dobot_msgs_v4/srv/MovLIO_Request,dobot_msgs_v4/srv/MovLIO_Response,dobot_msgs_v4/srv/MovL_Request,dobot_msgs_v4/srv/MovL_Response,dobot_msgs_v4/srv/MoveJog_Request,dobot_msgs_v4/srv/MoveJog_Response,dobot_msgs_v4/srv/Pause_Request,dobot_msgs_v4/srv/Pause_Response,dobot_msgs_v4/srv/PositiveKin_Request,dobot_msgs_v4/srv/PositiveKin_Response,dobot_msgs_v4/srv/PowerOn_Request,dobot_msgs_v4/srv/PowerOn_Response,dobot_msgs_v4/srv/RelJointMovJ_Request,dobot_msgs_v4/srv/RelJointMovJ_Response,dobot_msgs_v4/srv/RelMovJTool_Request,dobot_msgs_v4/srv/RelMovJTool_Response,dobot_msgs_v4/srv/RelMovJUser_Request,dobot_msgs_v4/srv/RelMovJUser_Response,dobot_msgs_v4/srv/RelMovLTool_Request,dobot_msgs_v4/srv/RelMovLTool_Response,dobot_msgs_v4/srv/RelMovLUser_Request,dobot_msgs_v4/srv/RelMovLUser_Response,dobot_msgs_v4/srv/RequestControl_Request,dobot_msgs_v4/srv/RequestControl_Response,dobot_msgs_v4/srv/ResetRobot_Request,dobot_msgs_v4/srv/ResetRobot_Response,dobot_msgs_v4/srv/RobotMode_Request,dobot_msgs_v4/srv/RobotMode_Response,dobot_msgs_v4/srv/RunScript_Request,",
    ",dobot_msgs_v4/srv/RunScript_Response,dobot_msgs_v4/srv/RunTo_Request,dobot_msgs_v4/srv/RunTo_Response,dobot_msgs_v4/srv/ServoJ_Request,dobot_msgs_v4/srv/ServoJ_Response,dobot_msgs_v4/srv/ServoP_Request,dobot_msgs_v4/srv/ServoP_Response,dobot_msgs_v4/srv/SetBackDistance_Request,dobot_msgs_v4/srv/SetBackDistance_Response,dobot_msgs_v4/srv/SetCoils_Request,dobot_msgs_v4/srv/SetCoils_Response,dobot_msgs_v4/srv/SetCollisionLevel_Request,dobot_msgs_v4/srv/SetCollisionLevel_Response,dobot_msgs_v4/srv/SetFCCollision_Request,dobot_msgs_v4/srv/SetFCCollision_Response,dobot_msgs_v4/srv/SetHoldRegs_Request,dobot_msgs_v4/srv/SetHoldRegs_Response,dobot_msgs_v4/srv/SetOutputBool_Request,dobot_msgs_v4/srv/SetOutputBool_Response,dobot_msgs_v4/srv/SetOutputFloat_Request,dobot_msgs_v4/srv/SetOutputFloat_Response,dobot_msgs_v4/srv/SetOutputInt_Request,dobot_msgs_v4/srv/SetOutputInt_Response,dobot_msgs_v4/srv/SetPayload_Request,dobot_msgs_v4/srv/SetPayload_Response,dobot_msgs_v4/srv/SetPostCollisionMode_Request,dobot_msgs_v4/srv/SetPostCollisionMode_Response,dobot_msgs_v4/srv/SetSafeSkin_Request,dobot_msgs_v4/srv/SetSafeSkin_Response,dobot_msgs_v4/srv/SetSafeWallEnable_Request,dobot_msgs_v4/srv/SetSafeWallEnable_Response,dobot_msgs_v4/srv/SetTool485_Request,dobot_msgs_v4/srv/SetTool485_Response,dobot_msgs_v4/srv/SetToolMode_Request,dobot_msgs_v4/srv/SetToolMode_Response,dobot_msgs_v4/srv/SetToolPower_Request,dobot_msgs_v4/srv/SetToolPower_Response,dobot_msgs_v4/srv/SetTool_Request,dobot_msgs_v4/srv/SetTool_Response,dobot_msgs_v4/srv/SetUser_Request,dobot_msgs_v4/srv/SetUser_Response,dobot_msgs_v4/srv/SetWorkZoneEnable_Request,dobot_msgs_v4/srv/SetWorkZoneEnable_Response,dobot_msgs_v4/srv/SixForceHome_Request,dobot_msgs_v4/srv/SixForceHome_Response,dobot_msgs_v4/srv/SpeedFactor_Request,",
    ",dobot_msgs_v4/srv/SpeedFactor_Response,dobot_msgs_v4/srv/StartDrag_Request,dobot_msgs_v4/srv/StartDrag_Response,dobot_msgs_v4/srv/StartPath_Request,dobot_msgs_v4/srv/StartPath_Response,dobot_msgs_v4/srv/StartRTOffset_Request,dobot_msgs_v4/srv/StartRTOffset_Response,dobot_msgs_v4/srv/StopDrag_Request,dobot_msgs_v4/srv/StopDrag_Response,dobot_msgs_v4/srv/StopMoveJog_Request,dobot_msgs_v4/srv/StopMoveJog_Response,dobot_msgs_v4/srv/Stop_Request,dobot_msgs_v4/srv/Stop_Response,dobot_msgs_v4/srv/TcpDashboard_Request,dobot_msgs_v4/srv/TcpDashboard_Response,dobot_msgs_v4/srv/ToolAI_Request,dobot_msgs_v4/srv/ToolAI_Response,dobot_msgs_v4/srv/ToolDI_Request,dobot_msgs_v4/srv/ToolDI_Response,dobot_msgs_v4/srv/ToolDOInstant_Request,dobot_msgs_v4/srv/ToolDOInstant_Response,dobot_msgs_v4/srv/ToolDO_Request,dobot_msgs_v4/srv/ToolDO_Response,dobot_msgs_v4/srv/Tool_Request,dobot_msgs_v4/srv/Tool_Response,dobot_msgs_v4/srv/User_Request,dobot_msgs_v4/srv/User_Response,dobot_msgs_v4/srv/VelJ_Request,dobot_msgs_v4/srv/VelJ_Response,dobot_msgs_v4/srv/VelL_Request,dobot_msgs_v4/srv/VelL_Response,geometry_msgs/msg/Point,geometry_msgs/msg/Point32,geometry_msgs/msg/Polygon,geometry_msgs/msg/Pose,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/Vector3,geometry_msgs/msg/Wrench,moveit_msgs/msg/AttachedCollisionObject,moveit_msgs/msg/CollisionObject,moveit_msgs/msg/DisplayTrajectory,moveit_msgs/msg/RobotState,moveit_msgs/msg/RobotTrajectory,object_recognition_msgs/msg/ObjectType,sensor_msgs/msg/JointState,sensor_msgs/msg/MultiDOFJointState,shape_msgs/msg/Mesh,shape_msgs/msg/MeshTriangle,shape_msgs/msg/Plane,shape_msgs/msg/SolidPrimitive,std_msgs/msg/Header,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,",
    ",trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,",
];
const ROUTE_CHUNKS: &[&str] = &[
    ",/amr/state,/emergency/state,/hands/state,/lower/state,/main/nodes/state,/posctl/state,/algs/GetFsmId,/algs/ReloadArmSkillsData,/algs/SendActionMapping,/algs/SetControlMode,/algs/SetFsmId,/algs/SetVel,/algs/executeAction,/gcontrol/AMRNavigateToTag,/amr/cmd,/clear/errors,",
];
const FEEDBACK_ROUTE_CHUNKS: &[&str] = &[
    ",/amr/state,/emergency/state,/hands/state,/lower/state,/main/nodes/state,/posctl/state,",
];
const COMMAND_ROUTE_CHUNKS: &[&str] = &[
    ",/algs/GetFsmId,/algs/ReloadArmSkillsData,/algs/SendActionMapping,/algs/SetControlMode,/algs/SetFsmId,/algs/SetVel,/algs/executeAction,/gcontrol/AMRNavigateToTag,/amr/cmd,/clear/errors,",
];

fn chunk_contains(chunks: &[&str], name: &str) -> bool {
    let nb = name.as_bytes();
    if nb.is_empty() || nb.contains(&b',') { return false; }
    for &chunk in chunks {
        let cb = chunk.as_bytes();
        if cb.len() < nb.len() + 2 { continue; }
        let limit = cb.len() - nb.len() - 1;
        let mut pos = 0usize;
        while pos < limit {
            let Some(rel) = cb[pos..limit].iter().position(|&b| b == b',') else { break; };
            let idx = pos + rel;
            if &cb[idx + 1..idx + 1 + nb.len()] == nb && cb[idx + 1 + nb.len()] == b',' {
                return true;
            }
            pos = idx + 1;
        }
    }
    false
}

pub fn has_official_record(name: &str) -> bool { chunk_contains(OFFICIAL_RECORD_CHUNKS, name) }
pub fn has_route(endpoint: &str) -> bool { chunk_contains(ROUTE_CHUNKS, endpoint) }
pub fn route_role(endpoint: &str) -> Option<&'static str> {
    if chunk_contains(FEEDBACK_ROUTE_CHUNKS, endpoint) { return Some("feedback"); }
    if chunk_contains(COMMAND_ROUTE_CHUNKS, endpoint) { return Some("command"); }
    None
}
pub fn agp_page_count(total_len: u64, page_cap: u32) -> u64 {
    if total_len == 0 || page_cap == 0 { return 0; }
    let cap = page_cap as u64;
    (total_len - 1) / cap + 1
}

pub fn rt_op_name(type_id: u32) -> Option<&'static str> {
    let _ = type_id; None
}

/// AGP\1 24-byte attachment paging frame: [AGP\1 | flags_u32 | total_len_u64 | page_offset_u32 | page_len_u32 | payload].
#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct AgpPage<'a> {
    pub flags: u32,
    pub total_len: u64,
    pub page_offset: u32,
    pub page_len: u32,
    pub payload: &'a [u8],
}

impl<'a> AgpPage<'a> {
    pub const HEADER_LEN: usize = 24;
    pub const MAGIC: [u8; 4] = [0x41, 0x47, 0x50, 0x01];

    pub fn encode(flags: u32, total_len: u64, page_offset: u32, payload: &[u8], out: &mut [u8]) -> Option<usize> {
        let plen_u64 = payload.len() as u64;
        if plen_u64 > (u32::MAX as u64) { return None; }
        let end = (page_offset as u64).checked_add(plen_u64)?;
        if end > total_len { return None; }
        let need = 24usize.checked_add(payload.len())?;
        if out.len() < need { return None; }
        out[0..4].copy_from_slice(&Self::MAGIC);
        out[4..8].copy_from_slice(&flags.to_le_bytes());
        out[8..16].copy_from_slice(&total_len.to_le_bytes());
        out[16..20].copy_from_slice(&page_offset.to_le_bytes());
        out[20..24].copy_from_slice(&(payload.len() as u32).to_le_bytes());
        out[24..need].copy_from_slice(payload);
        Some(need)
    }

    pub fn decode(frame: &'a [u8]) -> Option<Self> {
        if frame.len() < 24 || frame[0..4] != Self::MAGIC { return None; }
        let flags = u32::from_le_bytes(frame[4..8].try_into().ok()?);
        let total_len = u64::from_le_bytes(frame[8..16].try_into().ok()?);
        let page_offset = u32::from_le_bytes(frame[16..20].try_into().ok()?);
        let page_len = u32::from_le_bytes(frame[20..24].try_into().ok()?);
        if 24u64.checked_add(page_len as u64)? != (frame.len() as u64) { return None; }
        if (page_offset as u64).checked_add(page_len as u64)? > total_len { return None; }
        Some(Self { flags, total_len, page_offset, page_len, payload: &frame[24..] })
    }
}

pub mod raw {
    //! Raw Wasm host imports for module `uwvm_ros_v2.platform_extension.dobot.v1`.
    #[link(wasm_import_module = "uwvm_ros_v2.platform_extension.dobot.v1")]
    extern "C" {
        pub fn version() -> u32;
        pub fn profile() -> u32;
        #[link_name = "wire.decode"]
        pub fn decode(type_id: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64) -> u32;
        #[link_name = "wire.encode"]
        pub fn encode(type_and_order: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64) -> u32;
        #[link_name = "feedback.submit"]
        pub fn feedback_submit(cap: u64, memory: u32, req: u64, size: u64, out: u64, cap_out: u64, written: u64) -> u32;
        #[link_name = "feedback.take"]
        pub fn feedback_take(cap: u64, memory: u32, req: u64, size: u64, out: u64, cap_out: u64, written: u64) -> u32;
        #[link_name = "command.submit"]
        pub fn command_submit(cap: u64, memory: u32, req: u64, size: u64, out: u64, cap_out: u64, written: u64) -> u32;
        #[link_name = "command.result"]
        pub fn command_result(cap: u64, memory: u32, req: u64, size: u64, out: u64, cap_out: u64, written: u64) -> u32;
    }
}

/// Canonical sample wire frame for offline verification.
pub const SAMPLE_FRAME: [u8; 6] = [
    0x00, 0x01, 0x00, 0x00, 0x00, 0x01
];

#[derive(Debug, Copy, Clone, PartialEq)]
pub struct ObservationRecord {
    wire: [u8; 9],
    positions: [usize; 2],
    wire_len: usize,
    pub is_enable: bool,
    pub is_connected: bool,
}

impl ObservationRecord {
    pub const SAMPLE_LEN: usize = 6;

    pub const fn sample() -> Self {
        Self {
            wire: [0; 9], wire_len: 0, positions: [0; 2],
            is_enable: false,
            is_connected: true,
        }
    }

    pub fn decode(data: &[u8]) -> Option<Self> {
        const REQS: [(usize, usize); 2] = [
            (0, 0),
            (1, 0),
        ];
        let mut bits = [0u64; 2];
        let mut positions = [0usize; 2];
        let mut wire = [0u8; 9];
        wire.get_mut(..data.len())?.copy_from_slice(data);
        if !super::project_batch_obs(data, &REQS, &mut bits, &mut positions) { return None; }
        Some(Self {
            wire, positions, wire_len: data.len(),
            is_enable: bits[0] != 0,
            is_connected: bits[1] != 0,
        })
    }

    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        let frame = if self.wire_len == 0 { &SAMPLE_FRAME[..] } else { &self.wire[..self.wire_len] };
        out.get_mut(..frame.len())?.copy_from_slice(frame);
        let at0 = if self.wire_len == 0 { 4 } else { self.positions[0] };
        out[at0] = if self.is_enable { 1 } else { 0 };
        let at1 = if self.wire_len == 0 { 5 } else { self.positions[1] };
        out[at1] = if self.is_connected { 1 } else { 0 };
        Some(frame.len())
    }
}

pub struct DriverEnvelope;

impl DriverEnvelope {
    pub fn encode_command(sequence: u64, payload: &[u8], out: &mut [u8]) -> Option<usize> {
        let need = 8usize.checked_add(payload.len())?;
        if out.len() < need { return None; }
        out[..8].copy_from_slice(&sequence.to_le_bytes());
        out[8..need].copy_from_slice(payload);
        Some(need)
    }

    pub fn decode_feedback(frame: &[u8]) -> Option<(u64, &[u8])> {
        if frame.len() < 8 { return None; }
        let seq = u64::from_le_bytes(frame[..8].try_into().ok()?);
        Some((seq, &frame[8..]))
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct IoResult {
    pub status: u32,
    pub written: usize,
}

#[derive(Debug, Copy, Clone)]
pub struct RobotClient {
    pub memory_index: u32,
    pub capability: u64,
}

impl RobotClient {
    pub const fn new(memory_index: u32, capability: u64) -> Self {
        Self { memory_index, capability }
    }

    pub fn version(&self) -> u32 {
        unsafe { raw::version() }
    }

    pub fn profile(&self) -> u32 {
        unsafe { raw::profile() }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn encode_wire_at(&self, selector: u64, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::encode(selector, self.memory_index, src, size, dst, capacity, written) }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn decode_wire_at(&self, selector: u64, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::decode(selector, self.memory_index, src, size, dst, capacity, written) }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn feedback_submit_at(&self, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::feedback_submit(self.capability, self.memory_index, src, size, dst, capacity, written) }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn feedback_take_at(&self, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::feedback_take(self.capability, self.memory_index, src, size, dst, capacity, written) }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn command_submit_at(&self, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::command_submit(self.capability, self.memory_index, src, size, dst, capacity, written) }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn command_result_at(&self, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::command_result(self.capability, self.memory_index, src, size, dst, capacity, written) }
    }

    #[inline(always)]
    fn io_addrs(src: &[u8], dst: &mut [u8], dummy: &mut [u8; 1]) -> (u64, u64, u64, u64) {
        let s_ptr = if src.is_empty() { dummy.as_ptr() } else { src.as_ptr() };
        let d_ptr = if dst.is_empty() { dummy.as_mut_ptr() } else { dst.as_mut_ptr() };
        (s_ptr as usize as u64, src.len() as u64, d_ptr as usize as u64, dst.len() as u64)
    }

    pub fn encode_wire(&self, type_id: u32, big_endian: bool, src: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(src, dst, &mut dummy);
        let sel = (type_id as u64) | if big_endian { BIG_ENDIAN_CDR_FLAG } else { 0 };
        if self.memory_index != 0 { return Err(22); }
        let st = unsafe { raw::encode(sel, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        if st == 0 { Ok(written as usize) } else { Err(st) }
    }

    pub fn decode_wire(&self, type_id: u32, rmw_buffer: bool, src: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(src, dst, &mut dummy);
        let sel = (type_id as u64) | if rmw_buffer { RMW_BUFFER_FLAG } else { 0 };
        if self.memory_index != 0 { return Err(22); }
        let st = unsafe { raw::decode(sel, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        if st == 0 { Ok(written as usize) } else { Err(st) }
    }

    pub fn feedback_submit_io(&self, req: &[u8], dst: &mut [u8]) -> IoResult {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(req, dst, &mut dummy);
        if self.memory_index != 0 { return IoResult { status: 22, written: 0 }; }
        let st = unsafe { raw::feedback_submit(self.capability, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        IoResult { status: st, written: written as usize }
    }

    pub fn feedback_submit(&self, req: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.feedback_submit_io(req, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn feedback_take_io(&self, req: &[u8], dst: &mut [u8]) -> IoResult {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(req, dst, &mut dummy);
        if self.memory_index != 0 { return IoResult { status: 22, written: 0 }; }
        let st = unsafe { raw::feedback_take(self.capability, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        IoResult { status: st, written: written as usize }
    }

    pub fn feedback_take(&self, req: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.feedback_take_io(req, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn command_submit_io(&self, req: &[u8], dst: &mut [u8]) -> IoResult {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(req, dst, &mut dummy);
        if self.memory_index != 0 { return IoResult { status: 22, written: 0 }; }
        let st = unsafe { raw::command_submit(self.capability, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        IoResult { status: st, written: written as usize }
    }

    pub fn command_submit(&self, req: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.command_submit_io(req, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn command_result_io(&self, req: &[u8], dst: &mut [u8]) -> IoResult {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(req, dst, &mut dummy);
        if self.memory_index != 0 { return IoResult { status: 22, written: 0 }; }
        let st = unsafe { raw::command_result(self.capability, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        IoResult { status: st, written: written as usize }
    }

    pub fn command_result(&self, req: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.command_result_io(req, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn submit_command_seq_io(&self, seq: u64, payload: &[u8], dst: &mut [u8]) -> IoResult {
        let mut env = [0u8; 520];
        let Some(n) = DriverEnvelope::encode_command(seq, payload, &mut env) else { return IoResult { status: 22, written: 0 }; };
        self.command_submit_io(&env[..n], dst)
    }

    pub fn submit_feedback_seq_io(&self, seq: u64, payload: &[u8], dst: &mut [u8]) -> IoResult {
        let mut env = [0u8; 520];
        let Some(n) = DriverEnvelope::encode_command(seq, payload, &mut env) else { return IoResult { status: 22, written: 0 }; };
        self.feedback_submit_io(&env[..n], dst)
    }

    pub fn submit_command_seq(&self, seq: u64, payload: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.submit_command_seq_io(seq, payload, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn submit_feedback_seq(&self, seq: u64, payload: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.submit_feedback_seq_io(seq, payload, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn encode_observation_wire(&self, rec: &ObservationRecord, type_id: u32, big_endian: bool, dst: &mut [u8]) -> Result<usize, u32> {
        let mut raw = [0u8; 9];
        let n = rec.encode(&mut raw).ok_or(22u32)?;
        self.encode_wire(type_id, big_endian, &raw[..n], dst)
    }

    pub fn decode_observation(&self, data: &[u8]) -> Option<ObservationRecord> {
        ObservationRecord::decode(data)
    }

    pub fn encode_observation(&self, rec: &ObservationRecord, out: &mut [u8]) -> Option<usize> {
        rec.encode(out)
    }
}

pub const DOMAIN_DOF: usize = 6;
pub const DOMAIN_CONTROL_HZ: u32 = 250u32;
pub const DOBOT_MODE_INIT: i32 = 1;
pub const DOBOT_MODE_BRAKE_OPEN: i32 = 2;
pub const DOBOT_MODE_POWEROFF: i32 = 3;
pub const DOBOT_MODE_DISABLED: i32 = 4;
pub const DOBOT_MODE_ENABLE: i32 = 5;
pub const DOBOT_MODE_RUNNING: i32 = 7;
pub const DOBOT_MODE_ERROR: i32 = 9;
pub const DOBOT_SERVOJ_READY: i32 = 1;

#[inline]
fn wros_read_i32_le(b: &[u8], off: usize) -> i32 {
    i32::from_le_bytes([b[off], b[off + 1], b[off + 2], b[off + 3]])
}
#[inline]
fn wros_write_i32_le(b: &mut [u8], off: usize, v: i32) {
    b[off..off + 4].copy_from_slice(&v.to_le_bytes());
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct DobotDashboardModeCmd {
    pub dashboard_op_code: i32,
    pub speed_factor_pct: i32,
    pub payload_g: i32,
    pub user_frame_idx: i32,
    pub clear_alarm_bit: i32,
}
impl DobotDashboardModeCmd {
    pub const MAGIC: i32 = 1464993793;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            dashboard_op_code: 5,
            speed_factor_pct: 60,
            payload_g: 1500,
            user_frame_idx: 0,
            clear_alarm_bit: 1,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            dashboard_op_code: 99,
            speed_factor_pct: 60,
            payload_g: 1500,
            user_frame_idx: 0,
            clear_alarm_bit: 1,
        }
    }
    pub fn validate(&self) -> bool {
        if self.dashboard_op_code < 1 || self.dashboard_op_code > 11 { return false; }
        if self.speed_factor_pct < 1 || self.speed_factor_pct > 100 { return false; }
        if self.payload_g < 0 || self.payload_g > 20000 { return false; }
        if self.user_frame_idx < 0 || self.user_frame_idx > 9 { return false; }
        if self.clear_alarm_bit < 0 || self.clear_alarm_bit > 1 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.dashboard_op_code);
        wros_write_i32_le(out, 8, self.speed_factor_pct);
        wros_write_i32_le(out, 12, self.payload_g);
        wros_write_i32_le(out, 16, self.user_frame_idx);
        wros_write_i32_le(out, 20, self.clear_alarm_bit);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            dashboard_op_code: wros_read_i32_le(data, 4),
            speed_factor_pct: wros_read_i32_le(data, 8),
            payload_g: wros_read_i32_le(data, 12),
            user_frame_idx: wros_read_i32_le(data, 16),
            clear_alarm_bit: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct DobotMovJServoCmd {
    pub motion_cmd_code: i32,
    pub axis_index: i32,
    pub target_mdeg: i32,
    pub vel_ratio_pct: i32,
    pub acc_ratio_pct: i32,
}
impl DobotMovJServoCmd {
    pub const MAGIC: i32 = 1464993794;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            motion_cmd_code: 1,
            axis_index: 1,
            target_mdeg: 30000,
            vel_ratio_pct: 50,
            acc_ratio_pct: 45,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            motion_cmd_code: 40,
            axis_index: 1,
            target_mdeg: 30000,
            vel_ratio_pct: 50,
            acc_ratio_pct: 45,
        }
    }
    pub fn validate(&self) -> bool {
        if self.motion_cmd_code < 0 || self.motion_cmd_code > 5 { return false; }
        if self.axis_index < 0 || self.axis_index > 5 { return false; }
        if self.target_mdeg < -360000 || self.target_mdeg > 360000 { return false; }
        if self.vel_ratio_pct < 1 || self.vel_ratio_pct > 100 { return false; }
        if self.acc_ratio_pct < 1 || self.acc_ratio_pct > 100 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.motion_cmd_code);
        wros_write_i32_le(out, 8, self.axis_index);
        wros_write_i32_le(out, 12, self.target_mdeg);
        wros_write_i32_le(out, 16, self.vel_ratio_pct);
        wros_write_i32_le(out, 20, self.acc_ratio_pct);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            motion_cmd_code: wros_read_i32_le(data, 4),
            axis_index: wros_read_i32_le(data, 8),
            target_mdeg: wros_read_i32_le(data, 12),
            vel_ratio_pct: wros_read_i32_le(data, 16),
            acc_ratio_pct: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct DobotToolIoCmd {
    pub tool_do_idx: i32,
    pub tool_do_state: i32,
    pub tool_ao_mv: i32,
    pub collision_lvl: i32,
    pub suction_enable_bit: i32,
}
impl DobotToolIoCmd {
    pub const MAGIC: i32 = 1464993795;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            tool_do_idx: 1,
            tool_do_state: 1,
            tool_ao_mv: 5000,
            collision_lvl: 3,
            suction_enable_bit: 1,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            tool_do_idx: 128,
            tool_do_state: 1,
            tool_ao_mv: 5000,
            collision_lvl: 3,
            suction_enable_bit: 1,
        }
    }
    pub fn validate(&self) -> bool {
        if self.tool_do_idx < 0 || self.tool_do_idx > 15 { return false; }
        if self.tool_do_state < 0 || self.tool_do_state > 1 { return false; }
        if self.tool_ao_mv < 0 || self.tool_ao_mv > 10000 { return false; }
        if self.collision_lvl < 0 || self.collision_lvl > 5 { return false; }
        if self.suction_enable_bit < 0 || self.suction_enable_bit > 1 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.tool_do_idx);
        wros_write_i32_le(out, 8, self.tool_do_state);
        wros_write_i32_le(out, 12, self.tool_ao_mv);
        wros_write_i32_le(out, 16, self.collision_lvl);
        wros_write_i32_le(out, 20, self.suction_enable_bit);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            tool_do_idx: wros_read_i32_le(data, 4),
            tool_do_state: wros_read_i32_le(data, 8),
            tool_ao_mv: wros_read_i32_le(data, 12),
            collision_lvl: wros_read_i32_le(data, 16),
            suction_enable_bit: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct DobotRealtimeTelemetry {
    pub robot_mode_code: i32,
    pub error_status_flag: i32,
    pub speed_scaling_pct: i32,
    pub actual_q_mdeg: i32,
    pub tool_di_mask: i32,
}
impl DobotRealtimeTelemetry {
    pub const MAGIC: i32 = 1464993796;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            robot_mode_code: 5,
            error_status_flag: 0,
            speed_scaling_pct: 60,
            actual_q_mdeg: 29980,
            tool_di_mask: 3,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            robot_mode_code: 99,
            error_status_flag: 0,
            speed_scaling_pct: 60,
            actual_q_mdeg: 29980,
            tool_di_mask: 3,
        }
    }
    pub fn validate(&self) -> bool {
        if self.robot_mode_code < 1 || self.robot_mode_code > 11 { return false; }
        if self.error_status_flag < 0 || self.error_status_flag > 1 { return false; }
        if self.speed_scaling_pct < 0 || self.speed_scaling_pct > 100 { return false; }
        if self.actual_q_mdeg < -360000 || self.actual_q_mdeg > 360000 { return false; }
        if self.tool_di_mask < 0 || self.tool_di_mask > 255 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.robot_mode_code);
        wros_write_i32_le(out, 8, self.error_status_flag);
        wros_write_i32_le(out, 12, self.speed_scaling_pct);
        wros_write_i32_le(out, 16, self.actual_q_mdeg);
        wros_write_i32_le(out, 20, self.tool_di_mask);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            robot_mode_code: wros_read_i32_le(data, 4),
            error_status_flag: wros_read_i32_le(data, 8),
            speed_scaling_pct: wros_read_i32_le(data, 12),
            actual_q_mdeg: wros_read_i32_le(data, 16),
            tool_di_mask: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct DobotDashboardClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl DobotDashboardClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn enable_and_clear_error_io(&mut self, cmd: &DobotDashboardModeCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn enable_and_clear_error(&mut self, cmd: &DobotDashboardModeCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.enable_and_clear_error_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct DobotMotionMoveClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl DobotMotionMoveClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn send_mov_j_or_servo_j_io(&mut self, cmd: &DobotMovJServoCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn send_mov_j_or_servo_j(&mut self, cmd: &DobotMovJServoCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.send_mov_j_or_servo_j_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct DobotToolIoGripperClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl DobotToolIoGripperClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn set_tool_digital_output_io(&mut self, cmd: &DobotToolIoCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn set_tool_digital_output(&mut self, cmd: &DobotToolIoCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.set_tool_digital_output_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct DobotRealtimeTelemetryClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl DobotRealtimeTelemetryClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn read_robot_status_packet_io(&mut self, cmd: &DobotRealtimeTelemetry, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_feedback_seq_io(seq, &wire, dst)
    }
    pub fn read_robot_status_packet(&mut self, cmd: &DobotRealtimeTelemetry, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.read_robot_status_packet_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

const NATIVE_METHOD_CHUNKS: &[&str] = &[
    ",DobotDashboard::EnableRobot,DobotDashboard::DisableRobot,DobotDashboard::ClearError,DobotDashboard::ResetRobot,DobotDashboard::SpeedFactor,DobotDashboard::SetPayload,DobotDashboard::EmergencyStop,DobotDashboard::RobotMode,DobotMotion::MovJ,DobotMotion::MovL,DobotMotion::ServoJ,DobotMotion::ServoP,DobotMotion::Sync,DobotIO::ToolDO,DobotIO::DO,DobotFeed::GetFeedBackStatus,",
];
const NATIVE_GROUP_CHUNKS: &[&str] = &[
    ",dobot_msgs_v4,dobot_tcp4,dobot_tcp6,",
];
pub fn has_native_method(name: &str) -> bool { chunk_contains(NATIVE_METHOD_CHUNKS, name) }
pub fn has_native_group(name: &str) -> bool { chunk_contains(NATIVE_GROUP_CHUNKS, name) }
pub const NATIVE_GROUP_COUNT: usize = 3;
pub const MUJOCO_SUBMIT_BYTES: usize = 288;
pub const MUJOCO_RESULT_BYTES: usize = 40;
pub const MUJOCO_STATUS_OUT_OF_RANGE: u64 = 13;
pub const MUJOCO_MODEL: &str = "urdf/cr16_robot.urdf";
pub const MUJOCO_JOINT: &str = "joint1";
pub const MUJOCO_ACTUATOR: &str = "";
pub const MUJOCO_ACTUATION: &str = "urdf-joint-effort";
pub const MUJOCO_NQ: usize = 6;
pub const MUJOCO_NV: usize = 6;
pub const MUJOCO_NU: usize = 0;
pub const MUJOCO_DIRECT_STEPS: u32 = 128;
pub const MUJOCO_DIRECT_POS_URAD: i64 = -3247;

static MUJOCO_SUBMIT_TEMPLATE_288: [u8; 288] = [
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

#[inline]
pub const fn mujoco_admit_target_mrad(angle_mrad: i32) -> bool {
    angle_mrad >= -1000 && angle_mrad <= 1000
}

#[inline]
pub const fn mujoco_compute_pd_milli(target_mrad: i32, qpos_mrad: i32, qvel_mrad_s: i32) -> i32 {
    let diff = (target_mrad as i64) - (qpos_mrad as i64);
    let num = 2000i64 * diff - 100i64 * (qvel_mrad_s as i64);
    let q = num / 1000i64;
    if q > 1000i64 { 1000 } else if q < -1000i64 { -1000 } else { q as i32 }
}

pub fn mujoco_encode_driver_submit(seq: u64, deadline_ns: u64, angle_mrad: i32, out: &mut [u8]) -> Option<usize> {
    if out.len() < 288 || !mujoco_admit_target_mrad(angle_mrad) { return None; }
    out[..288].copy_from_slice(&MUJOCO_SUBMIT_TEMPLATE_288);
    out[0..8].copy_from_slice(&seq.to_le_bytes());
    out[8..16].copy_from_slice(&deadline_ns.to_le_bytes());
    out[32..40].copy_from_slice(&seq.to_le_bytes());
    let abits: u64 = ((angle_mrad as f64) / 1000.0f64).to_bits();
    out[256..264].copy_from_slice(&abits.to_le_bytes());
    out[280..288].copy_from_slice(&deadline_ns.to_le_bytes());
    Some(288)
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct MujocoDriverResult {
    pub remote_status: u64,
    pub body_len: u64,
    pub echoed_seq: u64,
}

pub fn mujoco_decode_driver_result(frame: &[u8]) -> Option<MujocoDriverResult> {
    if frame.len() < 24 { return None; }
    let remote_status = u64::from_le_bytes([frame[0], frame[1], frame[2], frame[3], frame[4], frame[5], frame[6], frame[7]]);
    let body_len = u64::from_le_bytes([frame[8], frame[9], frame[10], frame[11], frame[12], frame[13], frame[14], frame[15]]);
    let echoed_seq = u64::from_le_bytes([frame[16], frame[17], frame[18], frame[19], frame[20], frame[21], frame[22], frame[23]]);
    Some(MujocoDriverResult { remote_status, body_len, echoed_seq })
}
