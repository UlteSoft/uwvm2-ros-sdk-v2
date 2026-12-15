;; Complete Common Lisp (SBCL) robot bindings, ObservationRecord, DriverEnvelope, and RobotClient for ros.
(unless (find-package :uwrosv2-obs) (load "uwrosv2/platform/ros/observation.lisp" :verbose nil :print nil))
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
           :*ros-bridge-inactive*
           :*ros-bridge-ros1-to-ros2*
           :*ros-bridge-ros2-to-ros1*
           :*ros-bridge-bidirectional*
           :*ros-qos-reliable*
           :*ros-qos-best-effort*
           :*ros-tf-static*
           :*ros-tf-dynamic*
           :ros-bridge-route-mode-cmd :make-ros-bridge-route-mode-cmd :ros-bridge-route-mode-cmd-validate :ros-bridge-route-mode-cmd-encode :ros-bridge-route-mode-cmd-decode
           :ros-tf2-transform-frame-cmd :make-ros-tf2-transform-frame-cmd :ros-tf2-transform-frame-cmd-validate :ros-tf2-transform-frame-cmd-encode :ros-tf2-transform-frame-cmd-decode
           :ros-relay-topic-cmd :make-ros-relay-topic-cmd :ros-relay-topic-cmd-validate :ros-relay-topic-cmd-encode :ros-relay-topic-cmd-decode
           :ros-bridge-telemetry :make-ros-bridge-telemetry :ros-bridge-telemetry-validate :ros-bridge-telemetry-encode :ros-bridge-telemetry-decode
           :make-ros-bridge-lifecycle-client :ros-bridge-lifecycle-client-configure-bridge-direction
           :make-ros-tf2-transform-client :ros-tf2-transform-client-broadcast-transform-quaternion
           :make-ros-relay-channel-client :ros-relay-channel-client-transcode-and-relay-topic
           :make-ros-bridge-telemetry-client :ros-bridge-telemetry-client-decode-bridge-health
           :*mujoco-submit-bytes* :*mujoco-result-bytes* :*mujoco-status-out-of-range*
           :*mujoco-nq* :*mujoco-nv* :*mujoco-nu* :*mujoco-direct-steps*
           :has-native-method :has-native-group
           :mujoco-admit-target-mrad :mujoco-compute-pd-milli
           :mujoco-encode-driver-submit :mujoco-decode-driver-result
           ))
(in-package :uwrosv2-robot)
(defparameter *extension-module* "uwvm_ros_v2.platform_extension.ros.v1")
(defparameter *default-version* 131072)
(defparameter *default-profile-id* 2483816442)
(defparameter *has-profile* t)
(defparameter *has-rt* nil)
(defparameter *profile-count* 2)
(defparameter *wire-type-count* 1)
(defparameter *official-record-count* 16)
(defparameter *official-constant-count* 13)
(defparameter *route-count* 6)
(defparameter *route-sample-count* 6)
(defparameter *feedback-route-count* 2)
(defparameter *command-route-count* 4)
(defparameter *rt-op-count* 0)
(defparameter *native-method-count* 16)
(defparameter *operations*
  '(
    "ros.version" "ros.profile" "ros.wire.decode" "ros.wire.encode"
    "ros.feedback.submit" "ros.feedback.take" "ros.command.submit" "ros.command.result"
  ))
(defparameter *profiles*
  '(
    ("PROFILE_COMMON_2_0_0" . 2483816442) ("PROFILE_ROS1_1_15_0" . 3097326217)
  ))
(defparameter *wire-types*
  '(
    ("WIRE_TYPE_GEOMETRY_MSGS_QUATERNION" . 1)
  ))
