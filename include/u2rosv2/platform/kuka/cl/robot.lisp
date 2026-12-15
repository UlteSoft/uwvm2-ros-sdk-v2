;; Complete Common Lisp (SBCL) robot bindings, ObservationRecord, DriverEnvelope, and RobotClient for kuka.
(unless (find-package :uwrosv2-obs) (load "uwrosv2/platform/kuka/observation.lisp" :verbose nil :print nil))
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
           :*kuka-fri-session-idle*
           :*kuka-fri-monitoring-ready*
           :*kuka-fri-commanding-wait*
           :*kuka-fri-commanding-active*
           :*kuka-ctrl-position*
           :*kuka-ctrl-joint-impedance*
           :*kuka-safety-normal*
           :*kuka-drives-enable*
           :kuka-fri-session-mode-cmd :make-kuka-fri-session-mode-cmd :kuka-fri-session-mode-cmd-validate :kuka-fri-session-mode-cmd-encode :kuka-fri-session-mode-cmd-decode
           :kuka-fri-joint-torque-cmd :make-kuka-fri-joint-torque-cmd :kuka-fri-joint-torque-cmd-validate :kuka-fri-joint-torque-cmd-encode :kuka-fri-joint-torque-cmd-decode
           :kuka-rsi-cartesian-cmd :make-kuka-rsi-cartesian-cmd :kuka-rsi-cartesian-cmd-validate :kuka-rsi-cartesian-cmd-encode :kuka-rsi-cartesian-cmd-decode
           :kuka-fri-monitor-telemetry :make-kuka-fri-monitor-telemetry :kuka-fri-monitor-telemetry-validate :kuka-fri-monitor-telemetry-encode :kuka-fri-monitor-telemetry-decode
           :make-kuka-fri-session-client :kuka-fri-session-client-configure-fri-session-mode
           :make-kuka-fri-joint-overlay-client :kuka-fri-joint-overlay-client-send-fri-joint-impedance-cmd
           :make-kuka-rsi-cartesian-io-client :kuka-rsi-cartesian-io-client-send-rsi-cartesian-corr
           :make-kuka-fri-monitor-client :kuka-fri-monitor-client-read-kss-and-fri-telemetry
           :*mujoco-submit-bytes* :*mujoco-result-bytes* :*mujoco-status-out-of-range*
           :*mujoco-nq* :*mujoco-nv* :*mujoco-nu* :*mujoco-direct-steps*
           :has-native-method :has-native-group
           :mujoco-admit-target-mrad :mujoco-compute-pd-milli
           :mujoco-encode-driver-submit :mujoco-decode-driver-result
           ))
(in-package :uwrosv2-robot)
(defparameter *extension-module* "uwvm_ros_v2.platform_extension.kuka.v1")
(defparameter *default-version* 131072)
(defparameter *default-profile-id* 1645821729)
(defparameter *has-profile* t)
(defparameter *has-rt* nil)
(defparameter *profile-count* 104)
(defparameter *wire-type-count* 67)
(defparameter *official-record-count* 67)
(defparameter *official-constant-count* 76)
(defparameter *route-count* 3575)
(defparameter *route-sample-count* 16)
(defparameter *feedback-route-count* 1850)
(defparameter *command-route-count* 1725)
(defparameter *rt-op-count* 0)
(defparameter *native-method-count* 24)
(defparameter *operations*
  '(
    "kuka.version" "kuka.profile" "kuka.wire.decode" "kuka.wire.encode"
    "kuka.feedback.submit" "kuka.feedback.take" "kuka.command.submit" "kuka.command.result"
  ))
