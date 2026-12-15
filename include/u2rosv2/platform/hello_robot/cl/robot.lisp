;; Complete Common Lisp (SBCL) robot bindings, ObservationRecord, DriverEnvelope, and RobotClient for hello_robot.
(unless (find-package :uwrosv2-obs) (load "uwrosv2/platform/hello_robot/observation.lisp" :verbose nil :print nil))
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
           :*stretch-runstop-off*
           :*stretch-runstop-on*
           :*stretch-mode-position*
           :*stretch-mode-navigation*
           :*stretch-mode-trajectory*
           :*stretch-homed-true*
           :*stretch-gripper-close*
           :*stretch-gripper-open*
           :stretch-runstop-mode-cmd :make-stretch-runstop-mode-cmd :stretch-runstop-mode-cmd-validate :stretch-runstop-mode-cmd-encode :stretch-runstop-mode-cmd-decode
           :stretch-mobile-arm-cmd :make-stretch-mobile-arm-cmd :stretch-mobile-arm-cmd-validate :stretch-mobile-arm-cmd-encode :stretch-mobile-arm-cmd-decode
           :stretch-dex-wrist-gripper-cmd :make-stretch-dex-wrist-gripper-cmd :stretch-dex-wrist-gripper-cmd-validate :stretch-dex-wrist-gripper-cmd-encode :stretch-dex-wrist-gripper-cmd-decode
           :stretch-robot-telemetry :make-stretch-robot-telemetry :stretch-robot-telemetry-validate :stretch-robot-telemetry-encode :stretch-robot-telemetry-decode
           :make-stretch-homing-mode-client :stretch-homing-mode-client-home-and-set-runstop
           :make-stretch-base-lift-arm-client :stretch-base-lift-arm-client-move-base-lift-and-arm
           :make-stretch-wrist-gripper-head-client :stretch-wrist-gripper-head-client-set-dex-wrist-and-gripper
           :make-stretch-telemetry-client :stretch-telemetry-client-unpack-wacc-status
           :*mujoco-submit-bytes* :*mujoco-result-bytes* :*mujoco-status-out-of-range*
           :*mujoco-nq* :*mujoco-nv* :*mujoco-nu* :*mujoco-direct-steps*
           :has-native-method :has-native-group
           :mujoco-admit-target-mrad :mujoco-compute-pd-milli
           :mujoco-encode-driver-submit :mujoco-decode-driver-result
           ))
(in-package :uwrosv2-robot)
(defparameter *extension-module* "uwvm_ros_v2.platform_extension.hello_robot.v1")
(defparameter *default-version* 512)
(defparameter *default-profile-id* 2260725097)
(defparameter *has-profile* t)
(defparameter *has-rt* nil)
(defparameter *profile-count* 175)
(defparameter *wire-type-count* 120)
(defparameter *official-record-count* 120)
(defparameter *official-constant-count* 103)
(defparameter *route-count* 9280)
(defparameter *route-sample-count* 16)
(defparameter *feedback-route-count* 416)
(defparameter *command-route-count* 8864)
(defparameter *rt-op-count* 0)
(defparameter *native-method-count* 168)
(defparameter *operations*
  '(
    "hello_robot.version" "hello_robot.profile" "hello_robot.wire.decode" "hello_robot.wire.encode"
    "hello_robot.feedback.submit" "hello_robot.feedback.take" "hello_robot.command.submit" "hello_robot.command.result"
  ))
