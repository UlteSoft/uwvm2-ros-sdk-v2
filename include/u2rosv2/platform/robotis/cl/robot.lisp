;; Complete Common Lisp (SBCL) robot bindings, ObservationRecord, DriverEnvelope, and RobotClient for robotis.
(unless (find-package :uwrosv2-obs) (load "uwrosv2/platform/robotis/observation.lisp" :verbose nil :print nil))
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
           :*dxl-torque-disable*
           :*dxl-torque-enable*
           :*dxl-mode-current*
           :*dxl-mode-velocity*
           :*dxl-mode-position*
           :*dxl-mode-ext-position*
           :*tb3-bumper-none*
           :*dxl-comm-success*
           :dynamixel-operating-mode-cmd :make-dynamixel-operating-mode-cmd :dynamixel-operating-mode-cmd-validate :dynamixel-operating-mode-cmd-encode :dynamixel-operating-mode-cmd-decode
           :dynamixel-sync-goal-cmd :make-dynamixel-sync-goal-cmd :dynamixel-sync-goal-cmd-validate :dynamixel-sync-goal-cmd-encode :dynamixel-sync-goal-cmd-decode
           :dynamixel-register-io-cmd :make-dynamixel-register-io-cmd :dynamixel-register-io-cmd-validate :dynamixel-register-io-cmd-encode :dynamixel-register-io-cmd-decode
           :dynamixel-bus-telemetry :make-dynamixel-bus-telemetry :dynamixel-bus-telemetry-validate :dynamixel-bus-telemetry-encode :dynamixel-bus-telemetry-decode
           :make-dynamixel-torque-mode-client :dynamixel-torque-mode-client-set-operating-mode-and-torque
           :make-dynamixel-sync-write-client :dynamixel-sync-write-client-group-sync-write-goal-positions
           :make-dynamixel-control-table-client :dynamixel-control-table-client-write-control-table-register
           :make-dynamixel-bus-telemetry-client :dynamixel-bus-telemetry-client-decode-turtle-bot3-sensor-state
           :*mujoco-submit-bytes* :*mujoco-result-bytes* :*mujoco-status-out-of-range*
           :*mujoco-nq* :*mujoco-nv* :*mujoco-nu* :*mujoco-direct-steps*
           :has-native-method :has-native-group
           :mujoco-admit-target-mrad :mujoco-compute-pd-milli
           :mujoco-encode-driver-submit :mujoco-decode-driver-result
           ))
(in-package :uwrosv2-robot)
(defparameter *extension-module* "uwvm_ros_v2.platform_extension.robotis.v1")
(defparameter *default-version* 66054)
(defparameter *default-profile-id* 169880558)
(defparameter *has-profile* t)
(defparameter *has-rt* nil)
(defparameter *profile-count* 2)
(defparameter *wire-type-count* 1)
(defparameter *official-record-count* 18)
(defparameter *official-constant-count* 16)
(defparameter *route-count* 6)
(defparameter *route-sample-count* 6)
(defparameter *feedback-route-count* 2)
(defparameter *command-route-count* 4)
(defparameter *rt-op-count* 0)
(defparameter *native-method-count* 16)
(defparameter *operations*
  '(
    "robotis.version" "robotis.profile" "robotis.wire.decode" "robotis.wire.encode"
    "robotis.feedback.submit" "robotis.feedback.take" "robotis.command.submit" "robotis.command.result"
  ))
(defparameter *profiles*
  '(
    ("PROFILE_TURTLEBOT3_ROS2_2_2_6" . 2017983292) ("PROFILE_TURTLEBOT3_1_2_6" . 169880558)
  ))
(defparameter *wire-types*
  '(
    ("WIRE_TYPE_TURTLEBOT3_MSGS_SENSORSTATE" . 1)
  ))