(defparameter *official-constants*
  '(
    ("CONST_ROS1_BRIDGE_BRIDGE_ROS1_TO_ROS2" . 1) ("CONST_ROS1_BRIDGE_BRIDGE_ROS2_TO_ROS1" . 2) ("CONST_ROS1_BRIDGE_BRIDGE_BIDIRECTIONAL" . 3) ("CONST_GEOMETRY_MSGS_MSG_QUATERNION_QUATERNION_BYTES" . 32)
    ("CONST_TF2_ROS_TF_STATIC_TRUE" . 1) ("CONST_TF2_ROS_TF_STATIC_FALSE" . 0) ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_CHARGING" . 1) ("CONST_STD_SRVS_SRV_SETBOOL_SUCCESS_TRUE" . 1)
    ("CONST_GEOMETRY_MSGS_MSG_POSE_POSE_BYTES" . 56) ("CONST_GEOMETRY_MSGS_MSG_TRANSFORM_TRANSFORM_BYTES" . 56) ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_DISCHARGING" . 2) ("CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_FULL" . 4)
    ("CONST_STD_SRVS_SRV_SETBOOL_SUCCESS_FALSE" . 0)
  ))
(defparameter *official-records*
  '(
    "geometry_msgs/Quaternion" "geometry_msgs/msg/Quaternion" "geometry_msgs/msg/Vector3" "geometry_msgs/msg/Point"
    "geometry_msgs/msg/Pose" "geometry_msgs/msg/PoseStamped" "geometry_msgs/msg/Twist" "geometry_msgs/msg/Transform"
    "geometry_msgs/msg/TransformStamped" "geometry_msgs/msg/WrenchStamped" "tf2_msgs/msg/TFMessage" "tf2_msgs/srv/FrameGraph_Request"
    "tf2_msgs/srv/FrameGraph_Response" "sensor_msgs/msg/JointState" "nav_msgs/msg/Odometry" "std_msgs/msg/Header"
  ))
(defparameter *routes*
  '(
    "/ros/read" "/ros/read" "/ros/publish" "/ros/call"
    "/ros/publish" "/ros/call"
  ))
(defparameter *rt-operations*
  '(
  ))
(defparameter *feedback-routes* '(
    "/ros/read"
  ))
