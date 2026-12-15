;; Complete Common Lisp (SBCL) robot bindings, ObservationRecord, DriverEnvelope, and RobotClient for deep_robotics.
(unless (find-package :uwrosv2-obs) (load "uwrosv2/platform/deep_robotics/observation.lisp" :verbose nil :print nil))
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
           :*dr-mode-passive*
           :*dr-mode-stand-up*
           :*dr-mode-trot*
           :*dr-mode-joint-rt*
           :*dr-gait-normal*
           :*dr-gait-stairs*
           :*dr-payload-power-on*
           :*dr-imu-nominal*
           :deep-robotics-gait-mode-cmd :make-deep-robotics-gait-mode-cmd :deep-robotics-gait-mode-cmd-validate :deep-robotics-gait-mode-cmd-encode :deep-robotics-gait-mode-cmd-decode
           :deep-robotics-joint-torque-cmd :make-deep-robotics-joint-torque-cmd :deep-robotics-joint-torque-cmd-validate :deep-robotics-joint-torque-cmd-encode :deep-robotics-joint-torque-cmd-decode
           :deep-robotics-payload-io-cmd :make-deep-robotics-payload-io-cmd :deep-robotics-payload-io-cmd-validate :deep-robotics-payload-io-cmd-encode :deep-robotics-payload-io-cmd-decode
           :deep-robotics-state-telemetry :make-deep-robotics-state-telemetry :deep-robotics-state-telemetry-validate :deep-robotics-state-telemetry-encode :deep-robotics-state-telemetry-decode
           :make-deep-robotics-gait-mode-client :deep-robotics-gait-mode-client-set-locomotion-gait
           :make-deep-robotics-joint-torque-client :deep-robotics-joint-torque-client-send-leg-joint-command
           :make-deep-robotics-payload-io-client :deep-robotics-payload-io-client-configure-payload-rails
           :make-deep-robotics-state-telemetry-client :deep-robotics-state-telemetry-client-decode-imu-and-contact
           :*mujoco-submit-bytes* :*mujoco-result-bytes* :*mujoco-status-out-of-range*
           :*mujoco-nq* :*mujoco-nv* :*mujoco-nu* :*mujoco-direct-steps*
           :has-native-method :has-native-group
           :mujoco-admit-target-mrad :mujoco-compute-pd-milli
           :mujoco-encode-driver-submit :mujoco-decode-driver-result
           ))
(in-package :uwrosv2-robot)
(defparameter *extension-module* "uwvm_ros_v2.platform_extension.deep_robotics.v1")
(defparameter *default-version* 65792)
(defparameter *default-profile-id* 247606524)
(defparameter *has-profile* t)
(defparameter *has-rt* nil)
(defparameter *profile-count* 21)
(defparameter *wire-type-count* 44)
(defparameter *official-record-count* 44)
(defparameter *official-constant-count* 14)
(defparameter *route-count* 435)
(defparameter *route-sample-count* 16)
(defparameter *feedback-route-count* 197)
(defparameter *command-route-count* 238)
(defparameter *rt-op-count* 0)
(defparameter *native-method-count* 16)
(defparameter *operations*
  '(
    "deep_robotics.version" "deep_robotics.profile" "deep_robotics.wire.decode" "deep_robotics.wire.encode"
    "deep_robotics.feedback.submit" "deep_robotics.feedback.take" "deep_robotics.command.submit" "deep_robotics.command.result"
  ))
(defparameter *profiles*
  '(
    ("PROFILE_DR02_MONITOR_1_0_0" . 1560655757) ("PROFILE_DR02_PRO_SIM_1_2_0" . 4030549708) ("PROFILE_DR02_PRO_1_4_0" . 2278995488) ("PROFILE_DR02_STD_SIM_1_2_0" . 4005795130)
    ("PROFILE_DR02_STD_1_3_0" . 2332643467) ("PROFILE_DRDDS_1_1_0" . 247606524) ("PROFILE_LITE3_TRANSFER_0_0_0" . 3410881450) ("PROFILE_LITE3_UDP_0_1_0" . 2832499959)
    ("PROFILE_LITE3_1_3_0" . 3602970516) ("PROFILE_M20_MONITOR_1_0_0" . 2963382702) ("PROFILE_M20_PRO_1_4_1" . 2960084068) ("PROFILE_M20_1_4_1" . 1139889934)
    ("PROFILE_M20S_MONITOR_1_0_0" . 3213968151) ("PROFILE_M20S_1_4_1" . 13283751) ("PROFILE_ROBOTSERVER_SDK_MONITOR_0_1_0" . 749285645) ("PROFILE_S10_MONITOR_1_0_0" . 3586260183)
    ("PROFILE_S10_PIPER_1_0_0" . 1476170863) ("PROFILE_S10_1_4_1" . 422194407) ("PROFILE_X30_MONITOR_3_0_26" . 4011931858) ("PROFILE_X30_ROS1_4_0_0" . 3741754872)
    ("PROFILE_X30_UDP_2_2_90" . 83968907)
  ))
