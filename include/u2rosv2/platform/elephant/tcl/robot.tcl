if {![namespace exists ::uwrosv2_obs]} {
    source [file join [file dirname [info script]] observation.tcl]
}
namespace eval ::uwrosv2_robot {
    variable extension_module "uwvm_ros_v2.platform_extension.elephant.v1"
    variable default_version 0
    variable default_profile_id 4148910398
    variable has_profile 1
    variable has_rt 0
    variable profile_count 43
    variable wire_type_count 196
    variable official_record_count 196
    variable official_constant_count 130
    variable route_count 12161
    variable route_sample_count 16
    variable feedback_route_count 2489
    variable command_route_count 9672
    variable rt_op_count 0
    variable native_method_count 5187
    variable operations [list \
        [list elephant.version] \
        [list elephant.profile] \
        [list elephant.wire.decode] \
        [list elephant.wire.encode] \
        [list elephant.feedback.submit] \
        [list elephant.feedback.take] \
        [list elephant.command.submit] \
        [list elephant.command.result] \
    ]
    variable sample_frame [list 1 255 2]
    variable record_fields [list {status 0 0 0 1 0 {1}} {pin1 1 0 1 1 0 {255}} {pin2 2 0 2 1 0 {2}}]
    array set profiles {
        PROFILE_AGV_PRO_ROS2_HUMBLE_DEV_1_0_8 782925785 PROFILE_AGV_PRO_ROS2_HUMBLE_1_0_8 3563145123 PROFILE_FOXY_0_0_0 3304424573 PROFILE_GALACTIC_0_0_0 1225428449
        PROFILE_HUMBLE_0_0_0 4148910398 PROFILE_KINETIC_0_1_0 1374060347 PROFILE_MC_EMBODIED_KIT_ROS_MAIN_0_1_0 2753158050 PROFILE_MC_EMBODIED_KIT_ROS_RANGER_MINI3_0_0_1_0 2809703971
        PROFILE_MELODIC_0_1_0 1459073557 PROFILE_MERCURY_L1_ROS2_HUMBLE_DEV_0_0_0 148827975 PROFILE_MERCURY_L1_ROS2_HUMBLE_0_0_0 3305684269 PROFILE_MERCURY_ROS_B1_CLOSE_LOOP_0_1_0 2289636462
        PROFILE_MERCURY_ROS_B3_URDF_0_1_0 875340020 PROFILE_MERCURY_ROS_NOETIC_0_1_0 4077659809 PROFILE_MERCURY_ROS2_GALACTIC_0_4_0 4051266936 PROFILE_MERCURY_ROS2_HUMBLE_0_4_0 3464990267
        PROFILE_MERCURY_ROS2_MERCURY_E1_0_4_0 602633830 PROFILE_MERCURY_ROS2_MERCURY_L1_0_4_0 1480564859 PROFILE_MERCURY_X1_ROS_DEVEL_0_0_0 299372540 PROFILE_MERCURY_X1_ROS_MAIN_0_0_0 2622385943
        PROFILE_MERCURY_X1_ROS_NOETIC_EDU_BASE_V1_0_0_0_0 1583069327 PROFILE_MERCURY_X1_ROS_NOETIC_EDU_0_0_0 443897365 PROFILE_MERCURY_X1_ROS2_MAIN_0_0_0 3393296063 PROFILE_MYAGV_PLUS_ROS2_HUMBLE_DEV_0_0_0 260174315
        PROFILE_MYAGV_PLUS_ROS2_HUMBLE_0_0_0 2807653249 PROFILE_MYAGV_PLUS_ROS2_JAZZY_0_0_0 3482657466 PROFILE_MYAGV_ROS_MELODIC_DEVEL_0_0_0 2967575275 PROFILE_MYAGV_ROS_MYAGV_ROS_2023JN_0_0_0 399070286
        PROFILE_MYAGV_ROS_MYAGV_ROS_2023PI_0_0_0 935576441 PROFILE_MYAGV_ROS2_GALACTIC_JN_DEVEL_0_2_0 546306549 PROFILE_MYAGV_ROS2_GALACTIC_JN_0_2_0 3918935422 PROFILE_MYCOBOT_ROS_MAIN_0_1_0 3617122478
        PROFILE_MYCOBOT_ROS_MYARM_C650_0_1_0 1888427280 PROFILE_MYCOBOT_ROS_MYCONTROLLER_S570_0_1_0 879517379 PROFILE_MYCOBOT_ROS_PANDA_P3_0_1_0 1417966139 PROFILE_MYCOBOT_ROS2_260_X3PI_0_0_0 1926881405
        PROFILE_MYCOBOT_ROS2_270_X3PI_0_0_0 3790711514 PROFILE_MYCOBOTCPP_0_1_0 1639922216 PROFILE_MYCOBOTCPPLIB_0_1_0 2147288709 PROFILE_NOETIC_0_1_0 2368934880
        PROFILE_PRO_GRIPPER_ROS_MAIN_0_0_0 212718355 PROFILE_PRO_GRIPPER_ROS_THREE_GRIPPER_TEST_0_0_0 229950999 PROFILE_PYMYCOBOT_4_0_8 1033834955
    }
    array set wire_types {
        WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETANGLES_RESPONSE 5037111 WIRE_TYPE_SENSOR_MSGS_MSG_MULTIDOFJOINTSTATE 28441470 WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GRIPPERSTATUS_REQUEST 55792468 WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETGRIPPERVALUE_REQUEST 109156463
        WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS 120001644 WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALSETCOORDS 145367230 WIRE_TYPE_ULTRAARM_P1_INTERFACES_MSG_MYCOBOTCOORDS 157271548 WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GETANGLES_RESPONSE 168723548
        WIRE_TYPE_MYCOBOT_INTERFACES_SRV_SETCOORDS_REQUEST 176616262 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT 190631043 WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_PUMPSTATUS_REQUEST 214978139 WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE 232456162
        WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GETANGLES_RESPONSE 261204871 WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_MSG_MYCOBOTSETCOORDS 308118490 WIRE_TYPE_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS 327691582 WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 330273489
        WIRE_TYPE_MECHARM_INTERFACES_SRV_GETCOORDS_REQUEST 416174258 WIRE_TYPE_MOVEIT_MSGS_SRV_GETPOSITIONIK_RESPONSE 440929000 WIRE_TYPE_MOVEIT_MSGS_SRV_GETPLANNINGSCENE_RESPONSE 450967154 WIRE_TYPE_OBJECT_RECOGNITION_MSGS_MSG_OBJECTTYPE 457600839
        WIRE_TYPE_MOVEIT_MSGS_MSG_POSITIONCONSTRAINT 479875479 WIRE_TYPE_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL 506028302 WIRE_TYPE_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK 535818194 WIRE_TYPE_ULTRAARM_P1_INTERFACES_MSG_MYCOBOTSETCOORDS 555584940
        WIRE_TYPE_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERUPDATE 579217124 WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GRIPPERSTATUS_REQUEST 580424234 WIRE_TYPE_MECHARM_INTERFACES_SRV_GETANGLES_RESPONSE 580881132 WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GRIPPERSTATUS_RESPONSE 596435974
        WIRE_TYPE_MYCOBOT_INTERFACES_SRV_SETANGLES_REQUEST 637163484 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE 674125851 WIRE_TYPE_ULTRAARM_P1_INTERFACES_MSG_MYCOBOTANGLES 700372822 WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_LISTCONTROLLERS_REQUEST 721356334
        WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_SETANGLES_REQUEST 847181767 WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE 856739846 WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALPUMPSTATUS 922071188 WIRE_TYPE_MYCOBOTPRO630_GAZEBOROS2_SRV_PRO630RPC_RESPONSE 967100605
        WIRE_TYPE_MYCOBOTPRO450_GAZEBOROS2_SRV_PRO450RPC_RESPONSE 969946829 WIRE_TYPE_OCTOMAP_MSGS_MSG_OCTOMAPWITHPOSE 1016417540 WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALSETANGLES 1032338600 WIRE_TYPE_VISUALIZATION_MSGS_MSG_MARKER 1039484123
        WIRE_TYPE_MOVEIT_MSGS_MSG_VISIBILITYCONSTRAINT 1046650220 WIRE_TYPE_STD_MSGS_MSG_HEADER 1051438685 WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_MSG_MYCOBOTGRIPPERSTATUS 1071209689 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST 1082430533
        WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE 1127843338 WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_SETCOORDS_RESPONSE 1162984669 WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMPUMPSTATUS 1182040095 WIRE_TYPE_STD_MSGS_MSG_STRING 1195749121
        WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GETCOORDS_RESPONSE 1220869993 WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETGRIPPERVALUE_RESPONSE 1226658743 WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_SETCOORDS_REQUEST 1246978503 WIRE_TYPE_MYCOBOT_INTERFACES_SRV_PUMPSTATUS_RESPONSE 1274783880
        WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GRIPPERSTATUS_REQUEST 1286097572 WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETANGLES_REQUEST 1300397763 WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY 1303890382 WIRE_TYPE_MYCOBOTPRO450_GAZEBOROS2_SRV_PRO450RPC_REQUEST 1307126391
        WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETCOORDS_REQUEST 1322957997 WIRE_TYPE_MOVEIT_MSGS_MSG_COLLISIONOBJECT 1358257962 WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GRIPPERSTATUS_RESPONSE 1360475183 WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE 1385888647
        WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE 1403995258 WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GRIPPERSTATUS_REQUEST 1409825137 WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GETCOORDS_REQUEST 1439191275 WIRE_TYPE_CONTROLLER_MANAGER_MSGS_MSG_CHAINCONNECTION 1455395032
        WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMANGLES 1460201143 WIRE_TYPE_MOVEIT_MSGS_MSG_JOINTCONSTRAINT 1462963354 WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY 1468727807 WIRE_TYPE_MOVEIT_MSGS_SRV_APPLYPLANNINGSCENE_RESPONSE 1527306314
        WIRE_TYPE_STD_SRVS_SRV_EMPTY_REQUEST 1542884315 WIRE_TYPE_MOVEIT_MSGS_SRV_GETSTATEVALIDITY_RESPONSE 1560982298 WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT 1571244019 WIRE_TYPE_MOVEIT_MSGS_SRV_APPLYPLANNINGSCENE_REQUEST 1576972918
        WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32 1666071670 WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_SETANGLES_RESPONSE 1689970867 WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTSTATE 1706268826 WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_MSG_MYCOBOTCOORDS 1725199954
        WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETERVALUE 1731710282 WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GETCOORDS_REQUEST 1874193474 WIRE_TYPE_MECHARM_INTERFACES_SRV_PUMPSTATUS_RESPONSE 1876347320 WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTPUMPSTATUS 1886886619
        WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_RESPONSE 1928177903 WIRE_TYPE_MOVEIT_MSGS_MSG_PLANNINGSCENEWORLD 1954036294 WIRE_TYPE_MECHARM_INTERFACES_SRV_GRIPPERSTATUS_REQUEST 1954815329 WIRE_TYPE_VISUALIZATION_MSGS_MSG_UVCOORDINATE 1958916600
        WIRE_TYPE_MECHARM_INTERFACES_SRV_SETCOORDS_REQUEST 1966688278 WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_REQUEST 1969367320 WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETGRIPPERVALUE_REQUEST 1982816841 WIRE_TYPE_MOVEIT_MSGS_MSG_OBJECTCOLOR 1995036703
        WIRE_TYPE_OCTOMAP_MSGS_MSG_OCTOMAP 1997750961 WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION 2007778622 WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETGRIPPERVALUE_RESPONSE 2051093813 WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT 2062206021
        WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION 2076999440 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST 2078656193 WIRE_TYPE_MOVEIT_MSGS_MSG_CONSTRAINTS 2096198265 WIRE_TYPE_ULTRAARM_P1_INTERFACES_MSG_MYCOBOTGRIPPERSTATUS 2139638007
        WIRE_TYPE_MECHARM_INTERFACES_SRV_SETANGLES_RESPONSE 2153295648 WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY 2170580265 WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALGRIPPERSTATUS 2179536925 WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_SETCOORDS_REQUEST 2207300121
        WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH 2294980202 WIRE_TYPE_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERPOSE 2311254100 WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALCOORDS 2321069758 WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_MSG_MYCOBOTSETANGLES 2355810268
        WIRE_TYPE_SHAPE_MSGS_MSG_MESH 2377203833 WIRE_TYPE_VISUALIZATION_MSGS_MSG_MESHFILE 2382950438 WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GETANGLES_REQUEST 2383249296 WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_SETANGLES_REQUEST 2393101565
        WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST 2434480433 WIRE_TYPE_MOVEIT_MSGS_MSG_COSTSOURCE 2434527927 WIRE_TYPE_MOVEIT_MSGS_MSG_LINKPADDING 2452646660 WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_PUMPSTATUS_RESPONSE 2510118489
        WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMSETANGLES 2516481625 WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMSETCOORDS 2647259087 WIRE_TYPE_CONTROLLER_MANAGER_MSGS_MSG_CONTROLLERSTATE 2684665432 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL 2709551861
        WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST 2728878210 WIRE_TYPE_MOVEIT_MSGS_MSG_BOUNDINGVOLUME 2744139905 WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME 2749373673 WIRE_TYPE_MOVEIT_MSGS_MSG_ATTACHEDCOLLISIONOBJECT 2766414990
        WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GETCOORDS_RESPONSE 2797724334 WIRE_TYPE_MECHARM_INTERFACES_SRV_SETCOORDS_RESPONSE 2809439338 WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE 2818941008 WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMGRIPPERSTATUS 2820294552
        WIRE_TYPE_MOVEIT_MSGS_MSG_PLANNINGSCENE 2829282394 WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTSETANGLES 2832608085 WIRE_TYPE_MECHARM_INTERFACES_SRV_GETANGLES_REQUEST 2847822176 WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED 2848275800
        WIRE_TYPE_SENSOR_MSGS_MSG_COMPRESSEDIMAGE 2849356969 WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTANGLES 2858166427 WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETCOORDS_REQUEST 2865629755 WIRE_TYPE_MYCOBOT_INTERFACES_SRV_SETCOORDS_RESPONSE 2867151386
        WIRE_TYPE_STD_MSGS_MSG_BOOL 2889004680 WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETANGLES_REQUEST 2922973129 WIRE_TYPE_STD_SRVS_SRV_EMPTY_RESPONSE 2932879065 WIRE_TYPE_MOVEIT_MSGS_MSG_DISPLAYTRAJECTORY 2960653970
        WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST 2975255862 WIRE_TYPE_STD_MSGS_MSG_COLORRGBA 3005912773 WIRE_TYPE_MOVEIT_MSGS_SRV_GETSTATEVALIDITY_REQUEST 3040239174 WIRE_TYPE_SHAPE_MSGS_MSG_MESHTRIANGLE 3059935537
        WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT 3073711352 WIRE_TYPE_SHAPE_MSGS_MSG_SOLIDPRIMITIVE 3186201064 WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALANGLES 3208041128 WIRE_TYPE_MECHARM_INTERFACES_SRV_GETCOORDS_RESPONSE 3229189854
        WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_SETANGLES_RESPONSE 3253657309 WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GRIPPERSTATUS_RESPONSE 3285729848 WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETANGLES_RESPONSE 3312670193 WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTCOORDS 3326974057
        WIRE_TYPE_MECHARM_INTERFACES_SRV_GRIPPERSTATUS_RESPONSE 3327095647 WIRE_TYPE_MOVEIT_MSGS_MSG_ALLOWEDCOLLISIONMATRIX 3386229266 WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETCOORDS_RESPONSE 3396304275 WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTTRAJECTORY 3463828636
        WIRE_TYPE_MOVEIT_MSGS_MSG_ORIENTATIONCONSTRAINT 3480724124 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE 3490289368 WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON 3525738587 WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION 3542516987
        WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTSETCOORDS 3558315859 WIRE_TYPE_MECHARM_INTERFACES_SRV_PUMPSTATUS_REQUEST 3563937236 WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_SETANGLES_REQUEST 3602290253 WIRE_TYPE_MOVEIT_MSGS_MSG_MOVEITERRORCODES 3604868255
        WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO 3610239674 WIRE_TYPE_MOVEIT_MSGS_MSG_ALLOWEDCOLLISIONENTRY 3626744857 WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM 3634546013 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE 3637406015
        WIRE_TYPE_MOVEIT_MSGS_MSG_POSITIONIKREQUEST 3678509857 WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY 3690838273 WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_SETCOORDS_RESPONSE 3723650349 WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_RESPONSE 3724410228
        WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT 3732943991 WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED 3741478445 WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMCOORDS 3746500269 WIRE_TYPE_VISUALIZATION_MSGS_MSG_MENUENTRY 3753745686
        WIRE_TYPE_STD_MSGS_MSG_EMPTY 3773208729 WIRE_TYPE_MOVEIT_MSGS_SRV_GETPLANNINGSCENE_REQUEST 3781210670 WIRE_TYPE_MYCOBOTPRO630_GAZEBOROS2_SRV_PRO630RPC_REQUEST 3788024103 WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_SETCOORDS_REQUEST 3849109079
        WIRE_TYPE_MOVEIT_MSGS_MSG_CONTACTINFORMATION 3915608917 WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTGRIPPERSTATUS 3957317228 WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GETANGLES_REQUEST 3961850521 WIRE_TYPE_MYCOBOT_INTERFACES_SRV_PUMPSTATUS_REQUEST 3969836324
        WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_SETCOORDS_RESPONSE 3994481159 WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID 4013926049 WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_MSG_MYCOBOTANGLES 4044597332 WIRE_TYPE_MYCOBOT_INTERFACES_SRV_SETANGLES_RESPONSE 4044927344
        WIRE_TYPE_MOVEIT_MSGS_SRV_GETPOSITIONIK_REQUEST 4051798020 WIRE_TYPE_MECHARM_INTERFACES_SRV_SETANGLES_REQUEST 4097660428 WIRE_TYPE_SHAPE_MSGS_MSG_PLANE 4102875366 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK 4103457345
        WIRE_TYPE_MOVEIT_MSGS_MSG_LINKSCALE 4113859415 WIRE_TYPE_ULTRAARM_P1_INTERFACES_MSG_MYCOBOTSETANGLES 4164861030 WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_SETANGLES_RESPONSE 4191487779 WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETCOORDS_RESPONSE 4194697145
        WIRE_TYPE_MOVEIT_MSGS_MSG_CONSTRAINTEVALRESULT 4195229743 WIRE_TYPE_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKER 4203326197 WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GRIPPERSTATUS_RESPONSE 4207309064 WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_LISTCONTROLLERS_RESPONSE 4280250994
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
        "controller_manager_msgs/msg/ChainConnection" \
        "controller_manager_msgs/msg/ControllerState" \
        "controller_manager_msgs/srv/ListControllers_Request" \
        "controller_manager_msgs/srv/ListControllers_Response" \
        "controller_manager_msgs/srv/SwitchController_Request" \
        "controller_manager_msgs/srv/SwitchController_Response" \
        "geometry_msgs/msg/Point" \
        "geometry_msgs/msg/Point32" \
        "geometry_msgs/msg/Polygon" \
        "geometry_msgs/msg/Pose" \
        "geometry_msgs/msg/PoseStamped" \
        "geometry_msgs/msg/Quaternion" \
        "geometry_msgs/msg/Transform" \
        "geometry_msgs/msg/TransformStamped" \
        "geometry_msgs/msg/Twist" \
        "geometry_msgs/msg/Vector3" \
        "geometry_msgs/msg/Wrench" \
        "mecharm_interfaces/msg/MecharmAngles" \
        "mecharm_interfaces/msg/MecharmCoords" \
        "mecharm_interfaces/msg/MecharmGripperStatus" \
        "mecharm_interfaces/msg/MecharmPumpStatus" \
        "mecharm_interfaces/msg/MecharmSetAngles" \
        "mecharm_interfaces/msg/MecharmSetCoords" \
        "mecharm_interfaces/srv/GetAngles_Request" \
        "mecharm_interfaces/srv/GetAngles_Response" \
        "mecharm_interfaces/srv/GetCoords_Request" \
        "mecharm_interfaces/srv/GetCoords_Response" \
        "mecharm_interfaces/srv/GripperStatus_Request" \
        "mecharm_interfaces/srv/GripperStatus_Response" \
        "mecharm_interfaces/srv/PumpStatus_Request" \
        "mecharm_interfaces/srv/PumpStatus_Response" \
        "mecharm_interfaces/srv/SetAngles_Request" \
        "mecharm_interfaces/srv/SetAngles_Response" \
        "mecharm_interfaces/srv/SetCoords_Request" \
        "mecharm_interfaces/srv/SetCoords_Response" \
        "moveit_msgs/msg/AllowedCollisionEntry" \
        "moveit_msgs/msg/AllowedCollisionMatrix" \
        "moveit_msgs/msg/AttachedCollisionObject" \
        "moveit_msgs/msg/BoundingVolume" \
        "moveit_msgs/msg/CollisionObject" \
        "moveit_msgs/msg/ConstraintEvalResult" \
        "moveit_msgs/msg/Constraints" \
        "moveit_msgs/msg/ContactInformation" \
        "moveit_msgs/msg/CostSource" \
        "moveit_msgs/msg/DisplayTrajectory" \
        "moveit_msgs/msg/JointConstraint" \
        "moveit_msgs/msg/LinkPadding" \
        "moveit_msgs/msg/LinkScale" \
        "moveit_msgs/msg/MoveItErrorCodes" \
        "moveit_msgs/msg/ObjectColor" \
        "moveit_msgs/msg/OrientationConstraint" \
        "moveit_msgs/msg/PlanningScene" \
        "moveit_msgs/msg/PlanningSceneComponents" \
        "moveit_msgs/msg/PlanningSceneWorld" \
        "moveit_msgs/msg/PositionConstraint" \
        "moveit_msgs/msg/PositionIKRequest" \
        "moveit_msgs/msg/RobotState" \
        "moveit_msgs/msg/RobotTrajectory" \
        "moveit_msgs/msg/VisibilityConstraint" \
        "moveit_msgs/srv/ApplyPlanningScene_Request" \
        "moveit_msgs/srv/ApplyPlanningScene_Response" \
        "moveit_msgs/srv/GetPlanningScene_Request" \
        "moveit_msgs/srv/GetPlanningScene_Response" \
        "moveit_msgs/srv/GetPositionIK_Request" \
        "moveit_msgs/srv/GetPositionIK_Response" \
        "moveit_msgs/srv/GetStateValidity_Request" \
        "moveit_msgs/srv/GetStateValidity_Response" \
        "mycobot_interfaces/msg/MycobotAngles" \
        "mycobot_interfaces/msg/MycobotCoords" \
        "mycobot_interfaces/msg/MycobotGripperStatus" \
        "mycobot_interfaces/msg/MycobotPumpStatus" \
        "mycobot_interfaces/msg/MycobotSetAngles" \
        "mycobot_interfaces/msg/MycobotSetCoords" \
        "mycobot_interfaces/srv/GetAngles_Request" \
        "mycobot_interfaces/srv/GetAngles_Response" \
        "mycobot_interfaces/srv/GetCoords_Request" \
        "mycobot_interfaces/srv/GetCoords_Response" \
        "mycobot_interfaces/srv/GripperStatus_Request" \
        "mycobot_interfaces/srv/GripperStatus_Response" \
        "mycobot_interfaces/srv/PumpStatus_Request" \
        "mycobot_interfaces/srv/PumpStatus_Response" \
        "mycobot_interfaces/srv/SetAngles_Request" \
        "mycobot_interfaces/srv/SetAngles_Response" \
        "mycobot_interfaces/srv/SetCoords_Request" \
        "mycobot_interfaces/srv/SetCoords_Response" \
        "mycobot_pro450_interfaces/msg/MycobotAngles" \
        "mycobot_pro450_interfaces/msg/MycobotCoords" \
        "mycobot_pro450_interfaces/msg/MycobotGripperStatus" \
        "mycobot_pro450_interfaces/msg/MycobotSetAngles" \
        "mycobot_pro450_interfaces/msg/MycobotSetCoords" \
        "mycobot_pro450_interfaces/srv/GetAngles_Request" \
        "mycobot_pro450_interfaces/srv/GetAngles_Response" \
        "mycobot_pro450_interfaces/srv/GetCoords_Request" \
        "mycobot_pro450_interfaces/srv/GetCoords_Response" \
        "mycobot_pro450_interfaces/srv/GetGripperValue_Request" \
        "mycobot_pro450_interfaces/srv/GetGripperValue_Response" \
        "mycobot_pro450_interfaces/srv/GripperStatus_Request" \
        "mycobot_pro450_interfaces/srv/GripperStatus_Response" \
        "mycobot_pro450_interfaces/srv/SetAngles_Request" \
        "mycobot_pro450_interfaces/srv/SetAngles_Response" \
        "mycobot_pro450_interfaces/srv/SetCoords_Request" \
        "mycobot_pro450_interfaces/srv/SetCoords_Response" \
        "mycobotpro450_gazeboros2/srv/Pro450Rpc_Request" \
        "mycobotpro450_gazeboros2/srv/Pro450Rpc_Response" \
        "mycobotpro630_gazeboros2/srv/Pro630Rpc_Request" \
        "mycobotpro630_gazeboros2/srv/Pro630Rpc_Response" \
        "mypalletizer_interfaces/msg/MypalAngles" \
        "mypalletizer_interfaces/msg/MypalCoords" \
        "mypalletizer_interfaces/msg/MypalGripperStatus" \
        "mypalletizer_interfaces/msg/MypalPumpStatus" \
        "mypalletizer_interfaces/msg/MypalSetAngles" \
        "mypalletizer_interfaces/msg/MypalSetCoords" \
        "mypalletizer_interfaces/srv/GetAngles_Request" \
        "mypalletizer_interfaces/srv/GetAngles_Response" \
        "mypalletizer_interfaces/srv/GetCoords_Request" \
        "mypalletizer_interfaces/srv/GetCoords_Response" \
        "mypalletizer_interfaces/srv/GripperStatus_Request" \
        "mypalletizer_interfaces/srv/GripperStatus_Response" \
        "mypalletizer_interfaces/srv/PumpStatus_Request" \
        "mypalletizer_interfaces/srv/PumpStatus_Response" \
        "mypalletizer_interfaces/srv/SetAngles_Request" \
        "mypalletizer_interfaces/srv/SetAngles_Response" \
        "mypalletizer_interfaces/srv/SetCoords_Request" \
        "mypalletizer_interfaces/srv/SetCoords_Response" \
        "object_recognition_msgs/msg/ObjectType" \
        "octomap_msgs/msg/Octomap" \
        "octomap_msgs/msg/OctomapWithPose" \
        "rcl_interfaces/msg/ParameterValue" \
        "rcl_interfaces/srv/GetParameters_Request" \
        "rcl_interfaces/srv/GetParameters_Response" \
        "sensor_msgs/msg/CompressedImage" \
        "sensor_msgs/msg/Image" \
        "sensor_msgs/msg/JointState" \
        "sensor_msgs/msg/MultiDOFJointState" \
        "shape_msgs/msg/Mesh" \
        "shape_msgs/msg/MeshTriangle" \
        "shape_msgs/msg/Plane" \
        "shape_msgs/msg/SolidPrimitive" \
        "std_msgs/msg/Bool" \
        "std_msgs/msg/ColorRGBA" \
        "std_msgs/msg/Empty" \
        "std_msgs/msg/Float64MultiArray" \
        "std_msgs/msg/Header" \
        "std_msgs/msg/MultiArrayDimension" \
        "std_msgs/msg/MultiArrayLayout" \
        "std_msgs/msg/String" \
        "std_srvs/srv/Empty_Request" \
        "std_srvs/srv/Empty_Response" \
        "trajectory_msgs/msg/JointTrajectory" \
        "trajectory_msgs/msg/JointTrajectoryPoint" \
        "trajectory_msgs/msg/MultiDOFJointTrajectory" \
        "trajectory_msgs/msg/MultiDOFJointTrajectoryPoint" \
        "ultraarm_p1_interfaces/msg/MycobotAngles" \
        "ultraarm_p1_interfaces/msg/MycobotCoords" \
        "ultraarm_p1_interfaces/msg/MycobotGripperStatus" \
        "ultraarm_p1_interfaces/msg/MycobotSetAngles" \
        "ultraarm_p1_interfaces/msg/MycobotSetCoords" \
        "ultraarm_p1_interfaces/srv/GetAngles_Request" \
        "ultraarm_p1_interfaces/srv/GetAngles_Response" \
        "ultraarm_p1_interfaces/srv/GetCoords_Request" \
        "ultraarm_p1_interfaces/srv/GetCoords_Response" \
        "ultraarm_p1_interfaces/srv/GetGripperValue_Request" \
        "ultraarm_p1_interfaces/srv/GetGripperValue_Response" \
        "ultraarm_p1_interfaces/srv/GripperStatus_Request" \
        "ultraarm_p1_interfaces/srv/GripperStatus_Response" \
        "ultraarm_p1_interfaces/srv/SetAngles_Request" \
        "ultraarm_p1_interfaces/srv/SetAngles_Response" \
        "ultraarm_p1_interfaces/srv/SetCoords_Request" \
        "ultraarm_p1_interfaces/srv/SetCoords_Response" \
        "unique_identifier_msgs/msg/UUID" \
        "visualization_msgs/msg/InteractiveMarker" \
        "visualization_msgs/msg/InteractiveMarkerControl" \
        "visualization_msgs/msg/InteractiveMarkerFeedback" \
        "visualization_msgs/msg/InteractiveMarkerPose" \
        "visualization_msgs/msg/InteractiveMarkerUpdate" \
        "visualization_msgs/msg/Marker" \
        "visualization_msgs/msg/MenuEntry" \
        "visualization_msgs/msg/MeshFile" \
        "visualization_msgs/msg/UVCoordinate" \
    ]
    variable routes [list \
        "/battery_status" \
        "/binding/agv_pro_msgs_msg_AGVProStatus" \
        "/binding/agv_pro_msgs_msg_FollowerPoint" \
        "/binding/cartographer_ros_msgs_msg_BagfileProgress" \
        "/binding/cartographer_ros_msgs_msg_HistogramBucket" \
        "/binding/cartographer_ros_msgs_msg_LandmarkEntry" \
        "/get_digital_input" \
        "/navigate_to_pose/_action/get_result" \
        "/robot1/navigate_through_poses/_action/get_result" \
        "/get_digital_input" \
        "/get_angles" \
        "/binding/agv_pro_msgs_srv_GetDigitalInput" \
        "/binding/agv_pro_msgs_srv_SetDigitalOutput" \
        "/binding/agv_pro_msgs_srv_SetLedColor" \
        "/binding/agv_pro_msgs_srv_SetLedMode" \
        "/binding/cartographer_ros_msgs_srv_FinishTrajectory" \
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
        CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_BEST_EFFORT 1
        CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_STRICT 2
        CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_ADD 0
        CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_APPEND 2
        CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_MOVE 3
        CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_REMOVE 1
        CONST_MOVEIT_MSGS_MSG_CONTACTINFORMATION_ROBOT_ATTACHED 2
        CONST_MOVEIT_MSGS_MSG_CONTACTINFORMATION_ROBOT_LINK 0
        CONST_MOVEIT_MSGS_MSG_CONTACTINFORMATION_WORLD_OBJECT 1
        CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_ABORT -30
        CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_COLLISION_CHECKING_UNAVAILABLE -22
        CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_COMMUNICATION_FAILURE -25
        CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_CONTROL_FAILED -4
        CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_CRASH -29
        CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_FAILURE 99999
        CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_FRAME_TRANSFORM_FAILURE -21
        CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_GOAL_CONSTRAINTS_VIOLATED -14
        CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_GOAL_IN_COLLISION -12
        CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_GOAL_STATE_INVALID -27
        CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_GOAL_VIOLATES_PATH_CONSTRAINTS -13
        CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_GOAL_CONSTRAINTS -16
        CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_GROUP_NAME -15
        CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_LINK_NAME -18
        CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_MOTION_PLAN -2
        CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_OBJECT_NAME -19
        CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_ROBOT_STATE -17
        CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_MOTION_PLAN_INVALIDATED_BY_ENVIRONMENT_CHANGE -3
        CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_NO_IK_SOLUTION -31
        CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_PLANNING_FAILED -1
        CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_PREEMPTED -7
        CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_ROBOT_STATE_STALE -23
        CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_SENSOR_INFO_STALE -24
        CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_START_STATE_INVALID -26
        CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_START_STATE_IN_COLLISION -10
        CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_START_STATE_VIOLATES_PATH_CONSTRAINTS -11
        CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_SUCCESS 1
        CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_TIMED_OUT -6
        CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_UNABLE_TO_AQUIRE_SENSOR_DATA -5
        CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_UNRECOGNIZED_GOAL_TYPE -28
        CONST_MOVEIT_MSGS_MSG_ORIENTATIONCONSTRAINT_ROTATION_VECTOR 1
        CONST_MOVEIT_MSGS_MSG_ORIENTATIONCONSTRAINT_XYZ_EULER_ANGLES 0
        CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_ALLOWED_COLLISION_MATRIX 128
        CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_LINK_PADDING_AND_SCALING 256
        CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_OBJECT_COLORS 512
        CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_OCTOMAP 32
        CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_ROBOT_STATE 2
        CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_ROBOT_STATE_ATTACHED_OBJECTS 4
        CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_SCENE_SETTINGS 1
        CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_TRANSFORMS 64
        CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_WORLD_OBJECT_GEOMETRY 16
        CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_WORLD_OBJECT_NAMES 8
        CONST_MOVEIT_MSGS_MSG_VISIBILITYCONSTRAINT_SENSOR_X 2
        CONST_MOVEIT_MSGS_MSG_VISIBILITYCONSTRAINT_SENSOR_Y 1
        CONST_MOVEIT_MSGS_MSG_VISIBILITYCONSTRAINT_SENSOR_Z 0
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
        CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_BUTTON 2
        CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_FIXED 1
        CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_INHERIT 0
        CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MENU 1
        CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MOVE_3D 7
        CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MOVE_AXIS 3
        CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MOVE_PLANE 4
        CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MOVE_ROTATE 6
        CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MOVE_ROTATE_3D 9
        CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_NONE 0
        CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_ROTATE_3D 8
        CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_ROTATE_AXIS 5
        CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_VIEW_FACING 2
        CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_BUTTON_CLICK 3
        CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_KEEP_ALIVE 0
        CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_MENU_SELECT 2
        CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_MOUSE_DOWN 4
        CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_MOUSE_UP 5
        CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_POSE_UPDATE 1
        CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERUPDATE_KEEP_ALIVE 0
        CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERUPDATE_UPDATE 1
        CONST_VISUALIZATION_MSGS_MSG_MARKER_ADD 0
        CONST_VISUALIZATION_MSGS_MSG_MARKER_ARROW 0
        CONST_VISUALIZATION_MSGS_MSG_MARKER_CUBE 1
        CONST_VISUALIZATION_MSGS_MSG_MARKER_CUBE_LIST 6
        CONST_VISUALIZATION_MSGS_MSG_MARKER_CYLINDER 3
        CONST_VISUALIZATION_MSGS_MSG_MARKER_DELETE 2
        CONST_VISUALIZATION_MSGS_MSG_MARKER_DELETEALL 3
        CONST_VISUALIZATION_MSGS_MSG_MARKER_LINE_LIST 5
        CONST_VISUALIZATION_MSGS_MSG_MARKER_LINE_STRIP 4
        CONST_VISUALIZATION_MSGS_MSG_MARKER_MESH_RESOURCE 10
        CONST_VISUALIZATION_MSGS_MSG_MARKER_MODIFY 0
        CONST_VISUALIZATION_MSGS_MSG_MARKER_POINTS 8
        CONST_VISUALIZATION_MSGS_MSG_MARKER_SPHERE 2
        CONST_VISUALIZATION_MSGS_MSG_MARKER_SPHERE_LIST 7
        CONST_VISUALIZATION_MSGS_MSG_MARKER_TEXT_VIEW_FACING 9
        CONST_VISUALIZATION_MSGS_MSG_MARKER_TRIANGLE_LIST 11
        CONST_VISUALIZATION_MSGS_MSG_MENUENTRY_FEEDBACK 0
        CONST_VISUALIZATION_MSGS_MSG_MENUENTRY_ROSLAUNCH 2
        CONST_VISUALIZATION_MSGS_MSG_MENUENTRY_ROSRUN 1
    }
    array set rt_operations {
    }
    array set route_roles {
        "/battery_status" feedback
        "/binding/agv_pro_msgs_msg_AGVProStatus" feedback
        "/binding/agv_pro_msgs_msg_FollowerPoint" feedback
        "/binding/cartographer_ros_msgs_msg_BagfileProgress" feedback
        "/binding/cartographer_ros_msgs_msg_HistogramBucket" feedback
        "/binding/cartographer_ros_msgs_msg_LandmarkEntry" feedback
        "/get_digital_input" command
        "/navigate_to_pose/_action/get_result" command
        "/robot1/navigate_through_poses/_action/get_result" command
        "/get_angles" command
        "/binding/agv_pro_msgs_srv_GetDigitalInput" command
        "/binding/agv_pro_msgs_srv_SetDigitalOutput" command
        "/binding/agv_pro_msgs_srv_SetLedColor" command
        "/binding/agv_pro_msgs_srv_SetLedMode" command
        "/binding/cartographer_ros_msgs_srv_FinishTrajectory" command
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
            set v [::uwrosv2_obs::project_bytes $data $n 0 $num $idx loc]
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
        if {$transport ne ""} { return [uplevel #0 [list $transport "elephant.version"]] }
        return $default_version
    }
    proc profile {{transport {}}} {
        variable has_profile; variable default_profile_id
        if {!$has_profile} { return 0 }
        if {$transport ne ""} { return [uplevel #0 [list $transport "elephant.profile"]] }
        return $default_profile_id
    }
    proc encode_wire {tid payload {big 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "elephant.wire.encode" $tid $big $mem $payload]] }
        return [list 0 $payload]
    }
    proc decode_wire {tid wire {rmw 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "elephant.wire.decode" $tid $rmw $mem $wire]] }
        return [list 0 $wire]
    }
    proc feedback_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "elephant.feedback.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc feedback_take {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "elephant.feedback.take" $cap $mem $req]] }
        return [list 0 {}]
    }
    proc command_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "elephant.command.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc command_result {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "elephant.command.result" $cap $mem $req]] }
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
    variable domain_control_hz 100
    variable domain_records [list MyCobotPowerModeCmd MyCobotAnglesSpeedCmd MyCobotGripperIoCmd MyCobotStatusTelemetry]
    variable domain_subsystems [list MyCobotPowerServoClient MyCobotJointAnglesClient MyCobotGripperPumpClient MyCobotStatusTelemetryClient]
    array set domain_enums {
        MYCOBOT_POWER_OFF 0
        MYCOBOT_POWER_ON 1
        MYCOBOT_SERVO_FOCUS_ALL 7
        MYCOBOT_GRIPPER_OPEN 0
        MYCOBOT_GRIPPER_CLOSE 1
        MYARM_PUMP_OFF 0
        MYARM_PUMP_ON 1
        MYCOBOT_FRESH_MODE_RT 1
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
    proc my_cobot_power_mode_cmd_sample {} { return [dict create power_on_bit 1 fresh_mode_code 1 servo_focus_bit 1 baud_preset_code 2 rgb_led_code 2] }
    proc my_cobot_power_mode_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r power_on_bit] || ![is_int_in [dict get $r power_on_bit] 0 1]} { return 0 }
        if {![dict exists $r fresh_mode_code] || ![is_int_in [dict get $r fresh_mode_code] 0 1]} { return 0 }
        if {![dict exists $r servo_focus_bit] || ![is_int_in [dict get $r servo_focus_bit] 0 1]} { return 0 }
        if {![dict exists $r baud_preset_code] || ![is_int_in [dict get $r baud_preset_code] 0 4]} { return 0 }
        if {![dict exists $r rgb_led_code] || ![is_int_in [dict get $r rgb_led_code] 0 7]} { return 0 }
        return 1
    }
    proc my_cobot_power_mode_cmd_encode {r} {
        if {![my_cobot_power_mode_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464994305]
        foreach _wb [write_i32_le [dict get $r power_on_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r fresh_mode_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r servo_focus_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r baud_preset_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r rgb_led_code]] { lappend out $_wb }
        return $out
    }
    proc my_cobot_power_mode_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464994305} { return {} }
        set r [dict create power_on_bit [read_i32_le $b 4] fresh_mode_code [read_i32_le $b 8] servo_focus_bit [read_i32_le $b 12] baud_preset_code [read_i32_le $b 16] rgb_led_code [read_i32_le $b 20]]
        if {[my_cobot_power_mode_cmd_validate $r]} { return $r }; return {}
    }
    proc my_cobot_angles_speed_cmd_sample {} { return [dict create servo_id 1 coord_mode 0 angle_mdeg 30000 speed_pct 50 interp_mode 0] }
    proc my_cobot_angles_speed_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r servo_id] || ![is_int_in [dict get $r servo_id] 1 7]} { return 0 }
        if {![dict exists $r coord_mode] || ![is_int_in [dict get $r coord_mode] 0 2]} { return 0 }
        if {![dict exists $r angle_mdeg] || ![is_int_in [dict get $r angle_mdeg] -175000 175000]} { return 0 }
        if {![dict exists $r speed_pct] || ![is_int_in [dict get $r speed_pct] 1 100]} { return 0 }
        if {![dict exists $r interp_mode] || ![is_int_in [dict get $r interp_mode] 0 1]} { return 0 }
        return 1
    }
    proc my_cobot_angles_speed_cmd_encode {r} {
        if {![my_cobot_angles_speed_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464994306]
        foreach _wb [write_i32_le [dict get $r servo_id]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r coord_mode]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r angle_mdeg]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r speed_pct]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r interp_mode]] { lappend out $_wb }
        return $out
    }
    proc my_cobot_angles_speed_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464994306} { return {} }
        set r [dict create servo_id [read_i32_le $b 4] coord_mode [read_i32_le $b 8] angle_mdeg [read_i32_le $b 12] speed_pct [read_i32_le $b 16] interp_mode [read_i32_le $b 20]]
        if {[my_cobot_angles_speed_cmd_validate $r]} { return $r }; return {}
    }
    proc my_cobot_gripper_io_cmd_sample {} { return [dict create gripper_state_code 1 gripper_value_u8 45 gripper_speed_pct 60 pump_enable_bit 1 pin_io_mask 3] }
    proc my_cobot_gripper_io_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r gripper_state_code] || ![is_int_in [dict get $r gripper_state_code] 0 1]} { return 0 }
        if {![dict exists $r gripper_value_u8] || ![is_int_in [dict get $r gripper_value_u8] 0 100]} { return 0 }
        if {![dict exists $r gripper_speed_pct] || ![is_int_in [dict get $r gripper_speed_pct] 1 100]} { return 0 }
        if {![dict exists $r pump_enable_bit] || ![is_int_in [dict get $r pump_enable_bit] 0 1]} { return 0 }
        if {![dict exists $r pin_io_mask] || ![is_int_in [dict get $r pin_io_mask] 0 15]} { return 0 }
        return 1
    }
    proc my_cobot_gripper_io_cmd_encode {r} {
        if {![my_cobot_gripper_io_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464994307]
        foreach _wb [write_i32_le [dict get $r gripper_state_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r gripper_value_u8]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r gripper_speed_pct]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r pump_enable_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r pin_io_mask]] { lappend out $_wb }
        return $out
    }
    proc my_cobot_gripper_io_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464994307} { return {} }
        set r [dict create gripper_state_code [read_i32_le $b 4] gripper_value_u8 [read_i32_le $b 8] gripper_speed_pct [read_i32_le $b 12] pump_enable_bit [read_i32_le $b 16] pin_io_mask [read_i32_le $b 20]]
        if {[my_cobot_gripper_io_cmd_validate $r]} { return $r }; return {}
    }
    proc my_cobot_status_telemetry_sample {} { return [dict create power_status_bit 1 pump_active_bit 1 meas_angle_mdeg 29950 servo_temp_mc 36500 error_flag_word 0] }
    proc my_cobot_status_telemetry_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r power_status_bit] || ![is_int_in [dict get $r power_status_bit] 0 1]} { return 0 }
        if {![dict exists $r pump_active_bit] || ![is_int_in [dict get $r pump_active_bit] 0 1]} { return 0 }
        if {![dict exists $r meas_angle_mdeg] || ![is_int_in [dict get $r meas_angle_mdeg] -175000 175000]} { return 0 }
        if {![dict exists $r servo_temp_mc] || ![is_int_in [dict get $r servo_temp_mc] 0 85000]} { return 0 }
        if {![dict exists $r error_flag_word] || ![is_int_in [dict get $r error_flag_word] 0 255]} { return 0 }
        return 1
    }
    proc my_cobot_status_telemetry_encode {r} {
        if {![my_cobot_status_telemetry_validate $r]} { return {} }
        set out [write_i32_le 1464994308]
        foreach _wb [write_i32_le [dict get $r power_status_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r pump_active_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r meas_angle_mdeg]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r servo_temp_mc]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r error_flag_word]] { lappend out $_wb }
        return $out
    }
    proc my_cobot_status_telemetry_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464994308} { return {} }
        set r [dict create power_status_bit [read_i32_le $b 4] pump_active_bit [read_i32_le $b 8] meas_angle_mdeg [read_i32_le $b 12] servo_temp_mc [read_i32_le $b 16] error_flag_word [read_i32_le $b 20]]
        if {[my_cobot_status_telemetry_validate $r]} { return $r }; return {}
    }
    variable _my_cobot_power_servo_client_seq 1
    proc my_cobot_power_servo_client_power_on_and_enable_fresh_mode {cmd {cap 0} {mem 0} {transport {}}} {
        variable _my_cobot_power_servo_client_seq
        set wire [my_cobot_power_mode_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_my_cobot_power_servo_client_seq; incr _my_cobot_power_servo_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _my_cobot_joint_angles_client_seq 1
    proc my_cobot_joint_angles_client_send_joint_angles {cmd {cap 0} {mem 0} {transport {}}} {
        variable _my_cobot_joint_angles_client_seq
        set wire [my_cobot_angles_speed_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_my_cobot_joint_angles_client_seq; incr _my_cobot_joint_angles_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _my_cobot_gripper_pump_client_seq 1
    proc my_cobot_gripper_pump_client_control_gripper_and_pump {cmd {cap 0} {mem 0} {transport {}}} {
        variable _my_cobot_gripper_pump_client_seq
        set wire [my_cobot_gripper_io_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_my_cobot_gripper_pump_client_seq; incr _my_cobot_gripper_pump_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _my_cobot_status_telemetry_client_seq 1
    proc my_cobot_status_telemetry_client_decode_pump_and_servo_state {cmd {cap 0} {mem 0} {transport {}}} {
        variable _my_cobot_status_telemetry_client_seq
        set wire [my_cobot_status_telemetry_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_my_cobot_status_telemetry_client_seq; incr _my_cobot_status_telemetry_client_seq
        return [submit_feedback_seq $seq $wire $cap $mem $transport]
    }
    variable mujoco_submit_bytes 288
    variable mujoco_result_bytes 40
    variable mujoco_status_out_of_range 13
    variable mujoco_nq 12
    variable mujoco_nv 12
    variable mujoco_nu 0
    variable mujoco_direct_steps 128
    variable native_method_chunks [list \
        ",ChassisControl/close,ChassisControl/get_base_version,ChassisControl/get_power_voltage,ChassisControl/get_ultrasonic_value,ChassisControl/go_back,ChassisControl/go_straight,ChassisControl/open,ChassisControl/set_color,ChassisControl/stop,ChassisControl/turn_left,ChassisControl/turn_right,CommandGenerator/check_python_version,CommandGenerator/crc_check,CommandGenerator/focus_all_servos,CommandGenerator/focus_servo,CommandGenerator/get_angles,CommandGenerator/get_basic_input,CommandGenerator/get_basic_version,CommandGenerator/get_coords,CommandGenerator/get_digital_input,CommandGenerator/get_encoder,CommandGenerator/get_encoders,CommandGenerator/get_error_information,CommandGenerator/get_joint_max_angle,CommandGenerator/get_joint_min_angle,CommandGenerator/get_servo_data,CommandGenerator/get_ssid_pwd,CommandGenerator/get_system_version,CommandGenerator/get_tof_distance,CommandGenerator/is_all_servo_enable,CommandGenerator/is_in_position,CommandGenerator/is_moving,CommandGenerator/is_paused,CommandGenerator/is_power_on,CommandGenerator/is_servo_enable,CommandGenerator/jog_angle,CommandGenerator/jog_coord,CommandGenerator/jog_increment,CommandGenerator/joint_brake,CommandGenerator/pause,CommandGenerator/power_off,CommandGenerator/power_on,CommandGenerator/release_all_servos,CommandGenerator/release_servo,CommandGenerator/resume,CommandGenerator/send_angle,CommandGenerator/send_angles,CommandGenerator/send_coord,CommandGenerator/send_coords,CommandGenerator/set_basic_output,CommandGenerator/set_color,CommandGenerator/set_digital_output,CommandGenerator/set_encoder,CommandGenerator/set_encoders,CommandGenerator/set_encoders_drag,CommandGenerator/set_gripper_calibration,CommandGenerator/set_gripper_state,CommandGenerator/set_gripper_value,CommandGenerator/set_server_port," \
        ",CommandGenerator/set_servo_calibration,CommandGenerator/set_servo_data,CommandGenerator/set_ssid_pwd,CommandGenerator/stop,ConveyorAPI/close," \
    ]
    variable native_group_chunks [list \
        ",vendor_native," \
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
