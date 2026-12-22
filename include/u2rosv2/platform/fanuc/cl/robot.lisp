;; Complete Common Lisp (SBCL) robot bindings, ObservationRecord, DriverEnvelope, and RobotClient for fanuc.
(unless (find-package :uwrosv2-obs) (load "uwrosv2/platform/fanuc/observation.lisp" :verbose nil :print nil))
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
           :*fanuc-rmi-connect*
           :*fanuc-rmi-init*
           :*fanuc-stream-start*
           :*fanuc-stream-stop*
           :*fanuc-motion-joint*
           :*fanuc-motion-cartesian*
           :*fanuc-do-on*
           :*fanuc-safety-normal*
           :fanuc-rmi-mode-cmd :make-fanuc-rmi-mode-cmd :fanuc-rmi-mode-cmd-validate :fanuc-rmi-mode-cmd-encode :fanuc-rmi-mode-cmd-decode
           :fanuc-stream-joint-cmd :make-fanuc-stream-joint-cmd :fanuc-stream-joint-cmd-validate :fanuc-stream-joint-cmd-encode :fanuc-stream-joint-cmd-decode
           :fanuc-tool-io-reg-cmd :make-fanuc-tool-io-reg-cmd :fanuc-tool-io-reg-cmd-validate :fanuc-tool-io-reg-cmd-encode :fanuc-tool-io-reg-cmd-decode
           :fanuc-stream-status-telemetry :make-fanuc-stream-status-telemetry :fanuc-stream-status-telemetry-validate :fanuc-stream-status-telemetry-encode :fanuc-stream-status-telemetry-decode
           :make-fanuc-rmi-controller-client :fanuc-rmi-controller-client-initialize-rmi-and-start-stream
           :make-fanuc-stream-motion-client :fanuc-stream-motion-client-send-stream-joint-command
           :make-fanuc-tool-io-register-client :fanuc-tool-io-register-client-write-register-or-dout
           :make-fanuc-stream-status-client :fanuc-stream-status-client-read-force-and-stream-status
           :*mujoco-submit-bytes* :*mujoco-result-bytes* :*mujoco-status-out-of-range*
           :*mujoco-nq* :*mujoco-nv* :*mujoco-nu* :*mujoco-direct-steps*
           :has-native-method :has-native-group
           :mujoco-admit-target-mrad :mujoco-compute-pd-milli
           :mujoco-encode-driver-submit :mujoco-decode-driver-result
           ))
(in-package :uwrosv2-robot)
(defparameter *extension-module* "uwvm_ros_v2.platform_extension.fanuc.v1")
(defparameter *default-version* 132352)
(defparameter *default-profile-id* 1130163310)
(defparameter *has-profile* t)
(defparameter *has-rt* nil)
(defparameter *profile-count* 28)
(defparameter *wire-type-count* 151)
(defparameter *official-record-count* 151)
(defparameter *official-constant-count* 102)
(defparameter *route-count* 1274)
(defparameter *route-sample-count* 16)
(defparameter *feedback-route-count* 449)
(defparameter *command-route-count* 825)
(defparameter *rt-op-count* 0)
(defparameter *native-method-count* 65)
(defparameter *operations*
  '(
    "fanuc.version" "fanuc.profile" "fanuc.wire.decode" "fanuc.wire.encode"
    "fanuc.feedback.submit" "fanuc.feedback.take" "fanuc.command.submit" "fanuc.command.result"
  ))
(defparameter *profiles*
  '(
    ("PROFILE_GROOVY_0_1_0" . 2064046720) ("PROFILE_HUMBLE_1_0_0" . 2366703953) ("PROFILE_HUMBLE_1_0_1" . 2349926334) ("PROFILE_HUMBLE_1_0_2" . 2333148715)
    ("PROFILE_HUMBLE_1_0_3" . 2316371096) ("PROFILE_HUMBLE_1_0_4" . 2433814429) ("PROFILE_HUMBLE_1_1_0" . 640984170) ("PROFILE_HUMBLE_1_1_1" . 657761789)
    ("PROFILE_HUMBLE_1_2_0" . 3793898267) ("PROFILE_HUMBLE_1_2_1" . 3777120648) ("PROFILE_HUMBLE_1_2_2" . 3827453505) ("PROFILE_HUMBLE_1_2_3" . 3810675886)
    ("PROFILE_HUMBLE_1_3_0" . 2068178484) ("PROFILE_HUMBLE_1_4_0" . 1633839325) ("PROFILE_HUMBLE_1_5_0" . 1508325206) ("PROFILE_HUMBLE_1_6_0" . 3066256519)
    ("PROFILE_HUMBLE_1_7_0" . 2956307872) ("PROFILE_HYDRO_0_3_2" . 835905910) ("PROFILE_INDIGO_0_5_0" . 159277864) ("PROFILE_JAZZY_2_0_0" . 1436092777)
    ("PROFILE_JAZZY_2_1_0" . 4005340290) ("PROFILE_JAZZY_2_2_0" . 2878852563) ("PROFILE_JAZZY_2_3_0" . 3290222252) ("PROFILE_JAZZY_2_4_0" . 708451029)
    ("PROFILE_JAZZY_2_5_0" . 1130163310) ("PROFILE_KINETIC_0_5_1" . 2777073044) ("PROFILE_MELODIC_0_5_1" . 2169937686) ("PROFILE_NOETIC_0_6_0" . 1779330961)
  ))
