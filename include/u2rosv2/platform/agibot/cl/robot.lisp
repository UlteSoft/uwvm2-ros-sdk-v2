;; Complete Common Lisp (SBCL) robot bindings, ObservationRecord, DriverEnvelope, and RobotClient for agibot.
(unless (find-package :uwrosv2-obs) (load "uwrosv2/platform/agibot/observation.lisp" :verbose nil :print nil))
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
           :*aimdk-action-idle*
           :*aimdk-action-joint-control*
           :*aimdk-action-whole-body*
           :*aimdk-hand-omni*
           :*aimdk-audio-duplex*
           :*aimdk-power-active*
           :*aimdk-safety-ok*
           :*aimdk-safety-estop*
           :aimdk-lifecycle-cmd :make-aimdk-lifecycle-cmd :aimdk-lifecycle-cmd-validate :aimdk-lifecycle-cmd-encode :aimdk-lifecycle-cmd-decode
           :aimdk-whole-body-joint-cmd :make-aimdk-whole-body-joint-cmd :aimdk-whole-body-joint-cmd-validate :aimdk-whole-body-joint-cmd-encode :aimdk-whole-body-joint-cmd-decode
           :aimdk-dex-hand-cmd :make-aimdk-dex-hand-cmd :aimdk-dex-hand-cmd-validate :aimdk-dex-hand-cmd-encode :aimdk-dex-hand-cmd-decode
           :aimdk-system-telemetry :make-aimdk-system-telemetry :aimdk-system-telemetry-validate :aimdk-system-telemetry-encode :aimdk-system-telemetry-decode
           :make-aimdk-lifecycle-client :aimdk-lifecycle-client-transition-mc-action
           :make-aimdk-whole-body-motion-client :aimdk-whole-body-motion-client-publish-whole-body-joints
           :make-aimdk-dex-hand-effector-client :aimdk-dex-hand-effector-client-set-dex-hand-grasp
           :make-aimdk-system-telemetry-client :aimdk-system-telemetry-client-decode-system-telemetry
           :*mujoco-submit-bytes* :*mujoco-result-bytes* :*mujoco-status-out-of-range*
           :*mujoco-nq* :*mujoco-nv* :*mujoco-nu* :*mujoco-direct-steps*
           :has-native-method :has-native-group
           :mujoco-admit-target-mrad :mujoco-compute-pd-milli
           :mujoco-encode-driver-submit :mujoco-decode-driver-result
           ))
(in-package :uwrosv2-robot)
(defparameter *extension-module* "uwvm_ros_v2.platform_extension.agibot.v1")
(defparameter *default-version* 65536)
(defparameter *default-profile-id* 0)
(defparameter *has-profile* nil)
(defparameter *has-rt* nil)
(defparameter *profile-count* 5)
(defparameter *wire-type-count* 133)
(defparameter *official-record-count* 133)
(defparameter *official-constant-count* 176)
(defparameter *route-count* 358)
(defparameter *route-sample-count* 16)
(defparameter *feedback-route-count* 200)
(defparameter *command-route-count* 158)
(defparameter *rt-op-count* 0)
(defparameter *native-method-count* 18)
(defparameter *operations*
  '(
    "agibot.version" "agibot.cdr.decode" "agibot.cdr.encode" "agibot.feedback.submit"
    "agibot.feedback.take" "agibot.command.submit" "agibot.command.result"
  ))
(defparameter *profiles*
  '(
    ("PROFILE_N_0_8_1" . 2049) ("PROFILE_N_0_8_2" . 2050) ("PROFILE_N_0_9_0" . 2304) ("PROFILE_N_1_0_0" . 65536)
    ("PROFILE_N_1_1_0" . 65792)
  ))
