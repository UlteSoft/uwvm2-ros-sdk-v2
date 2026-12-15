;; Complete Common Lisp (SBCL) robot bindings, ObservationRecord, DriverEnvelope, and RobotClient for agilex.
(unless (find-package :uwrosv2-obs) (load "uwrosv2/platform/agilex/observation.lisp" :verbose nil :print nil))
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
           :*agilex-ctrl-idle*
           :*agilex-ctrl-can*
           :*agilex-ctrl-rc*
           :*agilex-light-const-on*
           :*agilex-light-breath*
           :*agilex-park-off*
           :*agilex-park-on*
           :*agilex-gripper-enable*
           :agilex-chassis-mode-cmd :make-agilex-chassis-mode-cmd :agilex-chassis-mode-cmd-validate :agilex-chassis-mode-cmd-encode :agilex-chassis-mode-cmd-decode
           :agilex-twist-arm-cmd :make-agilex-twist-arm-cmd :agilex-twist-arm-cmd-validate :agilex-twist-arm-cmd-encode :agilex-twist-arm-cmd-decode
           :agilex-piper-gripper-cmd :make-agilex-piper-gripper-cmd :agilex-piper-gripper-cmd-validate :agilex-piper-gripper-cmd-encode :agilex-piper-gripper-cmd-decode
           :agilex-platform-telemetry :make-agilex-platform-telemetry :agilex-platform-telemetry-validate :agilex-platform-telemetry-encode :agilex-platform-telemetry-decode
           :make-agilex-chassis-mode-client :agilex-chassis-mode-client-enable-can-control-mode
           :make-agilex-mobility-arm-client :agilex-mobility-arm-client-send-motion-twist-or-joint
           :make-agilex-piper-gripper-client :agilex-piper-gripper-client-set-gripper-and-lights
           :make-agilex-platform-telemetry-client :agilex-platform-telemetry-client-decode-bms-and-motion
           :*mujoco-submit-bytes* :*mujoco-result-bytes* :*mujoco-status-out-of-range*
           :*mujoco-nq* :*mujoco-nv* :*mujoco-nu* :*mujoco-direct-steps*
           :has-native-method :has-native-group
           :mujoco-admit-target-mrad :mujoco-compute-pd-milli
           :mujoco-encode-driver-submit :mujoco-decode-driver-result
           ))
(in-package :uwrosv2-robot)
(defparameter *extension-module* "uwvm_ros_v2.platform_extension.agilex.v1")
(defparameter *default-version* 771)
(defparameter *default-profile-id* 3566125322)
(defparameter *has-profile* t)
(defparameter *has-rt* nil)
(defparameter *profile-count* 14)
(defparameter *wire-type-count* 20)
(defparameter *official-record-count* 20)
(defparameter *official-constant-count* 14)
(defparameter *route-count* 89)
(defparameter *route-sample-count* 16)
(defparameter *feedback-route-count* 66)
(defparameter *command-route-count* 23)
(defparameter *rt-op-count* 0)
(defparameter *native-method-count* 16)
(defparameter *operations*
  '(
    "agilex.version" "agilex.profile" "agilex.wire.decode" "agilex.wire.encode"
    "agilex.feedback.submit" "agilex.feedback.take" "agilex.command.submit" "agilex.command.result"
  ))
(defparameter *profiles*
  '(
    ("PROFILE_BUNKER_ROS2_0_1_0" . 4088204024) ("PROFILE_BUNKER_ROS_0_3_3" . 1158266563) ("PROFILE_HUNTER_ROS2_0_0_0" . 602953770) ("PROFILE_HUNTER_ROS_0_0_0" . 2556491372)
    ("PROFILE_LIMO_ROS2_0_0_1" . 1803409470) ("PROFILE_LIMO_ROS_0_0_0" . 2011160489) ("PROFILE_RANGER_ROS2_0_0_1" . 3843848140) ("PROFILE_RANGER_ROS_0_1_0" . 1994716960)
    ("PROFILE_SCOUT_MINI_OMNI_ROS_0_3_3" . 3115481864) ("PROFILE_SCOUT_ROS2_0_1_0" . 2966649747) ("PROFILE_SCOUT_ROS_0_3_3" . 3566125322) ("PROFILE_TITAN_ROS_0_1_0" . 371417601)
    ("PROFILE_TRACER_ROS2_0_1_0" . 3984242740) ("PROFILE_TRACER_ROS_0_0_0" . 1704217659)
  ))
