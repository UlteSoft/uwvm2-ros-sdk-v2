;; Complete Common Lisp (SBCL) robot bindings, ObservationRecord, DriverEnvelope, and RobotClient for leju.
(unless (find-package :uwrosv2-obs) (load "uwrosv2/platform/leju/observation.lisp" :verbose nil :print nil))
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
           :*kuavo-phase-passive*
           :*kuavo-phase-stand*
           :*kuavo-phase-trot-walk*
           :*kuavo-phase-arm-traj*
           :*kuavo-arm-mode-auto*
           :*kuavo-hand-side-left*
           :*kuavo-hand-side-right*
           :*kuavo-bms-normal*
           :kuavo-phase-mode-cmd :make-kuavo-phase-mode-cmd :kuavo-phase-mode-cmd-validate :kuavo-phase-mode-cmd-encode :kuavo-phase-mode-cmd-decode
           :kuavo-whole-body-joint-cmd :make-kuavo-whole-body-joint-cmd :kuavo-whole-body-joint-cmd-validate :kuavo-whole-body-joint-cmd-encode :kuavo-whole-body-joint-cmd-decode
           :kuavo-dex-hand-head-cmd :make-kuavo-dex-hand-head-cmd :kuavo-dex-hand-head-cmd-validate :kuavo-dex-hand-head-cmd-encode :kuavo-dex-hand-head-cmd-decode
           :kuavo-humanoid-telemetry :make-kuavo-humanoid-telemetry :kuavo-humanoid-telemetry-validate :kuavo-humanoid-telemetry-encode :kuavo-humanoid-telemetry-decode
           :make-kuavo-phase-lifecycle-client :kuavo-phase-lifecycle-client-change-gait-phase-and-arm-mode
           :make-kuavo-whole-body-motion-client :kuavo-whole-body-motion-client-publish-whole-body-cmd
           :make-kuavo-dex-hand-head-client :kuavo-dex-hand-head-client-control-dex-hand-and-head
           :make-kuavo-humanoid-telemetry-client :kuavo-humanoid-telemetry-client-read-battery-and-sensors
           :*mujoco-submit-bytes* :*mujoco-result-bytes* :*mujoco-status-out-of-range*
           :*mujoco-nq* :*mujoco-nv* :*mujoco-nu* :*mujoco-direct-steps*
           :has-native-method :has-native-group
           :mujoco-admit-target-mrad :mujoco-compute-pd-milli
           :mujoco-encode-driver-submit :mujoco-decode-driver-result
           ))
(in-package :uwrosv2-robot)
(defparameter *extension-module* "uwvm_ros_v2.platform_extension.leju.v1")
(defparameter *default-version* 65536)
(defparameter *default-profile-id* 1738202912)
(defparameter *has-profile* t)
(defparameter *has-rt* nil)
(defparameter *profile-count* 2)
(defparameter *wire-type-count* 1)
(defparameter *official-record-count* 17)
(defparameter *official-constant-count* 13)
(defparameter *route-count* 6)
(defparameter *route-sample-count* 6)
(defparameter *feedback-route-count* 2)
(defparameter *command-route-count* 4)
(defparameter *rt-op-count* 0)
(defparameter *native-method-count* 16)
(defparameter *operations*
  '(
    "leju.version" "leju.profile" "leju.wire.decode" "leju.wire.encode"
    "leju.feedback.submit" "leju.feedback.take" "leju.command.submit" "leju.command.result"
  ))
(defparameter *profiles*
  '(
    ("PROFILE_KUAVO_ROS2_1_0_0" . 3019308907) ("PROFILE_KUAVO_1_0_0" . 1738202912)
  ))
(defparameter *wire-types*
  '(
    ("WIRE_TYPE_KUAVO_MSGS_BATTERYINFO" . 1)
  ))