(defparameter *wire-types*
  '(
    ("WIRE_TYPE_FANUC_MSGS_MSG_NUMREGCMD" . 7549850) ("WIRE_TYPE_FANUC_STREAM_MSG_STOPPACKET" . 4217298) ("WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADVALUE_RESPONSE" . 76365647) ("WIRE_TYPE_RMI_MSGS_SRV_ADDMOTIONINSTRUCTION_RESPONSE" . 91557056)
    ("WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADCOMP_RESPONSE" . 98146261) ("WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS" . 120001644) ("WIRE_TYPE_STD_MSGS_MSG_INT32" . 122833988) ("WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADID_REQUEST" . 128706345)
    ("WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADVALUE_REQUEST" . 188206925) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT" . 190631043) ("WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADVALUE_RESPONSE" . 203924403) ("WIRE_TYPE_FANUC_STREAM_MSG_CONTROLLERCAPABILITYPACKET" . 309950424)
    ("WIRE_TYPE_FANUC_MSGS_MSG_FORCESENSOR" . 327343621) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3" . 330273489) ("WIRE_TYPE_FANUC_STREAM_MSG_THRESHOLDPACKET" . 360963097) ("WIRE_TYPE_FANUC_MSGS_SRV_CFGFORCESENSOR_RESPONSE" . 364947643)
    ("WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE" . 444847766) ("WIRE_TYPE_FANUC_MSGS_SRV_GETUTOOLDATA_REQUEST" . 468073363) ("WIRE_TYPE_FANUC_MSGS_SRV_GETNUMREG_REQUEST" . 510452556) ("WIRE_TYPE_RMI_MSGS_SRV_ADDWAITDIN_REQUEST" . 555678950)
    ("WIRE_TYPE_FANUC_MSGS_SRV_SETBOOLIO_REQUEST" . 597069742) ("WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADCOMP_REQUEST" . 597920491) ("WIRE_TYPE_FANUC_MSGS_SRV_SETANALOGIO_RESPONSE" . 610618826) ("WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIOSTATE" . 629255185)
    ("WIRE_TYPE_FANUC_MSGS_MSG_NUMREGSTATE" . 629370855) ("WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEUTOOL_RESPONSE" . 657640201) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE" . 674125851) ("WIRE_TYPE_FANUC_MSGS_SRV_GETANALOGIO_REQUEST" . 694009218)
    ("WIRE_TYPE_FANUC_MSGS_MSG_ROBOTSTATUSEXT" . 726096617) ("WIRE_TYPE_FANUC_MSGS_SRV_SETPOSREG_RESPONSE" . 759866790) ("WIRE_TYPE_FANUC_MSGS_SRV_GETANALOGIO_RESPONSE" . 828454894) ("WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE" . 856739846)
    ("WIRE_TYPE_FANUC_MSGS_MSG_CONNECTIONSTATUS" . 874311890) ("WIRE_TYPE_FANUC_MSGS_SRV_CFGFORCESENSOR_REQUEST" . 881556581) ("WIRE_TYPE_FANUC_MSGS_SRV_SETNUMREG_RESPONSE" . 950062172) ("WIRE_TYPE_RMI_MSGS_MSG_COMMANDOPTIONS" . 1010178396)
    ("WIRE_TYPE_STD_MSGS_MSG_HEADER" . 1051438685) ("WIRE_TYPE_RMI_MSGS_SRV_ADDSETUTOOL_REQUEST" . 1059825103) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST" . 1082430533) ("WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE" . 1127843338)
    ("WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEUTOOL_RESPONSE" . 1146895861) ("WIRE_TYPE_FANUC_MSGS_SRV_RESET_REQUEST" . 1218254545) ("WIRE_TYPE_FANUC_STREAM_MSG_STARTPACKET" . 1218665202) ("WIRE_TYPE_RMI_MSGS_MSG_CALLPARAM" . 1258377254)
    ("WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY" . 1303890382) ("WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE" . 1385888647) ("WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEDATA_RESPONSE" . 1393132770) ("WIRE_TYPE_FANUC_MSGS_MSG_IOCMD" . 1454616436)
    ("WIRE_TYPE_FANUC_MSGS_SRV_SETGROUPIO_RESPONSE" . 1466235283) ("WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY" . 1468727807) ("WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEDATA_REQUEST" . 1480773790) ("WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADCOMP_REQUEST" . 1489170575)
    ("WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADCOMP_RESPONSE" . 1491160425) ("WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEUTOOL_REQUEST" . 1600041227) ("WIRE_TYPE_RMI_MSGS_SRV_ADDCALL_RESPONSE" . 1699882006) ("WIRE_TYPE_RMI_MSGS_MSG_JOINT" . 1711735479)
    ("WIRE_TYPE_RMI_MSGS_SRV_ADDSETUFRAME_RESPONSE" . 1728292410) ("WIRE_TYPE_FANUC_MSGS_MSG_NUMREG" . 1748400066) ("WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADID_RESPONSE" . 1772975811) ("WIRE_TYPE_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS" . 1776930149)
    ("WIRE_TYPE_FANUC_MSGS_MSG_BOOLIO" . 1798212948) ("WIRE_TYPE_FANUC_MSGS_SRV_SETGROUPIO_REQUEST" . 1819070637) ("WIRE_TYPE_FANUC_STREAM_MSG_ROBOTSTATUSPACKET" . 1831910208) ("WIRE_TYPE_RMI_MSGS_SRV_ADDMOTIONINSTRUCTION_REQUEST" . 1904241964)
    ("WIRE_TYPE_FANUC_MSGS_SRV_GETUTOOLDATA_RESPONSE" . 1970869057) ("WIRE_TYPE_FANUC_MSGS_SRV_READERROR_RESPONSE" . 1992671492) ("WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION" . 2007778622) ("WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEDATA_RESPONSE" . 2054636750)
    ("WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT" . 2062206021) ("WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEDATA_REQUEST" . 2066363106) ("WIRE_TYPE_FANUC_MSGS_SRV_SETNUMREG_REQUEST" . 2076120976) ("WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION" . 2076999440)
    ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST" . 2078656193) ("WIRE_TYPE_FANUC_MSGS_MSG_IOTYPE" . 2148974604) ("WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY" . 2170580265) ("WIRE_TYPE_FANUC_MSGS_MSG_ROBOTSTATUS" . 2192752418)
    ("WIRE_TYPE_FANUC_STREAM_MSG_ROBOTTHRESHOLDPACKET" . 2193604909) ("WIRE_TYPE_FANUC_MSGS_SRV_SETUTOOLDATA_REQUEST" . 2215336735) ("WIRE_TYPE_FANUC_MSGS_SRV_GETTCPSPEED_REQUEST" . 2216444508) ("WIRE_TYPE_FANUC_MSGS_SRV_READERROR_REQUEST" . 2220681192)
    ("WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH" . 2294980202) ("WIRE_TYPE_RMI_MSGS_SRV_ADDCALL_REQUEST" . 2320868730) ("WIRE_TYPE_FANUC_MSGS_SRV_SETPOSREG_REQUEST" . 2372619850) ("WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADVALUE_REQUEST" . 2419850257)
    ("WIRE_TYPE_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_RESPONSE" . 2427441892) ("WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST" . 2478991880) ("WIRE_TYPE_FANUC_MSGS_MSG_COLLABORATIVESPEEDSCALING" . 2498559081) ("WIRE_TYPE_RMI_MSGS_SRV_ADDSETPAYLOAD_RESPONSE" . 2561557520)
    ("WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADID_RESPONSE" . 2623665687) ("WIRE_TYPE_RMI_MSGS_SRV_ADDWAITDIN_RESPONSE" . 2662755642) ("WIRE_TYPE_FANUC_MSGS_SRV_GETTCPSPEED_RESPONSE" . 2692536560) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL" . 2709551861)
    ("WIRE_TYPE_FANUC_MSGS_SRV_GETBOOLIO_RESPONSE" . 2726697022) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST" . 2728878210) ("WIRE_TYPE_RMI_MSGS_SRV_ADDSETPAYLOAD_REQUEST" . 2738983420) ("WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME" . 2749373673)
    ("WIRE_TYPE_FANUC_MSGS_MSG_IOSTATE" . 2750721497) ("WIRE_TYPE_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST" . 2790603592) ("WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE" . 2793640100) ("WIRE_TYPE_RMI_MSGS_SRV_ADDSETUTOOL_RESPONSE" . 2796348693)
    ("WIRE_TYPE_RMI_MSGS_SRV_ADDSETUFRAME_REQUEST" . 2802089958) ("WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE" . 2818941008) ("WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEUTOOL_REQUEST" . 2821907503) ("WIRE_TYPE_RMI_MSGS_MSG_COMMAND" . 2832082930)
    ("WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED" . 2868157576) ("WIRE_TYPE_FANUC_MSGS_SRV_SETUTOOLDATA_RESPONSE" . 2891020581) ("WIRE_TYPE_RMI_MSGS_MSG_CARTESIAN" . 2917943325) ("WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONFIGRESULTPACKET" . 2918260762)
    ("WIRE_TYPE_RMI_MSGS_MSG_SPEEDTYPE" . 2926392392) ("WIRE_TYPE_FANUC_MSGS_SRV_SETGENOVERRIDE_RESPONSE" . 2969017396) ("WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST" . 2975255862) ("WIRE_TYPE_RMI_MSGS_SRV_CALLCOMMAND_RESPONSE" . 2982272796)
    ("WIRE_TYPE_FANUC_MSGS_SRV_GETPOSREG_RESPONSE" . 3013927690) ("WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIO" . 3018025292) ("WIRE_TYPE_FANUC_MSGS_SRV_GETGROUPIO_RESPONSE" . 3035031639) ("WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT" . 3073711352)
    ("WIRE_TYPE_FANUC_STREAM_MSG_COMMANDPACKET" . 3181249567) ("WIRE_TYPE_RMI_MSGS_MSG_MOTIONTYPE" . 3206014239) ("WIRE_TYPE_RMI_MSGS_MSG_TERMTYPE" . 3258959983) ("WIRE_TYPE_FANUC_MSGS_MSG_FRAME" . 3415778373)
    ("WIRE_TYPE_FANUC_MSGS_SRV_RESET_RESPONSE" . 3450461199) ("WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONFIGPACKET" . 3467115303) ("WIRE_TYPE_FANUC_STREAM_MSG_CONTROLLERCAPABILITYRESULTPACKET" . 3473914469) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE" . 3490289368)
    ("WIRE_TYPE_FANUC_MSGS_SRV_SETGENOVERRIDE_REQUEST" . 3513960664) ("WIRE_TYPE_RMI_MSGS_SRV_ADDWAITTIME_REQUEST" . 3524519714) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION" . 3542516987) ("WIRE_TYPE_RMI_MSGS_MSG_REPRESENTATION" . 3581477712)
    ("WIRE_TYPE_FANUC_MSGS_SRV_SETBOOLIO_RESPONSE" . 3584878322) ("WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO" . 3610239674) ("WIRE_TYPE_FANUC_MSGS_SRV_GETNUMREG_RESPONSE" . 3622615904) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM" . 3634546013)
    ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE" . 3637406015) ("WIRE_TYPE_RMI_MSGS_SRV_CALLCOMMAND_REQUEST" . 3685928272) ("WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY" . 3690838273) ("WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT" . 3732943991)
    ("WIRE_TYPE_FANUC_MSGS_SRV_GETCARTESIANPOSITION_REQUEST" . 3840958099) ("WIRE_TYPE_FANUC_MSGS_MSG_RMISTATUS" . 3864657474) ("WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADID_REQUEST" . 3964687389) ("WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONTROLCONFIG" . 3987074524)
    ("WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID" . 4013926049) ("WIRE_TYPE_FANUC_MSGS_SRV_GETBOOLIO_REQUEST" . 4022790034) ("WIRE_TYPE_FANUC_MSGS_SRV_GETCARTESIANPOSITION_RESPONSE" . 4033752129) ("WIRE_TYPE_FANUC_MSGS_SRV_SETANALOGIO_REQUEST" . 4063221494)
    ("WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIOCMD" . 4066166876) ("WIRE_TYPE_FANUC_MSGS_SRV_GETPOSREG_REQUEST" . 4077657142) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK" . 4103457345) ("WIRE_TYPE_FANUC_MSGS_SRV_GETGROUPIO_REQUEST" . 4130791273)
    ("WIRE_TYPE_FANUC_STREAM_MSG_FORCESENSORCONFIGPACKET" . 4133314337) ("WIRE_TYPE_RMI_MSGS_SRV_ADDWAITTIME_RESPONSE" . 4226210830) ("WIRE_TYPE_FANUC_STREAM_MSG_V3ROBOTSTATUSPACKET" . 4271244445)
  ))