(defparameter *official-constants*
  '(
    ("CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUMPER_FORWARD" . 1) ("CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUMPER_BACKWARD" . 2) ("CONST_TURTLEBOT3_MSGS_SENSORSTATE_CLIFF" . 1) ("CONST_TURTLEBOT3_MSGS_SENSORSTATE_SONAR" . 1)
    ("CONST_TURTLEBOT3_MSGS_SENSORSTATE_ILLUMINATION" . 1) ("CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUTTON0" . 1) ("CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUTTON1" . 2) ("CONST_TURTLEBOT3_MSGS_SENSORSTATE_ERROR_LEFT_MOTOR" . 1)
    ("CONST_TURTLEBOT3_MSGS_SENSORSTATE_ERROR_RIGHT_MOTOR" . 2) ("CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_ON" . 1) ("CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_OFF" . 2) ("CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_DISABLE" . 0)
    ("CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_ENABLE" . 1) ("CONST_DYNAMIXEL_SDK_PROTOCOL_VERSION_2_0" . 2) ("CONST_DYNAMIXEL_SDK_COMM_SUCCESS" . 0) ("CONST_DYNAMIXEL_SDK_COMM_TX_FAIL" . -1001)
  ))
(defparameter *official-records*
  '(
    "turtlebot3_msgs/SensorState" "turtlebot3_msgs/msg/SensorState" "turtlebot3_msgs/msg/Sound" "turtlebot3_msgs/msg/VersionInfo"
    "turtlebot3_msgs/srv/Sound_Request" "turtlebot3_msgs/srv/Sound_Response" "dynamixel_sdk_custom_interfaces/msg/SetPosition" "dynamixel_sdk_custom_interfaces/srv/GetPosition_Request"
    "dynamixel_sdk_custom_interfaces/srv/GetPosition_Response" "dynamixel_workbench_msgs/msg/DynamixelState" "dynamixel_workbench_msgs/msg/DynamixelStateList" "dynamixel_workbench_msgs/srv/DynamixelCommand_Request"
    "dynamixel_workbench_msgs/srv/DynamixelCommand_Response" "dynamixel_workbench_msgs/msg/XM" "dynamixel_workbench_msgs/srv/GetDynamixelInfo_Request" "dynamixel_workbench_msgs/srv/GetDynamixelInfo_Response"
    "turtlebot3_msgs/srv/TakePanorama_Request" "turtlebot3_msgs/srv/TakePanorama_Response"
  ))
(defparameter *routes*
  '(
    "/robotis/read" "/robotis/read" "/robotis/call" "/robotis/call"
    "/robotis/publish" "/robotis/publish"
  ))
(defparameter *rt-operations*
  '(
  ))
(defparameter *feedback-routes* '(
    "/robotis/read"
  ))
