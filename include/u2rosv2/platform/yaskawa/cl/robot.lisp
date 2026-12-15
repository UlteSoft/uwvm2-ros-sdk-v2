;; Complete Common Lisp (SBCL) robot bindings, ObservationRecord, DriverEnvelope, and RobotClient for yaskawa.
(unless (find-package :uwrosv2-obs) (load "uwrosv2/platform/yaskawa/observation.lisp" :verbose nil :print nil))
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
           :*motoros2-ready-code*
           :*motoros2-servos-on*
           :*motoros2-traj-active*
           :*motoros2-traj-abort*
           :*motoros2-err-not-ready*
           :*motoros2-io-input*
           :*motoros2-io-output*
           :*motoros2-group-r1*
           :moto-ros2-traj-mode-cmd :make-moto-ros2-traj-mode-cmd :moto-ros2-traj-mode-cmd-validate :moto-ros2-traj-mode-cmd-encode :moto-ros2-traj-mode-cmd-decode
           :moto-ros2-joint-traj-pt-cmd :make-moto-ros2-joint-traj-pt-cmd :moto-ros2-joint-traj-pt-cmd-validate :moto-ros2-joint-traj-pt-cmd-encode :moto-ros2-joint-traj-pt-cmd-decode
           :moto-ros2-single-io-cmd :make-moto-ros2-single-io-cmd :moto-ros2-single-io-cmd-validate :moto-ros2-single-io-cmd-encode :moto-ros2-single-io-cmd-decode
           :moto-ros2-controller-telemetry :make-moto-ros2-controller-telemetry :moto-ros2-controller-telemetry-validate :moto-ros2-controller-telemetry-encode :moto-ros2-controller-telemetry-decode
           :make-moto-ros2-servo-mode-client :moto-ros2-servo-mode-client-start-trajectory-mode
           :make-moto-ros2-traj-queue-client :moto-ros2-traj-queue-client-send-joint-trajectory-point
           :make-moto-ros2-io-register-client :moto-ros2-io-register-client-write-single-io-address
           :make-moto-ros2-status-telemetry-client :moto-ros2-status-telemetry-client-decode-error-info-and-status
           :*mujoco-submit-bytes* :*mujoco-result-bytes* :*mujoco-status-out-of-range*
           :*mujoco-nq* :*mujoco-nv* :*mujoco-nu* :*mujoco-direct-steps*
           :has-native-method :has-native-group
           :mujoco-admit-target-mrad :mujoco-compute-pd-milli
           :mujoco-encode-driver-submit :mujoco-decode-driver-result
           ))
(in-package :uwrosv2-robot)
(defparameter *extension-module* "uwvm_ros_v2.platform_extension.yaskawa.v1")
(defparameter *default-version* 512)
(defparameter *default-profile-id* 2733954916)
(defparameter *has-profile* t)
(defparameter *has-rt* nil)
(defparameter *profile-count* 1)
(defparameter *wire-type-count* 1)
(defparameter *official-record-count* 19)
(defparameter *official-constant-count* 13)
(defparameter *route-count* 3)
(defparameter *route-sample-count* 3)
(defparameter *feedback-route-count* 1)
(defparameter *command-route-count* 2)
(defparameter *rt-op-count* 0)
(defparameter *native-method-count* 16)
(defparameter *operations*
  '(
    "yaskawa.version" "yaskawa.profile" "yaskawa.wire.decode" "yaskawa.wire.encode"
    "yaskawa.feedback.submit" "yaskawa.feedback.take" "yaskawa.command.submit" "yaskawa.command.result"
  ))
(defparameter *profiles*
  '(
    ("PROFILE_MOTOROS2_0_2_0" . 2733954916)
  ))
(defparameter *wire-types*
  '(
    ("WIRE_TYPE_MOTOROS2_INTERFACES_ERRORINFO" . 1)
  ))
