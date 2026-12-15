;; Complete Common Lisp (SBCL) robot bindings, ObservationRecord, DriverEnvelope, and RobotClient for ros2.
(unless (find-package :uwrosv2-obs) (load "uwrosv2/platform/ros2/observation.lisp" :verbose nil :print nil))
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
           :*ros2-lc-unconfigured*
           :*ros2-lc-inactive*
           :*ros2-lc-active*
           :*ros2-lc-finalized*
           :*ros2-qos-system-default*
           :*ros2-qos-sensor-data*
           :*ros2-qos-reliable*
           :*ros2-action-executing*
           :ros2-lifecycle-transition-cmd :make-ros2-lifecycle-transition-cmd :ros2-lifecycle-transition-cmd-validate :ros2-lifecycle-transition-cmd-encode :ros2-lifecycle-transition-cmd-decode
           :ros2-qos-publish-cmd :make-ros2-qos-publish-cmd :ros2-qos-publish-cmd-validate :ros2-qos-publish-cmd-encode :ros2-qos-publish-cmd-decode
           :ros2-action-goal-cmd :make-ros2-action-goal-cmd :ros2-action-goal-cmd-validate :ros2-action-goal-cmd-encode :ros2-action-goal-cmd-decode
           :ros2-executor-telemetry :make-ros2-executor-telemetry :ros2-executor-telemetry-validate :ros2-executor-telemetry-encode :ros2-executor-telemetry-decode
           :make-ros2-lifecycle-node-client :ros2-lifecycle-node-client-trigger-lifecycle-transition
           :make-ros2-qos-publisher-client :ros2-qos-publisher-client-publish-with-qos-profile
           :make-ros2-action-service-client :ros2-action-service-client-send-goal-or-cancel-action
           :make-ros2-executor-telemetry-client :ros2-executor-telemetry-client-read-duration-and-qos-metrics
           :*mujoco-submit-bytes* :*mujoco-result-bytes* :*mujoco-status-out-of-range*
           :*mujoco-nq* :*mujoco-nv* :*mujoco-nu* :*mujoco-direct-steps*
           :has-native-method :has-native-group
           :mujoco-admit-target-mrad :mujoco-compute-pd-milli
           :mujoco-encode-driver-submit :mujoco-decode-driver-result
           ))
(in-package :uwrosv2-robot)
(defparameter *extension-module* "uwvm_ros_v2.platform_extension.ros2.v1")
(defparameter *default-version* 131072)
(defparameter *default-profile-id* 1436092777)
(defparameter *has-profile* t)
(defparameter *has-rt* nil)
(defparameter *profile-count* 4)
(defparameter *wire-type-count* 6)
(defparameter *official-record-count* 21)
(defparameter *official-constant-count* 13)
(defparameter *route-count* 17)
(defparameter *route-sample-count* 12)
(defparameter *feedback-route-count* 13)
(defparameter *command-route-count* 4)
(defparameter *rt-op-count* 0)
(defparameter *native-method-count* 16)
(defparameter *operations*
  '(
    "ros2.version" "ros2.profile" "ros2.wire.decode" "ros2.wire.encode"
    "ros2.feedback.submit" "ros2.feedback.take" "ros2.command.submit" "ros2.command.result"
  ))
(defparameter *profiles*
  '(
    ("PROFILE_HUMBLE_2_0_0" . 3154917560) ("PROFILE_JAZZY_2_0_0" . 1436092777) ("PROFILE_KHI_ROS2_1_0_0" . 2383469745) ("PROFILE_MELFA_ROS2_1_0_0" . 1090713434)
  ))
(defparameter *wire-types*
  '(
    ("WIRE_TYPE_BUILTIN_INTERFACES_DURATION" . 1) ("WIRE_TYPE_KHI_MSGS_MSG_ACTUALCURRENT" . 391925530) ("WIRE_TYPE_KHI_MSGS_MSG_ERRORINFO" . 1673698667) ("WIRE_TYPE_MELFA_MSGS_MSG_CONTROLMODE" . 3875915072)
    ("WIRE_TYPE_MELFA_MSGS_MSG_CONTROLLERTYPE" . 3450438218) ("WIRE_TYPE_MELFA_MSGS_MSG_GPIOSTATE" . 1865653082)
  ))