(defparameter *profiles*
  '(
    ("PROFILE_AI_CLIENT_0_3_3" . 2405034601) ("PROFILE_BODY4_2026_10_21" . 2835648073) ("PROFILE_BODY4_2026_10_21_2" . 3616106549) ("PROFILE_BODY4_2026_11_2" . 3286626025)
    ("PROFILE_BODY4_2026_5_12" . 3379923799) ("PROFILE_BODY4_2026_5_14" . 3346368561) ("PROFILE_BODY4_2026_5_27" . 3027740895) ("PROFILE_BODY4_2026_6_25" . 2380396578)
    ("PROFILE_BODY4_2026_7_2" . 1167398460) ("PROFILE_BODY4_2026_7_3" . 1184176079) ("PROFILE_BODY4_2026_7_31" . 448054490) ("PROFILE_BODY4_2026_7_31_2" . 3991481450)
    ("PROFILE_BODY4_2026_7_6" . 1100287984) ("PROFILE_BODY4_2026_7_8" . 1335174650) ("PROFILE_BODY4_2026_8_21" . 3828412948) ("PROFILE_BODY4_2026_9_11" . 1713631142)
    ("PROFILE_BODY4_2026_9_4" . 3448911468) ("PROFILE_BODY_0_0_10" . 1124504142) ("PROFILE_BODY_0_0_11" . 1141281761) ("PROFILE_BODY_0_0_12" . 1090948904)
    ("PROFILE_BODY_0_0_13" . 1107726523) ("PROFILE_BODY_0_0_14" . 1191614618) ("PROFILE_BODY_0_0_15" . 1208392237) ("PROFILE_BODY_0_0_16" . 1158059380)
    ("PROFILE_BODY_0_0_17" . 1174836999) ("PROFILE_BODY_0_0_18" . 990283190) ("PROFILE_BODY_0_0_19" . 1007060809) ("PROFILE_BODY_0_0_20" . 3171123397)
    ("PROFILE_BODY_0_0_21" . 3154345778) ("PROFILE_BODY_0_0_22" . 3137568159) ("PROFILE_BODY_0_0_23" . 3120790540) ("PROFILE_BODY_0_0_24" . 3104012921)
    ("PROFILE_BODY_0_0_25" . 3087235302) ("PROFILE_BODY_0_0_26" . 3070457683) ("PROFILE_BODY_0_0_4" . 2657044561) ("PROFILE_BODY_0_0_5" . 2640266942)
    ("PROFILE_BODY_0_0_7" . 2606711704) ("PROFILE_BODY_0_0_8" . 2589934085) ("PROFILE_BODY_0_0_9" . 2573156466) ("PROFILE_BODY_0_1_0" . 2598640918)
    ("PROFILE_BODY_0_1_1" . 2615418537) ("PROFILE_BODY_0_1_10" . 18623195) ("PROFILE_BODY_0_1_11" . 1845576) ("PROFILE_BODY_0_1_11_DEV0" . 1017200027)
    ("PROFILE_BODY_0_1_12" . 52178433) ("PROFILE_BODY_0_1_12_DEV0" . 357549532) ("PROFILE_BODY_0_1_12_DEV1" . 374327151) ("PROFILE_BODY_0_1_12_DEV2" . 391104770)
    ("PROFILE_BODY_0_1_12_DEV3" . 407882389) ("PROFILE_BODY_0_1_12_DEV4" . 290439056) ("PROFILE_BODY_0_1_12_DEV5" . 307216675) ("PROFILE_BODY_0_1_12_DEV6" . 323994294)
    ("PROFILE_BODY_0_1_13" . 35400814) ("PROFILE_BODY_0_1_13_DEV0" . 2147842357) ("PROFILE_BODY_0_1_14" . 85733671) ("PROFILE_BODY_0_1_15" . 68956052)
    ("PROFILE_BODY_0_1_16" . 119288909) ("PROFILE_BODY_0_1_17" . 102511290) ("PROFILE_BODY_0_1_18" . 4179369539) ("PROFILE_BODY_0_1_19" . 4162591920)
    ("PROFILE_BODY_0_1_2" . 2565085680) ("PROFILE_BODY_0_1_20" . 1863616832) ("PROFILE_BODY_0_1_21" . 1880394451) ("PROFILE_BODY_0_1_22" . 1897172070)
    ("PROFILE_BODY_0_1_3" . 2581863299) ("PROFILE_BODY_0_1_4" . 2665751394) ("PROFILE_BODY_0_1_4_DEV0" . 2864685761) ("PROFILE_BODY_0_1_5_DEV0" . 1204040616)
    ("PROFILE_BODY_0_1_5_DEV1" . 1220818235) ("PROFILE_BODY_0_1_6" . 2632196156) ("PROFILE_BODY_0_1_7" . 2648973775) ("PROFILE_BODY_0_1_8" . 2732861870)
    ("PROFILE_BODY_0_1_9" . 2749639489) ("PROFILE_BODY_0_2_0" . 4156572231) ("PROFILE_BODY_0_2_1" . 4139794612) ("PROFILE_BODY_0_2_2" . 4190127469)
    ("PROFILE_BODY_0_3_0" . 4046623584) ("PROFILE_BODY_0_3_1" . 4063401203) ("PROFILE_BODY_0_3_2" . 4080178822) ("PROFILE_BODY_0_3_3" . 4096956441)
    ("PROFILE_BODY_0_3_4" . 4113734060) ("PROFILE_BODY_0_3_5_DEV0" . 2129521270) ("PROFILE_BODY_0_3_5_DEV1" . 2146298889) ("PROFILE_BODY_0_3_5_DEV2" . 2095966032)
    ("PROFILE_BODY_0_4_0_DEV0" . 3325210828) ("PROFILE_BODY_0_4_1_DEV0" . 3591179813) ("PROFILE_BODY_0_4_10" . 451711434) ("PROFILE_BODY_0_4_11" . 468489053)
    ("PROFILE_BODY_0_4_12" . 418156196) ("PROFILE_BODY_0_4_13" . 434933815) ("PROFILE_BODY_0_4_14" . 384600958) ("PROFILE_BODY_0_4_15" . 401378577)
    ("PROFILE_BODY_0_4_16" . 351045720) ("PROFILE_BODY_0_4_17" . 367823339) ("PROFILE_BODY_0_4_18" . 317490482) ("PROFILE_BODY_0_4_19" . 334268101)
    ("PROFILE_BODY_0_4_2_DEV0" . 3842198554) ("PROFILE_BODY_0_4_20" . 350898625) ("PROFILE_BODY_0_4_21" . 334121006) ("PROFILE_BODY_0_4_22" . 317343387)
    ("PROFILE_BODY_0_4_23" . 300565768) ("PROFILE_BODY_0_4_24" . 418009101) ("PROFILE_BODY_0_4_25" . 401231482) ("PROFILE_BODY_0_4_26" . 384453863)
    ("PROFILE_BODY_0_4_27" . 367676244) ("PROFILE_BODY_0_4_28" . 216677673) ("PROFILE_BODY_0_4_29" . 199900054) ("PROFILE_BODY_0_4_3_DEV0" . 4230998091)
    ("PROFILE_BODY_0_4_30" . 250085816) ("PROFILE_BODY_0_4_31" . 266863435) ("PROFILE_BODY_0_4_32" . 283641054) ("PROFILE_BODY_0_4_33" . 300418673)
    ("PROFILE_BODY_0_4_4_DEV0" . 3353352464) ("PROFILE_BODY_0_4_5_DEV0" . 3112599145) ("PROFILE_BODY_0_4_6_DEV0" . 2921933998) ("PROFILE_BODY_0_4_7_DEV0" . 3576216207)
    ("PROFILE_BODY_0_4_8" . 3322798713) ("PROFILE_BODY_0_4_9" . 3306021094) ("PROFILE_BODY_0_5_0_DEV0" . 1120732105) ("PROFILE_BODY_0_5_1" . 1748077501)
    ("PROFILE_BODY_0_5_1_DEV0" . 2766586864) ("PROFILE_BODY_0_5_2" . 1697744644) ("PROFILE_BODY_0_5_3" . 1714522263) ("PROFILE_BODY_0_5_4" . 1664189406)
    ("PROFILE_BODY_0_5_5" . 1680967025) ("PROFILE_BODY_0_5_6" . 1630634168) ("PROFILE_BODY_0_5_7" . 1647411787) ("PROFILE_BODY_0_6_0" . 589246683)
    ("PROFILE_BODY_0_6_1" . 572469064) ("PROFILE_BODY_0_6_2" . 622801921) ("PROFILE_BODY_0_6_3" . 606024302) ("PROFILE_BODY_0_6_4" . 656357159)
    ("PROFILE_BODY_0_6_5" . 639579540) ("PROFILE_BODY_0_6_6" . 689912397) ("PROFILE_BODY_0_6_7" . 673134778) ("PROFILE_BODY_0_6_8" . 455025731)
    ("PROFILE_BODY_0_7_0" . 3158494196) ("PROFILE_BODY_0_7_1" . 3175271815) ("PROFILE_BODY_0_7_10" . 2804537109) ("PROFILE_BODY_0_7_11" . 2787759490)
    ("PROFILE_BODY_0_7_12" . 2770981871) ("PROFILE_BODY_0_7_13" . 2754204252) ("PROFILE_BODY_0_7_14" . 2737426633) ("PROFILE_BODY_0_7_15" . 2720649014)
    ("PROFILE_BODY_0_7_16" . 2703871395) ("PROFILE_BODY_0_7_17" . 2687093776) ("PROFILE_BODY_0_7_18" . 2938758061) ("PROFILE_BODY_0_7_19" . 2921980442)
    ("PROFILE_BODY_0_7_2" . 3192049434) ("PROFILE_BODY_0_7_20" . 2905349918) ("PROFILE_BODY_0_7_21" . 2922127537) ("PROFILE_BODY_0_7_22" . 2871794680)
    ("PROFILE_BODY_0_7_23" . 2888572299) ("PROFILE_BODY_0_7_24" . 2972460394) ("PROFILE_BODY_0_7_25" . 2989238013) ("PROFILE_BODY_0_7_26" . 2938905156)
    ("PROFILE_BODY_0_7_27" . 2955682775) ("PROFILE_BODY_0_7_28" . 2771128966) ("PROFILE_BODY_0_7_29" . 2787906585) ("PROFILE_BODY_0_7_3" . 3208827053)
    ("PROFILE_BODY_0_7_30" . 3006162727) ("PROFILE_BODY_0_7_31" . 2989385108) ("PROFILE_BODY_0_7_4" . 3091383720) ("PROFILE_BODY_0_7_6" . 3124938958)
    ("PROFILE_BODY_0_7_8" . 3024273244) ("PROFILE_BODY_0_7_9" . 3041050863) ("PROFILE_GALACTIC_0_2_0" . 505087531) ("PROFILE_HUMBLE_0_2_0" . 1301925768)
    ("PROFILE_JAZZY_0_2_0" . 1300537497) ("PROFILE_MELODIC_0_2_0" . 3307980152) ("PROFILE_MUJOCO4_2026_5_7" . 2662064110) ("PROFILE_MUJOCO_0_5_0" . 974232077)
    ("PROFILE_NOETIC_0_2_0" . 1046466333) ("PROFILE_ROS1_MASTER_0_2_0" . 555792169) ("PROFILE_STRETCH4_JAZZY_0_2_0" . 2260725097)
  ))
