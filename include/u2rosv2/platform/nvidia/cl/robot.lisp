;; Complete Common Lisp (SBCL) robot bindings, ObservationRecord, DriverEnvelope, and RobotClient for nvidia.
(unless (find-package :uwrosv2-obs) (load "uwrosv2/platform/nvidia/observation.lisp" :verbose nil :print nil))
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
           :*nova-state-unconfigured*
           :*nova-state-active*
           :*nova-nav-teleop*
           :*nova-nav-autonomous*
           :*nova-hawk-sync-on*
           :*nova-lidar-xt32*
           :*nova-correlate-ok*
           :*nova-fault-none*
           :nova-lifecycle-mode-cmd :make-nova-lifecycle-mode-cmd :nova-lifecycle-mode-cmd-validate :nova-lifecycle-mode-cmd-encode :nova-lifecycle-mode-cmd-decode
           :nova-chassis-nav-cmd :make-nova-chassis-nav-cmd :nova-chassis-nav-cmd-validate :nova-chassis-nav-cmd-encode :nova-chassis-nav-cmd-decode
           :nova-sensor-sync-cmd :make-nova-sensor-sync-cmd :nova-sensor-sync-cmd-validate :nova-sensor-sync-cmd-encode :nova-sensor-sync-cmd-decode
           :nova-health-telemetry :make-nova-health-telemetry :nova-health-telemetry-validate :nova-health-telemetry-encode :nova-health-telemetry-decode
           :make-nova-system-lifecycle-client :nova-system-lifecycle-client-activate-nova-manager
           :make-nova-odometry-nav-client :nova-odometry-nav-client-send-carter-twist-command
           :make-nova-hawk-sensor-sync-client :nova-hawk-sensor-sync-client-configure-hawk-ptp-sync
           :make-nova-health-telemetry-client :nova-health-telemetry-client-decode-encoder-ticks
           :*mujoco-submit-bytes* :*mujoco-result-bytes* :*mujoco-status-out-of-range*
           :*mujoco-nq* :*mujoco-nv* :*mujoco-nu* :*mujoco-direct-steps*
           :has-native-method :has-native-group
           :mujoco-admit-target-mrad :mujoco-compute-pd-milli
           :mujoco-encode-driver-submit :mujoco-decode-driver-result
           ))
(in-package :uwrosv2-robot)
(defparameter *extension-module* "uwvm_ros_v2.platform_extension.nvidia.v1")
(defparameter *default-version* 196864)
(defparameter *default-profile-id* 4155559655)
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
    "nvidia.version" "nvidia.profile" "nvidia.wire.decode" "nvidia.wire.encode"
    "nvidia.feedback.submit" "nvidia.feedback.take" "nvidia.command.submit" "nvidia.command.result"
  ))
(defparameter *profiles*
  '(
    ("PROFILE_ISAAC_NOVA_3_1_0" . 4155559655)
  ))
(defparameter *wire-types*
  '(
    ("WIRE_TYPE_ISAAC_ROS_NOVA_INTERFACES_ENCODERTICKS" . 1)
  ))
(defparameter *official-constants*
  '(
    ("CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_CORRELATEDTIMESTAMP_SYNC_PTP_LOCKED" . 1) ("CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_CORRELATEDTIMESTAMP_SYNC_PHC_READY" . 2) ("CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_ENCODERTICKS_WHEEL_LEFT" . 0) ("CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_ENCODERTICKS_WHEEL_RIGHT" . 1)
    ("CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_NOVADIAGNOSTICS_ORIN_NOMINAL" . 0) ("CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_NOVADIAGNOSTICS_ORIN_THERMAL_WARN" . 1) ("CONST_NAV2_CONTROLLER_NAV_CMD_AUTONOMOUS" . 2) ("CONST_ISAAC_ROS_SEGWAY_RMP_RMP_ENABLE_MOTORS" . 1)
    ("CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_NOVADIAGNOSTICS_ORIN_THERMAL_CRIT" . 2) ("CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_CORRELATEDTIMESTAMP_SYNC_HOLDOVER" . 3) ("CONST_ISAAC_ROS_SEGWAY_RMP_RMP_DISABLE_MOTORS" . 0) ("CONST_NAV2_CONTROLLER_NAV_CMD_TELEOP" . 1)
    ("CONST_ISAAC_ROS_NOVA_NOVA_CARTER_DOF" . 2)
  ))
