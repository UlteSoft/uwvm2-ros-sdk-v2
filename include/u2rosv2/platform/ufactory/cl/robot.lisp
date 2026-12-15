;; Complete Common Lisp (SBCL) robot bindings, ObservationRecord, DriverEnvelope, and RobotClient for ufactory.
(unless (find-package :uwrosv2-obs) (load "uwrosv2/platform/ufactory/observation.lisp" :verbose nil :print nil))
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
           :*xarm-mode-pos-traj*
           :*xarm-mode-servo-j*
           :*xarm-mode-joint-teach*
           :*xarm-mode-cart-vel*
           :*xarm-state-sport*
           :*xarm-state-ready*
           :*xarm-state-stop*
           :*xarm-err-none*
           :x-arm-axis-state-mode-cmd :make-x-arm-axis-state-mode-cmd :x-arm-axis-state-mode-cmd-validate :x-arm-axis-state-mode-cmd-encode :x-arm-axis-state-mode-cmd-decode
           :x-arm-servo-joint-cmd :make-x-arm-servo-joint-cmd :x-arm-servo-joint-cmd-validate :x-arm-servo-joint-cmd-encode :x-arm-servo-joint-cmd-decode
           :x-arm-gripper-io-cmd :make-x-arm-gripper-io-cmd :x-arm-gripper-io-cmd-validate :x-arm-gripper-io-cmd-encode :x-arm-gripper-io-cmd-decode
           :x-arm-realtime-telemetry :make-x-arm-realtime-telemetry :x-arm-realtime-telemetry-validate :x-arm-realtime-telemetry-encode :x-arm-realtime-telemetry-decode
           :make-x-arm-motion-state-client :x-arm-motion-state-client-enable-and-configure-mode
           :make-x-arm-servo-motion-client :x-arm-servo-motion-client-send-servo-joint-setpoint
           :make-x-arm-gripper-cio-client :x-arm-gripper-cio-client-control-gripper-and-gpio
           :make-x-arm-realtime-telemetry-client :x-arm-realtime-telemetry-client-decode-io-and-error-state
           :*mujoco-submit-bytes* :*mujoco-result-bytes* :*mujoco-status-out-of-range*
           :*mujoco-nq* :*mujoco-nv* :*mujoco-nu* :*mujoco-direct-steps*
           :has-native-method :has-native-group
           :mujoco-admit-target-mrad :mujoco-compute-pd-milli
           :mujoco-encode-driver-submit :mujoco-decode-driver-result
           ))
(in-package :uwrosv2-robot)
(defparameter *extension-module* "uwvm_ros_v2.platform_extension.ufactory.v1")
(defparameter *default-version* 65536)
(defparameter *default-profile-id* 740312003)
(defparameter *has-profile* t)
(defparameter *has-rt* nil)
(defparameter *profile-count* 2)
(defparameter *wire-type-count* 1)
(defparameter *official-record-count* 20)
(defparameter *official-constant-count* 13)
(defparameter *route-count* 6)
(defparameter *route-sample-count* 6)
(defparameter *feedback-route-count* 2)
(defparameter *command-route-count* 4)
(defparameter *rt-op-count* 0)
(defparameter *native-method-count* 16)
(defparameter *operations*
  '(
    "ufactory.version" "ufactory.profile" "ufactory.wire.decode" "ufactory.wire.encode"
    "ufactory.feedback.submit" "ufactory.feedback.take" "ufactory.command.submit" "ufactory.command.result"
  ))
(defparameter *profiles*
  '(
    ("PROFILE_XARM_ROS2_2_0_0" . 2924500240) ("PROFILE_XARM_ROS_1_0_0" . 740312003)
  ))
(defparameter *wire-types*
  '(
    ("WIRE_TYPE_XARM_MSGS_IOSTATE" . 1)
  ))