(defparameter *official-constants*
  '(
    ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED" . 6) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED" . 1) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED" . 5) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING" . 3)
    ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING" . 2) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED" . 4) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN" . 0) ("CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED" . 3)
    ("CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE" . 0) ("CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED" . 1) ("CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID" . 2) ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED" . -5)
    ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL" . -1) ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS" . -2) ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP" . -3) ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED" . -4)
    ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL" . 0) ("CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION" . 5) ("CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION" . 4) ("CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS" . 1)
    ("CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS" . 2) ("CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS" . 3) ("CONST_FANUC_MSGS_MSG_IOTYPE_AI" . "AI") ("CONST_FANUC_MSGS_MSG_IOTYPE_AO" . "AO")
    ("CONST_FANUC_MSGS_MSG_IOTYPE_DI" . "DI") ("CONST_FANUC_MSGS_MSG_IOTYPE_DO" . "DO") ("CONST_FANUC_MSGS_MSG_IOTYPE_F" . "F") ("CONST_FANUC_MSGS_MSG_IOTYPE_GI" . "GI")
    ("CONST_FANUC_MSGS_MSG_IOTYPE_GO" . "GO") ("CONST_FANUC_MSGS_MSG_IOTYPE_M" . "M") ("CONST_FANUC_MSGS_MSG_IOTYPE_RI" . "RI") ("CONST_FANUC_MSGS_MSG_IOTYPE_RO" . "RO")
    ("CONST_FANUC_MSGS_MSG_IOTYPE_SI" . "SI") ("CONST_FANUC_MSGS_MSG_IOTYPE_SO" . "SO") ("CONST_FANUC_MSGS_MSG_IOTYPE_UI" . "UI") ("CONST_FANUC_MSGS_MSG_IOTYPE_UO" . "UO")
    ("CONST_FANUC_MSGS_MSG_IOTYPE_WI" . "WI") ("CONST_FANUC_MSGS_MSG_IOTYPE_WO" . "WO") ("CONST_FANUC_MSGS_MSG_IOTYPE_WSI" . "WSI") ("CONST_FANUC_MSGS_MSG_IOTYPE_WSO" . "WSO")
    ("CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_DSBL" . 3) ("CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_ESCP" . 4) ("CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_NONE" . 0) ("CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_SAFE" . 1)
    ("CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_STOP" . 2) ("CONST_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST_START" . 1) ("CONST_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST_STOP" . 0) ("CONST_RMI_MSGS_MSG_CALLPARAM_AR" . "AR")
    ("CONST_RMI_MSGS_MSG_CALLPARAM_FLOAT" . "FLOAT") ("CONST_RMI_MSGS_MSG_CALLPARAM_INT" . "INT") ("CONST_RMI_MSGS_MSG_CALLPARAM_INTEGER" . "INT") ("CONST_RMI_MSGS_MSG_CALLPARAM_P" . "P")
    ("CONST_RMI_MSGS_MSG_CALLPARAM_PR" . "PR") ("CONST_RMI_MSGS_MSG_CALLPARAM_R" . "R") ("CONST_RMI_MSGS_MSG_CALLPARAM_SR" . "SR") ("CONST_RMI_MSGS_MSG_CALLPARAM_STR" . "String")
    ("CONST_RMI_MSGS_MSG_CALLPARAM_STRING" . "String") ("CONST_RMI_MSGS_MSG_COMMAND_ABORT" . "ABORT") ("CONST_RMI_MSGS_MSG_COMMAND_INIT" . "INITIALIZE") ("CONST_RMI_MSGS_MSG_COMMAND_INITIAZLIE" . "INITIALIZE")
    ("CONST_RMI_MSGS_MSG_COMMAND_PAUSE" . "PAUSE") ("CONST_RMI_MSGS_MSG_COMMAND_RESUME" . "RESUME") ("CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_MSPIDN" . "MSPIDN") ("CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_MSPIUP" . "MSPIUP")
    ("CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_PSPIDN" . "PSPIDN") ("CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_PSPIUP" . "PSPIUP") ("CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_ZERODN" . "ZERODN") ("CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_ZEROUP" . "ZEROUP")
    ("CONST_RMI_MSGS_MSG_COMMANDOPTIONS_RTSA_OFF" . "OFF") ("CONST_RMI_MSGS_MSG_COMMANDOPTIONS_RTSA_ON" . "ON") ("CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_DB" . "DB") ("CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_TA" . "TA")
    ("CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_TB" . "TB") ("CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_DO" . 1) ("CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_DOUT" . 1) ("CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_RO" . 2)
    ("CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_ROUT" . 2) ("CONST_RMI_MSGS_MSG_MOTIONTYPE_C" . "C") ("CONST_RMI_MSGS_MSG_MOTIONTYPE_CIRCULAR" . "C") ("CONST_RMI_MSGS_MSG_MOTIONTYPE_J" . "J")
    ("CONST_RMI_MSGS_MSG_MOTIONTYPE_JOINT" . "J") ("CONST_RMI_MSGS_MSG_MOTIONTYPE_L" . "L") ("CONST_RMI_MSGS_MSG_MOTIONTYPE_LINEAR" . "L") ("CONST_RMI_MSGS_MSG_MOTIONTYPE_S" . "S")
    ("CONST_RMI_MSGS_MSG_MOTIONTYPE_SPLINE" . "S") ("CONST_RMI_MSGS_MSG_REPRESENTATION_C" . "CARTESIAN") ("CONST_RMI_MSGS_MSG_REPRESENTATION_CART" . "CARTESIAN") ("CONST_RMI_MSGS_MSG_REPRESENTATION_CARTESIAN" . "CARTESIAN")
    ("CONST_RMI_MSGS_MSG_REPRESENTATION_J" . "JOINT") ("CONST_RMI_MSGS_MSG_REPRESENTATION_JOINT" . "JOINT") ("CONST_RMI_MSGS_MSG_SPEEDTYPE_INCHMIN" . "InchMin") ("CONST_RMI_MSGS_MSG_SPEEDTYPE_MMSEC" . "mmSec")
    ("CONST_RMI_MSGS_MSG_SPEEDTYPE_MSEC" . "mSec") ("CONST_RMI_MSGS_MSG_SPEEDTYPE_PERCENT" . "Percent") ("CONST_RMI_MSGS_MSG_SPEEDTYPE_PERCENTAGE" . "Percent") ("CONST_RMI_MSGS_MSG_SPEEDTYPE_SEC" . "Time")
    ("CONST_RMI_MSGS_MSG_SPEEDTYPE_SECONDS" . "Time") ("CONST_RMI_MSGS_MSG_SPEEDTYPE_TIME" . "Time") ("CONST_RMI_MSGS_MSG_TERMTYPE_CD" . "CD") ("CONST_RMI_MSGS_MSG_TERMTYPE_CNT" . "CNT")
    ("CONST_RMI_MSGS_MSG_TERMTYPE_CR" . "CR") ("CONST_RMI_MSGS_MSG_TERMTYPE_FINE" . "FINE")
  ))
