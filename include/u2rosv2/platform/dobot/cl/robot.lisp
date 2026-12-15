;; Complete Common Lisp (SBCL) robot bindings, ObservationRecord, DriverEnvelope, and RobotClient for dobot.
(unless (find-package :uwrosv2-obs) (load "uwrosv2/platform/dobot/observation.lisp" :verbose nil :print nil))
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
           :*dobot-mode-init*
           :*dobot-mode-brake-open*
           :*dobot-mode-poweroff*
           :*dobot-mode-disabled*
           :*dobot-mode-enable*
           :*dobot-mode-running*
           :*dobot-mode-error*
           :*dobot-servoj-ready*
           :dobot-dashboard-mode-cmd :make-dobot-dashboard-mode-cmd :dobot-dashboard-mode-cmd-validate :dobot-dashboard-mode-cmd-encode :dobot-dashboard-mode-cmd-decode
           :dobot-mov-j-servo-cmd :make-dobot-mov-j-servo-cmd :dobot-mov-j-servo-cmd-validate :dobot-mov-j-servo-cmd-encode :dobot-mov-j-servo-cmd-decode
           :dobot-tool-io-cmd :make-dobot-tool-io-cmd :dobot-tool-io-cmd-validate :dobot-tool-io-cmd-encode :dobot-tool-io-cmd-decode
           :dobot-realtime-telemetry :make-dobot-realtime-telemetry :dobot-realtime-telemetry-validate :dobot-realtime-telemetry-encode :dobot-realtime-telemetry-decode
           :make-dobot-dashboard-client :dobot-dashboard-client-enable-and-clear-error
           :make-dobot-motion-move-client :dobot-motion-move-client-send-mov-j-or-servo-j
           :make-dobot-tool-io-gripper-client :dobot-tool-io-gripper-client-set-tool-digital-output
           :make-dobot-realtime-telemetry-client :dobot-realtime-telemetry-client-read-robot-status-packet
           :*mujoco-submit-bytes* :*mujoco-result-bytes* :*mujoco-status-out-of-range*
           :*mujoco-nq* :*mujoco-nv* :*mujoco-nu* :*mujoco-direct-steps*
           :has-native-method :has-native-group
           :mujoco-admit-target-mrad :mujoco-compute-pd-milli
           :mujoco-encode-driver-submit :mujoco-decode-driver-result
           ))
(in-package :uwrosv2-robot)
(defparameter *extension-module* "uwvm_ros_v2.platform_extension.dobot.v1")
(defparameter *default-version* 263685)
(defparameter *default-profile-id* 1184024337)
(defparameter *has-profile* t)
(defparameter *has-rt* nil)
(defparameter *profile-count* 14)
(defparameter *wire-type-count* 294)
(defparameter *official-record-count* 294)
(defparameter *official-constant-count* 40)
(defparameter *route-count* 1206)
(defparameter *route-sample-count* 16)
(defparameter *feedback-route-count* 72)
(defparameter *command-route-count* 1134)
(defparameter *rt-op-count* 0)
(defparameter *native-method-count* 16)
(defparameter *operations*
  '(
    "dobot.version" "dobot.profile" "dobot.wire.decode" "dobot.wire.encode"
    "dobot.feedback.submit" "dobot.feedback.take" "dobot.command.submit" "dobot.command.result"
  ))
(defparameter *profiles*
  '(
    ("PROFILE_ATOM_SDK_0_0_0" . 1904563625) ("PROFILE_ATOM_0_0_0" . 2995682040) ("PROFILE_M1PRO_1_0_0" . 2937013493) ("PROFILE_MAGICIAN_0_0_0" . 3043431004)
    ("PROFILE_MG400_1_0_0" . 1144540664) ("PROFILE_ROS1_V3_1_0_0" . 1268151081) ("PROFILE_ROS1_V4_1_0_0" . 2738483588) ("PROFILE_ROS2_V3_0_0_0" . 570730689)
    ("PROFILE_ROS2_V4_SDK_4_6_5" . 200654840) ("PROFILE_ROS2_V4_4_6_5" . 1184024337) ("PROFILE_TCP4_1_0_0" . 29948543) ("PROFILE_TCP6_V3_1_0_0" . 928681657)
    ("PROFILE_TCP6_V4_4_6_5" . 203463102) ("PROFILE_VISION_0_0_0" . 1097253777)
  ))