(defparameter *wire-types*
  '(
    ("WIRE_TYPE_AIMDK_MSGS_MSG_REGION" . 29535449) ("WIRE_TYPE_AIMDK_MSGS_MSG_ROBOTRESOURCE" . 59207127) ("WIRE_TYPE_AIMDK_MSGS_SRV_GETMCACTION_RESPONSE" . 71421425) ("WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_RESPONSE" . 75493749)
    ("WIRE_TYPE_AIMDK_MSGS_MSG_FOCUSRESPONSE" . 79372236) ("WIRE_TYPE_AIMDK_MSGS_SRV_GETALLJOINTSTATE_RESPONSE" . 140454523) ("WIRE_TYPE_AIMDK_MSGS_MSG_MCINPUTACTION" . 199554265) ("WIRE_TYPE_AIMDK_MSGS_MSG_PMUSTATE" . 204132558)
    ("WIRE_TYPE_AIMDK_MSGS_SRV_GETVOLUME_RESPONSE" . 209411637) ("WIRE_TYPE_AIMDK_MSGS_SRV_PLAYEMOJI_RESPONSE" . 227481519) ("WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE" . 232456162) ("WIRE_TYPE_AIMDK_MSGS_SRV_MIGRATESYSTEMSTATE_REQUEST" . 244023954)
    ("WIRE_TYPE_AIMDK_MSGS_SRV_SETMCPRESETMOTION_REQUEST" . 299800460) ("WIRE_TYPE_AIMDK_MSGS_SRV_MIGRATESYSTEMSTATE_RESPONSE" . 302389566) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3" . 330273489) ("WIRE_TYPE_AIMDK_MSGS_SRV_GETALLJOINTSTATE_REQUEST" . 524795941)
    ("WIRE_TYPE_AIMDK_MSGS_SRV_SETAGENTPROPERTIESREQUEST_RESPONSE" . 534944956) ("WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEO_RESPONSE" . 538721688) ("WIRE_TYPE_AIMDK_MSGS_MSG_QRPOINT" . 567892440) ("WIRE_TYPE_AIMDK_MSGS_SRV_EXECUTEACTIONRESOURCE_REQUEST" . 646080136)
    ("WIRE_TYPE_AIMDK_MSGS_MSG_HANDCOMMANDARRAY" . 650602102) ("WIRE_TYPE_AIMDK_MSGS_SRV_PLAYAUDIOFILE_RESPONSE" . 657390085) ("WIRE_TYPE_AIMDK_MSGS_SRV_GETSTOREDMAPBYNAME_RESPONSE" . 704737534) ("WIRE_TYPE_AIMDK_MSGS_SRV_EXECUTEACTIONRESOURCE_RESPONSE" . 717098532)
    ("WIRE_TYPE_AIMDK_MSGS_MSG_COMMONTASKRESPONSE" . 822121622) ("WIRE_TYPE_AIMDK_MSGS_MSG_HANDSTATE" . 917867841) ("WIRE_TYPE_AIMDK_MSGS_MSG_MCPRESETMOTION" . 954120620) ("WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOINFO" . 975053605)
    ("WIRE_TYPE_AIMDK_MSGS_MSG_JOINTSTATEARRAY" . 1023290089) ("WIRE_TYPE_STD_MSGS_MSG_HEADER" . 1051438685) ("WIRE_TYPE_AIMDK_MSGS_SRV_GETMUTE_REQUEST" . 1124432708) ("WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST" . 1129172276)
    ("WIRE_TYPE_AIMDK_MSGS_MSG_SYSTEMSTATUS" . 1144187586) ("WIRE_TYPE_STD_MSGS_MSG_STRING" . 1195749121) ("WIRE_TYPE_AIMDK_MSGS_MSG_RESPONSEHEADER" . 1215259315) ("WIRE_TYPE_AIMDK_MSGS_SRV_GETSYSTEMSTATE_REQUEST" . 1231454909)
    ("WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONINFO" . 1255583339) ("WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO" . 1264000006) ("WIRE_TYPE_AIMDK_MSGS_SRV_GETMCACTION_REQUEST" . 1281697475) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE" . 1403995258)
    ("WIRE_TYPE_AIMDK_MSGS_MSG_SLAVEDEVICE" . 1433127574) ("WIRE_TYPE_NAV_MSGS_MSG_MAPMETADATA" . 1471549179) ("WIRE_TYPE_AIMDK_MSGS_MSG_DOMAINERRORSTATE" . 1490444202) ("WIRE_TYPE_AIMDK_MSGS_MSG_HANDTOUCHSENSORDATA" . 1500866717)
    ("WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2" . 1505041768) ("WIRE_TYPE_AIMDK_MSGS_MSG_MCINPUTSOURCE" . 1511014142) ("WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST" . 1535021743) ("WIRE_TYPE_AIMDK_MSGS_SRV_SETMICSOURCEREQUEST_RESPONSE" . 1541351402)
    ("WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT" . 1571244019) ("WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE" . 1619176545) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32" . 1666071670) ("WIRE_TYPE_SENSOR_MSGS_MSG_IMU" . 1719955074)
    ("WIRE_TYPE_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST" . 1796012017) ("WIRE_TYPE_AIMDK_MSGS_MSG_FOCUSREQUESTER" . 1854586807) ("WIRE_TYPE_AIMDK_MSGS_SRV_PLAYTTS_RESPONSE" . 1916496670) ("WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY" . 1939916691)
    ("WIRE_TYPE_AIMDK_MSGS_SRV_GETSTOREDMAPBYNAME_REQUEST" . 1991924562) ("WIRE_TYPE_AIMDK_MSGS_SRV_GETROBOTRESOURCES_RESPONSE" . 2008906820) ("WIRE_TYPE_AIMDK_MSGS_MSG_MCLOCOMOTIONVELOCITY" . 2055449551) ("WIRE_TYPE_AIMDK_MSGS_MSG_PROCESSEDAUDIOOUTPUT" . 2078619638)
    ("WIRE_TYPE_AIMDK_MSGS_MSG_PLAYTTSREQUEST" . 2174867189) ("WIRE_TYPE_AIMDK_MSGS_MSG_NAVIPOINT" . 2202565801) ("WIRE_TYPE_AIMDK_MSGS_SRV_GETROBOTRESOURCES_REQUEST" . 2250876200) ("WIRE_TYPE_AIMDK_MSGS_MSG_PATH" . 2276519290)
    ("WIRE_TYPE_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL" . 2338832216) ("WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST" . 2356305858) ("WIRE_TYPE_AIMDK_MSGS_SRV_SETMCACTION_REQUEST" . 2360957751) ("WIRE_TYPE_AIMDK_MSGS_MSG_MESSAGEHEADER" . 2385040157)
    ("WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONCOMMAND" . 2400132796) ("WIRE_TYPE_AIMDK_MSGS_SRV_SETMUTE_RESPONSE" . 2408898420) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE" . 2430634955) ("WIRE_TYPE_AIMDK_MSGS_MSG_HANDTYPE" . 2443046388)
    ("WIRE_TYPE_AIMDK_MSGS_MSG_HRPOINT" . 2468348579) ("WIRE_TYPE_AIMDK_MSGS_MSG_REQUESTHEADER" . 2542151319) ("WIRE_TYPE_AIMDK_MSGS_SRV_GETHANDTYPE_RESPONSE" . 2549948024) ("WIRE_TYPE_AIMDK_MSGS_SRV_GETMICSOURCEREQUEST_REQUEST" . 2615930930)
    ("WIRE_TYPE_AIMDK_MSGS_MSG_COMMONREQUEST" . 2631304329) ("WIRE_TYPE_AIMDK_MSGS_SRV_SETMICSOURCEREQUEST_REQUEST" . 2661607062) ("WIRE_TYPE_AIMDK_MSGS_MSG_MCACTION" . 2664722207) ("WIRE_TYPE_AIMDK_MSGS_SRV_ABANDONAUDIOFOCUS_REQUEST" . 2688115674)
    ("WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST" . 2728878210) ("WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME" . 2749373673) ("WIRE_TYPE_AIMDK_MSGS_SRV_SETMCPRESETMOTION_RESPONSE" . 2771569568) ("WIRE_TYPE_AIMDK_MSGS_MSG_TOUCHSTATE" . 2782404985)
    ("WIRE_TYPE_AIMDK_MSGS_SRV_PLAYAUDIOFILE_REQUEST" . 2799952767) ("WIRE_TYPE_AIMDK_MSGS_SRV_SETPMULED_REQUEST" . 2810698406) ("WIRE_TYPE_AIMDK_MSGS_SRV_GETMICSOURCEREQUEST_RESPONSE" . 2820382046) ("WIRE_TYPE_SENSOR_MSGS_MSG_COMPRESSEDIMAGE" . 2849356969)
    ("WIRE_TYPE_AIMDK_MSGS_SRV_SETVOLUME_REQUEST" . 2940996771) ("WIRE_TYPE_AIMDK_MSGS_MSG_CURRENTVERSION" . 2986673378) ("WIRE_TYPE_AIMDK_MSGS_MSG_COMMONRESPONSE" . 3049146615) ("WIRE_TYPE_AIMDK_MSGS_MSG_PLAYSTATECHANGE" . 3053830960)
    ("WIRE_TYPE_AIMDK_MSGS_MSG_JOINTSTATE" . 3065066612) ("WIRE_TYPE_AIMDK_MSGS_SRV_GETHANDTYPE_REQUEST" . 3072700052) ("WIRE_TYPE_AIMDK_MSGS_MSG_JOINTCOMMANDARRAY" . 3098650221) ("WIRE_TYPE_AIMDK_MSGS_SRV_ABANDONAUDIOFOCUS_RESPONSE" . 3124937206)
    ("WIRE_TYPE_AIMDK_MSGS_SRV_PLAYTTS_REQUEST" . 3172073970) ("WIRE_TYPE_AIMDK_MSGS_SRV_SETAGENTPROPERTIESREQUEST_REQUEST" . 3173321840) ("WIRE_TYPE_AIMDK_MSGS_SRV_REQUESTAUDIOFOCUS_REQUEST" . 3293174382) ("WIRE_TYPE_AIMDK_MSGS_SRV_SETMUTE_REQUEST" . 3351576344)
    ("WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTIESVALUE" . 3364410748) ("WIRE_TYPE_AIMDK_MSGS_MSG_PLAYTTSRESPONSE" . 3385115211) ("WIRE_TYPE_AIMDK_MSGS_SRV_GETSYSTEMSTATE_RESPONSE" . 3425194979) ("WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD" . 3512663715)
    ("WIRE_TYPE_AIMDK_MSGS_SRV_GETCURRENTINPUTSOURCE_RESPONSE" . 3515973165) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON" . 3525738587) ("WIRE_TYPE_AIMDK_MSGS_SRV_SETMCINPUTSOURCE_RESPONSE" . 3528953586) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION" . 3542516987)
    ("WIRE_TYPE_AIMDK_MSGS_SRV_SETMCINPUTSOURCE_REQUEST" . 3549054894) ("WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOFILE" . 3579081571) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE2D" . 3590124308) ("WIRE_TYPE_AIMDK_MSGS_SRV_GETMUTE_RESPONSE" . 3602996008)
    ("WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTIES" . 3612583815) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE" . 3617021779) ("WIRE_TYPE_AIMDK_MSGS_MSG_MCCONTROLAREA" . 3651527387) ("WIRE_TYPE_AIMDK_MSGS_MSG_PLAYSTATETYPE" . 3835341712)
    ("WIRE_TYPE_AIMDK_MSGS_SRV_GETCURRENTINPUTSOURCE_REQUEST" . 3848593751) ("WIRE_TYPE_AIMDK_MSGS_SRV_SETMCACTION_RESPONSE" . 3876479885) ("WIRE_TYPE_AIMDK_MSGS_MSG_AUDIODATA" . 3918444229) ("WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE" . 3921713298)
    ("WIRE_TYPE_AIMDK_MSGS_MSG_FACEEMOJISTATUS" . 3927029944) ("WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOPLAYBACK" . 3933543948) ("WIRE_TYPE_AIMDK_MSGS_SRV_SETVOLUME_RESPONSE" . 3968781137) ("WIRE_TYPE_AIMDK_MSGS_MSG_COMMONSTATE" . 3995007133)
    ("WIRE_TYPE_AIMDK_MSGS_MSG_HANDSTATEARRAY" . 4010840554) ("WIRE_TYPE_AIMDK_MSGS_MSG_HANDCOMMAND" . 4083234805) ("WIRE_TYPE_AIMDK_MSGS_MSG_JOINTCOMMAND" . 4090886800) ("WIRE_TYPE_AIMDK_MSGS_SRV_REQUESTAUDIOFOCUS_RESPONSE" . 4137658290)
    ("WIRE_TYPE_AIMDK_MSGS_MSG_QRCODE" . 4199916347) ("WIRE_TYPE_AIMDK_MSGS_SRV_SETPMULED_RESPONSE" . 4207122938) ("WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOCAPTURE" . 4228398433) ("WIRE_TYPE_AIMDK_MSGS_SRV_GETVOLUME_REQUEST" . 4271663983)
    ("WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONSTATUS" . 4286400681)
  ))