(defparameter *wire-types*
  '(
    ("WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3" . 330273489) ("WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTBMSSTATUS" . 756478153) ("WIRE_TYPE_STD_MSGS_MSG_HEADER" . 1051438685) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE" . 1403995258)
    ("WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTSTATUS" . 1545351409) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT" . 1571244019) ("WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE" . 1872740098) ("WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTLIGHTSTATE" . 1904982770)
    ("WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY" . 1939916691) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE" . 2430634955) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST" . 2728878210) ("WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME" . 2749373673)
    ("WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTMOTORSTATE" . 3246500489) ("WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTLIGHTCMD" . 3284720527) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION" . 3542516987) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE" . 3617021779)
    ("WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM" . 3634546013) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED" . 3741478445) ("WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTDRIVERSTATE" . 3772078606) ("WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTRSSTATUS" . 4263365726)
  ))
(defparameter *official-constants*
  '(
    ("CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_BREATH" . 2) ("CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CONST_OFF" . 0) ("CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CONST_ON" . 1) ("CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CUSTOM" . 3)
    ("CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_LIGHT_ID_FRONT" . 0) ("CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_LIGHT_ID_REAR" . 1) ("CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_FRONT_LEFT" . 1) ("CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_FRONT_RIGHT" . 0)
    ("CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_REAR_LEFT" . 3) ("CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_REAR_RIGHT" . 2) ("CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_BASE_STATE_NORMAL" . 0) ("CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_BASE_STATE_ESTOP" . 1)
    ("CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_CONTROL_MODE_RC" . 0) ("CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_CONTROL_MODE_CAN" . 1)
  ))
(defparameter *official-records*
  '(
    "builtin_interfaces/msg/Time" "geometry_msgs/msg/Point" "geometry_msgs/msg/Pose" "geometry_msgs/msg/PoseWithCovariance"
    "geometry_msgs/msg/Quaternion" "geometry_msgs/msg/Transform" "geometry_msgs/msg/TransformStamped" "geometry_msgs/msg/Twist"
    "geometry_msgs/msg/TwistWithCovariance" "geometry_msgs/msg/Vector3" "nav_msgs/msg/Odometry" "scout_msgs/msg/ScoutBmsStatus"
    "scout_msgs/msg/ScoutDriverState" "scout_msgs/msg/ScoutLightCmd" "scout_msgs/msg/ScoutLightState" "scout_msgs/msg/ScoutMotorState"
    "scout_msgs/msg/ScoutRsStatus" "scout_msgs/msg/ScoutStatus" "std_msgs/msg/Header" "tf2_msgs/msg/TFMessage"
  ))
(defparameter *routes*
  '(
    "/bunker_rc_state" "/bunker_status" "/odom" "/tf"
    "/bms_status_msg" "/bunker_status" "/reset_odom_integrator" "/ranger_light_control"
    "/scout_light_control" "/light_control" "/scout_light_control" "/cmd_vel"
    "/cmd_vel" "/cmd_vel" "/cmd_vel" "/cmd_vel"
  ))
(defparameter *rt-operations*
  '(
  ))
(defparameter *feedback-routes* '(
    "/bunker_rc_state" "/bunker_status" "/odom" "/tf"
    "/bms_status_msg"
  ))