(defparameter *wire-types*
  '(
    ("WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGONSTAMPED" . 27731427) ("WIRE_TYPE_SENSOR_MSGS_MSG_BATTERYSTATE" . 92045115) ("WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS" . 120001644) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT" . 190631043)
    ("WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_SENDGOAL_RESPONSE" . 209019002) ("WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_SENDGOAL_REQUEST" . 216336934) ("WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE" . 232456162) ("WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_GETRESULT_RESPONSE" . 261969784)
    ("WIRE_TYPE_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICARRAY" . 265191608) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3" . 330273489) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCESTAMPED" . 379056723) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED" . 400168000)
    ("WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_GETRESULT_REQUEST" . 410791881) ("WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_RESULT" . 452671656) ("WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_SENDGOAL_RESPONSE" . 497220313) ("WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_RESULT" . 513572668)
    ("WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_FEEDBACK" . 578427945) ("WIRE_TYPE_HELLO_ROBOT_SERIAL_MSG_USBFRAME" . 602331535) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE" . 674125851) ("WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE" . 856739846)
    ("WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_GETRESULT_REQUEST" . 876846328) ("WIRE_TYPE_VISUALIZATION_MSGS_MSG_MARKER" . 1039484123) ("WIRE_TYPE_STD_MSGS_MSG_HEADER" . 1051438685) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST" . 1082430533)
    ("WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE" . 1127843338) ("WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_GOAL" . 1176471202) ("WIRE_TYPE_STD_MSGS_MSG_STRING" . 1195749121) ("WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_GETRESULT_RESPONSE" . 1208276023)
    ("WIRE_TYPE_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS" . 1229241973) ("WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_SENDGOAL_REQUEST" . 1229721565) ("WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO" . 1264000006) ("WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY" . 1303890382)
    ("WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK" . 1364176134) ("WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE" . 1385888647) ("WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_FEEDBACKMESSAGE" . 1398552394) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE" . 1403995258)
    ("WIRE_TYPE_RCL_INTERFACES_MSG_SETPARAMETERSRESULT" . 1460987083) ("WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY" . 1468727807) ("WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_FEEDBACK" . 1500781242) ("WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2" . 1505041768)
    ("WIRE_TYPE_VISUALIZATION_MSGS_MSG_MARKERARRAY" . 1509570000) ("WIRE_TYPE_DIAGNOSTIC_MSGS_MSG_KEYVALUE" . 1526209352) ("WIRE_TYPE_VISION_MSGS_MSG_OBJECTHYPOTHESISWITHPOSE" . 1529606835) ("WIRE_TYPE_NAV2_MSGS_SRV_RELOADDOCKDATABASE_REQUEST" . 1542098331)
    ("WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_GETRESULT_REQUEST" . 1546736695) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCESTAMPED" . 1549077947) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT" . 1571244019) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32" . 1666071670)
    ("WIRE_TYPE_SENSOR_MSGS_MSG_IMU" . 1719955074) ("WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETERVALUE" . 1731710282) ("WIRE_TYPE_CONTROL_MSGS_MSG_JOINTJOG" . 1735752628) ("WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_GOAL" . 1756420151)
    ("WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE" . 1872740098) ("WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_GETRESULT_REQUEST" . 1884041620) ("WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY" . 1939916691) ("WIRE_TYPE_VISUALIZATION_MSGS_MSG_UVCOORDINATE" . 1958916600)
    ("WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_REQUEST" . 1969367320) ("WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACKMESSAGE" . 1998823941) ("WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION" . 2007778622) ("WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_SENDGOAL_REQUEST" . 2017688258)
    ("WIRE_TYPE_ROSGRAPH_MSGS_MSG_CLOCK" . 2032789587) ("WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT" . 2062206021) ("WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION" . 2076999440) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST" . 2078656193)
    ("WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_GOAL" . 2126304205) ("WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_GETRESULT_RESPONSE" . 2162908813) ("WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY" . 2170580265) ("WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_RESPONSE" . 2224074000)
    ("WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_FEEDBACKMESSAGE" . 2242827201) ("WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST" . 2356305858) ("WIRE_TYPE_VISUALIZATION_MSGS_MSG_MESHFILE" . 2382950438) ("WIRE_TYPE_STD_SRVS_SRV_SETBOOL_REQUEST" . 2385052046)
    ("WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE" . 2430634955) ("WIRE_TYPE_NAV_MSGS_MSG_PATH" . 2465935183) ("WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_REQUEST" . 2503681276) ("WIRE_TYPE_NAV2_MSGS_SRV_RELOADDOCKDATABASE_RESPONSE" . 2519221657)
    ("WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_SENDGOAL_RESPONSE" . 2644063790) ("WIRE_TYPE_VISION_MSGS_MSG_DETECTION3DARRAY" . 2649450038) ("WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_FEEDBACK" . 2704869635) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL" . 2709551861)
    ("WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST" . 2728878210) ("WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME" . 2749373673) ("WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE" . 2818941008) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED" . 2848275800)
    ("WIRE_TYPE_SENSOR_MSGS_MSG_COMPRESSEDIMAGE" . 2849356969) ("WIRE_TYPE_SENSOR_MSGS_MSG_MAGNETICFIELD" . 2879021989) ("WIRE_TYPE_STD_MSGS_MSG_BOOL" . 2889004680) ("WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_SENDGOAL_RESPONSE" . 2973667971)
    ("WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST" . 2975255862) ("WIRE_TYPE_STD_MSGS_MSG_COLORRGBA" . 3005912773) ("WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETER" . 3050940005) ("WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT" . 3073711352)
    ("WIRE_TYPE_STD_SRVS_SRV_SETBOOL_RESPONSE" . 3082561106) ("WIRE_TYPE_SENSOR_MSGS_MSG_JOY" . 3130898549) ("WIRE_TYPE_SENSOR_MSGS_MSG_LASERSCAN" . 3257335253) ("WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_SENDGOAL_REQUEST" . 3284668379)
    ("WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_FEEDBACKMESSAGE" . 3386635648) ("WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT" . 3461040661) ("WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_GOAL" . 3482099582) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE" . 3490289368)
    ("WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE" . 3505427558) ("WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD" . 3512663715) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON" . 3525738587) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION" . 3542516987)
    ("WIRE_TYPE_VISION_MSGS_MSG_DETECTION3D" . 3577842101) ("WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO" . 3610239674) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE" . 3617021779) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM" . 3634546013)
    ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE" . 3637406015) ("WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY" . 3690838273) ("WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_RESPONSE" . 3724410228) ("WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT" . 3732943991)
    ("WIRE_TYPE_VISION_MSGS_MSG_OBJECTHYPOTHESIS" . 3740891698) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED" . 3741478445) ("WIRE_TYPE_VISION_MSGS_MSG_BOUNDINGBOX3D" . 3945943615) ("WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID" . 4013926049)
    ("WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT" . 4056475851) ("WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_GETRESULT_RESPONSE" . 4084602068) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK" . 4103457345) ("WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST" . 4123542794)
  ))