(defparameter *official-records*
  '(
    "action_msgs/msg/GoalInfo" "action_msgs/msg/GoalStatus" "action_msgs/msg/GoalStatusArray" "action_msgs/srv/CancelGoal_Request"
    "action_msgs/srv/CancelGoal_Response" "builtin_interfaces/msg/Duration" "builtin_interfaces/msg/Time" "control_msgs/action/FollowJointTrajectory_Feedback"
    "control_msgs/action/FollowJointTrajectory_FeedbackMessage" "control_msgs/action/FollowJointTrajectory_GetResult_Request" "control_msgs/action/FollowJointTrajectory_GetResult_Response" "control_msgs/action/FollowJointTrajectory_Goal"
    "control_msgs/action/FollowJointTrajectory_Result" "control_msgs/action/FollowJointTrajectory_SendGoal_Request" "control_msgs/action/FollowJointTrajectory_SendGoal_Response" "control_msgs/msg/JointComponentTolerance"
    "control_msgs/msg/JointTolerance" "control_msgs/msg/JointTrajectoryControllerState" "control_msgs/srv/QueryTrajectoryState_Request" "control_msgs/srv/QueryTrajectoryState_Response"
    "fanuc_msgs/msg/AnalogIO" "fanuc_msgs/msg/AnalogIOCmd" "fanuc_msgs/msg/AnalogIOState" "fanuc_msgs/msg/BoolIO"
    "fanuc_msgs/msg/CollaborativeSpeedScaling" "fanuc_msgs/msg/ConnectionStatus" "fanuc_msgs/msg/ForceSensor" "fanuc_msgs/msg/Frame"
    "fanuc_msgs/msg/IOCmd" "fanuc_msgs/msg/IOState" "fanuc_msgs/msg/IOType" "fanuc_msgs/msg/NumReg"
    "fanuc_msgs/msg/NumRegCmd" "fanuc_msgs/msg/NumRegState" "fanuc_msgs/msg/RMIStatus" "fanuc_msgs/msg/RobotStatus"
    "fanuc_msgs/msg/RobotStatusExt" "fanuc_msgs/srv/CfgForceSensor_Request" "fanuc_msgs/srv/CfgForceSensor_Response" "fanuc_msgs/srv/GetAnalogIO_Request"
    "fanuc_msgs/srv/GetAnalogIO_Response" "fanuc_msgs/srv/GetBoolIO_Request" "fanuc_msgs/srv/GetBoolIO_Response" "fanuc_msgs/srv/GetCartesianPosition_Request"
    "fanuc_msgs/srv/GetCartesianPosition_Response" "fanuc_msgs/srv/GetGroupIO_Request" "fanuc_msgs/srv/GetGroupIO_Response" "fanuc_msgs/srv/GetNumReg_Request"
    "fanuc_msgs/srv/GetNumReg_Response" "fanuc_msgs/srv/GetPayloadComp_Request" "fanuc_msgs/srv/GetPayloadComp_Response" "fanuc_msgs/srv/GetPayloadID_Request"
    "fanuc_msgs/srv/GetPayloadID_Response" "fanuc_msgs/srv/GetPayloadValue_Request" "fanuc_msgs/srv/GetPayloadValue_Response" "fanuc_msgs/srv/GetPosReg_Request"
    "fanuc_msgs/srv/GetPosReg_Response" "fanuc_msgs/srv/GetTCPSpeed_Request" "fanuc_msgs/srv/GetTCPSpeed_Response" "fanuc_msgs/srv/GetUFrameData_Request"
    "fanuc_msgs/srv/GetUFrameData_Response" "fanuc_msgs/srv/GetUFrameUTool_Request" "fanuc_msgs/srv/GetUFrameUTool_Response" "fanuc_msgs/srv/GetUToolData_Request"
    "fanuc_msgs/srv/GetUToolData_Response" "fanuc_msgs/srv/ReadError_Request" "fanuc_msgs/srv/ReadError_Response" "fanuc_msgs/srv/Reset_Request"
    "fanuc_msgs/srv/Reset_Response" "fanuc_msgs/srv/SetAnalogIO_Request" "fanuc_msgs/srv/SetAnalogIO_Response" "fanuc_msgs/srv/SetBoolIO_Request"
    "fanuc_msgs/srv/SetBoolIO_Response" "fanuc_msgs/srv/SetGenOverride_Request" "fanuc_msgs/srv/SetGenOverride_Response" "fanuc_msgs/srv/SetGroupIO_Request"
    "fanuc_msgs/srv/SetGroupIO_Response" "fanuc_msgs/srv/SetNumReg_Request" "fanuc_msgs/srv/SetNumReg_Response" "fanuc_msgs/srv/SetPayloadComp_Request"
    "fanuc_msgs/srv/SetPayloadComp_Response" "fanuc_msgs/srv/SetPayloadID_Request" "fanuc_msgs/srv/SetPayloadID_Response" "fanuc_msgs/srv/SetPayloadValue_Request"
    "fanuc_msgs/srv/SetPayloadValue_Response" "fanuc_msgs/srv/SetPosReg_Request" "fanuc_msgs/srv/SetPosReg_Response" "fanuc_msgs/srv/SetUFrameData_Request"
    "fanuc_msgs/srv/SetUFrameData_Response" "fanuc_msgs/srv/SetUFrameUTool_Request" "fanuc_msgs/srv/SetUFrameUTool_Response" "fanuc_msgs/srv/SetUToolData_Request"
    "fanuc_msgs/srv/SetUToolData_Response" "fanuc_msgs/srv/SwitchControlState_Request" "fanuc_msgs/srv/SwitchControlState_Response" "fanuc_stream/msg/CommandPacket"
    "fanuc_stream/msg/ControllerCapabilityPacket" "fanuc_stream/msg/ControllerCapabilityResultPacket" "fanuc_stream/msg/ForceSensorConfigPacket" "fanuc_stream/msg/GPIOConfigPacket"
    "fanuc_stream/msg/GPIOConfigResultPacket" "fanuc_stream/msg/GPIOControlConfig" "fanuc_stream/msg/RobotStatusPacket" "fanuc_stream/msg/RobotThresholdPacket"
    "fanuc_stream/msg/StartPacket" "fanuc_stream/msg/StopPacket" "fanuc_stream/msg/ThresholdPacket" "fanuc_stream/msg/V3RobotStatusPacket"
    "geometry_msgs/msg/Quaternion" "geometry_msgs/msg/Transform" "geometry_msgs/msg/Twist" "geometry_msgs/msg/Vector3"
    "geometry_msgs/msg/Wrench" "geometry_msgs/msg/WrenchStamped" "rmi_msgs/msg/CallParam" "rmi_msgs/msg/Cartesian"
    "rmi_msgs/msg/Command" "rmi_msgs/msg/CommandOptions" "rmi_msgs/msg/Joint" "rmi_msgs/msg/MotionInstructionOptions"
    "rmi_msgs/msg/MotionType" "rmi_msgs/msg/Representation" "rmi_msgs/msg/SpeedType" "rmi_msgs/msg/TermType"
    "rmi_msgs/srv/AddCall_Request" "rmi_msgs/srv/AddCall_Response" "rmi_msgs/srv/AddMotionInstruction_Request" "rmi_msgs/srv/AddMotionInstruction_Response"
    "rmi_msgs/srv/AddSetPayload_Request" "rmi_msgs/srv/AddSetPayload_Response" "rmi_msgs/srv/AddSetUFrame_Request" "rmi_msgs/srv/AddSetUFrame_Response"
    "rmi_msgs/srv/AddSetUTool_Request" "rmi_msgs/srv/AddSetUTool_Response" "rmi_msgs/srv/AddWaitDIN_Request" "rmi_msgs/srv/AddWaitDIN_Response"
    "rmi_msgs/srv/AddWaitTime_Request" "rmi_msgs/srv/AddWaitTime_Response" "rmi_msgs/srv/CallCommand_Request" "rmi_msgs/srv/CallCommand_Response"
    "sensor_msgs/msg/JointState" "std_msgs/msg/Float64MultiArray" "std_msgs/msg/Header" "std_msgs/msg/Int32"
    "std_msgs/msg/MultiArrayDimension" "std_msgs/msg/MultiArrayLayout" "trajectory_msgs/msg/JointTrajectory" "trajectory_msgs/msg/JointTrajectoryPoint"
    "trajectory_msgs/msg/MultiDOFJointTrajectory" "trajectory_msgs/msg/MultiDOFJointTrajectoryPoint" "unique_identifier_msgs/msg/UUID"
  ))