(defparameter *official-constants*
  '(
    ("CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_DUPLEX_TIMEOUT" . 5) ("CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_ENVIRONMENT_SWITCH" . 6) ("CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_GREET" . 3) ("CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_HEAD_FOLLOW" . 4)
    ("CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_LANGUAGE" . 1) ("CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_LANGUAGE_LIST" . 9) ("CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_RUN_MODE" . 2) ("CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_SITE_SWITCH" . 8)
    ("CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_UNDEFINED" . 0) ("CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_WELCOME_STATUS" . 7) ("CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_BEGIN" . 1) ("CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_END" . 3)
    ("CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_NONE" . 0) ("CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_PROCESSING" . 2) ("CONST_AIMDK_MSGS_MSG_COMMONSTATE_ABORTED" . 3) ("CONST_AIMDK_MSGS_MSG_COMMONSTATE_CREATED" . 300)
    ("CONST_AIMDK_MSGS_MSG_COMMONSTATE_FAILURE" . 2) ("CONST_AIMDK_MSGS_MSG_COMMONSTATE_INVALID" . 5) ("CONST_AIMDK_MSGS_MSG_COMMONSTATE_IN_MANUAL" . 6) ("CONST_AIMDK_MSGS_MSG_COMMONSTATE_NOT_READY" . 100)
    ("CONST_AIMDK_MSGS_MSG_COMMONSTATE_PENDING" . 200) ("CONST_AIMDK_MSGS_MSG_COMMONSTATE_RUNNING" . 400) ("CONST_AIMDK_MSGS_MSG_COMMONSTATE_SUCCESS" . 1) ("CONST_AIMDK_MSGS_MSG_COMMONSTATE_TIMEOUT" . 4)
    ("CONST_AIMDK_MSGS_MSG_COMMONSTATE_UNKNOWN" . 0) ("CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DAMPING" . 1) ("CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DISABLE" . 3) ("CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DISCONNECT" . 4)
    ("CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_NONE" . 0) ("CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_POWERDOWN" . 2) ("CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_FINISHED" . 3) ("CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_IDLE" . 0)
    ("CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_RUNNING" . 2) ("CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_START" . 1) ("CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_STOPPED" . 4) ("CONST_AIMDK_MSGS_MSG_HANDTYPE_CLAW" . 2)
    ("CONST_AIMDK_MSGS_MSG_HANDTYPE_ERROR" . 255) ("CONST_AIMDK_MSGS_MSG_HANDTYPE_LEISAI_NIMBLE_HANDS" . 3) ("CONST_AIMDK_MSGS_MSG_HANDTYPE_NIMBLE_HANDS" . 1) ("CONST_AIMDK_MSGS_MSG_HANDTYPE_NONE" . 0)
    ("CONST_AIMDK_MSGS_MSG_MCACTION_ASCEND_STAIRS" . 2006) ("CONST_AIMDK_MSGS_MSG_MCACTION_CROUCH_DOWN_DEFAULT" . 2002) ("CONST_AIMDK_MSGS_MSG_MCACTION_DAMPING_DEFAULT" . 3) ("CONST_AIMDK_MSGS_MSG_MCACTION_DESCEND_STAIRS" . 2008)
    ("CONST_AIMDK_MSGS_MSG_MCACTION_JOINT_DEFAULT" . 100) ("CONST_AIMDK_MSGS_MSG_MCACTION_JOINT_FREEZE" . 101) ("CONST_AIMDK_MSGS_MSG_MCACTION_LIE_DOWN_DEFAULT" . 2004) ("CONST_AIMDK_MSGS_MSG_MCACTION_LOCOMOTION_DEFAULT" . 300)
    ("CONST_AIMDK_MSGS_MSG_MCACTION_LOCOMOTION_STEP" . 302) ("CONST_AIMDK_MSGS_MSG_MCACTION_PASSIVE_DEFAULT" . 1) ("CONST_AIMDK_MSGS_MSG_MCACTION_RUN_DEFAULT" . 301) ("CONST_AIMDK_MSGS_MSG_MCACTION_SIT_DOWN_DEFAULT" . 2000)
    ("CONST_AIMDK_MSGS_MSG_MCACTION_SOFT_EMERGENCY_STOP" . 2) ("CONST_AIMDK_MSGS_MSG_MCACTION_STAND_BODY_CONTROL" . 201) ("CONST_AIMDK_MSGS_MSG_MCACTION_STAND_DEFAULT" . 200) ("CONST_AIMDK_MSGS_MSG_MCACTION_STAND_UP_DEFAULT" . 2005)
    ("CONST_AIMDK_MSGS_MSG_MCACTION_VR_REMOTE_CONTROLLER" . 400) ("CONST_AIMDK_MSGS_MSG_MCACTION_ZERO_TORQUE_DEFAULT" . 4) ("CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_IDLE" . 0) ("CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_RUNNING" . 100)
    ("CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_TRANSITION" . 200) ("CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_HEAD" . 4) ("CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_LEFT_HAND" . 1) ("CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_NONE" . 0)
    ("CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_RIGHT_HAND" . 2) ("CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_WAIST" . 8) ("CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_ADD" . 1001) ("CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_DELETE" . 1003)
    ("CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_DISABLE" . 2002) ("CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_ENABLE" . 2001) ("CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_MODIFY" . 1002) ("CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_CLAP_HAND" . 1008)
    ("CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_CLIPFIST" . 1009) ("CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_FLYING_KISS_HAND" . 1004) ("CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_HITCLAP" . 3015) ("CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BASSDANCE1" . 3013)
    ("CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BASSDANCE2" . 3014) ("CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BLOWKISS" . 3012) ("CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BOW" . 3001) ("CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_CHEER" . 3011)
    ("CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_CHESTWAVE" . 3010) ("CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_HANDX" . 3009) ("CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_HUG" . 3008) ("CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_LIGHTWAVE" . 3007)
    ("CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_LIKE" . 3002) ("CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_PHOTOPOSTURE" . 3018) ("CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_PHOTOTRIPPLEPOSTURE" . 3019) ("CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SAD" . 3006)
    ("CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SPEAK" . 3016) ("CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SWEATHEART" . 3004) ("CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_YE" . 3003) ("CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_POINT_HEAD" . 4001)
    ("CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_RAISE_HAND" . 1001) ("CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SALUTE" . 1013) ("CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SHAKE_HAND" . 1003) ("CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SHAKE_HEAD" . 4002)
    ("CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_TURN_WAVE_HAND" . 2001) ("CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_WAVE_HAND" . 1002) ("CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_CLOSED" . 0) ("CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_PLAYING" . 1)
    ("CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_STOPED" . 2) ("CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_CLOSURE" . 1) ("CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_LINES" . 2) ("CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_UNDEFINED" . 0)
    ("CONST_AIMDK_MSGS_MSG_REGION_REGION_UNDEFINED" . 0) ("CONST_AIMDK_MSGS_MSG_REGION_REGION_VIRTUAL_WALL" . 2) ("CONST_AIMDK_MSGS_MSG_REGION_REGION_WORKING_SPACE" . 1) ("CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_FALLBACK" . 4)
    ("CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_FALLBACK_MOVE" . 5) ("CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_INITIAL" . 0) ("CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_MOVE" . 2) ("CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_READY" . 1)
    ("CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_ROLLBACK" . 3) ("CONST_AIMDK_MSGS_MSG_TOUCHSTATE_IDLE" . 1) ("CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_ONCE" . 4) ("CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_TRIPLE" . 6)
    ("CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_TWICE" . 5) ("CONST_AIMDK_MSGS_MSG_TOUCHSTATE_SLIDE" . 3) ("CONST_AIMDK_MSGS_MSG_TOUCHSTATE_TOUCH" . 2) ("CONST_AIMDK_MSGS_MSG_TOUCHSTATE_UNKNOWN" . 0)
    ("CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_BACKGROUND_L1" . 1) ("CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_INTERACTION_L6" . 6) ("CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_MISSION_L4" . 4) ("CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SAFETY_L10" . 10)
    ("CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SERVICE_L2" . 2) ("CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SYSTEM_L7" . 7) ("CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_UNKNOWN" . 0) ("CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_WARNING_L8" . 8)
    ("CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ABNORMAL" . 70) ("CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ACTCUTE" . 150) ("CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ADORE" . 200) ("CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ANGRY" . 180)
    ("CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_BORING_1" . 60) ("CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CHARGE" . 220) ("CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CLOSE" . 40) ("CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CONFUSE" . 130)
    ("CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEADORE" . 210) ("CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEANGRY" . 190) ("CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEHAPPY_1" . 100) ("CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEHAPPY_2" . 101)
    ("CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_HAPPY" . 90) ("CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_OPEN" . 50) ("CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SAD" . 110) ("CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SERIOUS" . 160)
    ("CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SHOCK" . 140) ("CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SLEEPY" . 80) ("CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SYMPATHY" . 120) ("CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_THINKING" . 170)
    ("CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_BLINK" . 1) ("CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CALM_1" . 10) ("CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CALM_2" . 11) ("CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_1" . 30)
    ("CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_2" . 31) ("CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_3" . 32) ("CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_4" . 33) ("CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_GAME" . 20)
    ("CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_MODE_LOOP" . 2) ("CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_MODE_ONCE" . 1) ("CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_UNKNOWN" . 0) ("CONST_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST_EMOTION_MODE_LOOP" . 2)
    ("CONST_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST_EMOTION_MODE_ONCE" . 1) ("CONST_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST_EMOTION_MODE_LOOP" . 2) ("CONST_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST_EMOTION_MODE_ONCE" . 1) ("CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_BREATH" . 1)
    ("CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_CONSTANT" . 0) ("CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_FLASH" . 2) ("CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_FLOW" . 3) ("CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_MAX" . 4)
    ("CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32" . 7) ("CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64" . 8) ("CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16" . 3) ("CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32" . 5)
    ("CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8" . 1) ("CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16" . 4) ("CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32" . 6) ("CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8" . 2)
  ))
