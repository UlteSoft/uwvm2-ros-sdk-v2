# Complete franka Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.
import wros_platform_obs

const ExtensionModule* = "uwvm_ros_v2.platform_extension.franka.v1"
const DefaultVersion* = 198145'u32
const DefaultProfileId* = 2696821091'u32
const HasProfile* = true
const HasRt* = true
const BigEndianCdrFlag* = 1'u64 shl 32
const RmwBufferFlag* = 1'u64 shl 33
const WireTypeCount* = 172
const ProfileCount* = 121
const OfficialRecordCount* = 200
const OfficialConstantCount* = 89
const RouteCount* = 13431
const RouteSampleCount* = 16
const FeedbackRouteCount* = 2039
const CommandRouteCount* = 11392
const RtOpCount* = 14
const NativeMethodCount* = 122

const PROFILE_LIBFRANKA_0_1_0* = 3150428748'u32
const PROFILE_LIBFRANKA_0_10_0* = 2160523800'u32
const PROFILE_LIBFRANKA_0_11_0* = 1738811519'u32
const PROFILE_LIBFRANKA_0_12_0* = 2860076366'u32
const PROFILE_LIBFRANKA_0_12_1* = 2876853985'u32
const PROFILE_LIBFRANKA_0_13_0* = 290828853'u32
const PROFILE_LIBFRANKA_0_13_1* = 274051234'u32
const PROFILE_LIBFRANKA_0_13_2* = 257273615'u32
const PROFILE_LIBFRANKA_0_13_3* = 240495996'u32
const PROFILE_LIBFRANKA_0_13_4* = 223718377'u32
const PROFILE_LIBFRANKA_0_13_5* = 206940758'u32
const PROFILE_LIBFRANKA_0_13_6* = 190163139'u32
const PROFILE_LIBFRANKA_0_14_0* = 2893388428'u32
const PROFILE_LIBFRANKA_0_14_1* = 2910166047'u32
const PROFILE_LIBFRANKA_0_14_2* = 2926943666'u32
const PROFILE_LIBFRANKA_0_15_0* = 313798323'u32
const PROFILE_LIBFRANKA_0_15_1* = 297020704'u32
const PROFILE_LIBFRANKA_0_15_2* = 347353561'u32
const PROFILE_LIBFRANKA_0_15_3* = 330575942'u32
const PROFILE_LIBFRANKA_0_16_0* = 3587718114'u32
const PROFILE_LIBFRANKA_0_16_1* = 3604495733'u32
const PROFILE_LIBFRANKA_0_17_0* = 3166005833'u32
const PROFILE_LIBFRANKA_0_18_0* = 1473598112'u32
const PROFILE_LIBFRANKA_0_18_1* = 1490375731'u32
const PROFILE_LIBFRANKA_0_18_2* = 1507153350'u32
const PROFILE_LIBFRANKA_0_19_0* = 1583546759'u32
const PROFILE_LIBFRANKA_0_2_0* = 3423046153'u32
const PROFILE_LIBFRANKA_0_20_0* = 248562299'u32
const PROFILE_LIBFRANKA_0_20_1* = 231784680'u32
const PROFILE_LIBFRANKA_0_20_2* = 282117537'u32
const PROFILE_LIBFRANKA_0_20_3* = 265339918'u32
const PROFILE_LIBFRANKA_0_20_4* = 315672775'u32
const PROFILE_LIBFRANKA_0_20_5* = 298895156'u32
const PROFILE_LIBFRANKA_0_21_0* = 670274580'u32
const PROFILE_LIBFRANKA_0_21_1* = 687052199'u32
const PROFILE_LIBFRANKA_0_21_2* = 703829818'u32
const PROFILE_LIBFRANKA_0_21_3* = 720607437'u32
const PROFILE_LIBFRANKA_0_3_0* = 3844758434'u32
const PROFILE_LIBFRANKA_0_4_0* = 1995851839'u32
const PROFILE_LIBFRANKA_0_5_0* = 2417564120'u32
const PROFILE_LIBFRANKA_0_6_0* = 547869173'u32
const PROFILE_LIBFRANKA_0_7_0* = 3117116686'u32
const PROFILE_LIBFRANKA_0_7_1* = 3133894305'u32
const PROFILE_LIBFRANKA_0_8_0* = 2568228827'u32
const PROFILE_LIBFRANKA_0_9_0* = 842509044'u32
const PROFILE_LIBFRANKA_0_9_1* = 859286663'u32
const PROFILE_LIBFRANKA_0_9_2* = 876064282'u32
const PROFILE_PYLIBFRANKA_0_20_2* = 338020798'u32
const PROFILE_PYLIBFRANKA_0_20_3* = 354798417'u32
const PROFILE_PYLIBFRANKA_0_20_4* = 371576036'u32
const PROFILE_PYLIBFRANKA_0_20_5* = 388353655'u32
const PROFILE_PYLIBFRANKA_0_21_1* = 4160942956'u32
const PROFILE_PYLIBFRANKA_0_21_2* = 4211275813'u32
const PROFILE_PYLIBFRANKA_0_21_3* = 4194498194'u32
const PROFILE_ROS1_0_1_0* = 207590073'u32
const PROFILE_ROS1_0_1_1* = 190812454'u32
const PROFILE_ROS1_0_1_2* = 174034835'u32
const PROFILE_ROS1_0_10_0* = 1183551211'u32
const PROFILE_ROS1_0_10_1* = 1166773592'u32
const PROFILE_ROS1_0_10_2* = 1217106449'u32
const PROFILE_ROS1_0_2_0* = 2061719548'u32
const PROFILE_ROS1_0_2_1* = 2078497167'u32
const PROFILE_ROS1_0_2_2* = 2095274786'u32
const PROFILE_ROS1_0_3_0* = 1640007267'u32
const PROFILE_ROS1_0_4_0* = 2038750078'u32
const PROFILE_ROS1_0_4_1* = 2055527697'u32
const PROFILE_ROS1_0_5_0* = 3774915621'u32
const PROFILE_ROS1_0_6_0* = 3486732744'u32
const PROFILE_ROS1_0_7_0* = 907142639'u32
const PROFILE_ROS1_0_7_1* = 890365020'u32
const PROFILE_ROS1_0_8_0* = 484483354'u32
const PROFILE_ROS1_0_8_1* = 501260973'u32
const PROFILE_ROS1_0_8_2* = 450928116'u32
const PROFILE_ROS1_0_9_0* = 52325313'u32
const PROFILE_ROS1_0_9_1* = 35547694'u32
const PROFILE_ROS2_0_1_0* = 1271179488'u32
const PROFILE_ROS2_0_1_10* = 479725433'u32
const PROFILE_ROS2_0_1_11* = 462947814'u32
const PROFILE_ROS2_0_1_12* = 446170195'u32
const PROFILE_ROS2_0_1_13* = 429392576'u32
const PROFILE_ROS2_0_1_15* = 530058290'u32
const PROFILE_ROS2_0_1_3* = 1321512345'u32
const PROFILE_ROS2_0_1_4* = 1338289964'u32
const PROFILE_ROS2_0_1_5* = 1355067583'u32
const PROFILE_ROS2_0_1_6* = 1371845202'u32
const PROFILE_ROS2_0_1_7* = 1388622821'u32
const PROFILE_ROS2_0_1_8* = 1405400440'u32
const PROFILE_ROS2_0_1_9* = 1422178059'u32
const PROFILE_ROS2_1_0_0* = 3676036820'u32
const PROFILE_ROS2_1_0_1* = 3692814439'u32
const PROFILE_ROS2_1_0_2* = 3709592058'u32
const PROFILE_ROS2_1_1_0* = 3254324539'u32
const PROFILE_ROS2_2_0_0* = 222466029'u32
const PROFILE_ROS2_2_0_1* = 205688410'u32
const PROFILE_ROS2_2_0_2* = 188910791'u32
const PROFILE_ROS2_2_0_3* = 172133172'u32
const PROFILE_ROS2_2_0_4* = 155355553'u32
const PROFILE_ROS2_2_1_0* = 107294502'u32
const PROFILE_ROS2_2_2_0* = 1665225815'u32
const PROFILE_ROS2_2_3_0* = 1555277168'u32
const PROFILE_ROS2_2_4_0* = 3113208481'u32
const PROFILE_ROS2_2_5_0* = 1377042938'u32
const PROFILE_ROS2_2_5_1* = 1393820557'u32
const PROFILE_ROS2_2_6_0* = 2392867563'u32
const PROFILE_ROS2_2_7_0* = 2825025604'u32
const PROFILE_ROS2_2_7_1* = 2841803223'u32
const PROFILE_ROS2_3_0_0* = 2522597594'u32
const PROFILE_ROS2_3_1_0* = 2090439553'u32
const PROFILE_ROS2_3_1_1* = 2073661934'u32
const PROFILE_ROS2_3_2_0* = 1802256676'u32
const PROFILE_ROS2_3_2_1* = 1819034295'u32
const PROFILE_ROS2_3_2_2* = 1835811914'u32
const PROFILE_ROS2_3_3_0* = 3538422219'u32
const PROFILE_ROS2_3_4_0* = 1252849158'u32
const PROFILE_ROS2_3_4_1* = 1269626777'u32
const PROFILE_ROS2_3_5_0* = 3515452749'u32
const PROFILE_ROS2_3_5_1* = 3498675130'u32
const PROFILE_ROS2_3_5_2* = 3481897511'u32
const PROFILE_ROS2_3_5_3* = 3465119892'u32
const PROFILE_ROS2_3_6_0* = 2680043472'u32
const PROFILE_ROS2_3_6_1* = 2696821091'u32
const WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_SENDGOAL_REQUEST* = 26861737'u32
const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_STATES_9DD3F8A317F8_REQUEST* = 28580658'u32
const WIRE_TYPE_SENSOR_MSGS_MSG_BATTERYSTATE* = 92045115'u32
const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS* = 120001644'u32
const WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_RESULT* = 169612047'u32
const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_INFO_1DE64150D95E_RESPONSE* = 174931075'u32
const WIRE_TYPE_FRANKA_MSGS_SRV_SETTCPFRAME_REQUEST* = 179576370'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT* = 190631043'u32
const WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETSPINESTATE_RESPONSE* = 202607566'u32
const WIRE_TYPE_FRANKA_MSGS_SRV_SETTCPFRAME_RESPONSE* = 222037854'u32
const WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_SPINESTATE* = 229149636'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE* = 233314272'u32
const WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_GETRESULT_REQUEST* = 235347292'u32
const WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_RESULT* = 277953604'u32
const WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHON_RESPONSE* = 280592501'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3* = 330273489'u32
const WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_HALT_RESPONSE* = 380105111'u32
const WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND* = 386927652'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED* = 400168000'u32
const WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_SENDGOAL_REQUEST* = 404153913'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL* = 406361709'u32
const WIRE_TYPE_FRANKA_MSGS_SRV_SETFULLCOLLISIONBEHAVIOR_REQUEST* = 448457499'u32
const WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_SENDGOAL_RESPONSE* = 481395734'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE* = 504552599'u32
const WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_GETRESULT_REQUEST* = 542806126'u32
const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_IS_CHARGING_738335E09B6D_REQUEST* = 614564063'u32
const WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_FEEDBACK* = 627255842'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE* = 674125851'u32
const WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_GETRESULT_RESPONSE* = 703391163'u32
const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_IS_CHARGING_738335E09B6D_RESPONSE* = 757954533'u32
const WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPARAMETERS_REQUEST* = 765262326'u32
const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_STATE_BAD36672C921_RESPONSE* = 771025729'u32
const WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHON_REQUEST* = 810821551'u32
const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_OFF_F66705E962B5_RESPONSE* = 844970356'u32
const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE* = 856739846'u32
const WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_SENDGOAL_REQUEST* = 1025597306'u32
const WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_GOAL* = 1039016086'u32
const WIRE_TYPE_STD_MSGS_MSG_HEADER* = 1051438685'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST* = 1082430533'u32
const WIRE_TYPE_FRANKA_MSGS_SRV_SETLOAD_REQUEST* = 1103391130'u32
const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE* = 1127843338'u32
const WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_RESULT* = 1139690655'u32
const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_INFO_1DE64150D95E_REQUEST* = 1169489373'u32
const WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHOFF_RESPONSE* = 1170734897'u32
const WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_FEEDBACKMESSAGE* = 1225660329'u32
const WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_RESULT* = 1226830404'u32
const WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_FEEDBACKMESSAGE* = 1246216812'u32
const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_TRY_START_WIRELESS_CHARGING_D8926E99DEFC_REQUEST* = 1315100854'u32
const WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_GETRESULT_REQUEST* = 1320202076'u32
const WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_GETRESULT_REQUEST* = 1327966933'u32
const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_START_MOTION_7B3126579025_REQUEST* = 1334204997'u32
const WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_SENDGOAL_RESPONSE* = 1352355064'u32
const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_PARAMETERS_E7423205C996_REQUEST* = 1370595381'u32
const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE* = 1385888647'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE* = 1403995258'u32
const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_STATE_BAD36672C921_REQUEST* = 1413612435'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_ACCEL* = 1445393477'u32
const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_ON_63FC65457FC0_RESPONSE* = 1461439035'u32
const WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_GETRESULT_REQUEST* = 1468558181'u32
const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY* = 1468727807'u32
const WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_SENDGOAL_REQUEST* = 1497749012'u32
const WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_GETRESULT_REQUEST* = 1553841429'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT* = 1571244019'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_INERTIA* = 1593484027'u32
const WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_RESULT* = 1621096399'u32
const WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_SPINEPARAMETERS* = 1625496971'u32
const WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_FEEDBACKMESSAGE* = 1628919209'u32
const WIRE_TYPE_FRANKA_MSGS_SRV_SETSTIFFNESSFRAME_REQUEST* = 1706587520'u32
const WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_SENDGOAL_REQUEST* = 1721025914'u32
const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_OFF_F66705E962B5_REQUEST* = 1727757592'u32
const WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_HALT_REQUEST* = 1759063465'u32
const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_FAULT_RESET_6A1356635B6D_REQUEST* = 1782591349'u32
const WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETSPINESTATE_REQUEST* = 1805987810'u32
const WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_FAULTRESET_REQUEST* = 1862482225'u32
const WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE* = 1872740098'u32
const WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_GOAL* = 1888508601'u32
const WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY* = 1939916691'u32
const WIRE_TYPE_FRANKA_MSGS_MSG_ELBOW* = 1941384227'u32
const WIRE_TYPE_FRANKA_MSGS_MSG_ERRORS* = 1968888547'u32
const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_STOP_WIRELESS_CHARGING_0D3AD4E1A831_REQUEST* = 1970925239'u32
const WIRE_TYPE_FRANKA_MSGS_SRV_SETFULLCOLLISIONBEHAVIOR_RESPONSE* = 2016114201'u32
const WIRE_TYPE_FRANKA_MSGS_SRV_SETFORCETORQUECOLLISIONBEHAVIOR_RESPONSE* = 2055112269'u32
const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT* = 2062206021'u32
const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_FAULT_RESET_6A1356635B6D_RESPONSE* = 2064257995'u32
const WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION* = 2076999440'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST* = 2078656193'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT* = 2159287147'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST* = 2164356777'u32
const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY* = 2170580265'u32
const WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_FEEDBACK* = 2217820413'u32
const WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPOSITION_RESPONSE* = 2232704643'u32
const WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_GETRESULT_RESPONSE* = 2284089328'u32
const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_HALT_MOTION_FB10785DD57B_RESPONSE* = 2287607014'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH* = 2294980202'u32
const WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_SENDGOAL_REQUEST* = 2355596921'u32
const WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_SENDGOAL_RESPONSE* = 2382477975'u32
const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_MOBILE_CHARGING_SYSTEM_STATUS_1E3031166947_REQUEST* = 2407245185'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE* = 2430634955'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK* = 2443909577'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST* = 2481692989'u32
const WIRE_TYPE_FRANKA_MSGS_MSG_TARGETSTATUS* = 2499705607'u32
const WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_FEEDBACK* = 2508624141'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_INERTIASTAMPED* = 2560675523'u32
const WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_FEEDBACK* = 2564137944'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_ACCELSTAMPED* = 2583135253'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE* = 2612483939'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL* = 2709551861'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST* = 2728878210'u32
const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME* = 2749373673'u32
const WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPOSITION_REQUEST* = 2783876061'u32
const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_POSITION_31BECD8DDFFC_RESPONSE* = 2792830924'u32
const WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE* = 2818941008'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3STAMPED* = 2824307337'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED* = 2848275800'u32
const WIRE_TYPE_FRANKA_MSGS_MSG_COLLISIONINDICATORS* = 2867622930'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED* = 2868157576'u32
const WIRE_TYPE_STD_MSGS_MSG_BOOL* = 2889004680'u32
const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_PARAMETERS_E7423205C996_RESPONSE* = 2967587723'u32
const WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPARAMETERS_RESPONSE* = 2972935882'u32
const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST* = 2975255862'u32
const WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_GOAL* = 2979292822'u32
const WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_RESULT* = 3038253594'u32
const WIRE_TYPE_FRANKA_MSGS_SRV_SETFORCETORQUECOLLISIONBEHAVIOR_REQUEST* = 3062975735'u32
const WIRE_TYPE_FRANKA_MSGS_MSG_FRANKAROBOTSTATE* = 3092262346'u32
const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_HALT_MOTION_FB10785DD57B_REQUEST* = 3102730890'u32
const WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_GOAL* = 3110734428'u32
const WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_GETRESULT_RESPONSE* = 3171409643'u32
const WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_GETRESULT_RESPONSE* = 3174275568'u32
const WIRE_TYPE_FRANKA_MSGS_SRV_SETCARTESIANSTIFFNESS_RESPONSE* = 3196941331'u32
const WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_USERLIMITS* = 3214075491'u32
const WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_FEEDBACK* = 3332886562'u32
const WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_FAULTRESET_RESPONSE* = 3341134063'u32
const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_POSITION_31BECD8DDFFC_REQUEST* = 3351620800'u32
const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_START_MOTION_7B3126579025_RESPONSE* = 3354987035'u32
const WIRE_TYPE_FRANKA_MSGS_SRV_SETCARTESIANSTIFFNESS_REQUEST* = 3363372077'u32
const WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_GOAL* = 3366687993'u32
const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_STOP_WIRELESS_CHARGING_0D3AD4E1A831_RESPONSE* = 3459683853'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE* = 3490289368'u32
const WIRE_TYPE_FRANKA_MSGS_MSG_GRASPEPSILON* = 3494655707'u32
const WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE* = 3505427558'u32
const WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_FEEDBACKMESSAGE* = 3536423228'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION* = 3542516987'u32
const WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO* = 3610239674'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE* = 3617021779'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM* = 3634546013'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE* = 3637406015'u32
const WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_FEEDBACKMESSAGE* = 3679247612'u32
const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY* = 3690838273'u32
const WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_SENDGOAL_RESPONSE* = 3691508246'u32
const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT* = 3732943991'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED* = 3741478445'u32
const WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_FEEDBACKMESSAGE* = 3748546959'u32
const WIRE_TYPE_FRANKA_MSGS_SRV_SETJOINTSTIFFNESS_REQUEST* = 3750995219'u32
const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_STATES_9DD3F8A317F8_RESPONSE* = 3795275358'u32
const WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_GOAL* = 3835670089'u32
const WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_GETRESULT_RESPONSE* = 3840813490'u32
const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_ON_63FC65457FC0_REQUEST* = 3852387557'u32
const WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_FEEDBACK* = 3910217405'u32
const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_MOBILE_CHARGING_SYSTEM_STATUS_1E3031166947_RESPONSE* = 3988577023'u32
const WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID* = 4013926049'u32
const WIRE_TYPE_FRANKA_MSGS_SRV_SETLOAD_RESPONSE* = 4016294070'u32
const WIRE_TYPE_FRANKA_MSGS_SRV_SETSTIFFNESSFRAME_RESPONSE* = 4024462732'u32
const WIRE_TYPE_FRANKA_FCI_MSG_HTTPREPLY* = 4048259678'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK* = 4103457345'u32
const WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST* = 4123542794'u32
const WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_SENDGOAL_RESPONSE* = 4127604903'u32
const WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_GETRESULT_RESPONSE* = 4154321835'u32
const WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_SPINEPOSITION* = 4232383136'u32
const WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHOFF_REQUEST* = 4236421635'u32
const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_TRY_START_WIRELESS_CHARGING_D8926E99DEFC_RESPONSE* = 4247756938'u32
const WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_SENDGOAL_RESPONSE* = 4248762343'u32
const WIRE_TYPE_FRANKA_MSGS_SRV_SETJOINTSTIFFNESS_RESPONSE* = 4285933505'u32
const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN* = 0'i32
const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED* = 1'i32
const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING* = 2'i32
const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING* = 3'i32
const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED* = 4'i32
const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED* = 5'i32
const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED* = 6'i32
const CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_REQUEST_SENT* = 0'i32
const CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_REQUEST_RECEIVED* = 1'i32
const CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_RESPONSE_SENT* = 2'i32
const CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_RESPONSE_RECEIVED* = 3'i32
const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE* = 0'i32
const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED* = 1'i32
const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID* = 2'i32
const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED* = 3'i32
const CONST_FRANKA_MSGS_MSG_TARGETSTATUS_IDLE* = 0'i32
const CONST_FRANKA_MSGS_MSG_TARGETSTATUS_EXECUTING* = 1'i32
const CONST_FRANKA_MSGS_MSG_TARGETSTATUS_TARGET_REACHED* = 2'i32
const CONST_FRANKA_MSGS_MSG_TARGETSTATUS_ABORTED* = 3'i32
const CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_OTHER* = 0'i32
const CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_IDLE* = 1'i32
const CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_MOVE* = 2'i32
const CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_GUIDING* = 3'i32
const CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_REFLEX* = 4'i32
const CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_USER_STOPPED* = 5'i32
const CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_AUTOMATIC_ERROR_RECOVERY* = 6'i32
const CONST_FRANKA_CONTROLLERMODE_KCARTESIANIMPEDANCE* = 1'i32
const CONST_FRANKA_CONTROLLERMODE_KJOINTIMPEDANCE* = 0'i32
const CONST_FRANKA_FRAME_KENDEFFECTOR* = 8'i32
const CONST_FRANKA_FRAME_KFLANGE* = 7'i32
const CONST_FRANKA_FRAME_KJOINT1* = 0'i32
const CONST_FRANKA_FRAME_KJOINT2* = 1'i32
const CONST_FRANKA_FRAME_KJOINT3* = 2'i32
const CONST_FRANKA_FRAME_KJOINT4* = 3'i32
const CONST_FRANKA_FRAME_KJOINT5* = 4'i32
const CONST_FRANKA_FRAME_KJOINT6* = 5'i32
const CONST_FRANKA_FRAME_KJOINT7* = 6'i32
const CONST_FRANKA_FRAME_KSTIFFNESS* = 9'i32
const CONST_FRANKA_REALTIMECONFIG_KENFORCE* = 0'i32
const CONST_FRANKA_REALTIMECONFIG_KIGNORE* = 1'i32
const CONST_FRANKA_ROBOTMODE_KAUTOMATICERRORRECOVERY* = 6'i32
const CONST_FRANKA_ROBOTMODE_KGUIDING* = 3'i32
const CONST_FRANKA_ROBOTMODE_KIDLE* = 1'i32
const CONST_FRANKA_ROBOTMODE_KMOVE* = 2'i32
const CONST_FRANKA_ROBOTMODE_KOTHER* = 0'i32
const CONST_FRANKA_ROBOTMODE_KREFLEX* = 4'i32
const CONST_FRANKA_ROBOTMODE_KUSERSTOPPED* = 5'i32
const CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP0* = 0'i32
const CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP1* = 1'i32
const CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP2* = 2'i32
const CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP3* = 3'i32
const CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KGREEN* = 0'i32
const CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KORANGE* = 2'i32
const CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KRED* = 3'i32
const CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KYELLOW* = 1'i32
const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED* = -5'i32
const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL* = -1'i32
const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS* = -2'i32
const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP* = -3'i32
const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED* = -4'i32
const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL* = 0'i32
const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION* = 5'i32
const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION* = 4'i32
const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS* = 1'i32
const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS* = 2'i32
const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS* = 3'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_COLD* = 6'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_DEAD* = 3'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_GOOD* = 1'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERHEAT* = 2'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERVOLTAGE* = 4'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_SAFETY_TIMER_EXPIRE* = 8'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNKNOWN* = 0'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNSPEC_FAILURE* = 5'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_WATCHDOG_TIMER_EXPIRE* = 7'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_CHARGING* = 1'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_DISCHARGING* = 2'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_FULL* = 4'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_NOT_CHARGING* = 3'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_UNKNOWN* = 0'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIFE* = 4'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIMN* = 6'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LION* = 2'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIPO* = 3'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NICD* = 5'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NIMH* = 1'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_TERNARY* = 7'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_UNKNOWN* = 0'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_VRLA* = 8'i32

