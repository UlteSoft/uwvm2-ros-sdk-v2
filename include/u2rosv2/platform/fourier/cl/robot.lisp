;; Complete Common Lisp (SBCL) robot bindings, ObservationRecord, DriverEnvelope, and RobotClient for fourier.
(unless (find-package :uwrosv2-obs) (load "uwrosv2/platform/fourier/observation.lisp" :verbose nil :print nil))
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
           :*fourier-fsm-passive*
           :*fourier-fsm-stand-up*
           :*fourier-fsm-walk*
           :*fourier-fsm-rl-control*
           :*fourier-pd-low-level*
           :*fourier-hand-left*
           :*fourier-hand-right*
           :*fourier-upper-active*
           :fourier-fsm-state-cmd :make-fourier-fsm-state-cmd :fourier-fsm-state-cmd-validate :fourier-fsm-state-cmd-encode :fourier-fsm-state-cmd-decode
           :fourier-whole-body-pd-cmd :make-fourier-whole-body-pd-cmd :fourier-whole-body-pd-cmd-validate :fourier-whole-body-pd-cmd-encode :fourier-whole-body-pd-cmd-decode
           :fourier-dex-hand-cmd :make-fourier-dex-hand-cmd :fourier-dex-hand-cmd-validate :fourier-dex-hand-cmd-encode :fourier-dex-hand-cmd-decode
           :fourier-aurora-telemetry :make-fourier-aurora-telemetry :fourier-aurora-telemetry-validate :fourier-aurora-telemetry-encode :fourier-aurora-telemetry-decode
           :make-fourier-fsm-lifecycle-client :fourier-fsm-lifecycle-client-set-aurora-fsm-state
           :make-fourier-whole-body-pd-client :fourier-whole-body-pd-client-set-joint-pd-command
           :make-fourier-dex-hand-client :fourier-dex-hand-client-set-dex-hand-fingers
           :make-fourier-aurora-telemetry-client :fourier-aurora-telemetry-client-decode-aurora-state
           :*mujoco-submit-bytes* :*mujoco-result-bytes* :*mujoco-status-out-of-range*
           :*mujoco-nq* :*mujoco-nv* :*mujoco-nu* :*mujoco-direct-steps*
           :has-native-method :has-native-group
           :mujoco-admit-target-mrad :mujoco-compute-pd-milli
           :mujoco-encode-driver-submit :mujoco-decode-driver-result
           ))
(in-package :uwrosv2-robot)
(defparameter *extension-module* "uwvm_ros_v2.platform_extension.fourier.v1")
(defparameter *default-version* 262401)
(defparameter *default-profile-id* 2370013281)
(defparameter *has-profile* t)
(defparameter *has-rt* nil)
(defparameter *profile-count* 107)
(defparameter *wire-type-count* 45)
(defparameter *official-record-count* 45)
(defparameter *official-constant-count* 13)
(defparameter *route-count* 7172)
(defparameter *route-sample-count* 16)
(defparameter *feedback-route-count* 229)
(defparameter *command-route-count* 6943)
(defparameter *rt-op-count* 0)
(defparameter *native-method-count* 16)
(defparameter *operations*
  '(
    "fourier.version" "fourier.profile" "fourier.wire.decode" "fourier.wire.encode"
    "fourier.feedback.submit" "fourier.feedback.take" "fourier.command.submit" "fourier.command.result"
  ))