(defparameter *official-constants*
  '(
    ("CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_POS_TRAJ" . 0) ("CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_SERVO_J" . 1) ("CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_TEACH_J" . 2) ("CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_CART_VEL" . 5)
    ("CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_SPORT" . 1) ("CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_READY" . 2) ("CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_STOP" . 4) ("CONST_XARM_MSGS_MSG_IOSTATE_DIGITAL_PORT_COUNT" . 8)
    ("CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_PAUSE" . 3) ("CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_SYS_ERROR" . 5) ("CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_CART_LINEAR" . 4) ("CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_JOG" . 6)
    ("CONST_XARM_MSGS_MSG_IOSTATE_CGPIO_INPUT_COUNT" . 16)
  ))
(defparameter *official-records*
  '(
    "xarm_msgs/IOState" "xarm_msgs/msg/IOState" "xarm_msgs/msg/RobotMsg" "xarm_msgs/msg/CIOState"
    "xarm_msgs/msg/MoveVelocity" "xarm_msgs/srv/MoveJoint_Request" "xarm_msgs/srv/MoveJoint_Response" "xarm_msgs/srv/MoveCartesian_Request"
    "xarm_msgs/srv/MoveCartesian_Response" "xarm_msgs/srv/SetInt16_Request" "xarm_msgs/srv/SetInt16_Response" "xarm_msgs/srv/GripperMove_Request"
    "xarm_msgs/srv/GripperMove_Response" "xarm_msgs/srv/SetDigitalIO_Request" "xarm_msgs/srv/SetDigitalIO_Response" "xarm_msgs/msg/FtcSnapshot"
    "xarm_msgs/srv/SetFloat32_Request" "xarm_msgs/srv/SetFloat32_Response" "xarm_msgs/srv/Call_Request" "xarm_msgs/srv/Call_Response"
  ))
(defparameter *routes*
  '(
    "/ufactory/read" "/ufactory/read" "/ufactory/call" "/ufactory/publish"
    "/ufactory/call" "/ufactory/publish"
  ))
(defparameter *rt-operations*
  '(
  ))
(defparameter *feedback-routes* '(
    "/ufactory/read"
  ))