const OfficialRecordChunks = [
  ",unique_identifier_msgs/msg/UUID,builtin_interfaces/msg/Time,action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,service_msgs/msg/ServiceEventInfo,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,action_msgs/srv/CancelGoal_Event,franka_msgs/action/ErrorRecovery_Feedback,franka_msgs/action/ErrorRecovery_FeedbackMessage,franka_msgs/action/ErrorRecovery_GetResult_Request,franka_msgs/action/ErrorRecovery_Result,franka_msgs/action/ErrorRecovery_GetResult_Response,franka_msgs/action/ErrorRecovery_GetResult_Event,franka_msgs/action/ErrorRecovery_Goal,franka_msgs/action/ErrorRecovery_SendGoal_Request,franka_msgs/action/ErrorRecovery_SendGoal_Response,franka_msgs/action/ErrorRecovery_SendGoal_Event,franka_msgs/action/Grasp_Feedback,franka_msgs/action/Grasp_FeedbackMessage,franka_msgs/action/Grasp_GetResult_Request,franka_msgs/action/Grasp_Result,franka_msgs/action/Grasp_GetResult_Response,franka_msgs/action/Grasp_GetResult_Event,franka_msgs/msg/GraspEpsilon,franka_msgs/action/Grasp_Goal,franka_msgs/action/Grasp_SendGoal_Request,franka_msgs/action/Grasp_SendGoal_Response,franka_msgs/action/Grasp_SendGoal_Event,franka_msgs/action/Homing_Feedback,franka_msgs/action/Homing_FeedbackMessage,franka_msgs/action/Homing_GetResult_Request,franka_msgs/action/Homing_Result,franka_msgs/action/Homing_GetResult_Response,franka_msgs/action/Homing_GetResult_Event,franka_msgs/action/Homing_Goal,franka_msgs/action/Homing_SendGoal_Request,franka_msgs/action/Homing_SendGoal_Response,franka_msgs/action/Homing_SendGoal_Event,franka_msgs/action/Move_Feedback,franka_msgs/action/Move_FeedbackMessage,franka_msgs/action/Move_GetResult_Request,franka_msgs/action/Move_Result,franka_msgs/action/Move_GetResult_Response,",
  ",franka_msgs/action/Move_GetResult_Event,franka_msgs/action/Move_Goal,franka_msgs/action/Move_SendGoal_Request,franka_msgs/action/Move_SendGoal_Response,franka_msgs/action/Move_SendGoal_Event,franka_msgs/msg/TargetStatus,franka_msgs/action/PTPMotion_Feedback,franka_msgs/action/PTPMotion_FeedbackMessage,franka_msgs/action/PTPMotion_GetResult_Request,franka_msgs/action/PTPMotion_Result,franka_msgs/action/PTPMotion_GetResult_Response,franka_msgs/action/PTPMotion_GetResult_Event,franka_msgs/action/PTPMotion_Goal,franka_msgs/action/PTPMotion_SendGoal_Request,franka_msgs/action/PTPMotion_SendGoal_Response,franka_msgs/action/PTPMotion_SendGoal_Event,geometry_msgs/msg/Vector3,franka_msgs/msg/CollisionIndicators,franka_msgs/msg/Elbow,franka_msgs/msg/Errors,std_msgs/msg/Header,sensor_msgs/msg/JointState,geometry_msgs/msg/Wrench,geometry_msgs/msg/WrenchStamped,geometry_msgs/msg/Inertia,geometry_msgs/msg/InertiaStamped,geometry_msgs/msg/Point,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistStamped,geometry_msgs/msg/Accel,geometry_msgs/msg/AccelStamped,geometry_msgs/msg/Vector3Stamped,franka_msgs/msg/FrankaRobotState,franka_msgs/srv/SetCartesianStiffness_Request,franka_msgs/srv/SetCartesianStiffness_Response,franka_msgs/srv/SetCartesianStiffness_Event,franka_msgs/srv/SetForceTorqueCollisionBehavior_Request,franka_msgs/srv/SetForceTorqueCollisionBehavior_Response,franka_msgs/srv/SetForceTorqueCollisionBehavior_Event,franka_msgs/srv/SetFullCollisionBehavior_Request,franka_msgs/srv/SetFullCollisionBehavior_Response,franka_msgs/srv/SetFullCollisionBehavior_Event,franka_msgs/srv/SetJointStiffness_Request,franka_msgs/srv/SetJointStiffness_Response,franka_msgs/srv/SetJointStiffness_Event,",
  ",franka_msgs/srv/SetLoad_Request,franka_msgs/srv/SetLoad_Response,franka_msgs/srv/SetLoad_Event,franka_msgs/srv/SetStiffnessFrame_Request,franka_msgs/srv/SetStiffnessFrame_Response,franka_msgs/srv/SetStiffnessFrame_Event,franka_msgs/srv/SetTCPFrame_Request,franka_msgs/srv/SetTCPFrame_Response,franka_msgs/srv/SetTCPFrame_Event,franka_spine_msgs/action/MoveAbsolute_Feedback,franka_spine_msgs/action/MoveAbsolute_FeedbackMessage,franka_spine_msgs/action/MoveAbsolute_GetResult_Request,franka_spine_msgs/action/MoveAbsolute_Result,franka_spine_msgs/action/MoveAbsolute_GetResult_Response,franka_spine_msgs/action/MoveAbsolute_GetResult_Event,franka_spine_msgs/action/MoveAbsolute_Goal,franka_spine_msgs/action/MoveAbsolute_SendGoal_Request,franka_spine_msgs/action/MoveAbsolute_SendGoal_Response,franka_spine_msgs/action/MoveAbsolute_SendGoal_Event,franka_spine_msgs/msg/UserLimits,franka_spine_msgs/msg/SpineParameters,franka_spine_msgs/msg/SpinePosition,franka_spine_msgs/msg/SpineState,franka_spine_msgs/srv/FaultReset_Request,franka_spine_msgs/srv/FaultReset_Response,franka_spine_msgs/srv/FaultReset_Event,franka_spine_msgs/srv/GetParameters_Request,franka_spine_msgs/srv/GetParameters_Response,franka_spine_msgs/srv/GetParameters_Event,franka_spine_msgs/srv/GetPosition_Request,franka_spine_msgs/srv/GetPosition_Response,franka_spine_msgs/srv/GetPosition_Event,franka_spine_msgs/srv/GetSpineState_Request,franka_spine_msgs/srv/GetSpineState_Response,franka_spine_msgs/srv/GetSpineState_Event,franka_spine_msgs/srv/Halt_Request,franka_spine_msgs/srv/Halt_Response,franka_spine_msgs/srv/Halt_Event,franka_spine_msgs/srv/SwitchOff_Request,franka_spine_msgs/srv/SwitchOff_Response,franka_spine_msgs/srv/SwitchOff_Event,franka_spine_msgs/srv/SwitchOn_Request,franka_spine_msgs/srv/SwitchOn_Response,",
  ",franka_spine_msgs/srv/SwitchOn_Event,builtin_interfaces/msg/Duration,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/action/GripperCommand_Feedback,control_msgs/action/GripperCommand_FeedbackMessage,control_msgs/action/GripperCommand_GetResult_Request,control_msgs/action/GripperCommand_GetResult_Response,control_msgs/action/GripperCommand_Goal,control_msgs/action/GripperCommand_Result,control_msgs/action/GripperCommand_SendGoal_Request,control_msgs/action/GripperCommand_SendGoal_Response,control_msgs/msg/GripperCommand,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,franka_fci/msg/HttpReply,franka_fci/msg/Invoke_BatteryApiClient_get_is_charging_738335e09b6d_Request,franka_fci/msg/Invoke_BatteryApiClient_get_is_charging_738335e09b6d_Response,franka_fci/msg/Invoke_BatteryApiClient_get_mobile_charging_system_status_1e3031166947_Request,franka_fci/msg/Invoke_BatteryApiClient_get_mobile_charging_system_status_1e3031166947_Response,franka_fci/msg/Invoke_BatteryApiClient_get_system_info_1de64150d95e_Request,franka_fci/msg/Invoke_BatteryApiClient_get_system_info_1de64150d95e_Response,franka_fci/msg/Invoke_BatteryApiClient_get_system_states_9dd3f8a317f8_Request,franka_fci/msg/Invoke_BatteryApiClient_get_system_states_9dd3f8a317f8_Response,franka_fci/msg/Invoke_BatteryApiClient_stop_wireless_charging_0d3ad4e1a831_Request,",
  ",franka_fci/msg/Invoke_BatteryApiClient_stop_wireless_charging_0d3ad4e1a831_Response,franka_fci/msg/Invoke_BatteryApiClient_try_start_wireless_charging_d8926e99defc_Request,franka_fci/msg/Invoke_BatteryApiClient_try_start_wireless_charging_d8926e99defc_Response,franka_fci/msg/Invoke_SpineApiClient_fault_reset_6a1356635b6d_Request,franka_fci/msg/Invoke_SpineApiClient_fault_reset_6a1356635b6d_Response,franka_fci/msg/Invoke_SpineApiClient_get_parameters_e7423205c996_Request,franka_fci/msg/Invoke_SpineApiClient_get_parameters_e7423205c996_Response,franka_fci/msg/Invoke_SpineApiClient_get_position_31becd8ddffc_Request,franka_fci/msg/Invoke_SpineApiClient_get_position_31becd8ddffc_Response,franka_fci/msg/Invoke_SpineApiClient_get_state_bad36672c921_Request,franka_fci/msg/Invoke_SpineApiClient_get_state_bad36672c921_Response,franka_fci/msg/Invoke_SpineApiClient_halt_motion_fb10785dd57b_Request,franka_fci/msg/Invoke_SpineApiClient_halt_motion_fb10785dd57b_Response,franka_fci/msg/Invoke_SpineApiClient_start_motion_7b3126579025_Request,franka_fci/msg/Invoke_SpineApiClient_start_motion_7b3126579025_Response,franka_fci/msg/Invoke_SpineApiClient_switch_off_f66705e962b5_Request,franka_fci/msg/Invoke_SpineApiClient_switch_off_f66705e962b5_Response,franka_fci/msg/Invoke_SpineApiClient_switch_on_63fc65457fc0_Request,franka_fci/msg/Invoke_SpineApiClient_switch_on_63fc65457fc0_Response,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/TwistWithCovariance,nav_msgs/msg/Odometry,sensor_msgs/msg/BatteryState,std_msgs/msg/Bool,std_srvs/srv/Trigger_Request,std_srvs/srv/Trigger_Response,tf2_msgs/msg/TFMessage,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,",
  ",trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,",
]
const RouteChunks = [
  ",/libfranka/Gripper/readOnce_2f7ea1253d54,/libfranka/Robot/readOnce_5f240c9df64c,/libfranka/Gripper/readOnce_2f7ea1253d54,/libfranka/Robot/readOnce_5f240c9df64c,/libfranka/VacuumGripper/readOnce_9b95285c9264,/libfranka/ActiveControl/readOnce_3abe296b3955,/libfranka/CartesianPose/CartesianPose_12b492039855,/libfranka/CartesianPose/CartesianPose_b6edc0d63b79,/libfranka/CartesianVelocities/CartesianVelocities_450ef02d4cde,/libfranka/CartesianVelocities/CartesianVelocities_8c0c115a49cb,/libfranka/Duration/Duration_277182aaddc0,/libfranka/Gripper/Gripper_eaf72f5aedab,/libfranka/Gripper/grasp_bce9bca8ab5d,/libfranka/Gripper/homing_1a9dc4f35a5b,/libfranka/Gripper/move_18b6a892ca85,/libfranka/Gripper/stop_c19b42c1db00,",
]
const FeedbackRouteChunks = [
  ",/libfranka/Gripper/readOnce_2f7ea1253d54,/libfranka/Robot/readOnce_5f240c9df64c,/libfranka/VacuumGripper/readOnce_9b95285c9264,/libfranka/ActiveControl/readOnce_3abe296b3955,",
]
const CommandRouteChunks = [
  ",/libfranka/CartesianPose/CartesianPose_12b492039855,/libfranka/CartesianPose/CartesianPose_b6edc0d63b79,/libfranka/CartesianVelocities/CartesianVelocities_450ef02d4cde,/libfranka/CartesianVelocities/CartesianVelocities_8c0c115a49cb,/libfranka/Duration/Duration_277182aaddc0,/libfranka/Gripper/Gripper_eaf72f5aedab,/libfranka/Gripper/grasp_bce9bca8ab5d,/libfranka/Gripper/homing_1a9dc4f35a5b,/libfranka/Gripper/move_18b6a892ca85,/libfranka/Gripper/stop_c19b42c1db00,",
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
  case typeId
  of 1232880649'u32: "gripper_motion_latch"
  of 2109818221'u32: "gripper_motion_latch"
  of 3009754277'u32: "gripper_motion_latch"
  of 4260184489'u32: "gripper_motion_latch"
  of 2718100971'u32: "gripper_motion_latch"
  of 1522955617'u32: "gripper_motion_latch"
  of 3072569626'u32: "gripper_motion_latch"
  of 3217916999'u32: "gripper_motion_latch"
  of 888183795'u32: "gripper_motion_latch"
  of 1540695730'u32: "gripper_motion_latch"
  of 1348431311'u32: "homogeneous_pose_validate"
  of 3155763269'u32: "elbow_sign_validate"
  of 2641506101'u32: "rate_limit_7dof"
  of 1874912192'u32: "lowpass_filter"
  else: ""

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
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.franka.v1"), import_name("version"))) extern uint32_t uwrosv2_nim_plat_franka_version(void);""".}
proc rawVersionImpl(): uint32 {.importc: "uwrosv2_nim_plat_franka_version", cdecl.}
proc rawVersion*(): uint32 {.cdecl.} = rawVersionImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.franka.v1"), import_name("profile"))) extern uint32_t uwrosv2_nim_plat_franka_profile(void);""".}
proc rawProfileImpl(): uint32 {.importc: "uwrosv2_nim_plat_franka_profile", cdecl.}
proc rawProfile*(): uint32 {.cdecl.} = rawProfileImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.franka.v1"), import_name("wire.encode"))) extern uint32_t uwrosv2_nim_plat_franka_wire_encode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawEncodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_franka_wire_encode", cdecl.}
proc rawEncode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawEncodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.franka.v1"), import_name("wire.decode"))) extern uint32_t uwrosv2_nim_plat_franka_wire_decode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawDecodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_franka_wire_decode", cdecl.}
proc rawDecode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawDecodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.franka.v1"), import_name("feedback.submit"))) extern uint32_t uwrosv2_nim_plat_franka_feedback_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_franka_feedback_submit", cdecl.}
proc rawFeedbackSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.franka.v1"), import_name("feedback.take"))) extern uint32_t uwrosv2_nim_plat_franka_feedback_take(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackTakeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_franka_feedback_take", cdecl.}
proc rawFeedbackTake*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackTakeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.franka.v1"), import_name("command.submit"))) extern uint32_t uwrosv2_nim_plat_franka_command_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_franka_command_submit", cdecl.}
proc rawCommandSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.franka.v1"), import_name("command.result"))) extern uint32_t uwrosv2_nim_plat_franka_command_result(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandResultImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_franka_command_result", cdecl.}
proc rawCommandResult*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandResultImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.franka.v1"), import_name("rt.compute"))) extern uint32_t uwrosv2_nim_plat_franka_rt_compute(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawRtComputeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_franka_rt_compute", cdecl.}
proc rawRtCompute*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawRtComputeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.franka.v1"), import_name("rt.validate"))) extern uint32_t uwrosv2_nim_plat_franka_rt_validate(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawRtValidateImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_franka_rt_validate", cdecl.}
proc rawRtValidate*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawRtValidateImpl(a0, a1, a2, a3, a4, a5, a6)

