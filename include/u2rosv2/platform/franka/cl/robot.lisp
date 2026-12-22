;; Complete Common Lisp (SBCL) robot bindings, ObservationRecord, DriverEnvelope, and RobotClient for franka.
(unless (find-package :uwrosv2-obs) (load "uwrosv2/platform/franka/observation.lisp" :verbose nil :print nil))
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
           :robot-rt-compute :robot-rt-validate
           :robot-feedback-submit :robot-feedback-take :robot-command-submit :robot-command-result
           :robot-submit-command-seq :robot-submit-feedback-seq :robot-encode-observation-wire
           :*domain-dof* :*domain-control-hz*
           :*franka-mode-other*
           :*franka-mode-idle*
           :*franka-mode-move*
           :*franka-mode-guiding*
           :*franka-mode-reflex*
           :*franka-mode-recovery*
           :*franka-ctrl-joint-impedance*
           :*franka-ctrl-cartesian-impedance*
           :franka-mode-cmd :make-franka-mode-cmd :franka-mode-cmd-validate :franka-mode-cmd-encode :franka-mode-cmd-decode
           :franka-joint-motion-cmd :make-franka-joint-motion-cmd :franka-joint-motion-cmd-validate :franka-joint-motion-cmd-encode :franka-joint-motion-cmd-decode
           :franka-gripper-grasp-cmd :make-franka-gripper-grasp-cmd :franka-gripper-grasp-cmd-validate :franka-gripper-grasp-cmd-encode :franka-gripper-grasp-cmd-decode
           :franka-model-telemetry :make-franka-model-telemetry :franka-model-telemetry-validate :franka-model-telemetry-encode :franka-model-telemetry-decode
           :make-franka-mode-recovery-client :franka-mode-recovery-client-recover-and-set-collision
           :make-franka-arm-motion-client :franka-arm-motion-client-send-rt-joint-command
           :make-franka-gripper-client :franka-gripper-client-execute-grasp-action
           :make-franka-model-telemetry-client :franka-model-telemetry-client-decode-robot-state-and-elbow
           :*mujoco-submit-bytes* :*mujoco-result-bytes* :*mujoco-status-out-of-range*
           :*mujoco-nq* :*mujoco-nv* :*mujoco-nu* :*mujoco-direct-steps*
           :has-native-method :has-native-group
           :mujoco-admit-target-mrad :mujoco-compute-pd-milli
           :mujoco-encode-driver-submit :mujoco-decode-driver-result
           ))
(in-package :uwrosv2-robot)
(defparameter *extension-module* "uwvm_ros_v2.platform_extension.franka.v1")
(defparameter *default-version* 198145)
(defparameter *default-profile-id* 2696821091)
(defparameter *has-profile* t)
(defparameter *has-rt* t)
(defparameter *profile-count* 121)
(defparameter *wire-type-count* 172)
(defparameter *official-record-count* 200)
(defparameter *official-constant-count* 89)
(defparameter *route-count* 13431)
(defparameter *route-sample-count* 16)
(defparameter *feedback-route-count* 2039)
(defparameter *command-route-count* 11392)
(defparameter *rt-op-count* 14)
(defparameter *native-method-count* 122)
(defparameter *operations*
  '(
    "franka.version" "franka.profile" "franka.wire.decode" "franka.wire.encode"
    "franka.rt.compute" "franka.rt.validate" "franka.feedback.submit" "franka.feedback.take"
    "franka.command.submit" "franka.command.result"
  ))
(defparameter *profiles*
  '(
    ("PROFILE_LIBFRANKA_0_1_0" . 3150428748) ("PROFILE_LIBFRANKA_0_10_0" . 2160523800) ("PROFILE_LIBFRANKA_0_11_0" . 1738811519) ("PROFILE_LIBFRANKA_0_12_0" . 2860076366)
    ("PROFILE_LIBFRANKA_0_12_1" . 2876853985) ("PROFILE_LIBFRANKA_0_13_0" . 290828853) ("PROFILE_LIBFRANKA_0_13_1" . 274051234) ("PROFILE_LIBFRANKA_0_13_2" . 257273615)
    ("PROFILE_LIBFRANKA_0_13_3" . 240495996) ("PROFILE_LIBFRANKA_0_13_4" . 223718377) ("PROFILE_LIBFRANKA_0_13_5" . 206940758) ("PROFILE_LIBFRANKA_0_13_6" . 190163139)
    ("PROFILE_LIBFRANKA_0_14_0" . 2893388428) ("PROFILE_LIBFRANKA_0_14_1" . 2910166047) ("PROFILE_LIBFRANKA_0_14_2" . 2926943666) ("PROFILE_LIBFRANKA_0_15_0" . 313798323)
    ("PROFILE_LIBFRANKA_0_15_1" . 297020704) ("PROFILE_LIBFRANKA_0_15_2" . 347353561) ("PROFILE_LIBFRANKA_0_15_3" . 330575942) ("PROFILE_LIBFRANKA_0_16_0" . 3587718114)
    ("PROFILE_LIBFRANKA_0_16_1" . 3604495733) ("PROFILE_LIBFRANKA_0_17_0" . 3166005833) ("PROFILE_LIBFRANKA_0_18_0" . 1473598112) ("PROFILE_LIBFRANKA_0_18_1" . 1490375731)
    ("PROFILE_LIBFRANKA_0_18_2" . 1507153350) ("PROFILE_LIBFRANKA_0_19_0" . 1583546759) ("PROFILE_LIBFRANKA_0_2_0" . 3423046153) ("PROFILE_LIBFRANKA_0_20_0" . 248562299)
    ("PROFILE_LIBFRANKA_0_20_1" . 231784680) ("PROFILE_LIBFRANKA_0_20_2" . 282117537) ("PROFILE_LIBFRANKA_0_20_3" . 265339918) ("PROFILE_LIBFRANKA_0_20_4" . 315672775)
    ("PROFILE_LIBFRANKA_0_20_5" . 298895156) ("PROFILE_LIBFRANKA_0_21_0" . 670274580) ("PROFILE_LIBFRANKA_0_21_1" . 687052199) ("PROFILE_LIBFRANKA_0_21_2" . 703829818)
    ("PROFILE_LIBFRANKA_0_21_3" . 720607437) ("PROFILE_LIBFRANKA_0_3_0" . 3844758434) ("PROFILE_LIBFRANKA_0_4_0" . 1995851839) ("PROFILE_LIBFRANKA_0_5_0" . 2417564120)
    ("PROFILE_LIBFRANKA_0_6_0" . 547869173) ("PROFILE_LIBFRANKA_0_7_0" . 3117116686) ("PROFILE_LIBFRANKA_0_7_1" . 3133894305) ("PROFILE_LIBFRANKA_0_8_0" . 2568228827)
    ("PROFILE_LIBFRANKA_0_9_0" . 842509044) ("PROFILE_LIBFRANKA_0_9_1" . 859286663) ("PROFILE_LIBFRANKA_0_9_2" . 876064282) ("PROFILE_PYLIBFRANKA_0_20_2" . 338020798)
    ("PROFILE_PYLIBFRANKA_0_20_3" . 354798417) ("PROFILE_PYLIBFRANKA_0_20_4" . 371576036) ("PROFILE_PYLIBFRANKA_0_20_5" . 388353655) ("PROFILE_PYLIBFRANKA_0_21_1" . 4160942956)
    ("PROFILE_PYLIBFRANKA_0_21_2" . 4211275813) ("PROFILE_PYLIBFRANKA_0_21_3" . 4194498194) ("PROFILE_ROS1_0_1_0" . 207590073) ("PROFILE_ROS1_0_1_1" . 190812454)
    ("PROFILE_ROS1_0_1_2" . 174034835) ("PROFILE_ROS1_0_10_0" . 1183551211) ("PROFILE_ROS1_0_10_1" . 1166773592) ("PROFILE_ROS1_0_10_2" . 1217106449)
    ("PROFILE_ROS1_0_2_0" . 2061719548) ("PROFILE_ROS1_0_2_1" . 2078497167) ("PROFILE_ROS1_0_2_2" . 2095274786) ("PROFILE_ROS1_0_3_0" . 1640007267)
    ("PROFILE_ROS1_0_4_0" . 2038750078) ("PROFILE_ROS1_0_4_1" . 2055527697) ("PROFILE_ROS1_0_5_0" . 3774915621) ("PROFILE_ROS1_0_6_0" . 3486732744)
    ("PROFILE_ROS1_0_7_0" . 907142639) ("PROFILE_ROS1_0_7_1" . 890365020) ("PROFILE_ROS1_0_8_0" . 484483354) ("PROFILE_ROS1_0_8_1" . 501260973)
    ("PROFILE_ROS1_0_8_2" . 450928116) ("PROFILE_ROS1_0_9_0" . 52325313) ("PROFILE_ROS1_0_9_1" . 35547694) ("PROFILE_ROS2_0_1_0" . 1271179488)
    ("PROFILE_ROS2_0_1_10" . 479725433) ("PROFILE_ROS2_0_1_11" . 462947814) ("PROFILE_ROS2_0_1_12" . 446170195) ("PROFILE_ROS2_0_1_13" . 429392576)
    ("PROFILE_ROS2_0_1_15" . 530058290) ("PROFILE_ROS2_0_1_3" . 1321512345) ("PROFILE_ROS2_0_1_4" . 1338289964) ("PROFILE_ROS2_0_1_5" . 1355067583)
    ("PROFILE_ROS2_0_1_6" . 1371845202) ("PROFILE_ROS2_0_1_7" . 1388622821) ("PROFILE_ROS2_0_1_8" . 1405400440) ("PROFILE_ROS2_0_1_9" . 1422178059)
    ("PROFILE_ROS2_1_0_0" . 3676036820) ("PROFILE_ROS2_1_0_1" . 3692814439) ("PROFILE_ROS2_1_0_2" . 3709592058) ("PROFILE_ROS2_1_1_0" . 3254324539)
    ("PROFILE_ROS2_2_0_0" . 222466029) ("PROFILE_ROS2_2_0_1" . 205688410) ("PROFILE_ROS2_2_0_2" . 188910791) ("PROFILE_ROS2_2_0_3" . 172133172)
    ("PROFILE_ROS2_2_0_4" . 155355553) ("PROFILE_ROS2_2_1_0" . 107294502) ("PROFILE_ROS2_2_2_0" . 1665225815) ("PROFILE_ROS2_2_3_0" . 1555277168)
    ("PROFILE_ROS2_2_4_0" . 3113208481) ("PROFILE_ROS2_2_5_0" . 1377042938) ("PROFILE_ROS2_2_5_1" . 1393820557) ("PROFILE_ROS2_2_6_0" . 2392867563)
    ("PROFILE_ROS2_2_7_0" . 2825025604) ("PROFILE_ROS2_2_7_1" . 2841803223) ("PROFILE_ROS2_3_0_0" . 2522597594) ("PROFILE_ROS2_3_1_0" . 2090439553)
    ("PROFILE_ROS2_3_1_1" . 2073661934) ("PROFILE_ROS2_3_2_0" . 1802256676) ("PROFILE_ROS2_3_2_1" . 1819034295) ("PROFILE_ROS2_3_2_2" . 1835811914)
    ("PROFILE_ROS2_3_3_0" . 3538422219) ("PROFILE_ROS2_3_4_0" . 1252849158) ("PROFILE_ROS2_3_4_1" . 1269626777) ("PROFILE_ROS2_3_5_0" . 3515452749)
    ("PROFILE_ROS2_3_5_1" . 3498675130) ("PROFILE_ROS2_3_5_2" . 3481897511) ("PROFILE_ROS2_3_5_3" . 3465119892) ("PROFILE_ROS2_3_6_0" . 2680043472)
    ("PROFILE_ROS2_3_6_1" . 2696821091)
  ))