(defparameter *official-records*
  '(
    "isaac_ros_nova_interfaces/EncoderTicks" "isaac_ros_nova_interfaces/msg/EncoderTicks" "isaac_ros_nova_interfaces/msg/CorrelatedTimestamp" "isaac_ros_nova_interfaces/msg/NovaDiagnostics"
    "sensor_msgs/msg/JointState" "sensor_msgs/msg/Imu" "sensor_msgs/msg/BatteryState" "nav_msgs/msg/Odometry"
    "geometry_msgs/msg/Twist" "geometry_msgs/msg/TwistStamped" "diagnostic_msgs/msg/DiagnosticArray" "std_srvs/srv/SetBool_Request"
    "std_srvs/srv/SetBool_Response" "isaac_ros_nova_interfaces/msg/NovaStatus" "isaac_ros_segway_rmp/msg/SegwayStatus" "isaac_ros_segway_rmp/srv/ResetIntegrator_Request"
    "isaac_ros_segway_rmp/srv/ResetIntegrator_Response" "sensor_msgs/msg/LaserScan" "nav_msgs/msg/Path"
  ))
(defparameter *routes*
  '(
    "/nvidia/read" "/nvidia/call" "/nvidia/publish"
  ))
(defparameter *rt-operations*
  '(
  ))
(defparameter *feedback-routes* '(
    "/nvidia/read"
  ))