(defparameter *command-routes* '(
    "/ros/publish" "/ros/call"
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
(defparameter *sample-frame* #(0 1 0 0 0 0 0 0 0 0 224 63 0 0 0 0 0 0 224 191 0 0 0 0 0 0 224 63 0 0 0 0 0 0 224 63))
(defparameter *record-fields*
  (list
   (list :x 0 0 4 8 nil #(0 0 0 0 0 0 224 63))
   (list :y 1 0 12 8 nil #(0 0 0 0 0 0 224 191))
   (list :z 2 0 20 8 nil #(0 0 0 0 0 0 224 63))
   (list :w 3 0 28 8 nil #(0 0 0 0 0 0 224 63))
  ))

(defun sample-observation ()
  (mapcar (lambda (f) (cons (first f) (copy-seq (seventh f)))) *record-fields*))

(defun decode-observation (data)
  (when (typep data 'sequence)
    (let ((n (length data)) (acc (list (cons :_wire (copy-seq data)))))
      (dolist (f *record-fields* (nreverse acc))
        (let* ((loc (list nil nil)) (v (uwrosv2-obs:project-bytes data n 3 (second f) (third f) loc)))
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
      (funcall (robot-client-transport client) "ros.version")
      *default-version*))

(defun robot-profile (client)
  (if (not *has-profile*) 0
      (if (robot-client-transport client)
          (funcall (robot-client-transport client) "ros.profile")
          *default-profile-id*)))

(defun robot-encode-wire (client type-id payload &optional big-endian)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "ros.wire.encode" type-id big-endian (robot-client-memory-index client) payload)
      (values 0 (copy-seq payload))))

(defun robot-decode-wire (client type-id wire &optional rmw-buffer)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "ros.wire.decode" type-id rmw-buffer (robot-client-memory-index client) wire)
      (values 0 (copy-seq wire))))

(defun robot-feedback-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "ros.feedback.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-feedback-take (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "ros.feedback.take" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 #())))

(defun robot-command-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "ros.command.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-command-result (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "ros.command.result" (robot-client-capability client) (robot-client-memory-index client) req)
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
(defparameter *ros-bridge-inactive* 0)
(defparameter *ros-bridge-ros1-to-ros2* 1)
(defparameter *ros-bridge-ros2-to-ros1* 2)
(defparameter *ros-bridge-bidirectional* 3)
(defparameter *ros-qos-reliable* 1)
(defparameter *ros-qos-best-effort* 2)
(defparameter *ros-tf-static* 1)
(defparameter *ros-tf-dynamic* 0)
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
;; Record RosBridgeRouteModeCmd: Cross-generation ROS1/ROS2 bridge direction & QoS bridging policy
(defstruct ros-bridge-route-mode-cmd (bridge-dir-code 3) (qos-reliability 1) (latch-durability 1) (queue-depth 16) (bridge-channel-id 1))
(defun ros-bridge-route-mode-cmd-validate (r)
  (and (ros-bridge-route-mode-cmd-p r) (let ((v (ros-bridge-route-mode-cmd-bridge-dir-code r))) (and (integerp v) (<= 0 v 3))) (let ((v (ros-bridge-route-mode-cmd-qos-reliability r))) (and (integerp v) (<= 1 v 2))) (let ((v (ros-bridge-route-mode-cmd-latch-durability r))) (and (integerp v) (<= 0 v 2))) (let ((v (ros-bridge-route-mode-cmd-queue-depth r))) (and (integerp v) (<= 1 v 1024))) (let ((v (ros-bridge-route-mode-cmd-bridge-channel-id r))) (and (integerp v) (<= 1 v 4096)))))
(defun ros-bridge-route-mode-cmd-encode (r)
  (when (ros-bridge-route-mode-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464998657)
      (wros-write-i32-le out 4 (ros-bridge-route-mode-cmd-bridge-dir-code r))
      (wros-write-i32-le out 8 (ros-bridge-route-mode-cmd-qos-reliability r))
      (wros-write-i32-le out 12 (ros-bridge-route-mode-cmd-latch-durability r))
      (wros-write-i32-le out 16 (ros-bridge-route-mode-cmd-queue-depth r))
      (wros-write-i32-le out 20 (ros-bridge-route-mode-cmd-bridge-channel-id r))
      out)))
(defun ros-bridge-route-mode-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464998657))
    (let ((r (make-ros-bridge-route-mode-cmd :bridge-dir-code (wros-read-i32-le b 4) :qos-reliability (wros-read-i32-le b 8) :latch-durability (wros-read-i32-le b 12) :queue-depth (wros-read-i32-le b 16) :bridge-channel-id (wros-read-i32-le b 20))))
      (when (ros-bridge-route-mode-cmd-validate r) r))))
;; Record RosTf2TransformFrameCmd: ROS common geometry_msgs/TransformStamped orientation & offset
(defstruct ros-tf2-transform-frame-cmd (tf-static-bit 0) (quat-x-milli 0) (quat-y-milli 0) (quat-z-milli 707) (quat-w-milli 707))
(defun ros-tf2-transform-frame-cmd-validate (r)
  (and (ros-tf2-transform-frame-cmd-p r) (let ((v (ros-tf2-transform-frame-cmd-tf-static-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (ros-tf2-transform-frame-cmd-quat-x-milli r))) (and (integerp v) (<= -1000 v 1000))) (let ((v (ros-tf2-transform-frame-cmd-quat-y-milli r))) (and (integerp v) (<= -1000 v 1000))) (let ((v (ros-tf2-transform-frame-cmd-quat-z-milli r))) (and (integerp v) (<= -1000 v 1000))) (let ((v (ros-tf2-transform-frame-cmd-quat-w-milli r))) (and (integerp v) (<= -1000 v 1000)))))
(defun ros-tf2-transform-frame-cmd-encode (r)
  (when (ros-tf2-transform-frame-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464998658)
      (wros-write-i32-le out 4 (ros-tf2-transform-frame-cmd-tf-static-bit r))
      (wros-write-i32-le out 8 (ros-tf2-transform-frame-cmd-quat-x-milli r))
      (wros-write-i32-le out 12 (ros-tf2-transform-frame-cmd-quat-y-milli r))
      (wros-write-i32-le out 16 (ros-tf2-transform-frame-cmd-quat-z-milli r))
      (wros-write-i32-le out 20 (ros-tf2-transform-frame-cmd-quat-w-milli r))
      out)))
(defun ros-tf2-transform-frame-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464998658))
    (let ((r (make-ros-tf2-transform-frame-cmd :tf-static-bit (wros-read-i32-le b 4) :quat-x-milli (wros-read-i32-le b 8) :quat-y-milli (wros-read-i32-le b 12) :quat-z-milli (wros-read-i32-le b 16) :quat-w-milli (wros-read-i32-le b 20))))
      (when (ros-tf2-transform-frame-cmd-validate r) r))))
;; Record RosRelayTopicCmd: ROS common topic relay & cross-wire CDR/ROS1 transcode rule
(defstruct ros-relay-topic-cmd (topic-hash-mod 1042) (payload-cap-bytes 512) (big-endian-bit 0) (rmw-wrap-bit 1) (throttle-hz 50))
(defun ros-relay-topic-cmd-validate (r)
  (and (ros-relay-topic-cmd-p r) (let ((v (ros-relay-topic-cmd-topic-hash-mod r))) (and (integerp v) (<= 1 v 999999))) (let ((v (ros-relay-topic-cmd-payload-cap-bytes r))) (and (integerp v) (<= 8 v 65536))) (let ((v (ros-relay-topic-cmd-big-endian-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (ros-relay-topic-cmd-rmw-wrap-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (ros-relay-topic-cmd-throttle-hz r))) (and (integerp v) (<= 1 v 1000)))))
(defun ros-relay-topic-cmd-encode (r)
  (when (ros-relay-topic-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464998659)
      (wros-write-i32-le out 4 (ros-relay-topic-cmd-topic-hash-mod r))
      (wros-write-i32-le out 8 (ros-relay-topic-cmd-payload-cap-bytes r))
      (wros-write-i32-le out 12 (ros-relay-topic-cmd-big-endian-bit r))
      (wros-write-i32-le out 16 (ros-relay-topic-cmd-rmw-wrap-bit r))
      (wros-write-i32-le out 20 (ros-relay-topic-cmd-throttle-hz r))
      out)))
(defun ros-relay-topic-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464998659))
    (let ((r (make-ros-relay-topic-cmd :topic-hash-mod (wros-read-i32-le b 4) :payload-cap-bytes (wros-read-i32-le b 8) :big-endian-bit (wros-read-i32-le b 12) :rmw-wrap-bit (wros-read-i32-le b 16) :throttle-hz (wros-read-i32-le b 20))))
      (when (ros-relay-topic-cmd-validate r) r))))