(defparameter *command-routes* '(
    "/ufactory/call" "/ufactory/publish"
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
(defparameter *sample-frame* #(1 0 0 0 0 0 0 0 0 0 160 63 0 0 96 64))
(defparameter *record-fields*
  (list
   (list :digital-1 0 0 0 4 nil #(1 0 0 0))
   (list :digital-2 1 0 4 4 nil #(0 0 0 0))
   (list :analog-1 2 0 8 4 nil #(0 0 160 63))
   (list :analog-2 3 0 12 4 nil #(0 0 96 64))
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
      (funcall (robot-client-transport client) "ufactory.version")
      *default-version*))

(defun robot-profile (client)
  (if (not *has-profile*) 0
      (if (robot-client-transport client)
          (funcall (robot-client-transport client) "ufactory.profile")
          *default-profile-id*)))

(defun robot-encode-wire (client type-id payload &optional big-endian)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "ufactory.wire.encode" type-id big-endian (robot-client-memory-index client) payload)
      (values 0 (copy-seq payload))))

(defun robot-decode-wire (client type-id wire &optional rmw-buffer)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "ufactory.wire.decode" type-id rmw-buffer (robot-client-memory-index client) wire)
      (values 0 (copy-seq wire))))

(defun robot-feedback-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "ufactory.feedback.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-feedback-take (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "ufactory.feedback.take" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 #())))

(defun robot-command-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "ufactory.command.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-command-result (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "ufactory.command.result" (robot-client-capability client) (robot-client-memory-index client) req)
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
(defparameter *domain-control-hz* 250)
(defparameter *xarm-mode-pos-traj* 0)
(defparameter *xarm-mode-servo-j* 1)
(defparameter *xarm-mode-joint-teach* 2)
(defparameter *xarm-mode-cart-vel* 5)
(defparameter *xarm-state-sport* 1)
(defparameter *xarm-state-ready* 2)
(defparameter *xarm-state-stop* 4)
(defparameter *xarm-err-none* 0)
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
;; Record XArmAxisStateModeCmd: xArm motion_enable, set_mode(0..6), set_state, and clean_error
(defstruct x-arm-axis-state-mode-cmd (motion-enable-bit 1) (ctrl-mode-code 1) (robot-state-req 0) (clean-error-bit 1) (axis-dof-cnt 7))
(defun x-arm-axis-state-mode-cmd-validate (r)
  (and (x-arm-axis-state-mode-cmd-p r) (let ((v (x-arm-axis-state-mode-cmd-motion-enable-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (x-arm-axis-state-mode-cmd-ctrl-mode-code r))) (and (integerp v) (<= 0 v 7))) (let ((v (x-arm-axis-state-mode-cmd-robot-state-req r))) (and (integerp v) (<= 0 v 5))) (let ((v (x-arm-axis-state-mode-cmd-clean-error-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (x-arm-axis-state-mode-cmd-axis-dof-cnt r))) (and (integerp v) (<= 5 v 7)))))
(defun x-arm-axis-state-mode-cmd-encode (r)
  (when (x-arm-axis-state-mode-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464999937)
      (wros-write-i32-le out 4 (x-arm-axis-state-mode-cmd-motion-enable-bit r))
      (wros-write-i32-le out 8 (x-arm-axis-state-mode-cmd-ctrl-mode-code r))
      (wros-write-i32-le out 12 (x-arm-axis-state-mode-cmd-robot-state-req r))
      (wros-write-i32-le out 16 (x-arm-axis-state-mode-cmd-clean-error-bit r))
      (wros-write-i32-le out 20 (x-arm-axis-state-mode-cmd-axis-dof-cnt r))
      out)))
(defun x-arm-axis-state-mode-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464999937))
    (let ((r (make-x-arm-axis-state-mode-cmd :motion-enable-bit (wros-read-i32-le b 4) :ctrl-mode-code (wros-read-i32-le b 8) :robot-state-req (wros-read-i32-le b 12) :clean-error-bit (wros-read-i32-le b 16) :axis-dof-cnt (wros-read-i32-le b 20))))
      (when (x-arm-axis-state-mode-cmd-validate r) r))))
;; Record XArmServoJointCmd: 250Hz xArm set_servo_angle_j / set_servo_angle command
(defstruct x-arm-servo-joint-cmd (servo-stream-bit 1) (axis-index 2) (angle-mdeg 45000) (speed-mdeg-s 30000) (acc-mdeg-s2 60000))
(defun x-arm-servo-joint-cmd-validate (r)
  (and (x-arm-servo-joint-cmd-p r) (let ((v (x-arm-servo-joint-cmd-servo-stream-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (x-arm-servo-joint-cmd-axis-index r))) (and (integerp v) (<= 0 v 6))) (let ((v (x-arm-servo-joint-cmd-angle-mdeg r))) (and (integerp v) (<= -360000 v 360000))) (let ((v (x-arm-servo-joint-cmd-speed-mdeg-s r))) (and (integerp v) (<= 100 v 180000))) (let ((v (x-arm-servo-joint-cmd-acc-mdeg-s2 r))) (and (integerp v) (<= 100 v 500000)))))
(defun x-arm-servo-joint-cmd-encode (r)
  (when (x-arm-servo-joint-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464999938)
      (wros-write-i32-le out 4 (x-arm-servo-joint-cmd-servo-stream-bit r))
      (wros-write-i32-le out 8 (x-arm-servo-joint-cmd-axis-index r))
      (wros-write-i32-le out 12 (x-arm-servo-joint-cmd-angle-mdeg r))
      (wros-write-i32-le out 16 (x-arm-servo-joint-cmd-speed-mdeg-s r))
      (wros-write-i32-le out 20 (x-arm-servo-joint-cmd-acc-mdeg-s2 r))
      out)))
(defun x-arm-servo-joint-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464999938))
    (let ((r (make-x-arm-servo-joint-cmd :servo-stream-bit (wros-read-i32-le b 4) :axis-index (wros-read-i32-le b 8) :angle-mdeg (wros-read-i32-le b 12) :speed-mdeg-s (wros-read-i32-le b 16) :acc-mdeg-s2 (wros-read-i32-le b 20))))
      (when (x-arm-servo-joint-cmd-validate r) r))))