(defparameter *official-constants*
  '(
    ("CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_KEEP" . 0) ("CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_AUTO" . 1) ("CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_EXTERN" . 2) ("CONST_KUAVO_MSGS_MSG_BATTERYINFO_BATT_STATUS_DISCHARGING" . 0)
    ("CONST_KUAVO_MSGS_MSG_BATTERYINFO_BATT_STATUS_CHARGING" . 1) ("CONST_KUAVO_MSGS_MSG_ROBOTHANDPOSITION_HAND_LEFT" . 0) ("CONST_KUAVO_MSGS_MSG_ROBOTHANDPOSITION_HAND_RIGHT" . 1) ("CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_TROT" . 2)
    ("CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_STANCE" . 0) ("CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_WALK" . 1) ("CONST_KUAVO_MSGS_MSG_SENSORSDATA_KUAVO_CONTROL_HZ" . 500) ("CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_RL" . 3)
    ("CONST_KUAVO_MSGS_SRV_CHANGEARMCTRLMODE_RESULT_OK" . 0)
  ))
(defparameter *official-records*
  '(
    "kuavo_msgs/BatteryInfo" "kuavo_msgs/msg/BatteryInfo" "kuavo_msgs/msg/sensorsData" "kuavo_msgs/msg/jointCmd"
    "kuavo_msgs/msg/jointData" "kuavo_msgs/msg/imuData" "kuavo_msgs/msg/endEffectorData" "kuavo_msgs/msg/robotHandPosition"
    "kuavo_msgs/msg/robotHeadMotionData" "kuavo_msgs/msg/gaitTimeName" "kuavo_msgs/msg/footPose" "kuavo_msgs/srv/changeArmCtrlMode_Request"
    "kuavo_msgs/srv/changeArmCtrlMode_Response" "kuavo_msgs/srv/changeTorsoCtrlMode_Request" "kuavo_msgs/srv/changeTorsoCtrlMode_Response" "kuavo_msgs/srv/fkSrv_Request"
    "kuavo_msgs/srv/fkSrv_Response"
  ))
(defparameter *routes*
  '(
    "/leju/read" "/leju/read" "/leju/publish" "/leju/call"
    "/leju/call" "/leju/publish"
  ))
(defparameter *rt-operations*
  '(
  ))
(defparameter *feedback-routes* '(
    "/leju/read"
  ))