;; Record RosBridgeTelemetry: ROS bridge bridged message counter, drop count, and TF lag telemetry
(defstruct ros-bridge-telemetry (bridge-dir-code 3) (tx-msg-count 1024) (drop-count 0) (transcode-lat-us 18) (clock-skew-us 4))
(defun ros-bridge-telemetry-validate (r)
  (and (ros-bridge-telemetry-p r) (let ((v (ros-bridge-telemetry-bridge-dir-code r))) (and (integerp v) (<= 0 v 3))) (let ((v (ros-bridge-telemetry-tx-msg-count r))) (and (integerp v) (<= 0 v 10000000))) (let ((v (ros-bridge-telemetry-drop-count r))) (and (integerp v) (<= 0 v 100000))) (let ((v (ros-bridge-telemetry-transcode-lat-us r))) (and (integerp v) (<= 1 v 50000))) (let ((v (ros-bridge-telemetry-clock-skew-us r))) (and (integerp v) (<= -100000 v 100000)))))
(defun ros-bridge-telemetry-encode (r)
  (when (ros-bridge-telemetry-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464998660)
      (wros-write-i32-le out 4 (ros-bridge-telemetry-bridge-dir-code r))
      (wros-write-i32-le out 8 (ros-bridge-telemetry-tx-msg-count r))
      (wros-write-i32-le out 12 (ros-bridge-telemetry-drop-count r))
      (wros-write-i32-le out 16 (ros-bridge-telemetry-transcode-lat-us r))
      (wros-write-i32-le out 20 (ros-bridge-telemetry-clock-skew-us r))
      out)))