(defparameter *wire-types*
  '(
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_DO_REQUEST" . 9043073) ("WIRE_TYPE_SENSOR_MSGS_MSG_MULTIDOFJOINTSTATE" . 28441470) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNSCRIPT_REQUEST" . 32177694) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINREGS_REQUEST" . 48299780)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCE_RESPONSE" . 55283760) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOILS_RESPONSE" . 61836880) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_CIRCLE_REQUEST" . 63733464) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_DI_REQUEST" . 69891711)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTINT_REQUEST" . 78753926) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELJOINTMOVJ_REQUEST" . 80366653) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOJ_REQUEST" . 81295057) ("WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS" . 120001644)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCOILS_REQUEST" . 144369512) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_AI_REQUEST" . 172943906) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT" . 190631043) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_ARC_REQUEST" . 192690684)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOP_REQUEST" . 195063432) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVJ_RESPONSE" . 217152823) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTINT_RESPONSE" . 272336390) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_CONTINUE_RESPONSE" . 291894339)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_EMERGENCYSTOP_REQUEST" . 306691645) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJ_RESPONSE" . 307830680) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3" . 330273489) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCL_RESPONSE" . 335992133)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTPATH_RESPONSE" . 355208381) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLUSER_RESPONSE" . 378281934) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETPOSE_REQUEST" . 387314565) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETBACKDISTANCE_REQUEST" . 388774708)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETUSER_RESPONSE" . 407189145) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLTOOL_REQUEST" . 431419619) ("WIRE_TYPE_OBJECT_RECOGNITION_MSGS_MSG_OBJECTTYPE" . 457600839) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETMASS_REQUEST" . 477373489)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOJ_RESPONSE" . 522320911) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELL_RESPONSE" . 531008595) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJIO_REQUEST" . 539761604) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTFLOAT_RESPONSE" . 553559182)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_CP_RESPONSE" . 565522125) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_POWERON_RESPONSE" . 570664824) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETAO_RESPONSE" . 576706944) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFESKIN_REQUEST" . 595472316)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETANGLE_RESPONSE" . 596949737) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCOILS_RESPONSE" . 610203524) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SIXFORCEHOME_REQUEST" . 617552712) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERRORID_REQUEST" . 621259579)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLMODE_RESPONSE" . 622616391) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETTOOLDO_RESPONSE" . 631505717) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTBOOL_REQUEST" . 633691301) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTINT_REQUEST" . 654381005)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_ROBOTMODE_RESPONSE" . 660950545) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_USER_RESPONSE" . 669448377) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCURRENTCOMMANDID_REQUEST" . 673189959) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE" . 674125851)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTPATH_REQUEST" . 717149479) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFEWALLENABLE_REQUEST" . 724304046) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_AOINSTANT_RESPONSE" . 748835491) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVJ_REQUEST" . 749372105)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_PAUSE_REQUEST" . 788419742) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_BRAKECONTROL_REQUEST" . 791894204) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOL_RESPONSE" . 824773546) ("WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE" . 856739846)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPAYLOAD_RESPONSE" . 863656534) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLPOWER_RESPONSE" . 881352601) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOP_REQUEST" . 887424747) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLAI_REQUEST" . 897404920)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDOINSTANT_RESPONSE" . 898549084) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCJ_RESPONSE" . 970398271) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_TCPDASHBOARD_RESPONSE" . 1001678167) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCUSER_RESPONSE" . 1044055650)
    ("WIRE_TYPE_STD_MSGS_MSG_HEADER" . 1051438685) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCL_REQUEST" . 1053991615) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST" . 1082430533) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUPDEC_RESPONSE" . 1086332206)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINBITS_RESPONSE" . 1094423857) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUPDEC_REQUEST" . 1100001144) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCOFF_RESPONSE" . 1112379804) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDAMPING_REQUEST" . 1122697913)
    ("WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE" . 1127843338) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEFTSENSOR_RESPONSE" . 1157711681) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTFLOAT_REQUEST" . 1186745506) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETHOLDREGS_RESPONSE" . 1190505230)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL485_RESPONSE" . 1211896151) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTFLOAT_REQUEST" . 1215205333) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTINT_RESPONSE" . 1241001267) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELJOINTMOVJ_RESPONSE" . 1245612131)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSEKIN_RESPONSE" . 1249941950) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDI_RESPONSE" . 1262288411) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCREATE_REQUEST" . 1274269094) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETFCCOLLISION_REQUEST" . 1325792849)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCUSER_REQUEST" . 1336031518) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPDRAG_RESPONSE" . 1344260786) ("WIRE_TYPE_MOVEIT_MSGS_MSG_COLLISIONOBJECT" . 1358257962) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPDRAG_REQUEST" . 1378552686)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVEMODE_RESPONSE" . 1383486770) ("WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE" . 1385888647) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE" . 1403995258) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_TCPDASHBOARD_REQUEST" . 1440058985)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETHOLDREGS_REQUEST" . 1460091938) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINBITS_REQUEST" . 1465285635) ("WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY" . 1468727807) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVEJOG_REQUEST" . 1475307339)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SPEEDFACTOR_RESPONSE" . 1478768800) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUPDEC_REQUEST" . 1512921026) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUP_REQUEST" . 1520258264) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_AOINSTANT_REQUEST" . 1526631293)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_PAUSE_RESPONSE" . 1547325666) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLMODE_REQUEST" . 1567373401) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT" . 1571244019) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_DRAGSENSIVITY_RESPONSE" . 1574980082)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCFORCEMODE_RESPONSE" . 1584015239) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOILS_REQUEST" . 1602959164) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUP_RESPONSE" . 1613852214) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERRORID_RESPONSE" . 1656648377)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUPDEC_RESPONSE" . 1659579408) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTFLOAT_RESPONSE" . 1661069995) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32" . 1666071670) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUPDEC_RESPONSE" . 1674196052)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDO_REQUEST" . 1689337323) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETFCCOLLISION_RESPONSE" . 1691241103) ("WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTSTATE" . 1706268826) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_POSITIVEKIN_RESPONSE" . 1708474781)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJUSER_RESPONSE" . 1724298780) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL_REQUEST" . 1726949814) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCJ_REQUEST" . 1730998721) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCLOSE_REQUEST" . 1741538374)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETPOSE_RESPONSE" . 1765842779) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETSTARTPOSE_REQUEST" . 1766476325) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_BRAKECONTROL_RESPONSE" . 1767656144) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVLIO_RESPONSE" . 1768452774)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETSTIFFNESS_REQUEST" . 1816824210) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOINSTANT_REQUEST" . 1820942438) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELL_REQUEST" . 1884994413) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVC_RESPONSE" . 1909381618)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINREGS_RESPONSE" . 1938841576) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_CONTINUE_REQUEST" . 1952075933) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDO_RESPONSE" . 1990999323) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVL_REQUEST" . 2027839431)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENDRTOFFSET_RESPONSE" . 2048151568) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJIO_RESPONSE" . 2056258728) ("WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT" . 2062206021) ("WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION" . 2076999440)
    ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST" . 2078656193) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTRTOFFSET_RESPONSE" . 2097204487) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEROBOT_RESPONSE" . 2097344339) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTINT_RESPONSE" . 2115233882)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETHOLDREGS_REQUEST" . 2149806870) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_AI_RESPONSE" . 2160891150) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCLOSE_RESPONSE" . 2170570010) ("WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY" . 2170580265)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_POWERON_REQUEST" . 2172559764) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOP_RESPONSE" . 2197258601) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPAYLOAD_REQUEST" . 2212243130) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDI_REQUEST" . 2256213573)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_EMERGENCYSTOP_RESPONSE" . 2260270691) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENDRTOFFSET_REQUEST" . 2268780028) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUP_REQUEST" . 2285739546) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH" . 2294980202)
    ("WIRE_TYPE_DOBOT_MSGS_V4_MSG_TOOLVECTORACTUAL" . 2310183869) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVL_RESPONSE" . 2317326045) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETSTARTPOSE_RESPONSE" . 2321442939) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPOSTCOLLISIONMODE_RESPONSE" . 2330308279)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTINT_REQUEST" . 2338105386) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSESOLUTION_REQUEST" . 2338118335) ("WIRE_TYPE_SHAPE_MSGS_MSG_MESH" . 2377203833) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERROR_RESPONSE" . 2433970742)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSESOLUTION_RESPONSE" . 2442984773) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDOINSTANT_REQUEST" . 2449005200) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETTOOLDO_REQUEST" . 2450281071) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_RESETROBOT_RESPONSE" . 2494782935)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_CLEARERROR_REQUEST" . 2499307893) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_DRAGSENSIVITY_REQUEST" . 2499772590) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETWORKZONEENABLE_RESPONSE" . 2552830760) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSEKIN_REQUEST" . 2564378642)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETFORCE_RESPONSE" . 2564527705) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTBOOL_RESPONSE" . 2580312184) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELJ_REQUEST" . 2586170131) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERROR_REQUEST" . 2586184218)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTFLOAT_RESPONSE" . 2593188527) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTRTOFFSET_REQUEST" . 2639549209) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTDRAG_RESPONSE" . 2645227634) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPMOVEJOG_REQUEST" . 2658292627)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLTOOL_RESPONSE" . 2659155601) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUP_RESPONSE" . 2665834548) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLPOWER_REQUEST" . 2667727771) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVEMODE_REQUEST" . 2673534702)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEFTSENSOR_REQUEST" . 2704127891) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL" . 2709551861) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL_RESPONSE" . 2719163274) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST" . 2728878210)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_REQUESTCONTROL_REQUEST" . 2743120866) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUPDEC_REQUEST" . 2747402748) ("WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME" . 2749373673) ("WIRE_TYPE_MOVEIT_MSGS_MSG_ATTACHEDCOLLISIONOBJECT" . 2766414990)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOLLISIONLEVEL_REQUEST" . 2772469970) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETSTIFFNESS_RESPONSE" . 2780700222) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETBACKDISTANCE_RESPONSE" . 2806212504) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_CP_REQUEST" . 2808828535)
    ("WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE" . 2818941008) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUP_RESPONSE" . 2834269640) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETFORCE_REQUEST" . 2858169947) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SIXFORCEHOME_RESPONSE" . 2861265636)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_ARC_RESPONSE" . 2902768656) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETUSER_REQUEST" . 2943645851) ("WIRE_TYPE_MOVEIT_MSGS_MSG_DISPLAYTRAJECTORY" . 2960653970) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_DISABLEROBOT_REQUEST" . 2967690644)
    ("WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST" . 2975255862) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDEVIATION_RESPONSE" . 2980966252) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVESPEED_RESPONSE" . 3004001984) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELJ_RESPONSE" . 3012858305)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVEJOG_RESPONSE" . 3044920649) ("WIRE_TYPE_SHAPE_MSGS_MSG_MESHTRIANGLE" . 3059935537) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_POSITIVEKIN_REQUEST" . 3086772871) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNTO_REQUEST" . 3086855492)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCFORCEMODE_REQUEST" . 3123191449) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_CLEARERROR_RESPONSE" . 3138216395) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCELIMIT_RESPONSE" . 3163264105) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_DISABLEROBOT_RESPONSE" . 3180829560)
    ("WIRE_TYPE_SHAPE_MSGS_MSG_SOLIDPRIMITIVE" . 3186201064) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVESPEED_REQUEST" . 3201024812) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTBOOL_RESPONSE" . 3223095291) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTBOOL_RESPONSE" . 3242965471)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETANGLE_REQUEST" . 3244087147) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDO_RESPONSE" . 3245479529) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETAO_REQUEST" . 3248632812) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCOFF_REQUEST" . 3249660112)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCESPEEDLIMIT_RESPONSE" . 3251624470) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJTOOL_RESPONSE" . 3265482511) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJUSER_REQUEST" . 3267164752) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCTOOL_RESPONSE" . 3278885493)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDO_REQUEST" . 3281140549) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVC_REQUEST" . 3299913902) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLESAFESKIN_REQUEST" . 3302257723) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL485_REQUEST" . 3316298345)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFEWALLENABLE_RESPONSE" . 3320695282) ("WIRE_TYPE_DOBOT_MSGS_V4_MSG_ROBOTSTATUS" . 3359732348) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVLIO_REQUEST" . 3387583818) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCTOOL_REQUEST" . 3397373359)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVL_REQUEST" . 3452729374) ("WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTTRAJECTORY" . 3463828636) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_AO_RESPONSE" . 3474546060) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETMASS_RESPONSE" . 3488061935)
    ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE" . 3490289368) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCREATE_RESPONSE" . 3501400826) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON" . 3525738587) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJ_REQUEST" . 3526533940)
    ("WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION" . 3542516987) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEROBOT_REQUEST" . 3583421549) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETHOLDREGS_RESPONSE" . 3591787882) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCESPEEDLIMIT_REQUEST" . 3603617658)
    ("WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO" . 3610239674) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOINSTANT_RESPONSE" . 3610316730) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDEVIATION_REQUEST" . 3626445536) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM" . 3634546013)
    ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE" . 3637406015) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOP_RESPONSE" . 3640960548) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTBOOL_REQUEST" . 3648279700) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVL_RESPONSE" . 3669767010)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTFLOAT_REQUEST" . 3677599985) ("WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY" . 3690838273) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCCOLLISIONSWITCH_REQUEST" . 3723914641) ("WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT" . 3732943991)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_RESETROBOT_REQUEST" . 3761767401) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCCOLLISIONSWITCH_RESPONSE" . 3775785935) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTDRAG_REQUEST" . 3775997998) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLAI_RESPONSE" . 3779780052)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDAMPING_RESPONSE" . 3790544423) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTBOOL_REQUEST" . 3824995553) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNSCRIPT_RESPONSE" . 3871941986) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOLLISIONLEVEL_RESPONSE" . 3879407998)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_DO_RESPONSE" . 3880767487) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETWORKZONEENABLE_REQUEST" . 3956718404) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOL_REQUEST" . 3957377878) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_AO_REQUEST" . 3975267712)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCURRENTCOMMANDID_RESPONSE" . 4001919069) ("WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID" . 4013926049) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_USER_REQUEST" . 4029205819) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLESAFESKIN_RESPONSE" . 4062109113)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJTOOL_REQUEST" . 4063344593) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSRTUCREATE_RESPONSE" . 4069416757) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_CIRCLE_RESPONSE" . 4096859700) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSRTUCREATE_REQUEST" . 4100064879)
    ("WIRE_TYPE_SHAPE_MSGS_MSG_PLANE" . 4102875366) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK" . 4103457345) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPOSTCOLLISIONMODE_REQUEST" . 4138367817) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SPEEDFACTOR_REQUEST" . 4143945356)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPMOVEJOG_RESPONSE" . 4160936769) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNTO_RESPONSE" . 4185395496) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLUSER_REQUEST" . 4193700834) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_ROBOTMODE_REQUEST" . 4193882979)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCELIMIT_REQUEST" . 4204300267) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_REQUESTCONTROL_RESPONSE" . 4205074382) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUP_REQUEST" . 4212686692) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFESKIN_RESPONSE" . 4214013904)
    ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCE_REQUEST" . 4231576732) ("WIRE_TYPE_DOBOT_MSGS_V4_SRV_DI_RESPONSE" . 4249379589)
  ))
