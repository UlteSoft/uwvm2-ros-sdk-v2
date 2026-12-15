;; Complete Common Lisp (SBCL) robot bindings, ObservationRecord, DriverEnvelope, and RobotClient for elephant.
(unless (find-package :uwrosv2-obs) (load "uwrosv2/platform/elephant/observation.lisp" :verbose nil :print nil))
(defpackage :uwrosv2-robot
  (:use :cl)
  (:export :*extension-module* :*default-version* :*default-profile-id* :*has-profile* :*has-rt*
           :*profile-count* :*wire-type-count* :*official-record-count* :*official-constant-count*
           :*route-count* :*route-sample-count* :*feedback-route-count* :*command-route-count*
           :*rt-op-count* :*native-method-count*
           :*operations* :*profiles* :*wire-types* :*official-constants* :*official-records* :*routes* :*rt-operations* :*sample-frame*
           :has-official-record :has-route :route-role :rt-op-name :agp-encode-page :agp-decode-page :agp-page-count
           :sample-observation :decode-observation :encode-observation
           :encode-command-envelope :decode-feedback-envelope
           :make-robot-client :robot-version :robot-profile :robot-encode-wire :robot-decode-wire
           :robot-feedback-submit :robot-feedback-take :robot-command-submit :robot-command-result
           :robot-submit-command-seq :robot-submit-feedback-seq :robot-encode-observation-wire
           :*domain-dof* :*domain-control-hz*
           :*mycobot-power-off*
           :*mycobot-power-on*
           :*mycobot-servo-focus-all*
           :*mycobot-gripper-open*
           :*mycobot-gripper-close*
           :*myarm-pump-off*
           :*myarm-pump-on*
           :*mycobot-fresh-mode-rt*
           :my-cobot-power-mode-cmd :make-my-cobot-power-mode-cmd :my-cobot-power-mode-cmd-validate :my-cobot-power-mode-cmd-encode :my-cobot-power-mode-cmd-decode
           :my-cobot-angles-speed-cmd :make-my-cobot-angles-speed-cmd :my-cobot-angles-speed-cmd-validate :my-cobot-angles-speed-cmd-encode :my-cobot-angles-speed-cmd-decode
           :my-cobot-gripper-io-cmd :make-my-cobot-gripper-io-cmd :my-cobot-gripper-io-cmd-validate :my-cobot-gripper-io-cmd-encode :my-cobot-gripper-io-cmd-decode
           :my-cobot-status-telemetry :make-my-cobot-status-telemetry :my-cobot-status-telemetry-validate :my-cobot-status-telemetry-encode :my-cobot-status-telemetry-decode
           :make-my-cobot-power-servo-client :my-cobot-power-servo-client-power-on-and-enable-fresh-mode
           :make-my-cobot-joint-angles-client :my-cobot-joint-angles-client-send-joint-angles
           :make-my-cobot-gripper-pump-client :my-cobot-gripper-pump-client-control-gripper-and-pump
           :make-my-cobot-status-telemetry-client :my-cobot-status-telemetry-client-decode-pump-and-servo-state
           :*mujoco-submit-bytes* :*mujoco-result-bytes* :*mujoco-status-out-of-range*
           :*mujoco-nq* :*mujoco-nv* :*mujoco-nu* :*mujoco-direct-steps*
           :has-native-method :has-native-group
           :mujoco-admit-target-mrad :mujoco-compute-pd-milli
           :mujoco-encode-driver-submit :mujoco-decode-driver-result
           ))
(in-package :uwrosv2-robot)
(defparameter *extension-module* "uwvm_ros_v2.platform_extension.elephant.v1")
(defparameter *default-version* 0)
(defparameter *default-profile-id* 4148910398)
(defparameter *has-profile* t)
(defparameter *has-rt* nil)
(defparameter *profile-count* 43)
(defparameter *wire-type-count* 196)
(defparameter *official-record-count* 196)
(defparameter *official-constant-count* 130)
(defparameter *route-count* 12161)
(defparameter *route-sample-count* 16)
(defparameter *feedback-route-count* 2489)
(defparameter *command-route-count* 9672)
(defparameter *rt-op-count* 0)
(defparameter *native-method-count* 5187)
(defparameter *operations*
  '(
    "elephant.version" "elephant.profile" "elephant.wire.decode" "elephant.wire.encode"
    "elephant.feedback.submit" "elephant.feedback.take" "elephant.command.submit" "elephant.command.result"
  ))
(defparameter *profiles*
  '(
    ("PROFILE_AGV_PRO_ROS2_HUMBLE_DEV_1_0_8" . 782925785) ("PROFILE_AGV_PRO_ROS2_HUMBLE_1_0_8" . 3563145123) ("PROFILE_FOXY_0_0_0" . 3304424573) ("PROFILE_GALACTIC_0_0_0" . 1225428449)
    ("PROFILE_HUMBLE_0_0_0" . 4148910398) ("PROFILE_KINETIC_0_1_0" . 1374060347) ("PROFILE_MC_EMBODIED_KIT_ROS_MAIN_0_1_0" . 2753158050) ("PROFILE_MC_EMBODIED_KIT_ROS_RANGER_MINI3_0_0_1_0" . 2809703971)
    ("PROFILE_MELODIC_0_1_0" . 1459073557) ("PROFILE_MERCURY_L1_ROS2_HUMBLE_DEV_0_0_0" . 148827975) ("PROFILE_MERCURY_L1_ROS2_HUMBLE_0_0_0" . 3305684269) ("PROFILE_MERCURY_ROS_B1_CLOSE_LOOP_0_1_0" . 2289636462)
    ("PROFILE_MERCURY_ROS_B3_URDF_0_1_0" . 875340020) ("PROFILE_MERCURY_ROS_NOETIC_0_1_0" . 4077659809) ("PROFILE_MERCURY_ROS2_GALACTIC_0_4_0" . 4051266936) ("PROFILE_MERCURY_ROS2_HUMBLE_0_4_0" . 3464990267)
    ("PROFILE_MERCURY_ROS2_MERCURY_E1_0_4_0" . 602633830) ("PROFILE_MERCURY_ROS2_MERCURY_L1_0_4_0" . 1480564859) ("PROFILE_MERCURY_X1_ROS_DEVEL_0_0_0" . 299372540) ("PROFILE_MERCURY_X1_ROS_MAIN_0_0_0" . 2622385943)
    ("PROFILE_MERCURY_X1_ROS_NOETIC_EDU_BASE_V1_0_0_0_0" . 1583069327) ("PROFILE_MERCURY_X1_ROS_NOETIC_EDU_0_0_0" . 443897365) ("PROFILE_MERCURY_X1_ROS2_MAIN_0_0_0" . 3393296063) ("PROFILE_MYAGV_PLUS_ROS2_HUMBLE_DEV_0_0_0" . 260174315)
    ("PROFILE_MYAGV_PLUS_ROS2_HUMBLE_0_0_0" . 2807653249) ("PROFILE_MYAGV_PLUS_ROS2_JAZZY_0_0_0" . 3482657466) ("PROFILE_MYAGV_ROS_MELODIC_DEVEL_0_0_0" . 2967575275) ("PROFILE_MYAGV_ROS_MYAGV_ROS_2023JN_0_0_0" . 399070286)
    ("PROFILE_MYAGV_ROS_MYAGV_ROS_2023PI_0_0_0" . 935576441) ("PROFILE_MYAGV_ROS2_GALACTIC_JN_DEVEL_0_2_0" . 546306549) ("PROFILE_MYAGV_ROS2_GALACTIC_JN_0_2_0" . 3918935422) ("PROFILE_MYCOBOT_ROS_MAIN_0_1_0" . 3617122478)
    ("PROFILE_MYCOBOT_ROS_MYARM_C650_0_1_0" . 1888427280) ("PROFILE_MYCOBOT_ROS_MYCONTROLLER_S570_0_1_0" . 879517379) ("PROFILE_MYCOBOT_ROS_PANDA_P3_0_1_0" . 1417966139) ("PROFILE_MYCOBOT_ROS2_260_X3PI_0_0_0" . 1926881405)
    ("PROFILE_MYCOBOT_ROS2_270_X3PI_0_0_0" . 3790711514) ("PROFILE_MYCOBOTCPP_0_1_0" . 1639922216) ("PROFILE_MYCOBOTCPPLIB_0_1_0" . 2147288709) ("PROFILE_NOETIC_0_1_0" . 2368934880)
    ("PROFILE_PRO_GRIPPER_ROS_MAIN_0_0_0" . 212718355) ("PROFILE_PRO_GRIPPER_ROS_THREE_GRIPPER_TEST_0_0_0" . 229950999) ("PROFILE_PYMYCOBOT_4_0_8" . 1033834955)
  ))