(defparameter *official-constants*
  '(
    ("CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNCONFIGURED" . 1) ("CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_INACTIVE" . 2) ("CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_ACTIVE" . 3) ("CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_FINALIZED" . 4)
    ("CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CONFIGURE" . 1) ("CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVATE" . 3) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING" . 2) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED" . 4)
    ("CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DEACTIVATE" . 4) ("CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CLEANUP" . 2) ("CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_UNCONFIGURED_SHUTDOWN" . 5) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN" . 0)
    ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED" . 6)
  ))
(defparameter *official-records*
  '(
    "builtin_interfaces/Duration" "khi_msgs/msg/ActualCurrent" "khi_msgs/msg/ErrorInfo" "melfa_msgs/msg/ControlMode"
    "melfa_msgs/msg/ControllerType" "melfa_msgs/msg/GpioState" "builtin_interfaces/msg/Duration" "builtin_interfaces/msg/Time"
    "rcl_interfaces/msg/Parameter" "rcl_interfaces/msg/ParameterValue" "rcl_interfaces/srv/SetParameters_Request" "rcl_interfaces/srv/SetParameters_Response"
    "lifecycle_msgs/msg/State" "lifecycle_msgs/msg/Transition" "lifecycle_msgs/srv/ChangeState_Request" "lifecycle_msgs/srv/ChangeState_Response"
    "action_msgs/msg/GoalInfo" "action_msgs/msg/GoalStatus" "action_msgs/srv/CancelGoal_Request" "action_msgs/srv/CancelGoal_Response"
    "unique_identifier_msgs/msg/UUID"
  ))
(defparameter *routes*
  '(
    "/ros2/read" "/ros2/read" "/ros2/publish" "/ros2/publish"
    "/ros2/call" "/ros2/call" "/khi_controller0/khi_publisher/actual_current" "/khi_controller0/khi_publisher/error_info"
    "/gpio_controller/controller_type" "/gpio_controller/hand_io_state" "/gpio_controller/io_control_mode" "/gpio_controller/io_unit_state"
  ))
(defparameter *rt-operations*
  '(
  ))
(defparameter *feedback-routes* '(
    "/ros2/read" "/khi_controller0/khi_publisher/actual_current" "/khi_controller0/khi_publisher/error_info" "/gpio_controller/controller_type"
    "/gpio_controller/hand_io_state" "/gpio_controller/io_control_mode" "/gpio_controller/io_unit_state"
  ))
(defparameter *command-routes* '(
    "/ros2/publish" "/ros2/call"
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
(defparameter *sample-frame* #(0 1 0 0 254 255 255 255 0 163 225 17))
(defparameter *record-fields*
  (list
   (list :sec 0 0 4 4 nil #(254 255 255 255))
   (list :nanosec 1 0 8 4 nil #(0 163 225 17))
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
      (funcall (robot-client-transport client) "ros2.version")
      *default-version*))

(defun robot-profile (client)
  (if (not *has-profile*) 0
      (if (robot-client-transport client)
          (funcall (robot-client-transport client) "ros2.profile")
          *default-profile-id*)))

(defun robot-encode-wire (client type-id payload &optional big-endian)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "ros2.wire.encode" type-id big-endian (robot-client-memory-index client) payload)
      (values 0 (copy-seq payload))))

(defun robot-decode-wire (client type-id wire &optional rmw-buffer)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "ros2.wire.decode" type-id rmw-buffer (robot-client-memory-index client) wire)
      (values 0 (copy-seq wire))))