(defparameter *official-constants*
  '(
    ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED" . 6) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED" . 1) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED" . 5) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING" . 3)
    ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING" . 2) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED" . 4) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN" . 0) ("CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED" . 3)
    ("CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE" . 0) ("CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED" . 1) ("CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID" . 2) ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED" . -5)
    ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL" . -1) ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS" . -2) ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP" . -3) ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED" . -4)
    ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL" . 0) ("CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION" . 5) ("CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION" . 4) ("CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS" . 1)
    ("CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS" . 2) ("CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS" . 3) ("CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_ADD" . 0) ("CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_APPEND" . 2)
    ("CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_MOVE" . 3) ("CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_REMOVE" . 1) ("CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX" . 1) ("CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_X" . 0)
    ("CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_Y" . 1) ("CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_Z" . 2) ("CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE" . 4) ("CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE_HEIGHT" . 0)
    ("CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE_RADIUS" . 1) ("CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER" . 3) ("CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER_HEIGHT" . 0) ("CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER_RADIUS" . 1)
    ("CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_PRISM" . 5) ("CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_PRISM_HEIGHT" . 0) ("CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_SPHERE" . 2) ("CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_SPHERE_RADIUS" . 0)
  ))
(defparameter *official-records*
  '(
    "action_msgs/msg/GoalInfo" "action_msgs/msg/GoalStatus" "action_msgs/msg/GoalStatusArray" "action_msgs/srv/CancelGoal_Request"
    "action_msgs/srv/CancelGoal_Response" "builtin_interfaces/msg/Duration" "builtin_interfaces/msg/Time" "control_msgs/action/FollowJointTrajectory_Feedback"
    "control_msgs/action/FollowJointTrajectory_FeedbackMessage" "control_msgs/action/FollowJointTrajectory_GetResult_Request" "control_msgs/action/FollowJointTrajectory_GetResult_Response" "control_msgs/action/FollowJointTrajectory_Goal"
    "control_msgs/action/FollowJointTrajectory_Result" "control_msgs/action/FollowJointTrajectory_SendGoal_Request" "control_msgs/action/FollowJointTrajectory_SendGoal_Response" "control_msgs/msg/JointComponentTolerance"
    "control_msgs/msg/JointTolerance" "dobot_msgs_v4/msg/RobotStatus" "dobot_msgs_v4/msg/ToolVectorActual" "dobot_msgs_v4/srv/AI_Request"
    "dobot_msgs_v4/srv/AI_Response" "dobot_msgs_v4/srv/AOInstant_Request" "dobot_msgs_v4/srv/AOInstant_Response" "dobot_msgs_v4/srv/AO_Request"
    "dobot_msgs_v4/srv/AO_Response" "dobot_msgs_v4/srv/AccJ_Request" "dobot_msgs_v4/srv/AccJ_Response" "dobot_msgs_v4/srv/AccL_Request"
    "dobot_msgs_v4/srv/AccL_Response" "dobot_msgs_v4/srv/Arc_Request" "dobot_msgs_v4/srv/Arc_Response" "dobot_msgs_v4/srv/BrakeControl_Request"
    "dobot_msgs_v4/srv/BrakeControl_Response" "dobot_msgs_v4/srv/CP_Request" "dobot_msgs_v4/srv/CP_Response" "dobot_msgs_v4/srv/CalcTool_Request"
    "dobot_msgs_v4/srv/CalcTool_Response" "dobot_msgs_v4/srv/CalcUser_Request" "dobot_msgs_v4/srv/CalcUser_Response" "dobot_msgs_v4/srv/CheckOddMovC_Request"
    "dobot_msgs_v4/srv/CheckOddMovC_Response" "dobot_msgs_v4/srv/CheckOddMovJ_Request" "dobot_msgs_v4/srv/CheckOddMovJ_Response" "dobot_msgs_v4/srv/CheckOddMovL_Request"
    "dobot_msgs_v4/srv/CheckOddMovL_Response" "dobot_msgs_v4/srv/Circle_Request" "dobot_msgs_v4/srv/Circle_Response" "dobot_msgs_v4/srv/ClearError_Request"
    "dobot_msgs_v4/srv/ClearError_Response" "dobot_msgs_v4/srv/Continue_Request" "dobot_msgs_v4/srv/Continue_Response" "dobot_msgs_v4/srv/DIGroupDEC_Request"
    "dobot_msgs_v4/srv/DIGroupDEC_Response" "dobot_msgs_v4/srv/DIGroup_Request" "dobot_msgs_v4/srv/DIGroup_Response" "dobot_msgs_v4/srv/DI_Request"
    "dobot_msgs_v4/srv/DI_Response" "dobot_msgs_v4/srv/DOGroupDEC_Request" "dobot_msgs_v4/srv/DOGroupDEC_Response" "dobot_msgs_v4/srv/DOGroup_Request"
    "dobot_msgs_v4/srv/DOGroup_Response" "dobot_msgs_v4/srv/DOInstant_Request" "dobot_msgs_v4/srv/DOInstant_Response" "dobot_msgs_v4/srv/DO_Request"
    "dobot_msgs_v4/srv/DO_Response" "dobot_msgs_v4/srv/DisableRobot_Request" "dobot_msgs_v4/srv/DisableRobot_Response" "dobot_msgs_v4/srv/DragSensivity_Request"
    "dobot_msgs_v4/srv/DragSensivity_Response" "dobot_msgs_v4/srv/EmergencyStop_Request" "dobot_msgs_v4/srv/EmergencyStop_Response" "dobot_msgs_v4/srv/EnableFTSensor_Request"
    "dobot_msgs_v4/srv/EnableFTSensor_Response" "dobot_msgs_v4/srv/EnableRobot_Request" "dobot_msgs_v4/srv/EnableRobot_Response" "dobot_msgs_v4/srv/EnableSafeSkin_Request"
    "dobot_msgs_v4/srv/EnableSafeSkin_Response" "dobot_msgs_v4/srv/EndRTOffset_Request" "dobot_msgs_v4/srv/EndRTOffset_Response" "dobot_msgs_v4/srv/FCCollisionSwitch_Request"
    "dobot_msgs_v4/srv/FCCollisionSwitch_Response" "dobot_msgs_v4/srv/FCForceMode_Request" "dobot_msgs_v4/srv/FCForceMode_Response" "dobot_msgs_v4/srv/FCOff_Request"
    "dobot_msgs_v4/srv/FCOff_Response" "dobot_msgs_v4/srv/FCSetDamping_Request" "dobot_msgs_v4/srv/FCSetDamping_Response" "dobot_msgs_v4/srv/FCSetDeviation_Request"
    "dobot_msgs_v4/srv/FCSetDeviation_Response" "dobot_msgs_v4/srv/FCSetForceLimit_Request" "dobot_msgs_v4/srv/FCSetForceLimit_Response" "dobot_msgs_v4/srv/FCSetForceSpeedLimit_Request"
    "dobot_msgs_v4/srv/FCSetForceSpeedLimit_Response" "dobot_msgs_v4/srv/FCSetForce_Request" "dobot_msgs_v4/srv/FCSetForce_Response" "dobot_msgs_v4/srv/FCSetMass_Request"
    "dobot_msgs_v4/srv/FCSetMass_Response" "dobot_msgs_v4/srv/FCSetStiffness_Request" "dobot_msgs_v4/srv/FCSetStiffness_Response" "dobot_msgs_v4/srv/ForceDriveMode_Request"
    "dobot_msgs_v4/srv/ForceDriveMode_Response" "dobot_msgs_v4/srv/ForceDriveSpeed_Request" "dobot_msgs_v4/srv/ForceDriveSpeed_Response" "dobot_msgs_v4/srv/GetAO_Request"
    "dobot_msgs_v4/srv/GetAO_Response" "dobot_msgs_v4/srv/GetAngle_Request" "dobot_msgs_v4/srv/GetAngle_Response" "dobot_msgs_v4/srv/GetCoils_Request"
    "dobot_msgs_v4/srv/GetCoils_Response" "dobot_msgs_v4/srv/GetCurrentCommandId_Request" "dobot_msgs_v4/srv/GetCurrentCommandId_Response" "dobot_msgs_v4/srv/GetDOGroupDEC_Request"
    "dobot_msgs_v4/srv/GetDOGroupDEC_Response" "dobot_msgs_v4/srv/GetDOGroup_Request" "dobot_msgs_v4/srv/GetDOGroup_Response" "dobot_msgs_v4/srv/GetDO_Request"
    "dobot_msgs_v4/srv/GetDO_Response" "dobot_msgs_v4/srv/GetErrorID_Request" "dobot_msgs_v4/srv/GetErrorID_Response" "dobot_msgs_v4/srv/GetError_Request"
    "dobot_msgs_v4/srv/GetError_Response" "dobot_msgs_v4/srv/GetForce_Request" "dobot_msgs_v4/srv/GetForce_Response" "dobot_msgs_v4/srv/GetHoldRegs_Request"
    "dobot_msgs_v4/srv/GetHoldRegs_Response" "dobot_msgs_v4/srv/GetInBits_Request" "dobot_msgs_v4/srv/GetInBits_Response" "dobot_msgs_v4/srv/GetInRegs_Request"
    "dobot_msgs_v4/srv/GetInRegs_Response" "dobot_msgs_v4/srv/GetInputBool_Request" "dobot_msgs_v4/srv/GetInputBool_Response" "dobot_msgs_v4/srv/GetInputFloat_Request"
    "dobot_msgs_v4/srv/GetInputFloat_Response" "dobot_msgs_v4/srv/GetInputInt_Request" "dobot_msgs_v4/srv/GetInputInt_Response" "dobot_msgs_v4/srv/GetOutputBool_Request"
    "dobot_msgs_v4/srv/GetOutputBool_Response" "dobot_msgs_v4/srv/GetOutputFloat_Request" "dobot_msgs_v4/srv/GetOutputFloat_Response" "dobot_msgs_v4/srv/GetOutputInt_Request"
    "dobot_msgs_v4/srv/GetOutputInt_Response" "dobot_msgs_v4/srv/GetPose_Request" "dobot_msgs_v4/srv/GetPose_Response" "dobot_msgs_v4/srv/GetStartPose_Request"
    "dobot_msgs_v4/srv/GetStartPose_Response" "dobot_msgs_v4/srv/GetToolDO_Request" "dobot_msgs_v4/srv/GetToolDO_Response" "dobot_msgs_v4/srv/InverseKin_Request"
    "dobot_msgs_v4/srv/InverseKin_Response" "dobot_msgs_v4/srv/InverseSolution_Request" "dobot_msgs_v4/srv/InverseSolution_Response" "dobot_msgs_v4/srv/ModbusClose_Request"
    "dobot_msgs_v4/srv/ModbusClose_Response" "dobot_msgs_v4/srv/ModbusCreate_Request" "dobot_msgs_v4/srv/ModbusCreate_Response" "dobot_msgs_v4/srv/ModbusRTUCreate_Request"
    "dobot_msgs_v4/srv/ModbusRTUCreate_Response" "dobot_msgs_v4/srv/MovJIO_Request" "dobot_msgs_v4/srv/MovJIO_Response" "dobot_msgs_v4/srv/MovJ_Request"
    "dobot_msgs_v4/srv/MovJ_Response" "dobot_msgs_v4/srv/MovLIO_Request" "dobot_msgs_v4/srv/MovLIO_Response" "dobot_msgs_v4/srv/MovL_Request"
    "dobot_msgs_v4/srv/MovL_Response" "dobot_msgs_v4/srv/MoveJog_Request" "dobot_msgs_v4/srv/MoveJog_Response" "dobot_msgs_v4/srv/Pause_Request"
    "dobot_msgs_v4/srv/Pause_Response" "dobot_msgs_v4/srv/PositiveKin_Request" "dobot_msgs_v4/srv/PositiveKin_Response" "dobot_msgs_v4/srv/PowerOn_Request"
    "dobot_msgs_v4/srv/PowerOn_Response" "dobot_msgs_v4/srv/RelJointMovJ_Request" "dobot_msgs_v4/srv/RelJointMovJ_Response" "dobot_msgs_v4/srv/RelMovJTool_Request"
    "dobot_msgs_v4/srv/RelMovJTool_Response" "dobot_msgs_v4/srv/RelMovJUser_Request" "dobot_msgs_v4/srv/RelMovJUser_Response" "dobot_msgs_v4/srv/RelMovLTool_Request"
    "dobot_msgs_v4/srv/RelMovLTool_Response" "dobot_msgs_v4/srv/RelMovLUser_Request" "dobot_msgs_v4/srv/RelMovLUser_Response" "dobot_msgs_v4/srv/RequestControl_Request"
    "dobot_msgs_v4/srv/RequestControl_Response" "dobot_msgs_v4/srv/ResetRobot_Request" "dobot_msgs_v4/srv/ResetRobot_Response" "dobot_msgs_v4/srv/RobotMode_Request"
    "dobot_msgs_v4/srv/RobotMode_Response" "dobot_msgs_v4/srv/RunScript_Request" "dobot_msgs_v4/srv/RunScript_Response" "dobot_msgs_v4/srv/RunTo_Request"
    "dobot_msgs_v4/srv/RunTo_Response" "dobot_msgs_v4/srv/ServoJ_Request" "dobot_msgs_v4/srv/ServoJ_Response" "dobot_msgs_v4/srv/ServoP_Request"
    "dobot_msgs_v4/srv/ServoP_Response" "dobot_msgs_v4/srv/SetBackDistance_Request" "dobot_msgs_v4/srv/SetBackDistance_Response" "dobot_msgs_v4/srv/SetCoils_Request"
    "dobot_msgs_v4/srv/SetCoils_Response" "dobot_msgs_v4/srv/SetCollisionLevel_Request" "dobot_msgs_v4/srv/SetCollisionLevel_Response" "dobot_msgs_v4/srv/SetFCCollision_Request"
    "dobot_msgs_v4/srv/SetFCCollision_Response" "dobot_msgs_v4/srv/SetHoldRegs_Request" "dobot_msgs_v4/srv/SetHoldRegs_Response" "dobot_msgs_v4/srv/SetOutputBool_Request"
    "dobot_msgs_v4/srv/SetOutputBool_Response" "dobot_msgs_v4/srv/SetOutputFloat_Request" "dobot_msgs_v4/srv/SetOutputFloat_Response" "dobot_msgs_v4/srv/SetOutputInt_Request"
    "dobot_msgs_v4/srv/SetOutputInt_Response" "dobot_msgs_v4/srv/SetPayload_Request" "dobot_msgs_v4/srv/SetPayload_Response" "dobot_msgs_v4/srv/SetPostCollisionMode_Request"
    "dobot_msgs_v4/srv/SetPostCollisionMode_Response" "dobot_msgs_v4/srv/SetSafeSkin_Request" "dobot_msgs_v4/srv/SetSafeSkin_Response" "dobot_msgs_v4/srv/SetSafeWallEnable_Request"
    "dobot_msgs_v4/srv/SetSafeWallEnable_Response" "dobot_msgs_v4/srv/SetTool485_Request" "dobot_msgs_v4/srv/SetTool485_Response" "dobot_msgs_v4/srv/SetToolMode_Request"
    "dobot_msgs_v4/srv/SetToolMode_Response" "dobot_msgs_v4/srv/SetToolPower_Request" "dobot_msgs_v4/srv/SetToolPower_Response" "dobot_msgs_v4/srv/SetTool_Request"
    "dobot_msgs_v4/srv/SetTool_Response" "dobot_msgs_v4/srv/SetUser_Request" "dobot_msgs_v4/srv/SetUser_Response" "dobot_msgs_v4/srv/SetWorkZoneEnable_Request"
    "dobot_msgs_v4/srv/SetWorkZoneEnable_Response" "dobot_msgs_v4/srv/SixForceHome_Request" "dobot_msgs_v4/srv/SixForceHome_Response" "dobot_msgs_v4/srv/SpeedFactor_Request"
    "dobot_msgs_v4/srv/SpeedFactor_Response" "dobot_msgs_v4/srv/StartDrag_Request" "dobot_msgs_v4/srv/StartDrag_Response" "dobot_msgs_v4/srv/StartPath_Request"
    "dobot_msgs_v4/srv/StartPath_Response" "dobot_msgs_v4/srv/StartRTOffset_Request" "dobot_msgs_v4/srv/StartRTOffset_Response" "dobot_msgs_v4/srv/StopDrag_Request"
    "dobot_msgs_v4/srv/StopDrag_Response" "dobot_msgs_v4/srv/StopMoveJog_Request" "dobot_msgs_v4/srv/StopMoveJog_Response" "dobot_msgs_v4/srv/Stop_Request"
    "dobot_msgs_v4/srv/Stop_Response" "dobot_msgs_v4/srv/TcpDashboard_Request" "dobot_msgs_v4/srv/TcpDashboard_Response" "dobot_msgs_v4/srv/ToolAI_Request"
    "dobot_msgs_v4/srv/ToolAI_Response" "dobot_msgs_v4/srv/ToolDI_Request" "dobot_msgs_v4/srv/ToolDI_Response" "dobot_msgs_v4/srv/ToolDOInstant_Request"
    "dobot_msgs_v4/srv/ToolDOInstant_Response" "dobot_msgs_v4/srv/ToolDO_Request" "dobot_msgs_v4/srv/ToolDO_Response" "dobot_msgs_v4/srv/Tool_Request"
    "dobot_msgs_v4/srv/Tool_Response" "dobot_msgs_v4/srv/User_Request" "dobot_msgs_v4/srv/User_Response" "dobot_msgs_v4/srv/VelJ_Request"
    "dobot_msgs_v4/srv/VelJ_Response" "dobot_msgs_v4/srv/VelL_Request" "dobot_msgs_v4/srv/VelL_Response" "geometry_msgs/msg/Point"
    "geometry_msgs/msg/Point32" "geometry_msgs/msg/Polygon" "geometry_msgs/msg/Pose" "geometry_msgs/msg/Quaternion"
    "geometry_msgs/msg/Transform" "geometry_msgs/msg/Twist" "geometry_msgs/msg/Vector3" "geometry_msgs/msg/Wrench"
    "moveit_msgs/msg/AttachedCollisionObject" "moveit_msgs/msg/CollisionObject" "moveit_msgs/msg/DisplayTrajectory" "moveit_msgs/msg/RobotState"
    "moveit_msgs/msg/RobotTrajectory" "object_recognition_msgs/msg/ObjectType" "sensor_msgs/msg/JointState" "sensor_msgs/msg/MultiDOFJointState"
    "shape_msgs/msg/Mesh" "shape_msgs/msg/MeshTriangle" "shape_msgs/msg/Plane" "shape_msgs/msg/SolidPrimitive"
    "std_msgs/msg/Header" "trajectory_msgs/msg/JointTrajectory" "trajectory_msgs/msg/JointTrajectoryPoint" "trajectory_msgs/msg/MultiDOFJointTrajectory"
    "trajectory_msgs/msg/MultiDOFJointTrajectoryPoint" "unique_identifier_msgs/msg/UUID"
  ))