(defparameter *profiles*
  '(
    ("PROFILE_AURORA_CLIENT_0_1_1" . 2892376631) ("PROFILE_AURORA_CLIENT_0_1_8" . 2741378060) ("PROFILE_AURORA_1_3_0" . 2011830247) ("PROFILE_AURORA_1_3_0_MAIN" . 2376261751)
    ("PROFILE_AURORA_4_0_6" . 3978289731) ("PROFILE_AURORA_4_0_6_INTEGRATION" . 4240708892) ("PROFILE_AURORA_4_1_0" . 2353235662) ("PROFILE_AURORA_4_1_1" . 2370013281)
    ("PROFILE_AURORA_4_1_1_PREMERGE" . 3803469215) ("PROFILE_DEXHAND_0_2_2" . 2943553531) ("PROFILE_DEXHAND_0_2_4" . 3044219245) ("PROFILE_DHX_0_0_2" . 1420821209)
    ("PROFILE_DYNALINK_GR1_0_0_0" . 1436029982) ("PROFILE_DYNALINK_GR2_0_0_0" . 1218649427) ("PROFILE_DYNALINK_M4_0_0_0" . 1017925311) ("PROFILE_DYNALINK_N1_4_0_0" . 3786196247)
    ("PROFILE_FSA_CPP_2_0_0_2" . 1514622335) ("PROFILE_FSA_CPP_3_0_0_15" . 411255628) ("PROFILE_FSA_0_1_1" . 578879137) ("PROFILE_FSA_0_2_4" . 3668693491)
    ("PROFILE_FSA_0_2_6" . 3702248729) ("PROFILE_FSA_0_2_7" . 3685471110) ("PROFILE_FSA_0_2_8" . 3870024919) ("PROFILE_FSA_0_2_9" . 3853247300)
    ("PROFILE_FSA_0_3_1" . 4174293867) ("PROFILE_FSA_0_3_10" . 139968577) ("PROFILE_FSA_0_3_11" . 123190958) ("PROFILE_FSA_0_3_12" . 106413339)
    ("PROFILE_FSA_0_3_13" . 89635720) ("PROFILE_FSA_0_3_14" . 207079053) ("PROFILE_FSA_0_3_15" . 190301434) ("PROFILE_FSA_0_3_16" . 173523815)
    ("PROFILE_FSA_0_3_17" . 156746196) ("PROFILE_FSA_0_3_2" . 4191071486) ("PROFILE_FSA_0_3_3" . 4207849105) ("PROFILE_FSA_0_3_6" . 4258181962)
    ("PROFILE_FSA_0_3_7" . 4274959581) ("PROFILE_FSA_0_3_8" . 4023295296) ("PROFILE_FSA_0_3_9" . 4040072915) ("PROFILE_GRX_CLIENT_0_1_0" . 2637727115)
    ("PROFILE_GRX_CLIENT_0_1_1" . 2620949496) ("PROFILE_GRX_CLIENT_0_1_1_RC_3" . 3537502543) ("PROFILE_GRX_CLIENT_0_1_1_RC_6" . 3453614448) ("PROFILE_GRX_CLIENT_0_1_2" . 2671282353)
    ("PROFILE_GRX_CLIENT_0_1_3" . 2654504734) ("PROFILE_GRX_CLIENT_0_1_4" . 2704837591) ("PROFILE_GRX_CLIENT_0_1_5" . 2688059972) ("PROFILE_GRX_CLIENT_0_2_0_DEVEL" . 2570195493)
    ("PROFILE_GRX_CLIENT_0_2_0_MAIN" . 4250951320) ("PROFILE_GRX_CLIENT_0_2_0A1" . 2055065136) ("PROFILE_GRX_CLIENT_0_2_0A3" . 2088620374) ("PROFILE_GRX_CLIENT_0_2_0A4" . 2138953231)
    ("PROFILE_GRX_CLIENT_0_2_0A5" . 2122175612) ("PROFILE_GRX_CLIENT_0_2_0A6" . 2172508469) ("PROFILE_GRX_CLIENT_0_2_0A7" . 2155730850) ("PROFILE_GRX_CLIENT_0_2_0A8" . 2206063707)
    ("PROFILE_GRX_DDS_0_1_0B0" . 89502285) ("PROFILE_GRX_DDS_0_1_2B0" . 3666791687) ("PROFILE_GRX_DDS_0_1_3B0" . 3818782136) ("PROFILE_GRX_DDS_0_1_4B0" . 1216222561)
    ("PROFILE_GRX_DDS_0_1_5B0" . 3795812666) ("PROFILE_GRX_DDS_0_1_6B0" . 2645976731) ("PROFILE_GRX_DDS_0_1_7B0" . 660877708) ("PROFILE_GRX_DDS_0_1_8B0" . 2353285429)
    ("PROFILE_GRX_DDS_0_1_9B0" . 627565646) ("PROFILE_GRX_DDS_0_2_1A0" . 2549930728) ("PROFILE_GRX_DDS_0_2_2A0" . 1206630649) ("PROFILE_GRX_DDS_0_2_3A0" . 986543986)
    ("PROFILE_GRX_DDS_0_2_3B0" . 885731177) ("PROFILE_GRX_DDS_0_2_4A0" . 1643297115) ("PROFILE_GRX_DDS_0_2_4B0" . 3488290752) ("PROFILE_GRX_DDS_0_2_5_DEV1" . 3026990059)
    ("PROFILE_GRX_DDS_0_2_5B0" . 1178422479) ("PROFILE_GRX_DDS_0_2_6_DEV1" . 3331445604) ("PROFILE_GRX_DDS_0_2_6_DEV2" . 3381778461) ("PROFILE_GRX_DDS_0_2_6B0" . 2328258414)
    ("PROFILE_GRX_DDS_0_2_7A0" . 2007358942) ("PROFILE_GRX_DDS_0_2_7B0" . 1906546133) ("PROFILE_GRX_DDS_0_2_8_DEV1" . 962966290) ("PROFILE_GRX_DDS_0_2_8A0" . 2622535367)
    ("PROFILE_GRX_DDS_0_2_8B0" . 172561708) ("PROFILE_GRX_DEPLOY_0_0_0" . 1209231448) ("PROFILE_NOETIC_0_0_0" . 2478883527) ("PROFILE_NOETIC_0_0_0_FEATURE_STAND" . 3090560993)
    ("PROFILE_ROCS_1_1_3" . 2261680913) ("PROFILE_ROCS_1_1_4" . 2278458532) ("PROFILE_ROCS_1_2_0" . 341653109) ("PROFILE_ROCS_1_2_1" . 324875490)
    ("PROFILE_ROCS_1_2_2" . 308097871) ("PROFILE_ROCS_1_2_3" . 291320252) ("PROFILE_ROCS_1_2_4" . 274542633) ("PROFILE_ROCS_1_2_6" . 240987395)
    ("PROFILE_ROCS_1_2_7" . 224209776) ("PROFILE_ROCS_1_2_8" . 475874061) ("PROFILE_ROCS_1_3_0" . 2910900622) ("PROFILE_ROCS_1_3_1" . 2927678241)
    ("PROFILE_ROCS_1_3_10" . 3318498243) ("PROFILE_ROCS_1_3_11" . 3301720624) ("PROFILE_ROCS_1_3_2" . 2877345384) ("PROFILE_ROCS_1_3_3" . 2894123003)
    ("PROFILE_ROCS_1_3_4" . 2978011098) ("PROFILE_ROCS_1_3_5" . 2994788717) ("PROFILE_ROCS_1_3_6" . 2944455860) ("PROFILE_ROCS_1_3_7" . 2961233479)
    ("PROFILE_ROCS_1_3_8" . 2776679670) ("PROFILE_ROCS_1_3_9" . 2793457289) ("PROFILE_WEBOTS_0_0_1" . 2437704512)
  ))
