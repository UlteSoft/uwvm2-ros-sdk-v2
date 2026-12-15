;; Complete Common Lisp (SBCL) robot bindings, ObservationRecord, DriverEnvelope, and RobotClient for pal.
(unless (find-package :uwrosv2-obs) (load "uwrosv2/platform/pal/observation.lisp" :verbose nil :print nil))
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
           :*pal-charge-full*
           :*pal-charge-high*
           :*pal-charge-medium*
           :*pal-charge-low*
           :*pal-motion-stopped*
           :*pal-motion-active*
           :*pal-gripper-open*
           :*pal-tts-en*
           :pal-play-motion-mode-cmd :make-pal-play-motion-mode-cmd :pal-play-motion-mode-cmd-validate :pal-play-motion-mode-cmd-encode :pal-play-motion-mode-cmd-decode
           :pal-whole-body-joint-cmd :make-pal-whole-body-joint-cmd :pal-whole-body-joint-cmd-validate :pal-whole-body-joint-cmd-encode :pal-whole-body-joint-cmd-decode
           :pal-gripper-speech-cmd :make-pal-gripper-speech-cmd :pal-gripper-speech-cmd-validate :pal-gripper-speech-cmd-encode :pal-gripper-speech-cmd-decode
           :pal-controller-telemetry :make-pal-controller-telemetry :pal-controller-telemetry-validate :pal-controller-telemetry-encode :pal-controller-telemetry-decode
           :make-pal-motion-manager-client :pal-motion-manager-client-execute-play-motion-preset
           :make-pal-whole-body-traj-client :pal-whole-body-traj-client-send-torso-and-arm-goal
           :make-pal-gripper-tts-client :pal-gripper-tts-client-command-gripper-and-tts
           :make-pal-diagnostics-client :pal-diagnostics-client-read-battery-and-diagnostics
           :*mujoco-submit-bytes* :*mujoco-result-bytes* :*mujoco-status-out-of-range*
           :*mujoco-nq* :*mujoco-nv* :*mujoco-nu* :*mujoco-direct-steps*
           :has-native-method :has-native-group
           :mujoco-admit-target-mrad :mujoco-compute-pd-milli
           :mujoco-encode-driver-submit :mujoco-decode-driver-result
           ))
(in-package :uwrosv2-robot)
(defparameter *extension-module* "uwvm_ros_v2.platform_extension.pal.v1")
(defparameter *default-version* 3840)
(defparameter *default-profile-id* 3372065317)
(defparameter *has-profile* t)
(defparameter *has-rt* nil)
(defparameter *profile-count* 2)
(defparameter *wire-type-count* 1)
(defparameter *official-record-count* 18)
(defparameter *official-constant-count* 13)
(defparameter *route-count* 6)
(defparameter *route-sample-count* 6)
(defparameter *feedback-route-count* 2)
(defparameter *command-route-count* 4)
(defparameter *rt-op-count* 0)
(defparameter *native-method-count* 16)
(defparameter *operations*
  '(
    "pal.version" "pal.profile" "pal.wire.decode" "pal.wire.encode"
    "pal.feedback.submit" "pal.feedback.take" "pal.command.submit" "pal.command.result"
  ))
(defparameter *profiles*
  '(
    ("PROFILE_PAL_MSGS_0_15_0" . 3372065317) ("PROFILE_PAL_MSGS_ROS2_2_0_0" . 3179888030)
  ))
(defparameter *wire-types*
  '(
    ("WIRE_TYPE_PAL_DEVICE_MSGS_BATTERYSTATE" . 1)
  ))
