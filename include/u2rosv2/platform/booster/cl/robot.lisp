;; Complete Common Lisp (SBCL) robot bindings, ObservationRecord, DriverEnvelope, and RobotClient for booster.
(unless (find-package :uwrosv2-obs) (load "uwrosv2/platform/booster/observation.lisp" :verbose nil :print nil))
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
           :*booster-mode-damping*
           :*booster-mode-prepare*
           :*booster-mode-walking*
           :*booster-mode-custom*
           :*booster-hand-left*
           :*booster-hand-right*
           :*booster-led-ready*
           :*booster-subtitle-en*
           :booster-loco-mode-cmd :make-booster-loco-mode-cmd :booster-loco-mode-cmd-validate :booster-loco-mode-cmd-encode :booster-loco-mode-cmd-decode
           :booster-low-motor-cmd :make-booster-low-motor-cmd :booster-low-motor-cmd-validate :booster-low-motor-cmd-encode :booster-low-motor-cmd-decode
           :booster-head-hand-aux-cmd :make-booster-head-hand-aux-cmd :booster-head-hand-aux-cmd-validate :booster-head-hand-aux-cmd-encode :booster-head-hand-aux-cmd-decode
           :booster-diag-telemetry :make-booster-diag-telemetry :booster-diag-telemetry-validate :booster-diag-telemetry-encode :booster-diag-telemetry-decode
           :make-booster-loco-mode-client :booster-loco-mode-client-change-locomotion-mode
           :make-booster-low-motor-client :booster-low-motor-client-publish-low-level-motor-cmd
           :make-booster-head-hand-aux-client :booster-head-hand-aux-client-rotate-head-and-control-hand
           :make-booster-diag-telemetry-client :booster-diag-telemetry-client-decode-imu-and-motor-diag
           :*mujoco-submit-bytes* :*mujoco-result-bytes* :*mujoco-status-out-of-range*
           :*mujoco-nq* :*mujoco-nv* :*mujoco-nu* :*mujoco-direct-steps*
           :has-native-method :has-native-group
           :mujoco-admit-target-mrad :mujoco-compute-pd-milli
           :mujoco-encode-driver-submit :mujoco-decode-driver-result
           ))
(in-package :uwrosv2-robot)
(defparameter *extension-module* "uwvm_ros_v2.platform_extension.booster.v1")
(defparameter *default-version* 0)
(defparameter *default-profile-id* 1381128135)
(defparameter *has-profile* t)
(defparameter *has-rt* nil)
(defparameter *profile-count* 3)
(defparameter *wire-type-count* 44)
(defparameter *official-record-count* 44)
(defparameter *official-constant-count* 22)
(defparameter *route-count* 256)
(defparameter *route-sample-count* 16)
(defparameter *feedback-route-count* 77)
(defparameter *command-route-count* 179)
(defparameter *rt-op-count* 0)
(defparameter *native-method-count* 16)
(defparameter *operations*
  '(
    "booster.version" "booster.profile" "booster.wire.decode" "booster.wire.encode"
    "booster.feedback.submit" "booster.feedback.take" "booster.command.submit" "booster.command.result"
  ))
(defparameter *profiles*
  '(
    ("PROFILE_DDS_0_1_0" . 2156572553) ("PROFILE_ROBOCUP_0_0_0" . 3719475107) ("PROFILE_ROS2_0_0_0" . 1381128135)
  ))