(defparameter *wire-types*
  '(
    ("WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE_RESULT" . 55612778) ("WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND" . 266683178) ("WIRE_TYPE_FOURIER_AURORA_MSG_LEASERESULT" . 291363906) ("WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES_RESULT" . 330320585)
    ("WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODEENTRY" . 365132990) ("WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND_RESULT" . 439292324) ("WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTMATCHSTATUS" . 533032029) ("WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND_RESULT" . 576723152)
    ("WIRE_TYPE_FOURIER_AURORA_MSG_MESSAGEHEADER" . 769455799) ("WIRE_TYPE_FOURIER_BRIDGE_MSG_RESULT" . 869664793) ("WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE_RESULT" . 995209720) ("WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA" . 1180376929)
    ("WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES" . 1188020143) ("WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANSTATEENTRY" . 1201726192) ("WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA" . 1260248895) ("WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE" . 1520577427)
    ("WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND" . 1602578552) ("WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE" . 1616528380) ("WIRE_TYPE_FOURIER_AURORA_MSG_ROBOTINFO" . 1764886989) ("WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLLERPARAM" . 1799113704)
    ("WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA_RESULT" . 1983510070) ("WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATEENTRY" . 2112844464) ("WIRE_TYPE_FOURIER_AURORA_MSG_STATEINFO" . 2245434116) ("WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE" . 2283311854)
    ("WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPSTATE" . 2375212114) ("WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANCOMMAND" . 2486149816) ("WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE" . 2565791024) ("WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND_RESULT" . 2728161305)
    ("WIRE_TYPE_FOURIER_AURORA_MSG_OPERATIONRESULT" . 2734410941) ("WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND" . 2788916863) ("WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE_RESULT" . 2954359500) ("WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND" . 3088926404)
    ("WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA_RESULT" . 3236017369) ("WIRE_TYPE_FOURIER_AURORA_MSG_GROUPOVERRIDEPARAM" . 3236428031) ("WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTSTATUS" . 3326552388) ("WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND_RESULT" . 3355762774)
    ("WIRE_TYPE_FOURIER_AURORA_MSG_CONNECTIONOPTIONS" . 3577675531) ("WIRE_TYPE_FOURIER_AURORA_MSG_LEASEOPTION" . 3627151910) ("WIRE_TYPE_FOURIER_AURORA_MSG_AUTHORITYRESOURCESTATUS" . 4017605162) ("WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE_RESULT" . 4069950077)
    ("WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA_RESULT" . 4158059459) ("WIRE_TYPE_FOURIER_AURORA_MSG_JOINTCOMMAND" . 4186617398) ("WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPCOMMAND" . 4189478350) ("WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA" . 4255332106)
    ("WIRE_TYPE_FOURIER_BRIDGE_MSG_ARGUMENTS" . 4294830324)
  ))