(defparameter *routes*
  '(
    "/feedback_states" "/joint_states" "/joint_trajectory_action/feedback" "/joint_trajectory_action/result"
    "/joint_trajectory_action/status" "/robot_status" "/fanuc_gpio_controller/get_analog_io" "/fanuc_gpio_controller/get_bool_io"
    "/fanuc_gpio_controller/get_group_io" "/fanuc_gpio_controller/get_num_reg" "/joint_trajectory_controller/follow_joint_trajectory/_action/get_result" "/joint_path_command"
    "/stop_motion" "/joint_path_command" "/joint_trajectory_action/cancel" "/joint_trajectory_action/goal"
  ))
(defparameter *rt-operations*
  '(
  ))
(defparameter *feedback-routes* '(
    "/feedback_states" "/joint_states" "/joint_trajectory_action/feedback" "/joint_trajectory_action/result"
    "/joint_trajectory_action/status" "/robot_status"
  ))
(defparameter *command-routes* '(
    "/fanuc_gpio_controller/get_analog_io" "/fanuc_gpio_controller/get_bool_io" "/fanuc_gpio_controller/get_group_io" "/fanuc_gpio_controller/get_num_reg"
    "/joint_trajectory_controller/follow_joint_trajectory/_action/get_result" "/joint_path_command" "/stop_motion" "/joint_trajectory_action/cancel"
    "/joint_trajectory_action/goal"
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
(defparameter *sample-frame* #(0 1 0 0 0 0 32 192 0 0 0 0 0 0 4 65 0 0 0 0 0 0 0 0 0 0 0 190 2 0 0 0))
(defparameter *record-fields*
  (list
   (list :force-x 0 0 4 4 nil #(0 0 32 192))
   (list :force-z 2 0 12 4 nil #(0 0 4 65))
   (list :moment-z 5 0 24 4 nil #(0 0 0 190))
   (list :fs-type 6 0 28 4 nil #(2 0 0 0))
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
      (funcall (robot-client-transport client) "fanuc.version")
      *default-version*))

(defun robot-profile (client)
  (if (not *has-profile*) 0
      (if (robot-client-transport client)
          (funcall (robot-client-transport client) "fanuc.profile")
          *default-profile-id*)))

(defun robot-encode-wire (client type-id payload &optional big-endian)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "fanuc.wire.encode" type-id big-endian (robot-client-memory-index client) payload)
      (values 0 (copy-seq payload))))

(defun robot-decode-wire (client type-id wire &optional rmw-buffer)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "fanuc.wire.decode" type-id rmw-buffer (robot-client-memory-index client) wire)
      (values 0 (copy-seq wire))))

(defun robot-feedback-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "fanuc.feedback.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-feedback-take (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "fanuc.feedback.take" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 #())))

(defun robot-command-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "fanuc.command.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-command-result (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "fanuc.command.result" (robot-client-capability client) (robot-client-memory-index client) req)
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
(defparameter *domain-control-hz* 125)
(defparameter *fanuc-rmi-connect* 1)
(defparameter *fanuc-rmi-init* 2)
(defparameter *fanuc-stream-start* 1)
(defparameter *fanuc-stream-stop* 2)
(defparameter *fanuc-motion-joint* 0)
(defparameter *fanuc-motion-cartesian* 1)
(defparameter *fanuc-do-on* 1)
(defparameter *fanuc-safety-normal* 0)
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
;; Record FanucRmiModeCmd: FANUC RMI Connect/Initialize and Stream Motion start packet
(defstruct fanuc-rmi-mode-cmd (rmi-op-code 2) (stream-mode-bit 1) (motion-group-idx 1) (speed-override-pct 60) (seq-sync-id 100))
(defun fanuc-rmi-mode-cmd-validate (r)
  (and (fanuc-rmi-mode-cmd-p r) (let ((v (fanuc-rmi-mode-cmd-rmi-op-code r))) (and (integerp v) (<= 0 v 5))) (let ((v (fanuc-rmi-mode-cmd-stream-mode-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (fanuc-rmi-mode-cmd-motion-group-idx r))) (and (integerp v) (<= 1 v 4))) (let ((v (fanuc-rmi-mode-cmd-speed-override-pct r))) (and (integerp v) (<= 1 v 100))) (let ((v (fanuc-rmi-mode-cmd-seq-sync-id r))) (and (integerp v) (<= 1 v 999999)))))
(defun fanuc-rmi-mode-cmd-encode (r)
  (when (fanuc-rmi-mode-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464994561)
      (wros-write-i32-le out 4 (fanuc-rmi-mode-cmd-rmi-op-code r))
      (wros-write-i32-le out 8 (fanuc-rmi-mode-cmd-stream-mode-bit r))
      (wros-write-i32-le out 12 (fanuc-rmi-mode-cmd-motion-group-idx r))
      (wros-write-i32-le out 16 (fanuc-rmi-mode-cmd-speed-override-pct r))
      (wros-write-i32-le out 20 (fanuc-rmi-mode-cmd-seq-sync-id r))
      out)))
(defun fanuc-rmi-mode-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464994561))
    (let ((r (make-fanuc-rmi-mode-cmd :rmi-op-code (wros-read-i32-le b 4) :stream-mode-bit (wros-read-i32-le b 8) :motion-group-idx (wros-read-i32-le b 12) :speed-override-pct (wros-read-i32-le b 16) :seq-sync-id (wros-read-i32-le b 20))))
      (when (fanuc-rmi-mode-cmd-validate r) r))))
;; Record FanucStreamJointCmd: 8ms (125Hz) FANUC Stream Motion joint angle packet
(defstruct fanuc-stream-joint-cmd (coord-select-code 0) (axis-index 1) (joint-cmd-mdeg 25000) (io-type-code 0) (last-packet-flag 0))
(defun fanuc-stream-joint-cmd-validate (r)
  (and (fanuc-stream-joint-cmd-p r) (let ((v (fanuc-stream-joint-cmd-coord-select-code r))) (and (integerp v) (<= 0 v 1))) (let ((v (fanuc-stream-joint-cmd-axis-index r))) (and (integerp v) (<= 0 v 5))) (let ((v (fanuc-stream-joint-cmd-joint-cmd-mdeg r))) (and (integerp v) (<= -360000 v 360000))) (let ((v (fanuc-stream-joint-cmd-io-type-code r))) (and (integerp v) (<= 0 v 4))) (let ((v (fanuc-stream-joint-cmd-last-packet-flag r))) (and (integerp v) (<= 0 v 1)))))
(defun fanuc-stream-joint-cmd-encode (r)
  (when (fanuc-stream-joint-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464994562)
      (wros-write-i32-le out 4 (fanuc-stream-joint-cmd-coord-select-code r))
      (wros-write-i32-le out 8 (fanuc-stream-joint-cmd-axis-index r))
      (wros-write-i32-le out 12 (fanuc-stream-joint-cmd-joint-cmd-mdeg r))
      (wros-write-i32-le out 16 (fanuc-stream-joint-cmd-io-type-code r))
      (wros-write-i32-le out 20 (fanuc-stream-joint-cmd-last-packet-flag r))
      out)))