(defparameter *wire-types*
  '(
    ("WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_SENDGOAL_REQUEST" . 26861737) ("WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_STATES_9DD3F8A317F8_REQUEST" . 28580658) ("WIRE_TYPE_SENSOR_MSGS_MSG_BATTERYSTATE" . 92045115) ("WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS" . 120001644)
    ("WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_RESULT" . 169612047) ("WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_INFO_1DE64150D95E_RESPONSE" . 174931075) ("WIRE_TYPE_FRANKA_MSGS_SRV_SETTCPFRAME_REQUEST" . 179576370) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT" . 190631043)
    ("WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETSPINESTATE_RESPONSE" . 202607566) ("WIRE_TYPE_FRANKA_MSGS_SRV_SETTCPFRAME_RESPONSE" . 222037854) ("WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_SPINESTATE" . 229149636) ("WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE" . 233314272)
    ("WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_GETRESULT_REQUEST" . 235347292) ("WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_RESULT" . 277953604) ("WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHON_RESPONSE" . 280592501) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3" . 330273489)
    ("WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_HALT_RESPONSE" . 380105111) ("WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND" . 386927652) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED" . 400168000) ("WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_SENDGOAL_REQUEST" . 404153913)
    ("WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL" . 406361709) ("WIRE_TYPE_FRANKA_MSGS_SRV_SETFULLCOLLISIONBEHAVIOR_REQUEST" . 448457499) ("WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_SENDGOAL_RESPONSE" . 481395734) ("WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE" . 504552599)
    ("WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_GETRESULT_REQUEST" . 542806126) ("WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_IS_CHARGING_738335E09B6D_REQUEST" . 614564063) ("WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_FEEDBACK" . 627255842) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE" . 674125851)
    ("WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_GETRESULT_RESPONSE" . 703391163) ("WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_IS_CHARGING_738335E09B6D_RESPONSE" . 757954533) ("WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPARAMETERS_REQUEST" . 765262326) ("WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_STATE_BAD36672C921_RESPONSE" . 771025729)
    ("WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHON_REQUEST" . 810821551) ("WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_OFF_F66705E962B5_RESPONSE" . 844970356) ("WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE" . 856739846) ("WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_SENDGOAL_REQUEST" . 1025597306)
    ("WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_GOAL" . 1039016086) ("WIRE_TYPE_STD_MSGS_MSG_HEADER" . 1051438685) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST" . 1082430533) ("WIRE_TYPE_FRANKA_MSGS_SRV_SETLOAD_REQUEST" . 1103391130)
    ("WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE" . 1127843338) ("WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_RESULT" . 1139690655) ("WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_INFO_1DE64150D95E_REQUEST" . 1169489373) ("WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHOFF_RESPONSE" . 1170734897)
    ("WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_FEEDBACKMESSAGE" . 1225660329) ("WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_RESULT" . 1226830404) ("WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_FEEDBACKMESSAGE" . 1246216812) ("WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_TRY_START_WIRELESS_CHARGING_D8926E99DEFC_REQUEST" . 1315100854)
    ("WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_GETRESULT_REQUEST" . 1320202076) ("WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_GETRESULT_REQUEST" . 1327966933) ("WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_START_MOTION_7B3126579025_REQUEST" . 1334204997) ("WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_SENDGOAL_RESPONSE" . 1352355064)
    ("WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_PARAMETERS_E7423205C996_REQUEST" . 1370595381) ("WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE" . 1385888647) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE" . 1403995258) ("WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_STATE_BAD36672C921_REQUEST" . 1413612435)
    ("WIRE_TYPE_GEOMETRY_MSGS_MSG_ACCEL" . 1445393477) ("WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_ON_63FC65457FC0_RESPONSE" . 1461439035) ("WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_GETRESULT_REQUEST" . 1468558181) ("WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY" . 1468727807)
    ("WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_SENDGOAL_REQUEST" . 1497749012) ("WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_GETRESULT_REQUEST" . 1553841429) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT" . 1571244019) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_INERTIA" . 1593484027)
    ("WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_RESULT" . 1621096399) ("WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_SPINEPARAMETERS" . 1625496971) ("WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_FEEDBACKMESSAGE" . 1628919209) ("WIRE_TYPE_FRANKA_MSGS_SRV_SETSTIFFNESSFRAME_REQUEST" . 1706587520)
    ("WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_SENDGOAL_REQUEST" . 1721025914) ("WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_OFF_F66705E962B5_REQUEST" . 1727757592) ("WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_HALT_REQUEST" . 1759063465) ("WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_FAULT_RESET_6A1356635B6D_REQUEST" . 1782591349)
    ("WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETSPINESTATE_REQUEST" . 1805987810) ("WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_FAULTRESET_REQUEST" . 1862482225) ("WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE" . 1872740098) ("WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_GOAL" . 1888508601)
    ("WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY" . 1939916691) ("WIRE_TYPE_FRANKA_MSGS_MSG_ELBOW" . 1941384227) ("WIRE_TYPE_FRANKA_MSGS_MSG_ERRORS" . 1968888547) ("WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_STOP_WIRELESS_CHARGING_0D3AD4E1A831_REQUEST" . 1970925239)
    ("WIRE_TYPE_FRANKA_MSGS_SRV_SETFULLCOLLISIONBEHAVIOR_RESPONSE" . 2016114201) ("WIRE_TYPE_FRANKA_MSGS_SRV_SETFORCETORQUECOLLISIONBEHAVIOR_RESPONSE" . 2055112269) ("WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT" . 2062206021) ("WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_FAULT_RESET_6A1356635B6D_RESPONSE" . 2064257995)
    ("WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION" . 2076999440) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST" . 2078656193) ("WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT" . 2159287147) ("WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST" . 2164356777)
    ("WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY" . 2170580265) ("WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_FEEDBACK" . 2217820413) ("WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPOSITION_RESPONSE" . 2232704643) ("WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_GETRESULT_RESPONSE" . 2284089328)
    ("WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_HALT_MOTION_FB10785DD57B_RESPONSE" . 2287607014) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH" . 2294980202) ("WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_SENDGOAL_REQUEST" . 2355596921) ("WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_SENDGOAL_RESPONSE" . 2382477975)
    ("WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_MOBILE_CHARGING_SYSTEM_STATUS_1E3031166947_REQUEST" . 2407245185) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE" . 2430634955) ("WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK" . 2443909577) ("WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST" . 2481692989)
    ("WIRE_TYPE_FRANKA_MSGS_MSG_TARGETSTATUS" . 2499705607) ("WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_FEEDBACK" . 2508624141) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_INERTIASTAMPED" . 2560675523) ("WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_FEEDBACK" . 2564137944)
    ("WIRE_TYPE_GEOMETRY_MSGS_MSG_ACCELSTAMPED" . 2583135253) ("WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE" . 2612483939) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL" . 2709551861) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST" . 2728878210)
    ("WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME" . 2749373673) ("WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPOSITION_REQUEST" . 2783876061) ("WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_POSITION_31BECD8DDFFC_RESPONSE" . 2792830924) ("WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE" . 2818941008)
    ("WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3STAMPED" . 2824307337) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED" . 2848275800) ("WIRE_TYPE_FRANKA_MSGS_MSG_COLLISIONINDICATORS" . 2867622930) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED" . 2868157576)
    ("WIRE_TYPE_STD_MSGS_MSG_BOOL" . 2889004680) ("WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_PARAMETERS_E7423205C996_RESPONSE" . 2967587723) ("WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPARAMETERS_RESPONSE" . 2972935882) ("WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST" . 2975255862)
    ("WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_GOAL" . 2979292822) ("WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_RESULT" . 3038253594) ("WIRE_TYPE_FRANKA_MSGS_SRV_SETFORCETORQUECOLLISIONBEHAVIOR_REQUEST" . 3062975735) ("WIRE_TYPE_FRANKA_MSGS_MSG_FRANKAROBOTSTATE" . 3092262346)
    ("WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_HALT_MOTION_FB10785DD57B_REQUEST" . 3102730890) ("WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_GOAL" . 3110734428) ("WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_GETRESULT_RESPONSE" . 3171409643) ("WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_GETRESULT_RESPONSE" . 3174275568)
    ("WIRE_TYPE_FRANKA_MSGS_SRV_SETCARTESIANSTIFFNESS_RESPONSE" . 3196941331) ("WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_USERLIMITS" . 3214075491) ("WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_FEEDBACK" . 3332886562) ("WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_FAULTRESET_RESPONSE" . 3341134063)
    ("WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_POSITION_31BECD8DDFFC_REQUEST" . 3351620800) ("WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_START_MOTION_7B3126579025_RESPONSE" . 3354987035) ("WIRE_TYPE_FRANKA_MSGS_SRV_SETCARTESIANSTIFFNESS_REQUEST" . 3363372077) ("WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_GOAL" . 3366687993)
    ("WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_STOP_WIRELESS_CHARGING_0D3AD4E1A831_RESPONSE" . 3459683853) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE" . 3490289368) ("WIRE_TYPE_FRANKA_MSGS_MSG_GRASPEPSILON" . 3494655707) ("WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE" . 3505427558)
    ("WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_FEEDBACKMESSAGE" . 3536423228) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION" . 3542516987) ("WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO" . 3610239674) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE" . 3617021779)
    ("WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM" . 3634546013) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE" . 3637406015) ("WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_FEEDBACKMESSAGE" . 3679247612) ("WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY" . 3690838273)
    ("WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_SENDGOAL_RESPONSE" . 3691508246) ("WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT" . 3732943991) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED" . 3741478445) ("WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_FEEDBACKMESSAGE" . 3748546959)
    ("WIRE_TYPE_FRANKA_MSGS_SRV_SETJOINTSTIFFNESS_REQUEST" . 3750995219) ("WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_STATES_9DD3F8A317F8_RESPONSE" . 3795275358) ("WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_GOAL" . 3835670089) ("WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_GETRESULT_RESPONSE" . 3840813490)
    ("WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_ON_63FC65457FC0_REQUEST" . 3852387557) ("WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_FEEDBACK" . 3910217405) ("WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_MOBILE_CHARGING_SYSTEM_STATUS_1E3031166947_RESPONSE" . 3988577023) ("WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID" . 4013926049)
    ("WIRE_TYPE_FRANKA_MSGS_SRV_SETLOAD_RESPONSE" . 4016294070) ("WIRE_TYPE_FRANKA_MSGS_SRV_SETSTIFFNESSFRAME_RESPONSE" . 4024462732) ("WIRE_TYPE_FRANKA_FCI_MSG_HTTPREPLY" . 4048259678) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK" . 4103457345)
    ("WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST" . 4123542794) ("WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_SENDGOAL_RESPONSE" . 4127604903) ("WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_GETRESULT_RESPONSE" . 4154321835) ("WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_SPINEPOSITION" . 4232383136)
    ("WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHOFF_REQUEST" . 4236421635) ("WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_TRY_START_WIRELESS_CHARGING_D8926E99DEFC_RESPONSE" . 4247756938) ("WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_SENDGOAL_RESPONSE" . 4248762343) ("WIRE_TYPE_FRANKA_MSGS_SRV_SETJOINTSTIFFNESS_RESPONSE" . 4285933505)
  ))