(defparameter *wire-types*
  '(
    ("WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETANGLES_RESPONSE" . 5037111) ("WIRE_TYPE_SENSOR_MSGS_MSG_MULTIDOFJOINTSTATE" . 28441470) ("WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GRIPPERSTATUS_REQUEST" . 55792468) ("WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETGRIPPERVALUE_REQUEST" . 109156463)
    ("WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS" . 120001644) ("WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALSETCOORDS" . 145367230) ("WIRE_TYPE_ULTRAARM_P1_INTERFACES_MSG_MYCOBOTCOORDS" . 157271548) ("WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GETANGLES_RESPONSE" . 168723548)
    ("WIRE_TYPE_MYCOBOT_INTERFACES_SRV_SETCOORDS_REQUEST" . 176616262) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT" . 190631043) ("WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_PUMPSTATUS_REQUEST" . 214978139) ("WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE" . 232456162)
    ("WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GETANGLES_RESPONSE" . 261204871) ("WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_MSG_MYCOBOTSETCOORDS" . 308118490) ("WIRE_TYPE_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS" . 327691582) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3" . 330273489)
    ("WIRE_TYPE_MECHARM_INTERFACES_SRV_GETCOORDS_REQUEST" . 416174258) ("WIRE_TYPE_MOVEIT_MSGS_SRV_GETPOSITIONIK_RESPONSE" . 440929000) ("WIRE_TYPE_MOVEIT_MSGS_SRV_GETPLANNINGSCENE_RESPONSE" . 450967154) ("WIRE_TYPE_OBJECT_RECOGNITION_MSGS_MSG_OBJECTTYPE" . 457600839)
    ("WIRE_TYPE_MOVEIT_MSGS_MSG_POSITIONCONSTRAINT" . 479875479) ("WIRE_TYPE_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL" . 506028302) ("WIRE_TYPE_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK" . 535818194) ("WIRE_TYPE_ULTRAARM_P1_INTERFACES_MSG_MYCOBOTSETCOORDS" . 555584940)
    ("WIRE_TYPE_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERUPDATE" . 579217124) ("WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GRIPPERSTATUS_REQUEST" . 580424234) ("WIRE_TYPE_MECHARM_INTERFACES_SRV_GETANGLES_RESPONSE" . 580881132) ("WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GRIPPERSTATUS_RESPONSE" . 596435974)
    ("WIRE_TYPE_MYCOBOT_INTERFACES_SRV_SETANGLES_REQUEST" . 637163484) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE" . 674125851) ("WIRE_TYPE_ULTRAARM_P1_INTERFACES_MSG_MYCOBOTANGLES" . 700372822) ("WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_LISTCONTROLLERS_REQUEST" . 721356334)
    ("WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_SETANGLES_REQUEST" . 847181767) ("WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE" . 856739846) ("WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALPUMPSTATUS" . 922071188) ("WIRE_TYPE_MYCOBOTPRO630_GAZEBOROS2_SRV_PRO630RPC_RESPONSE" . 967100605)
    ("WIRE_TYPE_MYCOBOTPRO450_GAZEBOROS2_SRV_PRO450RPC_RESPONSE" . 969946829) ("WIRE_TYPE_OCTOMAP_MSGS_MSG_OCTOMAPWITHPOSE" . 1016417540) ("WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALSETANGLES" . 1032338600) ("WIRE_TYPE_VISUALIZATION_MSGS_MSG_MARKER" . 1039484123)
    ("WIRE_TYPE_MOVEIT_MSGS_MSG_VISIBILITYCONSTRAINT" . 1046650220) ("WIRE_TYPE_STD_MSGS_MSG_HEADER" . 1051438685) ("WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_MSG_MYCOBOTGRIPPERSTATUS" . 1071209689) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST" . 1082430533)
    ("WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE" . 1127843338) ("WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_SETCOORDS_RESPONSE" . 1162984669) ("WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMPUMPSTATUS" . 1182040095) ("WIRE_TYPE_STD_MSGS_MSG_STRING" . 1195749121)
    ("WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GETCOORDS_RESPONSE" . 1220869993) ("WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETGRIPPERVALUE_RESPONSE" . 1226658743) ("WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_SETCOORDS_REQUEST" . 1246978503) ("WIRE_TYPE_MYCOBOT_INTERFACES_SRV_PUMPSTATUS_RESPONSE" . 1274783880)
    ("WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GRIPPERSTATUS_REQUEST" . 1286097572) ("WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETANGLES_REQUEST" . 1300397763) ("WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY" . 1303890382) ("WIRE_TYPE_MYCOBOTPRO450_GAZEBOROS2_SRV_PRO450RPC_REQUEST" . 1307126391)
    ("WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETCOORDS_REQUEST" . 1322957997) ("WIRE_TYPE_MOVEIT_MSGS_MSG_COLLISIONOBJECT" . 1358257962) ("WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GRIPPERSTATUS_RESPONSE" . 1360475183) ("WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE" . 1385888647)
    ("WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE" . 1403995258) ("WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GRIPPERSTATUS_REQUEST" . 1409825137) ("WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GETCOORDS_REQUEST" . 1439191275) ("WIRE_TYPE_CONTROLLER_MANAGER_MSGS_MSG_CHAINCONNECTION" . 1455395032)
    ("WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMANGLES" . 1460201143) ("WIRE_TYPE_MOVEIT_MSGS_MSG_JOINTCONSTRAINT" . 1462963354) ("WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY" . 1468727807) ("WIRE_TYPE_MOVEIT_MSGS_SRV_APPLYPLANNINGSCENE_RESPONSE" . 1527306314)
    ("WIRE_TYPE_STD_SRVS_SRV_EMPTY_REQUEST" . 1542884315) ("WIRE_TYPE_MOVEIT_MSGS_SRV_GETSTATEVALIDITY_RESPONSE" . 1560982298) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT" . 1571244019) ("WIRE_TYPE_MOVEIT_MSGS_SRV_APPLYPLANNINGSCENE_REQUEST" . 1576972918)
    ("WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32" . 1666071670) ("WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_SETANGLES_RESPONSE" . 1689970867) ("WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTSTATE" . 1706268826) ("WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_MSG_MYCOBOTCOORDS" . 1725199954)
    ("WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETERVALUE" . 1731710282) ("WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GETCOORDS_REQUEST" . 1874193474) ("WIRE_TYPE_MECHARM_INTERFACES_SRV_PUMPSTATUS_RESPONSE" . 1876347320) ("WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTPUMPSTATUS" . 1886886619)
    ("WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_RESPONSE" . 1928177903) ("WIRE_TYPE_MOVEIT_MSGS_MSG_PLANNINGSCENEWORLD" . 1954036294) ("WIRE_TYPE_MECHARM_INTERFACES_SRV_GRIPPERSTATUS_REQUEST" . 1954815329) ("WIRE_TYPE_VISUALIZATION_MSGS_MSG_UVCOORDINATE" . 1958916600)
    ("WIRE_TYPE_MECHARM_INTERFACES_SRV_SETCOORDS_REQUEST" . 1966688278) ("WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_REQUEST" . 1969367320) ("WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETGRIPPERVALUE_REQUEST" . 1982816841) ("WIRE_TYPE_MOVEIT_MSGS_MSG_OBJECTCOLOR" . 1995036703)
    ("WIRE_TYPE_OCTOMAP_MSGS_MSG_OCTOMAP" . 1997750961) ("WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION" . 2007778622) ("WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETGRIPPERVALUE_RESPONSE" . 2051093813) ("WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT" . 2062206021)
    ("WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION" . 2076999440) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST" . 2078656193) ("WIRE_TYPE_MOVEIT_MSGS_MSG_CONSTRAINTS" . 2096198265) ("WIRE_TYPE_ULTRAARM_P1_INTERFACES_MSG_MYCOBOTGRIPPERSTATUS" . 2139638007)
    ("WIRE_TYPE_MECHARM_INTERFACES_SRV_SETANGLES_RESPONSE" . 2153295648) ("WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY" . 2170580265) ("WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALGRIPPERSTATUS" . 2179536925) ("WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_SETCOORDS_REQUEST" . 2207300121)
    ("WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH" . 2294980202) ("WIRE_TYPE_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERPOSE" . 2311254100) ("WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALCOORDS" . 2321069758) ("WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_MSG_MYCOBOTSETANGLES" . 2355810268)
    ("WIRE_TYPE_SHAPE_MSGS_MSG_MESH" . 2377203833) ("WIRE_TYPE_VISUALIZATION_MSGS_MSG_MESHFILE" . 2382950438) ("WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GETANGLES_REQUEST" . 2383249296) ("WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_SETANGLES_REQUEST" . 2393101565)
    ("WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST" . 2434480433) ("WIRE_TYPE_MOVEIT_MSGS_MSG_COSTSOURCE" . 2434527927) ("WIRE_TYPE_MOVEIT_MSGS_MSG_LINKPADDING" . 2452646660) ("WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_PUMPSTATUS_RESPONSE" . 2510118489)
    ("WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMSETANGLES" . 2516481625) ("WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMSETCOORDS" . 2647259087) ("WIRE_TYPE_CONTROLLER_MANAGER_MSGS_MSG_CONTROLLERSTATE" . 2684665432) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL" . 2709551861)
    ("WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST" . 2728878210) ("WIRE_TYPE_MOVEIT_MSGS_MSG_BOUNDINGVOLUME" . 2744139905) ("WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME" . 2749373673) ("WIRE_TYPE_MOVEIT_MSGS_MSG_ATTACHEDCOLLISIONOBJECT" . 2766414990)
    ("WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GETCOORDS_RESPONSE" . 2797724334) ("WIRE_TYPE_MECHARM_INTERFACES_SRV_SETCOORDS_RESPONSE" . 2809439338) ("WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE" . 2818941008) ("WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMGRIPPERSTATUS" . 2820294552)
    ("WIRE_TYPE_MOVEIT_MSGS_MSG_PLANNINGSCENE" . 2829282394) ("WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTSETANGLES" . 2832608085) ("WIRE_TYPE_MECHARM_INTERFACES_SRV_GETANGLES_REQUEST" . 2847822176) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED" . 2848275800)
    ("WIRE_TYPE_SENSOR_MSGS_MSG_COMPRESSEDIMAGE" . 2849356969) ("WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTANGLES" . 2858166427) ("WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETCOORDS_REQUEST" . 2865629755) ("WIRE_TYPE_MYCOBOT_INTERFACES_SRV_SETCOORDS_RESPONSE" . 2867151386)
    ("WIRE_TYPE_STD_MSGS_MSG_BOOL" . 2889004680) ("WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETANGLES_REQUEST" . 2922973129) ("WIRE_TYPE_STD_SRVS_SRV_EMPTY_RESPONSE" . 2932879065) ("WIRE_TYPE_MOVEIT_MSGS_MSG_DISPLAYTRAJECTORY" . 2960653970)
    ("WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST" . 2975255862) ("WIRE_TYPE_STD_MSGS_MSG_COLORRGBA" . 3005912773) ("WIRE_TYPE_MOVEIT_MSGS_SRV_GETSTATEVALIDITY_REQUEST" . 3040239174) ("WIRE_TYPE_SHAPE_MSGS_MSG_MESHTRIANGLE" . 3059935537)
    ("WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT" . 3073711352) ("WIRE_TYPE_SHAPE_MSGS_MSG_SOLIDPRIMITIVE" . 3186201064) ("WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALANGLES" . 3208041128) ("WIRE_TYPE_MECHARM_INTERFACES_SRV_GETCOORDS_RESPONSE" . 3229189854)
    ("WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_SETANGLES_RESPONSE" . 3253657309) ("WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GRIPPERSTATUS_RESPONSE" . 3285729848) ("WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETANGLES_RESPONSE" . 3312670193) ("WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTCOORDS" . 3326974057)
    ("WIRE_TYPE_MECHARM_INTERFACES_SRV_GRIPPERSTATUS_RESPONSE" . 3327095647) ("WIRE_TYPE_MOVEIT_MSGS_MSG_ALLOWEDCOLLISIONMATRIX" . 3386229266) ("WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETCOORDS_RESPONSE" . 3396304275) ("WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTTRAJECTORY" . 3463828636)
    ("WIRE_TYPE_MOVEIT_MSGS_MSG_ORIENTATIONCONSTRAINT" . 3480724124) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE" . 3490289368) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON" . 3525738587) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION" . 3542516987)
    ("WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTSETCOORDS" . 3558315859) ("WIRE_TYPE_MECHARM_INTERFACES_SRV_PUMPSTATUS_REQUEST" . 3563937236) ("WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_SETANGLES_REQUEST" . 3602290253) ("WIRE_TYPE_MOVEIT_MSGS_MSG_MOVEITERRORCODES" . 3604868255)
    ("WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO" . 3610239674) ("WIRE_TYPE_MOVEIT_MSGS_MSG_ALLOWEDCOLLISIONENTRY" . 3626744857) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM" . 3634546013) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE" . 3637406015)
    ("WIRE_TYPE_MOVEIT_MSGS_MSG_POSITIONIKREQUEST" . 3678509857) ("WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY" . 3690838273) ("WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_SETCOORDS_RESPONSE" . 3723650349) ("WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_RESPONSE" . 3724410228)
    ("WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT" . 3732943991) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED" . 3741478445) ("WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMCOORDS" . 3746500269) ("WIRE_TYPE_VISUALIZATION_MSGS_MSG_MENUENTRY" . 3753745686)
    ("WIRE_TYPE_STD_MSGS_MSG_EMPTY" . 3773208729) ("WIRE_TYPE_MOVEIT_MSGS_SRV_GETPLANNINGSCENE_REQUEST" . 3781210670) ("WIRE_TYPE_MYCOBOTPRO630_GAZEBOROS2_SRV_PRO630RPC_REQUEST" . 3788024103) ("WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_SETCOORDS_REQUEST" . 3849109079)
    ("WIRE_TYPE_MOVEIT_MSGS_MSG_CONTACTINFORMATION" . 3915608917) ("WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTGRIPPERSTATUS" . 3957317228) ("WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GETANGLES_REQUEST" . 3961850521) ("WIRE_TYPE_MYCOBOT_INTERFACES_SRV_PUMPSTATUS_REQUEST" . 3969836324)
    ("WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_SETCOORDS_RESPONSE" . 3994481159) ("WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID" . 4013926049) ("WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_MSG_MYCOBOTANGLES" . 4044597332) ("WIRE_TYPE_MYCOBOT_INTERFACES_SRV_SETANGLES_RESPONSE" . 4044927344)
    ("WIRE_TYPE_MOVEIT_MSGS_SRV_GETPOSITIONIK_REQUEST" . 4051798020) ("WIRE_TYPE_MECHARM_INTERFACES_SRV_SETANGLES_REQUEST" . 4097660428) ("WIRE_TYPE_SHAPE_MSGS_MSG_PLANE" . 4102875366) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK" . 4103457345)
    ("WIRE_TYPE_MOVEIT_MSGS_MSG_LINKSCALE" . 4113859415) ("WIRE_TYPE_ULTRAARM_P1_INTERFACES_MSG_MYCOBOTSETANGLES" . 4164861030) ("WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_SETANGLES_RESPONSE" . 4191487779) ("WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETCOORDS_RESPONSE" . 4194697145)
    ("WIRE_TYPE_MOVEIT_MSGS_MSG_CONSTRAINTEVALRESULT" . 4195229743) ("WIRE_TYPE_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKER" . 4203326197) ("WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GRIPPERSTATUS_RESPONSE" . 4207309064) ("WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_LISTCONTROLLERS_RESPONSE" . 4280250994)
  ))