(defparameter *command-routes* '(
    "/nvidia/call" "/nvidia/publish"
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
(defparameter *sample-frame* #(0 1 0 0 0 0 0 0 0 0 0 0 6 0 0 0 102 114 97 109 101 0 0 0 120 86 52 18 177 203 116 0 0 0 0 0 5 0 0 0 1 0 0 0))
(defparameter *record-fields*
  (list
   (list :left-ticks 3 0 24 4 nil #(120 86 52 18))
   (list :right-ticks 4 0 28 4 nil #(177 203 116 0))
   (list :encoder-timestamp 5 0 36 8 nil #(5 0 0 0 1 0 0 0))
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
      (funcall (robot-client-transport client) "nvidia.version")
      *default-version*))

(defun robot-profile (client)
  (if (not *has-profile*) 0
      (if (robot-client-transport client)
          (funcall (robot-client-transport client) "nvidia.profile")
          *default-profile-id*)))

(defun robot-encode-wire (client type-id payload &optional big-endian)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "nvidia.wire.encode" type-id big-endian (robot-client-memory-index client) payload)
      (values 0 (copy-seq payload))))

(defun robot-decode-wire (client type-id wire &optional rmw-buffer)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "nvidia.wire.decode" type-id rmw-buffer (robot-client-memory-index client) wire)
      (values 0 (copy-seq wire))))

(defun robot-feedback-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "nvidia.feedback.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-feedback-take (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "nvidia.feedback.take" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 #())))

(defun robot-command-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "nvidia.command.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-command-result (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "nvidia.command.result" (robot-client-capability client) (robot-client-memory-index client) req)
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

(defparameter *domain-dof* 4)
(defparameter *domain-control-hz* 100)
(defparameter *nova-state-unconfigured* 1)
(defparameter *nova-state-active* 3)
(defparameter *nova-nav-teleop* 1)
(defparameter *nova-nav-autonomous* 2)
(defparameter *nova-hawk-sync-on* 1)
(defparameter *nova-lidar-xt32* 2)
(defparameter *nova-correlate-ok* 0)
(defparameter *nova-fault-none* 0)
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
;; Record NovaLifecycleModeCmd: Nova Orin platform lifecycle & Segway RMP power enable
(defstruct nova-lifecycle-mode-cmd (lifecycle-req-code 3) (nav-mode-code 2) (rmp-drive-enable 1) (sensor-rig-mask 15) (watchdog-ms 200))
(defun nova-lifecycle-mode-cmd-validate (r)
  (and (nova-lifecycle-mode-cmd-p r) (let ((v (nova-lifecycle-mode-cmd-lifecycle-req-code r))) (and (integerp v) (<= 1 v 4))) (let ((v (nova-lifecycle-mode-cmd-nav-mode-code r))) (and (integerp v) (<= 0 v 3))) (let ((v (nova-lifecycle-mode-cmd-rmp-drive-enable r))) (and (integerp v) (<= 0 v 1))) (let ((v (nova-lifecycle-mode-cmd-sensor-rig-mask r))) (and (integerp v) (<= 0 v 63))) (let ((v (nova-lifecycle-mode-cmd-watchdog-ms r))) (and (integerp v) (<= 20 v 5000)))))
(defun nova-lifecycle-mode-cmd-encode (r)
  (when (nova-lifecycle-mode-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464996865)
      (wros-write-i32-le out 4 (nova-lifecycle-mode-cmd-lifecycle-req-code r))
      (wros-write-i32-le out 8 (nova-lifecycle-mode-cmd-nav-mode-code r))
      (wros-write-i32-le out 12 (nova-lifecycle-mode-cmd-rmp-drive-enable r))
      (wros-write-i32-le out 16 (nova-lifecycle-mode-cmd-sensor-rig-mask r))
      (wros-write-i32-le out 20 (nova-lifecycle-mode-cmd-watchdog-ms r))
      out)))
(defun nova-lifecycle-mode-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464996865))
    (let ((r (make-nova-lifecycle-mode-cmd :lifecycle-req-code (wros-read-i32-le b 4) :nav-mode-code (wros-read-i32-le b 8) :rmp-drive-enable (wros-read-i32-le b 12) :sensor-rig-mask (wros-read-i32-le b 16) :watchdog-ms (wros-read-i32-le b 20))))
      (when (nova-lifecycle-mode-cmd-validate r) r))))
;; Record NovaChassisNavCmd: Nova Carter SE2 navigation velocity command
(defstruct nova-chassis-nav-cmd (cmd-priority-code 2) (vx-mm-s 1100) (vy-mm-s 0) (wz-mrad-s 350) (wheel-limit-rpm 180))
(defun nova-chassis-nav-cmd-validate (r)
  (and (nova-chassis-nav-cmd-p r) (let ((v (nova-chassis-nav-cmd-cmd-priority-code r))) (and (integerp v) (<= 0 v 4))) (let ((v (nova-chassis-nav-cmd-vx-mm-s r))) (and (integerp v) (<= -2000 v 2000))) (let ((v (nova-chassis-nav-cmd-vy-mm-s r))) (and (integerp v) (<= -500 v 500))) (let ((v (nova-chassis-nav-cmd-wz-mrad-s r))) (and (integerp v) (<= -2500 v 2500))) (let ((v (nova-chassis-nav-cmd-wheel-limit-rpm r))) (and (integerp v) (<= 10 v 400)))))
(defun nova-chassis-nav-cmd-encode (r)
  (when (nova-chassis-nav-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464996866)
      (wros-write-i32-le out 4 (nova-chassis-nav-cmd-cmd-priority-code r))
      (wros-write-i32-le out 8 (nova-chassis-nav-cmd-vx-mm-s r))
      (wros-write-i32-le out 12 (nova-chassis-nav-cmd-vy-mm-s r))
      (wros-write-i32-le out 16 (nova-chassis-nav-cmd-wz-mrad-s r))
      (wros-write-i32-le out 20 (nova-chassis-nav-cmd-wheel-limit-rpm r))
      out)))