(defparameter *official-constants*
  '(
    ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN" . 0) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED" . 1) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING" . 2) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING" . 3)
    ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED" . 4) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED" . 5) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED" . 6) ("CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_REQUEST_SENT" . 0)
    ("CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_REQUEST_RECEIVED" . 1) ("CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_RESPONSE_SENT" . 2) ("CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_RESPONSE_RECEIVED" . 3) ("CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE" . 0)
    ("CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED" . 1) ("CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID" . 2) ("CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED" . 3) ("CONST_FRANKA_MSGS_MSG_TARGETSTATUS_IDLE" . 0)
    ("CONST_FRANKA_MSGS_MSG_TARGETSTATUS_EXECUTING" . 1) ("CONST_FRANKA_MSGS_MSG_TARGETSTATUS_TARGET_REACHED" . 2) ("CONST_FRANKA_MSGS_MSG_TARGETSTATUS_ABORTED" . 3) ("CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_OTHER" . 0)
    ("CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_IDLE" . 1) ("CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_MOVE" . 2) ("CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_GUIDING" . 3) ("CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_REFLEX" . 4)
    ("CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_USER_STOPPED" . 5) ("CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_AUTOMATIC_ERROR_RECOVERY" . 6) ("CONST_FRANKA_CONTROLLERMODE_KCARTESIANIMPEDANCE" . 1) ("CONST_FRANKA_CONTROLLERMODE_KJOINTIMPEDANCE" . 0)
    ("CONST_FRANKA_FRAME_KENDEFFECTOR" . 8) ("CONST_FRANKA_FRAME_KFLANGE" . 7) ("CONST_FRANKA_FRAME_KJOINT1" . 0) ("CONST_FRANKA_FRAME_KJOINT2" . 1)
    ("CONST_FRANKA_FRAME_KJOINT3" . 2) ("CONST_FRANKA_FRAME_KJOINT4" . 3) ("CONST_FRANKA_FRAME_KJOINT5" . 4) ("CONST_FRANKA_FRAME_KJOINT6" . 5)
    ("CONST_FRANKA_FRAME_KJOINT7" . 6) ("CONST_FRANKA_FRAME_KSTIFFNESS" . 9) ("CONST_FRANKA_REALTIMECONFIG_KENFORCE" . 0) ("CONST_FRANKA_REALTIMECONFIG_KIGNORE" . 1)
    ("CONST_FRANKA_ROBOTMODE_KAUTOMATICERRORRECOVERY" . 6) ("CONST_FRANKA_ROBOTMODE_KGUIDING" . 3) ("CONST_FRANKA_ROBOTMODE_KIDLE" . 1) ("CONST_FRANKA_ROBOTMODE_KMOVE" . 2)
    ("CONST_FRANKA_ROBOTMODE_KOTHER" . 0) ("CONST_FRANKA_ROBOTMODE_KREFLEX" . 4) ("CONST_FRANKA_ROBOTMODE_KUSERSTOPPED" . 5) ("CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP0" . 0)
    ("CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP1" . 1) ("CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP2" . 2) ("CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP3" . 3) ("CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KGREEN" . 0)
    ("CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KORANGE" . 2) ("CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KRED" . 3) ("CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KYELLOW" . 1) ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED" . -5)
    ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL" . -1) ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS" . -2) ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP" . -3) ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED" . -4)
    ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL" . 0) ("CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION" . 5) ("CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION" . 4) ("CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS" . 1)
    ("CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS" . 2) ("CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS" . 3) ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_COLD" . 6) ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_DEAD" . 3)
    ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_GOOD" . 1) ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERHEAT" . 2) ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERVOLTAGE" . 4) ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_SAFETY_TIMER_EXPIRE" . 8)
    ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNKNOWN" . 0) ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNSPEC_FAILURE" . 5) ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_WATCHDOG_TIMER_EXPIRE" . 7) ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_CHARGING" . 1)
    ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_DISCHARGING" . 2) ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_FULL" . 4) ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_NOT_CHARGING" . 3) ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_UNKNOWN" . 0)
    ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIFE" . 4) ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIMN" . 6) ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LION" . 2) ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIPO" . 3)
    ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NICD" . 5) ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NIMH" . 1) ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_TERNARY" . 7) ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_UNKNOWN" . 0)
    ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_VRLA" . 8)
  ))