(defparameter *official-constants*
  '(
    ("CONST_FOURIER_FSMSTATE_PASSIVE" . 0) ("CONST_FOURIER_FSMSTATE_PD_STAND" . 1) ("CONST_FOURIER_FSMSTATE_WALK" . 2) ("CONST_FOURIER_FSMSTATE_RL_LOCOMOTION" . 10)
    ("CONST_FOURIER_UPPERBODYMODE_IDLE" . 0) ("CONST_FOURIER_UPPERBODYMODE_ACTUATED" . 1) ("CONST_FOURIER_HANDSIDE_LEFT" . 0) ("CONST_FOURIER_HANDSIDE_RIGHT" . 1)
    ("CONST_FOURIER_CONTROLMODE_TORQUE" . 0) ("CONST_FOURIER_CONTROLMODE_VELOCITY" . 1) ("CONST_FOURIER_CONTROLMODE_POSITION" . 2) ("CONST_FOURIER_CONTROLMODE_PD_IMPEDANCE" . 3)
    ("CONST_FOURIER_AURORASTATUS_OK" . 0)
  ))
(defparameter *official-records*
  '(
    "fourier_aurora/msg/AuroraState" "fourier_aurora/msg/AuroraState_Result" "fourier_aurora/msg/AuthorityResourceStatus" "fourier_aurora/msg/BaseData"
    "fourier_aurora/msg/BaseData_Result" "fourier_aurora/msg/CartesianCommand" "fourier_aurora/msg/CartesianStateEntry" "fourier_aurora/msg/ConnectionOptions"
    "fourier_aurora/msg/ContactData" "fourier_aurora/msg/ContactData_Result" "fourier_aurora/msg/ControlGroupCommand" "fourier_aurora/msg/ControlGroupCommand_Result"
    "fourier_aurora/msg/ControlGroupState" "fourier_aurora/msg/ControlGroupStateEntry" "fourier_aurora/msg/ControlGroupState_Result" "fourier_aurora/msg/ControllerParam"
    "fourier_aurora/msg/EndpointMatchStatus" "fourier_aurora/msg/EndpointStatus" "fourier_aurora/msg/ErrorCodeEntry" "fourier_aurora/msg/ErrorCodes"
    "fourier_aurora/msg/ErrorCodes_Result" "fourier_aurora/msg/EstimatorData" "fourier_aurora/msg/EstimatorData_Result" "fourier_aurora/msg/GroupOverrideParam"
    "fourier_aurora/msg/JointCommand" "fourier_aurora/msg/LeaseOption" "fourier_aurora/msg/LeaseResult" "fourier_aurora/msg/MessageHeader"
    "fourier_aurora/msg/MotionCommand" "fourier_aurora/msg/MotionCommand_Result" "fourier_aurora/msg/MotionState" "fourier_aurora/msg/MotionState_Result"
    "fourier_aurora/msg/MotorConfigurationCommand" "fourier_aurora/msg/MotorConfigurationCommand_Result" "fourier_aurora/msg/MotorConfigurationGroupCommand" "fourier_aurora/msg/MotorConfigurationGroupState"
    "fourier_aurora/msg/MotorConfigurationState" "fourier_aurora/msg/MotorConfigurationState_Result" "fourier_aurora/msg/OperationResult" "fourier_aurora/msg/RobotInfo"
    "fourier_aurora/msg/StateInfo" "fourier_aurora/msg/SubControllerCommand" "fourier_aurora/msg/SubControllerCommand_Result" "fourier_bridge/msg/Arguments"
    "fourier_bridge/msg/Result"
  ))