(defparameter *routes*
  '(
    "/amr/state" "/emergency/state" "/hands/state" "/lower/state"
    "/main/nodes/state" "/posctl/state" "/algs/GetFsmId" "/algs/ReloadArmSkillsData"
    "/algs/SendActionMapping" "/algs/SetControlMode" "/algs/SetFsmId" "/algs/SetVel"
    "/algs/executeAction" "/gcontrol/AMRNavigateToTag" "/amr/cmd" "/clear/errors"
  ))
(defparameter *rt-operations*
  '(
  ))
(defparameter *feedback-routes* '(
    "/amr/state" "/emergency/state" "/hands/state" "/lower/state"
    "/main/nodes/state" "/posctl/state"
  ))
(defparameter *command-routes* '(
    "/algs/GetFsmId" "/algs/ReloadArmSkillsData" "/algs/SendActionMapping" "/algs/SetControlMode"
    "/algs/SetFsmId" "/algs/SetVel" "/algs/executeAction" "/gcontrol/AMRNavigateToTag"
    "/amr/cmd" "/clear/errors"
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
(defparameter *sample-frame* #(0 1 0 0 0 1))
(defparameter *record-fields*
  (list
   (list :is-enable 0 0 4 1 nil #(0))
   (list :is-connected 1 0 5 1 nil #(1))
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
      (funcall (robot-client-transport client) "dobot.version")
      *default-version*))

(defun robot-profile (client)
  (if (not *has-profile*) 0
      (if (robot-client-transport client)
          (funcall (robot-client-transport client) "dobot.profile")
          *default-profile-id*)))

(defun robot-encode-wire (client type-id payload &optional big-endian)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "dobot.wire.encode" type-id big-endian (robot-client-memory-index client) payload)
      (values 0 (copy-seq payload))))

(defun robot-decode-wire (client type-id wire &optional rmw-buffer)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "dobot.wire.decode" type-id rmw-buffer (robot-client-memory-index client) wire)
      (values 0 (copy-seq wire))))