(defparameter *official-records*
  '(
    "unique_identifier_msgs/msg/UUID" "builtin_interfaces/msg/Time" "action_msgs/msg/GoalInfo" "action_msgs/msg/GoalStatus"
    "action_msgs/msg/GoalStatusArray" "service_msgs/msg/ServiceEventInfo" "action_msgs/srv/CancelGoal_Request" "action_msgs/srv/CancelGoal_Response"
    "action_msgs/srv/CancelGoal_Event" "franka_msgs/action/ErrorRecovery_Feedback" "franka_msgs/action/ErrorRecovery_FeedbackMessage" "franka_msgs/action/ErrorRecovery_GetResult_Request"
    "franka_msgs/action/ErrorRecovery_Result" "franka_msgs/action/ErrorRecovery_GetResult_Response" "franka_msgs/action/ErrorRecovery_GetResult_Event" "franka_msgs/action/ErrorRecovery_Goal"
    "franka_msgs/action/ErrorRecovery_SendGoal_Request" "franka_msgs/action/ErrorRecovery_SendGoal_Response" "franka_msgs/action/ErrorRecovery_SendGoal_Event" "franka_msgs/action/Grasp_Feedback"
    "franka_msgs/action/Grasp_FeedbackMessage" "franka_msgs/action/Grasp_GetResult_Request" "franka_msgs/action/Grasp_Result" "franka_msgs/action/Grasp_GetResult_Response"
    "franka_msgs/action/Grasp_GetResult_Event" "franka_msgs/msg/GraspEpsilon" "franka_msgs/action/Grasp_Goal" "franka_msgs/action/Grasp_SendGoal_Request"
    "franka_msgs/action/Grasp_SendGoal_Response" "franka_msgs/action/Grasp_SendGoal_Event" "franka_msgs/action/Homing_Feedback" "franka_msgs/action/Homing_FeedbackMessage"
    "franka_msgs/action/Homing_GetResult_Request" "franka_msgs/action/Homing_Result" "franka_msgs/action/Homing_GetResult_Response" "franka_msgs/action/Homing_GetResult_Event"
    "franka_msgs/action/Homing_Goal" "franka_msgs/action/Homing_SendGoal_Request" "franka_msgs/action/Homing_SendGoal_Response" "franka_msgs/action/Homing_SendGoal_Event"
    "franka_msgs/action/Move_Feedback" "franka_msgs/action/Move_FeedbackMessage" "franka_msgs/action/Move_GetResult_Request" "franka_msgs/action/Move_Result"
    "franka_msgs/action/Move_GetResult_Response" "franka_msgs/action/Move_GetResult_Event" "franka_msgs/action/Move_Goal" "franka_msgs/action/Move_SendGoal_Request"
    "franka_msgs/action/Move_SendGoal_Response" "franka_msgs/action/Move_SendGoal_Event" "franka_msgs/msg/TargetStatus" "franka_msgs/action/PTPMotion_Feedback"
    "franka_msgs/action/PTPMotion_FeedbackMessage" "franka_msgs/action/PTPMotion_GetResult_Request" "franka_msgs/action/PTPMotion_Result" "franka_msgs/action/PTPMotion_GetResult_Response"
    "franka_msgs/action/PTPMotion_GetResult_Event" "franka_msgs/action/PTPMotion_Goal" "franka_msgs/action/PTPMotion_SendGoal_Request" "franka_msgs/action/PTPMotion_SendGoal_Response"
    "franka_msgs/action/PTPMotion_SendGoal_Event" "geometry_msgs/msg/Vector3" "franka_msgs/msg/CollisionIndicators" "franka_msgs/msg/Elbow"
    "franka_msgs/msg/Errors" "std_msgs/msg/Header" "sensor_msgs/msg/JointState" "geometry_msgs/msg/Wrench"
    "geometry_msgs/msg/WrenchStamped" "geometry_msgs/msg/Inertia" "geometry_msgs/msg/InertiaStamped" "geometry_msgs/msg/Point"
    "geometry_msgs/msg/Quaternion" "geometry_msgs/msg/Pose" "geometry_msgs/msg/PoseStamped" "geometry_msgs/msg/Twist"
    "geometry_msgs/msg/TwistStamped" "geometry_msgs/msg/Accel" "geometry_msgs/msg/AccelStamped" "geometry_msgs/msg/Vector3Stamped"
    "franka_msgs/msg/FrankaRobotState" "franka_msgs/srv/SetCartesianStiffness_Request" "franka_msgs/srv/SetCartesianStiffness_Response" "franka_msgs/srv/SetCartesianStiffness_Event"
    "franka_msgs/srv/SetForceTorqueCollisionBehavior_Request" "franka_msgs/srv/SetForceTorqueCollisionBehavior_Response" "franka_msgs/srv/SetForceTorqueCollisionBehavior_Event" "franka_msgs/srv/SetFullCollisionBehavior_Request"
    "franka_msgs/srv/SetFullCollisionBehavior_Response" "franka_msgs/srv/SetFullCollisionBehavior_Event" "franka_msgs/srv/SetJointStiffness_Request" "franka_msgs/srv/SetJointStiffness_Response"
    "franka_msgs/srv/SetJointStiffness_Event" "franka_msgs/srv/SetLoad_Request" "franka_msgs/srv/SetLoad_Response" "franka_msgs/srv/SetLoad_Event"
    "franka_msgs/srv/SetStiffnessFrame_Request" "franka_msgs/srv/SetStiffnessFrame_Response" "franka_msgs/srv/SetStiffnessFrame_Event" "franka_msgs/srv/SetTCPFrame_Request"
    "franka_msgs/srv/SetTCPFrame_Response" "franka_msgs/srv/SetTCPFrame_Event" "franka_spine_msgs/action/MoveAbsolute_Feedback" "franka_spine_msgs/action/MoveAbsolute_FeedbackMessage"
    "franka_spine_msgs/action/MoveAbsolute_GetResult_Request" "franka_spine_msgs/action/MoveAbsolute_Result" "franka_spine_msgs/action/MoveAbsolute_GetResult_Response" "franka_spine_msgs/action/MoveAbsolute_GetResult_Event"
    "franka_spine_msgs/action/MoveAbsolute_Goal" "franka_spine_msgs/action/MoveAbsolute_SendGoal_Request" "franka_spine_msgs/action/MoveAbsolute_SendGoal_Response" "franka_spine_msgs/action/MoveAbsolute_SendGoal_Event"
    "franka_spine_msgs/msg/UserLimits" "franka_spine_msgs/msg/SpineParameters" "franka_spine_msgs/msg/SpinePosition" "franka_spine_msgs/msg/SpineState"
    "franka_spine_msgs/srv/FaultReset_Request" "franka_spine_msgs/srv/FaultReset_Response" "franka_spine_msgs/srv/FaultReset_Event" "franka_spine_msgs/srv/GetParameters_Request"
    "franka_spine_msgs/srv/GetParameters_Response" "franka_spine_msgs/srv/GetParameters_Event" "franka_spine_msgs/srv/GetPosition_Request" "franka_spine_msgs/srv/GetPosition_Response"
    "franka_spine_msgs/srv/GetPosition_Event" "franka_spine_msgs/srv/GetSpineState_Request" "franka_spine_msgs/srv/GetSpineState_Response" "franka_spine_msgs/srv/GetSpineState_Event"
    "franka_spine_msgs/srv/Halt_Request" "franka_spine_msgs/srv/Halt_Response" "franka_spine_msgs/srv/Halt_Event" "franka_spine_msgs/srv/SwitchOff_Request"
    "franka_spine_msgs/srv/SwitchOff_Response" "franka_spine_msgs/srv/SwitchOff_Event" "franka_spine_msgs/srv/SwitchOn_Request" "franka_spine_msgs/srv/SwitchOn_Response"
    "franka_spine_msgs/srv/SwitchOn_Event" "builtin_interfaces/msg/Duration" "control_msgs/action/FollowJointTrajectory_Feedback" "control_msgs/action/FollowJointTrajectory_FeedbackMessage"
    "control_msgs/action/FollowJointTrajectory_GetResult_Request" "control_msgs/action/FollowJointTrajectory_GetResult_Response" "control_msgs/action/FollowJointTrajectory_Goal" "control_msgs/action/FollowJointTrajectory_Result"
    "control_msgs/action/FollowJointTrajectory_SendGoal_Request" "control_msgs/action/FollowJointTrajectory_SendGoal_Response" "control_msgs/action/GripperCommand_Feedback" "control_msgs/action/GripperCommand_FeedbackMessage"
    "control_msgs/action/GripperCommand_GetResult_Request" "control_msgs/action/GripperCommand_GetResult_Response" "control_msgs/action/GripperCommand_Goal" "control_msgs/action/GripperCommand_Result"
    "control_msgs/action/GripperCommand_SendGoal_Request" "control_msgs/action/GripperCommand_SendGoal_Response" "control_msgs/msg/GripperCommand" "control_msgs/msg/JointComponentTolerance"
    "control_msgs/msg/JointTolerance" "franka_fci/msg/HttpReply" "franka_fci/msg/Invoke_BatteryApiClient_get_is_charging_738335e09b6d_Request" "franka_fci/msg/Invoke_BatteryApiClient_get_is_charging_738335e09b6d_Response"
    "franka_fci/msg/Invoke_BatteryApiClient_get_mobile_charging_system_status_1e3031166947_Request" "franka_fci/msg/Invoke_BatteryApiClient_get_mobile_charging_system_status_1e3031166947_Response" "franka_fci/msg/Invoke_BatteryApiClient_get_system_info_1de64150d95e_Request" "franka_fci/msg/Invoke_BatteryApiClient_get_system_info_1de64150d95e_Response"
    "franka_fci/msg/Invoke_BatteryApiClient_get_system_states_9dd3f8a317f8_Request" "franka_fci/msg/Invoke_BatteryApiClient_get_system_states_9dd3f8a317f8_Response" "franka_fci/msg/Invoke_BatteryApiClient_stop_wireless_charging_0d3ad4e1a831_Request" "franka_fci/msg/Invoke_BatteryApiClient_stop_wireless_charging_0d3ad4e1a831_Response"
    "franka_fci/msg/Invoke_BatteryApiClient_try_start_wireless_charging_d8926e99defc_Request" "franka_fci/msg/Invoke_BatteryApiClient_try_start_wireless_charging_d8926e99defc_Response" "franka_fci/msg/Invoke_SpineApiClient_fault_reset_6a1356635b6d_Request" "franka_fci/msg/Invoke_SpineApiClient_fault_reset_6a1356635b6d_Response"
    "franka_fci/msg/Invoke_SpineApiClient_get_parameters_e7423205c996_Request" "franka_fci/msg/Invoke_SpineApiClient_get_parameters_e7423205c996_Response" "franka_fci/msg/Invoke_SpineApiClient_get_position_31becd8ddffc_Request" "franka_fci/msg/Invoke_SpineApiClient_get_position_31becd8ddffc_Response"
    "franka_fci/msg/Invoke_SpineApiClient_get_state_bad36672c921_Request" "franka_fci/msg/Invoke_SpineApiClient_get_state_bad36672c921_Response" "franka_fci/msg/Invoke_SpineApiClient_halt_motion_fb10785dd57b_Request" "franka_fci/msg/Invoke_SpineApiClient_halt_motion_fb10785dd57b_Response"
    "franka_fci/msg/Invoke_SpineApiClient_start_motion_7b3126579025_Request" "franka_fci/msg/Invoke_SpineApiClient_start_motion_7b3126579025_Response" "franka_fci/msg/Invoke_SpineApiClient_switch_off_f66705e962b5_Request" "franka_fci/msg/Invoke_SpineApiClient_switch_off_f66705e962b5_Response"
    "franka_fci/msg/Invoke_SpineApiClient_switch_on_63fc65457fc0_Request" "franka_fci/msg/Invoke_SpineApiClient_switch_on_63fc65457fc0_Response" "geometry_msgs/msg/PoseWithCovariance" "geometry_msgs/msg/Transform"
    "geometry_msgs/msg/TransformStamped" "geometry_msgs/msg/TwistWithCovariance" "nav_msgs/msg/Odometry" "sensor_msgs/msg/BatteryState"
    "std_msgs/msg/Bool" "std_srvs/srv/Trigger_Request" "std_srvs/srv/Trigger_Response" "tf2_msgs/msg/TFMessage"
    "trajectory_msgs/msg/JointTrajectory" "trajectory_msgs/msg/JointTrajectoryPoint" "trajectory_msgs/msg/MultiDOFJointTrajectory" "trajectory_msgs/msg/MultiDOFJointTrajectoryPoint"
  ))