(defparameter *official-constants*
  '(
    ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED" . 6) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED" . 1) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED" . 5) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING" . 3)
    ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING" . 2) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED" . 4) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN" . 0) ("CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED" . 3)
    ("CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE" . 0) ("CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED" . 1) ("CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID" . 2) ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED" . -5)
    ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL" . -1) ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS" . -2) ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP" . -3) ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED" . -4)
    ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL" . 0) ("CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION" . 5) ("CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION" . 4) ("CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS" . 1)
    ("CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS" . 2) ("CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS" . 3) ("CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_ERROR" . 2) ("CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_OK" . 0)
    ("CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_STALE" . 3) ("CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_WARN" . 1) ("CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_GOAL_OCCUPIED" . 206) ("CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_GOAL_OUTSIDE_MAP" . 204)
    ("CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_INVALID_PLANNER" . 201) ("CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_NONE" . 0) ("CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_NO_VALID_PATH" . 208) ("CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_START_OCCUPIED" . 205)
    ("CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_START_OUTSIDE_MAP" . 203) ("CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_TF_ERROR" . 202) ("CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_TIMEOUT" . 207) ("CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_UNKNOWN" . 200)
    ("CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_CONTROLLING" . 3) ("CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_INITIAL_PERCEPTION" . 2) ("CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_NAV_TO_STAGING_POSE" . 1) ("CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_NONE" . 0)
    ("CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_RETRY" . 5) ("CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_WAIT_FOR_CHARGE" . 4) ("CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_DOCK_NOT_IN_DB" . 901) ("CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_DOCK_NOT_VALID" . 902)
    ("CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_CHARGE" . 906) ("CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_CONTROL" . 905) ("CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_DETECT_DOCK" . 904) ("CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_STAGE" . 903)
    ("CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_NONE" . 0) ("CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_UNKNOWN" . 999) ("CONST_NAV2_MSGS_ACTION_NAVIGATETOPOSE_RESULT_NONE" . 0) ("CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_DOCK_NOT_VALID" . 902)
    ("CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_FAILED_TO_CONTROL" . 905) ("CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_NONE" . 0) ("CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_UNKNOWN" . 999) ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_COLD" . 6)
    ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_DEAD" . 3) ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_GOOD" . 1) ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERHEAT" . 2) ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERVOLTAGE" . 4)
    ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_SAFETY_TIMER_EXPIRE" . 8) ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNKNOWN" . 0) ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNSPEC_FAILURE" . 5) ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_WATCHDOG_TIMER_EXPIRE" . 7)
    ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_CHARGING" . 1) ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_DISCHARGING" . 2) ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_FULL" . 4) ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_NOT_CHARGING" . 3)
    ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_UNKNOWN" . 0) ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIFE" . 4) ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIMN" . 6) ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LION" . 2)
    ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIPO" . 3) ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NICD" . 5) ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NIMH" . 1) ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_TERNARY" . 7)
    ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_UNKNOWN" . 0) ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_VRLA" . 8) ("CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32" . 7) ("CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64" . 8)
    ("CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16" . 3) ("CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32" . 5) ("CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8" . 1) ("CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16" . 4)
    ("CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32" . 6) ("CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8" . 2) ("CONST_VISUALIZATION_MSGS_MSG_MARKER_ADD" . 0) ("CONST_VISUALIZATION_MSGS_MSG_MARKER_ARROW" . 0)
    ("CONST_VISUALIZATION_MSGS_MSG_MARKER_ARROW_STRIP" . 12) ("CONST_VISUALIZATION_MSGS_MSG_MARKER_CUBE" . 1) ("CONST_VISUALIZATION_MSGS_MSG_MARKER_CUBE_LIST" . 6) ("CONST_VISUALIZATION_MSGS_MSG_MARKER_CYLINDER" . 3)
    ("CONST_VISUALIZATION_MSGS_MSG_MARKER_DELETE" . 2) ("CONST_VISUALIZATION_MSGS_MSG_MARKER_DELETEALL" . 3) ("CONST_VISUALIZATION_MSGS_MSG_MARKER_LINE_LIST" . 5) ("CONST_VISUALIZATION_MSGS_MSG_MARKER_LINE_STRIP" . 4)
    ("CONST_VISUALIZATION_MSGS_MSG_MARKER_MESH_RESOURCE" . 10) ("CONST_VISUALIZATION_MSGS_MSG_MARKER_MODIFY" . 0) ("CONST_VISUALIZATION_MSGS_MSG_MARKER_POINTS" . 8) ("CONST_VISUALIZATION_MSGS_MSG_MARKER_SPHERE" . 2)
    ("CONST_VISUALIZATION_MSGS_MSG_MARKER_SPHERE_LIST" . 7) ("CONST_VISUALIZATION_MSGS_MSG_MARKER_TEXT_VIEW_FACING" . 9) ("CONST_VISUALIZATION_MSGS_MSG_MARKER_TRIANGLE_LIST" . 11)
  ))