(defparameter *wire-types*
  '(
    ("WIRE_TYPE_DRDDS_MSG_JOINTSDATACMD" . 6503542) ("WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_RESPONSE" . 88451506) ("WIRE_TYPE_DRDDS_MSG_NAVSAT" . 320355540) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3" . 330273489)
    ("WIRE_TYPE_DRDDS_SRV_STDSRVINT32_RESPONSE" . 455343043) ("WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHT" . 500446598) ("WIRE_TYPE_DRDDS_MSG_BATTERYDATAVALUE" . 898730677) ("WIRE_TYPE_STD_MSGS_MSG_HEADER" . 1051438685)
    ("WIRE_TYPE_DRDDS_MSG_FAULTEVENTARRAY" . 1169682312) ("WIRE_TYPE_STD_MSGS_MSG_STRING" . 1195749121) ("WIRE_TYPE_SENSOR_MSGS_MSG_IMU" . 1719955074) ("WIRE_TYPE_DRDDS_MSG_IMUDATA" . 1833565664)
    ("WIRE_TYPE_DRDDS_MSG_MOTIONINFO" . 2075917733) ("WIRE_TYPE_DRDDS_MSG_GAITVALUE" . 2079150903) ("WIRE_TYPE_DRDDS_MSG_STDMSGINT32" . 2207489839) ("WIRE_TYPE_DRDDS_MSG_NAVCMDVALUE" . 2261145161)
    ("WIRE_TYPE_DRDDS_MSG_JOINTSCMD" . 2305776406) ("WIRE_TYPE_DRDDS_MSG_IMUDATAVALUE" . 2431855057) ("WIRE_TYPE_DRDDS_MSG_JOINTS" . 2447685958) ("WIRE_TYPE_DRDDS_MSG_STEERVALUE" . 2508219293)
    ("WIRE_TYPE_DRDDS_MSG_JOINTDATACMD" . 2528055727) ("WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME" . 2749373673) ("WIRE_TYPE_DRDDS_MSG_JOINTSDATA" . 2828764262) ("WIRE_TYPE_DRDDS_MSG_STEER" . 2889427812)
    ("WIRE_TYPE_DRDDS_MSG_STDMSGFLOAT32" . 2891988608) ("WIRE_TYPE_DRDDS_MSG_BATTERYDATA" . 2960186268) ("WIRE_TYPE_DRDDS_MSG_MOTIONINFOVALUE" . 2985065866) ("WIRE_TYPE_DRDDS_MSG_MOTIONSTATEVALUE" . 3040727479)
    ("WIRE_TYPE_DRDDS_MSG_NAVSATVALUE" . 3047259309) ("WIRE_TYPE_DRDDS_MSG_JOINTCMDVALUE" . 3090543092) ("WIRE_TYPE_DRDDS_MSG_JOINTDATA" . 3199845825) ("WIRE_TYPE_DRDDS_MSG_STDSTATUS" . 3224625190)
    ("WIRE_TYPE_DRDDS_MSG_JOINTVALUE" . 3412194622) ("WIRE_TYPE_DRDDS_MSG_NAVCMD" . 3535129880) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION" . 3542516987) ("WIRE_TYPE_DRDDS_MSG_FAULTEVENT" . 3551257139)
    ("WIRE_TYPE_DRDDS_MSG_JOINTSDATACMDVALUE" . 3644397911) ("WIRE_TYPE_DRDDS_MSG_GAIT" . 3723199382) ("WIRE_TYPE_DRDDS_MSG_METATYPE" . 3852858626) ("WIRE_TYPE_DRDDS_MSG_MOTIONSTATE" . 3862930198)
    ("WIRE_TYPE_DRDDS_SRV_STDSRVINT32_REQUEST" . 3865500445) ("WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHTVALUE" . 3920556359) ("WIRE_TYPE_DRDDS_MSG_JOINTSDATAVALUE" . 4030343271) ("WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_REQUEST" . 4082438254)
  ))