(defparameter *wire-types*
  '(
    ("WIRE_TYPE_BOOSTER_INTERFACE_MSG_ODOMETER" . 133884411) ("WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE" . 232456162) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3" . 330273489) ("WIRE_TYPE_BOOSTER_INTERFACE_MSG_ROBOTSTATESMSG" . 921379441)
    ("WIRE_TYPE_STD_MSGS_MSG_HEADER" . 1051438685) ("WIRE_TYPE_BOOSTER_INTERFACE_SRV_AGENTSERVICE_RESPONSE" . 1212298560) ("WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO" . 1264000006) ("WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDCOMMAND" . 1328383740)
    ("WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE" . 1403995258) ("WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2" . 1505041768) ("WIRE_TYPE_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG" . 1539807115) ("WIRE_TYPE_BOOSTER_INTERFACE_MSG_MOTORSTATE" . 1566055396)
    ("WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT" . 1571244019) ("WIRE_TYPE_BOOSTER_INTERFACE_MSG_LOWCMD" . 1574650312) ("WIRE_TYPE_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE" . 1590628540) ("WIRE_TYPE_SENSOR_MSGS_MSG_IMU" . 1719955074)
    ("WIRE_TYPE_BOOSTER_INTERFACE_MSG_MOTORCMD" . 1741710169) ("WIRE_TYPE_BOOSTER_INTERFACE_MSG_BOOSTERAPIRESPMSG" . 1759816953) ("WIRE_TYPE_BOOSTER_INTERFACE_MSG_ROBOTREPLAYTRAJID" . 1794595277) ("WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE" . 1872740098)
    ("WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDACTIONSTATUS" . 1896550415) ("WIRE_TYPE_BOOSTER_INTERFACE_MSG_REMOTECONTROLLERSTATE" . 1912194301) ("WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY" . 1939916691) ("WIRE_TYPE_BOOSTER_INTERFACE_MSG_PRONEBODYCONTROLSTATUS" . 2035415419)
    ("WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST" . 2356305858) ("WIRE_TYPE_BOOSTER_INTERFACE_SRV_AGENTSERVICE_REQUEST" . 2423911084) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE" . 2430634955) ("WIRE_TYPE_BOOSTER_INTERFACE_MSG_BOOSTERAPIREQMSG" . 2625770875)
    ("WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST" . 2728878210) ("WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME" . 2749373673) ("WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE" . 2818941008) ("WIRE_TYPE_BOOSTER_INTERFACE_SRV_RPCSERVICE_REQUEST" . 2949663358)
    ("WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDDDSMSG" . 3202059037) ("WIRE_TYPE_BOOSTER_INTERFACE_MSG_IMUSTATE" . 3345205692) ("WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDPARAM" . 3398891788) ("WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD" . 3512663715)
    ("WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION" . 3542516987) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE" . 3617021779) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM" . 3634546013) ("WIRE_TYPE_BOOSTER_INTERFACE_MSG_LOWSTATE" . 3714408117)
    ("WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED" . 3741478445) ("WIRE_TYPE_BOOSTER_INTERFACE_MSG_SUBTITLE" . 3785134926) ("WIRE_TYPE_BOOSTER_INTERFACE_SRV_RPCSERVICE_RESPONSE" . 3951959874) ("WIRE_TYPE_BOOSTER_INTERFACE_MSG_RAWBYTESMSG" . 4207518768)
  ))
(defparameter *official-constants*
  '(
    ("CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_DOUBLE_CLICK" . 1) ("CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_END" . 1) ("CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_HOLD" . 0) ("CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_START" . 1)
    ("CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_PRESS_DOWN" . 0) ("CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_PRESS_UP" . 1) ("CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_SINGLE_CLICK" . 0) ("CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_TRIPLE_CLICK" . 0)
    ("CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_HAS_FALLEN" . 2) ("CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_FALLING" . 1) ("CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_GETTING_UP" . 3) ("CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_READY" . 0)
    ("CONST_BOOSTER_INTERFACE_MSG_LOWCMD_CMD_TYPE_PARALLEL" . 0) ("CONST_BOOSTER_INTERFACE_MSG_LOWCMD_CMD_TYPE_SERIAL" . 1) ("CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32" . 7) ("CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64" . 8)
    ("CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16" . 3) ("CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32" . 5) ("CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8" . 1) ("CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16" . 4)
    ("CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32" . 6) ("CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8" . 2)
  ))
