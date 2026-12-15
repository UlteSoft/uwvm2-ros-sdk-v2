;; Complete Common Lisp (SBCL) robot bindings, ObservationRecord, DriverEnvelope, and RobotClient for ros1.
(unless (find-package :uwrosv2-obs) (load "uwrosv2/platform/ros1/observation.lisp" :verbose nil :print nil))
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
           :*ros1-node-stopped*
           :*ros1-node-spinning*
           :*ros1-tcp-nodelay*
           :*ros1-latch-true*
           :*ros1-goal-pending*
           :*ros1-goal-active*
           :*ros1-goal-succeeded*
           :*ros1-param-found*
           :ros1-node-lifecycle-cmd :make-ros1-node-lifecycle-cmd :ros1-node-lifecycle-cmd-validate :ros1-node-lifecycle-cmd-encode :ros1-node-lifecycle-cmd-decode
           :ros1-topic-publish-cmd :make-ros1-topic-publish-cmd :ros1-topic-publish-cmd-validate :ros1-topic-publish-cmd-encode :ros1-topic-publish-cmd-decode
           :ros1-service-goal-cmd :make-ros1-service-goal-cmd :ros1-service-goal-cmd-validate :ros1-service-goal-cmd-encode :ros1-service-goal-cmd-decode
           :ros1-master-graph-telemetry :make-ros1-master-graph-telemetry :ros1-master-graph-telemetry-validate :ros1-master-graph-telemetry-encode :ros1-master-graph-telemetry-decode
           :make-ros1-node-handle-client :ros1-node-handle-client-init-node-handle-and-rate
           :make-ros1-topic-publisher-client :ros1-topic-publisher-client-publish-ros1-message
           :make-ros1-service-action-client :ros1-service-action-client-call-service-or-action-goal
           :make-ros1-graph-telemetry-client :ros1-graph-telemetry-client-decode-ros1-time-and-stats
           :*mujoco-submit-bytes* :*mujoco-result-bytes* :*mujoco-status-out-of-range*
           :*mujoco-nq* :*mujoco-nv* :*mujoco-nu* :*mujoco-direct-steps*
           :has-native-method :has-native-group
           :mujoco-admit-target-mrad :mujoco-compute-pd-milli
           :mujoco-encode-driver-submit :mujoco-decode-driver-result
           ))
(in-package :uwrosv2-robot)
(defparameter *extension-module* "uwvm_ros_v2.platform_extension.ros1.v1")
(defparameter *default-version* 69376)
(defparameter *default-profile-id* 2787983830)
(defparameter *has-profile* t)
(defparameter *has-rt* nil)
(defparameter *profile-count* 1)
(defparameter *wire-type-count* 1)
(defparameter *official-record-count* 20)
(defparameter *official-constant-count* 13)
(defparameter *route-count* 3)
(defparameter *route-sample-count* 3)
(defparameter *feedback-route-count* 1)
(defparameter *command-route-count* 2)
(defparameter *rt-op-count* 0)
(defparameter *native-method-count* 16)
(defparameter *operations*
  '(
    "ros1.version" "ros1.profile" "ros1.wire.decode" "ros1.wire.encode"
    "ros1.feedback.submit" "ros1.feedback.take" "ros1.command.submit" "ros1.command.result"
  ))
(defparameter *profiles*
  '(
    ("PROFILE_NOETIC_1_15_0" . 2787983830)
  ))
(defparameter *wire-types*
  '(
    ("WIRE_TYPE_STD_MSGS_TIME" . 1)
  ))
(defparameter *official-constants*
  '(
    ("CONST_ACTIONLIB_MSGS_GOALSTATUS_PENDING" . 0) ("CONST_ACTIONLIB_MSGS_GOALSTATUS_ACTIVE" . 1) ("CONST_ACTIONLIB_MSGS_GOALSTATUS_PREEMPTED" . 2) ("CONST_ACTIONLIB_MSGS_GOALSTATUS_SUCCEEDED" . 3)
    ("CONST_ACTIONLIB_MSGS_GOALSTATUS_ABORTED" . 4) ("CONST_ACTIONLIB_MSGS_GOALSTATUS_REJECTED" . 5) ("CONST_ROSCPP_TRANSPORTHINTS_TCP_NODELAY" . 1) ("CONST_STD_MSGS_TIME_TIME_WIRE_BYTES" . 8)
    ("CONST_ACTIONLIB_MSGS_GOALSTATUS_RECALLING" . 7) ("CONST_ACTIONLIB_MSGS_GOALSTATUS_RECALLED" . 8) ("CONST_ACTIONLIB_MSGS_GOALSTATUS_LOST" . 9) ("CONST_ROSCPP_TRANSPORTHINTS_UDP_UNRELIABLE" . 2)
    ("CONST_STD_MSGS_DURATION_DURATION_WIRE_BYTES" . 8)
  ))