(defparameter *routes*
  '(
    "/aurora_state" "/base_data_pub" "/contact_data_pub" "/dds/aurora_state"
    "/dds/base_data_pub" "/dds/contact_data_pub" "/fourier_aurora_client/AuroraClient/get_base_data" "/fourier_aurora_client/AuroraClient/get_cartesian_state"
    "/fourier_aurora_client/AuroraClient/get_contact_data" "/fourier_aurora_client/AuroraClient/get_fsm_state" "/fourier_aurora_client/AuroraClient/get_group_state" "/fourier_aurora_client/AuroraClient/close"
    "/fourier_aurora_client/AuroraClient/set_fsm_state" "/fourier_aurora_client/AuroraClient/set_joint_positions" "/fourier_aurora_client/AuroraClient/set_motor_cfg" "/fourier_aurora_client/AuroraClient/set_stand_pose"
  ))
(defparameter *rt-operations*
  '(
  ))
(defparameter *feedback-routes* '(
    "/aurora_state" "/base_data_pub" "/contact_data_pub" "/dds/aurora_state"
    "/dds/base_data_pub" "/dds/contact_data_pub"
  ))
(defparameter *command-routes* '(
    "/fourier_aurora_client/AuroraClient/get_base_data" "/fourier_aurora_client/AuroraClient/get_cartesian_state" "/fourier_aurora_client/AuroraClient/get_contact_data" "/fourier_aurora_client/AuroraClient/get_fsm_state"
    "/fourier_aurora_client/AuroraClient/get_group_state" "/fourier_aurora_client/AuroraClient/close" "/fourier_aurora_client/AuroraClient/set_fsm_state" "/fourier_aurora_client/AuroraClient/set_joint_positions"
    "/fourier_aurora_client/AuroraClient/set_motor_cfg" "/fourier_aurora_client/AuroraClient/set_stand_pose"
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
(defparameter *sample-frame* #(74 190 197 47 23 237 209 31 0 0 0 1 0 0 0 6 0 0 0 2 0 0 0 0 0 0 0 0 191 192 0 0 0 0 0 0 0 0 0 0 0 0 0 0 63 224 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 63 208 0 0 0 0 0 0 63 232 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0))
(defparameter *record-fields*
  (list
   (list :timestamp 0 0 8 8 t #(6 0 0 0 1 0 0 0))
   (list :q 2 1 28 8 t #(0 0 0 0 0 0 192 191))
   (list :q-dot 3 1 44 8 t #(0 0 0 0 0 0 224 63))
   (list :lf-touch 7 0 132 8 t #(0 0 0 0 0 0 208 63))
   (list :rf-touch 8 0 140 8 t #(0 0 0 0 0 0 232 63))
  ))

(defun sample-observation ()
  (mapcar (lambda (f) (cons (first f) (copy-seq (seventh f)))) *record-fields*))

(defun decode-observation (data)
  (when (typep data 'sequence)
    (let ((n (length data)) (acc (list (cons :_wire (copy-seq data)))))
      (dolist (f *record-fields* (nreverse acc))
        (let* ((loc (list nil nil)) (v (uwrosv2-obs:project-bytes data n 2 (second f) (third f) loc)))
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
      (funcall (robot-client-transport client) "fourier.version")
      *default-version*))

(defun robot-profile (client)
  (if (not *has-profile*) 0
      (if (robot-client-transport client)
          (funcall (robot-client-transport client) "fourier.profile")
          *default-profile-id*)))

(defun robot-encode-wire (client type-id payload &optional big-endian)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "fourier.wire.encode" type-id big-endian (robot-client-memory-index client) payload)
      (values 0 (copy-seq payload))))

(defun robot-decode-wire (client type-id wire &optional rmw-buffer)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "fourier.wire.decode" type-id rmw-buffer (robot-client-memory-index client) wire)
      (values 0 (copy-seq wire))))

(defun robot-feedback-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "fourier.feedback.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-feedback-take (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "fourier.feedback.take" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 #())))

(defun robot-command-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "fourier.command.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-command-result (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "fourier.command.result" (robot-client-capability client) (robot-client-memory-index client) req)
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
(defparameter *fourier-fsm-passive* 0)
(defparameter *fourier-fsm-stand-up* 1)
(defparameter *fourier-fsm-walk* 2)
(defparameter *fourier-fsm-rl-control* 10)
(defparameter *fourier-pd-low-level* 1)
(defparameter *fourier-hand-left* 0)
(defparameter *fourier-hand-right* 1)
(defparameter *fourier-upper-active* 1)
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
;; Record FourierFsmStateCmd: Fourier Aurora FSM transition and upper-body enable command
(defstruct fourier-fsm-state-cmd (fsm-state-code 2) (upper-mode-code 1) (vx-cmd-mm-s 500) (vyaw-mrad-s 0) (safety-stand-bit 1))
(defun fourier-fsm-state-cmd-validate (r)
  (and (fourier-fsm-state-cmd-p r) (let ((v (fourier-fsm-state-cmd-fsm-state-code r))) (and (integerp v) (<= 0 v 12))) (let ((v (fourier-fsm-state-cmd-upper-mode-code r))) (and (integerp v) (<= 0 v 4))) (let ((v (fourier-fsm-state-cmd-vx-cmd-mm-s r))) (and (integerp v) (<= -1500 v 2000))) (let ((v (fourier-fsm-state-cmd-vyaw-mrad-s r))) (and (integerp v) (<= -1500 v 1500))) (let ((v (fourier-fsm-state-cmd-safety-stand-bit r))) (and (integerp v) (<= 0 v 1)))))
(defun fourier-fsm-state-cmd-encode (r)
  (when (fourier-fsm-state-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464995073)
      (wros-write-i32-le out 4 (fourier-fsm-state-cmd-fsm-state-code r))
      (wros-write-i32-le out 8 (fourier-fsm-state-cmd-upper-mode-code r))
      (wros-write-i32-le out 12 (fourier-fsm-state-cmd-vx-cmd-mm-s r))
      (wros-write-i32-le out 16 (fourier-fsm-state-cmd-vyaw-mrad-s r))
      (wros-write-i32-le out 20 (fourier-fsm-state-cmd-safety-stand-bit r))
      out)))
(defun fourier-fsm-state-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464995073))
    (let ((r (make-fourier-fsm-state-cmd :fsm-state-code (wros-read-i32-le b 4) :upper-mode-code (wros-read-i32-le b 8) :vx-cmd-mm-s (wros-read-i32-le b 12) :vyaw-mrad-s (wros-read-i32-le b 16) :safety-stand-bit (wros-read-i32-le b 20))))
      (when (fourier-fsm-state-cmd-validate r) r))))
;; Record FourierWholeBodyPdCmd: 500Hz Fourier whole-body joint PD target command
(defstruct fourier-whole-body-pd-cmd (body-segment-code 0) (joint-index 5) (q-des-mrad 250) (dq-des-mrad-s 400) (kp-gain-milli 120000))
(defun fourier-whole-body-pd-cmd-validate (r)
  (and (fourier-whole-body-pd-cmd-p r) (let ((v (fourier-whole-body-pd-cmd-body-segment-code r))) (and (integerp v) (<= 0 v 4))) (let ((v (fourier-whole-body-pd-cmd-joint-index r))) (and (integerp v) (<= 0 v 31))) (let ((v (fourier-whole-body-pd-cmd-q-des-mrad r))) (and (integerp v) (<= -3142 v 3142))) (let ((v (fourier-whole-body-pd-cmd-dq-des-mrad-s r))) (and (integerp v) (<= -8000 v 8000))) (let ((v (fourier-whole-body-pd-cmd-kp-gain-milli r))) (and (integerp v) (<= 0 v 600000)))))
(defun fourier-whole-body-pd-cmd-encode (r)
  (when (fourier-whole-body-pd-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464995074)
      (wros-write-i32-le out 4 (fourier-whole-body-pd-cmd-body-segment-code r))
      (wros-write-i32-le out 8 (fourier-whole-body-pd-cmd-joint-index r))
      (wros-write-i32-le out 12 (fourier-whole-body-pd-cmd-q-des-mrad r))
      (wros-write-i32-le out 16 (fourier-whole-body-pd-cmd-dq-des-mrad-s r))
      (wros-write-i32-le out 20 (fourier-whole-body-pd-cmd-kp-gain-milli r))
      out)))
(defun fourier-whole-body-pd-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464995074))
    (let ((r (make-fourier-whole-body-pd-cmd :body-segment-code (wros-read-i32-le b 4) :joint-index (wros-read-i32-le b 8) :q-des-mrad (wros-read-i32-le b 12) :dq-des-mrad-s (wros-read-i32-le b 16) :kp-gain-milli (wros-read-i32-le b 20))))
      (when (fourier-whole-body-pd-cmd-validate r) r))))
;; Record FourierDexHandCmd: Fourier dexterous 6-DOF hand finger target command
(defstruct fourier-dex-hand-cmd (hand-side-code 1) (finger-idx 0) (angle-permille 650) (force-cap-mn 6000) (speed-permille 500))
(defun fourier-dex-hand-cmd-validate (r)
  (and (fourier-dex-hand-cmd-p r) (let ((v (fourier-dex-hand-cmd-hand-side-code r))) (and (integerp v) (<= 0 v 1))) (let ((v (fourier-dex-hand-cmd-finger-idx r))) (and (integerp v) (<= 0 v 5))) (let ((v (fourier-dex-hand-cmd-angle-permille r))) (and (integerp v) (<= 0 v 1000))) (let ((v (fourier-dex-hand-cmd-force-cap-mn r))) (and (integerp v) (<= 200 v 20000))) (let ((v (fourier-dex-hand-cmd-speed-permille r))) (and (integerp v) (<= 10 v 1000)))))
(defun fourier-dex-hand-cmd-encode (r)
  (when (fourier-dex-hand-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464995075)
      (wros-write-i32-le out 4 (fourier-dex-hand-cmd-hand-side-code r))
      (wros-write-i32-le out 8 (fourier-dex-hand-cmd-finger-idx r))
      (wros-write-i32-le out 12 (fourier-dex-hand-cmd-angle-permille r))
      (wros-write-i32-le out 16 (fourier-dex-hand-cmd-force-cap-mn r))
      (wros-write-i32-le out 20 (fourier-dex-hand-cmd-speed-permille r))
      out)))