(defparameter *command-routes* '(
    "/robotis/call" "/robotis/publish"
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
(defparameter *sample-frame* #(0 0 0 0 0 0 0 0 0 0 0 0 5 0 0 0 102 114 97 109 101 3 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 151 255 255 255 44 1 0 0 0 0 68 65))
(defparameter *record-fields*
  (list
   (list :bumper 4 0 21 1 nil #(3))
   (list :left-encoder 11 0 37 4 nil #(151 255 255 255))
   (list :right-encoder 12 0 41 4 nil #(44 1 0 0))
   (list :battery 13 0 45 4 nil #(0 0 68 65))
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
      (funcall (robot-client-transport client) "robotis.version")
      *default-version*))

(defun robot-profile (client)
  (if (not *has-profile*) 0
      (if (robot-client-transport client)
          (funcall (robot-client-transport client) "robotis.profile")
          *default-profile-id*)))

(defun robot-encode-wire (client type-id payload &optional big-endian)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "robotis.wire.encode" type-id big-endian (robot-client-memory-index client) payload)
      (values 0 (copy-seq payload))))

(defun robot-decode-wire (client type-id wire &optional rmw-buffer)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "robotis.wire.decode" type-id rmw-buffer (robot-client-memory-index client) wire)
      (values 0 (copy-seq wire))))

(defun robot-feedback-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "robotis.feedback.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-feedback-take (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "robotis.feedback.take" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 #())))

(defun robot-command-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "robotis.command.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-command-result (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "robotis.command.result" (robot-client-capability client) (robot-client-memory-index client) req)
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
(defparameter *dxl-torque-disable* 0)
(defparameter *dxl-torque-enable* 1)
(defparameter *dxl-mode-current* 0)
(defparameter *dxl-mode-velocity* 1)
(defparameter *dxl-mode-position* 3)
(defparameter *dxl-mode-ext-position* 4)
(defparameter *tb3-bumper-none* 0)
(defparameter *dxl-comm-success* 0)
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
;; Record DynamixelOperatingModeCmd: Dynamixel Protocol 2.0 TorqueEnable and OperatingMode setup
(defstruct dynamixel-operating-mode-cmd (dxl-motor-id 1) (operating-mode 3) (torque-enable-bit 1) (protocol-ver 2) (baudrate-code 3))
(defun dynamixel-operating-mode-cmd-validate (r)
  (and (dynamixel-operating-mode-cmd-p r) (let ((v (dynamixel-operating-mode-cmd-dxl-motor-id r))) (and (integerp v) (<= 1 v 252))) (let ((v (dynamixel-operating-mode-cmd-operating-mode r))) (and (integerp v) (<= 0 v 16))) (let ((v (dynamixel-operating-mode-cmd-torque-enable-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (dynamixel-operating-mode-cmd-protocol-ver r))) (and (integerp v) (<= 1 v 2))) (let ((v (dynamixel-operating-mode-cmd-baudrate-code r))) (and (integerp v) (<= 0 v 7)))))
(defun dynamixel-operating-mode-cmd-encode (r)
  (when (dynamixel-operating-mode-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464998401)
      (wros-write-i32-le out 4 (dynamixel-operating-mode-cmd-dxl-motor-id r))
      (wros-write-i32-le out 8 (dynamixel-operating-mode-cmd-operating-mode r))
      (wros-write-i32-le out 12 (dynamixel-operating-mode-cmd-torque-enable-bit r))
      (wros-write-i32-le out 16 (dynamixel-operating-mode-cmd-protocol-ver r))
      (wros-write-i32-le out 20 (dynamixel-operating-mode-cmd-baudrate-code r))
      out)))
(defun dynamixel-operating-mode-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464998401))
    (let ((r (make-dynamixel-operating-mode-cmd :dxl-motor-id (wros-read-i32-le b 4) :operating-mode (wros-read-i32-le b 8) :torque-enable-bit (wros-read-i32-le b 12) :protocol-ver (wros-read-i32-le b 16) :baudrate-code (wros-read-i32-le b 20))))
      (when (dynamixel-operating-mode-cmd-validate r) r))))
;; Record DynamixelSyncGoalCmd: 250Hz GroupSyncWrite GoalPosition / TurtleBot3 velocity command
(defstruct dynamixel-sync-goal-cmd (servo-count 4) (target-motor-id 2) (goal-tick-pos 2048) (profile-vel-ticks 150) (goal-current-ma 600))
(defun dynamixel-sync-goal-cmd-validate (r)
  (and (dynamixel-sync-goal-cmd-p r) (let ((v (dynamixel-sync-goal-cmd-servo-count r))) (and (integerp v) (<= 1 v 12))) (let ((v (dynamixel-sync-goal-cmd-target-motor-id r))) (and (integerp v) (<= 1 v 252))) (let ((v (dynamixel-sync-goal-cmd-goal-tick-pos r))) (and (integerp v) (<= -1048575 v 1048575))) (let ((v (dynamixel-sync-goal-cmd-profile-vel-ticks r))) (and (integerp v) (<= 0 v 32767))) (let ((v (dynamixel-sync-goal-cmd-goal-current-ma r))) (and (integerp v) (<= -5000 v 5000)))))
(defun dynamixel-sync-goal-cmd-encode (r)
  (when (dynamixel-sync-goal-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464998402)
      (wros-write-i32-le out 4 (dynamixel-sync-goal-cmd-servo-count r))
      (wros-write-i32-le out 8 (dynamixel-sync-goal-cmd-target-motor-id r))
      (wros-write-i32-le out 12 (dynamixel-sync-goal-cmd-goal-tick-pos r))
      (wros-write-i32-le out 16 (dynamixel-sync-goal-cmd-profile-vel-ticks r))
      (wros-write-i32-le out 20 (dynamixel-sync-goal-cmd-goal-current-ma r))
      out)))