(defparameter *command-routes* '(
    "/leju/publish" "/leju/call"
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
(defparameter *sample-frame* #(0 110 190 0 0 204 247 255 255 0 0 0 0 0 0 0 0 65 0 0 0 0 0 0 0 0 253 255 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0))
(defparameter *record-fields*
  (list
   (list :voltage 1 0 1 4 nil #(110 190 0 0))
   (list :current 2 0 5 4 nil #(204 247 255 255))
   (list :percentage 5 0 17 1 nil #(65))
   (list :temperatures 8 1 26 2 nil #(253 255))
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
      (funcall (robot-client-transport client) "leju.version")
      *default-version*))

(defun robot-profile (client)
  (if (not *has-profile*) 0
      (if (robot-client-transport client)
          (funcall (robot-client-transport client) "leju.profile")
          *default-profile-id*)))

(defun robot-encode-wire (client type-id payload &optional big-endian)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "leju.wire.encode" type-id big-endian (robot-client-memory-index client) payload)
      (values 0 (copy-seq payload))))

(defun robot-decode-wire (client type-id wire &optional rmw-buffer)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "leju.wire.decode" type-id rmw-buffer (robot-client-memory-index client) wire)
      (values 0 (copy-seq wire))))

(defun robot-feedback-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "leju.feedback.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-feedback-take (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "leju.feedback.take" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 #())))

(defun robot-command-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "leju.command.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-command-result (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "leju.command.result" (robot-client-capability client) (robot-client-memory-index client) req)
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

(defparameter *domain-dof* 28)
(defparameter *domain-control-hz* 500)
(defparameter *kuavo-phase-passive* 0)
(defparameter *kuavo-phase-stand* 1)
(defparameter *kuavo-phase-trot-walk* 2)
(defparameter *kuavo-phase-arm-traj* 3)
(defparameter *kuavo-arm-mode-auto* 2)
(defparameter *kuavo-hand-side-left* 0)
(defparameter *kuavo-hand-side-right* 1)
(defparameter *kuavo-bms-normal* 1)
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
;; Record KuavoPhaseModeCmd: Kuavo gait phase switch and arm trajectory enable command
(defstruct kuavo-phase-mode-cmd (gait-phase-code 2) (arm-ctrl-mode 2) (chassis-enable-bit 1) (calib-zero-bit 0) (watchdog-ms 100))
(defun kuavo-phase-mode-cmd-validate (r)
  (and (kuavo-phase-mode-cmd-p r) (let ((v (kuavo-phase-mode-cmd-gait-phase-code r))) (and (integerp v) (<= 0 v 6))) (let ((v (kuavo-phase-mode-cmd-arm-ctrl-mode r))) (and (integerp v) (<= 0 v 3))) (let ((v (kuavo-phase-mode-cmd-chassis-enable-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (kuavo-phase-mode-cmd-calib-zero-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (kuavo-phase-mode-cmd-watchdog-ms r))) (and (integerp v) (<= 10 v 5000)))))
(defun kuavo-phase-mode-cmd-encode (r)
  (when (kuavo-phase-mode-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464996353)
      (wros-write-i32-le out 4 (kuavo-phase-mode-cmd-gait-phase-code r))
      (wros-write-i32-le out 8 (kuavo-phase-mode-cmd-arm-ctrl-mode r))
      (wros-write-i32-le out 12 (kuavo-phase-mode-cmd-chassis-enable-bit r))
      (wros-write-i32-le out 16 (kuavo-phase-mode-cmd-calib-zero-bit r))
      (wros-write-i32-le out 20 (kuavo-phase-mode-cmd-watchdog-ms r))
      out)))
(defun kuavo-phase-mode-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464996353))
    (let ((r (make-kuavo-phase-mode-cmd :gait-phase-code (wros-read-i32-le b 4) :arm-ctrl-mode (wros-read-i32-le b 8) :chassis-enable-bit (wros-read-i32-le b 12) :calib-zero-bit (wros-read-i32-le b 16) :watchdog-ms (wros-read-i32-le b 20))))
      (when (kuavo-phase-mode-cmd-validate r) r))))
;; Record KuavoWholeBodyJointCmd: 500Hz Kuavo bipedal joint and base velocity command
(defstruct kuavo-whole-body-joint-cmd (joint-slot-idx 4) (q-des-mrad 320) (dq-des-mrad-s 600) (cmd-vx-mm-s 450) (cmd-wz-mrad-s 0))
(defun kuavo-whole-body-joint-cmd-validate (r)
  (and (kuavo-whole-body-joint-cmd-p r) (let ((v (kuavo-whole-body-joint-cmd-joint-slot-idx r))) (and (integerp v) (<= 0 v 27))) (let ((v (kuavo-whole-body-joint-cmd-q-des-mrad r))) (and (integerp v) (<= -3142 v 3142))) (let ((v (kuavo-whole-body-joint-cmd-dq-des-mrad-s r))) (and (integerp v) (<= -8000 v 8000))) (let ((v (kuavo-whole-body-joint-cmd-cmd-vx-mm-s r))) (and (integerp v) (<= -1200 v 1500))) (let ((v (kuavo-whole-body-joint-cmd-cmd-wz-mrad-s r))) (and (integerp v) (<= -1200 v 1200)))))
(defun kuavo-whole-body-joint-cmd-encode (r)
  (when (kuavo-whole-body-joint-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464996354)
      (wros-write-i32-le out 4 (kuavo-whole-body-joint-cmd-joint-slot-idx r))
      (wros-write-i32-le out 8 (kuavo-whole-body-joint-cmd-q-des-mrad r))
      (wros-write-i32-le out 12 (kuavo-whole-body-joint-cmd-dq-des-mrad-s r))
      (wros-write-i32-le out 16 (kuavo-whole-body-joint-cmd-cmd-vx-mm-s r))
      (wros-write-i32-le out 20 (kuavo-whole-body-joint-cmd-cmd-wz-mrad-s r))
      out)))
(defun kuavo-whole-body-joint-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464996354))
    (let ((r (make-kuavo-whole-body-joint-cmd :joint-slot-idx (wros-read-i32-le b 4) :q-des-mrad (wros-read-i32-le b 8) :dq-des-mrad-s (wros-read-i32-le b 12) :cmd-vx-mm-s (wros-read-i32-le b 16) :cmd-wz-mrad-s (wros-read-i32-le b 20))))
      (when (kuavo-whole-body-joint-cmd-validate r) r))))