(defun robot-feedback-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "dobot.feedback.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-feedback-take (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "dobot.feedback.take" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 #())))

(defun robot-command-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "dobot.command.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-command-result (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "dobot.command.result" (robot-client-capability client) (robot-client-memory-index client) req)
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
(defparameter *domain-control-hz* 250)
(defparameter *dobot-mode-init* 1)
(defparameter *dobot-mode-brake-open* 2)
(defparameter *dobot-mode-poweroff* 3)
(defparameter *dobot-mode-disabled* 4)
(defparameter *dobot-mode-enable* 5)
(defparameter *dobot-mode-running* 7)
(defparameter *dobot-mode-error* 9)
(defparameter *dobot-servoj-ready* 1)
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
;; Record DobotDashboardModeCmd: Dobot V4 Dashboard EnableRobot/ClearError/SpeedFactor
(defstruct dobot-dashboard-mode-cmd (dashboard-op-code 5) (speed-factor-pct 60) (payload-g 1500) (user-frame-idx 0) (clear-alarm-bit 1))
(defun dobot-dashboard-mode-cmd-validate (r)
  (and (dobot-dashboard-mode-cmd-p r) (let ((v (dobot-dashboard-mode-cmd-dashboard-op-code r))) (and (integerp v) (<= 1 v 11))) (let ((v (dobot-dashboard-mode-cmd-speed-factor-pct r))) (and (integerp v) (<= 1 v 100))) (let ((v (dobot-dashboard-mode-cmd-payload-g r))) (and (integerp v) (<= 0 v 20000))) (let ((v (dobot-dashboard-mode-cmd-user-frame-idx r))) (and (integerp v) (<= 0 v 9))) (let ((v (dobot-dashboard-mode-cmd-clear-alarm-bit r))) (and (integerp v) (<= 0 v 1)))))
(defun dobot-dashboard-mode-cmd-encode (r)
  (when (dobot-dashboard-mode-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464993793)
      (wros-write-i32-le out 4 (dobot-dashboard-mode-cmd-dashboard-op-code r))
      (wros-write-i32-le out 8 (dobot-dashboard-mode-cmd-speed-factor-pct r))
      (wros-write-i32-le out 12 (dobot-dashboard-mode-cmd-payload-g r))
      (wros-write-i32-le out 16 (dobot-dashboard-mode-cmd-user-frame-idx r))
      (wros-write-i32-le out 20 (dobot-dashboard-mode-cmd-clear-alarm-bit r))
      out)))
(defun dobot-dashboard-mode-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464993793))
    (let ((r (make-dobot-dashboard-mode-cmd :dashboard-op-code (wros-read-i32-le b 4) :speed-factor-pct (wros-read-i32-le b 8) :payload-g (wros-read-i32-le b 12) :user-frame-idx (wros-read-i32-le b 16) :clear-alarm-bit (wros-read-i32-le b 20))))
      (when (dobot-dashboard-mode-cmd-validate r) r))))