(defparameter *official-records*
  '(
    "aimdk_msgs/msg/AgentProperties" "aimdk_msgs/msg/AgentPropertiesValue" "aimdk_msgs/msg/AgentPropertyIdType" "aimdk_msgs/msg/AudioCapture"
    "aimdk_msgs/msg/AudioData" "aimdk_msgs/msg/AudioFile" "aimdk_msgs/msg/AudioInfo" "aimdk_msgs/msg/AudioPlayback"
    "aimdk_msgs/msg/AudioVadStateType" "aimdk_msgs/msg/CommonRequest" "aimdk_msgs/msg/CommonResponse" "aimdk_msgs/msg/CommonState"
    "aimdk_msgs/msg/CommonTaskResponse" "aimdk_msgs/msg/CurrentVersion" "aimdk_msgs/msg/DomainErrorState" "aimdk_msgs/msg/FaceEmojiStatus"
    "aimdk_msgs/msg/FocusRequester" "aimdk_msgs/msg/FocusResponse" "aimdk_msgs/msg/HRPoint" "aimdk_msgs/msg/HandCommand"
    "aimdk_msgs/msg/HandCommandArray" "aimdk_msgs/msg/HandState" "aimdk_msgs/msg/HandStateArray" "aimdk_msgs/msg/HandTouchSensorData"
    "aimdk_msgs/msg/HandType" "aimdk_msgs/msg/JointCommand" "aimdk_msgs/msg/JointCommandArray" "aimdk_msgs/msg/JointState"
    "aimdk_msgs/msg/JointStateArray" "aimdk_msgs/msg/McAction" "aimdk_msgs/msg/McActionCommand" "aimdk_msgs/msg/McActionInfo"
    "aimdk_msgs/msg/McActionStatus" "aimdk_msgs/msg/McControlArea" "aimdk_msgs/msg/McInputAction" "aimdk_msgs/msg/McInputSource"
    "aimdk_msgs/msg/McLocomotionVelocity" "aimdk_msgs/msg/McPresetMotion" "aimdk_msgs/msg/MessageHeader" "aimdk_msgs/msg/NaviPoint"
    "aimdk_msgs/msg/Path" "aimdk_msgs/msg/PlayStateChange" "aimdk_msgs/msg/PlayStateType" "aimdk_msgs/msg/PlayTtsRequest"
    "aimdk_msgs/msg/PlayTtsResponse" "aimdk_msgs/msg/PmuState" "aimdk_msgs/msg/ProcessedAudioOutput" "aimdk_msgs/msg/QRCode"
    "aimdk_msgs/msg/QRPoint" "aimdk_msgs/msg/Region" "aimdk_msgs/msg/RequestHeader" "aimdk_msgs/msg/ResponseHeader"
    "aimdk_msgs/msg/RobotResource" "aimdk_msgs/msg/SlaveDevice" "aimdk_msgs/msg/SystemStatus" "aimdk_msgs/msg/TouchState"
    "aimdk_msgs/msg/TtsPriorityLevel" "aimdk_msgs/srv/AbandonAudioFocus_Request" "aimdk_msgs/srv/AbandonAudioFocus_Response" "aimdk_msgs/srv/ExecuteActionResource_Request"
    "aimdk_msgs/srv/ExecuteActionResource_Response" "aimdk_msgs/srv/GetAllJointState_Request" "aimdk_msgs/srv/GetAllJointState_Response" "aimdk_msgs/srv/GetCurrentInputSource_Request"
    "aimdk_msgs/srv/GetCurrentInputSource_Response" "aimdk_msgs/srv/GetHandType_Request" "aimdk_msgs/srv/GetHandType_Response" "aimdk_msgs/srv/GetMcAction_Request"
    "aimdk_msgs/srv/GetMcAction_Response" "aimdk_msgs/srv/GetMicSourceRequest_Request" "aimdk_msgs/srv/GetMicSourceRequest_Response" "aimdk_msgs/srv/GetMute_Request"
    "aimdk_msgs/srv/GetMute_Response" "aimdk_msgs/srv/GetRobotResources_Request" "aimdk_msgs/srv/GetRobotResources_Response" "aimdk_msgs/srv/GetStoredMapByName_Request"
    "aimdk_msgs/srv/GetStoredMapByName_Response" "aimdk_msgs/srv/GetSystemState_Request" "aimdk_msgs/srv/GetSystemState_Response" "aimdk_msgs/srv/GetVolume_Request"
    "aimdk_msgs/srv/GetVolume_Response" "aimdk_msgs/srv/MigrateSystemState_Request" "aimdk_msgs/srv/MigrateSystemState_Response" "aimdk_msgs/srv/PlayAudioFile_Request"
    "aimdk_msgs/srv/PlayAudioFile_Response" "aimdk_msgs/srv/PlayEmoji_Request" "aimdk_msgs/srv/PlayEmoji_Response" "aimdk_msgs/srv/PlayTts_Request"
    "aimdk_msgs/srv/PlayTts_Response" "aimdk_msgs/srv/PlayVideoGroup_Request" "aimdk_msgs/srv/PlayVideoGroup_Response" "aimdk_msgs/srv/PlayVideo_Request"
    "aimdk_msgs/srv/PlayVideo_Response" "aimdk_msgs/srv/RequestAudioFocus_Request" "aimdk_msgs/srv/RequestAudioFocus_Response" "aimdk_msgs/srv/SetAgentPropertiesRequest_Request"
    "aimdk_msgs/srv/SetAgentPropertiesRequest_Response" "aimdk_msgs/srv/SetMcAction_Request" "aimdk_msgs/srv/SetMcAction_Response" "aimdk_msgs/srv/SetMcInputSource_Request"
    "aimdk_msgs/srv/SetMcInputSource_Response" "aimdk_msgs/srv/SetMcPresetMotion_Request" "aimdk_msgs/srv/SetMcPresetMotion_Response" "aimdk_msgs/srv/SetMicSourceRequest_Request"
    "aimdk_msgs/srv/SetMicSourceRequest_Response" "aimdk_msgs/srv/SetMute_Request" "aimdk_msgs/srv/SetMute_Response" "aimdk_msgs/srv/SetPmuLed_Request"
    "aimdk_msgs/srv/SetPmuLed_Response" "aimdk_msgs/srv/SetVolume_Request" "aimdk_msgs/srv/SetVolume_Response" "builtin_interfaces/msg/Time"
    "geometry_msgs/msg/Point" "geometry_msgs/msg/Point32" "geometry_msgs/msg/Polygon" "geometry_msgs/msg/Pose"
    "geometry_msgs/msg/Pose2D" "geometry_msgs/msg/PoseWithCovariance" "geometry_msgs/msg/Quaternion" "geometry_msgs/msg/Twist"
    "geometry_msgs/msg/TwistWithCovariance" "geometry_msgs/msg/Vector3" "nav_msgs/msg/MapMetaData" "nav_msgs/msg/Odometry"
    "sensor_msgs/msg/CameraInfo" "sensor_msgs/msg/CompressedImage" "sensor_msgs/msg/Image" "sensor_msgs/msg/Imu"
    "sensor_msgs/msg/PointCloud2" "sensor_msgs/msg/PointField" "sensor_msgs/msg/RegionOfInterest" "std_msgs/msg/Header"
    "std_msgs/msg/String"
  ))