(defparameter *official-constants*
  '(
    ("CONST_PAL_DEVICE_MSGS_BATTERYSTATE_FULL" . 5) ("CONST_PAL_DEVICE_MSGS_BATTERYSTATE_HIGH" . 4) ("CONST_PAL_DEVICE_MSGS_BATTERYSTATE_MEDIUM" . 3) ("CONST_PAL_DEVICE_MSGS_BATTERYSTATE_LOW" . 2)
    ("CONST_PAL_DEVICE_MSGS_BATTERYSTATE_CRITICAL_LOW" . 1) ("CONST_PLAY_MOTION_MSGS_ACTION_PLAYMOTION_RESULT_SUCCEEDED" . 1) ("CONST_PLAY_MOTION_MSGS_ACTION_PLAYMOTION_RESULT_MOTION_NOT_FOUND" . -1) ("CONST_PAL_INTERACTION_MSGS_ACTION_TTS_GOAL_MAX_RATE" . 100)
    ("CONST_PAL_DEVICE_MSGS_BATTERYSTATE_UNKNOWN" . 0) ("CONST_PLAY_MOTION_MSGS_ACTION_PLAYMOTION_RESULT_TIMED_OUT" . -2) ("CONST_PLAY_MOTION_MSGS_ACTION_PLAYMOTION_RESULT_IN_COLLISION" . -3) ("CONST_PAL_INTERACTION_MSGS_ACTION_TTS_GOAL_MIN_RATE" . 10)
    ("CONST_PAL_CONTROL_MSGS_MSG_ACTUATORCURRENTLIMIT_TIAGO_ARM_DOF" . 7)
  ))
(defparameter *official-records*
  '(
    "pal_device_msgs/BatteryState" "pal_device_msgs/msg/BatteryState" "pal_device_msgs/msg/LedBlinkParams" "pal_device_msgs/msg/LedDataArrayParams"
    "pal_device_msgs/srv/TimedColourEffect_Request" "pal_device_msgs/srv/TimedColourEffect_Response" "play_motion_msgs/action/PlayMotion_Goal" "play_motion_msgs/action/PlayMotion_Result"
    "play_motion_msgs/action/PlayMotion_Feedback" "pal_interaction_msgs/msg/TtsMark" "pal_interaction_msgs/action/Tts_Goal" "pal_interaction_msgs/action/Tts_Result"
    "pal_control_msgs/msg/ActuatorCurrentLimit" "pal_device_msgs/msg/BumperState" "pal_device_msgs/msg/ShutdownAndWakeUpParams" "pal_control_msgs/msg/MotionCurrentLimit"
    "control_msgs/action/FollowJointTrajectory_Goal" "control_msgs/action/FollowJointTrajectory_Result"
  ))
(defparameter *routes*
  '(
    "/pal/read" "/pal/read" "/pal/call" "/pal/publish"
    "/pal/call" "/pal/publish"
  ))
(defparameter *rt-operations*
  '(
  ))
(defparameter *feedback-routes* '(
    "/pal/read"
  ))
(defparameter *command-routes* '(
    "/pal/call" "/pal/publish"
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
(defparameter *sample-frame* #(3 0 0 135 66))
(defparameter *record-fields*
  (list
   (list :charge-state 0 0 0 1 nil #(3))
   (list :battery-percentage 1 0 1 4 nil #(0 0 135 66))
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
      (funcall (robot-client-transport client) "pal.version")
      *default-version*))

(defun robot-profile (client)
  (if (not *has-profile*) 0
      (if (robot-client-transport client)
          (funcall (robot-client-transport client) "pal.profile")
          *default-profile-id*)))

(defun robot-encode-wire (client type-id payload &optional big-endian)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "pal.wire.encode" type-id big-endian (robot-client-memory-index client) payload)
      (values 0 (copy-seq payload))))

(defun robot-decode-wire (client type-id wire &optional rmw-buffer)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "pal.wire.decode" type-id rmw-buffer (robot-client-memory-index client) wire)
      (values 0 (copy-seq wire))))