;; Record DobotMovJServoCmd: Dobot V4 MovJ/ServoJ joint angle and blend command
(defstruct dobot-mov-j-servo-cmd (motion-cmd-code 1) (axis-index 1) (target-mdeg 30000) (vel-ratio-pct 50) (acc-ratio-pct 45))
(defun dobot-mov-j-servo-cmd-validate (r)
  (and (dobot-mov-j-servo-cmd-p r) (let ((v (dobot-mov-j-servo-cmd-motion-cmd-code r))) (and (integerp v) (<= 0 v 5))) (let ((v (dobot-mov-j-servo-cmd-axis-index r))) (and (integerp v) (<= 0 v 5))) (let ((v (dobot-mov-j-servo-cmd-target-mdeg r))) (and (integerp v) (<= -360000 v 360000))) (let ((v (dobot-mov-j-servo-cmd-vel-ratio-pct r))) (and (integerp v) (<= 1 v 100))) (let ((v (dobot-mov-j-servo-cmd-acc-ratio-pct r))) (and (integerp v) (<= 1 v 100)))))
(defun dobot-mov-j-servo-cmd-encode (r)
  (when (dobot-mov-j-servo-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464993794)
      (wros-write-i32-le out 4 (dobot-mov-j-servo-cmd-motion-cmd-code r))
      (wros-write-i32-le out 8 (dobot-mov-j-servo-cmd-axis-index r))
      (wros-write-i32-le out 12 (dobot-mov-j-servo-cmd-target-mdeg r))
      (wros-write-i32-le out 16 (dobot-mov-j-servo-cmd-vel-ratio-pct r))
      (wros-write-i32-le out 20 (dobot-mov-j-servo-cmd-acc-ratio-pct r))
      out)))
