;; Complete Common Lisp (SBCL) robot bindings, ObservationRecord, DriverEnvelope, and RobotClient for ubtech.
(unless (find-package :uwrosv2-obs) (load "uwrosv2/platform/ubtech/observation.lisp" :verbose nil :print nil))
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
           :*walker-gait-stand*
           :*walker-gait-walk*
           :*walker-gait-crouch*
           :*walker-limb-upper*
           :*walker-limb-lower*
           :*walker-hand-left*
           :*walker-hand-right*
           :*walker-servo-enabled*
           :walker-gait-mode-cmd :make-walker-gait-mode-cmd :walker-gait-mode-cmd-validate :walker-gait-mode-cmd-encode :walker-gait-mode-cmd-decode
           :walker-limb-joint-cmd :make-walker-limb-joint-cmd :walker-limb-joint-cmd-validate :walker-limb-joint-cmd-encode :walker-limb-joint-cmd-decode
           :walker-hand-grasp-cmd :make-walker-hand-grasp-cmd :walker-hand-grasp-cmd-validate :walker-hand-grasp-cmd-encode :walker-hand-grasp-cmd-decode
           :walker-humanoid-telemetry :make-walker-humanoid-telemetry :walker-humanoid-telemetry-validate :walker-humanoid-telemetry-encode :walker-humanoid-telemetry-decode
           :make-walker-gait-lifecycle-client :walker-gait-lifecycle-client-switch-walker-gait-mode
           :make-walker-limb-motion-client :walker-limb-motion-client-publish-limb-joint-target
           :make-walker-hand-grasp-client :walker-hand-grasp-client-execute-grasp-candidate
           :make-walker-humanoid-telemetry-client :walker-humanoid-telemetry-client-decode-walker-telemetry
           :*mujoco-submit-bytes* :*mujoco-result-bytes* :*mujoco-status-out-of-range*
           :*mujoco-nq* :*mujoco-nv* :*mujoco-nu* :*mujoco-direct-steps*
           :has-native-method :has-native-group
           :mujoco-admit-target-mrad :mujoco-compute-pd-milli
           :mujoco-encode-driver-submit :mujoco-decode-driver-result
           ))
(in-package :uwrosv2-robot)
(defparameter *extension-module* "uwvm_ros_v2.platform_extension.ubtech.v1")
(defparameter *default-version* 65536)
(defparameter *default-profile-id* 4288009472)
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
    "ubtech.version" "ubtech.profile" "ubtech.wire.decode" "ubtech.wire.encode"
    "ubtech.feedback.submit" "ubtech.feedback.take" "ubtech.command.submit" "ubtech.command.result"
  ))
(defparameter *profiles*
  '(
    ("PROFILE_TK_SDK_1_0_0" . 4288009472)
  ))
(defparameter *wire-types*
  '(
    ("WIRE_TYPE_GRAB_DEMO_MSGS_GRASPCANDIDATE" . 1)
  ))
(defparameter *official-constants*
  '(
    ("CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_STAND" . 0) ("CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_WALK" . 1) ("CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_CROUCH" . 2) ("CONST_GRAB_DEMO_MSGS_MSG_GRASPCANDIDATE_HAND_LEFT" . 0)
    ("CONST_GRAB_DEMO_MSGS_MSG_GRASPCANDIDATE_HAND_RIGHT" . 1) ("CONST_WALKER_MSGS_MSG_JOINTCOMMAND_MODE_POSITION" . 1) ("CONST_WALKER_MSGS_MSG_POWERSTATE_SERVO_POWER_ON" . 1) ("CONST_WALKER_MSGS_MSG_HANDSTATUS_GRASP_CONFIRMED" . 1)
    ("CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_STOP" . 3) ("CONST_WALKER_MSGS_MSG_JOINTCOMMAND_MODE_VELOCITY" . 2) ("CONST_WALKER_MSGS_MSG_JOINTCOMMAND_MODE_TORQUE" . 3) ("CONST_WALKER_MSGS_MSG_POWERSTATE_SERVO_POWER_OFF" . 0)
    ("CONST_WALKER_MSGS_MSG_HANDSTATUS_GRASP_IDLE" . 0)
  ))
(defparameter *official-records*
  '(
    "grab_demo_msgs/GraspCandidate" "grab_demo_msgs/msg/GraspCandidate" "walker_msgs/msg/JointState" "walker_msgs/msg/JointCommand"
    "walker_msgs/msg/WalkCommand" "walker_msgs/msg/HandStatus" "walker_msgs/msg/PowerState" "walker_msgs/srv/TaskCall_Request"
    "walker_msgs/srv/TaskCall_Response" "walker_msgs/srv/GetGaitState_Request" "walker_msgs/srv/GetGaitState_Response" "walker_msgs/msg/BimanualPose"
    "walker_msgs/msg/ImuFeedback" "walker_msgs/srv/SetControlMode_Request" "walker_msgs/srv/SetControlMode_Response" "walker_msgs/msg/WalkStatus"
    "walker_msgs/msg/DualArmTrajectory" "walker_msgs/msg/GripperStatus"
  ))