(defun nova-chassis-nav-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464996866))
    (let ((r (make-nova-chassis-nav-cmd :cmd-priority-code (wros-read-i32-le b 4) :vx-mm-s (wros-read-i32-le b 8) :vy-mm-s (wros-read-i32-le b 12) :wz-mrad-s (wros-read-i32-le b 16) :wheel-limit-rpm (wros-read-i32-le b 20))))
      (when (nova-chassis-nav-cmd-validate r) r))))
;; Record NovaSensorSyncCmd: Nova Hawk stereo camera / Hesai LiDAR PTP trigger configuration
(defstruct nova-sensor-sync-cmd (sync-enable-bit 1) (hawk-fps-hz 30) (lidar-hz 10) (ptp-offset-us 12) (exposure-us 8500))
(defun nova-sensor-sync-cmd-validate (r)
  (and (nova-sensor-sync-cmd-p r) (let ((v (nova-sensor-sync-cmd-sync-enable-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (nova-sensor-sync-cmd-hawk-fps-hz r))) (and (integerp v) (<= 10 v 60))) (let ((v (nova-sensor-sync-cmd-lidar-hz r))) (and (integerp v) (<= 5 v 20))) (let ((v (nova-sensor-sync-cmd-ptp-offset-us r))) (and (integerp v) (<= -1000 v 1000))) (let ((v (nova-sensor-sync-cmd-exposure-us r))) (and (integerp v) (<= 100 v 30000)))))
(defun nova-sensor-sync-cmd-encode (r)
  (when (nova-sensor-sync-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464996867)
      (wros-write-i32-le out 4 (nova-sensor-sync-cmd-sync-enable-bit r))
      (wros-write-i32-le out 8 (nova-sensor-sync-cmd-hawk-fps-hz r))
      (wros-write-i32-le out 12 (nova-sensor-sync-cmd-lidar-hz r))
      (wros-write-i32-le out 16 (nova-sensor-sync-cmd-ptp-offset-us r))
      (wros-write-i32-le out 20 (nova-sensor-sync-cmd-exposure-us r))
      out)))
(defun nova-sensor-sync-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464996867))
    (let ((r (make-nova-sensor-sync-cmd :sync-enable-bit (wros-read-i32-le b 4) :hawk-fps-hz (wros-read-i32-le b 8) :lidar-hz (wros-read-i32-le b 12) :ptp-offset-us (wros-read-i32-le b 16) :exposure-us (wros-read-i32-le b 20))))
      (when (nova-sensor-sync-cmd-validate r) r))))
;; Record NovaHealthTelemetry: Nova EncoderTicks, correlated timestamp, and Orin thermal health
(defstruct nova-health-telemetry (platform-state-code 3) (left-ticks-delta 2048) (right-ticks-delta 2052) (correlate-err-us 45) (orin-temp-mc 54200))
(defun nova-health-telemetry-validate (r)
  (and (nova-health-telemetry-p r) (let ((v (nova-health-telemetry-platform-state-code r))) (and (integerp v) (<= 1 v 4))) (let ((v (nova-health-telemetry-left-ticks-delta r))) (and (integerp v) (<= -100000 v 100000))) (let ((v (nova-health-telemetry-right-ticks-delta r))) (and (integerp v) (<= -100000 v 100000))) (let ((v (nova-health-telemetry-correlate-err-us r))) (and (integerp v) (<= 0 v 5000))) (let ((v (nova-health-telemetry-orin-temp-mc r))) (and (integerp v) (<= 0 v 95000)))))
(defun nova-health-telemetry-encode (r)
  (when (nova-health-telemetry-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464996868)
      (wros-write-i32-le out 4 (nova-health-telemetry-platform-state-code r))
      (wros-write-i32-le out 8 (nova-health-telemetry-left-ticks-delta r))
      (wros-write-i32-le out 12 (nova-health-telemetry-right-ticks-delta r))
      (wros-write-i32-le out 16 (nova-health-telemetry-correlate-err-us r))
      (wros-write-i32-le out 20 (nova-health-telemetry-orin-temp-mc r))
      out)))