(defparameter *official-constants*
  '(
    ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED" . 6) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED" . 1) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED" . 5) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING" . 3)
    ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING" . 2) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED" . 4) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN" . 0) ("CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED" . 3)
    ("CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE" . 0) ("CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED" . 1) ("CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID" . 2) ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED" . -5)
    ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL" . -1) ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS" . -2) ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP" . -3) ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED" . -4)
    ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL" . 0) ("CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION" . 5) ("CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION" . 4) ("CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS" . 1)
    ("CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS" . 2) ("CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS" . 3) ("CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_BEST_EFFORT" . 1) ("CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_STRICT" . 2)
    ("CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_ADD" . 0) ("CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_APPEND" . 2) ("CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_MOVE" . 3) ("CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_REMOVE" . 1)
    ("CONST_MOVEIT_MSGS_MSG_CONTACTINFORMATION_ROBOT_ATTACHED" . 2) ("CONST_MOVEIT_MSGS_MSG_CONTACTINFORMATION_ROBOT_LINK" . 0) ("CONST_MOVEIT_MSGS_MSG_CONTACTINFORMATION_WORLD_OBJECT" . 1) ("CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_ABORT" . -30)
    ("CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_COLLISION_CHECKING_UNAVAILABLE" . -22) ("CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_COMMUNICATION_FAILURE" . -25) ("CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_CONTROL_FAILED" . -4) ("CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_CRASH" . -29)
    ("CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_FAILURE" . 99999) ("CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_FRAME_TRANSFORM_FAILURE" . -21) ("CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_GOAL_CONSTRAINTS_VIOLATED" . -14) ("CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_GOAL_IN_COLLISION" . -12)
    ("CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_GOAL_STATE_INVALID" . -27) ("CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_GOAL_VIOLATES_PATH_CONSTRAINTS" . -13) ("CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_GOAL_CONSTRAINTS" . -16) ("CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_GROUP_NAME" . -15)
    ("CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_LINK_NAME" . -18) ("CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_MOTION_PLAN" . -2) ("CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_OBJECT_NAME" . -19) ("CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_ROBOT_STATE" . -17)
    ("CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_MOTION_PLAN_INVALIDATED_BY_ENVIRONMENT_CHANGE" . -3) ("CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_NO_IK_SOLUTION" . -31) ("CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_PLANNING_FAILED" . -1) ("CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_PREEMPTED" . -7)
    ("CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_ROBOT_STATE_STALE" . -23) ("CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_SENSOR_INFO_STALE" . -24) ("CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_START_STATE_INVALID" . -26) ("CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_START_STATE_IN_COLLISION" . -10)
    ("CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_START_STATE_VIOLATES_PATH_CONSTRAINTS" . -11) ("CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_SUCCESS" . 1) ("CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_TIMED_OUT" . -6) ("CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_UNABLE_TO_AQUIRE_SENSOR_DATA" . -5)
    ("CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_UNRECOGNIZED_GOAL_TYPE" . -28) ("CONST_MOVEIT_MSGS_MSG_ORIENTATIONCONSTRAINT_ROTATION_VECTOR" . 1) ("CONST_MOVEIT_MSGS_MSG_ORIENTATIONCONSTRAINT_XYZ_EULER_ANGLES" . 0) ("CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_ALLOWED_COLLISION_MATRIX" . 128)
    ("CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_LINK_PADDING_AND_SCALING" . 256) ("CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_OBJECT_COLORS" . 512) ("CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_OCTOMAP" . 32) ("CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_ROBOT_STATE" . 2)
    ("CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_ROBOT_STATE_ATTACHED_OBJECTS" . 4) ("CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_SCENE_SETTINGS" . 1) ("CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_TRANSFORMS" . 64) ("CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_WORLD_OBJECT_GEOMETRY" . 16)
    ("CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_WORLD_OBJECT_NAMES" . 8) ("CONST_MOVEIT_MSGS_MSG_VISIBILITYCONSTRAINT_SENSOR_X" . 2) ("CONST_MOVEIT_MSGS_MSG_VISIBILITYCONSTRAINT_SENSOR_Y" . 1) ("CONST_MOVEIT_MSGS_MSG_VISIBILITYCONSTRAINT_SENSOR_Z" . 0)
    ("CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX" . 1) ("CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_X" . 0) ("CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_Y" . 1) ("CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_Z" . 2)
    ("CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE" . 4) ("CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE_HEIGHT" . 0) ("CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE_RADIUS" . 1) ("CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER" . 3)
    ("CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER_HEIGHT" . 0) ("CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER_RADIUS" . 1) ("CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_PRISM" . 5) ("CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_PRISM_HEIGHT" . 0)
    ("CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_SPHERE" . 2) ("CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_SPHERE_RADIUS" . 0) ("CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_BUTTON" . 2) ("CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_FIXED" . 1)
    ("CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_INHERIT" . 0) ("CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MENU" . 1) ("CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MOVE_3D" . 7) ("CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MOVE_AXIS" . 3)
    ("CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MOVE_PLANE" . 4) ("CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MOVE_ROTATE" . 6) ("CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MOVE_ROTATE_3D" . 9) ("CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_NONE" . 0)
    ("CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_ROTATE_3D" . 8) ("CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_ROTATE_AXIS" . 5) ("CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_VIEW_FACING" . 2) ("CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_BUTTON_CLICK" . 3)
    ("CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_KEEP_ALIVE" . 0) ("CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_MENU_SELECT" . 2) ("CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_MOUSE_DOWN" . 4) ("CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_MOUSE_UP" . 5)
    ("CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_POSE_UPDATE" . 1) ("CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERUPDATE_KEEP_ALIVE" . 0) ("CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERUPDATE_UPDATE" . 1) ("CONST_VISUALIZATION_MSGS_MSG_MARKER_ADD" . 0)
    ("CONST_VISUALIZATION_MSGS_MSG_MARKER_ARROW" . 0) ("CONST_VISUALIZATION_MSGS_MSG_MARKER_CUBE" . 1) ("CONST_VISUALIZATION_MSGS_MSG_MARKER_CUBE_LIST" . 6) ("CONST_VISUALIZATION_MSGS_MSG_MARKER_CYLINDER" . 3)
    ("CONST_VISUALIZATION_MSGS_MSG_MARKER_DELETE" . 2) ("CONST_VISUALIZATION_MSGS_MSG_MARKER_DELETEALL" . 3) ("CONST_VISUALIZATION_MSGS_MSG_MARKER_LINE_LIST" . 5) ("CONST_VISUALIZATION_MSGS_MSG_MARKER_LINE_STRIP" . 4)
    ("CONST_VISUALIZATION_MSGS_MSG_MARKER_MESH_RESOURCE" . 10) ("CONST_VISUALIZATION_MSGS_MSG_MARKER_MODIFY" . 0) ("CONST_VISUALIZATION_MSGS_MSG_MARKER_POINTS" . 8) ("CONST_VISUALIZATION_MSGS_MSG_MARKER_SPHERE" . 2)
    ("CONST_VISUALIZATION_MSGS_MSG_MARKER_SPHERE_LIST" . 7) ("CONST_VISUALIZATION_MSGS_MSG_MARKER_TEXT_VIEW_FACING" . 9) ("CONST_VISUALIZATION_MSGS_MSG_MARKER_TRIANGLE_LIST" . 11) ("CONST_VISUALIZATION_MSGS_MSG_MENUENTRY_FEEDBACK" . 0)
    ("CONST_VISUALIZATION_MSGS_MSG_MENUENTRY_ROSLAUNCH" . 2) ("CONST_VISUALIZATION_MSGS_MSG_MENUENTRY_ROSRUN" . 1)
  ))