(defun robot-feedback-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "ros2.feedback.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-feedback-take (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "ros2.feedback.take" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 #())))

(defun robot-command-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "ros2.command.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-command-result (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "ros2.command.result" (robot-client-capability client) (robot-client-memory-index client) req)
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

(defparameter *domain-dof* 8)
(defparameter *domain-control-hz* 500)
(defparameter *ros2-lc-unconfigured* 1)
(defparameter *ros2-lc-inactive* 2)
(defparameter *ros2-lc-active* 3)
(defparameter *ros2-lc-finalized* 4)
(defparameter *ros2-qos-system-default* 0)
(defparameter *ros2-qos-sensor-data* 1)
(defparameter *ros2-qos-reliable* 1)
(defparameter *ros2-action-executing* 2)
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
;; Record Ros2LifecycleTransitionCmd: rclcpp_lifecycle::LifecycleNode state & executor transition
(defstruct ros2-lifecycle-transition-cmd (transition-id 3) (target-state-id 3) (intra-process-bit 1) (executor-threads 1) (liveliness-ms 500))
(defun ros2-lifecycle-transition-cmd-validate (r)
  (and (ros2-lifecycle-transition-cmd-p r) (let ((v (ros2-lifecycle-transition-cmd-transition-id r))) (and (integerp v) (<= 1 v 7))) (let ((v (ros2-lifecycle-transition-cmd-target-state-id r))) (and (integerp v) (<= 1 v 4))) (let ((v (ros2-lifecycle-transition-cmd-intra-process-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (ros2-lifecycle-transition-cmd-executor-threads r))) (and (integerp v) (<= 1 v 16))) (let ((v (ros2-lifecycle-transition-cmd-liveliness-ms r))) (and (integerp v) (<= 10 v 10000)))))
(defun ros2-lifecycle-transition-cmd-encode (r)
  (when (ros2-lifecycle-transition-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464999169)
      (wros-write-i32-le out 4 (ros2-lifecycle-transition-cmd-transition-id r))
      (wros-write-i32-le out 8 (ros2-lifecycle-transition-cmd-target-state-id r))
      (wros-write-i32-le out 12 (ros2-lifecycle-transition-cmd-intra-process-bit r))
      (wros-write-i32-le out 16 (ros2-lifecycle-transition-cmd-executor-threads r))
      (wros-write-i32-le out 20 (ros2-lifecycle-transition-cmd-liveliness-ms r))
      out)))
(defun ros2-lifecycle-transition-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464999169))
    (let ((r (make-ros2-lifecycle-transition-cmd :transition-id (wros-read-i32-le b 4) :target-state-id (wros-read-i32-le b 8) :intra-process-bit (wros-read-i32-le b 12) :executor-threads (wros-read-i32-le b 16) :liveliness-ms (wros-read-i32-le b 20))))
      (when (ros2-lifecycle-transition-cmd-validate r) r))))
;; Record Ros2QosPublishCmd: ROS 2 QoS reliability/durability/deadline publish frame
(defstruct ros2-qos-publish-cmd (reliability-code 1) (durability-code 1) (history-depth 10) (deadline-ms 20) (duration-sec 2))
(defun ros2-qos-publish-cmd-validate (r)
  (and (ros2-qos-publish-cmd-p r) (let ((v (ros2-qos-publish-cmd-reliability-code r))) (and (integerp v) (<= 0 v 2))) (let ((v (ros2-qos-publish-cmd-durability-code r))) (and (integerp v) (<= 0 v 2))) (let ((v (ros2-qos-publish-cmd-history-depth r))) (and (integerp v) (<= 1 v 1024))) (let ((v (ros2-qos-publish-cmd-deadline-ms r))) (and (integerp v) (<= 1 v 10000))) (let ((v (ros2-qos-publish-cmd-duration-sec r))) (and (integerp v) (<= 0 v 86400)))))
(defun ros2-qos-publish-cmd-encode (r)
  (when (ros2-qos-publish-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464999170)
      (wros-write-i32-le out 4 (ros2-qos-publish-cmd-reliability-code r))
      (wros-write-i32-le out 8 (ros2-qos-publish-cmd-durability-code r))
      (wros-write-i32-le out 12 (ros2-qos-publish-cmd-history-depth r))
      (wros-write-i32-le out 16 (ros2-qos-publish-cmd-deadline-ms r))
      (wros-write-i32-le out 20 (ros2-qos-publish-cmd-duration-sec r))
      out)))