(defparameter *routes*
  '(
    "/agent/process_audio_output" "/aima/hal/imu/chest/state" "/aima/hal/imu/torso/state" "/aima/hal/joint/arm/command"
    "/aima/hal/joint/arm/state" "/aima/hal/joint/hand/command" "/aimdk_5Fmsgs/srv/GetAllJointState" "/aimdk_5Fmsgs/srv/GetCurrentInputSource"
    "/aimdk_5Fmsgs/srv/GetHandType" "/aimdk_5Fmsgs/srv/GetMcAction" "/aimdk_5Fmsgs/srv/GetMute" "/aima/hal/joint/arm/command"
    "/aima/hal/joint/hand/command" "/aima/hal/joint/head/command" "/aima/hal/joint/leg/command" "/aima/hal/joint/waist/command"
  ))
(defparameter *rt-operations*
  '(
  ))
(defparameter *feedback-routes* '(
    "/agent/process_audio_output" "/aima/hal/imu/chest/state" "/aima/hal/imu/torso/state" "/aima/hal/joint/arm/command"
    "/aima/hal/joint/arm/state" "/aima/hal/joint/hand/command"
  ))
(defparameter *command-routes* '(
    "/aimdk_5Fmsgs/srv/GetAllJointState" "/aimdk_5Fmsgs/srv/GetCurrentInputSource" "/aimdk_5Fmsgs/srv/GetHandType" "/aimdk_5Fmsgs/srv/GetMcAction"
    "/aimdk_5Fmsgs/srv/GetMute" "/aima/hal/joint/head/command" "/aima/hal/joint/leg/command" "/aima/hal/joint/waist/command"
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
(defparameter *sample-frame* #(0 1 0 0 6 0 0 0 102 114 97 109 101 0 0 0 0 0 0 0 0 0 0 0 0 0 224 63 0 0 0 0 0 0 208 191 0 0 0 0 0 0 252 63 1 1))
(defparameter *record-fields*
  (list
   (list :position 1 0 20 8 nil #(0 0 0 0 0 0 224 63))
   (list :velocity 2 0 28 8 nil #(0 0 0 0 0 0 208 191))
   (list :effort 3 0 36 8 nil #(0 0 0 0 0 0 252 63))
   (list :error-code 4 0 44 2 nil #(1 1))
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
      (funcall (robot-client-transport client) "agibot.version")
      *default-version*))

(defun robot-profile (client)
  (if (not *has-profile*) 0
      (if (robot-client-transport client)
          (funcall (robot-client-transport client) "agibot.profile")
          *default-profile-id*)))

(defun robot-encode-wire (client type-id payload &optional big-endian)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "agibot.cdr.encode" type-id big-endian (robot-client-memory-index client) payload)
      (values 0 (copy-seq payload))))

(defun robot-decode-wire (client type-id wire &optional rmw-buffer)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "agibot.cdr.decode" type-id rmw-buffer (robot-client-memory-index client) wire)
      (values 0 (copy-seq wire))))

(defun robot-feedback-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "agibot.feedback.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-feedback-take (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "agibot.feedback.take" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 #())))

(defun robot-command-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "agibot.command.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-command-result (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "agibot.command.result" (robot-client-capability client) (robot-client-memory-index client) req)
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

(defparameter *domain-dof* 32)
(defparameter *domain-control-hz* 500)
(defparameter *aimdk-action-idle* 0)
(defparameter *aimdk-action-joint-control* 1)
(defparameter *aimdk-action-whole-body* 2)
(defparameter *aimdk-hand-omni* 1)
(defparameter *aimdk-audio-duplex* 2)
(defparameter *aimdk-power-active* 1)
(defparameter *aimdk-safety-ok* 0)
(defparameter *aimdk-safety-estop* 3)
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
;; Record AimdkLifecycleCmd: AimDK action mode and dual-arm lifecycle command
(defstruct aimdk-lifecycle-cmd (action-mode-code 2) (power-domain-idx 1) (enable-motion-bit 1) (head-follow-bit 1) (watchdog-ms 100))
(defun aimdk-lifecycle-cmd-validate (r)
  (and (aimdk-lifecycle-cmd-p r) (let ((v (aimdk-lifecycle-cmd-action-mode-code r))) (and (integerp v) (<= 0 v 8))) (let ((v (aimdk-lifecycle-cmd-power-domain-idx r))) (and (integerp v) (<= 0 v 7))) (let ((v (aimdk-lifecycle-cmd-enable-motion-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (aimdk-lifecycle-cmd-head-follow-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (aimdk-lifecycle-cmd-watchdog-ms r))) (and (integerp v) (<= 10 v 5000)))))
(defun aimdk-lifecycle-cmd-encode (r)
  (when (aimdk-lifecycle-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464992257)
      (wros-write-i32-le out 4 (aimdk-lifecycle-cmd-action-mode-code r))
      (wros-write-i32-le out 8 (aimdk-lifecycle-cmd-power-domain-idx r))
      (wros-write-i32-le out 12 (aimdk-lifecycle-cmd-enable-motion-bit r))
      (wros-write-i32-le out 16 (aimdk-lifecycle-cmd-head-follow-bit r))
      (wros-write-i32-le out 20 (aimdk-lifecycle-cmd-watchdog-ms r))
      out)))
(defun aimdk-lifecycle-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464992257))
    (let ((r (make-aimdk-lifecycle-cmd :action-mode-code (wros-read-i32-le b 4) :power-domain-idx (wros-read-i32-le b 8) :enable-motion-bit (wros-read-i32-le b 12) :head-follow-bit (wros-read-i32-le b 16) :watchdog-ms (wros-read-i32-le b 20))))
      (when (aimdk-lifecycle-cmd-validate r) r))))
;; Record AimdkWholeBodyJointCmd: 500Hz AimDK humanoid whole-body joint trajectory setpoint
(defstruct aimdk-whole-body-joint-cmd (limb-group-idx 1) (joint-slot-idx 6) (pos-target-mrad 520) (vel-limit-mrad-s 1200) (effort-limit-mnm 22000))
(defun aimdk-whole-body-joint-cmd-validate (r)
  (and (aimdk-whole-body-joint-cmd-p r) (let ((v (aimdk-whole-body-joint-cmd-limb-group-idx r))) (and (integerp v) (<= 0 v 5))) (let ((v (aimdk-whole-body-joint-cmd-joint-slot-idx r))) (and (integerp v) (<= 0 v 31))) (let ((v (aimdk-whole-body-joint-cmd-pos-target-mrad r))) (and (integerp v) (<= -3142 v 3142))) (let ((v (aimdk-whole-body-joint-cmd-vel-limit-mrad-s r))) (and (integerp v) (<= -6000 v 6000))) (let ((v (aimdk-whole-body-joint-cmd-effort-limit-mnm r))) (and (integerp v) (<= -150000 v 150000)))))
(defun aimdk-whole-body-joint-cmd-encode (r)
  (when (aimdk-whole-body-joint-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464992258)
      (wros-write-i32-le out 4 (aimdk-whole-body-joint-cmd-limb-group-idx r))
      (wros-write-i32-le out 8 (aimdk-whole-body-joint-cmd-joint-slot-idx r))
      (wros-write-i32-le out 12 (aimdk-whole-body-joint-cmd-pos-target-mrad r))
      (wros-write-i32-le out 16 (aimdk-whole-body-joint-cmd-vel-limit-mrad-s r))
      (wros-write-i32-le out 20 (aimdk-whole-body-joint-cmd-effort-limit-mnm r))
      out)))
(defun aimdk-whole-body-joint-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464992258))
    (let ((r (make-aimdk-whole-body-joint-cmd :limb-group-idx (wros-read-i32-le b 4) :joint-slot-idx (wros-read-i32-le b 8) :pos-target-mrad (wros-read-i32-le b 12) :vel-limit-mrad-s (wros-read-i32-le b 16) :effort-limit-mnm (wros-read-i32-le b 20))))
      (when (aimdk-whole-body-joint-cmd-validate r) r))))