(defun nova-health-telemetry-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464996868))
    (let ((r (make-nova-health-telemetry :platform-state-code (wros-read-i32-le b 4) :left-ticks-delta (wros-read-i32-le b 8) :right-ticks-delta (wros-read-i32-le b 12) :correlate-err-us (wros-read-i32-le b 16) :orin-temp-mc (wros-read-i32-le b 20))))
      (when (nova-health-telemetry-validate r) r))))
;; Subsystem NovaSystemLifecycleClient: nova_preflight_checker / isaac_ros_nova
(defstruct nova-system-lifecycle-client client (next-seq 1))
(defun nova-system-lifecycle-client-activate-nova-manager (s cmd)
  (let ((wire (nova-lifecycle-mode-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (nova-system-lifecycle-client-next-seq s))) (incf (nova-system-lifecycle-client-next-seq s)) (robot-submit-command-seq (nova-system-lifecycle-client-client s) seq wire)))))
;; Subsystem NovaOdometryNavClient: isaac_ros_segway_rmp / nav2_controller
(defstruct nova-odometry-nav-client client (next-seq 1))
(defun nova-odometry-nav-client-send-carter-twist-command (s cmd)
  (let ((wire (nova-chassis-nav-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (nova-odometry-nav-client-next-seq s))) (incf (nova-odometry-nav-client-next-seq s)) (robot-submit-command-seq (nova-odometry-nav-client-client s) seq wire)))))
;; Subsystem NovaHawkSensorSyncClient: isaac_ros_nova::CorrelatedTimestampDriver
(defstruct nova-hawk-sensor-sync-client client (next-seq 1))
(defun nova-hawk-sensor-sync-client-configure-hawk-ptp-sync (s cmd)
  (let ((wire (nova-sensor-sync-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (nova-hawk-sensor-sync-client-next-seq s))) (incf (nova-hawk-sensor-sync-client-next-seq s)) (robot-submit-command-seq (nova-hawk-sensor-sync-client-client s) seq wire)))))
;; Subsystem NovaHealthTelemetryClient: isaac_ros_nova_interfaces::msg::EncoderTicks
(defstruct nova-health-telemetry-client client (next-seq 1))
(defun nova-health-telemetry-client-decode-encoder-ticks (s cmd)
  (let ((wire (nova-health-telemetry-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (nova-health-telemetry-client-next-seq s))) (incf (nova-health-telemetry-client-next-seq s)) (robot-submit-feedback-seq (nova-health-telemetry-client-client s) seq wire)))))
(defparameter *mujoco-submit-bytes* 288)
(defparameter *mujoco-result-bytes* 40)
(defparameter *mujoco-status-out-of-range* 13)
(defparameter *mujoco-nq* 15)
(defparameter *mujoco-nv* 14)
(defparameter *mujoco-nu* 8)
(defparameter *mujoco-direct-steps* 128)
(defparameter *native-method-chunks*
  (list
    ",NovaNode::OnConfigure,NovaNode::OnActivate,CorrelatedTimestampDriver::Publish,EncoderTicksNode::PublishTicks,HawkDriverNode::StartStream,LidarDriverNode::StartScan,SegwayRmpNode::SendCmdVel,SegwayRmpNode::GetOdometry,SegwayRmpNode::GetBatteryState,NovaPreflightChecker::RunAll,NovaDiagAggregator::Collect,PtpClockSync::CheckOffset,NovaNode::OnDeactivate,SegwayRmpNode::ResetOdometry,CorrelatedTimestampDriver::Sync,PtpClockSync::GetClockState,"
  ))
(defparameter *native-group-chunks*
  (list
    ",isaac_ros_nova_interfaces,isaac_ros_nova,isaac_ros_segway_rmp,"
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