(defparameter *official-records*
  '(
    "booster_interface/msg/BoosterApiReqMsg" "booster_interface/msg/BoosterApiRespMsg" "booster_interface/msg/ButtonEventMsg" "booster_interface/msg/FallDownState"
    "booster_interface/msg/HandActionStatus" "booster_interface/msg/HandCommand" "booster_interface/msg/HandDdsMsg" "booster_interface/msg/HandParam"
    "booster_interface/msg/ImuState" "booster_interface/msg/LowCmd" "booster_interface/msg/LowState" "booster_interface/msg/MotorCmd"
    "booster_interface/msg/MotorState" "booster_interface/msg/Odometer" "booster_interface/msg/ProneBodyControlStatus" "booster_interface/msg/RawBytesMsg"
    "booster_interface/msg/RemoteControllerState" "booster_interface/msg/RobotReplayTrajID" "booster_interface/msg/RobotStatesMsg" "booster_interface/msg/Subtitle"
    "booster_interface/srv/AgentService_Request" "booster_interface/srv/AgentService_Response" "booster_interface/srv/RpcService_Request" "booster_interface/srv/RpcService_Response"
    "builtin_interfaces/msg/Time" "geometry_msgs/msg/Point" "geometry_msgs/msg/Pose" "geometry_msgs/msg/PoseWithCovariance"
    "geometry_msgs/msg/Quaternion" "geometry_msgs/msg/Transform" "geometry_msgs/msg/TransformStamped" "geometry_msgs/msg/Twist"
    "geometry_msgs/msg/TwistWithCovariance" "geometry_msgs/msg/Vector3" "nav_msgs/msg/Odometry" "sensor_msgs/msg/CameraInfo"
    "sensor_msgs/msg/Image" "sensor_msgs/msg/Imu" "sensor_msgs/msg/JointState" "sensor_msgs/msg/PointCloud2"
    "sensor_msgs/msg/PointField" "sensor_msgs/msg/RegionOfInterest" "std_msgs/msg/Header" "tf2_msgs/msg/TFMessage"
  ))
(defparameter *routes*
  '(
    "/ai_subtitle" "/battery_state" "/booster/audio/bluetooth_events" "/booster/audio/errors"
    "/booster/audio/events" "/booster/audio/progress" "/CameraApiTopic" "/HandEyeCalibApiTopic"
    "/HandEyeCalibApiTopic" "/HandEyeCalibApiTopic" "/LightControlApiTopic" "/HandEyeCalibApiTopic"
    "/HandEyeCalibApiTopic" "/booster_rpc_service" "/booster_rpc_service" "/booster_rpc_service"
  ))
(defparameter *rt-operations*
  '(
  ))
(defparameter *feedback-routes* '(
    "/ai_subtitle" "/battery_state" "/booster/audio/bluetooth_events" "/booster/audio/errors"
    "/booster/audio/events" "/booster/audio/progress"
  ))