(defun dobot-mov-j-servo-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464993794))
    (let ((r (make-dobot-mov-j-servo-cmd :motion-cmd-code (wros-read-i32-le b 4) :axis-index (wros-read-i32-le b 8) :target-mdeg (wros-read-i32-le b 12) :vel-ratio-pct (wros-read-i32-le b 16) :acc-ratio-pct (wros-read-i32-le b 20))))
      (when (dobot-mov-j-servo-cmd-validate r) r))))
;; Record DobotToolIoCmd: Dobot tool flange DO/AO and collision sensitivity command
(defstruct dobot-tool-io-cmd (tool-do-idx 1) (tool-do-state 1) (tool-ao-mv 5000) (collision-lvl 3) (suction-enable-bit 1))
(defun dobot-tool-io-cmd-validate (r)
  (and (dobot-tool-io-cmd-p r) (let ((v (dobot-tool-io-cmd-tool-do-idx r))) (and (integerp v) (<= 0 v 15))) (let ((v (dobot-tool-io-cmd-tool-do-state r))) (and (integerp v) (<= 0 v 1))) (let ((v (dobot-tool-io-cmd-tool-ao-mv r))) (and (integerp v) (<= 0 v 10000))) (let ((v (dobot-tool-io-cmd-collision-lvl r))) (and (integerp v) (<= 0 v 5))) (let ((v (dobot-tool-io-cmd-suction-enable-bit r))) (and (integerp v) (<= 0 v 1)))))