(defun robot-feedback-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "pal.feedback.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-feedback-take (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "pal.feedback.take" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 #())))

(defun robot-command-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "pal.command.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-command-result (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "pal.command.result" (robot-client-capability client) (robot-client-memory-index client) req)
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

(defparameter *domain-dof* 14)
(defparameter *domain-control-hz* 200)
(defparameter *pal-charge-full* 5)
(defparameter *pal-charge-high* 4)
(defparameter *pal-charge-medium* 3)
(defparameter *pal-charge-low* 2)
(defparameter *pal-motion-stopped* 0)
(defparameter *pal-motion-active* 2)
(defparameter *pal-gripper-open* 1)
(defparameter *pal-tts-en* 1)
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
;; Record PalPlayMotionModeCmd: PAL play_motion preset activation and controller manager command
(defstruct pal-play-motion-mode-cmd (motion-preset-code 2) (skip-planning-bit 0) (controller-slot-idx 1) (activate-ctrl-bit 1) (watchdog-ms 250))
(defun pal-play-motion-mode-cmd-validate (r)
  (and (pal-play-motion-mode-cmd-p r) (let ((v (pal-play-motion-mode-cmd-motion-preset-code r))) (and (integerp v) (<= 0 v 12))) (let ((v (pal-play-motion-mode-cmd-skip-planning-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (pal-play-motion-mode-cmd-controller-slot-idx r))) (and (integerp v) (<= 0 v 7))) (let ((v (pal-play-motion-mode-cmd-activate-ctrl-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (pal-play-motion-mode-cmd-watchdog-ms r))) (and (integerp v) (<= 20 v 5000)))))
(defun pal-play-motion-mode-cmd-encode (r)
  (when (pal-play-motion-mode-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464997889)
      (wros-write-i32-le out 4 (pal-play-motion-mode-cmd-motion-preset-code r))
      (wros-write-i32-le out 8 (pal-play-motion-mode-cmd-skip-planning-bit r))
      (wros-write-i32-le out 12 (pal-play-motion-mode-cmd-controller-slot-idx r))
      (wros-write-i32-le out 16 (pal-play-motion-mode-cmd-activate-ctrl-bit r))
      (wros-write-i32-le out 20 (pal-play-motion-mode-cmd-watchdog-ms r))
      out)))
(defun pal-play-motion-mode-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464997889))
    (let ((r (make-pal-play-motion-mode-cmd :motion-preset-code (wros-read-i32-le b 4) :skip-planning-bit (wros-read-i32-le b 8) :controller-slot-idx (wros-read-i32-le b 12) :activate-ctrl-bit (wros-read-i32-le b 16) :watchdog-ms (wros-read-i32-le b 20))))
      (when (pal-play-motion-mode-cmd-validate r) r))))
;; Record PalWholeBodyJointCmd: TIAGo mobile base, torso lift, and 7-DOF arm trajectory setpoint
(defstruct pal-whole-body-joint-cmd (group-idx 1) (joint-idx 3) (torso-lift-mm 200) (arm-q-mrad 650) (base-vx-mm-s 300))
(defun pal-whole-body-joint-cmd-validate (r)
  (and (pal-whole-body-joint-cmd-p r) (let ((v (pal-whole-body-joint-cmd-group-idx r))) (and (integerp v) (<= 0 v 3))) (let ((v (pal-whole-body-joint-cmd-joint-idx r))) (and (integerp v) (<= 0 v 13))) (let ((v (pal-whole-body-joint-cmd-torso-lift-mm r))) (and (integerp v) (<= 0 v 350))) (let ((v (pal-whole-body-joint-cmd-arm-q-mrad r))) (and (integerp v) (<= -2749 v 2749))) (let ((v (pal-whole-body-joint-cmd-base-vx-mm-s r))) (and (integerp v) (<= -1000 v 1000)))))
(defun pal-whole-body-joint-cmd-encode (r)
  (when (pal-whole-body-joint-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464997890)
      (wros-write-i32-le out 4 (pal-whole-body-joint-cmd-group-idx r))
      (wros-write-i32-le out 8 (pal-whole-body-joint-cmd-joint-idx r))
      (wros-write-i32-le out 12 (pal-whole-body-joint-cmd-torso-lift-mm r))
      (wros-write-i32-le out 16 (pal-whole-body-joint-cmd-arm-q-mrad r))
      (wros-write-i32-le out 20 (pal-whole-body-joint-cmd-base-vx-mm-s r))
      out)))