(defparameter *command-routes* '(
    "/reset_odom_integrator" "/ranger_light_control" "/scout_light_control" "/light_control"
    "/cmd_vel"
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
(defparameter *sample-frame* #(0 0 0 0 0 96 82 64 0 0 0 0 0 0 0 0 0 0 0 0 0 32 72 64 0 0 0 0 0 0 248 191 0 0 0 0 0 0 0 0 2 0 0 0))
(defparameter *record-fields*
  (list
   (list :soc 0 0 0 8 nil #(0 0 0 0 0 96 82 64))
   (list :battery-voltage 2 0 16 8 nil #(0 0 0 0 0 32 72 64))
   (list :battery-current 3 0 24 8 nil #(0 0 0 0 0 0 248 191))
   (list :alarm-status-1 5 0 40 1 nil #(2))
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
      (funcall (robot-client-transport client) "agilex.version")
      *default-version*))

(defun robot-profile (client)
  (if (not *has-profile*) 0
      (if (robot-client-transport client)
          (funcall (robot-client-transport client) "agilex.profile")
          *default-profile-id*)))

(defun robot-encode-wire (client type-id payload &optional big-endian)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "agilex.wire.encode" type-id big-endian (robot-client-memory-index client) payload)
      (values 0 (copy-seq payload))))

(defun robot-decode-wire (client type-id wire &optional rmw-buffer)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "agilex.wire.decode" type-id rmw-buffer (robot-client-memory-index client) wire)
      (values 0 (copy-seq wire))))

(defun robot-feedback-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "agilex.feedback.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-feedback-take (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "agilex.feedback.take" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 #())))

(defun robot-command-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "agilex.command.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-command-result (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "agilex.command.result" (robot-client-capability client) (robot-client-memory-index client) req)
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
(defparameter *domain-control-hz* 200)
(defparameter *agilex-ctrl-idle* 0)
(defparameter *agilex-ctrl-can* 1)
(defparameter *agilex-ctrl-rc* 2)
(defparameter *agilex-light-const-on* 1)
(defparameter *agilex-light-breath* 2)
(defparameter *agilex-park-off* 0)
(defparameter *agilex-park-on* 1)
(defparameter *agilex-gripper-enable* 1)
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
;; Record AgilexChassisModeCmd: AgileX CAN command mode and parking brake configuration
(defstruct agilex-chassis-mode-cmd (ctrl-mode-code 1) (park-brake-flag 0) (can-bus-idx 0) (base-state-req 1) (watchdog-ms 100))
(defun agilex-chassis-mode-cmd-validate (r)
  (and (agilex-chassis-mode-cmd-p r) (let ((v (agilex-chassis-mode-cmd-ctrl-mode-code r))) (and (integerp v) (<= 0 v 3))) (let ((v (agilex-chassis-mode-cmd-park-brake-flag r))) (and (integerp v) (<= 0 v 1))) (let ((v (agilex-chassis-mode-cmd-can-bus-idx r))) (and (integerp v) (<= 0 v 3))) (let ((v (agilex-chassis-mode-cmd-base-state-req r))) (and (integerp v) (<= 0 v 4))) (let ((v (agilex-chassis-mode-cmd-watchdog-ms r))) (and (integerp v) (<= 20 v 2000)))))
(defun agilex-chassis-mode-cmd-encode (r)
  (when (agilex-chassis-mode-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464992513)
      (wros-write-i32-le out 4 (agilex-chassis-mode-cmd-ctrl-mode-code r))
      (wros-write-i32-le out 8 (agilex-chassis-mode-cmd-park-brake-flag r))
      (wros-write-i32-le out 12 (agilex-chassis-mode-cmd-can-bus-idx r))
      (wros-write-i32-le out 16 (agilex-chassis-mode-cmd-base-state-req r))
      (wros-write-i32-le out 20 (agilex-chassis-mode-cmd-watchdog-ms r))
      out)))
(defun agilex-chassis-mode-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464992513))
    (let ((r (make-agilex-chassis-mode-cmd :ctrl-mode-code (wros-read-i32-le b 4) :park-brake-flag (wros-read-i32-le b 8) :can-bus-idx (wros-read-i32-le b 12) :base-state-req (wros-read-i32-le b 16) :watchdog-ms (wros-read-i32-le b 20))))
      (when (agilex-chassis-mode-cmd-validate r) r))))
;; Record AgilexTwistArmCmd: Scout chassis SE2 twist or Piper 6-DOF joint setpoint
(defstruct agilex-twist-arm-cmd (drive-mode-code 1) (arm-joint-idx 0) (linear-x-mm-s 600) (angular-z-mrad-s 300) (joint-pos-mrad 420))
(defun agilex-twist-arm-cmd-validate (r)
  (and (agilex-twist-arm-cmd-p r) (let ((v (agilex-twist-arm-cmd-drive-mode-code r))) (and (integerp v) (<= 0 v 3))) (let ((v (agilex-twist-arm-cmd-arm-joint-idx r))) (and (integerp v) (<= 0 v 5))) (let ((v (agilex-twist-arm-cmd-linear-x-mm-s r))) (and (integerp v) (<= -3000 v 3000))) (let ((v (agilex-twist-arm-cmd-angular-z-mrad-s r))) (and (integerp v) (<= -2500 v 2500))) (let ((v (agilex-twist-arm-cmd-joint-pos-mrad r))) (and (integerp v) (<= -3142 v 3142)))))
