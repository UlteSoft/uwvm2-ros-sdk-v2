;; Complete Common Lisp (SBCL) robot bindings, ObservationRecord, DriverEnvelope, and RobotClient for trossen.
(unless (find-package :uwrosv2-obs) (load "uwrosv2/platform/trossen/observation.lisp" :verbose nil :print nil))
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
           :*interbotix-op-position*
           :*interbotix-op-ext-position*
           :*interbotix-op-velocity*
           :*interbotix-op-pwm*
           :*interbotix-torque-on*
           :*interbotix-torque-off*
           :*interbotix-gripper-release*
           :*interbotix-gripper-grasp*
           :interbotix-operating-mode-cmd :make-interbotix-operating-mode-cmd :interbotix-operating-mode-cmd-validate :interbotix-operating-mode-cmd-encode :interbotix-operating-mode-cmd-decode
           :interbotix-joint-group-cmd :make-interbotix-joint-group-cmd :interbotix-joint-group-cmd-validate :interbotix-joint-group-cmd-encode :interbotix-joint-group-cmd-decode
           :interbotix-gripper-pwm-cmd :make-interbotix-gripper-pwm-cmd :interbotix-gripper-pwm-cmd-validate :interbotix-gripper-pwm-cmd-encode :interbotix-gripper-pwm-cmd-decode
           :interbotix-arm-telemetry :make-interbotix-arm-telemetry :interbotix-arm-telemetry-validate :interbotix-arm-telemetry-encode :interbotix-arm-telemetry-decode
           :make-interbotix-mode-config-client :interbotix-mode-config-client-set-operating-mode-and-torque
           :make-interbotix-joint-group-client :interbotix-joint-group-client-publish-joint-group-command
           :make-interbotix-gripper-pwm-client :interbotix-gripper-pwm-client-actuate-gripper-pwm
           :make-interbotix-arm-telemetry-client :interbotix-arm-telemetry-client-read-joint-temps-and-loads
           :*mujoco-submit-bytes* :*mujoco-result-bytes* :*mujoco-status-out-of-range*
           :*mujoco-nq* :*mujoco-nv* :*mujoco-nu* :*mujoco-direct-steps*
           :has-native-method :has-native-group
           :mujoco-admit-target-mrad :mujoco-compute-pd-milli
           :mujoco-encode-driver-submit :mujoco-decode-driver-result
           ))
(in-package :uwrosv2-robot)
(defparameter *extension-module* "uwvm_ros_v2.platform_extension.trossen.v1")
(defparameter *default-version* 65536)
(defparameter *default-profile-id* 2513120984)
(defparameter *has-profile* t)
(defparameter *has-rt* nil)
(defparameter *profile-count* 2)
(defparameter *wire-type-count* 1)
(defparameter *official-record-count* 19)
(defparameter *official-constant-count* 13)
(defparameter *route-count* 6)
(defparameter *route-sample-count* 6)
(defparameter *feedback-route-count* 2)
(defparameter *command-route-count* 4)
(defparameter *rt-op-count* 0)
(defparameter *native-method-count* 16)
(defparameter *operations*
  '(
    "trossen.version" "trossen.profile" "trossen.wire.decode" "trossen.wire.encode"
    "trossen.feedback.submit" "trossen.feedback.take" "trossen.command.submit" "trossen.command.result"
  ))
(defparameter *profiles*
  '(
    ("PROFILE_INTERBOTIX_ROS2_2_0_0" . 3548952230) ("PROFILE_INTERBOTIX_1_0_0" . 2513120984)
  ))
(defparameter *wire-types*
  '(
    ("WIRE_TYPE_INTERBOTIX_XS_MSGS_JOINTTEMPS" . 1)
  ))
