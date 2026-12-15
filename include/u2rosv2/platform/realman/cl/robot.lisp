;; Complete Common Lisp (SBCL) robot bindings, ObservationRecord, DriverEnvelope, and RobotClient for realman.
(unless (find-package :uwrosv2-obs) (load "uwrosv2/platform/realman/observation.lisp" :verbose nil :print nil))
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
           :*realman-arm-disabled*
           :*realman-arm-enabled*
           :*realman-move-joint*
           :*realman-move-canfd*
           :*realman-gripper-release*
           :*realman-gripper-pick*
           :*realman-collision-stage-2*
           :*realman-err-none*
           :realman-arm-enable-cmd :make-realman-arm-enable-cmd :realman-arm-enable-cmd-validate :realman-arm-enable-cmd-encode :realman-arm-enable-cmd-decode
           :realman-move-j-servo-cmd :make-realman-move-j-servo-cmd :realman-move-j-servo-cmd-validate :realman-move-j-servo-cmd-encode :realman-move-j-servo-cmd-decode
           :realman-force-gripper-cmd :make-realman-force-gripper-cmd :realman-force-gripper-cmd-validate :realman-force-gripper-cmd-encode :realman-force-gripper-cmd-decode
           :realman-arm-telemetry :make-realman-arm-telemetry :realman-arm-telemetry-validate :realman-arm-telemetry-encode :realman-arm-telemetry-decode
           :make-realman-arm-state-client :realman-arm-state-client-set-arm-power-and-collision
           :make-realman-canfd-move-client :realman-canfd-move-client-send-movej-canfd
           :make-realman-force-gripper-client :realman-force-gripper-client-pick-gripper-and-zero-force
           :make-realman-realtime-telemetry-client :realman-realtime-telemetry-client-decode-joint-error-and-state
           :*mujoco-submit-bytes* :*mujoco-result-bytes* :*mujoco-status-out-of-range*
           :*mujoco-nq* :*mujoco-nv* :*mujoco-nu* :*mujoco-direct-steps*
           :has-native-method :has-native-group
           :mujoco-admit-target-mrad :mujoco-compute-pd-milli
           :mujoco-encode-driver-submit :mujoco-decode-driver-result
           ))
(in-package :uwrosv2-robot)
(defparameter *extension-module* "uwvm_ros_v2.platform_extension.realman.v1")
(defparameter *default-version* 131584)
(defparameter *default-profile-id* 1788676199)
(defparameter *has-profile* t)
(defparameter *has-rt* nil)
(defparameter *profile-count* 1)
(defparameter *wire-type-count* 1)
(defparameter *official-record-count* 18)
(defparameter *official-constant-count* 13)
(defparameter *route-count* 3)
(defparameter *route-sample-count* 3)
(defparameter *feedback-route-count* 1)
(defparameter *command-route-count* 2)
(defparameter *rt-op-count* 0)
(defparameter *native-method-count* 16)
(defparameter *operations*
  '(
    "realman.version" "realman.profile" "realman.wire.decode" "realman.wire.encode"
    "realman.feedback.submit" "realman.feedback.take" "realman.command.submit" "realman.command.result"
  ))
(defparameter *profiles*
  '(
    ("PROFILE_RM_ROS2_2_2_0" . 1788676199)
  ))
(defparameter *wire-types*
  '(
    ("WIRE_TYPE_RM_ROS_INTERFACES_JOINTERRORCODE" . 1)
  ))
(defparameter *official-constants*
  '(
    ("CONST_RM_ROS_INTERFACES_MSG_JOINTERRORCODE_DOF_RM65" . 6) ("CONST_RM_ROS_INTERFACES_MSG_JOINTERRORCODE_DOF_RM75" . 7) ("CONST_RM_ROS_INTERFACES_MSG_MOVEJ_MAX_SPEED_PCT" . 100) ("CONST_RM_ROS_INTERFACES_MSG_GRIPPERPICK_GRIPPER_PICK_FORCE" . 350)
    ("CONST_RM_ROS_INTERFACES_MSG_HANDPOSTURE_POSTURE_OPEN" . 1) ("CONST_RM_ROS_INTERFACES_MSG_HANDPOSTURE_POSTURE_GRASP" . 2) ("CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_2" . 2) ("CONST_RM_ROS_INTERFACES_MSG_STOP_EMERGENCY_HALT" . 1)
    ("CONST_RM_ROS_INTERFACES_MSG_MOVEJ_DEFAULT_SPEED_PCT" . 20) ("CONST_RM_ROS_INTERFACES_MSG_GRIPPERPICK_GRIPPER_DEFAULT_SPEED" . 500) ("CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_5" . 5) ("CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_10" . 10)
    ("CONST_RM_ROS_INTERFACES_MSG_STOP_SOFT_STOP" . 0)
  ))