(defparameter *routes*
  '(
    "/libfranka/Gripper/readOnce_2f7ea1253d54" "/libfranka/Robot/readOnce_5f240c9df64c" "/libfranka/Gripper/readOnce_2f7ea1253d54" "/libfranka/Robot/readOnce_5f240c9df64c"
    "/libfranka/VacuumGripper/readOnce_9b95285c9264" "/libfranka/ActiveControl/readOnce_3abe296b3955" "/libfranka/CartesianPose/CartesianPose_12b492039855" "/libfranka/CartesianPose/CartesianPose_b6edc0d63b79"
    "/libfranka/CartesianVelocities/CartesianVelocities_450ef02d4cde" "/libfranka/CartesianVelocities/CartesianVelocities_8c0c115a49cb" "/libfranka/Duration/Duration_277182aaddc0" "/libfranka/Gripper/Gripper_eaf72f5aedab"
    "/libfranka/Gripper/grasp_bce9bca8ab5d" "/libfranka/Gripper/homing_1a9dc4f35a5b" "/libfranka/Gripper/move_18b6a892ca85" "/libfranka/Gripper/stop_c19b42c1db00"
  ))
(defparameter *rt-operations*
  '(
    (1232880649 . "gripper_motion_latch")
    (2109818221 . "gripper_motion_latch")
    (3009754277 . "gripper_motion_latch")
    (4260184489 . "gripper_motion_latch")
    (2718100971 . "gripper_motion_latch")
    (1522955617 . "gripper_motion_latch")
    (3072569626 . "gripper_motion_latch")
    (3217916999 . "gripper_motion_latch")
    (888183795 . "gripper_motion_latch")
    (1540695730 . "gripper_motion_latch")
    (1348431311 . "homogeneous_pose_validate")
    (3155763269 . "elbow_sign_validate")
    (2641506101 . "rate_limit_7dof")
    (1874912192 . "lowpass_filter")
  ))