(defparameter *official-constants*
  '(
    ("CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ALERT" . 6) ("CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_CRITICAL" . 5) ("CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_DEBUG" . 0) ("CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_EMERG" . 7)
    ("CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ERROR" . 4) ("CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_INFO" . 1) ("CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_NOTICE" . 2) ("CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_WARN" . 3)
    ("CONST_DRDDS_MSG_FAULTEVENT_TYPE_START" . 1) ("CONST_DRDDS_MSG_FAULTEVENT_TYPE_STOP" . 2) ("CONST_DRDDS_MSG_GAIT_GAIT_TROT" . 1) ("CONST_DRDDS_MSG_GAIT_GAIT_PRONK" . 2)
    ("CONST_DRDDS_MSG_ROBOTSTATE_MODE_STAND" . 1) ("CONST_DRDDS_MSG_ROBOTSTATE_MODE_DAMPING" . 0)
  ))
(defparameter *official-records*
  '(
    "builtin_interfaces/msg/Time" "drdds/msg/BatteryData" "drdds/msg/BatteryDataValue" "drdds/msg/FaultEvent"
    "drdds/msg/FaultEventArray" "drdds/msg/Gait" "drdds/msg/GaitValue" "drdds/msg/ImuData"
    "drdds/msg/ImuDataValue" "drdds/msg/JointCmdValue" "drdds/msg/JointData" "drdds/msg/JointDataCmd"
    "drdds/msg/JointValue" "drdds/msg/Joints" "drdds/msg/JointsCmd" "drdds/msg/JointsData"
    "drdds/msg/JointsDataCmd" "drdds/msg/JointsDataCmdValue" "drdds/msg/JointsDataValue" "drdds/msg/LedStatusLight"
    "drdds/msg/LedStatusLightValue" "drdds/msg/MetaType" "drdds/msg/MotionInfo" "drdds/msg/MotionInfoValue"
    "drdds/msg/MotionState" "drdds/msg/MotionStateValue" "drdds/msg/NavCmd" "drdds/msg/NavCmdValue"
    "drdds/msg/NavSat" "drdds/msg/NavSatValue" "drdds/msg/StdMsgFloat32" "drdds/msg/StdMsgInt32"
    "drdds/msg/StdStatus" "drdds/msg/Steer" "drdds/msg/SteerValue" "drdds/srv/StdSrvInt32_Request"
    "drdds/srv/StdSrvInt32_Response" "drdds/srv/StdSrvString_Request" "drdds/srv/StdSrvString_Response" "geometry_msgs/msg/Quaternion"
    "geometry_msgs/msg/Vector3" "sensor_msgs/msg/Imu" "std_msgs/msg/Header" "std_msgs/msg/String"
  ))
(defparameter *routes*
  '(
    "/monitor/3145729/15728640" "/monitor/3145730/15728640" "/monitor/3145828/15728640" "/monitor/3145855/15728640"
    "/IMU_DATA_BASE" "/IMU_DATA_HEAD" "/monitor/3145730/4194305" "/DEVELOPER_MODE"
    "/site_bind/drdds/srv/StdSrvInt32" "/DEVELOPER_MODE" "/site_bind/drdds/srv/StdSrvInt32" "/monitor/3145729/1048578"
    "/monitor/3145729/2097154" "/monitor/3145729/3145730" "/monitor/3145730/4194306" "/monitor/3145828/5"
  ))
(defparameter *rt-operations*
  '(
  ))
(defparameter *feedback-routes* '(
    "/monitor/3145729/15728640" "/monitor/3145730/15728640" "/monitor/3145828/15728640" "/monitor/3145855/15728640"
    "/IMU_DATA_BASE" "/IMU_DATA_HEAD"
  ))