;; Record AimdkDexHandCmd: AgiBot dexterous 5-finger hand grasp and tactile force command
(defstruct aimdk-dex-hand-cmd (hand-side-code 1) (finger-mask 31) (closure-permille 680) (speed-permille 450) (tactile-cap-mn 8000))
(defun aimdk-dex-hand-cmd-validate (r)
  (and (aimdk-dex-hand-cmd-p r) (let ((v (aimdk-dex-hand-cmd-hand-side-code r))) (and (integerp v) (<= 0 v 1))) (let ((v (aimdk-dex-hand-cmd-finger-mask r))) (and (integerp v) (<= 0 v 31))) (let ((v (aimdk-dex-hand-cmd-closure-permille r))) (and (integerp v) (<= 0 v 1000))) (let ((v (aimdk-dex-hand-cmd-speed-permille r))) (and (integerp v) (<= 1 v 1000))) (let ((v (aimdk-dex-hand-cmd-tactile-cap-mn r))) (and (integerp v) (<= 100 v 25000)))))
(defun aimdk-dex-hand-cmd-encode (r)
  (when (aimdk-dex-hand-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464992259)
      (wros-write-i32-le out 4 (aimdk-dex-hand-cmd-hand-side-code r))
      (wros-write-i32-le out 8 (aimdk-dex-hand-cmd-finger-mask r))
      (wros-write-i32-le out 12 (aimdk-dex-hand-cmd-closure-permille r))
      (wros-write-i32-le out 16 (aimdk-dex-hand-cmd-speed-permille r))
      (wros-write-i32-le out 20 (aimdk-dex-hand-cmd-tactile-cap-mn r))
      out)))