(defun dynamixel-sync-goal-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464998402))
    (let ((r (make-dynamixel-sync-goal-cmd :servo-count (wros-read-i32-le b 4) :target-motor-id (wros-read-i32-le b 8) :goal-tick-pos (wros-read-i32-le b 12) :profile-vel-ticks (wros-read-i32-le b 16) :goal-current-ma (wros-read-i32-le b 20))))
      (when (dynamixel-sync-goal-cmd-validate r) r))))
;; Record DynamixelRegisterIoCmd: Dynamixel control-table register R/W and TurtleBot3 LED/sound
(defstruct dynamixel-register-io-cmd (reg-addr 116) (reg-width-bytes 4) (reg-val 2048) (tb3-sound-id 1) (led-status-bit 1))
(defun dynamixel-register-io-cmd-validate (r)
  (and (dynamixel-register-io-cmd-p r) (let ((v (dynamixel-register-io-cmd-reg-addr r))) (and (integerp v) (<= 0 v 650))) (let ((v (dynamixel-register-io-cmd-reg-width-bytes r))) (and (integerp v) (<= 1 v 4))) (let ((v (dynamixel-register-io-cmd-reg-val r))) (and (integerp v) (<= -1000000 v 1000000))) (let ((v (dynamixel-register-io-cmd-tb3-sound-id r))) (and (integerp v) (<= 0 v 6))) (let ((v (dynamixel-register-io-cmd-led-status-bit r))) (and (integerp v) (<= 0 v 1)))))
(defun dynamixel-register-io-cmd-encode (r)
  (when (dynamixel-register-io-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464998403)
      (wros-write-i32-le out 4 (dynamixel-register-io-cmd-reg-addr r))
      (wros-write-i32-le out 8 (dynamixel-register-io-cmd-reg-width-bytes r))
      (wros-write-i32-le out 12 (dynamixel-register-io-cmd-reg-val r))
      (wros-write-i32-le out 16 (dynamixel-register-io-cmd-tb3-sound-id r))
      (wros-write-i32-le out 20 (dynamixel-register-io-cmd-led-status-bit r))
      out)))
(defun dynamixel-register-io-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464998403))
    (let ((r (make-dynamixel-register-io-cmd :reg-addr (wros-read-i32-le b 4) :reg-width-bytes (wros-read-i32-le b 8) :reg-val (wros-read-i32-le b 12) :tb3-sound-id (wros-read-i32-le b 16) :led-status-bit (wros-read-i32-le b 20))))
      (when (dynamixel-register-io-cmd-validate r) r))))
;; Record DynamixelBusTelemetry: TurtleBot3 SensorState encoders, bumper, cliff, and battery telemetry
(defstruct dynamixel-bus-telemetry (bumper-state-mask 0) (batt-voltage-mv 11800) (left-enc-ticks 4096) (right-enc-ticks 4100) (hw-err-status 0))
(defun dynamixel-bus-telemetry-validate (r)
  (and (dynamixel-bus-telemetry-p r) (let ((v (dynamixel-bus-telemetry-bumper-state-mask r))) (and (integerp v) (<= 0 v 15))) (let ((v (dynamixel-bus-telemetry-batt-voltage-mv r))) (and (integerp v) (<= 9500 v 13200))) (let ((v (dynamixel-bus-telemetry-left-enc-ticks r))) (and (integerp v) (<= -10000000 v 10000000))) (let ((v (dynamixel-bus-telemetry-right-enc-ticks r))) (and (integerp v) (<= -10000000 v 10000000))) (let ((v (dynamixel-bus-telemetry-hw-err-status r))) (and (integerp v) (<= 0 v 255)))))