(defparameter *command-routes* '(
    "/monitor/3145730/4194305" "/DEVELOPER_MODE" "/site_bind/drdds/srv/StdSrvInt32" "/monitor/3145729/1048578"
    "/monitor/3145729/2097154" "/monitor/3145729/3145730" "/monitor/3145730/4194306" "/monitor/3145828/5"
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
(defparameter *sample-frame* #(0 1 0 0 0 0 128 62 0 0 0 0 0 0 64 191 0 0 0 0 0 0 0 0 0 0 192 63 0 0 0 0 0 0 0 0 0 0 24 65))
(defparameter *record-fields*
  (list
   (list :roll 0 0 4 4 nil #(0 0 128 62))
   (list :yaw 2 0 12 4 nil #(0 0 64 191))
   (list :omega-z 5 0 24 4 nil #(0 0 192 63))
   (list :acc-z 8 0 36 4 nil #(0 0 24 65))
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
      (funcall (robot-client-transport client) "deep_robotics.version")
      *default-version*))

(defun robot-profile (client)
  (if (not *has-profile*) 0
      (if (robot-client-transport client)
          (funcall (robot-client-transport client) "deep_robotics.profile")
          *default-profile-id*)))

(defun robot-encode-wire (client type-id payload &optional big-endian)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "deep_robotics.wire.encode" type-id big-endian (robot-client-memory-index client) payload)
      (values 0 (copy-seq payload))))

(defun robot-decode-wire (client type-id wire &optional rmw-buffer)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "deep_robotics.wire.decode" type-id rmw-buffer (robot-client-memory-index client) wire)
      (values 0 (copy-seq wire))))

(defun robot-feedback-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "deep_robotics.feedback.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-feedback-take (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "deep_robotics.feedback.take" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 #())))

(defun robot-command-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "deep_robotics.command.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-command-result (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "deep_robotics.command.result" (robot-client-capability client) (robot-client-memory-index client) req)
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

(defparameter *domain-dof* 12)
(defparameter *domain-control-hz* 1000)
(defparameter *dr-mode-passive* 0)
(defparameter *dr-mode-stand-up* 1)
(defparameter *dr-mode-trot* 2)
(defparameter *dr-mode-joint-rt* 4)
(defparameter *dr-gait-normal* 0)
(defparameter *dr-gait-stairs* 1)
(defparameter *dr-payload-power-on* 1)
(defparameter *dr-imu-nominal* 0)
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
;; Record DeepRoboticsGaitModeCmd: Deep Robotics locomotion posture and gait mode command
(defstruct deep-robotics-gait-mode-cmd (robot-mode-code 2) (gait-type-code 1) (body-height-mm 320) (stand-enable-bit 1) (watchdog-ms 100))
(defun deep-robotics-gait-mode-cmd-validate (r)
  (and (deep-robotics-gait-mode-cmd-p r) (let ((v (deep-robotics-gait-mode-cmd-robot-mode-code r))) (and (integerp v) (<= 0 v 6))) (let ((v (deep-robotics-gait-mode-cmd-gait-type-code r))) (and (integerp v) (<= 0 v 4))) (let ((v (deep-robotics-gait-mode-cmd-body-height-mm r))) (and (integerp v) (<= 180 v 480))) (let ((v (deep-robotics-gait-mode-cmd-stand-enable-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (deep-robotics-gait-mode-cmd-watchdog-ms r))) (and (integerp v) (<= 10 v 2000)))))
(defun deep-robotics-gait-mode-cmd-encode (r)
  (when (deep-robotics-gait-mode-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464993537)
      (wros-write-i32-le out 4 (deep-robotics-gait-mode-cmd-robot-mode-code r))
      (wros-write-i32-le out 8 (deep-robotics-gait-mode-cmd-gait-type-code r))
      (wros-write-i32-le out 12 (deep-robotics-gait-mode-cmd-body-height-mm r))
      (wros-write-i32-le out 16 (deep-robotics-gait-mode-cmd-stand-enable-bit r))
      (wros-write-i32-le out 20 (deep-robotics-gait-mode-cmd-watchdog-ms r))
      out)))
(defun deep-robotics-gait-mode-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464993537))
    (let ((r (make-deep-robotics-gait-mode-cmd :robot-mode-code (wros-read-i32-le b 4) :gait-type-code (wros-read-i32-le b 8) :body-height-mm (wros-read-i32-le b 12) :stand-enable-bit (wros-read-i32-le b 16) :watchdog-ms (wros-read-i32-le b 20))))
      (when (deep-robotics-gait-mode-cmd-validate r) r))))
;; Record DeepRoboticsJointTorqueCmd: 1kHz Deep Robotics quadruped 12-DOF leg joint torque setpoint
(defstruct deep-robotics-joint-torque-cmd (leg-index 0) (joint-index 2) (pos-q-mrad -780) (vel-dq-mrad-s 1500) (torque-ff-mnm 12000))
(defun deep-robotics-joint-torque-cmd-validate (r)
  (and (deep-robotics-joint-torque-cmd-p r) (let ((v (deep-robotics-joint-torque-cmd-leg-index r))) (and (integerp v) (<= 0 v 3))) (let ((v (deep-robotics-joint-torque-cmd-joint-index r))) (and (integerp v) (<= 0 v 11))) (let ((v (deep-robotics-joint-torque-cmd-pos-q-mrad r))) (and (integerp v) (<= -3142 v 3142))) (let ((v (deep-robotics-joint-torque-cmd-vel-dq-mrad-s r))) (and (integerp v) (<= -12000 v 12000))) (let ((v (deep-robotics-joint-torque-cmd-torque-ff-mnm r))) (and (integerp v) (<= -80000 v 80000)))))
(defun deep-robotics-joint-torque-cmd-encode (r)
  (when (deep-robotics-joint-torque-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464993538)
      (wros-write-i32-le out 4 (deep-robotics-joint-torque-cmd-leg-index r))
      (wros-write-i32-le out 8 (deep-robotics-joint-torque-cmd-joint-index r))
      (wros-write-i32-le out 12 (deep-robotics-joint-torque-cmd-pos-q-mrad r))
      (wros-write-i32-le out 16 (deep-robotics-joint-torque-cmd-vel-dq-mrad-s r))
      (wros-write-i32-le out 20 (deep-robotics-joint-torque-cmd-torque-ff-mnm r))
      out)))