(defparameter *official-constants*
  '(
    ("CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_READY" . 0) ("CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_UNSPECIFIED" . 1) ("CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_ALARM" . 2) ("CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_HOLD" . 4)
    ("CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_SUCCESS" . 0) ("CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_BUSY" . 1) ("CONST_MOTOROS2_INTERFACES_MSG_ERRORINFO_ERR_NOT_IN_REMOTE" . 1027) ("CONST_MOTOROS2_INTERFACES_SRV_STARTTRAJMODE_RESULT_OK" . 0)
    ("CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_ESTOP" . 8) ("CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_SERVO_OFF" . 16) ("CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_INVALID_DATA" . 2) ("CONST_MOTOROS2_INTERFACES_MSG_ERRORINFO_ERR_INVALID_FRAME" . 1028)
    ("CONST_MOTOROS2_INTERFACES_SRV_STARTTRAJMODE_RESULT_NOT_READY" . 1)
  ))
(defparameter *official-records*
  '(
    "motoros2_interfaces/ErrorInfo" "motoros2_interfaces/msg/ErrorInfo" "motoros2_interfaces/msg/MotionReady" "motoros2_interfaces/msg/QueueResultEnum"
    "motoros2_interfaces/srv/StartTrajMode_Request" "motoros2_interfaces/srv/StartTrajMode_Response" "motoros2_interfaces/srv/StopTrajMode_Request" "motoros2_interfaces/srv/StopTrajMode_Response"
    "motoros2_interfaces/srv/ReadSingleIO_Request" "motoros2_interfaces/srv/ReadSingleIO_Response" "motoros2_interfaces/srv/WriteSingleIO_Request" "motoros2_interfaces/srv/WriteSingleIO_Response"
    "motoros2_interfaces/srv/ResetError_Request" "motoros2_interfaces/srv/ResetError_Response" "motoros2_interfaces/msg/LogItem" "motoros2_interfaces/srv/StartPointQueueMode_Request"
    "motoros2_interfaces/srv/StartPointQueueMode_Response" "motoros2_interfaces/srv/SelectTool_Request" "motoros2_interfaces/srv/SelectTool_Response"
  ))
(defparameter *routes*
  '(
    "/yaskawa/read" "/yaskawa/publish" "/yaskawa/call"
  ))
(defparameter *rt-operations*
  '(
  ))
(defparameter *feedback-routes* '(
    "/yaskawa/read"
  ))