(defun ros-bridge-telemetry-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464998660))
    (let ((r (make-ros-bridge-telemetry :bridge-dir-code (wros-read-i32-le b 4) :tx-msg-count (wros-read-i32-le b 8) :drop-count (wros-read-i32-le b 12) :transcode-lat-us (wros-read-i32-le b 16) :clock-skew-us (wros-read-i32-le b 20))))
      (when (ros-bridge-telemetry-validate r) r))))
;; Subsystem RosBridgeLifecycleClient: ros1_bridge::DynamicBridgeFactory
(defstruct ros-bridge-lifecycle-client client (next-seq 1))
(defun ros-bridge-lifecycle-client-configure-bridge-direction (s cmd)
  (let ((wire (ros-bridge-route-mode-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (ros-bridge-lifecycle-client-next-seq s))) (incf (ros-bridge-lifecycle-client-next-seq s)) (robot-submit-command-seq (ros-bridge-lifecycle-client-client s) seq wire)))))
;; Subsystem RosTf2TransformClient: tf2_ros::TransformBroadcaster / geometry_msgs::Quaternion
(defstruct ros-tf2-transform-client client (next-seq 1))
(defun ros-tf2-transform-client-broadcast-transform-quaternion (s cmd)
  (let ((wire (ros-tf2-transform-frame-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (ros-tf2-transform-client-next-seq s))) (incf (ros-tf2-transform-client-next-seq s)) (robot-submit-command-seq (ros-tf2-transform-client-client s) seq wire)))))
;; Subsystem RosRelayChannelClient: topic_tools::Relay / ros1_bridge::Convert
(defstruct ros-relay-channel-client client (next-seq 1))
(defun ros-relay-channel-client-transcode-and-relay-topic (s cmd)
  (let ((wire (ros-relay-topic-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (ros-relay-channel-client-next-seq s))) (incf (ros-relay-channel-client-next-seq s)) (robot-submit-command-seq (ros-relay-channel-client-client s) seq wire)))))
;; Subsystem RosBridgeTelemetryClient: tf2_msgs::TFMessage / BridgeMetrics
(defstruct ros-bridge-telemetry-client client (next-seq 1))
(defun ros-bridge-telemetry-client-decode-bridge-health (s cmd)
  (let ((wire (ros-bridge-telemetry-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (ros-bridge-telemetry-client-next-seq s))) (incf (ros-bridge-telemetry-client-next-seq s)) (robot-submit-feedback-seq (ros-bridge-telemetry-client-client s) seq wire)))))
(defparameter *mujoco-submit-bytes* 288)
(defparameter *mujoco-result-bytes* 40)
(defparameter *mujoco-status-out-of-range* 13)
(defparameter *mujoco-nq* 7)
(defparameter *mujoco-nv* 7)
(defparameter *mujoco-nu* 7)
(defparameter *mujoco-direct-steps* 128)
(defparameter *native-method-chunks*
  (list
    ",BridgeFactory::create_bridge,BridgeFactory::convert_ros1_to_ros2,BridgeFactory::convert_ros2_to_ros1,TransformBroadcaster::sendTransform,StaticTransformBroadcaster::sendTransform,BufferCore::lookupTransform,Quaternion::normalize,Quaternion::toMatrix,Header::stampNow,Header::setFrameId,Odometry::getPose,BridgeStats::getDroppedCount,BufferCore::canTransform,TransformBroadcaster::sendTransforms,Quaternion::fromRPY,BridgeFactory::destroy_bridge,"
  ))
(defparameter *native-group-chunks*
  (list
    ",geometry_msgs,tf2_msgs,sensor_msgs,ros1_bridge,"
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