(defparameter *official-records*
  '(
    "rm_ros_interfaces/Jointerrorcode" "rm_ros_interfaces/msg/Jointerrorcode" "rm_ros_interfaces/msg/Movej" "rm_ros_interfaces/msg/Movel"
    "rm_ros_interfaces/msg/Movec" "rm_ros_interfaces/msg/Jointpos" "rm_ros_interfaces/msg/Gripperpick" "rm_ros_interfaces/msg/Gripperset"
    "rm_ros_interfaces/msg/Handposture" "rm_ros_interfaces/msg/Sixforce" "rm_ros_interfaces/msg/Armcurrentstate" "rm_ros_interfaces/msg/Setrealtimepush"
    "rm_ros_interfaces/msg/Stop" "rm_ros_interfaces/msg/Jointspeed" "rm_ros_interfaces/msg/Cartepos" "rm_ros_interfaces/msg/Liftstate"
    "rm_ros_interfaces/srv/Getarmstate_Request" "rm_ros_interfaces/srv/Getarmstate_Response"
  ))
(defparameter *routes*
  '(
    "/realman/read" "/realman/call" "/realman/publish"
  ))
(defparameter *rt-operations*
  '(
  ))
(defparameter *feedback-routes* '(
    "/realman/read"
  ))
(defparameter *command-routes* '(
    "/realman/call" "/realman/publish"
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
(defparameter *sample-frame* #(0 1 0 0 2 0 0 0 0 0 2 1 2))
(defparameter *record-fields*
  (list
   (list :joint-error 0 1 10 2 nil #(2 1))
   (list :dof 1 0 12 1 nil #(2))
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
      (funcall (robot-client-transport client) "realman.version")
      *default-version*))

(defun robot-profile (client)
  (if (not *has-profile*) 0
      (if (robot-client-transport client)
          (funcall (robot-client-transport client) "realman.profile")
          *default-profile-id*)))

(defun robot-encode-wire (client type-id payload &optional big-endian)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "realman.wire.encode" type-id big-endian (robot-client-memory-index client) payload)
      (values 0 (copy-seq payload))))

(defun robot-decode-wire (client type-id wire &optional rmw-buffer)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "realman.wire.decode" type-id rmw-buffer (robot-client-memory-index client) wire)
      (values 0 (copy-seq wire))))

(defun robot-feedback-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "realman.feedback.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-feedback-take (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "realman.feedback.take" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 #())))

(defun robot-command-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "realman.command.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-command-result (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "realman.command.result" (robot-client-capability client) (robot-client-memory-index client) req)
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
(defparameter *domain-control-hz* 500)
(defparameter *realman-arm-disabled* 0)
(defparameter *realman-arm-enabled* 1)
(defparameter *realman-move-joint* 1)
(defparameter *realman-move-canfd* 2)
(defparameter *realman-gripper-release* 0)
(defparameter *realman-gripper-pick* 1)
(defparameter *realman-collision-stage-2* 2)
(defparameter *realman-err-none* 0)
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
;; Record RealmanArmEnableCmd: RealMan arm power enable, error reset, and collision level
(defstruct realman-arm-enable-cmd (arm-enable-bit 1) (clear-err-bit 1) (collision-stage 3) (work-frame-idx 0) (tool-frame-idx 1))
(defun realman-arm-enable-cmd-validate (r)
  (and (realman-arm-enable-cmd-p r) (let ((v (realman-arm-enable-cmd-arm-enable-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (realman-arm-enable-cmd-clear-err-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (realman-arm-enable-cmd-collision-stage r))) (and (integerp v) (<= 0 v 8))) (let ((v (realman-arm-enable-cmd-work-frame-idx r))) (and (integerp v) (<= 0 v 10))) (let ((v (realman-arm-enable-cmd-tool-frame-idx r))) (and (integerp v) (<= 0 v 10)))))
(defun realman-arm-enable-cmd-encode (r)
  (when (realman-arm-enable-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464998145)
      (wros-write-i32-le out 4 (realman-arm-enable-cmd-arm-enable-bit r))
      (wros-write-i32-le out 8 (realman-arm-enable-cmd-clear-err-bit r))
      (wros-write-i32-le out 12 (realman-arm-enable-cmd-collision-stage r))
      (wros-write-i32-le out 16 (realman-arm-enable-cmd-work-frame-idx r))
      (wros-write-i32-le out 20 (realman-arm-enable-cmd-tool-frame-idx r))
      out)))
(defun realman-arm-enable-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464998145))
    (let ((r (make-realman-arm-enable-cmd :arm-enable-bit (wros-read-i32-le b 4) :clear-err-bit (wros-read-i32-le b 8) :collision-stage (wros-read-i32-le b 12) :work-frame-idx (wros-read-i32-le b 16) :tool-frame-idx (wros-read-i32-le b 20))))
      (when (realman-arm-enable-cmd-validate r) r))))