(defparameter *routes*
  '(
    "/ubtech/read" "/ubtech/call" "/ubtech/publish"
  ))
(defparameter *rt-operations*
  '(
  ))
(defparameter *feedback-routes* '(
    "/ubtech/read"
  ))
(defparameter *command-routes* '(
    "/ubtech/call" "/ubtech/publish"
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
(defparameter *sample-frame* #(0 1 0 0 0 0 0 0 0 0 0 0 6 0 0 0 102 114 97 109 101 0 0 0 0 0 0 0 0 0 0 0 6 0 0 0 102 114 97 109 101 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 192 63 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 6 0 0 0 102 114 97 109 101 0 0 0 0 0 64 63 6 0 0 0 102 114 97 109 101 0))
(defparameter *record-fields*
  (list
   (list :confidence 14 0 112 4 nil #(0 0 64 63))
   (list :pose-pose-position-z 8 0 60 8 nil #(0 0 0 0 0 0 192 63))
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
      (funcall (robot-client-transport client) "ubtech.version")
      *default-version*))

(defun robot-profile (client)
  (if (not *has-profile*) 0
      (if (robot-client-transport client)
          (funcall (robot-client-transport client) "ubtech.profile")
          *default-profile-id*)))

(defun robot-encode-wire (client type-id payload &optional big-endian)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "ubtech.wire.encode" type-id big-endian (robot-client-memory-index client) payload)
      (values 0 (copy-seq payload))))

(defun robot-decode-wire (client type-id wire &optional rmw-buffer)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "ubtech.wire.decode" type-id rmw-buffer (robot-client-memory-index client) wire)
      (values 0 (copy-seq wire))))

(defun robot-feedback-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "ubtech.feedback.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-feedback-take (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "ubtech.feedback.take" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 #())))

(defun robot-command-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "ubtech.command.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-command-result (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "ubtech.command.result" (robot-client-capability client) (robot-client-memory-index client) req)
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
(defparameter *walker-gait-stand* 0)
(defparameter *walker-gait-walk* 1)
(defparameter *walker-gait-crouch* 2)
(defparameter *walker-limb-upper* 1)
(defparameter *walker-limb-lower* 2)
(defparameter *walker-hand-left* 0)
(defparameter *walker-hand-right* 1)
(defparameter *walker-servo-enabled* 1)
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
;; Record WalkerGaitModeCmd: Walker bipedal gait mode and servo enable transition command
(defstruct walker-gait-mode-cmd (gait-mode-code 1) (servo-power-bit 1) (walk-step-hz-x10 15) (step-length-mm 220) (watchdog-ms 100))
(defun walker-gait-mode-cmd-validate (r)
  (and (walker-gait-mode-cmd-p r) (let ((v (walker-gait-mode-cmd-gait-mode-code r))) (and (integerp v) (<= 0 v 5))) (let ((v (walker-gait-mode-cmd-servo-power-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (walker-gait-mode-cmd-walk-step-hz-x10 r))) (and (integerp v) (<= 5 v 30))) (let ((v (walker-gait-mode-cmd-step-length-mm r))) (and (integerp v) (<= 0 v 450))) (let ((v (walker-gait-mode-cmd-watchdog-ms r))) (and (integerp v) (<= 10 v 5000)))))
(defun walker-gait-mode-cmd-encode (r)
  (when (walker-gait-mode-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464999681)
      (wros-write-i32-le out 4 (walker-gait-mode-cmd-gait-mode-code r))
      (wros-write-i32-le out 8 (walker-gait-mode-cmd-servo-power-bit r))
      (wros-write-i32-le out 12 (walker-gait-mode-cmd-walk-step-hz-x10 r))
      (wros-write-i32-le out 16 (walker-gait-mode-cmd-step-length-mm r))
      (wros-write-i32-le out 20 (walker-gait-mode-cmd-watchdog-ms r))
      out)))
(defun walker-gait-mode-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464999681))
    (let ((r (make-walker-gait-mode-cmd :gait-mode-code (wros-read-i32-le b 4) :servo-power-bit (wros-read-i32-le b 8) :walk-step-hz-x10 (wros-read-i32-le b 12) :step-length-mm (wros-read-i32-le b 16) :watchdog-ms (wros-read-i32-le b 20))))
      (when (walker-gait-mode-cmd-validate r) r))))