(defun fanuc-stream-joint-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464994562))
    (let ((r (make-fanuc-stream-joint-cmd :coord-select-code (wros-read-i32-le b 4) :axis-index (wros-read-i32-le b 8) :joint-cmd-mdeg (wros-read-i32-le b 12) :io-type-code (wros-read-i32-le b 16) :last-packet-flag (wros-read-i32-le b 20))))
      (when (fanuc-stream-joint-cmd-validate r) r))))
;; Record FanucToolIoRegCmd: FANUC numeric register and Digital/Robot Output write
(defstruct fanuc-tool-io-reg-cmd (reg-kind-code 1) (port-index 10) (reg-int-val 250) (do-bit-val 1) (group-mask 1))
(defun fanuc-tool-io-reg-cmd-validate (r)
  (and (fanuc-tool-io-reg-cmd-p r) (let ((v (fanuc-tool-io-reg-cmd-reg-kind-code r))) (and (integerp v) (<= 0 v 3))) (let ((v (fanuc-tool-io-reg-cmd-port-index r))) (and (integerp v) (<= 1 v 512))) (let ((v (fanuc-tool-io-reg-cmd-reg-int-val r))) (and (integerp v) (<= -100000 v 100000))) (let ((v (fanuc-tool-io-reg-cmd-do-bit-val r))) (and (integerp v) (<= 0 v 1))) (let ((v (fanuc-tool-io-reg-cmd-group-mask r))) (and (integerp v) (<= 1 v 15)))))