(defparameter *feedback-routes* '(
    "/libfranka/Gripper/readOnce_2f7ea1253d54" "/libfranka/Robot/readOnce_5f240c9df64c" "/libfranka/VacuumGripper/readOnce_9b95285c9264" "/libfranka/ActiveControl/readOnce_3abe296b3955"
  ))
(defparameter *command-routes* '(
    "/libfranka/CartesianPose/CartesianPose_12b492039855" "/libfranka/CartesianPose/CartesianPose_b6edc0d63b79" "/libfranka/CartesianVelocities/CartesianVelocities_450ef02d4cde" "/libfranka/CartesianVelocities/CartesianVelocities_8c0c115a49cb"
    "/libfranka/Duration/Duration_277182aaddc0" "/libfranka/Gripper/Gripper_eaf72f5aedab" "/libfranka/Gripper/grasp_bce9bca8ab5d" "/libfranka/Gripper/homing_1a9dc4f35a5b"
    "/libfranka/Gripper/move_18b6a892ca85" "/libfranka/Gripper/stop_c19b42c1db00"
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
(defparameter *sample-frame* #(0 1 0 0 0 0 0 0 0 0 242 63 0 0 0 0 0 0 240 191 0 0 0 0 0 0 232 191 0 0 0 0 0 0 240 63 0 0 0 0 0 0 208 63 0 0 0 0 0 0 240 191 0 0 0 0 0 0 160 63 0 0 0 0 0 0 176 191 0 0 0 0 0 0 192 63 0 0 0 0 0 0 208 191))
(defparameter *record-fields*
  (list
   (list :position 0 1 12 8 nil #(0 0 0 0 0 0 240 191))
   (list :desired-position 1 1 28 8 nil #(0 0 0 0 0 0 240 63))
   (list :commanded-position 2 1 44 8 nil #(0 0 0 0 0 0 240 191))
   (list :commanded-velocity 3 1 60 8 nil #(0 0 0 0 0 0 176 191))
   (list :commanded-acceleration 4 1 76 8 nil #(0 0 0 0 0 0 208 191))
  ))

(defun sample-observation ()
  (mapcar (lambda (f) (cons (first f) (copy-seq (seventh f)))) *record-fields*))

(defun decode-observation (data)
  (when (typep data 'sequence)
    (let ((n (length data)) (acc (list (cons :_wire (copy-seq data)))))
      (dolist (f *record-fields* (nreverse acc))
        (let* ((loc (list nil nil)) (v (uwrosv2-obs:project-bytes data n 1 (second f) (third f) loc)))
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
      (funcall (robot-client-transport client) "franka.version")
      *default-version*))

(defun robot-profile (client)
  (if (not *has-profile*) 0
      (if (robot-client-transport client)
          (funcall (robot-client-transport client) "franka.profile")
          *default-profile-id*)))

(defun robot-encode-wire (client type-id payload &optional big-endian)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "franka.wire.encode" type-id big-endian (robot-client-memory-index client) payload)
      (values 0 (copy-seq payload))))

(defun robot-decode-wire (client type-id wire &optional rmw-buffer)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "franka.wire.decode" type-id rmw-buffer (robot-client-memory-index client) wire)
      (values 0 (copy-seq wire))))

(defun robot-feedback-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "franka.feedback.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-feedback-take (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "franka.feedback.take" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 #())))

(defun robot-command-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "franka.command.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-command-result (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "franka.command.result" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 #())))

(defun robot-rt-compute (client selector src)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "franka.rt.compute" selector (robot-client-memory-index client) src)
      (if (zerop (length src)) (values 22 #()) (values 0 (copy-seq src)))))

(defun robot-rt-validate (client selector src)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "franka.rt.validate" selector (robot-client-memory-index client) src)
      (if (zerop (length src)) (values 22 #()) (values 0 (copy-seq src)))))

(defun robot-submit-command-seq (client seq payload)
  (let ((env (encode-command-envelope seq payload)))
    (if env (robot-command-submit client env) (values 22 #()))))

(defun robot-submit-feedback-seq (client seq payload)
  (let ((env (encode-command-envelope seq payload)))
    (if env (robot-feedback-submit client env) (values 22 #()))))

(defun robot-encode-observation-wire (client rec &optional (type-id 0) big-endian)
  (let ((raw (encode-observation rec)))
    (if raw (robot-encode-wire client type-id raw big-endian) (values 22 #()))))

(defparameter *domain-dof* 7)
(defparameter *domain-control-hz* 1000)
(defparameter *franka-mode-other* 0)
(defparameter *franka-mode-idle* 1)
(defparameter *franka-mode-move* 2)
(defparameter *franka-mode-guiding* 3)
(defparameter *franka-mode-reflex* 4)
(defparameter *franka-mode-recovery* 6)
(defparameter *franka-ctrl-joint-impedance* 0)
(defparameter *franka-ctrl-cartesian-impedance* 1)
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
;; Record FrankaModeCmd: Franka FCI error recovery and collision threshold configuration
(defstruct franka-mode-cmd (robot-mode-req 2) (controller-mode 0) (error-recovery-flag 1) (rt-enforce-flag 1) (collision-torque-mnm 20000))
(defun franka-mode-cmd-validate (r)
  (and (franka-mode-cmd-p r) (let ((v (franka-mode-cmd-robot-mode-req r))) (and (integerp v) (<= 0 v 6))) (let ((v (franka-mode-cmd-controller-mode r))) (and (integerp v) (<= 0 v 3))) (let ((v (franka-mode-cmd-error-recovery-flag r))) (and (integerp v) (<= 0 v 1))) (let ((v (franka-mode-cmd-rt-enforce-flag r))) (and (integerp v) (<= 0 v 1))) (let ((v (franka-mode-cmd-collision-torque-mnm r))) (and (integerp v) (<= 1000 v 100000)))))
(defun franka-mode-cmd-encode (r)
  (when (franka-mode-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464995329)
      (wros-write-i32-le out 4 (franka-mode-cmd-robot-mode-req r))
      (wros-write-i32-le out 8 (franka-mode-cmd-controller-mode r))
      (wros-write-i32-le out 12 (franka-mode-cmd-error-recovery-flag r))
      (wros-write-i32-le out 16 (franka-mode-cmd-rt-enforce-flag r))
      (wros-write-i32-le out 20 (franka-mode-cmd-collision-torque-mnm r))
      out)))
(defun franka-mode-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464995329))
    (let ((r (make-franka-mode-cmd :robot-mode-req (wros-read-i32-le b 4) :controller-mode (wros-read-i32-le b 8) :error-recovery-flag (wros-read-i32-le b 12) :rt-enforce-flag (wros-read-i32-le b 16) :collision-torque-mnm (wros-read-i32-le b 20))))
      (when (franka-mode-cmd-validate r) r))))
;; Record FrankaJointMotionCmd: 1kHz Franka 7-DOF joint/torque command with rate limits
(defstruct franka-joint-motion-cmd (motion-type-code 1) (joint-index 2) (pos-q-mrad 450) (vel-dq-mrad-s 600) (torque-tau-mnm 12000))
(defun franka-joint-motion-cmd-validate (r)
  (and (franka-joint-motion-cmd-p r) (let ((v (franka-joint-motion-cmd-motion-type-code r))) (and (integerp v) (<= 0 v 3))) (let ((v (franka-joint-motion-cmd-joint-index r))) (and (integerp v) (<= 0 v 6))) (let ((v (franka-joint-motion-cmd-pos-q-mrad r))) (and (integerp v) (<= -2897 v 2897))) (let ((v (franka-joint-motion-cmd-vel-dq-mrad-s r))) (and (integerp v) (<= -2175 v 2175))) (let ((v (franka-joint-motion-cmd-torque-tau-mnm r))) (and (integerp v) (<= -87000 v 87000)))))
(defun franka-joint-motion-cmd-encode (r)
  (when (franka-joint-motion-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464995330)
      (wros-write-i32-le out 4 (franka-joint-motion-cmd-motion-type-code r))
      (wros-write-i32-le out 8 (franka-joint-motion-cmd-joint-index r))
      (wros-write-i32-le out 12 (franka-joint-motion-cmd-pos-q-mrad r))
      (wros-write-i32-le out 16 (franka-joint-motion-cmd-vel-dq-mrad-s r))
      (wros-write-i32-le out 20 (franka-joint-motion-cmd-torque-tau-mnm r))
      out)))
(defun franka-joint-motion-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464995330))
    (let ((r (make-franka-joint-motion-cmd :motion-type-code (wros-read-i32-le b 4) :joint-index (wros-read-i32-le b 8) :pos-q-mrad (wros-read-i32-le b 12) :vel-dq-mrad-s (wros-read-i32-le b 16) :torque-tau-mnm (wros-read-i32-le b 20))))
      (when (franka-joint-motion-cmd-validate r) r))))
;; Record FrankaGripperGraspCmd: Franka Hand homing/grasp width, speed, force, and epsilon
(defstruct franka-gripper-grasp-cmd (gripper-op-code 2) (target-width-um 40000) (speed-um-s 35000) (grasp-force-mn 25000) (eps-outer-um 2000))
(defun franka-gripper-grasp-cmd-validate (r)
  (and (franka-gripper-grasp-cmd-p r) (let ((v (franka-gripper-grasp-cmd-gripper-op-code r))) (and (integerp v) (<= 0 v 3))) (let ((v (franka-gripper-grasp-cmd-target-width-um r))) (and (integerp v) (<= 0 v 80000))) (let ((v (franka-gripper-grasp-cmd-speed-um-s r))) (and (integerp v) (<= 1000 v 100000))) (let ((v (franka-gripper-grasp-cmd-grasp-force-mn r))) (and (integerp v) (<= 1000 v 140000))) (let ((v (franka-gripper-grasp-cmd-eps-outer-um r))) (and (integerp v) (<= 0 v 10000)))))
(defun franka-gripper-grasp-cmd-encode (r)
  (when (franka-gripper-grasp-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464995331)
      (wros-write-i32-le out 4 (franka-gripper-grasp-cmd-gripper-op-code r))
      (wros-write-i32-le out 8 (franka-gripper-grasp-cmd-target-width-um r))
      (wros-write-i32-le out 12 (franka-gripper-grasp-cmd-speed-um-s r))
      (wros-write-i32-le out 16 (franka-gripper-grasp-cmd-grasp-force-mn r))
      (wros-write-i32-le out 20 (franka-gripper-grasp-cmd-eps-outer-um r))
      out)))
(defun franka-gripper-grasp-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464995331))
    (let ((r (make-franka-gripper-grasp-cmd :gripper-op-code (wros-read-i32-le b 4) :target-width-um (wros-read-i32-le b 8) :speed-um-s (wros-read-i32-le b 12) :grasp-force-mn (wros-read-i32-le b 16) :eps-outer-um (wros-read-i32-le b 20))))
      (when (franka-gripper-grasp-cmd-validate r) r))))
;; Record FrankaModelTelemetry: Franka Elbow, Jacobian/Mass status, and joint torque telemetry
(defstruct franka-model-telemetry (robot-mode-state 2) (control-rate-pct 99) (meas-q-mrad 448) (ext-tau-mnm 850) (contact-flag-mask 0))
(defun franka-model-telemetry-validate (r)
  (and (franka-model-telemetry-p r) (let ((v (franka-model-telemetry-robot-mode-state r))) (and (integerp v) (<= 0 v 6))) (let ((v (franka-model-telemetry-control-rate-pct r))) (and (integerp v) (<= 0 v 100))) (let ((v (franka-model-telemetry-meas-q-mrad r))) (and (integerp v) (<= -2897 v 2897))) (let ((v (franka-model-telemetry-ext-tau-mnm r))) (and (integerp v) (<= -87000 v 87000))) (let ((v (franka-model-telemetry-contact-flag-mask r))) (and (integerp v) (<= 0 v 127)))))
(defun franka-model-telemetry-encode (r)
  (when (franka-model-telemetry-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464995332)
      (wros-write-i32-le out 4 (franka-model-telemetry-robot-mode-state r))
      (wros-write-i32-le out 8 (franka-model-telemetry-control-rate-pct r))
      (wros-write-i32-le out 12 (franka-model-telemetry-meas-q-mrad r))
      (wros-write-i32-le out 16 (franka-model-telemetry-ext-tau-mnm r))
      (wros-write-i32-le out 20 (franka-model-telemetry-contact-flag-mask r))
      out)))
(defun franka-model-telemetry-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464995332))
    (let ((r (make-franka-model-telemetry :robot-mode-state (wros-read-i32-le b 4) :control-rate-pct (wros-read-i32-le b 8) :meas-q-mrad (wros-read-i32-le b 12) :ext-tau-mnm (wros-read-i32-le b 16) :contact-flag-mask (wros-read-i32-le b 20))))
      (when (franka-model-telemetry-validate r) r))))
;; Subsystem FrankaModeRecoveryClient: franka::Robot::automaticErrorRecovery / setCollisionBehavior
(defstruct franka-mode-recovery-client client (next-seq 1))
(defun franka-mode-recovery-client-recover-and-set-collision (s cmd)
  (let ((wire (franka-mode-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (franka-mode-recovery-client-next-seq s))) (incf (franka-mode-recovery-client-next-seq s)) (robot-submit-command-seq (franka-mode-recovery-client-client s) seq wire)))))
;; Subsystem FrankaArmMotionClient: franka::Robot::control / franka::rate_limit
(defstruct franka-arm-motion-client client (next-seq 1))
(defun franka-arm-motion-client-send-rt-joint-command (s cmd)
  (let ((wire (franka-joint-motion-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (franka-arm-motion-client-next-seq s))) (incf (franka-arm-motion-client-next-seq s)) (robot-submit-command-seq (franka-arm-motion-client-client s) seq wire)))))
;; Subsystem FrankaGripperClient: franka::Gripper::grasp / homing
(defstruct franka-gripper-client client (next-seq 1))
(defun franka-gripper-client-execute-grasp-action (s cmd)
  (let ((wire (franka-gripper-grasp-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (franka-gripper-client-next-seq s))) (incf (franka-gripper-client-next-seq s)) (robot-submit-command-seq (franka-gripper-client-client s) seq wire)))))
;; Subsystem FrankaModelTelemetryClient: franka::Model / franka::RobotState
(defstruct franka-model-telemetry-client client (next-seq 1))
(defun franka-model-telemetry-client-decode-robot-state-and-elbow (s cmd)
  (let ((wire (franka-model-telemetry-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (franka-model-telemetry-client-next-seq s))) (incf (franka-model-telemetry-client-next-seq s)) (robot-submit-feedback-seq (franka-model-telemetry-client-client s) seq wire)))))
(defparameter *mujoco-submit-bytes* 288)
(defparameter *mujoco-result-bytes* 40)
(defparameter *mujoco-status-out-of-range* 13)
(defparameter *mujoco-nq* 9)
(defparameter *mujoco-nv* 9)
(defparameter *mujoco-nu* 8)
(defparameter *mujoco-direct-steps* 128)
(defparameter *native-method-chunks*
  (list
    ",franka::Torques::Torques,franka::JointPositions::JointPositions,franka::JointVelocities::JointVelocities,franka::CartesianPose::CartesianPose,franka::CartesianVelocities::CartesianVelocities,franka::MotionFinished,franka::Duration::Duration,franka::Duration::toSec,franka::Duration::toMSec,franka::Errors::Errors,franka::Gripper::Gripper,franka::Gripper::homing,franka::Gripper::grasp,franka::Gripper::move,franka::Gripper::stop,franka::Gripper::readOnce,franka::Gripper::serverVersion,franka::Robot::Robot,franka::Robot::control,franka::Robot::read,franka::Robot::readOnce,franka::Robot::getVirtualWall,franka::Robot::setCollisionBehavior,franka::Robot::setJointImpedance,franka::Robot::setCartesianImpedance,franka::Robot::setGuidingMode,franka::Robot::setK,franka::Robot::setEE,franka::Robot::setLoad,franka::Robot::automaticErrorRecovery,franka::Robot::stop,franka::Robot::loadModel,franka::Robot::serverVersion,franka::Model::Model,franka::Model::pose,franka::Model::bodyJacobian,franka::Model::zeroJacobian,franka::Model::mass,franka::Model::coriolis,franka::Model::gravity,franka::isValidElbow,franka::isHomogeneousTransformation,franka::hasRealtimeKernel,franka::setCurrentThreadToHighestSchedulerPriority,franka::CartesianPose::hasElbow,franka::CartesianVelocities::hasElbow,franka::logToCSV,franka::IncompatibleVersionException::IncompatibleVersionException,franka::ControlException::ControlException,franka::lowpassFilter,franka::cartesianLowpassFilter,franka::limitRate,franka::VacuumGripper::VacuumGripper,franka::VacuumGripper::vacuum,franka::VacuumGripper::dropOff,franka::VacuumGripper::stop,franka::VacuumGripper::readOnce,franka::VacuumGripper::serverVersion,franka::Robot::startTorqueControl,franka::ActiveControl::writeOnce,franka::ActiveControl::readOnce,"
    ",franka::computeUpperLimitsJointVelocity,franka::computeLowerLimitsJointVelocity,franka::Robot::startJointPositionControl,franka::Robot::startJointVelocityControl,franka::Robot::startCartesianPositionControl,franka::Robot::startCartesianVelocityControl,franka::ActiveTorqueControl::writeOnce,franka::checkMatrix,franka::checkElbow,franka::ActiveControlBase::readOnce,franka::ActiveControlBase::writeOnce,franka::Robot::startCartesianPoseControl,franka::Robot::getRobotModel,franka::RobotModel::RobotModel,franka::RobotModel::coriolis,franka::RobotModel::gravity,franka::RobotModel::mass,franka::LoggingSinkInterface::getName,franka::LoggingSinkInterface::logInfo,franka::LoggingSinkInterface::logWarn,franka::LoggingSinkInterface::logError,franka::CoutLoggingSink::getName,franka::CoutLoggingSink::logInfo,franka::CoutLoggingSink::logWarn,franka::CoutLoggingSink::logError,franka::logging::addLogger,franka::logging::removeLogger,franka::logging::removeAllLoggers,franka::logging::logInfo,franka::logging::logWarn,franka::logging::logError,franka::Robot::getUpperJointVelocityLimits,franka::Robot::getLowerJointVelocityLimits,franka::Robot::startAsyncJointPositionControl,franka::PositionBasedJointVelocityLimitConstants::PositionBasedJointVelocityLimitConstants,franka::JointVelocityLimitsConfig::JointVelocityLimitsConfig,franka::JointVelocityLimitsConfig::getJointParams,franka::JointVelocityLimitsConfig::getUpperJointVelocityLimits,franka::JointVelocityLimitsConfig::getLowerJointVelocityLimits,franka::RobotModel::pose,franka::RobotModel::poseEe,franka::RobotModel::poseFlange,franka::RobotModel::poseStiffness,franka::RobotModel::bodyJacobian,franka::RobotModel::bodyJacobianFlange,franka::RobotModel::bodyJacobianEe,franka::RobotModel::bodyJacobianStiffness,franka::RobotModel::zeroJacobian,"
    ",franka::RobotModel::zeroJacobianFlange,franka::RobotModel::zeroJacobianEe,franka::RobotModel::zeroJacobianStiffness,franka::AsyncPositionControlHandler::configure,franka::AsyncPositionControlHandler::setJointPositionTarget,franka::AsyncPositionControlHandler::getTargetFeedback,franka::AsyncPositionControlHandler::stopControl,franka::CartesianPose::hasValidElbow,franka::CartesianVelocities::hasValidElbow,franka::Robot::setFilters,franka::Robot::isMobileRobot,franka::MobileModel::MobileModel,franka::MobileModel::pose,"
  ))
(defparameter *native-group-chunks*
  (list
    ",franka::ControllerMode,franka::Frame,franka::RealtimeConfig,franka::RobotMode,franka::VacuumGripper::ProductionSetupProfile,franka::VacuumGripperDeviceStatus,libfranka::Robot,libfranka::Gripper,libfranka::VacuumGripper,"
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