;; Record WalkerLimbJointCmd: 500Hz Walker upper/lower limb joint trajectory command
(defstruct walker-limb-joint-cmd (limb-group-code 1) (joint-index 6) (pos-q-mrad 480) (vel-dq-mrad-s 950) (stiffness-permille 750))
(defun walker-limb-joint-cmd-validate (r)
  (and (walker-limb-joint-cmd-p r) (let ((v (walker-limb-joint-cmd-limb-group-code r))) (and (integerp v) (<= 1 v 2))) (let ((v (walker-limb-joint-cmd-joint-index r))) (and (integerp v) (<= 0 v 31))) (let ((v (walker-limb-joint-cmd-pos-q-mrad r))) (and (integerp v) (<= -3142 v 3142))) (let ((v (walker-limb-joint-cmd-vel-dq-mrad-s r))) (and (integerp v) (<= -6000 v 6000))) (let ((v (walker-limb-joint-cmd-stiffness-permille r))) (and (integerp v) (<= 0 v 1000)))))
(defun walker-limb-joint-cmd-encode (r)
  (when (walker-limb-joint-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464999682)
      (wros-write-i32-le out 4 (walker-limb-joint-cmd-limb-group-code r))
      (wros-write-i32-le out 8 (walker-limb-joint-cmd-joint-index r))
      (wros-write-i32-le out 12 (walker-limb-joint-cmd-pos-q-mrad r))
      (wros-write-i32-le out 16 (walker-limb-joint-cmd-vel-dq-mrad-s r))
      (wros-write-i32-le out 20 (walker-limb-joint-cmd-stiffness-permille r))
      out)))
(defun walker-limb-joint-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464999682))
    (let ((r (make-walker-limb-joint-cmd :limb-group-code (wros-read-i32-le b 4) :joint-index (wros-read-i32-le b 8) :pos-q-mrad (wros-read-i32-le b 12) :vel-dq-mrad-s (wros-read-i32-le b 16) :stiffness-permille (wros-read-i32-le b 20))))
      (when (walker-limb-joint-cmd-validate r) r))))
;; Record WalkerHandGraspCmd: UBTECH Walker GraspCandidate pose score and finger grasp
(defstruct walker-hand-grasp-cmd (hand-side-code 1) (candidate-score-permille 880) (grasp-width-um 48000) (grasp-force-mn 12000) (object-class-id 12))
(defun walker-hand-grasp-cmd-validate (r)
  (and (walker-hand-grasp-cmd-p r) (let ((v (walker-hand-grasp-cmd-hand-side-code r))) (and (integerp v) (<= 0 v 1))) (let ((v (walker-hand-grasp-cmd-candidate-score-permille r))) (and (integerp v) (<= 0 v 1000))) (let ((v (walker-hand-grasp-cmd-grasp-width-um r))) (and (integerp v) (<= 0 v 95000))) (let ((v (walker-hand-grasp-cmd-grasp-force-mn r))) (and (integerp v) (<= 500 v 30000))) (let ((v (walker-hand-grasp-cmd-object-class-id r))) (and (integerp v) (<= 0 v 10000)))))
(defun walker-hand-grasp-cmd-encode (r)
  (when (walker-hand-grasp-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464999683)
      (wros-write-i32-le out 4 (walker-hand-grasp-cmd-hand-side-code r))
      (wros-write-i32-le out 8 (walker-hand-grasp-cmd-candidate-score-permille r))
      (wros-write-i32-le out 12 (walker-hand-grasp-cmd-grasp-width-um r))
      (wros-write-i32-le out 16 (walker-hand-grasp-cmd-grasp-force-mn r))
      (wros-write-i32-le out 20 (walker-hand-grasp-cmd-object-class-id r))
      out)))
(defun walker-hand-grasp-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464999683))
    (let ((r (make-walker-hand-grasp-cmd :hand-side-code (wros-read-i32-le b 4) :candidate-score-permille (wros-read-i32-le b 8) :grasp-width-um (wros-read-i32-le b 12) :grasp-force-mn (wros-read-i32-le b 16) :object-class-id (wros-read-i32-le b 20))))
      (when (walker-hand-grasp-cmd-validate r) r))))
;; Record WalkerHumanoidTelemetry: Walker servo temperature, gait phase, and grasp telemetry
(defstruct walker-humanoid-telemetry (gait-mode-code 1) (batt-soc-pct 84) (joint-q-mrad 479) (servo-temp-mc 39500) (grasp-contact-bit 1))
(defun walker-humanoid-telemetry-validate (r)
  (and (walker-humanoid-telemetry-p r) (let ((v (walker-humanoid-telemetry-gait-mode-code r))) (and (integerp v) (<= 0 v 5))) (let ((v (walker-humanoid-telemetry-batt-soc-pct r))) (and (integerp v) (<= 0 v 100))) (let ((v (walker-humanoid-telemetry-joint-q-mrad r))) (and (integerp v) (<= -3142 v 3142))) (let ((v (walker-humanoid-telemetry-servo-temp-mc r))) (and (integerp v) (<= 0 v 90000))) (let ((v (walker-humanoid-telemetry-grasp-contact-bit r))) (and (integerp v) (<= 0 v 1)))))