(defparameter *official-records*
  '(
    "action_msgs/msg/GoalInfo" "action_msgs/msg/GoalStatus" "action_msgs/msg/GoalStatusArray" "action_msgs/srv/CancelGoal_Request"
    "action_msgs/srv/CancelGoal_Response" "builtin_interfaces/msg/Duration" "builtin_interfaces/msg/Time" "control_msgs/action/FollowJointTrajectory_Feedback"
    "control_msgs/action/FollowJointTrajectory_FeedbackMessage" "control_msgs/action/FollowJointTrajectory_GetResult_Request" "control_msgs/action/FollowJointTrajectory_GetResult_Response" "control_msgs/action/FollowJointTrajectory_Goal"
    "control_msgs/action/FollowJointTrajectory_Result" "control_msgs/action/FollowJointTrajectory_SendGoal_Request" "control_msgs/action/FollowJointTrajectory_SendGoal_Response" "control_msgs/msg/JointComponentTolerance"
    "control_msgs/msg/JointJog" "control_msgs/msg/JointTolerance" "diagnostic_msgs/msg/DiagnosticArray" "diagnostic_msgs/msg/DiagnosticStatus"
    "diagnostic_msgs/msg/KeyValue" "geometry_msgs/msg/Point" "geometry_msgs/msg/Point32" "geometry_msgs/msg/Polygon"
    "geometry_msgs/msg/PolygonStamped" "geometry_msgs/msg/Pose" "geometry_msgs/msg/PoseStamped" "geometry_msgs/msg/PoseWithCovariance"
    "geometry_msgs/msg/PoseWithCovarianceStamped" "geometry_msgs/msg/Quaternion" "geometry_msgs/msg/Transform" "geometry_msgs/msg/TransformStamped"
    "geometry_msgs/msg/Twist" "geometry_msgs/msg/TwistStamped" "geometry_msgs/msg/TwistWithCovariance" "geometry_msgs/msg/TwistWithCovarianceStamped"
    "geometry_msgs/msg/Vector3" "hello_robot_serial/msg/UsbFrame" "nav2_msgs/action/ComputePathToPose_Feedback" "nav2_msgs/action/ComputePathToPose_FeedbackMessage"
    "nav2_msgs/action/ComputePathToPose_GetResult_Request" "nav2_msgs/action/ComputePathToPose_GetResult_Response" "nav2_msgs/action/ComputePathToPose_Goal" "nav2_msgs/action/ComputePathToPose_Result"
    "nav2_msgs/action/ComputePathToPose_SendGoal_Request" "nav2_msgs/action/ComputePathToPose_SendGoal_Response" "nav2_msgs/action/DockRobot_Feedback" "nav2_msgs/action/DockRobot_FeedbackMessage"
    "nav2_msgs/action/DockRobot_GetResult_Request" "nav2_msgs/action/DockRobot_GetResult_Response" "nav2_msgs/action/DockRobot_Goal" "nav2_msgs/action/DockRobot_Result"
    "nav2_msgs/action/DockRobot_SendGoal_Request" "nav2_msgs/action/DockRobot_SendGoal_Response" "nav2_msgs/action/NavigateToPose_Feedback" "nav2_msgs/action/NavigateToPose_FeedbackMessage"
    "nav2_msgs/action/NavigateToPose_GetResult_Request" "nav2_msgs/action/NavigateToPose_GetResult_Response" "nav2_msgs/action/NavigateToPose_Goal" "nav2_msgs/action/NavigateToPose_Result"
    "nav2_msgs/action/NavigateToPose_SendGoal_Request" "nav2_msgs/action/NavigateToPose_SendGoal_Response" "nav2_msgs/action/UndockRobot_Feedback" "nav2_msgs/action/UndockRobot_FeedbackMessage"
    "nav2_msgs/action/UndockRobot_GetResult_Request" "nav2_msgs/action/UndockRobot_GetResult_Response" "nav2_msgs/action/UndockRobot_Goal" "nav2_msgs/action/UndockRobot_Result"
    "nav2_msgs/action/UndockRobot_SendGoal_Request" "nav2_msgs/action/UndockRobot_SendGoal_Response" "nav2_msgs/srv/ReloadDockDatabase_Request" "nav2_msgs/srv/ReloadDockDatabase_Response"
    "nav_msgs/msg/Odometry" "nav_msgs/msg/Path" "rcl_interfaces/msg/Parameter" "rcl_interfaces/msg/ParameterValue"
    "rcl_interfaces/msg/SetParametersResult" "rcl_interfaces/srv/GetParameters_Request" "rcl_interfaces/srv/GetParameters_Response" "rcl_interfaces/srv/SetParameters_Request"
    "rcl_interfaces/srv/SetParameters_Response" "rosgraph_msgs/msg/Clock" "sensor_msgs/msg/BatteryState" "sensor_msgs/msg/CameraInfo"
    "sensor_msgs/msg/CompressedImage" "sensor_msgs/msg/Image" "sensor_msgs/msg/Imu" "sensor_msgs/msg/JointState"
    "sensor_msgs/msg/Joy" "sensor_msgs/msg/LaserScan" "sensor_msgs/msg/MagneticField" "sensor_msgs/msg/PointCloud2"
    "sensor_msgs/msg/PointField" "sensor_msgs/msg/RegionOfInterest" "std_msgs/msg/Bool" "std_msgs/msg/ColorRGBA"
    "std_msgs/msg/Float64MultiArray" "std_msgs/msg/Header" "std_msgs/msg/MultiArrayDimension" "std_msgs/msg/MultiArrayLayout"
    "std_msgs/msg/String" "std_srvs/srv/SetBool_Request" "std_srvs/srv/SetBool_Response" "std_srvs/srv/Trigger_Request"
    "std_srvs/srv/Trigger_Response" "tf2_msgs/msg/TFMessage" "trajectory_msgs/msg/JointTrajectory" "trajectory_msgs/msg/JointTrajectoryPoint"
    "trajectory_msgs/msg/MultiDOFJointTrajectory" "trajectory_msgs/msg/MultiDOFJointTrajectoryPoint" "unique_identifier_msgs/msg/UUID" "vision_msgs/msg/BoundingBox3D"
    "vision_msgs/msg/Detection3D" "vision_msgs/msg/Detection3DArray" "vision_msgs/msg/ObjectHypothesis" "vision_msgs/msg/ObjectHypothesisWithPose"
    "visualization_msgs/msg/Marker" "visualization_msgs/msg/MarkerArray" "visualization_msgs/msg/MeshFile" "visualization_msgs/msg/UVCoordinate"
  ))