(defun ros2-qos-publish-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464999170))
    (let ((r (make-ros2-qos-publish-cmd :reliability-code (wros-read-i32-le b 4) :durability-code (wros-read-i32-le b 8) :history-depth (wros-read-i32-le b 12) :deadline-ms (wros-read-i32-le b 16) :duration-sec (wros-read-i32-le b 20))))
      (when (ros2-qos-publish-cmd-validate r) r))))
;; Record Ros2ActionGoalCmd: ROS 2 rclcpp_action Goal UUID, Cancel, and Service call
(defstruct ros2-action-goal-cmd (goal-op-code 1) (uuid-tag-hi 2048) (feedback-rate-hz 50) (timeout-ms 5000) (cancel-all-bit 0))
(defun ros2-action-goal-cmd-validate (r)
  (and (ros2-action-goal-cmd-p r) (let ((v (ros2-action-goal-cmd-goal-op-code r))) (and (integerp v) (<= 1 v 4))) (let ((v (ros2-action-goal-cmd-uuid-tag-hi r))) (and (integerp v) (<= 1 v 999999))) (let ((v (ros2-action-goal-cmd-feedback-rate-hz r))) (and (integerp v) (<= 1 v 500))) (let ((v (ros2-action-goal-cmd-timeout-ms r))) (and (integerp v) (<= 10 v 60000))) (let ((v (ros2-action-goal-cmd-cancel-all-bit r))) (and (integerp v) (<= 0 v 1)))))
(defun ros2-action-goal-cmd-encode (r)
  (when (ros2-action-goal-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464999171)
      (wros-write-i32-le out 4 (ros2-action-goal-cmd-goal-op-code r))
      (wros-write-i32-le out 8 (ros2-action-goal-cmd-uuid-tag-hi r))
      (wros-write-i32-le out 12 (ros2-action-goal-cmd-feedback-rate-hz r))
      (wros-write-i32-le out 16 (ros2-action-goal-cmd-timeout-ms r))
      (wros-write-i32-le out 20 (ros2-action-goal-cmd-cancel-all-bit r))
      out)))
(defun ros2-action-goal-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464999171))
    (let ((r (make-ros2-action-goal-cmd :goal-op-code (wros-read-i32-le b 4) :uuid-tag-hi (wros-read-i32-le b 8) :feedback-rate-hz (wros-read-i32-le b 12) :timeout-ms (wros-read-i32-le b 16) :cancel-all-bit (wros-read-i32-le b 20))))
      (when (ros2-action-goal-cmd-validate r) r))))
;; Record Ros2ExecutorTelemetry: ROS 2 builtin_interfaces/Duration, callback jitter, and QoS stats
(defstruct ros2-executor-telemetry (lifecycle-state-id 3) (dur-sec 4) (dur-subsec-us 50000) (qos-deadline-missed 0) (executor-jitter-us 42))
(defun ros2-executor-telemetry-validate (r)
  (and (ros2-executor-telemetry-p r) (let ((v (ros2-executor-telemetry-lifecycle-state-id r))) (and (integerp v) (<= 1 v 4))) (let ((v (ros2-executor-telemetry-dur-sec r))) (and (integerp v) (<= -1000000 v 1000000))) (let ((v (ros2-executor-telemetry-dur-subsec-us r))) (and (integerp v) (<= 0 v 999999))) (let ((v (ros2-executor-telemetry-qos-deadline-missed r))) (and (integerp v) (<= 0 v 10000))) (let ((v (ros2-executor-telemetry-executor-jitter-us r))) (and (integerp v) (<= 0 v 50000)))))