;; Record XArmGripperIoCmd: xArm BIO/Controller GPIO output and Gripper position/speed command
(defstruct x-arm-gripper-io-cmd (gripper-enable-bit 1) (gripper-pos-ticks 450) (gripper-speed-ticks 1500) (tgpio-do-mask 1) (cgpio-do-mask 2))
(defun x-arm-gripper-io-cmd-validate (r)
  (and (x-arm-gripper-io-cmd-p r) (let ((v (x-arm-gripper-io-cmd-gripper-enable-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (x-arm-gripper-io-cmd-gripper-pos-ticks r))) (and (integerp v) (<= 0 v 850))) (let ((v (x-arm-gripper-io-cmd-gripper-speed-ticks r))) (and (integerp v) (<= 100 v 5000))) (let ((v (x-arm-gripper-io-cmd-tgpio-do-mask r))) (and (integerp v) (<= 0 v 3))) (let ((v (x-arm-gripper-io-cmd-cgpio-do-mask r))) (and (integerp v) (<= 0 v 255)))))
(defun x-arm-gripper-io-cmd-encode (r)
  (when (x-arm-gripper-io-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464999939)
      (wros-write-i32-le out 4 (x-arm-gripper-io-cmd-gripper-enable-bit r))
      (wros-write-i32-le out 8 (x-arm-gripper-io-cmd-gripper-pos-ticks r))
      (wros-write-i32-le out 12 (x-arm-gripper-io-cmd-gripper-speed-ticks r))
      (wros-write-i32-le out 16 (x-arm-gripper-io-cmd-tgpio-do-mask r))
      (wros-write-i32-le out 20 (x-arm-gripper-io-cmd-cgpio-do-mask r))
      out)))
(defun x-arm-gripper-io-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464999939))
    (let ((r (make-x-arm-gripper-io-cmd :gripper-enable-bit (wros-read-i32-le b 4) :gripper-pos-ticks (wros-read-i32-le b 8) :gripper-speed-ticks (wros-read-i32-le b 12) :tgpio-do-mask (wros-read-i32-le b 16) :cgpio-do-mask (wros-read-i32-le b 20))))
      (when (x-arm-gripper-io-cmd-validate r) r))))
;; Record XArmRealtimeTelemetry: xArm IOState, error code, and real-time joint angle telemetry
(defstruct x-arm-realtime-telemetry (err-code 0) (warn-code 0) (digital-io-word 1) (meas-q-mdeg 44990) (collision-sens 3))
(defun x-arm-realtime-telemetry-validate (r)
  (and (x-arm-realtime-telemetry-p r) (let ((v (x-arm-realtime-telemetry-err-code r))) (and (integerp v) (<= 0 v 255))) (let ((v (x-arm-realtime-telemetry-warn-code r))) (and (integerp v) (<= 0 v 255))) (let ((v (x-arm-realtime-telemetry-digital-io-word r))) (and (integerp v) (<= 0 v 65535))) (let ((v (x-arm-realtime-telemetry-meas-q-mdeg r))) (and (integerp v) (<= -360000 v 360000))) (let ((v (x-arm-realtime-telemetry-collision-sens r))) (and (integerp v) (<= 0 v 5)))))
(defun x-arm-realtime-telemetry-encode (r)
  (when (x-arm-realtime-telemetry-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464999940)
      (wros-write-i32-le out 4 (x-arm-realtime-telemetry-err-code r))
      (wros-write-i32-le out 8 (x-arm-realtime-telemetry-warn-code r))
      (wros-write-i32-le out 12 (x-arm-realtime-telemetry-digital-io-word r))
      (wros-write-i32-le out 16 (x-arm-realtime-telemetry-meas-q-mdeg r))
      (wros-write-i32-le out 20 (x-arm-realtime-telemetry-collision-sens r))
      out)))