(defun agilex-twist-arm-cmd-encode (r)
  (when (agilex-twist-arm-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464992514)
      (wros-write-i32-le out 4 (agilex-twist-arm-cmd-drive-mode-code r))
      (wros-write-i32-le out 8 (agilex-twist-arm-cmd-arm-joint-idx r))
      (wros-write-i32-le out 12 (agilex-twist-arm-cmd-linear-x-mm-s r))
      (wros-write-i32-le out 16 (agilex-twist-arm-cmd-angular-z-mrad-s r))
      (wros-write-i32-le out 20 (agilex-twist-arm-cmd-joint-pos-mrad r))
      out)))
(defun agilex-twist-arm-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464992514))
    (let ((r (make-agilex-twist-arm-cmd :drive-mode-code (wros-read-i32-le b 4) :arm-joint-idx (wros-read-i32-le b 8) :linear-x-mm-s (wros-read-i32-le b 12) :angular-z-mrad-s (wros-read-i32-le b 16) :joint-pos-mrad (wros-read-i32-le b 20))))
      (when (agilex-twist-arm-cmd-validate r) r))))
;; Record AgilexPiperGripperCmd: Piper end-effector width and front/rear lighting control
(defstruct agilex-piper-gripper-cmd (gripper-enable-flag 1) (stroke-um 35000) (effort-mn 15000) (light-mode-code 1) (light-pct 80))
(defun agilex-piper-gripper-cmd-validate (r)
  (and (agilex-piper-gripper-cmd-p r) (let ((v (agilex-piper-gripper-cmd-gripper-enable-flag r))) (and (integerp v) (<= 0 v 1))) (let ((v (agilex-piper-gripper-cmd-stroke-um r))) (and (integerp v) (<= 0 v 70000))) (let ((v (agilex-piper-gripper-cmd-effort-mn r))) (and (integerp v) (<= 500 v 50000))) (let ((v (agilex-piper-gripper-cmd-light-mode-code r))) (and (integerp v) (<= 0 v 3))) (let ((v (agilex-piper-gripper-cmd-light-pct r))) (and (integerp v) (<= 0 v 100)))))
(defun agilex-piper-gripper-cmd-encode (r)
  (when (agilex-piper-gripper-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464992515)
      (wros-write-i32-le out 4 (agilex-piper-gripper-cmd-gripper-enable-flag r))
      (wros-write-i32-le out 8 (agilex-piper-gripper-cmd-stroke-um r))
      (wros-write-i32-le out 12 (agilex-piper-gripper-cmd-effort-mn r))
      (wros-write-i32-le out 16 (agilex-piper-gripper-cmd-light-mode-code r))
      (wros-write-i32-le out 20 (agilex-piper-gripper-cmd-light-pct r))
      out)))
(defun agilex-piper-gripper-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464992515))
    (let ((r (make-agilex-piper-gripper-cmd :gripper-enable-flag (wros-read-i32-le b 4) :stroke-um (wros-read-i32-le b 8) :effort-mn (wros-read-i32-le b 12) :light-mode-code (wros-read-i32-le b 16) :light-pct (wros-read-i32-le b 20))))
      (when (agilex-piper-gripper-cmd-validate r) r))))
;; Record AgilexPlatformTelemetry: Scout BMS battery voltage, chassis velocity, and Piper feedback
(defstruct agilex-platform-telemetry (ctrl-mode-code 1) (bms-voltage-mv 26400) (bms-current-ma 3200) (meas-vel-mm-s 595) (fault-code-word 0))
(defun agilex-platform-telemetry-validate (r)
  (and (agilex-platform-telemetry-p r) (let ((v (agilex-platform-telemetry-ctrl-mode-code r))) (and (integerp v) (<= 0 v 3))) (let ((v (agilex-platform-telemetry-bms-voltage-mv r))) (and (integerp v) (<= 20000 v 30500))) (let ((v (agilex-platform-telemetry-bms-current-ma r))) (and (integerp v) (<= -50000 v 50000))) (let ((v (agilex-platform-telemetry-meas-vel-mm-s r))) (and (integerp v) (<= -3000 v 3000))) (let ((v (agilex-platform-telemetry-fault-code-word r))) (and (integerp v) (<= 0 v 65535)))))