(defparameter *official-records*
  '(
    "std_msgs/Time" "std_msgs/Duration" "std_msgs/Header" "std_msgs/String"
    "std_msgs/Bool" "std_msgs/Float64MultiArray" "std_srvs/EmptyRequest" "std_srvs/EmptyResponse"
    "std_srvs/SetBoolRequest" "std_srvs/SetBoolResponse" "std_srvs/TriggerRequest" "std_srvs/TriggerResponse"
    "actionlib_msgs/GoalID" "actionlib_msgs/GoalStatus" "actionlib_msgs/GoalStatusArray" "std_srvs/SetBool"
    "std_srvs/Trigger" "actionlib_msgs/GoalIDArray" "rosgraph_msgs/Log" "geometry_msgs/Twist"
  ))
(defparameter *routes*
  '(
    "/ros1/read" "/ros1/call" "/ros1/publish"
  ))
(defparameter *rt-operations*
  '(
  ))
(defparameter *feedback-routes* '(
    "/ros1/read"
  ))
(defparameter *command-routes* '(
    "/ros1/call" "/ros1/publish"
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
(defparameter *sample-frame* #(45 1 0 0 128 23 180 44))
(defparameter *record-fields*
  (list
   (list :data-sec 0 0 0 4 nil #(45 1 0 0))
   (list :data-nsec 1 0 4 4 nil #(128 23 180 44))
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
      (funcall (robot-client-transport client) "ros1.version")
      *default-version*))

(defun robot-profile (client)
  (if (not *has-profile*) 0
      (if (robot-client-transport client)
          (funcall (robot-client-transport client) "ros1.profile")
          *default-profile-id*)))

(defun robot-encode-wire (client type-id payload &optional big-endian)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "ros1.wire.encode" type-id big-endian (robot-client-memory-index client) payload)
      (values 0 (copy-seq payload))))

(defun robot-decode-wire (client type-id wire &optional rmw-buffer)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "ros1.wire.decode" type-id rmw-buffer (robot-client-memory-index client) wire)
      (values 0 (copy-seq wire))))

(defun robot-feedback-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "ros1.feedback.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-feedback-take (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "ros1.feedback.take" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 #())))

(defun robot-command-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "ros1.command.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-command-result (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "ros1.command.result" (robot-client-capability client) (robot-client-memory-index client) req)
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
(defparameter *domain-control-hz* 200)
(defparameter *ros1-node-stopped* 0)
(defparameter *ros1-node-spinning* 1)
(defparameter *ros1-tcp-nodelay* 1)
(defparameter *ros1-latch-true* 1)
(defparameter *ros1-goal-pending* 0)
(defparameter *ros1-goal-active* 1)
(defparameter *ros1-goal-succeeded* 3)
(defparameter *ros1-param-found* 1)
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
;; Record Ros1NodeLifecycleCmd: ROS 1 NodeHandle init, spin rate, and parameter server setup
(defstruct ros1-node-lifecycle-cmd (spin-mode-code 1) (spin-rate-hz 100) (tcp-nodelay-bit 1) (param-cache-kb 64) (master-poll-ms 500))
(defun ros1-node-lifecycle-cmd-validate (r)
  (and (ros1-node-lifecycle-cmd-p r) (let ((v (ros1-node-lifecycle-cmd-spin-mode-code r))) (and (integerp v) (<= 0 v 2))) (let ((v (ros1-node-lifecycle-cmd-spin-rate-hz r))) (and (integerp v) (<= 1 v 1000))) (let ((v (ros1-node-lifecycle-cmd-tcp-nodelay-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (ros1-node-lifecycle-cmd-param-cache-kb r))) (and (integerp v) (<= 1 v 4096))) (let ((v (ros1-node-lifecycle-cmd-master-poll-ms r))) (and (integerp v) (<= 10 v 10000)))))
(defun ros1-node-lifecycle-cmd-encode (r)
  (when (ros1-node-lifecycle-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464998913)
      (wros-write-i32-le out 4 (ros1-node-lifecycle-cmd-spin-mode-code r))
      (wros-write-i32-le out 8 (ros1-node-lifecycle-cmd-spin-rate-hz r))
      (wros-write-i32-le out 12 (ros1-node-lifecycle-cmd-tcp-nodelay-bit r))
      (wros-write-i32-le out 16 (ros1-node-lifecycle-cmd-param-cache-kb r))
      (wros-write-i32-le out 20 (ros1-node-lifecycle-cmd-master-poll-ms r))
      out)))
(defun ros1-node-lifecycle-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464998913))
    (let ((r (make-ros1-node-lifecycle-cmd :spin-mode-code (wros-read-i32-le b 4) :spin-rate-hz (wros-read-i32-le b 8) :tcp-nodelay-bit (wros-read-i32-le b 12) :param-cache-kb (wros-read-i32-le b 16) :master-poll-ms (wros-read-i32-le b 20))))
      (when (ros1-node-lifecycle-cmd-validate r) r))))