(defparameter *official-records*
  '(
    "action_msgs/msg/GoalInfo" "action_msgs/msg/GoalStatus" "action_msgs/msg/GoalStatusArray" "action_msgs/srv/CancelGoal_Request"
    "action_msgs/srv/CancelGoal_Response" "builtin_interfaces/msg/Duration" "builtin_interfaces/msg/Time" "control_msgs/action/FollowJointTrajectory_Feedback"
    "control_msgs/action/FollowJointTrajectory_FeedbackMessage" "control_msgs/action/FollowJointTrajectory_GetResult_Request" "control_msgs/action/FollowJointTrajectory_GetResult_Response" "control_msgs/action/FollowJointTrajectory_Goal"
    "control_msgs/action/FollowJointTrajectory_Result" "control_msgs/action/FollowJointTrajectory_SendGoal_Request" "control_msgs/action/FollowJointTrajectory_SendGoal_Response" "control_msgs/msg/JointComponentTolerance"
    "control_msgs/msg/JointTolerance" "controller_manager_msgs/msg/ChainConnection" "controller_manager_msgs/msg/ControllerState" "controller_manager_msgs/srv/ListControllers_Request"
    "controller_manager_msgs/srv/ListControllers_Response" "controller_manager_msgs/srv/SwitchController_Request" "controller_manager_msgs/srv/SwitchController_Response" "geometry_msgs/msg/Point"
    "geometry_msgs/msg/Point32" "geometry_msgs/msg/Polygon" "geometry_msgs/msg/Pose" "geometry_msgs/msg/PoseStamped"
    "geometry_msgs/msg/Quaternion" "geometry_msgs/msg/Transform" "geometry_msgs/msg/TransformStamped" "geometry_msgs/msg/Twist"
    "geometry_msgs/msg/Vector3" "geometry_msgs/msg/Wrench" "mecharm_interfaces/msg/MecharmAngles" "mecharm_interfaces/msg/MecharmCoords"
    "mecharm_interfaces/msg/MecharmGripperStatus" "mecharm_interfaces/msg/MecharmPumpStatus" "mecharm_interfaces/msg/MecharmSetAngles" "mecharm_interfaces/msg/MecharmSetCoords"
    "mecharm_interfaces/srv/GetAngles_Request" "mecharm_interfaces/srv/GetAngles_Response" "mecharm_interfaces/srv/GetCoords_Request" "mecharm_interfaces/srv/GetCoords_Response"
    "mecharm_interfaces/srv/GripperStatus_Request" "mecharm_interfaces/srv/GripperStatus_Response" "mecharm_interfaces/srv/PumpStatus_Request" "mecharm_interfaces/srv/PumpStatus_Response"
    "mecharm_interfaces/srv/SetAngles_Request" "mecharm_interfaces/srv/SetAngles_Response" "mecharm_interfaces/srv/SetCoords_Request" "mecharm_interfaces/srv/SetCoords_Response"
    "moveit_msgs/msg/AllowedCollisionEntry" "moveit_msgs/msg/AllowedCollisionMatrix" "moveit_msgs/msg/AttachedCollisionObject" "moveit_msgs/msg/BoundingVolume"
    "moveit_msgs/msg/CollisionObject" "moveit_msgs/msg/ConstraintEvalResult" "moveit_msgs/msg/Constraints" "moveit_msgs/msg/ContactInformation"
    "moveit_msgs/msg/CostSource" "moveit_msgs/msg/DisplayTrajectory" "moveit_msgs/msg/JointConstraint" "moveit_msgs/msg/LinkPadding"
    "moveit_msgs/msg/LinkScale" "moveit_msgs/msg/MoveItErrorCodes" "moveit_msgs/msg/ObjectColor" "moveit_msgs/msg/OrientationConstraint"
    "moveit_msgs/msg/PlanningScene" "moveit_msgs/msg/PlanningSceneComponents" "moveit_msgs/msg/PlanningSceneWorld" "moveit_msgs/msg/PositionConstraint"
    "moveit_msgs/msg/PositionIKRequest" "moveit_msgs/msg/RobotState" "moveit_msgs/msg/RobotTrajectory" "moveit_msgs/msg/VisibilityConstraint"
    "moveit_msgs/srv/ApplyPlanningScene_Request" "moveit_msgs/srv/ApplyPlanningScene_Response" "moveit_msgs/srv/GetPlanningScene_Request" "moveit_msgs/srv/GetPlanningScene_Response"
    "moveit_msgs/srv/GetPositionIK_Request" "moveit_msgs/srv/GetPositionIK_Response" "moveit_msgs/srv/GetStateValidity_Request" "moveit_msgs/srv/GetStateValidity_Response"
    "mycobot_interfaces/msg/MycobotAngles" "mycobot_interfaces/msg/MycobotCoords" "mycobot_interfaces/msg/MycobotGripperStatus" "mycobot_interfaces/msg/MycobotPumpStatus"
    "mycobot_interfaces/msg/MycobotSetAngles" "mycobot_interfaces/msg/MycobotSetCoords" "mycobot_interfaces/srv/GetAngles_Request" "mycobot_interfaces/srv/GetAngles_Response"
    "mycobot_interfaces/srv/GetCoords_Request" "mycobot_interfaces/srv/GetCoords_Response" "mycobot_interfaces/srv/GripperStatus_Request" "mycobot_interfaces/srv/GripperStatus_Response"
    "mycobot_interfaces/srv/PumpStatus_Request" "mycobot_interfaces/srv/PumpStatus_Response" "mycobot_interfaces/srv/SetAngles_Request" "mycobot_interfaces/srv/SetAngles_Response"
    "mycobot_interfaces/srv/SetCoords_Request" "mycobot_interfaces/srv/SetCoords_Response" "mycobot_pro450_interfaces/msg/MycobotAngles" "mycobot_pro450_interfaces/msg/MycobotCoords"
    "mycobot_pro450_interfaces/msg/MycobotGripperStatus" "mycobot_pro450_interfaces/msg/MycobotSetAngles" "mycobot_pro450_interfaces/msg/MycobotSetCoords" "mycobot_pro450_interfaces/srv/GetAngles_Request"
    "mycobot_pro450_interfaces/srv/GetAngles_Response" "mycobot_pro450_interfaces/srv/GetCoords_Request" "mycobot_pro450_interfaces/srv/GetCoords_Response" "mycobot_pro450_interfaces/srv/GetGripperValue_Request"
    "mycobot_pro450_interfaces/srv/GetGripperValue_Response" "mycobot_pro450_interfaces/srv/GripperStatus_Request" "mycobot_pro450_interfaces/srv/GripperStatus_Response" "mycobot_pro450_interfaces/srv/SetAngles_Request"
    "mycobot_pro450_interfaces/srv/SetAngles_Response" "mycobot_pro450_interfaces/srv/SetCoords_Request" "mycobot_pro450_interfaces/srv/SetCoords_Response" "mycobotpro450_gazeboros2/srv/Pro450Rpc_Request"
    "mycobotpro450_gazeboros2/srv/Pro450Rpc_Response" "mycobotpro630_gazeboros2/srv/Pro630Rpc_Request" "mycobotpro630_gazeboros2/srv/Pro630Rpc_Response" "mypalletizer_interfaces/msg/MypalAngles"
    "mypalletizer_interfaces/msg/MypalCoords" "mypalletizer_interfaces/msg/MypalGripperStatus" "mypalletizer_interfaces/msg/MypalPumpStatus" "mypalletizer_interfaces/msg/MypalSetAngles"
    "mypalletizer_interfaces/msg/MypalSetCoords" "mypalletizer_interfaces/srv/GetAngles_Request" "mypalletizer_interfaces/srv/GetAngles_Response" "mypalletizer_interfaces/srv/GetCoords_Request"
    "mypalletizer_interfaces/srv/GetCoords_Response" "mypalletizer_interfaces/srv/GripperStatus_Request" "mypalletizer_interfaces/srv/GripperStatus_Response" "mypalletizer_interfaces/srv/PumpStatus_Request"
    "mypalletizer_interfaces/srv/PumpStatus_Response" "mypalletizer_interfaces/srv/SetAngles_Request" "mypalletizer_interfaces/srv/SetAngles_Response" "mypalletizer_interfaces/srv/SetCoords_Request"
    "mypalletizer_interfaces/srv/SetCoords_Response" "object_recognition_msgs/msg/ObjectType" "octomap_msgs/msg/Octomap" "octomap_msgs/msg/OctomapWithPose"
    "rcl_interfaces/msg/ParameterValue" "rcl_interfaces/srv/GetParameters_Request" "rcl_interfaces/srv/GetParameters_Response" "sensor_msgs/msg/CompressedImage"
    "sensor_msgs/msg/Image" "sensor_msgs/msg/JointState" "sensor_msgs/msg/MultiDOFJointState" "shape_msgs/msg/Mesh"
    "shape_msgs/msg/MeshTriangle" "shape_msgs/msg/Plane" "shape_msgs/msg/SolidPrimitive" "std_msgs/msg/Bool"
    "std_msgs/msg/ColorRGBA" "std_msgs/msg/Empty" "std_msgs/msg/Float64MultiArray" "std_msgs/msg/Header"
    "std_msgs/msg/MultiArrayDimension" "std_msgs/msg/MultiArrayLayout" "std_msgs/msg/String" "std_srvs/srv/Empty_Request"
    "std_srvs/srv/Empty_Response" "trajectory_msgs/msg/JointTrajectory" "trajectory_msgs/msg/JointTrajectoryPoint" "trajectory_msgs/msg/MultiDOFJointTrajectory"
    "trajectory_msgs/msg/MultiDOFJointTrajectoryPoint" "ultraarm_p1_interfaces/msg/MycobotAngles" "ultraarm_p1_interfaces/msg/MycobotCoords" "ultraarm_p1_interfaces/msg/MycobotGripperStatus"
    "ultraarm_p1_interfaces/msg/MycobotSetAngles" "ultraarm_p1_interfaces/msg/MycobotSetCoords" "ultraarm_p1_interfaces/srv/GetAngles_Request" "ultraarm_p1_interfaces/srv/GetAngles_Response"
    "ultraarm_p1_interfaces/srv/GetCoords_Request" "ultraarm_p1_interfaces/srv/GetCoords_Response" "ultraarm_p1_interfaces/srv/GetGripperValue_Request" "ultraarm_p1_interfaces/srv/GetGripperValue_Response"
    "ultraarm_p1_interfaces/srv/GripperStatus_Request" "ultraarm_p1_interfaces/srv/GripperStatus_Response" "ultraarm_p1_interfaces/srv/SetAngles_Request" "ultraarm_p1_interfaces/srv/SetAngles_Response"
    "ultraarm_p1_interfaces/srv/SetCoords_Request" "ultraarm_p1_interfaces/srv/SetCoords_Response" "unique_identifier_msgs/msg/UUID" "visualization_msgs/msg/InteractiveMarker"
    "visualization_msgs/msg/InteractiveMarkerControl" "visualization_msgs/msg/InteractiveMarkerFeedback" "visualization_msgs/msg/InteractiveMarkerPose" "visualization_msgs/msg/InteractiveMarkerUpdate"
    "visualization_msgs/msg/Marker" "visualization_msgs/msg/MenuEntry" "visualization_msgs/msg/MeshFile" "visualization_msgs/msg/UVCoordinate"
  ))