(defparameter *profiles*
  '(
    ("PROFILE_EAC_HEAD_2_0_0" . 1769215551) ("PROFILE_EAC_1_3_0" . 2434008114) ("PROFILE_EAC_1_3_1" . 2450785733) ("PROFILE_EAC_1_4_0" . 2722190991)
    ("PROFILE_EAC_1_4_1" . 2705413372) ("PROFILE_EAC_2_0_0" . 4204571414) ("PROFILE_FRI_1_11_0" . 2677494039) ("PROFILE_FRI_1_13_0" . 1234734253)
    ("PROFILE_FRI_1_14_0" . 3837293828) ("PROFILE_FRI_1_15_0" . 3405135787) ("PROFILE_FRI_1_16_0" . 2389311162) ("PROFILE_FRI_1_17_0" . 4125476705)
    ("PROFILE_FRI_2_5_0" . 513508745) ("PROFILE_FRI_2_6_0" . 240891340) ("PROFILE_FRI_2_7_0" . 1956268531) ("PROFILE_IIQKA_OS2_HUMBLE_1_1_0" . 2919605201)
    ("PROFILE_IIQKA_OS2_SDK_BASELINE_2_0_0" . 1798136452) ("PROFILE_IIQKA_OS2_2_0_0" . 1645821729) ("PROFILE_IIWA_MOVEIT_1_4_0" . 260836321) ("PROFILE_IIWA_1_1_0" . 2635446719)
    ("PROFILE_IIWA_1_2_0" . 3756711566) ("PROFILE_IIWA_1_2_5" . 3840599661) ("PROFILE_IIWA_1_3_0" . 1187464053) ("PROFILE_IIWA_2_3_1" . 51942631)
    ("PROFILE_KROSHU_2_0_0_2_0_0" . 2628871860) ("PROFILE_KROSHU_HUMBLE_1_1_0" . 1551120567) ("PROFILE_KROSHU_ROLLING_0_9_0" . 2296793338) ("PROFILE_KROSHU_SUNRISE_DRIVER_0_0_0" . 943347448)
    ("PROFILE_KROSHU_0_0_1" . 2108413734) ("PROFILE_KROSHU_0_0_2" . 2091636115) ("PROFILE_KROSHU_0_0_3" . 2074858496) ("PROFILE_KROSHU_0_0_4" . 2192301829)
    ("PROFILE_KROSHU_0_0_5" . 2175524210) ("PROFILE_KROSHU_0_0_6" . 2158746591) ("PROFILE_KROSHU_0_0_7" . 2141968972) ("PROFILE_KROSHU_0_9_0" . 2402084634)
    ("PROFILE_KROSHU_0_9_1" . 2418862253) ("PROFILE_KROSHU_0_9_2" . 2368529396) ("PROFILE_KROSHU_1_0_0" . 1859239526) ("PROFILE_KROSHU_1_1_0" . 1974411053)
    ("PROFILE_KROSHU_2_0_0" . 3283853459) ("PROFILE_KSS_EKI_2_0_0" . 3967730588) ("PROFILE_KSS_MXA_2_0_0" . 573768899) ("PROFILE_KSS_RSI_2_0_0" . 589044077)
    ("PROFILE_LBR_FOXY_FOXY_V1_1_5_1_1_5" . 3816900930) ("PROFILE_LBR_FOXY_1_1_3" . 2059532327) ("PROFILE_LBR_FOXY_1_1_5" . 2025977089) ("PROFILE_LBR_GALACTIC_1_0_0" . 1249361429)
    ("PROFILE_LBR_HUMBLE_FRI_1_2_0_0" . 2174109963) ("PROFILE_LBR_HUMBLE_FRI_1_2_1_0" . 437944420) ("PROFILE_LBR_HUMBLE_FRI_1_2_1_1" . 454722039) ("PROFILE_LBR_HUMBLE_FRI_1_2_1_2" . 471499658)
    ("PROFILE_LBR_HUMBLE_FRI_1_2_2_0" . 726127297) ("PROFILE_LBR_HUMBLE_FRI_1_2_2_1" . 709349678) ("PROFILE_LBR_HUMBLE_FRI_1_2_2_2" . 692572059) ("PROFILE_LBR_HUMBLE_FRI_1_2_2_3" . 675794440)
    ("PROFILE_LBR_HUMBLE_FRI_2_2_0_0" . 3790340246) ("PROFILE_LBR_HUMBLE_FRI_2_2_1_0" . 3915854365) ("PROFILE_LBR_HUMBLE_FRI_2_2_1_1" . 3899076746) ("PROFILE_LBR_HUMBLE_FRI_2_2_1_2" . 3882299127)
    ("PROFILE_LBR_HUMBLE_FRI_2_2_2_0" . 943355616) ("PROFILE_LBR_HUMBLE_FRI_2_2_2_1" . 960133235) ("PROFILE_LBR_HUMBLE_FRI_2_2_2_2" . 976910854) ("PROFILE_LBR_HUMBLE_FRI_2_2_2_3" . 993688473)
    ("PROFILE_LBR_HUMBLE_1_2_0" . 2269821660) ("PROFILE_LBR_HUMBLE_1_2_1" . 2286599279) ("PROFILE_LBR_HUMBLE_1_2_2" . 2303376898) ("PROFILE_LBR_HUMBLE_1_2_3" . 2320154517)
    ("PROFILE_LBR_HUMBLE_1_2_4" . 2202711184) ("PROFILE_LBR_HUMBLE_1_2_5" . 2219488803) ("PROFILE_LBR_HUMBLE_1_3_0" . 3995541443) ("PROFILE_LBR_HUMBLE_1_3_1" . 3978763824)
    ("PROFILE_LBR_HUMBLE_1_4_0" . 2246852190) ("PROFILE_LBR_HUMBLE_1_4_1" . 2263629809) ("PROFILE_LBR_HUMBLE_1_4_2" . 2213296952) ("PROFILE_LBR_HUMBLE_1_4_3" . 2230074571)
    ("PROFILE_LBR_JAZZY_FRI_1_JAZZY_V2_5_0_2_5_0" . 1870294616) ("PROFILE_LBR_JAZZY_FRI_1_ROLLING_2_5_0" . 105816459) ("PROFILE_LBR_JAZZY_FRI_1_2_3_0" . 763813541) ("PROFILE_LBR_JAZZY_FRI_1_2_4_0" . 3345584764)
    ("PROFILE_LBR_JAZZY_FRI_1_2_4_1" . 3362362383) ("PROFILE_LBR_JAZZY_FRI_1_2_4_2" . 3379140002) ("PROFILE_LBR_JAZZY_FRI_1_2_4_3" . 3395917621) ("PROFILE_LBR_JAZZY_FRI_1_2_5_0" . 2923872483)
    ("PROFILE_LBR_JAZZY_FRI_2_JAZZY_V2_5_0_2_5_0" . 3920909543) ("PROFILE_LBR_JAZZY_FRI_2_ROLLING_2_5_0" . 2569487334) ("PROFILE_LBR_JAZZY_FRI_2_2_3_0" . 2320831212) ("PROFILE_LBR_JAZZY_FRI_2_2_4_0" . 4034027285)
    ("PROFILE_LBR_JAZZY_FRI_2_2_4_1" . 4017249666) ("PROFILE_LBR_JAZZY_FRI_2_2_4_2" . 4000472047) ("PROFILE_LBR_JAZZY_FRI_2_2_4_3" . 3983694428) ("PROFILE_LBR_JAZZY_FRI_2_2_5_0" . 160772270)
    ("PROFILE_LBR_MELODIC_0_0_0" . 3308160899) ("PROFILE_LBR_NOETIC_0_0_0" . 2698457472) ("PROFILE_ROS_INDUSTRIAL_HYDRO_0_0_1" . 2703669497) ("PROFILE_ROS_INDUSTRIAL_INDIGO_0_1_0" . 3422665589)
    ("PROFILE_ROS_INDUSTRIAL_MELODIC_0_1_0" . 878580702) ("PROFILE_YOUBOT_HYDRO_1_1_0" . 1783703798) ("PROFILE_YOUBOT_INDIGO_1_1_2" . 1277631664) ("PROFILE_YOUBOT_1_0_0" . 3468441526)
    ("PROFILE_YOUBOT_1_1_0" . 3573167293) ("PROFILE_YOUBOT_1_1_1" . 3556389674) ("PROFILE_YOUBOT_1_1_2" . 3539612055) ("PROFILE_YOUBOT_1_1_3" . 3522834436)
  ))