(defparameter *command-routes* '(
    "/yaskawa/publish" "/yaskawa/call"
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
(defparameter *sample-frame* #(0 1 0 0 3 4 0 0 6 0 0 0 102 114 97 109 101 0 0 0 254 255 255 255 255 255 255 255 232 3 0 0))
(defparameter *record-fields*
  (list
   (list :number 0 0 4 4 nil #(3 4 0 0))
   (list :sub-code 2 0 20 4 nil #(254 255 255 255))
   (list :datetime-sec 3 0 24 4 nil #(255 255 255 255))
   (list :datetime-nanosec 4 0 28 4 nil #(232 3 0 0))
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
      (funcall (robot-client-transport client) "yaskawa.version")
      *default-version*))

(defun robot-profile (client)
  (if (not *has-profile*) 0
      (if (robot-client-transport client)
          (funcall (robot-client-transport client) "yaskawa.profile")
          *default-profile-id*)))

(defun robot-encode-wire (client type-id payload &optional big-endian)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "yaskawa.wire.encode" type-id big-endian (robot-client-memory-index client) payload)
      (values 0 (copy-seq payload))))

(defun robot-decode-wire (client type-id wire &optional rmw-buffer)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "yaskawa.wire.decode" type-id rmw-buffer (robot-client-memory-index client) wire)
      (values 0 (copy-seq wire))))

(defun robot-feedback-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "yaskawa.feedback.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-feedback-take (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "yaskawa.feedback.take" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 #())))

(defun robot-command-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "yaskawa.command.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-command-result (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "yaskawa.command.result" (robot-client-capability client) (robot-client-memory-index client) req)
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
(defparameter *motoros2-ready-code* 0)
(defparameter *motoros2-servos-on* 1)
(defparameter *motoros2-traj-active* 1)
(defparameter *motoros2-traj-abort* 2)
(defparameter *motoros2-err-not-ready* 1027)
(defparameter *motoros2-io-input* 0)
(defparameter *motoros2-io-output* 1)
(defparameter *motoros2-group-r1* 0)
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
;; Record MotoRos2TrajModeCmd: MotoROS2 StartTrajMode, StopTrajMode, and ResetError command
(defstruct moto-ros2-traj-mode-cmd (traj-mode-op 1) (servo-enable-bit 1) (motion-group-idx 0) (clear-alarm-bit 1) (watchdog-ms 100))
(defun moto-ros2-traj-mode-cmd-validate (r)
  (and (moto-ros2-traj-mode-cmd-p r) (let ((v (moto-ros2-traj-mode-cmd-traj-mode-op r))) (and (integerp v) (<= 0 v 3))) (let ((v (moto-ros2-traj-mode-cmd-servo-enable-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (moto-ros2-traj-mode-cmd-motion-group-idx r))) (and (integerp v) (<= 0 v 3))) (let ((v (moto-ros2-traj-mode-cmd-clear-alarm-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (moto-ros2-traj-mode-cmd-watchdog-ms r))) (and (integerp v) (<= 10 v 5000)))))
(defun moto-ros2-traj-mode-cmd-encode (r)
  (when (moto-ros2-traj-mode-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1465000961)
      (wros-write-i32-le out 4 (moto-ros2-traj-mode-cmd-traj-mode-op r))
      (wros-write-i32-le out 8 (moto-ros2-traj-mode-cmd-servo-enable-bit r))
      (wros-write-i32-le out 12 (moto-ros2-traj-mode-cmd-motion-group-idx r))
      (wros-write-i32-le out 16 (moto-ros2-traj-mode-cmd-clear-alarm-bit r))
      (wros-write-i32-le out 20 (moto-ros2-traj-mode-cmd-watchdog-ms r))
      out)))
(defun moto-ros2-traj-mode-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1465000961))
    (let ((r (make-moto-ros2-traj-mode-cmd :traj-mode-op (wros-read-i32-le b 4) :servo-enable-bit (wros-read-i32-le b 8) :motion-group-idx (wros-read-i32-le b 12) :clear-alarm-bit (wros-read-i32-le b 16) :watchdog-ms (wros-read-i32-le b 20))))
      (when (moto-ros2-traj-mode-cmd-validate r) r))))
;; Record MotoRos2JointTrajPtCmd: 250Hz MotoROS2 FollowJointTrajectory point increment command
(defstruct moto-ros2-joint-traj-pt-cmd (group-idx 0) (joint-idx 2) (pos-mrad 523) (vel-mrad-s 800) (time-from-start-ms 40))
(defun moto-ros2-joint-traj-pt-cmd-validate (r)
  (and (moto-ros2-joint-traj-pt-cmd-p r) (let ((v (moto-ros2-joint-traj-pt-cmd-group-idx r))) (and (integerp v) (<= 0 v 3))) (let ((v (moto-ros2-joint-traj-pt-cmd-joint-idx r))) (and (integerp v) (<= 0 v 5))) (let ((v (moto-ros2-joint-traj-pt-cmd-pos-mrad r))) (and (integerp v) (<= -3142 v 3142))) (let ((v (moto-ros2-joint-traj-pt-cmd-vel-mrad-s r))) (and (integerp v) (<= -4000 v 4000))) (let ((v (moto-ros2-joint-traj-pt-cmd-time-from-start-ms r))) (and (integerp v) (<= 4 v 30000)))))
(defun moto-ros2-joint-traj-pt-cmd-encode (r)
  (when (moto-ros2-joint-traj-pt-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1465000962)
      (wros-write-i32-le out 4 (moto-ros2-joint-traj-pt-cmd-group-idx r))
      (wros-write-i32-le out 8 (moto-ros2-joint-traj-pt-cmd-joint-idx r))
      (wros-write-i32-le out 12 (moto-ros2-joint-traj-pt-cmd-pos-mrad r))
      (wros-write-i32-le out 16 (moto-ros2-joint-traj-pt-cmd-vel-mrad-s r))
      (wros-write-i32-le out 20 (moto-ros2-joint-traj-pt-cmd-time-from-start-ms r))
      out)))
(defun moto-ros2-joint-traj-pt-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1465000962))
    (let ((r (make-moto-ros2-joint-traj-pt-cmd :group-idx (wros-read-i32-le b 4) :joint-idx (wros-read-i32-le b 8) :pos-mrad (wros-read-i32-le b 12) :vel-mrad-s (wros-read-i32-le b 16) :time-from-start-ms (wros-read-i32-le b 20))))
      (when (moto-ros2-joint-traj-pt-cmd-validate r) r))))