type
  ObservationRecord* = object
    wire: array[87, byte]
    positions: array[5, int]
    wireSize: int
    position*: float64
    desired_position*: float64
    commanded_position*: float64
    commanded_velocity*: float64
    commanded_acceleration*: float64
  RobotClient* = object
    memoryIndex*: uint32
    capability*: uint64

proc sampleObservation*(): ObservationRecord =
  result.position = -1.0'f64
  result.desired_position = 1.0'f64
  result.commanded_position = -1.0'f64
  result.commanded_velocity = -0.0625'f64
  result.commanded_acceleration = -0.25'f64

proc decodeObservation*(data: openArray[byte], recOut: var ObservationRecord): bool =
  if data.len > recOut.wire.len: return false
  recOut.wireSize = data.len
  for i in 0 ..< data.len: recOut.wire[i] = data[i]
  var v_position: float64
  if not read_position(data, 1, v_position, addr recOut.positions[0]): return false
  recOut.position = v_position
  var v_desired_position: float64
  if not read_desired_position(data, 1, v_desired_position, addr recOut.positions[1]): return false
  recOut.desired_position = v_desired_position
  var v_commanded_position: float64
  if not read_commanded_position(data, 1, v_commanded_position, addr recOut.positions[2]): return false
  recOut.commanded_position = v_commanded_position
  var v_commanded_velocity: float64
  if not read_commanded_velocity(data, 1, v_commanded_velocity, addr recOut.positions[3]): return false
  recOut.commanded_velocity = v_commanded_velocity
  var v_commanded_acceleration: float64
  if not read_commanded_acceleration(data, 1, v_commanded_acceleration, addr recOut.positions[4]): return false
  recOut.commanded_acceleration = v_commanded_acceleration
  return true