(defparameter *wire-types*
  '(
    ("WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SETHARDWARECOMPONENTSTATE_REQUEST" . 10692987) ("WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS" . 120001644) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT" . 190631043) ("WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS" . 291740885)
    ("WIRE_TYPE_LIFECYCLE_MSGS_MSG_TRANSITION" . 329757886) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3" . 330273489) ("WIRE_TYPE_STD_MSGS_MSG_FLOAT64" . 429464344) ("WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE" . 444847766)
    ("WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUSARRAY" . 470553110) ("WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLETRANSITIONS_RESPONSE" . 640635596) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE" . 674125851) ("WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE" . 856739846)
    ("WIRE_TYPE_STD_MSGS_MSG_HEADER" . 1051438685) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST" . 1082430533) ("WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE" . 1127843338) ("WIRE_TYPE_STD_MSGS_MSG_STRING" . 1195749121)
    ("WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY" . 1303890382) ("WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE" . 1385888647) ("WIRE_TYPE_RCL_INTERFACES_MSG_SETPARAMETERSRESULT" . 1460987083) ("WIRE_TYPE_STD_MSGS_MSG_UINT8" . 1462880640)
    ("WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY" . 1468727807) ("WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_HARDWAREEVENT" . 1481005428) ("WIRE_TYPE_CONTROL_MSGS_MSG_INTERFACEVALUE" . 1522127028) ("WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRICONFIGURATION" . 1634692807)
    ("WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETERVALUE" . 1731710282) ("WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_RESPONSE" . 1928177903) ("WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLETRANSITIONS_REQUEST" . 2003436992) ("WIRE_TYPE_STD_MSGS_MSG_UINT32" . 2004587353)
    ("WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION" . 2007778622) ("WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT" . 2062206021) ("WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION" . 2076999440) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST" . 2078656193)
    ("WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRISTATE" . 2115202616) ("WIRE_TYPE_LIFECYCLE_MSGS_MSG_STATE" . 2124629306) ("WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY" . 2170580265) ("WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_RESPONSE" . 2224074000)
    ("WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST" . 2434480433) ("WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST" . 2478991880) ("WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_REQUEST" . 2503681276) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL" . 2709551861)
    ("WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST" . 2728878210) ("WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME" . 2749373673) ("WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETSTATE_RESPONSE" . 2777044750) ("WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE" . 2793640100)
    ("WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE" . 2818941008) ("WIRE_TYPE_STD_MSGS_MSG_BOOL" . 2889004680) ("WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRISTATEARRAY" . 2970347861) ("WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST" . 2975255862)
    ("WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETER" . 3050940005) ("WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT" . 3073711352) ("WIRE_TYPE_LIFECYCLE_MSGS_SRV_CHANGESTATE_RESPONSE" . 3079258384) ("WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLESTATES_REQUEST" . 3404056546)
    ("WIRE_TYPE_LIFECYCLE_MSGS_SRV_CHANGESTATE_REQUEST" . 3411689724) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE" . 3490289368) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION" . 3542516987) ("WIRE_TYPE_LIFECYCLE_MSGS_MSG_TRANSITIONDESCRIPTION" . 3590859424)
    ("WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SETHARDWARECOMPONENTSTATE_RESPONSE" . 3591148025) ("WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETSTATE_REQUEST" . 3595526178) ("WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO" . 3610239674) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM" . 3634546013)
    ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE" . 3637406015) ("WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY" . 3690838273) ("WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT" . 3732943991) ("WIRE_TYPE_CONTROL_MSGS_MSG_DYNAMICINTERFACEGROUPVALUES" . 3962115201)
    ("WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID" . 4013926049) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK" . 4103457345) ("WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLESTATES_RESPONSE" . 4274181070)
  ))