(defparameter *official-constants*
  '(
    ("CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_POSITION" . 0) ("CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_EXT_POSITION" . 1) ("CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_VELOCITY" . 2) ("CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_PWM" . 3)
    ("CONST_INTERBOTIX_XS_MSGS_SRV_TORQUEENABLE_CMD_TYPE_GROUP" . 0) ("CONST_INTERBOTIX_XS_MSGS_SRV_TORQUEENABLE_CMD_TYPE_SINGLE" . 1) ("CONST_INTERBOTIX_XS_MSGS_MSG_JOINTTEMPS_SHUTDOWN_TEMP_C" . 80) ("CONST_INTERBOTIX_XS_MSGS_MSG_JOINTSINGLECOMMAND_GRIPPER_DEFAULT_PWM" . 250)
    ("CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_CURRENT" . 4) ("CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_CURRENT_POS" . 5) ("CONST_INTERBOTIX_XS_MSGS_MSG_JOINTTEMPS_WARN_TEMP_C" . 70) ("CONST_INTERBOTIX_XS_MSGS_MSG_JOINTSINGLECOMMAND_GRIPPER_MIN_PWM" . 150)
    ("CONST_INTERBOTIX_XS_MSGS_MSG_JOINTSINGLECOMMAND_GRIPPER_MAX_PWM" . 350)
  ))
(defparameter *official-records*
  '(
    "interbotix_xs_msgs/JointTemps" "interbotix_xs_msgs/msg/JointTemps" "interbotix_xs_msgs/msg/JointGroupCommand" "interbotix_xs_msgs/msg/JointSingleCommand"
    "interbotix_xs_msgs/msg/JointTrajectoryCommand" "interbotix_xs_msgs/msg/ArmJoy" "interbotix_xs_msgs/srv/OperatingModes_Request" "interbotix_xs_msgs/srv/OperatingModes_Response"
    "interbotix_xs_msgs/srv/TorqueEnable_Request" "interbotix_xs_msgs/srv/TorqueEnable_Response" "interbotix_xs_msgs/srv/RegisterValues_Request" "interbotix_xs_msgs/srv/RegisterValues_Response"
    "interbotix_xs_msgs/srv/RobotInfo_Request" "interbotix_xs_msgs/srv/RobotInfo_Response" "interbotix_xs_msgs/msg/TurretJoy" "interbotix_xs_msgs/msg/LocobotJoy"
    "interbotix_xs_msgs/msg/HexJoy" "interbotix_xs_msgs/srv/Reboot_Request" "interbotix_xs_msgs/srv/Reboot_Response"
  ))
(defparameter *routes*
  '(
    "/trossen/read" "/trossen/read" "/trossen/publish" "/trossen/call"
    "/trossen/call" "/trossen/publish"
  ))
(defparameter *rt-operations*
  '(
  ))
(defparameter *feedback-routes* '(
    "/trossen/read"
  ))
(defparameter *command-routes* '(
    "/trossen/publish" "/trossen/call"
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
(defparameter *sample-frame* #(2 0 0 0 6 0 0 0 106 111 105 110 116 48 6 0 0 0 106 111 105 110 116 49 2 0 0 0 0 0 0 0 41 0 0 0))
(defparameter *record-fields*
  (list
   (list :temps 1 1 32 4 nil #(41 0 0 0))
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
      (funcall (robot-client-transport client) "trossen.version")
      *default-version*))

(defun robot-profile (client)
  (if (not *has-profile*) 0
      (if (robot-client-transport client)
          (funcall (robot-client-transport client) "trossen.profile")
          *default-profile-id*)))

(defun robot-encode-wire (client type-id payload &optional big-endian)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "trossen.wire.encode" type-id big-endian (robot-client-memory-index client) payload)
      (values 0 (copy-seq payload))))

(defun robot-decode-wire (client type-id wire &optional rmw-buffer)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "trossen.wire.decode" type-id rmw-buffer (robot-client-memory-index client) wire)
      (values 0 (copy-seq wire))))