(defun aimdk-dex-hand-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464992259))
    (let ((r (make-aimdk-dex-hand-cmd :hand-side-code (wros-read-i32-le b 4) :finger-mask (wros-read-i32-le b 8) :closure-permille (wros-read-i32-le b 12) :speed-permille (wros-read-i32-le b 16) :tactile-cap-mn (wros-read-i32-le b 20))))
      (when (aimdk-dex-hand-cmd-validate r) r))))
;; Record AimdkSystemTelemetry: AimDK joint state, chest IMU, and power telemetry
(defstruct aimdk-system-telemetry (system-state-code 2) (active-dof-cnt 32) (pack-voltage-mv 48200) (joint-pos-mrad 515) (safety-fault-mask 0))
(defun aimdk-system-telemetry-validate (r)
  (and (aimdk-system-telemetry-p r) (let ((v (aimdk-system-telemetry-system-state-code r))) (and (integerp v) (<= 0 v 8))) (let ((v (aimdk-system-telemetry-active-dof-cnt r))) (and (integerp v) (<= 1 v 32))) (let ((v (aimdk-system-telemetry-pack-voltage-mv r))) (and (integerp v) (<= 36000 v 58800))) (let ((v (aimdk-system-telemetry-joint-pos-mrad r))) (and (integerp v) (<= -3142 v 3142))) (let ((v (aimdk-system-telemetry-safety-fault-mask r))) (and (integerp v) (<= 0 v 255)))))