(defparameter *official-constants*
  '(
    ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED" . 6) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED" . 1) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED" . 5) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING" . 3)
    ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING" . 2) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED" . 4) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN" . 0) ("CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED" . 3)
    ("CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE" . 0) ("CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED" . 1) ("CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID" . 2) ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED" . -5)
    ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL" . -1) ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS" . -2) ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP" . -3) ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED" . -4)
    ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL" . 0) ("CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION" . 5) ("CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION" . 4) ("CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS" . 1)
    ("CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS" . 2) ("CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS" . 3) ("CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_AUTO" . 3) ("CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_BEST_EFFORT" . 1)
    ("CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_FORCE_AUTO" . 4) ("CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_STRICT" . 2) ("CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_AUT" . 3) ("CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_CARTESIAN_POSITION_CONTROL" . 5)
    ("CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_EXT" . 4) ("CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_JOINT_POSITION_CONTROL" . 1) ("CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_RSI_12MS" . 2) ("CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_RSI_4MS" . 1)
    ("CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_T1" . 1) ("CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_T2" . 2) ("CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_UNSPECIFIED" . 0) ("CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_ACTIVE" . 3)
    ("CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_FINALIZED" . 4) ("CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_INACTIVE" . 2) ("CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNCONFIGURED" . 1) ("CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNKNOWN" . 0)
    ("CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_ACTIVATING" . 13) ("CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_CLEANINGUP" . 11) ("CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_CONFIGURING" . 10) ("CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_DEACTIVATING" . 14)
    ("CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_ERRORPROCESSING" . 15) ("CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_SHUTTINGDOWN" . 12) ("CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVATE" . 3) ("CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVE_SHUTDOWN" . 7)
    ("CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_ERROR" . 99) ("CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_FAILURE" . 98) ("CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_SUCCESS" . 97) ("CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CLEANUP" . 2)
    ("CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CONFIGURE" . 1) ("CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CREATE" . 0) ("CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DEACTIVATE" . 4) ("CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DESTROY" . 8)
    ("CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_INACTIVE_SHUTDOWN" . 6) ("CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_ERROR" . 32) ("CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_FAILURE" . 31) ("CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_SUCCESS" . 30)
    ("CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_ERROR" . 22) ("CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_FAILURE" . 21) ("CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_SUCCESS" . 20) ("CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_ERROR" . 12)
    ("CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_FAILURE" . 11) ("CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_SUCCESS" . 10) ("CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_ERROR" . 42) ("CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_FAILURE" . 41)
    ("CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_SUCCESS" . 40) ("CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_ERROR" . 62) ("CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_FAILURE" . 61) ("CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_SUCCESS" . 60)
    ("CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_ERROR" . 52) ("CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_FAILURE" . 51) ("CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_SUCCESS" . 50) ("CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_UNCONFIGURED_SHUTDOWN" . 5)
  ))