(defun fourier-dex-hand-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464995075))
    (let ((r (make-fourier-dex-hand-cmd :hand-side-code (wros-read-i32-le b 4) :finger-idx (wros-read-i32-le b 8) :angle-permille (wros-read-i32-le b 12) :force-cap-mn (wros-read-i32-le b 16) :speed-permille (wros-read-i32-le b 20))))
      (when (fourier-dex-hand-cmd-validate r) r))))
;; Record FourierAuroraTelemetry: Fourier Aurora LCM simulator/hardware state telemetry
(defstruct fourier-aurora-telemetry (fsm-state-code 2) (base-vx-mm-s 495) (joint-q-mrad 248) (imu-pitch-mrad 15) (batt-soc-pct 91))
(defun fourier-aurora-telemetry-validate (r)
  (and (fourier-aurora-telemetry-p r) (let ((v (fourier-aurora-telemetry-fsm-state-code r))) (and (integerp v) (<= 0 v 12))) (let ((v (fourier-aurora-telemetry-base-vx-mm-s r))) (and (integerp v) (<= -2000 v 2500))) (let ((v (fourier-aurora-telemetry-joint-q-mrad r))) (and (integerp v) (<= -3142 v 3142))) (let ((v (fourier-aurora-telemetry-imu-pitch-mrad r))) (and (integerp v) (<= -1570 v 1570))) (let ((v (fourier-aurora-telemetry-batt-soc-pct r))) (and (integerp v) (<= 0 v 100)))))