(defparameter *routes*
  '(
    "/battery_status" "/binding/agv_pro_msgs_msg_AGVProStatus" "/binding/agv_pro_msgs_msg_FollowerPoint" "/binding/cartographer_ros_msgs_msg_BagfileProgress"
    "/binding/cartographer_ros_msgs_msg_HistogramBucket" "/binding/cartographer_ros_msgs_msg_LandmarkEntry" "/get_digital_input" "/navigate_to_pose/_action/get_result"
    "/robot1/navigate_through_poses/_action/get_result" "/get_digital_input" "/get_angles" "/binding/agv_pro_msgs_srv_GetDigitalInput"
    "/binding/agv_pro_msgs_srv_SetDigitalOutput" "/binding/agv_pro_msgs_srv_SetLedColor" "/binding/agv_pro_msgs_srv_SetLedMode" "/binding/cartographer_ros_msgs_srv_FinishTrajectory"
  ))
(defparameter *rt-operations*
  '(
  ))
(defparameter *feedback-routes* '(
    "/battery_status" "/binding/agv_pro_msgs_msg_AGVProStatus" "/binding/agv_pro_msgs_msg_FollowerPoint" "/binding/cartographer_ros_msgs_msg_BagfileProgress"
    "/binding/cartographer_ros_msgs_msg_HistogramBucket" "/binding/cartographer_ros_msgs_msg_LandmarkEntry"
  ))
(defparameter *command-routes* '(
    "/get_digital_input" "/navigate_to_pose/_action/get_result" "/robot1/navigate_through_poses/_action/get_result" "/get_angles"
    "/binding/agv_pro_msgs_srv_GetDigitalInput" "/binding/agv_pro_msgs_srv_SetDigitalOutput" "/binding/agv_pro_msgs_srv_SetLedColor" "/binding/agv_pro_msgs_srv_SetLedMode"
    "/binding/cartographer_ros_msgs_srv_FinishTrajectory"
  ))