(defparameter *official-records*
  '(
    "action_msgs/msg/GoalInfo" "action_msgs/msg/GoalStatus" "action_msgs/msg/GoalStatusArray" "action_msgs/srv/CancelGoal_Request"
    "action_msgs/srv/CancelGoal_Response" "builtin_interfaces/msg/Duration" "builtin_interfaces/msg/Time" "control_msgs/action/FollowJointTrajectory_Feedback"
    "control_msgs/action/FollowJointTrajectory_FeedbackMessage" "control_msgs/action/FollowJointTrajectory_GetResult_Request" "control_msgs/action/FollowJointTrajectory_GetResult_Response" "control_msgs/action/FollowJointTrajectory_Goal"
    "control_msgs/action/FollowJointTrajectory_Result" "control_msgs/action/FollowJointTrajectory_SendGoal_Request" "control_msgs/action/FollowJointTrajectory_SendGoal_Response" "control_msgs/msg/DynamicInterfaceGroupValues"
    "control_msgs/msg/InterfaceValue" "control_msgs/msg/JointComponentTolerance" "control_msgs/msg/JointTolerance" "control_msgs/msg/JointTrajectoryControllerState"
    "control_msgs/srv/QueryTrajectoryState_Request" "control_msgs/srv/QueryTrajectoryState_Response" "controller_manager_msgs/srv/SetHardwareComponentState_Request" "controller_manager_msgs/srv/SetHardwareComponentState_Response"
    "controller_manager_msgs/srv/SwitchController_Request" "controller_manager_msgs/srv/SwitchController_Response" "geometry_msgs/msg/Quaternion" "geometry_msgs/msg/Transform"
    "geometry_msgs/msg/Twist" "geometry_msgs/msg/Vector3" "kuka_driver_interfaces/msg/FRIState" "kuka_driver_interfaces/msg/FRIStateArray"
    "kuka_driver_interfaces/msg/FriConfiguration" "kuka_driver_interfaces/msg/HardwareEvent" "kuka_driver_interfaces/msg/KssStatus" "kuka_driver_interfaces/msg/KssStatusArray"
    "lifecycle_msgs/msg/State" "lifecycle_msgs/msg/Transition" "lifecycle_msgs/msg/TransitionDescription" "lifecycle_msgs/srv/ChangeState_Request"
    "lifecycle_msgs/srv/ChangeState_Response" "lifecycle_msgs/srv/GetAvailableStates_Request" "lifecycle_msgs/srv/GetAvailableStates_Response" "lifecycle_msgs/srv/GetAvailableTransitions_Request"
    "lifecycle_msgs/srv/GetAvailableTransitions_Response" "lifecycle_msgs/srv/GetState_Request" "lifecycle_msgs/srv/GetState_Response" "rcl_interfaces/msg/Parameter"
    "rcl_interfaces/msg/ParameterValue" "rcl_interfaces/msg/SetParametersResult" "rcl_interfaces/srv/SetParameters_Request" "rcl_interfaces/srv/SetParameters_Response"
    "sensor_msgs/msg/JointState" "std_msgs/msg/Bool" "std_msgs/msg/Float64" "std_msgs/msg/Float64MultiArray"
    "std_msgs/msg/Header" "std_msgs/msg/MultiArrayDimension" "std_msgs/msg/MultiArrayLayout" "std_msgs/msg/String"
    "std_msgs/msg/UInt32" "std_msgs/msg/UInt8" "trajectory_msgs/msg/JointTrajectory" "trajectory_msgs/msg/JointTrajectoryPoint"
    "trajectory_msgs/msg/MultiDOFJointTrajectory" "trajectory_msgs/msg/MultiDOFJointTrajectoryPoint" "unique_identifier_msgs/msg/UUID"
  ))
(defparameter *routes*
  '(
    "/eac/MotionStateExternal" "/eac/MotionStateExternal" "/eac/MotionStateExternal" "/eac/MotionStateExternal"
    "/eac/MotionStateExternal" "/eac/MotionStateExternal" "/joint_trajectory_controller/follow_joint_trajectory/_action/get_result" "/robot_manager/get_available_states"
    "/robot_manager/get_available_transitions" "/robot_manager/get_state" "/robot_manager/get_transition_graph" "/eac/kuka.ecs.v1.ExternalControlService/ObserveControlState"
    "/eac/kuka.ecs.v1.ExternalControlService/OpenControlChannel" "/eac/kuka.ecs.v1.ExternalControlService/SetQoSProfile" "/eac/kuka.ecs.v1.ExternalControlService/StartMonitoring" "/eac/kuka.ecs.v1.ExternalControlService/StopMonitoring"
  ))
(defparameter *rt-operations*
  '(
  ))
(defparameter *feedback-routes* '(
    "/eac/MotionStateExternal"
  ))