;; Record Ros1TopicPublishCmd: ROS 1 roscpp Publisher queue, latch, and header stamp packet
(defstruct ros1-topic-publish-cmd (queue-size-msgs 10) (latch-flag-bit 0) (header-seq-num 42) (stamp-sec 1700000) (stamp-subsec-us 25000))
(defun ros1-topic-publish-cmd-validate (r)
  (and (ros1-topic-publish-cmd-p r) (let ((v (ros1-topic-publish-cmd-queue-size-msgs r))) (and (integerp v) (<= 1 v 1024))) (let ((v (ros1-topic-publish-cmd-latch-flag-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (ros1-topic-publish-cmd-header-seq-num r))) (and (integerp v) (<= 0 v 10000000))) (let ((v (ros1-topic-publish-cmd-stamp-sec r))) (and (integerp v) (<= 0 v 10000000))) (let ((v (ros1-topic-publish-cmd-stamp-subsec-us r))) (and (integerp v) (<= 0 v 999999)))))
(defun ros1-topic-publish-cmd-encode (r)
  (when (ros1-topic-publish-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464998914)
      (wros-write-i32-le out 4 (ros1-topic-publish-cmd-queue-size-msgs r))
      (wros-write-i32-le out 8 (ros1-topic-publish-cmd-latch-flag-bit r))
      (wros-write-i32-le out 12 (ros1-topic-publish-cmd-header-seq-num r))
      (wros-write-i32-le out 16 (ros1-topic-publish-cmd-stamp-sec r))
      (wros-write-i32-le out 20 (ros1-topic-publish-cmd-stamp-subsec-us r))
      out)))
(defun ros1-topic-publish-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464998914))
    (let ((r (make-ros1-topic-publish-cmd :queue-size-msgs (wros-read-i32-le b 4) :latch-flag-bit (wros-read-i32-le b 8) :header-seq-num (wros-read-i32-le b 12) :stamp-sec (wros-read-i32-le b 16) :stamp-subsec-us (wros-read-i32-le b 20))))
      (when (ros1-topic-publish-cmd-validate r) r))))
;; Record Ros1ServiceGoalCmd: ROS 1 ServiceClient call and actionlib SimpleGoal command
(defstruct ros1-service-goal-cmd (rpc-kind-code 1) (goal-id-num 77) (wait-timeout-ms 2000) (persistent-bit 1) (preempt-req-bit 0))
(defun ros1-service-goal-cmd-validate (r)
  (and (ros1-service-goal-cmd-p r) (let ((v (ros1-service-goal-cmd-rpc-kind-code r))) (and (integerp v) (<= 1 v 2))) (let ((v (ros1-service-goal-cmd-goal-id-num r))) (and (integerp v) (<= 1 v 999999))) (let ((v (ros1-service-goal-cmd-wait-timeout-ms r))) (and (integerp v) (<= 10 v 60000))) (let ((v (ros1-service-goal-cmd-persistent-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (ros1-service-goal-cmd-preempt-req-bit r))) (and (integerp v) (<= 0 v 1)))))
(defun ros1-service-goal-cmd-encode (r)
  (when (ros1-service-goal-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464998915)
      (wros-write-i32-le out 4 (ros1-service-goal-cmd-rpc-kind-code r))
      (wros-write-i32-le out 8 (ros1-service-goal-cmd-goal-id-num r))
      (wros-write-i32-le out 12 (ros1-service-goal-cmd-wait-timeout-ms r))
      (wros-write-i32-le out 16 (ros1-service-goal-cmd-persistent-bit r))
      (wros-write-i32-le out 20 (ros1-service-goal-cmd-preempt-req-bit r))
      out)))
(defun ros1-service-goal-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464998915))
    (let ((r (make-ros1-service-goal-cmd :rpc-kind-code (wros-read-i32-le b 4) :goal-id-num (wros-read-i32-le b 8) :wait-timeout-ms (wros-read-i32-le b 12) :persistent-bit (wros-read-i32-le b 16) :preempt-req-bit (wros-read-i32-le b 20))))
      (when (ros1-service-goal-cmd-validate r) r))))