(defparameter *routes*
  '(
    "/aruco/axes" "/aruco/marker_array" "/aruco/point_cloud2" "/aruco/wrist_inside"
    "/aruco/wrist_top" "/backup/_action/feedback" "/body/agent/query" "/body/core/query"
    "/body/motion/query" "/body/simulation/query" "/body/behavior/query" "/body/agent/execute"
    "/body/core/execute" "/body/motion/execute" "/body/simulation/execute" "/body/behavior/execute"
  ))
(defparameter *rt-operations*
  '(
  ))
(defparameter *feedback-routes* '(
    "/aruco/axes" "/aruco/marker_array" "/aruco/point_cloud2" "/aruco/wrist_inside"
    "/aruco/wrist_top" "/backup/_action/feedback"
  ))
(defparameter *command-routes* '(
    "/body/agent/query" "/body/core/query" "/body/motion/query" "/body/simulation/query"
    "/body/behavior/query" "/body/agent/execute" "/body/core/execute" "/body/motion/execute"
    "/body/simulation/execute" "/body/behavior/execute"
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
(defparameter *sample-frame* #(0 0 0 63 0 0 0 0 0 0 24 65 136 255 0 0 0 0 1 2 0 0 0 0 0 0 120 86 52 18 0 0 0 0))
(defparameter *record-fields*
  (list
   (list :ax 0 0 0 4 nil #(0 0 0 63))
   (list :az 2 0 8 4 nil #(0 0 24 65))
   (list :a0 3 0 12 2 nil #(136 255))
   (list :single-tap-count 8 0 18 4 nil #(1 2 0 0))
   (list :timestamp 10 0 26 4 nil #(120 86 52 18))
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
      (funcall (robot-client-transport client) "hello_robot.version")
      *default-version*))

(defun robot-profile (client)
  (if (not *has-profile*) 0
      (if (robot-client-transport client)
          (funcall (robot-client-transport client) "hello_robot.profile")
          *default-profile-id*)))

(defun robot-encode-wire (client type-id payload &optional big-endian)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "hello_robot.wire.encode" type-id big-endian (robot-client-memory-index client) payload)
      (values 0 (copy-seq payload))))

(defun robot-decode-wire (client type-id wire &optional rmw-buffer)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "hello_robot.wire.decode" type-id rmw-buffer (robot-client-memory-index client) wire)
      (values 0 (copy-seq wire))))

(defun robot-feedback-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "hello_robot.feedback.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-feedback-take (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "hello_robot.feedback.take" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 #())))

(defun robot-command-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "hello_robot.command.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-command-result (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "hello_robot.command.result" (robot-client-capability client) (robot-client-memory-index client) req)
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

(defparameter *domain-dof* 5)
(defparameter *domain-control-hz* 100)
(defparameter *stretch-runstop-off* 0)
(defparameter *stretch-runstop-on* 1)
(defparameter *stretch-mode-position* 1)
(defparameter *stretch-mode-navigation* 2)
(defparameter *stretch-mode-trajectory* 3)
(defparameter *stretch-homed-true* 1)
(defparameter *stretch-gripper-close* 0)
(defparameter *stretch-gripper-open* 1)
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
;; Record StretchRunstopModeCmd: Stretch homing, runstop safety, and controller mode switch
(defstruct stretch-runstop-mode-cmd (ctrl-mode-code 1) (runstop-engage-bit 0) (home-lift-arm-bit 1) (wacc-safety-flag 1) (watchdog-ms 200))
(defun stretch-runstop-mode-cmd-validate (r)
  (and (stretch-runstop-mode-cmd-p r) (let ((v (stretch-runstop-mode-cmd-ctrl-mode-code r))) (and (integerp v) (<= 0 v 4))) (let ((v (stretch-runstop-mode-cmd-runstop-engage-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (stretch-runstop-mode-cmd-home-lift-arm-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (stretch-runstop-mode-cmd-wacc-safety-flag r))) (and (integerp v) (<= 0 v 1))) (let ((v (stretch-runstop-mode-cmd-watchdog-ms r))) (and (integerp v) (<= 20 v 5000)))))
(defun stretch-runstop-mode-cmd-encode (r)
  (when (stretch-runstop-mode-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464995585)
      (wros-write-i32-le out 4 (stretch-runstop-mode-cmd-ctrl-mode-code r))
      (wros-write-i32-le out 8 (stretch-runstop-mode-cmd-runstop-engage-bit r))
      (wros-write-i32-le out 12 (stretch-runstop-mode-cmd-home-lift-arm-bit r))
      (wros-write-i32-le out 16 (stretch-runstop-mode-cmd-wacc-safety-flag r))
      (wros-write-i32-le out 20 (stretch-runstop-mode-cmd-watchdog-ms r))
      out)))
(defun stretch-runstop-mode-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464995585))
    (let ((r (make-stretch-runstop-mode-cmd :ctrl-mode-code (wros-read-i32-le b 4) :runstop-engage-bit (wros-read-i32-le b 8) :home-lift-arm-bit (wros-read-i32-le b 12) :wacc-safety-flag (wros-read-i32-le b 16) :watchdog-ms (wros-read-i32-le b 20))))
      (when (stretch-runstop-mode-cmd-validate r) r))))
;; Record StretchMobileArmCmd: Stretch base velocity plus telescoping lift and arm extension
(defstruct stretch-mobile-arm-cmd (axis-group-code 1) (base-vx-mm-s 220) (lift-pos-mm 620) (arm-ext-mm 280) (base-wz-mrad-s 0))
(defun stretch-mobile-arm-cmd-validate (r)
  (and (stretch-mobile-arm-cmd-p r) (let ((v (stretch-mobile-arm-cmd-axis-group-code r))) (and (integerp v) (<= 0 v 3))) (let ((v (stretch-mobile-arm-cmd-base-vx-mm-s r))) (and (integerp v) (<= -600 v 600))) (let ((v (stretch-mobile-arm-cmd-lift-pos-mm r))) (and (integerp v) (<= 0 v 1100))) (let ((v (stretch-mobile-arm-cmd-arm-ext-mm r))) (and (integerp v) (<= 0 v 520))) (let ((v (stretch-mobile-arm-cmd-base-wz-mrad-s r))) (and (integerp v) (<= -1500 v 1500)))))
(defun stretch-mobile-arm-cmd-encode (r)
  (when (stretch-mobile-arm-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464995586)
      (wros-write-i32-le out 4 (stretch-mobile-arm-cmd-axis-group-code r))
      (wros-write-i32-le out 8 (stretch-mobile-arm-cmd-base-vx-mm-s r))
      (wros-write-i32-le out 12 (stretch-mobile-arm-cmd-lift-pos-mm r))
      (wros-write-i32-le out 16 (stretch-mobile-arm-cmd-arm-ext-mm r))
      (wros-write-i32-le out 20 (stretch-mobile-arm-cmd-base-wz-mrad-s r))
      out)))
(defun stretch-mobile-arm-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464995586))
    (let ((r (make-stretch-mobile-arm-cmd :axis-group-code (wros-read-i32-le b 4) :base-vx-mm-s (wros-read-i32-le b 8) :lift-pos-mm (wros-read-i32-le b 12) :arm-ext-mm (wros-read-i32-le b 16) :base-wz-mrad-s (wros-read-i32-le b 20))))
      (when (stretch-mobile-arm-cmd-validate r) r))))