(defun deep-robotics-joint-torque-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464993538))
    (let ((r (make-deep-robotics-joint-torque-cmd :leg-index (wros-read-i32-le b 4) :joint-index (wros-read-i32-le b 8) :pos-q-mrad (wros-read-i32-le b 12) :vel-dq-mrad-s (wros-read-i32-le b 16) :torque-ff-mnm (wros-read-i32-le b 20))))
      (when (deep-robotics-joint-torque-cmd-validate r) r))))
;; Record DeepRoboticsPayloadIoCmd: Deep Robotics payload rail, LiDAR power, and obstacle lighting
(defstruct deep-robotics-payload-io-cmd (payload-rail-bit 1) (lidar-power-bit 1) (headlight-pct 75) (gait-step-height-mm 90) (aux-port-idx 1))
(defun deep-robotics-payload-io-cmd-validate (r)
  (and (deep-robotics-payload-io-cmd-p r) (let ((v (deep-robotics-payload-io-cmd-payload-rail-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (deep-robotics-payload-io-cmd-lidar-power-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (deep-robotics-payload-io-cmd-headlight-pct r))) (and (integerp v) (<= 0 v 100))) (let ((v (deep-robotics-payload-io-cmd-gait-step-height-mm r))) (and (integerp v) (<= 20 v 180))) (let ((v (deep-robotics-payload-io-cmd-aux-port-idx r))) (and (integerp v) (<= 0 v 7)))))
(defun deep-robotics-payload-io-cmd-encode (r)
  (when (deep-robotics-payload-io-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464993539)
      (wros-write-i32-le out 4 (deep-robotics-payload-io-cmd-payload-rail-bit r))
      (wros-write-i32-le out 8 (deep-robotics-payload-io-cmd-lidar-power-bit r))
      (wros-write-i32-le out 12 (deep-robotics-payload-io-cmd-headlight-pct r))
      (wros-write-i32-le out 16 (deep-robotics-payload-io-cmd-gait-step-height-mm r))
      (wros-write-i32-le out 20 (deep-robotics-payload-io-cmd-aux-port-idx r))
      out)))
(defun deep-robotics-payload-io-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464993539))
    (let ((r (make-deep-robotics-payload-io-cmd :payload-rail-bit (wros-read-i32-le b 4) :lidar-power-bit (wros-read-i32-le b 8) :headlight-pct (wros-read-i32-le b 12) :gait-step-height-mm (wros-read-i32-le b 16) :aux-port-idx (wros-read-i32-le b 20))))
      (when (deep-robotics-payload-io-cmd-validate r) r))))
;; Record DeepRoboticsStateTelemetry: Deep Robotics IMU orientation, contact force, and leg telemetry
(defstruct deep-robotics-state-telemetry (robot-mode-code 2) (imu-roll-mrad 8) (foot-contact-mask 10) (batt-voltage-mv 49500) (joint-temp-mc 43000))
(defun deep-robotics-state-telemetry-validate (r)
  (and (deep-robotics-state-telemetry-p r) (let ((v (deep-robotics-state-telemetry-robot-mode-code r))) (and (integerp v) (<= 0 v 6))) (let ((v (deep-robotics-state-telemetry-imu-roll-mrad r))) (and (integerp v) (<= -1570 v 1570))) (let ((v (deep-robotics-state-telemetry-foot-contact-mask r))) (and (integerp v) (<= 0 v 15))) (let ((v (deep-robotics-state-telemetry-batt-voltage-mv r))) (and (integerp v) (<= 36000 v 58800))) (let ((v (deep-robotics-state-telemetry-joint-temp-mc r))) (and (integerp v) (<= -10000 v 95000)))))