(defparameter *command-routes* '(
    "/joint_trajectory_controller/follow_joint_trajectory/_action/get_result" "/robot_manager/get_available_states" "/robot_manager/get_available_transitions" "/robot_manager/get_state"
    "/robot_manager/get_transition_graph" "/eac/kuka.ecs.v1.ExternalControlService/ObserveControlState" "/eac/kuka.ecs.v1.ExternalControlService/OpenControlChannel" "/eac/kuka.ecs.v1.ExternalControlService/SetQoSProfile"
    "/eac/kuka.ecs.v1.ExternalControlService/StartMonitoring" "/eac/kuka.ecs.v1.ExternalControlService/StopMonitoring"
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
(defparameter *sample-frame* #(0 1 0 0 0 2 1 0 0 0 0 3 0))
(defparameter *record-fields*
  (list
   (list :cycle-time 1 0 5 1 nil #(2))
   (list :drives-powered 2 0 6 1 nil #(1))
   (list :guard-stop 4 0 8 1 nil #(0))
   (list :operation-mode 7 0 11 1 nil #(3))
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
      (funcall (robot-client-transport client) "kuka.version")
      *default-version*))

(defun robot-profile (client)
  (if (not *has-profile*) 0
      (if (robot-client-transport client)
          (funcall (robot-client-transport client) "kuka.profile")
          *default-profile-id*)))

(defun robot-encode-wire (client type-id payload &optional big-endian)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "kuka.wire.encode" type-id big-endian (robot-client-memory-index client) payload)
      (values 0 (copy-seq payload))))

(defun robot-decode-wire (client type-id wire &optional rmw-buffer)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "kuka.wire.decode" type-id rmw-buffer (robot-client-memory-index client) wire)
      (values 0 (copy-seq wire))))

(defun robot-feedback-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "kuka.feedback.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-feedback-take (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "kuka.feedback.take" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 #())))

(defun robot-command-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "kuka.command.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-command-result (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "kuka.command.result" (robot-client-capability client) (robot-client-memory-index client) req)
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

(defparameter *domain-dof* 7)
(defparameter *domain-control-hz* 1000)
(defparameter *kuka-fri-session-idle* 1)
(defparameter *kuka-fri-monitoring-ready* 2)
(defparameter *kuka-fri-commanding-wait* 3)
(defparameter *kuka-fri-commanding-active* 4)
(defparameter *kuka-ctrl-position* 10)
(defparameter *kuka-ctrl-joint-impedance* 20)
(defparameter *kuka-safety-normal* 0)
(defparameter *kuka-drives-enable* 1)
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
;; Record KukaFriSessionModeCmd: KUKA FRI/KSS session arming and control-mode configuration
(defstruct kuka-fri-session-mode-cmd (session-state-req 4) (ctrl-mode-code 20) (drives-enable-bit 1) (safety-ack-bit 1) (sample-rate-ms 1))
(defun kuka-fri-session-mode-cmd-validate (r)
  (and (kuka-fri-session-mode-cmd-p r) (let ((v (kuka-fri-session-mode-cmd-session-state-req r))) (and (integerp v) (<= 1 v 5))) (let ((v (kuka-fri-session-mode-cmd-ctrl-mode-code r))) (and (integerp v) (<= 10 v 30))) (let ((v (kuka-fri-session-mode-cmd-drives-enable-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (kuka-fri-session-mode-cmd-safety-ack-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (kuka-fri-session-mode-cmd-sample-rate-ms r))) (and (integerp v) (<= 1 v 20)))))
(defun kuka-fri-session-mode-cmd-encode (r)
  (when (kuka-fri-session-mode-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464996097)
      (wros-write-i32-le out 4 (kuka-fri-session-mode-cmd-session-state-req r))
      (wros-write-i32-le out 8 (kuka-fri-session-mode-cmd-ctrl-mode-code r))
      (wros-write-i32-le out 12 (kuka-fri-session-mode-cmd-drives-enable-bit r))
      (wros-write-i32-le out 16 (kuka-fri-session-mode-cmd-safety-ack-bit r))
      (wros-write-i32-le out 20 (kuka-fri-session-mode-cmd-sample-rate-ms r))
      out)))
(defun kuka-fri-session-mode-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464996097))
    (let ((r (make-kuka-fri-session-mode-cmd :session-state-req (wros-read-i32-le b 4) :ctrl-mode-code (wros-read-i32-le b 8) :drives-enable-bit (wros-read-i32-le b 12) :safety-ack-bit (wros-read-i32-le b 16) :sample-rate-ms (wros-read-i32-le b 20))))
      (when (kuka-fri-session-mode-cmd-validate r) r))))
;; Record KukaFriJointTorqueCmd: 1kHz KUKA LBR iiwa FRI joint position + stiffness + torque overlay
(defstruct kuka-fri-joint-torque-cmd (axis-index 3) (pos-q-mrad 500) (stiffness-nm-rad 450) (damping-permille 700) (torque-overlay-mnm 8000))
(defun kuka-fri-joint-torque-cmd-validate (r)
  (and (kuka-fri-joint-torque-cmd-p r) (let ((v (kuka-fri-joint-torque-cmd-axis-index r))) (and (integerp v) (<= 0 v 6))) (let ((v (kuka-fri-joint-torque-cmd-pos-q-mrad r))) (and (integerp v) (<= -2967 v 2967))) (let ((v (kuka-fri-joint-torque-cmd-stiffness-nm-rad r))) (and (integerp v) (<= 0 v 3000))) (let ((v (kuka-fri-joint-torque-cmd-damping-permille r))) (and (integerp v) (<= 0 v 1000))) (let ((v (kuka-fri-joint-torque-cmd-torque-overlay-mnm r))) (and (integerp v) (<= -176000 v 176000)))))
(defun kuka-fri-joint-torque-cmd-encode (r)
  (when (kuka-fri-joint-torque-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464996098)
      (wros-write-i32-le out 4 (kuka-fri-joint-torque-cmd-axis-index r))
      (wros-write-i32-le out 8 (kuka-fri-joint-torque-cmd-pos-q-mrad r))
      (wros-write-i32-le out 12 (kuka-fri-joint-torque-cmd-stiffness-nm-rad r))
      (wros-write-i32-le out 16 (kuka-fri-joint-torque-cmd-damping-permille r))
      (wros-write-i32-le out 20 (kuka-fri-joint-torque-cmd-torque-overlay-mnm r))
      out)))
(defun kuka-fri-joint-torque-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464996098))
    (let ((r (make-kuka-fri-joint-torque-cmd :axis-index (wros-read-i32-le b 4) :pos-q-mrad (wros-read-i32-le b 8) :stiffness-nm-rad (wros-read-i32-le b 12) :damping-permille (wros-read-i32-le b 16) :torque-overlay-mnm (wros-read-i32-le b 20))))
      (when (kuka-fri-joint-torque-cmd-validate r) r))))