(defun pal-whole-body-joint-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464997890))
    (let ((r (make-pal-whole-body-joint-cmd :group-idx (wros-read-i32-le b 4) :joint-idx (wros-read-i32-le b 8) :torso-lift-mm (wros-read-i32-le b 12) :arm-q-mrad (wros-read-i32-le b 16) :base-vx-mm-s (wros-read-i32-le b 20))))
      (when (pal-whole-body-joint-cmd-validate r) r))))
;; Record PalGripperSpeechCmd: PAL parallel gripper stroke and robot TTS utterance dispatch
(defstruct pal-gripper-speech-cmd (gripper-op-code 1) (finger-gap-um 45000) (effort-mn 18000) (tts-phrase-id 12) (head-tilt-mrad -200))
(defun pal-gripper-speech-cmd-validate (r)
  (and (pal-gripper-speech-cmd-p r) (let ((v (pal-gripper-speech-cmd-gripper-op-code r))) (and (integerp v) (<= 0 v 2))) (let ((v (pal-gripper-speech-cmd-finger-gap-um r))) (and (integerp v) (<= 0 v 90000))) (let ((v (pal-gripper-speech-cmd-effort-mn r))) (and (integerp v) (<= 500 v 45000))) (let ((v (pal-gripper-speech-cmd-tts-phrase-id r))) (and (integerp v) (<= 0 v 1024))) (let ((v (pal-gripper-speech-cmd-head-tilt-mrad r))) (and (integerp v) (<= -980 v 790)))))
(defun pal-gripper-speech-cmd-encode (r)
  (when (pal-gripper-speech-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464997891)
      (wros-write-i32-le out 4 (pal-gripper-speech-cmd-gripper-op-code r))
      (wros-write-i32-le out 8 (pal-gripper-speech-cmd-finger-gap-um r))
      (wros-write-i32-le out 12 (pal-gripper-speech-cmd-effort-mn r))
      (wros-write-i32-le out 16 (pal-gripper-speech-cmd-tts-phrase-id r))
      (wros-write-i32-le out 20 (pal-gripper-speech-cmd-head-tilt-mrad r))
      out)))
(defun pal-gripper-speech-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464997891))
    (let ((r (make-pal-gripper-speech-cmd :gripper-op-code (wros-read-i32-le b 4) :finger-gap-um (wros-read-i32-le b 8) :effort-mn (wros-read-i32-le b 12) :tts-phrase-id (wros-read-i32-le b 16) :head-tilt-mrad (wros-read-i32-le b 20))))
      (when (pal-gripper-speech-cmd-validate r) r))))
;; Record PalControllerTelemetry: PAL BatteryState charge level, torso encoder, and controller telemetry
(defstruct pal-controller-telemetry (charge-level-code 4) (batt-voltage-mv 25200) (torso-meas-mm 199) (arm-meas-mrad 648) (estop-active-bit 0))
(defun pal-controller-telemetry-validate (r)
  (and (pal-controller-telemetry-p r) (let ((v (pal-controller-telemetry-charge-level-code r))) (and (integerp v) (<= 0 v 5))) (let ((v (pal-controller-telemetry-batt-voltage-mv r))) (and (integerp v) (<= 21000 v 29400))) (let ((v (pal-controller-telemetry-torso-meas-mm r))) (and (integerp v) (<= 0 v 350))) (let ((v (pal-controller-telemetry-arm-meas-mrad r))) (and (integerp v) (<= -2749 v 2749))) (let ((v (pal-controller-telemetry-estop-active-bit r))) (and (integerp v) (<= 0 v 1)))))