(defun ros2-executor-telemetry-encode (r)
  (when (ros2-executor-telemetry-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464999172)
      (wros-write-i32-le out 4 (ros2-executor-telemetry-lifecycle-state-id r))
      (wros-write-i32-le out 8 (ros2-executor-telemetry-dur-sec r))
      (wros-write-i32-le out 12 (ros2-executor-telemetry-dur-subsec-us r))
      (wros-write-i32-le out 16 (ros2-executor-telemetry-qos-deadline-missed r))
      (wros-write-i32-le out 20 (ros2-executor-telemetry-executor-jitter-us r))
      out)))
(defun ros2-executor-telemetry-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464999172))
    (let ((r (make-ros2-executor-telemetry :lifecycle-state-id (wros-read-i32-le b 4) :dur-sec (wros-read-i32-le b 8) :dur-subsec-us (wros-read-i32-le b 12) :qos-deadline-missed (wros-read-i32-le b 16) :executor-jitter-us (wros-read-i32-le b 20))))
      (when (ros2-executor-telemetry-validate r) r))))
;; Subsystem Ros2LifecycleNodeClient: rclcpp_lifecycle::LifecycleNode::trigger_transition
(defstruct ros2-lifecycle-node-client client (next-seq 1))
(defun ros2-lifecycle-node-client-trigger-lifecycle-transition (s cmd)
  (let ((wire (ros2-lifecycle-transition-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (ros2-lifecycle-node-client-next-seq s))) (incf (ros2-lifecycle-node-client-next-seq s)) (robot-submit-command-seq (ros2-lifecycle-node-client-client s) seq wire)))))
;; Subsystem Ros2QosPublisherClient: rclcpp::Publisher::publish / rclcpp::QoS
(defstruct ros2-qos-publisher-client client (next-seq 1))
(defun ros2-qos-publisher-client-publish-with-qos-profile (s cmd)
  (let ((wire (ros2-qos-publish-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (ros2-qos-publisher-client-next-seq s))) (incf (ros2-qos-publisher-client-next-seq s)) (robot-submit-command-seq (ros2-qos-publisher-client-client s) seq wire)))))
;; Subsystem Ros2ActionServiceClient: rclcpp_action::Client::async_send_goal
(defstruct ros2-action-service-client client (next-seq 1))
(defun ros2-action-service-client-send-goal-or-cancel-action (s cmd)
  (let ((wire (ros2-action-goal-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (ros2-action-service-client-next-seq s))) (incf (ros2-action-service-client-next-seq s)) (robot-submit-command-seq (ros2-action-service-client-client s) seq wire)))))
;; Subsystem Ros2ExecutorTelemetryClient: builtin_interfaces::msg::Duration / rclcpp::Executor
(defstruct ros2-executor-telemetry-client client (next-seq 1))
(defun ros2-executor-telemetry-client-read-duration-and-qos-metrics (s cmd)
  (let ((wire (ros2-executor-telemetry-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (ros2-executor-telemetry-client-next-seq s))) (incf (ros2-executor-telemetry-client-next-seq s)) (robot-submit-feedback-seq (ros2-executor-telemetry-client-client s) seq wire)))))
(defparameter *mujoco-submit-bytes* 288)
(defparameter *mujoco-result-bytes* 40)
(defparameter *mujoco-status-out-of-range* 13)
(defparameter *mujoco-nq* 13)
(defparameter *mujoco-nv* 13)
(defparameter *mujoco-nu* 8)
(defparameter *mujoco-direct-steps* 128)
(defparameter *native-method-chunks*
  (list
    ",rclcpp::Node::create_publisher,rclcpp::Node::create_subscription,rclcpp::Node::create_client,rclcpp::Node::create_service,rclcpp::Node::create_wall_timer,rclcpp::Node::declare_parameter,LifecycleNode::on_configure,LifecycleNode::on_activate,LifecycleNode::trigger_transition,rclcpp_action::Client::async_send_goal,rclcpp_action::Client::async_cancel_goal,SingleThreadedExecutor::spin,rclcpp::init,rclcpp::shutdown,LifecycleNode::on_deactivate,LifecycleNode::on_cleanup,"
  ))
(defparameter *native-group-chunks*
  (list
    ",rclcpp,rclcpp_lifecycle,rclcpp_action,builtin_interfaces,"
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