;; Record KukaRsiCartesianCmd: KUKA RSI Cartesian correction and KRC IO output command
(defstruct kuka-rsi-cartesian-cmd (rsi-frame-id 42) (dx-um 1200) (dy-um -500) (dz-um 800) (krc-dout-mask 1))
(defun kuka-rsi-cartesian-cmd-validate (r)
  (and (kuka-rsi-cartesian-cmd-p r) (let ((v (kuka-rsi-cartesian-cmd-rsi-frame-id r))) (and (integerp v) (<= 1 v 99999))) (let ((v (kuka-rsi-cartesian-cmd-dx-um r))) (and (integerp v) (<= -50000 v 50000))) (let ((v (kuka-rsi-cartesian-cmd-dy-um r))) (and (integerp v) (<= -50000 v 50000))) (let ((v (kuka-rsi-cartesian-cmd-dz-um r))) (and (integerp v) (<= -50000 v 50000))) (let ((v (kuka-rsi-cartesian-cmd-krc-dout-mask r))) (and (integerp v) (<= 0 v 255)))))
(defun kuka-rsi-cartesian-cmd-encode (r)
  (when (kuka-rsi-cartesian-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464996099)
      (wros-write-i32-le out 4 (kuka-rsi-cartesian-cmd-rsi-frame-id r))
      (wros-write-i32-le out 8 (kuka-rsi-cartesian-cmd-dx-um r))
      (wros-write-i32-le out 12 (kuka-rsi-cartesian-cmd-dy-um r))
      (wros-write-i32-le out 16 (kuka-rsi-cartesian-cmd-dz-um r))
      (wros-write-i32-le out 20 (kuka-rsi-cartesian-cmd-krc-dout-mask r))
      out)))
(defun kuka-rsi-cartesian-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464996099))
    (let ((r (make-kuka-rsi-cartesian-cmd :rsi-frame-id (wros-read-i32-le b 4) :dx-um (wros-read-i32-le b 8) :dy-um (wros-read-i32-le b 12) :dz-um (wros-read-i32-le b 16) :krc-dout-mask (wros-read-i32-le b 20))))
      (when (kuka-rsi-cartesian-cmd-validate r) r))))
;; Record KukaFriMonitorTelemetry: KUKA KssStatus, tracking quality, and measured joint torque telemetry
(defstruct kuka-fri-monitor-telemetry (session-state-code 4) (tracking-perf-pct 98) (meas-q-mrad 499) (ext-tau-mnm 650) (kss-drives-on-bit 1))
(defun kuka-fri-monitor-telemetry-validate (r)
  (and (kuka-fri-monitor-telemetry-p r) (let ((v (kuka-fri-monitor-telemetry-session-state-code r))) (and (integerp v) (<= 1 v 5))) (let ((v (kuka-fri-monitor-telemetry-tracking-perf-pct r))) (and (integerp v) (<= 0 v 100))) (let ((v (kuka-fri-monitor-telemetry-meas-q-mrad r))) (and (integerp v) (<= -2967 v 2967))) (let ((v (kuka-fri-monitor-telemetry-ext-tau-mnm r))) (and (integerp v) (<= -176000 v 176000))) (let ((v (kuka-fri-monitor-telemetry-kss-drives-on-bit r))) (and (integerp v) (<= 0 v 1)))))