(defun fourier-aurora-telemetry-encode (r)
  (when (fourier-aurora-telemetry-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464995076)
      (wros-write-i32-le out 4 (fourier-aurora-telemetry-fsm-state-code r))
      (wros-write-i32-le out 8 (fourier-aurora-telemetry-base-vx-mm-s r))
      (wros-write-i32-le out 12 (fourier-aurora-telemetry-joint-q-mrad r))
      (wros-write-i32-le out 16 (fourier-aurora-telemetry-imu-pitch-mrad r))
      (wros-write-i32-le out 20 (fourier-aurora-telemetry-batt-soc-pct r))
      out)))
(defun fourier-aurora-telemetry-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464995076))
    (let ((r (make-fourier-aurora-telemetry :fsm-state-code (wros-read-i32-le b 4) :base-vx-mm-s (wros-read-i32-le b 8) :joint-q-mrad (wros-read-i32-le b 12) :imu-pitch-mrad (wros-read-i32-le b 16) :batt-soc-pct (wros-read-i32-le b 20))))
      (when (fourier-aurora-telemetry-validate r) r))))
;; Subsystem FourierFsmLifecycleClient: fourier_aurora::AuroraClient::SetFsmState
(defstruct fourier-fsm-lifecycle-client client (next-seq 1))
(defun fourier-fsm-lifecycle-client-set-aurora-fsm-state (s cmd)
  (let ((wire (fourier-fsm-state-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (fourier-fsm-lifecycle-client-next-seq s))) (incf (fourier-fsm-lifecycle-client-next-seq s)) (robot-submit-command-seq (fourier-fsm-lifecycle-client-client s) seq wire)))))