(defparameter *command-routes* '(
    "/CameraApiTopic" "/HandEyeCalibApiTopic" "/LightControlApiTopic" "/booster_rpc_service"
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
(defparameter *sample-frame* #(0 1 0 0 0 0 0 0 0 0 128 62 0 0 0 0 0 0 0 0 0 0 192 191 0 0 0 0 0 0 0 0 0 0 28 65 0 0 0 0))
(defparameter *record-fields*
  (list
   (list :rpy 0 1 8 4 nil #(0 0 128 62))
   (list :gyro 1 1 20 4 nil #(0 0 192 191))
   (list :acc 2 1 32 4 nil #(0 0 28 65))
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
      (funcall (robot-client-transport client) "booster.version")
      *default-version*))

(defun robot-profile (client)
  (if (not *has-profile*) 0
      (if (robot-client-transport client)
          (funcall (robot-client-transport client) "booster.profile")
          *default-profile-id*)))

(defun robot-encode-wire (client type-id payload &optional big-endian)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "booster.wire.encode" type-id big-endian (robot-client-memory-index client) payload)
      (values 0 (copy-seq payload))))

(defun robot-decode-wire (client type-id wire &optional rmw-buffer)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "booster.wire.decode" type-id rmw-buffer (robot-client-memory-index client) wire)
      (values 0 (copy-seq wire))))

(defun robot-feedback-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "booster.feedback.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-feedback-take (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "booster.feedback.take" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 #())))

(defun robot-command-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "booster.command.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-command-result (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "booster.command.result" (robot-client-capability client) (robot-client-memory-index client) req)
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

(defparameter *domain-dof* 23)
(defparameter *domain-control-hz* 500)
(defparameter *booster-mode-damping* 0)
(defparameter *booster-mode-prepare* 1)
(defparameter *booster-mode-walking* 2)
(defparameter *booster-mode-custom* 3)
(defparameter *booster-hand-left* 0)
(defparameter *booster-hand-right* 1)
(defparameter *booster-led-ready* 2)
(defparameter *booster-subtitle-en* 1)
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
;; Record BoosterLocoModeCmd: Booster locomotion FSM mode and fall-recovery command
(defstruct booster-loco-mode-cmd (loco-mode-code 2) (prepare-height-mm 680) (gait-enable-bit 1) (recover-trigger-bit 0) (api-token-id 2001))
(defun booster-loco-mode-cmd-validate (r)
  (and (booster-loco-mode-cmd-p r) (let ((v (booster-loco-mode-cmd-loco-mode-code r))) (and (integerp v) (<= 0 v 5))) (let ((v (booster-loco-mode-cmd-prepare-height-mm r))) (and (integerp v) (<= 200 v 900))) (let ((v (booster-loco-mode-cmd-gait-enable-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (booster-loco-mode-cmd-recover-trigger-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (booster-loco-mode-cmd-api-token-id r))) (and (integerp v) (<= 1000 v 9999)))))
(defun booster-loco-mode-cmd-encode (r)
  (when (booster-loco-mode-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464992769)
      (wros-write-i32-le out 4 (booster-loco-mode-cmd-loco-mode-code r))
      (wros-write-i32-le out 8 (booster-loco-mode-cmd-prepare-height-mm r))
      (wros-write-i32-le out 12 (booster-loco-mode-cmd-gait-enable-bit r))
      (wros-write-i32-le out 16 (booster-loco-mode-cmd-recover-trigger-bit r))
      (wros-write-i32-le out 20 (booster-loco-mode-cmd-api-token-id r))
      out)))
(defun booster-loco-mode-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464992769))
    (let ((r (make-booster-loco-mode-cmd :loco-mode-code (wros-read-i32-le b 4) :prepare-height-mm (wros-read-i32-le b 8) :gait-enable-bit (wros-read-i32-le b 12) :recover-trigger-bit (wros-read-i32-le b 16) :api-token-id (wros-read-i32-le b 20))))
      (when (booster-loco-mode-cmd-validate r) r))))
;; Record BoosterLowMotorCmd: 500Hz Booster low-level motor PD+torque command
(defstruct booster-low-motor-cmd (motor-slot-idx 4) (pos-q-mrad 350) (vel-dq-mrad-s 900) (kp-gain-milli 45000) (kd-gain-milli 2500))
(defun booster-low-motor-cmd-validate (r)
  (and (booster-low-motor-cmd-p r) (let ((v (booster-low-motor-cmd-motor-slot-idx r))) (and (integerp v) (<= 0 v 22))) (let ((v (booster-low-motor-cmd-pos-q-mrad r))) (and (integerp v) (<= -3142 v 3142))) (let ((v (booster-low-motor-cmd-vel-dq-mrad-s r))) (and (integerp v) (<= -8000 v 8000))) (let ((v (booster-low-motor-cmd-kp-gain-milli r))) (and (integerp v) (<= 0 v 500000))) (let ((v (booster-low-motor-cmd-kd-gain-milli r))) (and (integerp v) (<= 0 v 50000)))))
(defun booster-low-motor-cmd-encode (r)
  (when (booster-low-motor-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464992770)
      (wros-write-i32-le out 4 (booster-low-motor-cmd-motor-slot-idx r))
      (wros-write-i32-le out 8 (booster-low-motor-cmd-pos-q-mrad r))
      (wros-write-i32-le out 12 (booster-low-motor-cmd-vel-dq-mrad-s r))
      (wros-write-i32-le out 16 (booster-low-motor-cmd-kp-gain-milli r))
      (wros-write-i32-le out 20 (booster-low-motor-cmd-kd-gain-milli r))
      out)))