(defun walker-humanoid-telemetry-encode (r)
  (when (walker-humanoid-telemetry-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464999684)
      (wros-write-i32-le out 4 (walker-humanoid-telemetry-gait-mode-code r))
      (wros-write-i32-le out 8 (walker-humanoid-telemetry-batt-soc-pct r))
      (wros-write-i32-le out 12 (walker-humanoid-telemetry-joint-q-mrad r))
      (wros-write-i32-le out 16 (walker-humanoid-telemetry-servo-temp-mc r))
      (wros-write-i32-le out 20 (walker-humanoid-telemetry-grasp-contact-bit r))
      out)))
(defun walker-humanoid-telemetry-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464999684))
    (let ((r (make-walker-humanoid-telemetry :gait-mode-code (wros-read-i32-le b 4) :batt-soc-pct (wros-read-i32-le b 8) :joint-q-mrad (wros-read-i32-le b 12) :servo-temp-mc (wros-read-i32-le b 16) :grasp-contact-bit (wros-read-i32-le b 20))))
      (when (walker-humanoid-telemetry-validate r) r))))
;; Subsystem WalkerGaitLifecycleClient: walker_msgs::srv::TaskCall / GaitMode
(defstruct walker-gait-lifecycle-client client (next-seq 1))
(defun walker-gait-lifecycle-client-switch-walker-gait-mode (s cmd)
  (let ((wire (walker-gait-mode-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (walker-gait-lifecycle-client-next-seq s))) (incf (walker-gait-lifecycle-client-next-seq s)) (robot-submit-command-seq (walker-gait-lifecycle-client-client s) seq wire)))))
;; Subsystem WalkerLimbMotionClient: walker_msgs::msg::JointCommand / MoveL
(defstruct walker-limb-motion-client client (next-seq 1))
(defun walker-limb-motion-client-publish-limb-joint-target (s cmd)
  (let ((wire (walker-limb-joint-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (walker-limb-motion-client-next-seq s))) (incf (walker-limb-motion-client-next-seq s)) (robot-submit-command-seq (walker-limb-motion-client-client s) seq wire)))))
;; Subsystem WalkerHandGraspClient: grab_demo_msgs::msg::GraspCandidate
(defstruct walker-hand-grasp-client client (next-seq 1))
(defun walker-hand-grasp-client-execute-grasp-candidate (s cmd)
  (let ((wire (walker-hand-grasp-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (walker-hand-grasp-client-next-seq s))) (incf (walker-hand-grasp-client-next-seq s)) (robot-submit-command-seq (walker-hand-grasp-client-client s) seq wire)))))
;; Subsystem WalkerHumanoidTelemetryClient: grab_demo_msgs::msg::GraspCandidate / JointState
(defstruct walker-humanoid-telemetry-client client (next-seq 1))
(defun walker-humanoid-telemetry-client-decode-walker-telemetry (s cmd)
  (let ((wire (walker-humanoid-telemetry-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (walker-humanoid-telemetry-client-next-seq s))) (incf (walker-humanoid-telemetry-client-next-seq s)) (robot-submit-feedback-seq (walker-humanoid-telemetry-client-client s) seq wire)))))
(defparameter *mujoco-submit-bytes* 288)
(defparameter *mujoco-result-bytes* 40)
(defparameter *mujoco-status-out-of-range* 13)
(defparameter *mujoco-nq* 27)
(defparameter *mujoco-nv* 26)
(defparameter *mujoco-nu* 20)
(defparameter *mujoco-direct-steps* 128)
(defparameter *native-method-chunks*
  (list
    ",WalkerSdk::Connect,WalkerSdk::EnableServos,WalkerSdk::SwitchGaitMode,WalkerSdk::SendWalkVelocity,WalkerSdk::SendUpperLimbCmd,WalkerSdk::SendLowerLimbCmd,WalkerSdk::ExecuteGraspCandidate,WalkerSdk::OpenHand,WalkerSdk::CloseHand,WalkerSdk::GetJointState,WalkerSdk::GetImuFeedback,WalkerSdk::GetPowerState,WalkerSdk::Disconnect,WalkerSdk::GetGaitState,WalkerSdk::StopWalk,WalkerSdk::ResetEmergency,"
  ))
(defparameter *native-group-chunks*
  (list
    ",grab_demo_msgs,walker_msgs,tk_sdk,"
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