(defun robot-feedback-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "trossen.feedback.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-feedback-take (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "trossen.feedback.take" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 #())))

(defun robot-command-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "trossen.command.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-command-result (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "trossen.command.result" (robot-client-capability client) (robot-client-memory-index client) req)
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
(defparameter *interbotix-op-position* 0)
(defparameter *interbotix-op-ext-position* 1)
(defparameter *interbotix-op-velocity* 2)
(defparameter *interbotix-op-pwm* 3)
(defparameter *interbotix-torque-on* 1)
(defparameter *interbotix-torque-off* 0)
(defparameter *interbotix-gripper-release* 0)
(defparameter *interbotix-gripper-grasp* 1)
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
;; Record InterbotixOperatingModeCmd: Interbotix OperatingModes service and TorqueEnable command
(defstruct interbotix-operating-mode-cmd (cmd-target-type 0) (operating-mode 0) (torque-enable-bit 1) (profile-vel-ms 1200) (profile-acc-ms 300))
(defun interbotix-operating-mode-cmd-validate (r)
  (and (interbotix-operating-mode-cmd-p r) (let ((v (interbotix-operating-mode-cmd-cmd-target-type r))) (and (integerp v) (<= 0 v 2))) (let ((v (interbotix-operating-mode-cmd-operating-mode r))) (and (integerp v) (<= 0 v 5))) (let ((v (interbotix-operating-mode-cmd-torque-enable-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (interbotix-operating-mode-cmd-profile-vel-ms r))) (and (integerp v) (<= 0 v 10000))) (let ((v (interbotix-operating-mode-cmd-profile-acc-ms r))) (and (integerp v) (<= 0 v 5000)))))
(defun interbotix-operating-mode-cmd-encode (r)
  (when (interbotix-operating-mode-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464999425)
      (wros-write-i32-le out 4 (interbotix-operating-mode-cmd-cmd-target-type r))
      (wros-write-i32-le out 8 (interbotix-operating-mode-cmd-operating-mode r))
      (wros-write-i32-le out 12 (interbotix-operating-mode-cmd-torque-enable-bit r))
      (wros-write-i32-le out 16 (interbotix-operating-mode-cmd-profile-vel-ms r))
      (wros-write-i32-le out 20 (interbotix-operating-mode-cmd-profile-acc-ms r))
      out)))
(defun interbotix-operating-mode-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464999425))
    (let ((r (make-interbotix-operating-mode-cmd :cmd-target-type (wros-read-i32-le b 4) :operating-mode (wros-read-i32-le b 8) :torque-enable-bit (wros-read-i32-le b 12) :profile-vel-ms (wros-read-i32-le b 16) :profile-acc-ms (wros-read-i32-le b 20))))
      (when (interbotix-operating-mode-cmd-validate r) r))))
;; Record InterbotixJointGroupCmd: Interbotix JointGroupCommand multi-axis target radians
(defstruct interbotix-joint-group-cmd (group-idx 0) (joint-idx 1) (angle-mrad 520) (moving-time-ms 1500) (accel-time-ms 300))
(defun interbotix-joint-group-cmd-validate (r)
  (and (interbotix-joint-group-cmd-p r) (let ((v (interbotix-joint-group-cmd-group-idx r))) (and (integerp v) (<= 0 v 4))) (let ((v (interbotix-joint-group-cmd-joint-idx r))) (and (integerp v) (<= 0 v 5))) (let ((v (interbotix-joint-group-cmd-angle-mrad r))) (and (integerp v) (<= -3142 v 3142))) (let ((v (interbotix-joint-group-cmd-moving-time-ms r))) (and (integerp v) (<= 10 v 30000))) (let ((v (interbotix-joint-group-cmd-accel-time-ms r))) (and (integerp v) (<= 0 v 10000)))))
(defun interbotix-joint-group-cmd-encode (r)
  (when (interbotix-joint-group-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464999426)
      (wros-write-i32-le out 4 (interbotix-joint-group-cmd-group-idx r))
      (wros-write-i32-le out 8 (interbotix-joint-group-cmd-joint-idx r))
      (wros-write-i32-le out 12 (interbotix-joint-group-cmd-angle-mrad r))
      (wros-write-i32-le out 16 (interbotix-joint-group-cmd-moving-time-ms r))
      (wros-write-i32-le out 20 (interbotix-joint-group-cmd-accel-time-ms r))
      out)))