(defun kuka-fri-monitor-telemetry-encode (r)
  (when (kuka-fri-monitor-telemetry-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464996100)
      (wros-write-i32-le out 4 (kuka-fri-monitor-telemetry-session-state-code r))
      (wros-write-i32-le out 8 (kuka-fri-monitor-telemetry-tracking-perf-pct r))
      (wros-write-i32-le out 12 (kuka-fri-monitor-telemetry-meas-q-mrad r))
      (wros-write-i32-le out 16 (kuka-fri-monitor-telemetry-ext-tau-mnm r))
      (wros-write-i32-le out 20 (kuka-fri-monitor-telemetry-kss-drives-on-bit r))
      out)))
(defun kuka-fri-monitor-telemetry-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464996100))
    (let ((r (make-kuka-fri-monitor-telemetry :session-state-code (wros-read-i32-le b 4) :tracking-perf-pct (wros-read-i32-le b 8) :meas-q-mrad (wros-read-i32-le b 12) :ext-tau-mnm (wros-read-i32-le b 16) :kss-drives-on-bit (wros-read-i32-le b 20))))
      (when (kuka-fri-monitor-telemetry-validate r) r))))
;; Subsystem KukaFriSessionClient: KUKA::FRI::ClientApplication / kuka_drivers::KssController
(defstruct kuka-fri-session-client client (next-seq 1))
(defun kuka-fri-session-client-configure-fri-session-mode (s cmd)
  (let ((wire (kuka-fri-session-mode-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (kuka-fri-session-client-next-seq s))) (incf (kuka-fri-session-client-next-seq s)) (robot-submit-command-seq (kuka-fri-session-client-client s) seq wire)))))
;; Subsystem KukaFriJointOverlayClient: KUKA::FRI::LBRCommand::setJointPosition / setTorque
(defstruct kuka-fri-joint-overlay-client client (next-seq 1))
(defun kuka-fri-joint-overlay-client-send-fri-joint-impedance-cmd (s cmd)
  (let ((wire (kuka-fri-joint-torque-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (kuka-fri-joint-overlay-client-next-seq s))) (incf (kuka-fri-joint-overlay-client-next-seq s)) (robot-submit-command-seq (kuka-fri-joint-overlay-client-client s) seq wire)))))
;; Subsystem KukaRsiCartesianIoClient: kuka_drivers::RsiDriver / KRL IO
(defstruct kuka-rsi-cartesian-io-client client (next-seq 1))
(defun kuka-rsi-cartesian-io-client-send-rsi-cartesian-corr (s cmd)
  (let ((wire (kuka-rsi-cartesian-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (kuka-rsi-cartesian-io-client-next-seq s))) (incf (kuka-rsi-cartesian-io-client-next-seq s)) (robot-submit-command-seq (kuka-rsi-cartesian-io-client-client s) seq wire)))))
;; Subsystem KukaFriMonitorClient: kuka_driver_interfaces::msg::KssStatus / LBRState
(defstruct kuka-fri-monitor-client client (next-seq 1))
(defun kuka-fri-monitor-client-read-kss-and-fri-telemetry (s cmd)
  (let ((wire (kuka-fri-monitor-telemetry-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (kuka-fri-monitor-client-next-seq s))) (incf (kuka-fri-monitor-client-next-seq s)) (robot-submit-feedback-seq (kuka-fri-monitor-client-client s) seq wire)))))
(defparameter *mujoco-submit-bytes* 288)
(defparameter *mujoco-result-bytes* 40)
(defparameter *mujoco-status-out-of-range* 13)
(defparameter *mujoco-nq* 7)
(defparameter *mujoco-nv* 7)
(defparameter *mujoco-nu* 7)
(defparameter *mujoco-direct-steps* 128)
(defparameter *native-method-chunks*
  (list
    ",kuka.fri.CartesianVector,kuka.fri.ConnectionInfo,kuka.fri.FRICommandMessage,kuka.fri.FRIMonitoringMessage,kuka.fri.FriIOValue,kuka.fri.JointValues,kuka.fri.MessageCommandData,kuka.fri.MessageHeader,kuka.fri.MessageIpoData,kuka.fri.MessageMonitorData,kuka.fri.QuaternionTransformation,kuka.fri.RedundancyInformation,kuka.fri.RobotInfo,kuka.fri.TimeStamp,kuka/fri_wire/FRICommandMessage,kuka/fri_wire/FRIMonitoringMessage,kuka::fri::ClientApplication::connect,kuka::fri::ClientApplication::step,kuka::fri::ClientApplication::disconnect,kuka::fri::LBRClient::waitForCommand,kuka::fri::LBRClient::command,kuka::fri::LBRClient::monitor,kuka::fri::LBRState::getMeasuredJointPosition,kuka::fri::LBRCommand::setJointPosition,"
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