proc encodeObservation*(rec: ObservationRecord, outBuf: var openArray[byte]): int =
  let size = if rec.wireSize == 0: sampleFrame.len else: rec.wireSize
  if outBuf.len < size: return 0
  for i in 0 ..< size: outBuf[i] = if rec.wireSize == 0: sampleFrame[i] else: rec.wire[i]
  let at0 = if rec.wireSize == 0: 12 else: rec.positions[0]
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
  let u_desired_position = cast[uint64](rec.desired_position)
  outBuf[at1 + 0] = uint8((u_desired_position shr 0) and 0xff'u64)
  outBuf[at1 + 1] = uint8((u_desired_position shr 8) and 0xff'u64)
  outBuf[at1 + 2] = uint8((u_desired_position shr 16) and 0xff'u64)
  outBuf[at1 + 3] = uint8((u_desired_position shr 24) and 0xff'u64)
  outBuf[at1 + 4] = uint8((u_desired_position shr 32) and 0xff'u64)
  outBuf[at1 + 5] = uint8((u_desired_position shr 40) and 0xff'u64)
  outBuf[at1 + 6] = uint8((u_desired_position shr 48) and 0xff'u64)
  outBuf[at1 + 7] = uint8((u_desired_position shr 56) and 0xff'u64)
  if outBuf[1] == 0:
    for k in 0 ..< 4: swap(outBuf[at1+k], outBuf[at1+7-k])
  let at2 = if rec.wireSize == 0: 44 else: rec.positions[2]
  let u_commanded_position = cast[uint64](rec.commanded_position)
  outBuf[at2 + 0] = uint8((u_commanded_position shr 0) and 0xff'u64)
  outBuf[at2 + 1] = uint8((u_commanded_position shr 8) and 0xff'u64)
  outBuf[at2 + 2] = uint8((u_commanded_position shr 16) and 0xff'u64)
  outBuf[at2 + 3] = uint8((u_commanded_position shr 24) and 0xff'u64)
  outBuf[at2 + 4] = uint8((u_commanded_position shr 32) and 0xff'u64)
  outBuf[at2 + 5] = uint8((u_commanded_position shr 40) and 0xff'u64)
  outBuf[at2 + 6] = uint8((u_commanded_position shr 48) and 0xff'u64)
  outBuf[at2 + 7] = uint8((u_commanded_position shr 56) and 0xff'u64)
  if outBuf[1] == 0:
    for k in 0 ..< 4: swap(outBuf[at2+k], outBuf[at2+7-k])
  let at3 = if rec.wireSize == 0: 60 else: rec.positions[3]
  let u_commanded_velocity = cast[uint64](rec.commanded_velocity)
  outBuf[at3 + 0] = uint8((u_commanded_velocity shr 0) and 0xff'u64)
  outBuf[at3 + 1] = uint8((u_commanded_velocity shr 8) and 0xff'u64)
  outBuf[at3 + 2] = uint8((u_commanded_velocity shr 16) and 0xff'u64)
  outBuf[at3 + 3] = uint8((u_commanded_velocity shr 24) and 0xff'u64)
  outBuf[at3 + 4] = uint8((u_commanded_velocity shr 32) and 0xff'u64)
  outBuf[at3 + 5] = uint8((u_commanded_velocity shr 40) and 0xff'u64)
  outBuf[at3 + 6] = uint8((u_commanded_velocity shr 48) and 0xff'u64)
  outBuf[at3 + 7] = uint8((u_commanded_velocity shr 56) and 0xff'u64)
  if outBuf[1] == 0:
    for k in 0 ..< 4: swap(outBuf[at3+k], outBuf[at3+7-k])
  let at4 = if rec.wireSize == 0: 76 else: rec.positions[4]
  let u_commanded_acceleration = cast[uint64](rec.commanded_acceleration)
  outBuf[at4 + 0] = uint8((u_commanded_acceleration shr 0) and 0xff'u64)
  outBuf[at4 + 1] = uint8((u_commanded_acceleration shr 8) and 0xff'u64)
  outBuf[at4 + 2] = uint8((u_commanded_acceleration shr 16) and 0xff'u64)
  outBuf[at4 + 3] = uint8((u_commanded_acceleration shr 24) and 0xff'u64)
  outBuf[at4 + 4] = uint8((u_commanded_acceleration shr 32) and 0xff'u64)
  outBuf[at4 + 5] = uint8((u_commanded_acceleration shr 40) and 0xff'u64)
  outBuf[at4 + 6] = uint8((u_commanded_acceleration shr 48) and 0xff'u64)
  outBuf[at4 + 7] = uint8((u_commanded_acceleration shr 56) and 0xff'u64)
  if outBuf[1] == 0:
    for k in 0 ..< 4: swap(outBuf[at4+k], outBuf[at4+7-k])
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
proc profile*(c: RobotClient): uint32 = rawProfile()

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

proc rtCompute*(c: RobotClient, selector: uint64, src: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if src.len > 0: cast[uint64](unsafeAddr src[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  if c.memoryIndex != 0: return 22
  rawRtCompute(selector, c.memoryIndex, sp, uint64(src.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc rtValidate*(c: RobotClient, selector: uint64, src: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if src.len > 0: cast[uint64](unsafeAddr src[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  if c.memoryIndex != 0: return 22
  rawRtValidate(selector, c.memoryIndex, sp, uint64(src.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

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
  var raw: array[87, byte]
  let n = encodeObservation(rec, raw)
  if n <= 0: return 22'u32
  c.encodeWire(typeId, bigEndian, raw[0 ..< n], dst, writtenOut)

const DomainDof* = 7
const DomainControlHz* = 1000'u32
const FRANKA_MODE_OTHER* = 0'i32
const FRANKA_MODE_IDLE* = 1'i32
const FRANKA_MODE_MOVE* = 2'i32
const FRANKA_MODE_GUIDING* = 3'i32
const FRANKA_MODE_REFLEX* = 4'i32
const FRANKA_MODE_RECOVERY* = 6'i32
const FRANKA_CTRL_JOINT_IMPEDANCE* = 0'i32
const FRANKA_CTRL_CARTESIAN_IMPEDANCE* = 1'i32

proc wrosReadI32Le(b: openArray[byte], off: int): int32 =
  let u = uint32(b[off]) or (uint32(b[off + 1]) shl 8) or (uint32(b[off + 2]) shl 16) or (uint32(b[off + 3]) shl 24)
  cast[int32](u)

proc wrosWriteI32Le(b: var openArray[byte], off: int, v: int32) =
  let u = cast[uint32](v)
  b[off] = uint8(u and 0xff'u32); b[off + 1] = uint8((u shr 8) and 0xff'u32)
  b[off + 2] = uint8((u shr 16) and 0xff'u32); b[off + 3] = uint8((u shr 24) and 0xff'u32)

type
  FrankaModeCmd* = object
    robotModeReq*: int32
    controllerMode*: int32
    errorRecoveryFlag*: int32
    rtEnforceFlag*: int32
    collisionTorqueMnm*: int32
  FrankaJointMotionCmd* = object
    motionTypeCode*: int32
    jointIndex*: int32
    posQMrad*: int32
    velDqMradS*: int32
    torqueTauMnm*: int32
  FrankaGripperGraspCmd* = object
    gripperOpCode*: int32
    targetWidthUm*: int32
    speedUmS*: int32
    graspForceMn*: int32
    epsOuterUm*: int32
  FrankaModelTelemetry* = object
    robotModeState*: int32
    controlRatePct*: int32
    measQMrad*: int32
    extTauMnm*: int32
    contactFlagMask*: int32
  FrankaModeRecoveryClient* = object
    client*: RobotClient
    nextSeq*: uint64
  FrankaArmMotionClient* = object
    client*: RobotClient
    nextSeq*: uint64
  FrankaGripperClient* = object
    client*: RobotClient
    nextSeq*: uint64
  FrankaModelTelemetryClient* = object
    client*: RobotClient
    nextSeq*: uint64
  MujocoDriverResult* = object
    remoteStatus*: uint64
    bodyLen*: uint64
    echoedSeq*: uint64

proc sampleFrankaModeCmd*(): FrankaModeCmd =
  result.robotModeReq = 2'i32
  result.controllerMode = 0'i32
  result.errorRecoveryFlag = 1'i32
  result.rtEnforceFlag = 1'i32
  result.collisionTorqueMnm = 20000'i32

proc validate*(r: FrankaModeCmd): bool =
  if r.robotModeReq < 0'i32 or r.robotModeReq > 6'i32: return false
  if r.controllerMode < 0'i32 or r.controllerMode > 3'i32: return false
  if r.errorRecoveryFlag < 0'i32 or r.errorRecoveryFlag > 1'i32: return false
  if r.rtEnforceFlag < 0'i32 or r.rtEnforceFlag > 1'i32: return false
  if r.collisionTorqueMnm < 1000'i32 or r.collisionTorqueMnm > 100000'i32: return false
  true

proc encode*(r: FrankaModeCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464995329'i32)
  wrosWriteI32Le(outBuf, 4, r.robotModeReq)
  wrosWriteI32Le(outBuf, 8, r.controllerMode)
  wrosWriteI32Le(outBuf, 12, r.errorRecoveryFlag)
  wrosWriteI32Le(outBuf, 16, r.rtEnforceFlag)
  wrosWriteI32Le(outBuf, 20, r.collisionTorqueMnm)
  24

proc decodeFrankaModeCmd*(data: openArray[byte], recOut: var FrankaModeCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464995329'i32: return false
  recOut.robotModeReq = wrosReadI32Le(data, 4)
  recOut.controllerMode = wrosReadI32Le(data, 8)
  recOut.errorRecoveryFlag = wrosReadI32Le(data, 12)
  recOut.rtEnforceFlag = wrosReadI32Le(data, 16)
  recOut.collisionTorqueMnm = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleFrankaJointMotionCmd*(): FrankaJointMotionCmd =
  result.motionTypeCode = 1'i32
  result.jointIndex = 2'i32
  result.posQMrad = 450'i32
  result.velDqMradS = 600'i32
  result.torqueTauMnm = 12000'i32

proc validate*(r: FrankaJointMotionCmd): bool =
  if r.motionTypeCode < 0'i32 or r.motionTypeCode > 3'i32: return false
  if r.jointIndex < 0'i32 or r.jointIndex > 6'i32: return false
  if r.posQMrad < -2897'i32 or r.posQMrad > 2897'i32: return false
  if r.velDqMradS < -2175'i32 or r.velDqMradS > 2175'i32: return false
  if r.torqueTauMnm < -87000'i32 or r.torqueTauMnm > 87000'i32: return false
  true

proc encode*(r: FrankaJointMotionCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464995330'i32)
  wrosWriteI32Le(outBuf, 4, r.motionTypeCode)
  wrosWriteI32Le(outBuf, 8, r.jointIndex)
  wrosWriteI32Le(outBuf, 12, r.posQMrad)
  wrosWriteI32Le(outBuf, 16, r.velDqMradS)
  wrosWriteI32Le(outBuf, 20, r.torqueTauMnm)
  24

proc decodeFrankaJointMotionCmd*(data: openArray[byte], recOut: var FrankaJointMotionCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464995330'i32: return false
  recOut.motionTypeCode = wrosReadI32Le(data, 4)
  recOut.jointIndex = wrosReadI32Le(data, 8)
  recOut.posQMrad = wrosReadI32Le(data, 12)
  recOut.velDqMradS = wrosReadI32Le(data, 16)
  recOut.torqueTauMnm = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleFrankaGripperGraspCmd*(): FrankaGripperGraspCmd =
  result.gripperOpCode = 2'i32
  result.targetWidthUm = 40000'i32
  result.speedUmS = 35000'i32
  result.graspForceMn = 25000'i32
  result.epsOuterUm = 2000'i32

proc validate*(r: FrankaGripperGraspCmd): bool =
  if r.gripperOpCode < 0'i32 or r.gripperOpCode > 3'i32: return false
  if r.targetWidthUm < 0'i32 or r.targetWidthUm > 80000'i32: return false
  if r.speedUmS < 1000'i32 or r.speedUmS > 100000'i32: return false
  if r.graspForceMn < 1000'i32 or r.graspForceMn > 140000'i32: return false
  if r.epsOuterUm < 0'i32 or r.epsOuterUm > 10000'i32: return false
  true

proc encode*(r: FrankaGripperGraspCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464995331'i32)
  wrosWriteI32Le(outBuf, 4, r.gripperOpCode)
  wrosWriteI32Le(outBuf, 8, r.targetWidthUm)
  wrosWriteI32Le(outBuf, 12, r.speedUmS)
  wrosWriteI32Le(outBuf, 16, r.graspForceMn)
  wrosWriteI32Le(outBuf, 20, r.epsOuterUm)
  24

proc decodeFrankaGripperGraspCmd*(data: openArray[byte], recOut: var FrankaGripperGraspCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464995331'i32: return false
  recOut.gripperOpCode = wrosReadI32Le(data, 4)
  recOut.targetWidthUm = wrosReadI32Le(data, 8)
  recOut.speedUmS = wrosReadI32Le(data, 12)
  recOut.graspForceMn = wrosReadI32Le(data, 16)
  recOut.epsOuterUm = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleFrankaModelTelemetry*(): FrankaModelTelemetry =
  result.robotModeState = 2'i32
  result.controlRatePct = 99'i32
  result.measQMrad = 448'i32
  result.extTauMnm = 850'i32
  result.contactFlagMask = 0'i32

proc validate*(r: FrankaModelTelemetry): bool =
  if r.robotModeState < 0'i32 or r.robotModeState > 6'i32: return false
  if r.controlRatePct < 0'i32 or r.controlRatePct > 100'i32: return false
  if r.measQMrad < -2897'i32 or r.measQMrad > 2897'i32: return false
  if r.extTauMnm < -87000'i32 or r.extTauMnm > 87000'i32: return false
  if r.contactFlagMask < 0'i32 or r.contactFlagMask > 127'i32: return false
  true

proc encode*(r: FrankaModelTelemetry, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464995332'i32)
  wrosWriteI32Le(outBuf, 4, r.robotModeState)
  wrosWriteI32Le(outBuf, 8, r.controlRatePct)
  wrosWriteI32Le(outBuf, 12, r.measQMrad)
  wrosWriteI32Le(outBuf, 16, r.extTauMnm)
  wrosWriteI32Le(outBuf, 20, r.contactFlagMask)
  24

proc decodeFrankaModelTelemetry*(data: openArray[byte], recOut: var FrankaModelTelemetry): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464995332'i32: return false
  recOut.robotModeState = wrosReadI32Le(data, 4)
  recOut.controlRatePct = wrosReadI32Le(data, 8)
  recOut.measQMrad = wrosReadI32Le(data, 12)
  recOut.extTauMnm = wrosReadI32Le(data, 16)
  recOut.contactFlagMask = wrosReadI32Le(data, 20)
  recOut.validate()

proc initFrankaModeRecoveryClient*(client: RobotClient): FrankaModeRecoveryClient =
  FrankaModeRecoveryClient(client: client, nextSeq: 1'u64)

proc recoverAndSetCollision*(s: var FrankaModeRecoveryClient, cmd: FrankaModeCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initFrankaArmMotionClient*(client: RobotClient): FrankaArmMotionClient =
  FrankaArmMotionClient(client: client, nextSeq: 1'u64)

proc sendRtJointCommand*(s: var FrankaArmMotionClient, cmd: FrankaJointMotionCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initFrankaGripperClient*(client: RobotClient): FrankaGripperClient =
  FrankaGripperClient(client: client, nextSeq: 1'u64)

proc executeGraspAction*(s: var FrankaGripperClient, cmd: FrankaGripperGraspCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initFrankaModelTelemetryClient*(client: RobotClient): FrankaModelTelemetryClient =
  FrankaModelTelemetryClient(client: client, nextSeq: 1'u64)

proc decodeRobotStateAndElbow*(s: var FrankaModelTelemetryClient, cmd: FrankaModelTelemetry, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitFeedbackSeq(seq, wire, dst, writtenOut)

const NativeMethodChunks = [
  ",franka::Torques::Torques,franka::JointPositions::JointPositions,franka::JointVelocities::JointVelocities,franka::CartesianPose::CartesianPose,franka::CartesianVelocities::CartesianVelocities,franka::MotionFinished,franka::Duration::Duration,franka::Duration::toSec,franka::Duration::toMSec,franka::Errors::Errors,franka::Gripper::Gripper,franka::Gripper::homing,franka::Gripper::grasp,franka::Gripper::move,franka::Gripper::stop,franka::Gripper::readOnce,franka::Gripper::serverVersion,franka::Robot::Robot,franka::Robot::control,franka::Robot::read,franka::Robot::readOnce,franka::Robot::getVirtualWall,franka::Robot::setCollisionBehavior,franka::Robot::setJointImpedance,franka::Robot::setCartesianImpedance,franka::Robot::setGuidingMode,franka::Robot::setK,franka::Robot::setEE,franka::Robot::setLoad,franka::Robot::automaticErrorRecovery,franka::Robot::stop,franka::Robot::loadModel,franka::Robot::serverVersion,franka::Model::Model,franka::Model::pose,franka::Model::bodyJacobian,franka::Model::zeroJacobian,franka::Model::mass,franka::Model::coriolis,franka::Model::gravity,franka::isValidElbow,franka::isHomogeneousTransformation,franka::hasRealtimeKernel,franka::setCurrentThreadToHighestSchedulerPriority,franka::CartesianPose::hasElbow,franka::CartesianVelocities::hasElbow,franka::logToCSV,franka::IncompatibleVersionException::IncompatibleVersionException,franka::ControlException::ControlException,franka::lowpassFilter,franka::cartesianLowpassFilter,franka::limitRate,franka::VacuumGripper::VacuumGripper,franka::VacuumGripper::vacuum,franka::VacuumGripper::dropOff,franka::VacuumGripper::stop,franka::VacuumGripper::readOnce,franka::VacuumGripper::serverVersion,franka::Robot::startTorqueControl,franka::ActiveControl::writeOnce,franka::ActiveControl::readOnce,",
  ",franka::computeUpperLimitsJointVelocity,franka::computeLowerLimitsJointVelocity,franka::Robot::startJointPositionControl,franka::Robot::startJointVelocityControl,franka::Robot::startCartesianPositionControl,franka::Robot::startCartesianVelocityControl,franka::ActiveTorqueControl::writeOnce,franka::checkMatrix,franka::checkElbow,franka::ActiveControlBase::readOnce,franka::ActiveControlBase::writeOnce,franka::Robot::startCartesianPoseControl,franka::Robot::getRobotModel,franka::RobotModel::RobotModel,franka::RobotModel::coriolis,franka::RobotModel::gravity,franka::RobotModel::mass,franka::LoggingSinkInterface::getName,franka::LoggingSinkInterface::logInfo,franka::LoggingSinkInterface::logWarn,franka::LoggingSinkInterface::logError,franka::CoutLoggingSink::getName,franka::CoutLoggingSink::logInfo,franka::CoutLoggingSink::logWarn,franka::CoutLoggingSink::logError,franka::logging::addLogger,franka::logging::removeLogger,franka::logging::removeAllLoggers,franka::logging::logInfo,franka::logging::logWarn,franka::logging::logError,franka::Robot::getUpperJointVelocityLimits,franka::Robot::getLowerJointVelocityLimits,franka::Robot::startAsyncJointPositionControl,franka::PositionBasedJointVelocityLimitConstants::PositionBasedJointVelocityLimitConstants,franka::JointVelocityLimitsConfig::JointVelocityLimitsConfig,franka::JointVelocityLimitsConfig::getJointParams,franka::JointVelocityLimitsConfig::getUpperJointVelocityLimits,franka::JointVelocityLimitsConfig::getLowerJointVelocityLimits,franka::RobotModel::pose,franka::RobotModel::poseEe,franka::RobotModel::poseFlange,franka::RobotModel::poseStiffness,franka::RobotModel::bodyJacobian,franka::RobotModel::bodyJacobianFlange,franka::RobotModel::bodyJacobianEe,franka::RobotModel::bodyJacobianStiffness,franka::RobotModel::zeroJacobian,",
  ",franka::RobotModel::zeroJacobianFlange,franka::RobotModel::zeroJacobianEe,franka::RobotModel::zeroJacobianStiffness,franka::AsyncPositionControlHandler::configure,franka::AsyncPositionControlHandler::setJointPositionTarget,franka::AsyncPositionControlHandler::getTargetFeedback,franka::AsyncPositionControlHandler::stopControl,franka::CartesianPose::hasValidElbow,franka::CartesianVelocities::hasValidElbow,franka::Robot::setFilters,franka::Robot::isMobileRobot,franka::MobileModel::MobileModel,franka::MobileModel::pose,",
]
const NativeGroupChunks = [
  ",franka::ControllerMode,franka::Frame,franka::RealtimeConfig,franka::RobotMode,franka::VacuumGripper::ProductionSetupProfile,franka::VacuumGripperDeviceStatus,libfranka::Robot,libfranka::Gripper,libfranka::VacuumGripper,",
]
proc hasNativeMethod*(name: string): bool = wrosChunkContains(NativeMethodChunks, name)
proc hasNativeGroup*(name: string): bool = wrosChunkContains(NativeGroupChunks, name)
const MujocoSubmitBytes* = 288
const MujocoResultBytes* = 40
const MujocoStatusOutOfRange* = 13'u64
const MujocoNq* = 9
const MujocoNv* = 9
const MujocoNu* = 8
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