;; Record MotoRos2SingleIoCmd: MotoROS2 ReadSingleIO / WriteSingleIO and Register R/W
(defstruct moto-ros2-single-io-cmd (io-write-bit 1) (io-address 1001) (io-byte-val 1) (group-io-width 8) (register-val 42))
(defun moto-ros2-single-io-cmd-validate (r)
  (and (moto-ros2-single-io-cmd-p r) (let ((v (moto-ros2-single-io-cmd-io-write-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (moto-ros2-single-io-cmd-io-address r))) (and (integerp v) (<= 1 v 4096))) (let ((v (moto-ros2-single-io-cmd-io-byte-val r))) (and (integerp v) (<= 0 v 255))) (let ((v (moto-ros2-single-io-cmd-group-io-width r))) (and (integerp v) (<= 1 v 16))) (let ((v (moto-ros2-single-io-cmd-register-val r))) (and (integerp v) (<= 0 v 65535)))))
(defun moto-ros2-single-io-cmd-encode (r)
  (when (moto-ros2-single-io-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1465000963)
      (wros-write-i32-le out 4 (moto-ros2-single-io-cmd-io-write-bit r))
      (wros-write-i32-le out 8 (moto-ros2-single-io-cmd-io-address r))
      (wros-write-i32-le out 12 (moto-ros2-single-io-cmd-io-byte-val r))
      (wros-write-i32-le out 16 (moto-ros2-single-io-cmd-group-io-width r))
      (wros-write-i32-le out 20 (moto-ros2-single-io-cmd-register-val r))
      out)))
(defun moto-ros2-single-io-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1465000963))
    (let ((r (make-moto-ros2-single-io-cmd :io-write-bit (wros-read-i32-le b 4) :io-address (wros-read-i32-le b 8) :io-byte-val (wros-read-i32-le b 12) :group-io-width (wros-read-i32-le b 16) :register-val (wros-read-i32-le b 20))))
      (when (moto-ros2-single-io-cmd-validate r) r))))
;; Record MotoRos2ControllerTelemetry: MotoROS2 ErrorInfo code, MotionReady, and servo telemetry
(defstruct moto-ros2-controller-telemetry (motion-ready-bit 1) (error-code 1027) (servos-on-bit 1) (meas-q-mrad 522) (teach-pendant-mode 2))
(defun moto-ros2-controller-telemetry-validate (r)
  (and (moto-ros2-controller-telemetry-p r) (let ((v (moto-ros2-controller-telemetry-motion-ready-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (moto-ros2-controller-telemetry-error-code r))) (and (integerp v) (<= 0 v 9999))) (let ((v (moto-ros2-controller-telemetry-servos-on-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (moto-ros2-controller-telemetry-meas-q-mrad r))) (and (integerp v) (<= -3142 v 3142))) (let ((v (moto-ros2-controller-telemetry-teach-pendant-mode r))) (and (integerp v) (<= 0 v 2)))))
(defun moto-ros2-controller-telemetry-encode (r)
  (when (moto-ros2-controller-telemetry-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1465000964)
      (wros-write-i32-le out 4 (moto-ros2-controller-telemetry-motion-ready-bit r))
      (wros-write-i32-le out 8 (moto-ros2-controller-telemetry-error-code r))
      (wros-write-i32-le out 12 (moto-ros2-controller-telemetry-servos-on-bit r))
      (wros-write-i32-le out 16 (moto-ros2-controller-telemetry-meas-q-mrad r))
      (wros-write-i32-le out 20 (moto-ros2-controller-telemetry-teach-pendant-mode r))
      out)))
(defun moto-ros2-controller-telemetry-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1465000964))
    (let ((r (make-moto-ros2-controller-telemetry :motion-ready-bit (wros-read-i32-le b 4) :error-code (wros-read-i32-le b 8) :servos-on-bit (wros-read-i32-le b 12) :meas-q-mrad (wros-read-i32-le b 16) :teach-pendant-mode (wros-read-i32-le b 20))))
      (when (moto-ros2-controller-telemetry-validate r) r))))