(defun booster-low-motor-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464992770))
    (let ((r (make-booster-low-motor-cmd :motor-slot-idx (wros-read-i32-le b 4) :pos-q-mrad (wros-read-i32-le b 8) :vel-dq-mrad-s (wros-read-i32-le b 12) :kp-gain-milli (wros-read-i32-le b 16) :kd-gain-milli (wros-read-i32-le b 20))))
      (when (booster-low-motor-cmd-validate r) r))))
;; Record BoosterHeadHandAuxCmd: Booster head pitch/yaw, dexterous hand, and status LED
(defstruct booster-head-hand-aux-cmd (hand-side-code 0) (head-pitch-mrad 150) (head-yaw-mrad -100) (hand-close-permille 500) (led-pattern-code 2))
(defun booster-head-hand-aux-cmd-validate (r)
  (and (booster-head-hand-aux-cmd-p r) (let ((v (booster-head-hand-aux-cmd-hand-side-code r))) (and (integerp v) (<= 0 v 1))) (let ((v (booster-head-hand-aux-cmd-head-pitch-mrad r))) (and (integerp v) (<= -600 v 600))) (let ((v (booster-head-hand-aux-cmd-head-yaw-mrad r))) (and (integerp v) (<= -1200 v 1200))) (let ((v (booster-head-hand-aux-cmd-hand-close-permille r))) (and (integerp v) (<= 0 v 1000))) (let ((v (booster-head-hand-aux-cmd-led-pattern-code r))) (and (integerp v) (<= 0 v 7)))))
(defun booster-head-hand-aux-cmd-encode (r)
  (when (booster-head-hand-aux-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464992771)
      (wros-write-i32-le out 4 (booster-head-hand-aux-cmd-hand-side-code r))
      (wros-write-i32-le out 8 (booster-head-hand-aux-cmd-head-pitch-mrad r))
      (wros-write-i32-le out 12 (booster-head-hand-aux-cmd-head-yaw-mrad r))
      (wros-write-i32-le out 16 (booster-head-hand-aux-cmd-hand-close-permille r))
      (wros-write-i32-le out 20 (booster-head-hand-aux-cmd-led-pattern-code r))
      out)))
(defun booster-head-hand-aux-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464992771))
    (let ((r (make-booster-head-hand-aux-cmd :hand-side-code (wros-read-i32-le b 4) :head-pitch-mrad (wros-read-i32-le b 8) :head-yaw-mrad (wros-read-i32-le b 12) :hand-close-permille (wros-read-i32-le b 16) :led-pattern-code (wros-read-i32-le b 20))))
      (when (booster-head-hand-aux-cmd-validate r) r))))
;; Record BoosterDiagTelemetry: Booster IMU quaternion, odometry, and motor health state
(defstruct booster-diag-telemetry (loco-mode-code 2) (imu-pitch-mrad 12) (body-vx-mm-s 800) (batt-soc-pct 89) (temp-max-mc 41200))
(defun booster-diag-telemetry-validate (r)
  (and (booster-diag-telemetry-p r) (let ((v (booster-diag-telemetry-loco-mode-code r))) (and (integerp v) (<= 0 v 5))) (let ((v (booster-diag-telemetry-imu-pitch-mrad r))) (and (integerp v) (<= -1570 v 1570))) (let ((v (booster-diag-telemetry-body-vx-mm-s r))) (and (integerp v) (<= -2000 v 2500))) (let ((v (booster-diag-telemetry-batt-soc-pct r))) (and (integerp v) (<= 0 v 100))) (let ((v (booster-diag-telemetry-temp-max-mc r))) (and (integerp v) (<= -10000 v 95000)))))