;; Record KuavoDexHandHeadCmd: Kuavo dual-hand dexterous grasp and 2-DOF head orientation
(defstruct kuavo-dex-hand-head-cmd (hand-side-code 1) (finger-mask 31) (grasp-permille 700) (head-yaw-mrad 100) (head-pitch-mrad -150))
(defun kuavo-dex-hand-head-cmd-validate (r)
  (and (kuavo-dex-hand-head-cmd-p r) (let ((v (kuavo-dex-hand-head-cmd-hand-side-code r))) (and (integerp v) (<= 0 v 1))) (let ((v (kuavo-dex-hand-head-cmd-finger-mask r))) (and (integerp v) (<= 0 v 63))) (let ((v (kuavo-dex-hand-head-cmd-grasp-permille r))) (and (integerp v) (<= 0 v 1000))) (let ((v (kuavo-dex-hand-head-cmd-head-yaw-mrad r))) (and (integerp v) (<= -1200 v 1200))) (let ((v (kuavo-dex-hand-head-cmd-head-pitch-mrad r))) (and (integerp v) (<= -600 v 600)))))
(defun kuavo-dex-hand-head-cmd-encode (r)
  (when (kuavo-dex-hand-head-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464996355)
      (wros-write-i32-le out 4 (kuavo-dex-hand-head-cmd-hand-side-code r))
      (wros-write-i32-le out 8 (kuavo-dex-hand-head-cmd-finger-mask r))
      (wros-write-i32-le out 12 (kuavo-dex-hand-head-cmd-grasp-permille r))
      (wros-write-i32-le out 16 (kuavo-dex-hand-head-cmd-head-yaw-mrad r))
      (wros-write-i32-le out 20 (kuavo-dex-hand-head-cmd-head-pitch-mrad r))
      out)))
(defun kuavo-dex-hand-head-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464996355))
    (let ((r (make-kuavo-dex-hand-head-cmd :hand-side-code (wros-read-i32-le b 4) :finger-mask (wros-read-i32-le b 8) :grasp-permille (wros-read-i32-le b 12) :head-yaw-mrad (wros-read-i32-le b 16) :head-pitch-mrad (wros-read-i32-le b 20))))
      (when (kuavo-dex-hand-head-cmd-validate r) r))))
;; Record KuavoHumanoidTelemetry: Kuavo BatteryInfo, IMU state, and whole-body joint telemetry
(defstruct kuavo-humanoid-telemetry (gait-phase-code 2) (pack-voltage-mv 51200) (batt-soc-pct 86) (joint-q-mrad 318) (temp-max-mc 38500))
(defun kuavo-humanoid-telemetry-validate (r)
  (and (kuavo-humanoid-telemetry-p r) (let ((v (kuavo-humanoid-telemetry-gait-phase-code r))) (and (integerp v) (<= 0 v 6))) (let ((v (kuavo-humanoid-telemetry-pack-voltage-mv r))) (and (integerp v) (<= 38000 v 58800))) (let ((v (kuavo-humanoid-telemetry-batt-soc-pct r))) (and (integerp v) (<= 0 v 100))) (let ((v (kuavo-humanoid-telemetry-joint-q-mrad r))) (and (integerp v) (<= -3142 v 3142))) (let ((v (kuavo-humanoid-telemetry-temp-max-mc r))) (and (integerp v) (<= -10000 v 90000)))))
(defun kuavo-humanoid-telemetry-encode (r)
  (when (kuavo-humanoid-telemetry-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464996356)
      (wros-write-i32-le out 4 (kuavo-humanoid-telemetry-gait-phase-code r))
      (wros-write-i32-le out 8 (kuavo-humanoid-telemetry-pack-voltage-mv r))
      (wros-write-i32-le out 12 (kuavo-humanoid-telemetry-batt-soc-pct r))
      (wros-write-i32-le out 16 (kuavo-humanoid-telemetry-joint-q-mrad r))
      (wros-write-i32-le out 20 (kuavo-humanoid-telemetry-temp-max-mc r))
      out)))