(defun x-arm-realtime-telemetry-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464999940))
    (let ((r (make-x-arm-realtime-telemetry :err-code (wros-read-i32-le b 4) :warn-code (wros-read-i32-le b 8) :digital-io-word (wros-read-i32-le b 12) :meas-q-mdeg (wros-read-i32-le b 16) :collision-sens (wros-read-i32-le b 20))))
      (when (x-arm-realtime-telemetry-validate r) r))))
;; Subsystem XArmMotionStateClient: xarm_msgs::srv::SetInt16 / Call
(defstruct x-arm-motion-state-client client (next-seq 1))
(defun x-arm-motion-state-client-enable-and-configure-mode (s cmd)
  (let ((wire (x-arm-axis-state-mode-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (x-arm-motion-state-client-next-seq s))) (incf (x-arm-motion-state-client-next-seq s)) (robot-submit-command-seq (x-arm-motion-state-client-client s) seq wire)))))
;; Subsystem XArmServoMotionClient: xarm_msgs::srv::MoveJoint
(defstruct x-arm-servo-motion-client client (next-seq 1))
(defun x-arm-servo-motion-client-send-servo-joint-setpoint (s cmd)
  (let ((wire (x-arm-servo-joint-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (x-arm-servo-motion-client-next-seq s))) (incf (x-arm-servo-motion-client-next-seq s)) (robot-submit-command-seq (x-arm-servo-motion-client-client s) seq wire)))))
;; Subsystem XArmGripperCioClient: xarm_msgs::srv::GripperMove / SetDigitalIO
(defstruct x-arm-gripper-cio-client client (next-seq 1))
(defun x-arm-gripper-cio-client-control-gripper-and-gpio (s cmd)
  (let ((wire (x-arm-gripper-io-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (x-arm-gripper-cio-client-next-seq s))) (incf (x-arm-gripper-cio-client-next-seq s)) (robot-submit-command-seq (x-arm-gripper-cio-client-client s) seq wire)))))
;; Subsystem XArmRealtimeTelemetryClient: xarm_msgs::msg::IOState / RobotMsg
(defstruct x-arm-realtime-telemetry-client client (next-seq 1))
(defun x-arm-realtime-telemetry-client-decode-io-and-error-state (s cmd)
  (let ((wire (x-arm-realtime-telemetry-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (x-arm-realtime-telemetry-client-next-seq s))) (incf (x-arm-realtime-telemetry-client-next-seq s)) (robot-submit-feedback-seq (x-arm-realtime-telemetry-client-client s) seq wire)))))
(defparameter *mujoco-submit-bytes* 288)
(defparameter *mujoco-result-bytes* 40)
(defparameter *mujoco-status-out-of-range* 13)
(defparameter *mujoco-nq* 6)
(defparameter *mujoco-nv* 6)
(defparameter *mujoco-nu* 6)
(defparameter *mujoco-direct-steps* 128)
(defparameter *native-method-chunks*
  (list
    ",XArmAPI::motion_enable,XArmAPI::set_mode,XArmAPI::set_state,XArmAPI::clean_error,XArmAPI::clean_warn,XArmAPI::set_servo_angle,XArmAPI::set_servo_angle_j,XArmAPI::set_position,XArmAPI::set_servo_cartesian,XArmAPI::set_gripper_enable,XArmAPI::set_gripper_position,XArmAPI::set_tgpio_digital,XArmAPI::set_cgpio_digital,XArmAPI::get_state,XArmAPI::get_err_warn_code,XArmAPI::emergency_stop,"
  ))
(defparameter *native-group-chunks*
  (list
    ",xarm_msgs,xarm_api,XArmAPI,"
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