;; Record RealmanMoveJServoCmd: RealMan MoveJ / MovejCANFD 500Hz joint servo target
(defstruct realman-move-j-servo-cmd (cmd-kind-code 2) (joint-idx 2) (angle-mdeg 45000) (speed-pct 40) (follow-flag-bit 1))
(defun realman-move-j-servo-cmd-validate (r)
  (and (realman-move-j-servo-cmd-p r) (let ((v (realman-move-j-servo-cmd-cmd-kind-code r))) (and (integerp v) (<= 1 v 3))) (let ((v (realman-move-j-servo-cmd-joint-idx r))) (and (integerp v) (<= 0 v 6))) (let ((v (realman-move-j-servo-cmd-angle-mdeg r))) (and (integerp v) (<= -360000 v 360000))) (let ((v (realman-move-j-servo-cmd-speed-pct r))) (and (integerp v) (<= 1 v 100))) (let ((v (realman-move-j-servo-cmd-follow-flag-bit r))) (and (integerp v) (<= 0 v 1)))))
(defun realman-move-j-servo-cmd-encode (r)
  (when (realman-move-j-servo-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464998146)
      (wros-write-i32-le out 4 (realman-move-j-servo-cmd-cmd-kind-code r))
      (wros-write-i32-le out 8 (realman-move-j-servo-cmd-joint-idx r))
      (wros-write-i32-le out 12 (realman-move-j-servo-cmd-angle-mdeg r))
      (wros-write-i32-le out 16 (realman-move-j-servo-cmd-speed-pct r))
      (wros-write-i32-le out 20 (realman-move-j-servo-cmd-follow-flag-bit r))
      out)))
(defun realman-move-j-servo-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464998146))
    (let ((r (make-realman-move-j-servo-cmd :cmd-kind-code (wros-read-i32-le b 4) :joint-idx (wros-read-i32-le b 8) :angle-mdeg (wros-read-i32-le b 12) :speed-pct (wros-read-i32-le b 16) :follow-flag-bit (wros-read-i32-le b 20))))
      (when (realman-move-j-servo-cmd-validate r) r))))
;; Record RealmanForceGripperCmd: RealMan 6-axis force sensor zeroing, gripper pick, and dexterous hand
(defstruct realman-force-gripper-cmd (effector-op-code 1) (gripper-speed-u16 500) (gripper-force-u16 350) (force-zero-bit 1) (hand-posture-idx 2))
(defun realman-force-gripper-cmd-validate (r)
  (and (realman-force-gripper-cmd-p r) (let ((v (realman-force-gripper-cmd-effector-op-code r))) (and (integerp v) (<= 0 v 3))) (let ((v (realman-force-gripper-cmd-gripper-speed-u16 r))) (and (integerp v) (<= 1 v 1000))) (let ((v (realman-force-gripper-cmd-gripper-force-u16 r))) (and (integerp v) (<= 50 v 1000))) (let ((v (realman-force-gripper-cmd-force-zero-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (realman-force-gripper-cmd-hand-posture-idx r))) (and (integerp v) (<= 0 v 40)))))
(defun realman-force-gripper-cmd-encode (r)
  (when (realman-force-gripper-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464998147)
      (wros-write-i32-le out 4 (realman-force-gripper-cmd-effector-op-code r))
      (wros-write-i32-le out 8 (realman-force-gripper-cmd-gripper-speed-u16 r))
      (wros-write-i32-le out 12 (realman-force-gripper-cmd-gripper-force-u16 r))
      (wros-write-i32-le out 16 (realman-force-gripper-cmd-force-zero-bit r))
      (wros-write-i32-le out 20 (realman-force-gripper-cmd-hand-posture-idx r))
      out)))
(defun realman-force-gripper-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464998147))
    (let ((r (make-realman-force-gripper-cmd :effector-op-code (wros-read-i32-le b 4) :gripper-speed-u16 (wros-read-i32-le b 8) :gripper-force-u16 (wros-read-i32-le b 12) :force-zero-bit (wros-read-i32-le b 16) :hand-posture-idx (wros-read-i32-le b 20))))
      (when (realman-force-gripper-cmd-validate r) r))))