(defun kuavo-humanoid-telemetry-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464996356))
    (let ((r (make-kuavo-humanoid-telemetry :gait-phase-code (wros-read-i32-le b 4) :pack-voltage-mv (wros-read-i32-le b 8) :batt-soc-pct (wros-read-i32-le b 12) :joint-q-mrad (wros-read-i32-le b 16) :temp-max-mc (wros-read-i32-le b 20))))
      (when (kuavo-humanoid-telemetry-validate r) r))))
;; Subsystem KuavoPhaseLifecycleClient: kuavo_msgs::srv::changeArmCtrlMode / GaitPhaseSwitch
(defstruct kuavo-phase-lifecycle-client client (next-seq 1))
(defun kuavo-phase-lifecycle-client-change-gait-phase-and-arm-mode (s cmd)
  (let ((wire (kuavo-phase-mode-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (kuavo-phase-lifecycle-client-next-seq s))) (incf (kuavo-phase-lifecycle-client-next-seq s)) (robot-submit-command-seq (kuavo-phase-lifecycle-client-client s) seq wire)))))
;; Subsystem KuavoWholeBodyMotionClient: kuavo_msgs::msg::jointCmd / sensorsData
(defstruct kuavo-whole-body-motion-client client (next-seq 1))
(defun kuavo-whole-body-motion-client-publish-whole-body-cmd (s cmd)
  (let ((wire (kuavo-whole-body-joint-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (kuavo-whole-body-motion-client-next-seq s))) (incf (kuavo-whole-body-motion-client-next-seq s)) (robot-submit-command-seq (kuavo-whole-body-motion-client-client s) seq wire)))))
;; Subsystem KuavoDexHandHeadClient: kuavo_msgs::msg::robotHandPosition / headMotion
(defstruct kuavo-dex-hand-head-client client (next-seq 1))
(defun kuavo-dex-hand-head-client-control-dex-hand-and-head (s cmd)
  (let ((wire (kuavo-dex-hand-head-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (kuavo-dex-hand-head-client-next-seq s))) (incf (kuavo-dex-hand-head-client-next-seq s)) (robot-submit-command-seq (kuavo-dex-hand-head-client-client s) seq wire)))))
;; Subsystem KuavoHumanoidTelemetryClient: kuavo_msgs::msg::BatteryInfo / sensorsData
(defstruct kuavo-humanoid-telemetry-client client (next-seq 1))
(defun kuavo-humanoid-telemetry-client-read-battery-and-sensors (s cmd)
  (let ((wire (kuavo-humanoid-telemetry-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (kuavo-humanoid-telemetry-client-next-seq s))) (incf (kuavo-humanoid-telemetry-client-next-seq s)) (robot-submit-feedback-seq (kuavo-humanoid-telemetry-client-client s) seq wire)))))
(defparameter *mujoco-submit-bytes* 288)
(defparameter *mujoco-result-bytes* 40)
(defparameter *mujoco-status-out-of-range* 13)
(defparameter *mujoco-nq* 15)
(defparameter *mujoco-nv* 13)
(defparameter *mujoco-nu* 3)
(defparameter *mujoco-direct-steps* 128)
(defparameter *native-method-chunks*
  (list
    ",KuavoRobot::init,KuavoRobot::controlArm,KuavoRobot::controlHand,KuavoRobot::controlHead,KuavoRobot::walk,KuavoRobot::stance,KuavoRobot::trot,KuavoRobot::changeArmCtrlMode,KuavoRobot::changeTorsoCtrlMode,KuavoRobot::getRobotState,KuavoRobot::getBatteryInfo,KuavoRobot::getImuData,KuavoRobot::solveFK,KuavoRobot::solveIK,KuavoRobot::emergencyStop,KuavoRobot::resetFault,"
  ))
(defparameter *native-group-chunks*
  (list
    ",kuavo_msgs,kuavo_sdk,"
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