(defun deep-robotics-state-telemetry-encode (r)
  (when (deep-robotics-state-telemetry-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464993540)
      (wros-write-i32-le out 4 (deep-robotics-state-telemetry-robot-mode-code r))
      (wros-write-i32-le out 8 (deep-robotics-state-telemetry-imu-roll-mrad r))
      (wros-write-i32-le out 12 (deep-robotics-state-telemetry-foot-contact-mask r))
      (wros-write-i32-le out 16 (deep-robotics-state-telemetry-batt-voltage-mv r))
      (wros-write-i32-le out 20 (deep-robotics-state-telemetry-joint-temp-mc r))
      out)))
(defun deep-robotics-state-telemetry-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464993540))
    (let ((r (make-deep-robotics-state-telemetry :robot-mode-code (wros-read-i32-le b 4) :imu-roll-mrad (wros-read-i32-le b 8) :foot-contact-mask (wros-read-i32-le b 12) :batt-voltage-mv (wros-read-i32-le b 16) :joint-temp-mc (wros-read-i32-le b 20))))
      (when (deep-robotics-state-telemetry-validate r) r))))
;; Subsystem DeepRoboticsGaitModeClient: drdds::RobotCommand::SetMode
(defstruct deep-robotics-gait-mode-client client (next-seq 1))
(defun deep-robotics-gait-mode-client-set-locomotion-gait (s cmd)
  (let ((wire (deep-robotics-gait-mode-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (deep-robotics-gait-mode-client-next-seq s))) (incf (deep-robotics-gait-mode-client-next-seq s)) (robot-submit-command-seq (deep-robotics-gait-mode-client-client s) seq wire)))))
;; Subsystem DeepRoboticsJointTorqueClient: drdds::LowCmd::Publish
(defstruct deep-robotics-joint-torque-client client (next-seq 1))
(defun deep-robotics-joint-torque-client-send-leg-joint-command (s cmd)
  (let ((wire (deep-robotics-joint-torque-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (deep-robotics-joint-torque-client-next-seq s))) (incf (deep-robotics-joint-torque-client-next-seq s)) (robot-submit-command-seq (deep-robotics-joint-torque-client-client s) seq wire)))))
;; Subsystem DeepRoboticsPayloadIoClient: drdds::AuxControl::SetPayloadPower
(defstruct deep-robotics-payload-io-client client (next-seq 1))
(defun deep-robotics-payload-io-client-configure-payload-rails (s cmd)
  (let ((wire (deep-robotics-payload-io-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (deep-robotics-payload-io-client-next-seq s))) (incf (deep-robotics-payload-io-client-next-seq s)) (robot-submit-command-seq (deep-robotics-payload-io-client-client s) seq wire)))))
;; Subsystem DeepRoboticsStateTelemetryClient: drdds::ImuDataValue / RobotState
(defstruct deep-robotics-state-telemetry-client client (next-seq 1))
(defun deep-robotics-state-telemetry-client-decode-imu-and-contact (s cmd)
  (let ((wire (deep-robotics-state-telemetry-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (deep-robotics-state-telemetry-client-next-seq s))) (incf (deep-robotics-state-telemetry-client-next-seq s)) (robot-submit-feedback-seq (deep-robotics-state-telemetry-client-client s) seq wire)))))
(defparameter *mujoco-submit-bytes* 288)
(defparameter *mujoco-result-bytes* 40)
(defparameter *mujoco-status-out-of-range* 13)
(defparameter *mujoco-nq* 19)
(defparameter *mujoco-nv* 18)
(defparameter *mujoco-nu* 12)
(defparameter *mujoco-direct-steps* 128)
(defparameter *native-method-chunks*
  (list
    ",Sender::SendCmd,Sender::RobotCtl,Sender::AllJointBackZero,Receiver::GetRobotData,Receiver::GetImuData,Receiver::GetJointData,ParseCommand::SetGait,ParseCommand::SendMove,ParseCommand::StandUp,ParseCommand::LieDown,ParseCommand::TriggerDamping,ParseCommand::SetPayloadPower,ParseCommand::YawTurn,ParseCommand::RollPitch,Receiver::GetBatteryData,Receiver::GetFaultEvents,"
  ))
(defparameter *native-group-chunks*
  (list
    ",drdds,dr_sdk,"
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