(defun fanuc-tool-io-reg-cmd-encode (r)
  (when (fanuc-tool-io-reg-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464994563)
      (wros-write-i32-le out 4 (fanuc-tool-io-reg-cmd-reg-kind-code r))
      (wros-write-i32-le out 8 (fanuc-tool-io-reg-cmd-port-index r))
      (wros-write-i32-le out 12 (fanuc-tool-io-reg-cmd-reg-int-val r))
      (wros-write-i32-le out 16 (fanuc-tool-io-reg-cmd-do-bit-val r))
      (wros-write-i32-le out 20 (fanuc-tool-io-reg-cmd-group-mask r))
      out)))
(defun fanuc-tool-io-reg-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464994563))
    (let ((r (make-fanuc-tool-io-reg-cmd :reg-kind-code (wros-read-i32-le b 4) :port-index (wros-read-i32-le b 8) :reg-int-val (wros-read-i32-le b 12) :do-bit-val (wros-read-i32-le b 16) :group-mask (wros-read-i32-le b 20))))
      (when (fanuc-tool-io-reg-cmd-validate r) r))))
;; Record FanucStreamStatusTelemetry: FANUC ForceSensor, servo ready, and Stream Motion echo telemetry
(defstruct fanuc-stream-status-telemetry (stream-status-code 1) (servo-ready-bit 1) (meas-force-mn 4200) (meas-joint-mdeg 24980) (fault-code 0))
(defun fanuc-stream-status-telemetry-validate (r)
  (and (fanuc-stream-status-telemetry-p r) (let ((v (fanuc-stream-status-telemetry-stream-status-code r))) (and (integerp v) (<= 0 v 8))) (let ((v (fanuc-stream-status-telemetry-servo-ready-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (fanuc-stream-status-telemetry-meas-force-mn r))) (and (integerp v) (<= -500000 v 500000))) (let ((v (fanuc-stream-status-telemetry-meas-joint-mdeg r))) (and (integerp v) (<= -360000 v 360000))) (let ((v (fanuc-stream-status-telemetry-fault-code r))) (and (integerp v) (<= 0 v 99999)))))
(defun fanuc-stream-status-telemetry-encode (r)
  (when (fanuc-stream-status-telemetry-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464994564)
      (wros-write-i32-le out 4 (fanuc-stream-status-telemetry-stream-status-code r))
      (wros-write-i32-le out 8 (fanuc-stream-status-telemetry-servo-ready-bit r))
      (wros-write-i32-le out 12 (fanuc-stream-status-telemetry-meas-force-mn r))
      (wros-write-i32-le out 16 (fanuc-stream-status-telemetry-meas-joint-mdeg r))
      (wros-write-i32-le out 20 (fanuc-stream-status-telemetry-fault-code r))
      out)))