;; Record RealmanArmTelemetry: RealMan Jointerrorcode, joint state, and 6-axis force telemetry
(defstruct realman-arm-telemetry (arm-err-code 0) (joint-err-mask 0) (meas-angle-mdeg 44990) (joint-current-ma 1600) (force-fz-mn 2400))
(defun realman-arm-telemetry-validate (r)
  (and (realman-arm-telemetry-p r) (let ((v (realman-arm-telemetry-arm-err-code r))) (and (integerp v) (<= 0 v 65535))) (let ((v (realman-arm-telemetry-joint-err-mask r))) (and (integerp v) (<= 0 v 255))) (let ((v (realman-arm-telemetry-meas-angle-mdeg r))) (and (integerp v) (<= -360000 v 360000))) (let ((v (realman-arm-telemetry-joint-current-ma r))) (and (integerp v) (<= -20000 v 20000))) (let ((v (realman-arm-telemetry-force-fz-mn r))) (and (integerp v) (<= -200000 v 200000)))))
(defun realman-arm-telemetry-encode (r)
  (when (realman-arm-telemetry-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464998148)
      (wros-write-i32-le out 4 (realman-arm-telemetry-arm-err-code r))
      (wros-write-i32-le out 8 (realman-arm-telemetry-joint-err-mask r))
      (wros-write-i32-le out 12 (realman-arm-telemetry-meas-angle-mdeg r))
      (wros-write-i32-le out 16 (realman-arm-telemetry-joint-current-ma r))
      (wros-write-i32-le out 20 (realman-arm-telemetry-force-fz-mn r))
      out)))
(defun realman-arm-telemetry-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464998148))
    (let ((r (make-realman-arm-telemetry :arm-err-code (wros-read-i32-le b 4) :joint-err-mask (wros-read-i32-le b 8) :meas-angle-mdeg (wros-read-i32-le b 12) :joint-current-ma (wros-read-i32-le b 16) :force-fz-mn (wros-read-i32-le b 20))))
      (when (realman-arm-telemetry-validate r) r))))
;; Subsystem RealmanArmStateClient: rm_ros_interfaces::msg::Setrealtimepush / ClearErr
(defstruct realman-arm-state-client client (next-seq 1))
(defun realman-arm-state-client-set-arm-power-and-collision (s cmd)
  (let ((wire (realman-arm-enable-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (realman-arm-state-client-next-seq s))) (incf (realman-arm-state-client-next-seq s)) (robot-submit-command-seq (realman-arm-state-client-client s) seq wire)))))
;; Subsystem RealmanCanfdMoveClient: rm_ros_interfaces::msg::Movej / Jointpos
(defstruct realman-canfd-move-client client (next-seq 1))
(defun realman-canfd-move-client-send-movej-canfd (s cmd)
  (let ((wire (realman-move-j-servo-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (realman-canfd-move-client-next-seq s))) (incf (realman-canfd-move-client-next-seq s)) (robot-submit-command-seq (realman-canfd-move-client-client s) seq wire)))))
;; Subsystem RealmanForceGripperClient: rm_ros_interfaces::msg::Gripperpick / Handposture
(defstruct realman-force-gripper-client client (next-seq 1))
(defun realman-force-gripper-client-pick-gripper-and-zero-force (s cmd)
  (let ((wire (realman-force-gripper-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (realman-force-gripper-client-next-seq s))) (incf (realman-force-gripper-client-next-seq s)) (robot-submit-command-seq (realman-force-gripper-client-client s) seq wire)))))
;; Subsystem RealmanRealtimeTelemetryClient: rm_ros_interfaces::msg::Jointerrorcode / Armstate
(defstruct realman-realtime-telemetry-client client (next-seq 1))
(defun realman-realtime-telemetry-client-decode-joint-error-and-state (s cmd)
  (let ((wire (realman-arm-telemetry-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (realman-realtime-telemetry-client-next-seq s))) (incf (realman-realtime-telemetry-client-next-seq s)) (robot-submit-feedback-seq (realman-realtime-telemetry-client-client s) seq wire)))))
(defparameter *mujoco-submit-bytes* 288)
(defparameter *mujoco-result-bytes* 40)
(defparameter *mujoco-status-out-of-range* 13)
(defparameter *mujoco-nq* 6)
(defparameter *mujoco-nv* 6)
(defparameter *mujoco-nu* 0)
(defparameter *mujoco-direct-steps* 128)
(defparameter *native-method-chunks*
  (list
    ",RM_Arm::rm_create_robot_arm,RM_Arm::rm_get_arm_software_info,RM_Arm::rm_movej,RM_Arm::rm_movel,RM_Arm::rm_movec,RM_Arm::rm_movej_canfd,RM_Arm::rm_movep_canfd,RM_Arm::rm_set_arm_stop,RM_Arm::rm_clear_system_err,RM_Arm::rm_set_gripper_pick,RM_Arm::rm_set_gripper_position,RM_Arm::rm_set_hand_posture,RM_Arm::rm_get_joint_err_flag,RM_Arm::rm_get_force_data,RM_Arm::rm_zero_force_data,RM_Arm::rm_set_collision_stage,"
  ))
(defparameter *native-group-chunks*
  (list
    ",rm_ros_interfaces,rm_driver,rm_control,"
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