(defparameter *official-records-ht* (make-hash-table :test #'equal))
(dolist (x *official-records*) (setf (gethash x *official-records-ht*) t))
(defparameter *routes-ht* (make-hash-table :test #'equal))
(dolist (x *routes*) (setf (gethash x *routes-ht*) t))
(defparameter *route-roles-ht* (make-hash-table :test #'equal))
(dolist (x *feedback-routes*) (setf (gethash x *route-roles-ht*) "feedback"))
(dolist (x *command-routes*) (setf (gethash x *route-roles-ht*) "command"))
(defparameter *rt-operations-ht* (make-hash-table :test #'eql))
(dolist (x *rt-operations*) (setf (gethash (car x) *rt-operations-ht*) (cdr x)))
(defun has-official-record (name) (and (stringp name) (not (null (gethash name *official-records-ht*)))))
(defun has-route (endpoint) (and (stringp endpoint) (not (null (gethash endpoint *routes-ht*)))))
(defun route-role (endpoint) (when (stringp endpoint) (gethash endpoint *route-roles-ht*)))
(defun agp-page-count (total-len page-cap)
  (if (and (integerp total-len) (integerp page-cap) (> total-len 0) (<= total-len #xffffffffffffffff) (> page-cap 0) (<= page-cap #xffffffff))
      (ceiling total-len page-cap)
      0))
(defun rt-op-name (type-id) (when (integerp type-id) (gethash type-id *rt-operations-ht*)))
(defun _wros-valid-bytes-p (seq minlen)
  (and (or (vectorp seq) (listp seq)) (>= (length seq) minlen)
       (if (vectorp seq)
           (dotimes (i (length seq) t) (let ((x (aref seq i))) (unless (and (integerp x) (<= 0 x 255)) (return nil))))
           (every (lambda (x) (and (integerp x) (<= 0 x 255))) seq))))
(defun agp-encode-page (flags total-len page-offset payload)
  (when (and (integerp flags) (<= 0 flags #xffffffff)
             (integerp total-len) (<= 0 total-len #xffffffffffffffff)
             (integerp page-offset) (<= 0 page-offset #xffffffff)
             (_wros-valid-bytes-p payload 0))
    (let ((plen (length payload)))
      (when (and (<= plen #xffffffff) (<= (+ page-offset plen) total-len))
        (let ((out (make-array (+ 24 plen) :initial-element 0)))
          (setf (aref out 0) #x41 (aref out 1) #x47 (aref out 2) #x50 (aref out 3) #x01)
          (dotimes (i 4) (setf (aref out (+ 4 i)) (logand (ash flags (* -8 i)) #xff)))
          (dotimes (i 8) (setf (aref out (+ 8 i)) (logand (ash total-len (* -8 i)) #xff)))
          (dotimes (i 4) (setf (aref out (+ 16 i)) (logand (ash page-offset (* -8 i)) #xff)))
          (dotimes (i 4) (setf (aref out (+ 20 i)) (logand (ash plen (* -8 i)) #xff)))
          (dotimes (i plen) (setf (aref out (+ 24 i)) (elt payload i)))
          out)))))
(defun agp-decode-page (frame)
  (when (and (_wros-valid-bytes-p frame 24) (= (elt frame 0) #x41) (= (elt frame 1) #x47) (= (elt frame 2) #x50) (= (elt frame 3) #x01))
    (let ((fl 0) (tl 0) (off 0) (pl 0))
      (dotimes (i 4) (setf fl (logior fl (ash (elt frame (+ 4 i)) (* 8 i)))))
      (dotimes (i 8) (setf tl (logior tl (ash (elt frame (+ 8 i)) (* 8 i)))))
      (dotimes (i 4) (setf off (logior off (ash (elt frame (+ 16 i)) (* 8 i)))))
      (dotimes (i 4) (setf pl (logior pl (ash (elt frame (+ 20 i)) (* 8 i)))))
      (when (and (= (+ 24 pl) (length frame)) (<= (+ off pl) tl))
        (let ((pay (make-array pl :initial-element 0)))
          (dotimes (i pl) (setf (aref pay i) (elt frame (+ 24 i))))
          (list fl tl off pl pay))))))
(defparameter *sample-frame* #(1 255 2))
(defparameter *record-fields*
  (list
   (list :status 0 0 0 1 nil #(1))
   (list :pin1 1 0 1 1 nil #(255))
   (list :pin2 2 0 2 1 nil #(2))
  ))

(defun sample-observation ()
  (mapcar (lambda (f) (cons (first f) (copy-seq (seventh f)))) *record-fields*))

(defun decode-observation (data)
  (when (typep data 'sequence)
    (let ((n (length data)) (acc (list (cons :_wire (copy-seq data)))))
      (dolist (f *record-fields* (nreverse acc))
        (let* ((loc (list nil nil)) (v (uwrosv2-obs:project-bytes data n 0 (second f) (third f) loc)))
          (unless v (return-from decode-observation nil))
          (push (cons (list :_position (first f)) loc) acc)
          (push (cons (first f) v) acc))))))

(defun encode-observation (rec)
  (let ((out (copy-seq (or (cdr (assoc :_wire rec)) *sample-frame*))))
    (dolist (f *record-fields* out)
      (let ((pair (assoc (first f) rec)))
        (unless (and pair (= (length (cdr pair)) (fifth f))) (return-from encode-observation nil))
        (let* ((loc (cdr (assoc (list :_position (first f)) rec :test #'equal))) (off (if loc (first loc) (fourth f))) (w (fifth f)) (big (if loc (second loc) (sixth f))) (val (cdr pair)))
          (dotimes (k w)
            (setf (aref out (+ off k)) (logand (aref val (if big (- w 1 k) k)) #xff))))))))

(defun encode-command-envelope (seq payload)
  (when (and (integerp seq) (<= 0 seq #xffffffffffffffff) (_wros-valid-bytes-p payload 0))
    (let* ((plen (length payload))
           (out (make-array (+ 8 plen) :initial-element 0)))
      (dotimes (i 8)
        (setf (aref out i) (logand (ash seq (* -8 i)) #xff)))
      (dotimes (i plen)
        (setf (aref out (+ 8 i)) (elt payload i)))
      out)))

(defun decode-feedback-envelope (frame)
  (when (_wros-valid-bytes-p frame 8)
    (let ((seq 0)
          (payload (make-array (- (length frame) 8) :initial-element 0)))
      (dotimes (i 8)
        (setf seq (logior seq (ash (elt frame i) (* 8 i)))))
      (dotimes (i (length payload))
        (setf (aref payload i) (elt frame (+ 8 i))))
      (values seq payload))))

(defstruct robot-client (memory-index 0) (capability 0) (transport nil))

(defun robot-version (client)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "elephant.version")
      *default-version*))

(defun robot-profile (client)
  (if (not *has-profile*) 0
      (if (robot-client-transport client)
          (funcall (robot-client-transport client) "elephant.profile")
          *default-profile-id*)))

(defun robot-encode-wire (client type-id payload &optional big-endian)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "elephant.wire.encode" type-id big-endian (robot-client-memory-index client) payload)
      (values 0 (copy-seq payload))))

(defun robot-decode-wire (client type-id wire &optional rmw-buffer)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "elephant.wire.decode" type-id rmw-buffer (robot-client-memory-index client) wire)
      (values 0 (copy-seq wire))))

(defun robot-feedback-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "elephant.feedback.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-feedback-take (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "elephant.feedback.take" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 #())))

(defun robot-command-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "elephant.command.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-command-result (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "elephant.command.result" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 #())))

(defun robot-submit-command-seq (client seq payload)
  (let ((env (encode-command-envelope seq payload)))
    (if env (robot-command-submit client env) (values 22 #()))))

(defun robot-submit-feedback-seq (client seq payload)
  (let ((env (encode-command-envelope seq payload)))
    (if env (robot-feedback-submit client env) (values 22 #()))))

(defun robot-encode-observation-wire (client rec &optional (type-id 0) big-endian)
  (let ((raw (encode-observation rec)))
    (if raw (robot-encode-wire client type-id raw big-endian) (values 22 #()))))

(defparameter *domain-dof* 6)
(defparameter *domain-control-hz* 100)
(defparameter *mycobot-power-off* 0)
(defparameter *mycobot-power-on* 1)
(defparameter *mycobot-servo-focus-all* 7)
(defparameter *mycobot-gripper-open* 0)
(defparameter *mycobot-gripper-close* 1)
(defparameter *myarm-pump-off* 0)
(defparameter *myarm-pump-on* 1)
(defparameter *mycobot-fresh-mode-rt* 1)
(defun wros-read-i32-le (b off)
  (let ((u (logior (elt b off) (ash (elt b (+ off 1)) 8) (ash (elt b (+ off 2)) 16) (ash (elt b (+ off 3)) 24))))
    (if (>= u #x80000000) (- u #x100000000) u)))
(defun wros-write-i32-le (b off v)
  (let ((u (logand v #xffffffff)))
    (dotimes (i 4) (setf (aref b (+ off i)) (logand (ash u (* -8 i)) #xff)))))
(defun wros-bytes-p (b minlen)
  (and (or (vectorp b) (listp b))
       (>= (length b) minlen)
       (loop for i from 0 below minlen always (let ((x (elt b i))) (and (integerp x) (<= 0 x 255))))))
;; Record MyCobotPowerModeCmd: MyCobot power_on, release_all_servos, and fresh-mode setup
(defstruct my-cobot-power-mode-cmd (power-on-bit 1) (fresh-mode-code 1) (servo-focus-bit 1) (baud-preset-code 2) (rgb-led-code 2))
(defun my-cobot-power-mode-cmd-validate (r)
  (and (my-cobot-power-mode-cmd-p r) (let ((v (my-cobot-power-mode-cmd-power-on-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (my-cobot-power-mode-cmd-fresh-mode-code r))) (and (integerp v) (<= 0 v 1))) (let ((v (my-cobot-power-mode-cmd-servo-focus-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (my-cobot-power-mode-cmd-baud-preset-code r))) (and (integerp v) (<= 0 v 4))) (let ((v (my-cobot-power-mode-cmd-rgb-led-code r))) (and (integerp v) (<= 0 v 7)))))
(defun my-cobot-power-mode-cmd-encode (r)
  (when (my-cobot-power-mode-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464994305)
      (wros-write-i32-le out 4 (my-cobot-power-mode-cmd-power-on-bit r))
      (wros-write-i32-le out 8 (my-cobot-power-mode-cmd-fresh-mode-code r))
      (wros-write-i32-le out 12 (my-cobot-power-mode-cmd-servo-focus-bit r))
      (wros-write-i32-le out 16 (my-cobot-power-mode-cmd-baud-preset-code r))
      (wros-write-i32-le out 20 (my-cobot-power-mode-cmd-rgb-led-code r))
      out)))
(defun my-cobot-power-mode-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464994305))
    (let ((r (make-my-cobot-power-mode-cmd :power-on-bit (wros-read-i32-le b 4) :fresh-mode-code (wros-read-i32-le b 8) :servo-focus-bit (wros-read-i32-le b 12) :baud-preset-code (wros-read-i32-le b 16) :rgb-led-code (wros-read-i32-le b 20))))
      (when (my-cobot-power-mode-cmd-validate r) r))))
;; Record MyCobotAnglesSpeedCmd: MyCobot send_angles and speed profile command
(defstruct my-cobot-angles-speed-cmd (servo-id 1) (coord-mode 0) (angle-mdeg 30000) (speed-pct 50) (interp-mode 0))
(defun my-cobot-angles-speed-cmd-validate (r)
  (and (my-cobot-angles-speed-cmd-p r) (let ((v (my-cobot-angles-speed-cmd-servo-id r))) (and (integerp v) (<= 1 v 7))) (let ((v (my-cobot-angles-speed-cmd-coord-mode r))) (and (integerp v) (<= 0 v 2))) (let ((v (my-cobot-angles-speed-cmd-angle-mdeg r))) (and (integerp v) (<= -175000 v 175000))) (let ((v (my-cobot-angles-speed-cmd-speed-pct r))) (and (integerp v) (<= 1 v 100))) (let ((v (my-cobot-angles-speed-cmd-interp-mode r))) (and (integerp v) (<= 0 v 1)))))
(defun my-cobot-angles-speed-cmd-encode (r)
  (when (my-cobot-angles-speed-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464994306)
      (wros-write-i32-le out 4 (my-cobot-angles-speed-cmd-servo-id r))
      (wros-write-i32-le out 8 (my-cobot-angles-speed-cmd-coord-mode r))
      (wros-write-i32-le out 12 (my-cobot-angles-speed-cmd-angle-mdeg r))
      (wros-write-i32-le out 16 (my-cobot-angles-speed-cmd-speed-pct r))
      (wros-write-i32-le out 20 (my-cobot-angles-speed-cmd-interp-mode r))
      out)))
(defun my-cobot-angles-speed-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464994306))
    (let ((r (make-my-cobot-angles-speed-cmd :servo-id (wros-read-i32-le b 4) :coord-mode (wros-read-i32-le b 8) :angle-mdeg (wros-read-i32-le b 12) :speed-pct (wros-read-i32-le b 16) :interp-mode (wros-read-i32-le b 20))))
      (when (my-cobot-angles-speed-cmd-validate r) r))))
;; Record MyCobotGripperIoCmd: MyArm vacuum pump and adaptive gripper control command
(defstruct my-cobot-gripper-io-cmd (gripper-state-code 1) (gripper-value-u8 45) (gripper-speed-pct 60) (pump-enable-bit 1) (pin-io-mask 3))
(defun my-cobot-gripper-io-cmd-validate (r)
  (and (my-cobot-gripper-io-cmd-p r) (let ((v (my-cobot-gripper-io-cmd-gripper-state-code r))) (and (integerp v) (<= 0 v 1))) (let ((v (my-cobot-gripper-io-cmd-gripper-value-u8 r))) (and (integerp v) (<= 0 v 100))) (let ((v (my-cobot-gripper-io-cmd-gripper-speed-pct r))) (and (integerp v) (<= 1 v 100))) (let ((v (my-cobot-gripper-io-cmd-pump-enable-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (my-cobot-gripper-io-cmd-pin-io-mask r))) (and (integerp v) (<= 0 v 15)))))
(defun my-cobot-gripper-io-cmd-encode (r)
  (when (my-cobot-gripper-io-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464994307)
      (wros-write-i32-le out 4 (my-cobot-gripper-io-cmd-gripper-state-code r))
      (wros-write-i32-le out 8 (my-cobot-gripper-io-cmd-gripper-value-u8 r))
      (wros-write-i32-le out 12 (my-cobot-gripper-io-cmd-gripper-speed-pct r))
      (wros-write-i32-le out 16 (my-cobot-gripper-io-cmd-pump-enable-bit r))
      (wros-write-i32-le out 20 (my-cobot-gripper-io-cmd-pin-io-mask r))
      out)))
(defun my-cobot-gripper-io-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464994307))
    (let ((r (make-my-cobot-gripper-io-cmd :gripper-state-code (wros-read-i32-le b 4) :gripper-value-u8 (wros-read-i32-le b 8) :gripper-speed-pct (wros-read-i32-le b 12) :pump-enable-bit (wros-read-i32-le b 16) :pin-io-mask (wros-read-i32-le b 20))))
      (when (my-cobot-gripper-io-cmd-validate r) r))))
;; Record MyCobotStatusTelemetry: MyArm pump status, servo angles, and error telemetry
(defstruct my-cobot-status-telemetry (power-status-bit 1) (pump-active-bit 1) (meas-angle-mdeg 29950) (servo-temp-mc 36500) (error-flag-word 0))
(defun my-cobot-status-telemetry-validate (r)
  (and (my-cobot-status-telemetry-p r) (let ((v (my-cobot-status-telemetry-power-status-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (my-cobot-status-telemetry-pump-active-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (my-cobot-status-telemetry-meas-angle-mdeg r))) (and (integerp v) (<= -175000 v 175000))) (let ((v (my-cobot-status-telemetry-servo-temp-mc r))) (and (integerp v) (<= 0 v 85000))) (let ((v (my-cobot-status-telemetry-error-flag-word r))) (and (integerp v) (<= 0 v 255)))))
(defun my-cobot-status-telemetry-encode (r)
  (when (my-cobot-status-telemetry-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464994308)
      (wros-write-i32-le out 4 (my-cobot-status-telemetry-power-status-bit r))
      (wros-write-i32-le out 8 (my-cobot-status-telemetry-pump-active-bit r))
      (wros-write-i32-le out 12 (my-cobot-status-telemetry-meas-angle-mdeg r))
      (wros-write-i32-le out 16 (my-cobot-status-telemetry-servo-temp-mc r))
      (wros-write-i32-le out 20 (my-cobot-status-telemetry-error-flag-word r))
      out)))
(defun my-cobot-status-telemetry-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464994308))
    (let ((r (make-my-cobot-status-telemetry :power-status-bit (wros-read-i32-le b 4) :pump-active-bit (wros-read-i32-le b 8) :meas-angle-mdeg (wros-read-i32-le b 12) :servo-temp-mc (wros-read-i32-le b 16) :error-flag-word (wros-read-i32-le b 20))))
      (when (my-cobot-status-telemetry-validate r) r))))
;; Subsystem MyCobotPowerServoClient: MyCobot::power_on / set_fresh_mode
(defstruct my-cobot-power-servo-client client (next-seq 1))
(defun my-cobot-power-servo-client-power-on-and-enable-fresh-mode (s cmd)
  (let ((wire (my-cobot-power-mode-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (my-cobot-power-servo-client-next-seq s))) (incf (my-cobot-power-servo-client-next-seq s)) (robot-submit-command-seq (my-cobot-power-servo-client-client s) seq wire)))))
;; Subsystem MyCobotJointAnglesClient: MyCobot::send_angles / send_angle
(defstruct my-cobot-joint-angles-client client (next-seq 1))
(defun my-cobot-joint-angles-client-send-joint-angles (s cmd)
  (let ((wire (my-cobot-angles-speed-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (my-cobot-joint-angles-client-next-seq s))) (incf (my-cobot-joint-angles-client-next-seq s)) (robot-submit-command-seq (my-cobot-joint-angles-client-client s) seq wire)))))
;; Subsystem MyCobotGripperPumpClient: MyCobot::set_gripper_value / pump_control
(defstruct my-cobot-gripper-pump-client client (next-seq 1))
(defun my-cobot-gripper-pump-client-control-gripper-and-pump (s cmd)
  (let ((wire (my-cobot-gripper-io-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (my-cobot-gripper-pump-client-next-seq s))) (incf (my-cobot-gripper-pump-client-next-seq s)) (robot-submit-command-seq (my-cobot-gripper-pump-client-client s) seq wire)))))
;; Subsystem MyCobotStatusTelemetryClient: myarm_communication::MyArmPumpStatus
(defstruct my-cobot-status-telemetry-client client (next-seq 1))
(defun my-cobot-status-telemetry-client-decode-pump-and-servo-state (s cmd)
  (let ((wire (my-cobot-status-telemetry-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (my-cobot-status-telemetry-client-next-seq s))) (incf (my-cobot-status-telemetry-client-next-seq s)) (robot-submit-feedback-seq (my-cobot-status-telemetry-client-client s) seq wire)))))
(defparameter *mujoco-submit-bytes* 288)
(defparameter *mujoco-result-bytes* 40)
(defparameter *mujoco-status-out-of-range* 13)
(defparameter *mujoco-nq* 12)
(defparameter *mujoco-nv* 12)
(defparameter *mujoco-nu* 0)
(defparameter *mujoco-direct-steps* 128)
(defparameter *native-method-chunks*
  (list
    ",ChassisControl/close,ChassisControl/get_base_version,ChassisControl/get_power_voltage,ChassisControl/get_ultrasonic_value,ChassisControl/go_back,ChassisControl/go_straight,ChassisControl/open,ChassisControl/set_color,ChassisControl/stop,ChassisControl/turn_left,ChassisControl/turn_right,CommandGenerator/check_python_version,CommandGenerator/crc_check,CommandGenerator/focus_all_servos,CommandGenerator/focus_servo,CommandGenerator/get_angles,CommandGenerator/get_basic_input,CommandGenerator/get_basic_version,CommandGenerator/get_coords,CommandGenerator/get_digital_input,CommandGenerator/get_encoder,CommandGenerator/get_encoders,CommandGenerator/get_error_information,CommandGenerator/get_joint_max_angle,CommandGenerator/get_joint_min_angle,CommandGenerator/get_servo_data,CommandGenerator/get_ssid_pwd,CommandGenerator/get_system_version,CommandGenerator/get_tof_distance,CommandGenerator/is_all_servo_enable,CommandGenerator/is_in_position,CommandGenerator/is_moving,CommandGenerator/is_paused,CommandGenerator/is_power_on,CommandGenerator/is_servo_enable,CommandGenerator/jog_angle,CommandGenerator/jog_coord,CommandGenerator/jog_increment,CommandGenerator/joint_brake,CommandGenerator/pause,CommandGenerator/power_off,CommandGenerator/power_on,CommandGenerator/release_all_servos,CommandGenerator/release_servo,CommandGenerator/resume,CommandGenerator/send_angle,CommandGenerator/send_angles,CommandGenerator/send_coord,CommandGenerator/send_coords,CommandGenerator/set_basic_output,CommandGenerator/set_color,CommandGenerator/set_digital_output,CommandGenerator/set_encoder,CommandGenerator/set_encoders,CommandGenerator/set_encoders_drag,CommandGenerator/set_gripper_calibration,CommandGenerator/set_gripper_state,CommandGenerator/set_gripper_value,CommandGenerator/set_server_port,"
    ",CommandGenerator/set_servo_calibration,CommandGenerator/set_servo_data,CommandGenerator/set_ssid_pwd,CommandGenerator/stop,ConveyorAPI/close,"
  ))
(defparameter *native-group-chunks*
  (list
    ",vendor_native,"
  ))
(defun has-native-method (name)
  (and (stringp name) (> (length name) 0) (not (find #\, name))
       (let ((needle (concatenate 'string "," name ",")))
         (not (null (some (lambda (ch) (search needle ch)) *native-method-chunks*))))))
(defun has-native-group (name)
  (and (stringp name) (> (length name) 0) (not (find #\, name))
       (let ((needle (concatenate 'string "," name ",")))
         (not (null (some (lambda (ch) (search needle ch)) *native-group-chunks*))))))
(defparameter *mujoco-submit-template-288* #(0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 8 1 0 0 0 0 0 0 1 0 0 0 0 0 0 0 1 0 0 0 0 0 0 0 1 0 0 0 0 0 0 0 1 0 0 0 0 0 0 0 1 0 0 0 0 0 0 0 1 0 0 0 0 0 0 0 19 0 0 0 0 0 0 0 115 105 109 117 108 97 116 105 111 110 46 112 111 115 105 116 105 111 110 32 0 0 0 0 0 0 0 36 174 149 136 66 81 32 232 249 128 106 124 177 103 119 153 177 76 231 217 21 232 47 195 59 126 246 177 105 126 188 196 25 0 0 0 0 0 0 0 115 105 109 117 108 97 116 105 111 110 46 114 97 100 105 97 110 46 108 111 103 105 99 97 108 32 0 0 0 0 0 0 0 221 100 142 193 224 11 176 172 99 68 14 33 34 201 227 220 155 233 230 53 255 59 178 247 124 138 69 58 32 4 170 36 16 0 0 0 0 0 0 0 115 105 109 117 108 97 116 105 111 110 46 106 111 105 110 116 4 0 0 0 0 0 0 0 108 101 54 52 8 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0))
(defun wros-write-u64-le (b off v)
  (let ((cur v))
    (dotimes (i 8) (setf (aref b (+ off i)) (logand cur #xff)) (setf cur (ash cur -8)))))
(defun wros-read-u64-le (b off)
  (let ((r 0))
    (dotimes (i 8 r) (setf r (logior r (ash (elt b (+ off i)) (* 8 i)))))))
(defun wros-mrad-f64-le-bytes (angle-mrad)
  (if (= angle-mrad 0) #(0 0 0 0 0 0 0 0)
      (let* ((sign (if (< angle-mrad 0) 1 0))
             (n (abs angle-mrad))
             (d 1000) (e 0))
        (loop while (>= n (* d 2)) do (setf d (* d 2) e (1+ e)))
        (loop while (< n d) do (setf n (* n 2) e (1- e)))
        (setf n (- n d))
        (let ((hi20 0) (mid16 0) (lo16 0))
          (dotimes (_i 20) (setf n (* n 2) hi20 (* hi20 2)) (when (>= n d) (setf hi20 (1+ hi20) n (- n d))))
          (dotimes (_i 16) (setf n (* n 2) mid16 (* mid16 2)) (when (>= n d) (setf mid16 (1+ mid16) n (- n d))))
          (dotimes (_i 16) (setf n (* n 2) lo16 (* lo16 2)) (when (>= n d) (setf lo16 (1+ lo16) n (- n d))))
          (when (or (> (* n 2) d) (and (= (* n 2) d) (oddp lo16)))
            (incf lo16)
            (when (= lo16 65536)
              (setf lo16 0) (incf mid16)
              (when (= mid16 65536) (setf mid16 0) (incf hi20) (when (= hi20 1048576) (setf hi20 0) (incf e)))))
          (let ((b45 (logand hi20 65535))
                (b67 (+ (* (+ (* sign 2048) (+ e 1023)) 16) (ash hi20 -16))))
            (vector (logand lo16 255) (logand (ash lo16 -8) 255)
                    (logand mid16 255) (logand (ash mid16 -8) 255)
                    (logand b45 255) (logand (ash b45 -8) 255)
                    (logand b67 255) (logand (ash b67 -8) 255)))))))
(defun mujoco-admit-target-mrad (angle-mrad) (and (integerp angle-mrad) (>= angle-mrad -1000) (<= angle-mrad 1000)))
(defun mujoco-compute-pd-milli (target-mrad qpos-mrad qvel-mrad-s)
  (when (and (integerp target-mrad) (integerp qpos-mrad) (integerp qvel-mrad-s))
    (let* ((diff (- target-mrad qpos-mrad))
           (num (- (* 2000 diff) (* 100 qvel-mrad-s)))
           (q (truncate num 1000)))
      (max -1000 (min 1000 q)))))
(defun mujoco-encode-driver-submit (seq deadline-ns angle-mrad)
  (when (and (integerp seq) (<= 0 seq #xffffffffffffffff) (integerp deadline-ns) (<= 0 deadline-ns #xffffffffffffffff) (mujoco-admit-target-mrad angle-mrad))
    (let ((out (make-array 288 :initial-element 0))
          (fb (wros-mrad-f64-le-bytes angle-mrad)))
      (dotimes (i 288) (setf (aref out i) (aref *mujoco-submit-template-288* i)))
      (wros-write-u64-le out 0 seq)
      (wros-write-u64-le out 8 deadline-ns)
      (wros-write-u64-le out 32 seq)
      (dotimes (i 8) (setf (aref out (+ 256 i)) (aref fb i)))
      (wros-write-u64-le out 280 deadline-ns)
      out)))
(defun mujoco-decode-driver-result (frame)
  (when (wros-bytes-p frame 24)
    (list :remote-status (wros-read-u64-le frame 0)
          :body-len (wros-read-u64-le frame 8)
          :echoed-seq (wros-read-u64-le frame 16))))