(defun fanuc-stream-status-telemetry-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464994564))
    (let ((r (make-fanuc-stream-status-telemetry :stream-status-code (wros-read-i32-le b 4) :servo-ready-bit (wros-read-i32-le b 8) :meas-force-mn (wros-read-i32-le b 12) :meas-joint-mdeg (wros-read-i32-le b 16) :fault-code (wros-read-i32-le b 20))))
      (when (fanuc-stream-status-telemetry-validate r) r))))
;; Subsystem FanucRmiControllerClient: FANUC::RMI::FRC_Initialize / StartStreamMotion
(defstruct fanuc-rmi-controller-client client (next-seq 1))
(defun fanuc-rmi-controller-client-initialize-rmi-and-start-stream (s cmd)
  (let ((wire (fanuc-rmi-mode-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (fanuc-rmi-controller-client-next-seq s))) (incf (fanuc-rmi-controller-client-next-seq s)) (robot-submit-command-seq (fanuc-rmi-controller-client-client s) seq wire)))))
;; Subsystem FanucStreamMotionClient: FANUC::StreamMotion::CommandPacket
(defstruct fanuc-stream-motion-client client (next-seq 1))
(defun fanuc-stream-motion-client-send-stream-joint-command (s cmd)
  (let ((wire (fanuc-stream-joint-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (fanuc-stream-motion-client-next-seq s))) (incf (fanuc-stream-motion-client-next-seq s)) (robot-submit-command-seq (fanuc-stream-motion-client-client s) seq wire)))))
;; Subsystem FanucToolIoRegisterClient: FANUC::RMI::FRC_WriteNumericRegister / WriteDOUT
(defstruct fanuc-tool-io-register-client client (next-seq 1))
(defun fanuc-tool-io-register-client-write-register-or-dout (s cmd)
  (let ((wire (fanuc-tool-io-reg-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (fanuc-tool-io-register-client-next-seq s))) (incf (fanuc-tool-io-register-client-next-seq s)) (robot-submit-command-seq (fanuc-tool-io-register-client-client s) seq wire)))))
;; Subsystem FanucStreamStatusClient: fanuc_msgs::msg::ForceSensor / StreamState
(defstruct fanuc-stream-status-client client (next-seq 1))
(defun fanuc-stream-status-client-read-force-and-stream-status (s cmd)
  (let ((wire (fanuc-stream-status-telemetry-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (fanuc-stream-status-client-next-seq s))) (incf (fanuc-stream-status-client-next-seq s)) (robot-submit-feedback-seq (fanuc-stream-status-client-client s) seq wire)))))
(defparameter *mujoco-submit-bytes* 288)
(defparameter *mujoco-result-bytes* 40)
(defparameter *mujoco-status-out-of-range* 13)
(defparameter *mujoco-nq* 6)
(defparameter *mujoco-nv* 6)
(defparameter *mujoco-nu* 6)
(defparameter *mujoco-direct-steps* 128)
(defparameter *native-method-chunks*
  (list
    ",fanuc_stream/msg/CommandPacket,fanuc_stream/msg/ControllerCapabilityPacket,fanuc_stream/msg/ControllerCapabilityResultPacket,fanuc_stream/msg/ForceSensorConfigPacket,fanuc_stream/msg/GPIOConfigPacket,fanuc_stream/msg/GPIOConfigResultPacket,fanuc_stream/msg/RobotStatusPacket,fanuc_stream/msg/RobotThresholdPacket,fanuc_stream/msg/StartPacket,fanuc_stream/msg/StopPacket,fanuc_stream/msg/ThresholdPacket,fanuc_stream/msg/V3RobotStatusPacket,action_msgs/srv/CancelGoal,control_msgs/action/FollowJointTrajectory_GetResult,control_msgs/action/FollowJointTrajectory_SendGoal,control_msgs/srv/QueryTrajectoryState,fanuc_msgs/srv/CfgForceSensor,fanuc_msgs/srv/GetAnalogIO,fanuc_msgs/srv/GetBoolIO,fanuc_msgs/srv/GetCartesianPosition,fanuc_msgs/srv/GetGroupIO,fanuc_msgs/srv/GetNumReg,fanuc_msgs/srv/GetPayloadComp,fanuc_msgs/srv/GetPayloadID,fanuc_msgs/srv/GetPayloadValue,fanuc_msgs/srv/GetPosReg,fanuc_msgs/srv/GetTCPSpeed,fanuc_msgs/srv/GetUFrameData,fanuc_msgs/srv/GetUFrameUTool,fanuc_msgs/srv/GetUToolData,fanuc_msgs/srv/ReadError,fanuc_msgs/srv/Reset,fanuc_msgs/srv/SetAnalogIO,fanuc_msgs/srv/SetBoolIO,fanuc_msgs/srv/SetGenOverride,fanuc_msgs/srv/SetGroupIO,fanuc_msgs/srv/SetNumReg,fanuc_msgs/srv/SetPayloadComp,fanuc_msgs/srv/SetPayloadID,fanuc_msgs/srv/SetPayloadValue,fanuc_msgs/srv/SetPosReg,fanuc_msgs/srv/SetUFrameData,fanuc_msgs/srv/SetUFrameUTool,fanuc_msgs/srv/SetUToolData,fanuc_msgs/srv/SwitchControlState,industrial_msgs/srv/CmdJointTrajectory,industrial_msgs/srv/GetRobotInfo,industrial_msgs/srv/SetDrivePower,industrial_msgs/srv/SetRemoteLoggerLevel,industrial_msgs/srv/StartMotion,industrial_msgs/srv/StopMotion,rmi_msgs/srv/AddCall,rmi_msgs/srv/AddMotionInstruction,rmi_msgs/srv/AddSetPayload,rmi_msgs/srv/AddSetUFrame,rmi_msgs/srv/AddSetUTool,rmi_msgs/srv/AddWaitDIN,"
    ",rmi_msgs/srv/AddWaitTime,rmi_msgs/srv/CallCommand,fanuc_rmi::Connect,fanuc_rmi::Initialize,fanuc_rmi::ReadJointAngles,fanuc_rmi::SetSpeedOverride,fanuc_rmi::Abort,fanuc_rmi::Reset,"
  ))
(defparameter *native-group-chunks*
  (list
    ",fanuc_stream,"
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