;; Record StretchDexWristGripperCmd: Stretch DexWrist roll/pitch/yaw, gripper, and Realsense head
(defstruct stretch-dex-wrist-gripper-cmd (wrist-yaw-mrad 120) (wrist-pitch-mrad -250) (gripper-pct 50) (head-pan-mrad 0) (head-tilt-mrad -400))
(defun stretch-dex-wrist-gripper-cmd-validate (r)
  (and (stretch-dex-wrist-gripper-cmd-p r) (let ((v (stretch-dex-wrist-gripper-cmd-wrist-yaw-mrad r))) (and (integerp v) (<= -1750 v 3900))) (let ((v (stretch-dex-wrist-gripper-cmd-wrist-pitch-mrad r))) (and (integerp v) (<= -1570 v 560))) (let ((v (stretch-dex-wrist-gripper-cmd-gripper-pct r))) (and (integerp v) (<= -100 v 100))) (let ((v (stretch-dex-wrist-gripper-cmd-head-pan-mrad r))) (and (integerp v) (<= -3800 v 1600))) (let ((v (stretch-dex-wrist-gripper-cmd-head-tilt-mrad r))) (and (integerp v) (<= -1600 v 450)))))
(defun stretch-dex-wrist-gripper-cmd-encode (r)
  (when (stretch-dex-wrist-gripper-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464995587)
      (wros-write-i32-le out 4 (stretch-dex-wrist-gripper-cmd-wrist-yaw-mrad r))
      (wros-write-i32-le out 8 (stretch-dex-wrist-gripper-cmd-wrist-pitch-mrad r))
      (wros-write-i32-le out 12 (stretch-dex-wrist-gripper-cmd-gripper-pct r))
      (wros-write-i32-le out 16 (stretch-dex-wrist-gripper-cmd-head-pan-mrad r))
      (wros-write-i32-le out 20 (stretch-dex-wrist-gripper-cmd-head-tilt-mrad r))
      out)))
(defun stretch-dex-wrist-gripper-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464995587))
    (let ((r (make-stretch-dex-wrist-gripper-cmd :wrist-yaw-mrad (wros-read-i32-le b 4) :wrist-pitch-mrad (wros-read-i32-le b 8) :gripper-pct (wros-read-i32-le b 12) :head-pan-mrad (wros-read-i32-le b 16) :head-tilt-mrad (wros-read-i32-le b 20))))
      (when (stretch-dex-wrist-gripper-cmd-validate r) r))))