(defun pal-controller-telemetry-encode (r)
  (when (pal-controller-telemetry-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464997892)
      (wros-write-i32-le out 4 (pal-controller-telemetry-charge-level-code r))
      (wros-write-i32-le out 8 (pal-controller-telemetry-batt-voltage-mv r))
      (wros-write-i32-le out 12 (pal-controller-telemetry-torso-meas-mm r))
      (wros-write-i32-le out 16 (pal-controller-telemetry-arm-meas-mrad r))
      (wros-write-i32-le out 20 (pal-controller-telemetry-estop-active-bit r))
      out)))
(defun pal-controller-telemetry-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464997892))
    (let ((r (make-pal-controller-telemetry :charge-level-code (wros-read-i32-le b 4) :batt-voltage-mv (wros-read-i32-le b 8) :torso-meas-mm (wros-read-i32-le b 12) :arm-meas-mrad (wros-read-i32-le b 16) :estop-active-bit (wros-read-i32-le b 20))))
      (when (pal-controller-telemetry-validate r) r))))
;; Subsystem PalMotionManagerClient: play_motion2_msgs::action::PlayMotion2 / ControllerManager
(defstruct pal-motion-manager-client client (next-seq 1))
(defun pal-motion-manager-client-execute-play-motion-preset (s cmd)
  (let ((wire (pal-play-motion-mode-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (pal-motion-manager-client-next-seq s))) (incf (pal-motion-manager-client-next-seq s)) (robot-submit-command-seq (pal-motion-manager-client-client s) seq wire)))))
;; Subsystem PalWholeBodyTrajClient: control_msgs::action::FollowJointTrajectory
(defstruct pal-whole-body-traj-client client (next-seq 1))
(defun pal-whole-body-traj-client-send-torso-and-arm-goal (s cmd)
  (let ((wire (pal-whole-body-joint-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (pal-whole-body-traj-client-next-seq s))) (incf (pal-whole-body-traj-client-next-seq s)) (robot-submit-command-seq (pal-whole-body-traj-client-client s) seq wire)))))
;; Subsystem PalGripperTtsClient: pal_interaction_msgs::action::Tts / GripperCommand
(defstruct pal-gripper-tts-client client (next-seq 1))
(defun pal-gripper-tts-client-command-gripper-and-tts (s cmd)
  (let ((wire (pal-gripper-speech-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (pal-gripper-tts-client-next-seq s))) (incf (pal-gripper-tts-client-next-seq s)) (robot-submit-command-seq (pal-gripper-tts-client-client s) seq wire)))))
;; Subsystem PalDiagnosticsClient: pal_device_msgs::msg::BatteryState
(defstruct pal-diagnostics-client client (next-seq 1))
(defun pal-diagnostics-client-read-battery-and-diagnostics (s cmd)
  (let ((wire (pal-controller-telemetry-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (pal-diagnostics-client-next-seq s))) (incf (pal-diagnostics-client-next-seq s)) (robot-submit-feedback-seq (pal-diagnostics-client-client s) seq wire)))))
(defparameter *mujoco-submit-bytes* 288)
(defparameter *mujoco-result-bytes* 40)
(defparameter *mujoco-status-out-of-range* 13)
(defparameter *mujoco-nq* 29)
(defparameter *mujoco-nv* 28)
(defparameter *mujoco-nu* 14)
(defparameter *mujoco-direct-steps* 128)
(defparameter *native-method-chunks*
  (list
    ",PlayMotionClient::sendGoal,PlayMotionClient::cancelMotion,PlayMotionClient::isMotionAvailable,ControllerManager::switchControllers,TorsoController::sendPositionGoal,ArmController::followJointTrajectory,GripperController::setGapWidth,HeadController::pointHeadAt,TtsActionClient::speakText,BatteryMonitor::getBatteryLevel,LedManager::setColourEffect,SafetyMonitor::getEmergencyStop,PlayMotionClient::listMotions,HeadController::getHeadPosition,GripperController::getGapWidth,BatteryMonitor::getPowerSource,"
  ))
(defparameter *native-group-chunks*
  (list
    ",pal_device_msgs,play_motion_msgs,pal_interaction_msgs,"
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