;; Subsystem FourierWholeBodyPdClient: fourier_aurora::AuroraClient::SetJointCmd
(defstruct fourier-whole-body-pd-client client (next-seq 1))
(defun fourier-whole-body-pd-client-set-joint-pd-command (s cmd)
  (let ((wire (fourier-whole-body-pd-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (fourier-whole-body-pd-client-next-seq s))) (incf (fourier-whole-body-pd-client-next-seq s)) (robot-submit-command-seq (fourier-whole-body-pd-client-client s) seq wire)))))
;; Subsystem FourierDexHandClient: fourier_aurora::AuroraClient::SetDexHand
(defstruct fourier-dex-hand-client client (next-seq 1))
(defun fourier-dex-hand-client-set-dex-hand-fingers (s cmd)
  (let ((wire (fourier-dex-hand-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (fourier-dex-hand-client-next-seq s))) (incf (fourier-dex-hand-client-next-seq s)) (robot-submit-command-seq (fourier-dex-hand-client-client s) seq wire)))))
;; Subsystem FourierAuroraTelemetryClient: fourier::simulator_pub_msg
(defstruct fourier-aurora-telemetry-client client (next-seq 1))
(defun fourier-aurora-telemetry-client-decode-aurora-state (s cmd)
  (let ((wire (fourier-aurora-telemetry-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (fourier-aurora-telemetry-client-next-seq s))) (incf (fourier-aurora-telemetry-client-next-seq s)) (robot-submit-feedback-seq (fourier-aurora-telemetry-client-client s) seq wire)))))
(defparameter *mujoco-submit-bytes* 288)
(defparameter *mujoco-result-bytes* 40)
(defparameter *mujoco-status-out-of-range* 13)
(defparameter *mujoco-nq* 30)
(defparameter *mujoco-nv* 29)
(defparameter *mujoco-nu* 23)
(defparameter *mujoco-direct-steps* 128)
(defparameter *native-method-chunks*
  (list
    ",AuroraClient::Init,AuroraClient::SetFsmState,AuroraClient::GetFsmState,AuroraClient::SetVelocityCommand,AuroraClient::SetJointPosition,AuroraClient::SetJointPd,AuroraClient::SetUpperBodyMode,AuroraClient::GetJointPosition,AuroraClient::GetJointVelocity,AuroraClient::GetJointEffort,AuroraClient::GetBaseRpy,AuroraClient::GetBaseOmega,AuroraClient::SetDexHand,AuroraClient::GetDexHandState,AuroraClient::Close,AuroraClient::GetBatteryState,"
  ))
(defparameter *native-group-chunks*
  (list
    ",fourier_aurora,lcm_wire,"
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