;; Record StretchRobotTelemetry: Stretch Wacc P0 status, battery voltage, and lift/arm feedback
(defstruct stretch-robot-telemetry (runstop-active-bit 0) (homed-ready-bit 1) (pack-voltage-mv 12800) (lift-meas-mm 618) (arm-meas-mm 279))
(defun stretch-robot-telemetry-validate (r)
  (and (stretch-robot-telemetry-p r) (let ((v (stretch-robot-telemetry-runstop-active-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (stretch-robot-telemetry-homed-ready-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (stretch-robot-telemetry-pack-voltage-mv r))) (and (integerp v) (<= 10500 v 14600))) (let ((v (stretch-robot-telemetry-lift-meas-mm r))) (and (integerp v) (<= 0 v 1100))) (let ((v (stretch-robot-telemetry-arm-meas-mm r))) (and (integerp v) (<= 0 v 520)))))
(defun stretch-robot-telemetry-encode (r)
  (when (stretch-robot-telemetry-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464995588)
      (wros-write-i32-le out 4 (stretch-robot-telemetry-runstop-active-bit r))
      (wros-write-i32-le out 8 (stretch-robot-telemetry-homed-ready-bit r))
      (wros-write-i32-le out 12 (stretch-robot-telemetry-pack-voltage-mv r))
      (wros-write-i32-le out 16 (stretch-robot-telemetry-lift-meas-mm r))
      (wros-write-i32-le out 20 (stretch-robot-telemetry-arm-meas-mm r))
      out)))
(defun stretch-robot-telemetry-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464995588))
    (let ((r (make-stretch-robot-telemetry :runstop-active-bit (wros-read-i32-le b 4) :homed-ready-bit (wros-read-i32-le b 8) :pack-voltage-mv (wros-read-i32-le b 12) :lift-meas-mm (wros-read-i32-le b 16) :arm-meas-mm (wros-read-i32-le b 20))))
      (when (stretch-robot-telemetry-validate r) r))))
;; Subsystem StretchHomingModeClient: stretch_body.robot.Robot.home / switch_to_position_mode
(defstruct stretch-homing-mode-client client (next-seq 1))
(defun stretch-homing-mode-client-home-and-set-runstop (s cmd)
  (let ((wire (stretch-runstop-mode-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (stretch-homing-mode-client-next-seq s))) (incf (stretch-homing-mode-client-next-seq s)) (robot-submit-command-seq (stretch-homing-mode-client-client s) seq wire)))))
;; Subsystem StretchBaseLiftArmClient: stretch_body.robot.Robot.base / lift / arm
(defstruct stretch-base-lift-arm-client client (next-seq 1))
(defun stretch-base-lift-arm-client-move-base-lift-and-arm (s cmd)
  (let ((wire (stretch-mobile-arm-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (stretch-base-lift-arm-client-next-seq s))) (incf (stretch-base-lift-arm-client-next-seq s)) (robot-submit-command-seq (stretch-base-lift-arm-client-client s) seq wire)))))
;; Subsystem StretchWristGripperHeadClient: stretch_body.end_of_arm.EndOfArm / Head
(defstruct stretch-wrist-gripper-head-client client (next-seq 1))
(defun stretch-wrist-gripper-head-client-set-dex-wrist-and-gripper (s cmd)
  (let ((wire (stretch-dex-wrist-gripper-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (stretch-wrist-gripper-head-client-next-seq s))) (incf (stretch-wrist-gripper-head-client-next-seq s)) (robot-submit-command-seq (stretch-wrist-gripper-head-client-client s) seq wire)))))
;; Subsystem StretchTelemetryClient: Wacc_Protocol_P0.unpack_status / stretch_body.robot.Robot.get_status
(defstruct stretch-telemetry-client client (next-seq 1))
(defun stretch-telemetry-client-unpack-wacc-status (s cmd)
  (let ((wire (stretch-robot-telemetry-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (stretch-telemetry-client-next-seq s))) (incf (stretch-telemetry-client-next-seq s)) (robot-submit-feedback-seq (stretch-telemetry-client-client s) seq wire)))))
(defparameter *mujoco-submit-bytes* 288)
(defparameter *mujoco-result-bytes* 40)
(defparameter *mujoco-status-out-of-range* 13)
(defparameter *mujoco-nq* 31)
(defparameter *mujoco-nv* 29)
(defparameter *mujoco-nu* 8)
(defparameter *mujoco-direct-steps* 128)
(defparameter *native-method-chunks*
  (list
    ",AbstractRobotClient.at_goal,AbstractRobotClient.execute_trajectory,AbstractRobotClient.get_base_pose,AbstractRobotClient.get_pose_graph,AbstractRobotClient.get_robot_model,AbstractRobotClient.in_manipulation_mode,AbstractRobotClient.in_navigation_mode,AbstractRobotClient.last_motion_failed,AbstractRobotClient.move_base_to,AbstractRobotClient.move_to_manip_posture,AbstractRobotClient.move_to_nav_posture,AbstractRobotClient.reset,AbstractRobotClient.start,AbstractRobotClient.switch_to_navigation_mode,Arm.follow_trajectory,Arm.get_soft_motion_limits,Arm.get_trajectory_time_remaining,Arm.get_trajectory_ts,Arm.home,Arm.is_trajectory_active,Arm.motor_current_to_translate_force,Arm.motor_rad_to_translate,Arm.motor_rad_to_translate_m,Arm.move_by,Arm.move_to,Arm.pretty_print,Arm.pull_status,Arm.push_command,Arm.set_soft_motion_limit_max,Arm.set_soft_motion_limit_min,Arm.set_soft_motion_limits,Arm.set_velocity,Arm.startup,Arm.step_sentry,Arm.stop,Arm.stop_trajectory,Arm.translate_force_to_motor_current,Arm.translate_m_to_motor_rad,Arm.translate_to_motor_rad,Arm.update_trajectory,Base.check_deprecated_contact_model,Base.contact_thresh_to_motor_current,Base.enable_freewheel_mode,Base.enable_pos_incr_mode,Base.follow_trajectory,Base.get_trajectory_time_remaining,Base.get_trajectory_ts,Base.is_trajectory_active,Base.motor_current_to_rotation_effort_pct,Base.motor_current_to_rotation_pseudo_N,Base.motor_current_to_rotation_torque,Base.motor_current_to_translate_effort_pct,Base.motor_current_to_translation_force,Base.motor_current_to_translation_pseudo_N,Base.motor_rad_to_rotate,Base.motor_rad_to_translate,Base.pretty_print,Base.pull_status,Base.pull_status_async,Base.push_command,Base.reset_odometry,Base.rotate_by,Base.rotate_to_motor_rad,Base.rotation_effort_pct_to_motor_current,"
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