(defun interbotix-joint-group-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464999426))
    (let ((r (make-interbotix-joint-group-cmd :group-idx (wros-read-i32-le b 4) :joint-idx (wros-read-i32-le b 8) :angle-mrad (wros-read-i32-le b 12) :moving-time-ms (wros-read-i32-le b 16) :accel-time-ms (wros-read-i32-le b 20))))
      (when (interbotix-joint-group-cmd-validate r) r))))
;; Record InterbotixGripperPwmCmd: Interbotix WidowX/ViperX PWM gripper grasp/release command
(defstruct interbotix-gripper-pwm-cmd (gripper-mode-code 1) (pwm-cmd-ticks 250) (delay-ms 400) (pressure-permille 550) (sleep-pose-bit 0))
(defun interbotix-gripper-pwm-cmd-validate (r)
  (and (interbotix-gripper-pwm-cmd-p r) (let ((v (interbotix-gripper-pwm-cmd-gripper-mode-code r))) (and (integerp v) (<= 0 v 2))) (let ((v (interbotix-gripper-pwm-cmd-pwm-cmd-ticks r))) (and (integerp v) (<= -500 v 500))) (let ((v (interbotix-gripper-pwm-cmd-delay-ms r))) (and (integerp v) (<= 0 v 5000))) (let ((v (interbotix-gripper-pwm-cmd-pressure-permille r))) (and (integerp v) (<= 100 v 1000))) (let ((v (interbotix-gripper-pwm-cmd-sleep-pose-bit r))) (and (integerp v) (<= 0 v 1)))))
(defun interbotix-gripper-pwm-cmd-encode (r)
  (when (interbotix-gripper-pwm-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464999427)
      (wros-write-i32-le out 4 (interbotix-gripper-pwm-cmd-gripper-mode-code r))
      (wros-write-i32-le out 8 (interbotix-gripper-pwm-cmd-pwm-cmd-ticks r))
      (wros-write-i32-le out 12 (interbotix-gripper-pwm-cmd-delay-ms r))
      (wros-write-i32-le out 16 (interbotix-gripper-pwm-cmd-pressure-permille r))
      (wros-write-i32-le out 20 (interbotix-gripper-pwm-cmd-sleep-pose-bit r))
      out)))
(defun interbotix-gripper-pwm-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464999427))
    (let ((r (make-interbotix-gripper-pwm-cmd :gripper-mode-code (wros-read-i32-le b 4) :pwm-cmd-ticks (wros-read-i32-le b 8) :delay-ms (wros-read-i32-le b 12) :pressure-permille (wros-read-i32-le b 16) :sleep-pose-bit (wros-read-i32-le b 20))))
      (when (interbotix-gripper-pwm-cmd-validate r) r))))
;; Record InterbotixArmTelemetry: Interbotix JointTemps (celsius) and servo load telemetry
(defstruct interbotix-arm-telemetry (joint-count 6) (waist-temp-c 41) (shoulder-temp-c 43) (meas-q-mrad 518) (torque-enabled-bit 1))
(defun interbotix-arm-telemetry-validate (r)
  (and (interbotix-arm-telemetry-p r) (let ((v (interbotix-arm-telemetry-joint-count r))) (and (integerp v) (<= 1 v 8))) (let ((v (interbotix-arm-telemetry-waist-temp-c r))) (and (integerp v) (<= 0 v 85))) (let ((v (interbotix-arm-telemetry-shoulder-temp-c r))) (and (integerp v) (<= 0 v 85))) (let ((v (interbotix-arm-telemetry-meas-q-mrad r))) (and (integerp v) (<= -3142 v 3142))) (let ((v (interbotix-arm-telemetry-torque-enabled-bit r))) (and (integerp v) (<= 0 v 1)))))
(defun interbotix-arm-telemetry-encode (r)
  (when (interbotix-arm-telemetry-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464999428)
      (wros-write-i32-le out 4 (interbotix-arm-telemetry-joint-count r))
      (wros-write-i32-le out 8 (interbotix-arm-telemetry-waist-temp-c r))
      (wros-write-i32-le out 12 (interbotix-arm-telemetry-shoulder-temp-c r))
      (wros-write-i32-le out 16 (interbotix-arm-telemetry-meas-q-mrad r))
      (wros-write-i32-le out 20 (interbotix-arm-telemetry-torque-enabled-bit r))
      out)))