;; Record Ros1MasterGraphTelemetry: ROS 1 std_msgs/Time clock and node connection telemetry
(defstruct ros1-master-graph-telemetry (node-state-code 1) (time-sec 1700000) (time-subsec-us 50000) (sub-count 4) (dropped-msgs 0))
(defun ros1-master-graph-telemetry-validate (r)
  (and (ros1-master-graph-telemetry-p r) (let ((v (ros1-master-graph-telemetry-node-state-code r))) (and (integerp v) (<= 0 v 2))) (let ((v (ros1-master-graph-telemetry-time-sec r))) (and (integerp v) (<= 0 v 10000000))) (let ((v (ros1-master-graph-telemetry-time-subsec-us r))) (and (integerp v) (<= 0 v 999999))) (let ((v (ros1-master-graph-telemetry-sub-count r))) (and (integerp v) (<= 0 v 512))) (let ((v (ros1-master-graph-telemetry-dropped-msgs r))) (and (integerp v) (<= 0 v 100000)))))
(defun ros1-master-graph-telemetry-encode (r)
  (when (ros1-master-graph-telemetry-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464998916)
      (wros-write-i32-le out 4 (ros1-master-graph-telemetry-node-state-code r))
      (wros-write-i32-le out 8 (ros1-master-graph-telemetry-time-sec r))
      (wros-write-i32-le out 12 (ros1-master-graph-telemetry-time-subsec-us r))
      (wros-write-i32-le out 16 (ros1-master-graph-telemetry-sub-count r))
      (wros-write-i32-le out 20 (ros1-master-graph-telemetry-dropped-msgs r))
      out)))
(defun ros1-master-graph-telemetry-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464998916))
    (let ((r (make-ros1-master-graph-telemetry :node-state-code (wros-read-i32-le b 4) :time-sec (wros-read-i32-le b 8) :time-subsec-us (wros-read-i32-le b 12) :sub-count (wros-read-i32-le b 16) :dropped-msgs (wros-read-i32-le b 20))))
      (when (ros1-master-graph-telemetry-validate r) r))))
;; Subsystem Ros1NodeHandleClient: ros::NodeHandle / ros::Rate
(defstruct ros1-node-handle-client client (next-seq 1))
(defun ros1-node-handle-client-init-node-handle-and-rate (s cmd)
  (let ((wire (ros1-node-lifecycle-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (ros1-node-handle-client-next-seq s))) (incf (ros1-node-handle-client-next-seq s)) (robot-submit-command-seq (ros1-node-handle-client-client s) seq wire)))))
;; Subsystem Ros1TopicPublisherClient: ros::Publisher::publish
(defstruct ros1-topic-publisher-client client (next-seq 1))
(defun ros1-topic-publisher-client-publish-ros1-message (s cmd)
  (let ((wire (ros1-topic-publish-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (ros1-topic-publisher-client-next-seq s))) (incf (ros1-topic-publisher-client-next-seq s)) (robot-submit-command-seq (ros1-topic-publisher-client-client s) seq wire)))))
;; Subsystem Ros1ServiceActionClient: ros::ServiceClient::call / actionlib::SimpleActionClient
(defstruct ros1-service-action-client client (next-seq 1))
(defun ros1-service-action-client-call-service-or-action-goal (s cmd)
  (let ((wire (ros1-service-goal-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (ros1-service-action-client-next-seq s))) (incf (ros1-service-action-client-next-seq s)) (robot-submit-command-seq (ros1-service-action-client-client s) seq wire)))))
;; Subsystem Ros1GraphTelemetryClient: std_msgs/Time / ros::master
(defstruct ros1-graph-telemetry-client client (next-seq 1))
(defun ros1-graph-telemetry-client-decode-ros1-time-and-stats (s cmd)
  (let ((wire (ros1-master-graph-telemetry-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (ros1-graph-telemetry-client-next-seq s))) (incf (ros1-graph-telemetry-client-next-seq s)) (robot-submit-feedback-seq (ros1-graph-telemetry-client-client s) seq wire)))))
(defparameter *mujoco-submit-bytes* 288)
(defparameter *mujoco-result-bytes* 40)
(defparameter *mujoco-status-out-of-range* 13)
(defparameter *mujoco-nq* 6)
(defparameter *mujoco-nv* 6)
(defparameter *mujoco-nu* 6)
(defparameter *mujoco-direct-steps* 128)
(defparameter *native-method-chunks*
  (list
    ",ros::init,ros::NodeHandle::advertise,ros::NodeHandle::subscribe,ros::NodeHandle::serviceClient,ros::NodeHandle::advertiseService,ros::NodeHandle::getParam,ros::NodeHandle::setParam,ros::Publisher::publish,ros::ServiceClient::call,ros::Time::now,ros::Rate::sleep,ros::spinOnce,actionlib::SimpleActionClient::sendGoal,actionlib::SimpleActionClient::waitForResult,ros::shutdown,ros::Duration::sleep,"
  ))
(defparameter *native-group-chunks*
  (list
    ",roscpp,std_msgs,std_srvs,actionlib_msgs,"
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