(defun dynamixel-bus-telemetry-encode (r)
  (when (dynamixel-bus-telemetry-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464998404)
      (wros-write-i32-le out 4 (dynamixel-bus-telemetry-bumper-state-mask r))
      (wros-write-i32-le out 8 (dynamixel-bus-telemetry-batt-voltage-mv r))
      (wros-write-i32-le out 12 (dynamixel-bus-telemetry-left-enc-ticks r))
      (wros-write-i32-le out 16 (dynamixel-bus-telemetry-right-enc-ticks r))
      (wros-write-i32-le out 20 (dynamixel-bus-telemetry-hw-err-status r))
      out)))
(defun dynamixel-bus-telemetry-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464998404))
    (let ((r (make-dynamixel-bus-telemetry :bumper-state-mask (wros-read-i32-le b 4) :batt-voltage-mv (wros-read-i32-le b 8) :left-enc-ticks (wros-read-i32-le b 12) :right-enc-ticks (wros-read-i32-le b 16) :hw-err-status (wros-read-i32-le b 20))))
      (when (dynamixel-bus-telemetry-validate r) r))))
;; Subsystem DynamixelTorqueModeClient: dynamixel::PacketHandler::write1ByteTxRx
(defstruct dynamixel-torque-mode-client client (next-seq 1))
(defun dynamixel-torque-mode-client-set-operating-mode-and-torque (s cmd)
  (let ((wire (dynamixel-operating-mode-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (dynamixel-torque-mode-client-next-seq s))) (incf (dynamixel-torque-mode-client-next-seq s)) (robot-submit-command-seq (dynamixel-torque-mode-client-client s) seq wire)))))
;; Subsystem DynamixelSyncWriteClient: dynamixel::GroupSyncWrite::txPacket
(defstruct dynamixel-sync-write-client client (next-seq 1))
(defun dynamixel-sync-write-client-group-sync-write-goal-positions (s cmd)
  (let ((wire (dynamixel-sync-goal-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (dynamixel-sync-write-client-next-seq s))) (incf (dynamixel-sync-write-client-next-seq s)) (robot-submit-command-seq (dynamixel-sync-write-client-client s) seq wire)))))
;; Subsystem DynamixelControlTableClient: dynamixel_sdk_custom_interfaces::srv::SetPosition / Sound
(defstruct dynamixel-control-table-client client (next-seq 1))
(defun dynamixel-control-table-client-write-control-table-register (s cmd)
  (let ((wire (dynamixel-register-io-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (dynamixel-control-table-client-next-seq s))) (incf (dynamixel-control-table-client-next-seq s)) (robot-submit-command-seq (dynamixel-control-table-client-client s) seq wire)))))
;; Subsystem DynamixelBusTelemetryClient: turtlebot3_msgs::msg::SensorState / SyncRead
(defstruct dynamixel-bus-telemetry-client client (next-seq 1))
(defun dynamixel-bus-telemetry-client-decode-turtle-bot3-sensor-state (s cmd)
  (let ((wire (dynamixel-bus-telemetry-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (dynamixel-bus-telemetry-client-next-seq s))) (incf (dynamixel-bus-telemetry-client-next-seq s)) (robot-submit-feedback-seq (dynamixel-bus-telemetry-client-client s) seq wire)))))
(defparameter *mujoco-submit-bytes* 288)
(defparameter *mujoco-result-bytes* 40)
(defparameter *mujoco-status-out-of-range* 13)
(defparameter *mujoco-nq* 27)
(defparameter *mujoco-nv* 26)
(defparameter *mujoco-nu* 20)
(defparameter *mujoco-direct-steps* 128)
(defparameter *native-method-chunks*
  (list
    ",PortHandler::openPort,PortHandler::setBaudRate,PacketHandler::ping,PacketHandler::write1ByteTxRx,PacketHandler::write4ByteTxRx,PacketHandler::read4ByteTxRx,GroupSyncWrite::addParam,GroupSyncWrite::txPacket,GroupSyncRead::txRxPacket,GroupBulkWrite::txPacket,GroupBulkRead::txRxPacket,TurtleBot3::drive,TurtleBot3::setSound,TurtleBot3::getSensorState,PortHandler::closePort,PacketHandler::getRxPacketError,"
  ))
(defparameter *native-group-chunks*
  (list
    ",dynamixel_sdk,turtlebot3_msgs,dynamixel_workbench_msgs,"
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