(defun interbotix-arm-telemetry-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464999428))
    (let ((r (make-interbotix-arm-telemetry :joint-count (wros-read-i32-le b 4) :waist-temp-c (wros-read-i32-le b 8) :shoulder-temp-c (wros-read-i32-le b 12) :meas-q-mrad (wros-read-i32-le b 16) :torque-enabled-bit (wros-read-i32-le b 20))))
      (when (interbotix-arm-telemetry-validate r) r))))
;; Subsystem InterbotixModeConfigClient: interbotix_xs_msgs::srv::OperatingModes / TorqueEnable
(defstruct interbotix-mode-config-client client (next-seq 1))
(defun interbotix-mode-config-client-set-operating-mode-and-torque (s cmd)
  (let ((wire (interbotix-operating-mode-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (interbotix-mode-config-client-next-seq s))) (incf (interbotix-mode-config-client-next-seq s)) (robot-submit-command-seq (interbotix-mode-config-client-client s) seq wire)))))
;; Subsystem InterbotixJointGroupClient: interbotix_xs_msgs::msg::JointGroupCommand
(defstruct interbotix-joint-group-client client (next-seq 1))
(defun interbotix-joint-group-client-publish-joint-group-command (s cmd)
  (let ((wire (interbotix-joint-group-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (interbotix-joint-group-client-next-seq s))) (incf (interbotix-joint-group-client-next-seq s)) (robot-submit-command-seq (interbotix-joint-group-client-client s) seq wire)))))
;; Subsystem InterbotixGripperPwmClient: interbotix_xs_msgs::msg::JointSingleCommand
(defstruct interbotix-gripper-pwm-client client (next-seq 1))
(defun interbotix-gripper-pwm-client-actuate-gripper-pwm (s cmd)
  (let ((wire (interbotix-gripper-pwm-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (interbotix-gripper-pwm-client-next-seq s))) (incf (interbotix-gripper-pwm-client-next-seq s)) (robot-submit-command-seq (interbotix-gripper-pwm-client-client s) seq wire)))))
;; Subsystem InterbotixArmTelemetryClient: interbotix_xs_msgs::msg::JointTemps
(defstruct interbotix-arm-telemetry-client client (next-seq 1))
(defun interbotix-arm-telemetry-client-read-joint-temps-and-loads (s cmd)
  (let ((wire (interbotix-arm-telemetry-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (interbotix-arm-telemetry-client-next-seq s))) (incf (interbotix-arm-telemetry-client-next-seq s)) (robot-submit-feedback-seq (interbotix-arm-telemetry-client-client s) seq wire)))))
(defparameter *mujoco-submit-bytes* 288)
(defparameter *mujoco-result-bytes* 40)
(defparameter *mujoco-status-out-of-range* 13)
(defparameter *mujoco-nq* 8)
(defparameter *mujoco-nv* 8)
(defparameter *mujoco-nu* 7)
(defparameter *mujoco-direct-steps* 128)
(defparameter *native-method-chunks*
  (list
    ",InterbotixManipulatorXS::start_robot,InterbotixArmXSInterface::set_ee_pose_components,InterbotixArmXSInterface::set_joint_positions,InterbotixArmXSInterface::go_to_home_pose,InterbotixArmXSInterface::go_to_sleep_pose,InterbotixGripperXSInterface::grasp,InterbotixGripperXSInterface::release,InterbotixRobotXSCore::robot_set_operating_modes,InterbotixRobotXSCore::robot_torque_enable,InterbotixRobotXSCore::robot_set_motor_registers,InterbotixRobotXSCore::robot_get_motor_registers,InterbotixRobotXSCore::robot_write_commands,InterbotixManipulatorXS::stop_robot,InterbotixArmXSInterface::set_joint_velocities,InterbotixRobotXSCore::robot_reboot_motors,InterbotixGripperXSInterface::set_pressure,"
  ))
(defparameter *native-group-chunks*
  (list
    ",interbotix_xs_msgs,interbotix_xs_modules,"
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