(defun booster-diag-telemetry-encode (r)
  (when (booster-diag-telemetry-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464992772)
      (wros-write-i32-le out 4 (booster-diag-telemetry-loco-mode-code r))
      (wros-write-i32-le out 8 (booster-diag-telemetry-imu-pitch-mrad r))
      (wros-write-i32-le out 12 (booster-diag-telemetry-body-vx-mm-s r))
      (wros-write-i32-le out 16 (booster-diag-telemetry-batt-soc-pct r))
      (wros-write-i32-le out 20 (booster-diag-telemetry-temp-max-mc r))
      out)))
(defun booster-diag-telemetry-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464992772))
    (let ((r (make-booster-diag-telemetry :loco-mode-code (wros-read-i32-le b 4) :imu-pitch-mrad (wros-read-i32-le b 8) :body-vx-mm-s (wros-read-i32-le b 12) :batt-soc-pct (wros-read-i32-le b 16) :temp-max-mc (wros-read-i32-le b 20))))
      (when (booster-diag-telemetry-validate r) r))))
;; Subsystem BoosterLocoModeClient: booster::robot::b1::B1LocoClient::ChangeMode
(defstruct booster-loco-mode-client client (next-seq 1))
(defun booster-loco-mode-client-change-locomotion-mode (s cmd)
  (let ((wire (booster-loco-mode-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (booster-loco-mode-client-next-seq s))) (incf (booster-loco-mode-client-next-seq s)) (robot-submit-command-seq (booster-loco-mode-client-client s) seq wire)))))
;; Subsystem BoosterLowMotorClient: booster_interface::msg::LowCmd
(defstruct booster-low-motor-client client (next-seq 1))
(defun booster-low-motor-client-publish-low-level-motor-cmd (s cmd)
  (let ((wire (booster-low-motor-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (booster-low-motor-client-next-seq s))) (incf (booster-low-motor-client-next-seq s)) (robot-submit-command-seq (booster-low-motor-client-client s) seq wire)))))
;; Subsystem BoosterHeadHandAuxClient: booster::robot::b1::B1LocoClient::RotateHead / ControlDexterousHand
(defstruct booster-head-hand-aux-client client (next-seq 1))
(defun booster-head-hand-aux-client-rotate-head-and-control-hand (s cmd)
  (let ((wire (booster-head-hand-aux-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (booster-head-hand-aux-client-next-seq s))) (incf (booster-head-hand-aux-client-next-seq s)) (robot-submit-command-seq (booster-head-hand-aux-client-client s) seq wire)))))
;; Subsystem BoosterDiagTelemetryClient: booster_interface::msg::ImuState / LowState
(defstruct booster-diag-telemetry-client client (next-seq 1))
(defun booster-diag-telemetry-client-decode-imu-and-motor-diag (s cmd)
  (let ((wire (booster-diag-telemetry-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (booster-diag-telemetry-client-next-seq s))) (incf (booster-diag-telemetry-client-next-seq s)) (robot-submit-feedback-seq (booster-diag-telemetry-client-client s) seq wire)))))
(defparameter *mujoco-submit-bytes* 288)
(defparameter *mujoco-result-bytes* 40)
(defparameter *mujoco-status-out-of-range* 13)
(defparameter *mujoco-nq* 30)
(defparameter *mujoco-nv* 29)
(defparameter *mujoco-nu* 23)
(defparameter *mujoco-direct-steps* 128)
(defparameter *native-method-chunks*
  (list
    ",B1LocoClient::Init,B1LocoClient::ChangeMode,B1LocoClient::Move,B1LocoClient::RotateHead,B1LocoClient::GetMode,B1LocoClient::ControlDexterousHand,B1LocoClient::WaveHand,B1LocoClient::Handshake,B1LocoClient::SwitchHandEndEffectorControlMode,B1LocoClient::SendApiRequest,B1LowClient::Init,B1LowClient::PublishLowCmd,B1LowClient::SubscribeLowState,B1LowClient::SubscribeImu,B1LowClient::SubscribeOdometer,B1AudioClient::SubscribeSubtitle,"
  ))
(defparameter *native-group-chunks*
  (list
    ",booster_interface,booster_robotics_sdk,"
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