;; Subsystem MotoRos2ServoModeClient: motoros2_interfaces::srv::StartTrajMode / StopTrajMode
(defstruct moto-ros2-servo-mode-client client (next-seq 1))
(defun moto-ros2-servo-mode-client-start-trajectory-mode (s cmd)
  (let ((wire (moto-ros2-traj-mode-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (moto-ros2-servo-mode-client-next-seq s))) (incf (moto-ros2-servo-mode-client-next-seq s)) (robot-submit-command-seq (moto-ros2-servo-mode-client-client s) seq wire)))))
;; Subsystem MotoRos2TrajQueueClient: control_msgs::action::FollowJointTrajectory
(defstruct moto-ros2-traj-queue-client client (next-seq 1))
(defun moto-ros2-traj-queue-client-send-joint-trajectory-point (s cmd)
  (let ((wire (moto-ros2-joint-traj-pt-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (moto-ros2-traj-queue-client-next-seq s))) (incf (moto-ros2-traj-queue-client-next-seq s)) (robot-submit-command-seq (moto-ros2-traj-queue-client-client s) seq wire)))))
;; Subsystem MotoRos2IoRegisterClient: motoros2_interfaces::srv::WriteSingleIO / WriteMRegister
(defstruct moto-ros2-io-register-client client (next-seq 1))
(defun moto-ros2-io-register-client-write-single-io-address (s cmd)
  (let ((wire (moto-ros2-single-io-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (moto-ros2-io-register-client-next-seq s))) (incf (moto-ros2-io-register-client-next-seq s)) (robot-submit-command-seq (moto-ros2-io-register-client-client s) seq wire)))))
;; Subsystem MotoRos2StatusTelemetryClient: motoros2_interfaces::msg::ErrorInfo / MotionReady
(defstruct moto-ros2-status-telemetry-client client (next-seq 1))
(defun moto-ros2-status-telemetry-client-decode-error-info-and-status (s cmd)
  (let ((wire (moto-ros2-controller-telemetry-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (moto-ros2-status-telemetry-client-next-seq s))) (incf (moto-ros2-status-telemetry-client-next-seq s)) (robot-submit-feedback-seq (moto-ros2-status-telemetry-client-client s) seq wire)))))
(defparameter *mujoco-submit-bytes* 288)
(defparameter *mujoco-result-bytes* 40)
(defparameter *mujoco-status-out-of-range* 13)
(defparameter *mujoco-nq* 7)
(defparameter *mujoco-nv* 7)
(defparameter *mujoco-nu* 0)
(defparameter *mujoco-direct-steps* 128)
(defparameter *native-method-chunks*
  (list
    ",MotoRos2::Init,MotoRos2::StartTrajMode,MotoRos2::StopTrajMode,MotoRos2::ResetError,MotoRos2::StartPointQueueMode,MotoRos2::QueueTrajPoint,MotoRos2::ReadSingleIO,MotoRos2::WriteSingleIO,MotoRos2::ReadGroupIO,MotoRos2::WriteGroupIO,MotoRos2::ReadMRegister,MotoRos2::WriteMRegister,MotoRos2::GetMotionReady,MotoRos2::GetErrorInfo,MotoRos2::SelectTool,MotoRos2::StopPointQueueMode,"
  ))
(defparameter *native-group-chunks*
  (list
    ",motoros2_interfaces,motoros2_client_interface,"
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