(defun dobot-tool-io-cmd-encode (r)
  (when (dobot-tool-io-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464993795)
      (wros-write-i32-le out 4 (dobot-tool-io-cmd-tool-do-idx r))
      (wros-write-i32-le out 8 (dobot-tool-io-cmd-tool-do-state r))
      (wros-write-i32-le out 12 (dobot-tool-io-cmd-tool-ao-mv r))
      (wros-write-i32-le out 16 (dobot-tool-io-cmd-collision-lvl r))
      (wros-write-i32-le out 20 (dobot-tool-io-cmd-suction-enable-bit r))
      out)))
(defun dobot-tool-io-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464993795))
    (let ((r (make-dobot-tool-io-cmd :tool-do-idx (wros-read-i32-le b 4) :tool-do-state (wros-read-i32-le b 8) :tool-ao-mv (wros-read-i32-le b 12) :collision-lvl (wros-read-i32-le b 16) :suction-enable-bit (wros-read-i32-le b 20))))
      (when (dobot-tool-io-cmd-validate r) r))))
;; Record DobotRealtimeTelemetry: Dobot V4 8ms real-time RobotStatus feedback packet
(defstruct dobot-realtime-telemetry (robot-mode-code 5) (error-status-flag 0) (speed-scaling-pct 60) (actual-q-mdeg 29980) (tool-di-mask 3))
(defun dobot-realtime-telemetry-validate (r)
  (and (dobot-realtime-telemetry-p r) (let ((v (dobot-realtime-telemetry-robot-mode-code r))) (and (integerp v) (<= 1 v 11))) (let ((v (dobot-realtime-telemetry-error-status-flag r))) (and (integerp v) (<= 0 v 1))) (let ((v (dobot-realtime-telemetry-speed-scaling-pct r))) (and (integerp v) (<= 0 v 100))) (let ((v (dobot-realtime-telemetry-actual-q-mdeg r))) (and (integerp v) (<= -360000 v 360000))) (let ((v (dobot-realtime-telemetry-tool-di-mask r))) (and (integerp v) (<= 0 v 255)))))
(defun dobot-realtime-telemetry-encode (r)
  (when (dobot-realtime-telemetry-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464993796)
      (wros-write-i32-le out 4 (dobot-realtime-telemetry-robot-mode-code r))
      (wros-write-i32-le out 8 (dobot-realtime-telemetry-error-status-flag r))
      (wros-write-i32-le out 12 (dobot-realtime-telemetry-speed-scaling-pct r))
      (wros-write-i32-le out 16 (dobot-realtime-telemetry-actual-q-mdeg r))
      (wros-write-i32-le out 20 (dobot-realtime-telemetry-tool-di-mask r))
      out)))
(defun dobot-realtime-telemetry-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464993796))
    (let ((r (make-dobot-realtime-telemetry :robot-mode-code (wros-read-i32-le b 4) :error-status-flag (wros-read-i32-le b 8) :speed-scaling-pct (wros-read-i32-le b 12) :actual-q-mdeg (wros-read-i32-le b 16) :tool-di-mask (wros-read-i32-le b 20))))
      (when (dobot-realtime-telemetry-validate r) r))))
;; Subsystem DobotDashboardClient: dobot_msgs_v4::srv::EnableRobot / ClearError
(defstruct dobot-dashboard-client client (next-seq 1))
(defun dobot-dashboard-client-enable-and-clear-error (s cmd)
  (let ((wire (dobot-dashboard-mode-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (dobot-dashboard-client-next-seq s))) (incf (dobot-dashboard-client-next-seq s)) (robot-submit-command-seq (dobot-dashboard-client-client s) seq wire)))))
;; Subsystem DobotMotionMoveClient: dobot_msgs_v4::srv::MovJ / ServoJ
(defstruct dobot-motion-move-client client (next-seq 1))
(defun dobot-motion-move-client-send-mov-j-or-servo-j (s cmd)
  (let ((wire (dobot-mov-j-servo-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (dobot-motion-move-client-next-seq s))) (incf (dobot-motion-move-client-next-seq s)) (robot-submit-command-seq (dobot-motion-move-client-client s) seq wire)))))
;; Subsystem DobotToolIoGripperClient: dobot_msgs_v4::srv::ToolDO / SetCollisionLevel
(defstruct dobot-tool-io-gripper-client client (next-seq 1))
(defun dobot-tool-io-gripper-client-set-tool-digital-output (s cmd)
  (let ((wire (dobot-tool-io-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (dobot-tool-io-gripper-client-next-seq s))) (incf (dobot-tool-io-gripper-client-next-seq s)) (robot-submit-command-seq (dobot-tool-io-gripper-client-client s) seq wire)))))
;; Subsystem DobotRealtimeTelemetryClient: dobot_msgs_v4::msg::RobotStatus
(defstruct dobot-realtime-telemetry-client client (next-seq 1))
(defun dobot-realtime-telemetry-client-read-robot-status-packet (s cmd)
  (let ((wire (dobot-realtime-telemetry-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (dobot-realtime-telemetry-client-next-seq s))) (incf (dobot-realtime-telemetry-client-next-seq s)) (robot-submit-feedback-seq (dobot-realtime-telemetry-client-client s) seq wire)))))
(defparameter *mujoco-submit-bytes* 288)
(defparameter *mujoco-result-bytes* 40)
(defparameter *mujoco-status-out-of-range* 13)
(defparameter *mujoco-nq* 6)
(defparameter *mujoco-nv* 6)
(defparameter *mujoco-nu* 0)
(defparameter *mujoco-direct-steps* 128)
(defparameter *native-method-chunks*
  (list
    ",DobotDashboard::EnableRobot,DobotDashboard::DisableRobot,DobotDashboard::ClearError,DobotDashboard::ResetRobot,DobotDashboard::SpeedFactor,DobotDashboard::SetPayload,DobotDashboard::EmergencyStop,DobotDashboard::RobotMode,DobotMotion::MovJ,DobotMotion::MovL,DobotMotion::ServoJ,DobotMotion::ServoP,DobotMotion::Sync,DobotIO::ToolDO,DobotIO::DO,DobotFeed::GetFeedBackStatus,"
  ))
(defparameter *native-group-chunks*
  (list
    ",dobot_msgs_v4,dobot_tcp4,dobot_tcp6,"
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