(defun aimdk-system-telemetry-encode (r)
  (when (aimdk-system-telemetry-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464992260)
      (wros-write-i32-le out 4 (aimdk-system-telemetry-system-state-code r))
      (wros-write-i32-le out 8 (aimdk-system-telemetry-active-dof-cnt r))
      (wros-write-i32-le out 12 (aimdk-system-telemetry-pack-voltage-mv r))
      (wros-write-i32-le out 16 (aimdk-system-telemetry-joint-pos-mrad r))
      (wros-write-i32-le out 20 (aimdk-system-telemetry-safety-fault-mask r))
      out)))
(defun aimdk-system-telemetry-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464992260))
    (let ((r (make-aimdk-system-telemetry :system-state-code (wros-read-i32-le b 4) :active-dof-cnt (wros-read-i32-le b 8) :pack-voltage-mv (wros-read-i32-le b 12) :joint-pos-mrad (wros-read-i32-le b 16) :safety-fault-mask (wros-read-i32-le b 20))))
      (when (aimdk-system-telemetry-validate r) r))))
;; Subsystem AimdkLifecycleClient: aimdk_msgs::srv::SetMcAction
(defstruct aimdk-lifecycle-client client (next-seq 1))
(defun aimdk-lifecycle-client-transition-mc-action (s cmd)
  (let ((wire (aimdk-lifecycle-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (aimdk-lifecycle-client-next-seq s))) (incf (aimdk-lifecycle-client-next-seq s)) (robot-submit-command-seq (aimdk-lifecycle-client-client s) seq wire)))))
;; Subsystem AimdkWholeBodyMotionClient: aimdk_msgs::msg::JointCommand
(defstruct aimdk-whole-body-motion-client client (next-seq 1))
(defun aimdk-whole-body-motion-client-publish-whole-body-joints (s cmd)
  (let ((wire (aimdk-whole-body-joint-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (aimdk-whole-body-motion-client-next-seq s))) (incf (aimdk-whole-body-motion-client-next-seq s)) (robot-submit-command-seq (aimdk-whole-body-motion-client-client s) seq wire)))))
;; Subsystem AimdkDexHandEffectorClient: aimdk_msgs::msg::HandCommand
(defstruct aimdk-dex-hand-effector-client client (next-seq 1))
(defun aimdk-dex-hand-effector-client-set-dex-hand-grasp (s cmd)
  (let ((wire (aimdk-dex-hand-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (aimdk-dex-hand-effector-client-next-seq s))) (incf (aimdk-dex-hand-effector-client-next-seq s)) (robot-submit-command-seq (aimdk-dex-hand-effector-client-client s) seq wire)))))
;; Subsystem AimdkSystemTelemetryClient: aimdk_msgs::msg::JointState
(defstruct aimdk-system-telemetry-client client (next-seq 1))
(defun aimdk-system-telemetry-client-decode-system-telemetry (s cmd)
  (let ((wire (aimdk-system-telemetry-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (aimdk-system-telemetry-client-next-seq s))) (incf (aimdk-system-telemetry-client-next-seq s)) (robot-submit-feedback-seq (aimdk-system-telemetry-client-client s) seq wire)))))
(defparameter *mujoco-submit-bytes* 288)
(defparameter *mujoco-result-bytes* 40)
(defparameter *mujoco-status-out-of-range* 13)
(defparameter *mujoco-nq* 38)
(defparameter *mujoco-nv* 37)
(defparameter *mujoco-nu* 31)
(defparameter *mujoco-direct-steps* 128)
(defparameter *native-method-chunks*
  (list
    ",AimdkClient::GetMcAction,AimdkClient::SetMcAction,AimdkClient::SetMcPreset,AimdkClient::SetMcInputSource,AimdkClient::GetJointState,AimdkClient::SendJointCommand,AimdkClient::SetHandCommand,AimdkClient::GetHandState,AimdkClient::SetWaistMove,AimdkClient::SetLocomotionVel,AimdkClient::GetImuChest,AimdkClient::GetImuTorso,AimdkClient::GetBatteryState,AimdkClient::TriggerEmergencyStop,AimdkClient::SetHeadGaze,AimdkClient::PlayAudioSegment,AimdkClient::GetTouchSensor,AimdkClient::ClearFault,"
  ))
(defparameter *native-group-chunks*
  (list
    ",aimdk_msgs,aimdk_mc,aimdk_hand,aimdk_hal,"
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