(defun agilex-platform-telemetry-encode (r)
  (when (agilex-platform-telemetry-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464992516)
      (wros-write-i32-le out 4 (agilex-platform-telemetry-ctrl-mode-code r))
      (wros-write-i32-le out 8 (agilex-platform-telemetry-bms-voltage-mv r))
      (wros-write-i32-le out 12 (agilex-platform-telemetry-bms-current-ma r))
      (wros-write-i32-le out 16 (agilex-platform-telemetry-meas-vel-mm-s r))
      (wros-write-i32-le out 20 (agilex-platform-telemetry-fault-code-word r))
      out)))
(defun agilex-platform-telemetry-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464992516))
    (let ((r (make-agilex-platform-telemetry :ctrl-mode-code (wros-read-i32-le b 4) :bms-voltage-mv (wros-read-i32-le b 8) :bms-current-ma (wros-read-i32-le b 12) :meas-vel-mm-s (wros-read-i32-le b 16) :fault-code-word (wros-read-i32-le b 20))))
      (when (agilex-platform-telemetry-validate r) r))))
;; Subsystem AgilexChassisModeClient: scout_msgs::ScoutControlMode / PiperEnable
(defstruct agilex-chassis-mode-client client (next-seq 1))
(defun agilex-chassis-mode-client-enable-can-control-mode (s cmd)
  (let ((wire (agilex-chassis-mode-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (agilex-chassis-mode-client-next-seq s))) (incf (agilex-chassis-mode-client-next-seq s)) (robot-submit-command-seq (agilex-chassis-mode-client-client s) seq wire)))))
;; Subsystem AgilexMobilityArmClient: scout_msgs::ScoutMotion / PiperJointCtrl
(defstruct agilex-mobility-arm-client client (next-seq 1))
(defun agilex-mobility-arm-client-send-motion-twist-or-joint (s cmd)
  (let ((wire (agilex-twist-arm-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (agilex-mobility-arm-client-next-seq s))) (incf (agilex-mobility-arm-client-next-seq s)) (robot-submit-command-seq (agilex-mobility-arm-client-client s) seq wire)))))
;; Subsystem AgilexPiperGripperClient: scout_msgs::ScoutLightCmd / PiperGripperCtrl
(defstruct agilex-piper-gripper-client client (next-seq 1))
(defun agilex-piper-gripper-client-set-gripper-and-lights (s cmd)
  (let ((wire (agilex-piper-gripper-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (agilex-piper-gripper-client-next-seq s))) (incf (agilex-piper-gripper-client-next-seq s)) (robot-submit-command-seq (agilex-piper-gripper-client-client s) seq wire)))))
;; Subsystem AgilexPlatformTelemetryClient: scout_msgs::ScoutBmsStatus
(defstruct agilex-platform-telemetry-client client (next-seq 1))
(defun agilex-platform-telemetry-client-decode-bms-and-motion (s cmd)
  (let ((wire (agilex-platform-telemetry-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (agilex-platform-telemetry-client-next-seq s))) (incf (agilex-platform-telemetry-client-next-seq s)) (robot-submit-feedback-seq (agilex-platform-telemetry-client-client s) seq wire)))))
(defparameter *mujoco-submit-bytes* 288)
(defparameter *mujoco-result-bytes* 40)
(defparameter *mujoco-status-out-of-range* 13)
(defparameter *mujoco-nq* 8)
(defparameter *mujoco-nv* 8)
(defparameter *mujoco-nu* 7)
(defparameter *mujoco-direct-steps* 128)
(defparameter *native-method-chunks*
  (list
    ",ScoutBase::Connect,ScoutBase::EnableCommandedMode,ScoutBase::SetMotionCommand,ScoutBase::SetLightCommand,ScoutBase::GetRobotState,ScoutBase::GetActuatorState,ScoutBase::GetBmsStatus,ScoutBase::ResetErrorStatus,PiperInterface::EnableArm,PiperInterface::DisableArm,PiperInterface::JointCtrl,PiperInterface::EndPoseCtrl,PiperInterface::GripperCtrl,PiperInterface::EmergencyStop,PiperInterface::GetArmStatus,PiperInterface::GetJointFeedback,"
  ))
(defparameter *native-group-chunks*
  (list
    ",scout_msgs,piper_msgs,ugv_sdk,"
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
