;; Complete Common Lisp (SBCL) robot bindings, ObservationRecord, DriverEnvelope, and RobotClient for nvidia-isaac-ros.
(unless (find-package :uwrosv2-obs) (load "uwrosv2/platform/nvidia-isaac-ros/observation.lisp" :verbose nil :print nil))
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
           :*nitros-graph-unconfigured*
           :*nitros-graph-active*
           :*nitros-gpu-zero-copy*
           :*vslam-tracking-ok*
           :*vslam-tracking-lost*
           :*nvblox-esdf-ready*
           :*apriltag-detector-on*
           :*isaac-ros-success*
           :nitros-graph-config-cmd :make-nitros-graph-config-cmd :nitros-graph-config-cmd-validate :nitros-graph-config-cmd-encode :nitros-graph-config-cmd-decode
           :visual-slam-pose-query-cmd :make-visual-slam-pose-query-cmd :visual-slam-pose-query-cmd-validate :visual-slam-pose-query-cmd-encode :visual-slam-pose-query-cmd-decode
           :nvblox-mesh-slice-cmd :make-nvblox-mesh-slice-cmd :nvblox-mesh-slice-cmd-validate :nvblox-mesh-slice-cmd-encode :nvblox-mesh-slice-cmd-decode
           :nitros-perf-telemetry :make-nitros-perf-telemetry :nitros-perf-telemetry-validate :nitros-perf-telemetry-encode :nitros-perf-telemetry-decode
           :make-nitros-graph-lifecycle-client :nitros-graph-lifecycle-client-activate-nitros-pipeline
           :make-visual-slam-tracking-client :visual-slam-tracking-client-run-visual-slam-reset
           :make-nvblox-reconstruction-client :nvblox-reconstruction-client-update-nvblox-esdf-slice
           :make-nitros-perf-telemetry-client :nitros-perf-telemetry-client-decode-tensor-and-slam-metrics
           :*mujoco-submit-bytes* :*mujoco-result-bytes* :*mujoco-status-out-of-range*
           :*mujoco-nq* :*mujoco-nv* :*mujoco-nu* :*mujoco-direct-steps*
           :has-native-method :has-native-group
           :mujoco-admit-target-mrad :mujoco-compute-pd-milli
           :mujoco-encode-driver-submit :mujoco-decode-driver-result
           ))
(in-package :uwrosv2-robot)
(defparameter *extension-module* "uwvm_ros_v2.platform_extension.nvidia-isaac-ros.v1")
(defparameter *default-version* 196864)
(defparameter *default-profile-id* 3259767355)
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
    "nvidia_isaac_ros.version" "nvidia_isaac_ros.profile" "nvidia_isaac_ros.wire.decode" "nvidia_isaac_ros.wire.encode"
    "nvidia_isaac_ros.feedback.submit" "nvidia_isaac_ros.feedback.take" "nvidia_isaac_ros.command.submit" "nvidia_isaac_ros.command.result"
  ))
(defparameter *profiles*
  '(
    ("PROFILE_ISAAC_ROS_3_1_0" . 3259767355)
  ))
(defparameter *wire-types*
  '(
    ("WIRE_TYPE_ISAAC_ROS_TENSOR_LIST_INTERFACES_TENSORSHAPE" . 1)
  ))
(defparameter *official-constants*
  '(
    ("CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_UNKNOWN" . 0) ("CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_SUCCESS" . 1) ("CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_FAILED" . 2) ("CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_FLOAT32" . 9)
    ("CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_UINT8" . 2) ("CONST_NVBLOX_MSGS_MSG_DISTANCEMAPSLICE_UNKNOWN_COST" . 1000) ("CONST_NVIDIA_ISAAC_ROS_NITROS_NITROS_RANK_DEFAULT" . 2) ("CONST_NVIDIA_ISAAC_ROS_NITROS_NITROS_ZERO_COPY_ENABLED" . 1)
    ("CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_TRACKING_LOST" . 3) ("CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_FLOAT64" . 10) ("CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_INT32" . 5) ("CONST_NVIDIA_ISAAC_ROS_NITROS_NITROS_ZERO_COPY_DISABLED" . 0)
    ("CONST_NVBLOX_MSGS_MSG_DISTANCEMAPSLICE_FREE_COST" . 0)
  ))
(defparameter *official-records*
  '(
    "isaac_ros_tensor_list_interfaces/TensorShape" "isaac_ros_tensor_list_interfaces/msg/TensorShape" "isaac_ros_tensor_list_interfaces/msg/Tensor" "isaac_ros_tensor_list_interfaces/msg/TensorList"
    "isaac_ros_visual_slam_interfaces/msg/VisualSlamStatus" "isaac_ros_visual_slam_interfaces/srv/Reset_Request" "isaac_ros_visual_slam_interfaces/srv/Reset_Response" "isaac_ros_visual_slam_interfaces/srv/SetOdometryPose_Request"
    "isaac_ros_visual_slam_interfaces/srv/SetOdometryPose_Response" "isaac_ros_apriltag_interfaces/msg/AprilTagDetection" "isaac_ros_apriltag_interfaces/msg/AprilTagDetectionArray" "nvblox_msgs/msg/DistanceMapSlice"
    "nvblox_msgs/msg/Mesh" "isaac_ros_visual_slam_interfaces/srv/GetAllPoses_Request" "isaac_ros_visual_slam_interfaces/srv/GetAllPoses_Response" "nvblox_msgs/srv/FilePath_Request"
    "nvblox_msgs/srv/FilePath_Response" "isaac_ros_apriltag_interfaces/msg/AprilTagInfo"
  ))
(defparameter *routes*
  '(
    "/nvidia_isaac_ros/read" "/nvidia_isaac_ros/call" "/nvidia_isaac_ros/publish"
  ))
(defparameter *rt-operations*
  '(
  ))
(defparameter *feedback-routes* '(
    "/nvidia_isaac_ros/read"
  ))
(defparameter *command-routes* '(
    "/nvidia_isaac_ros/call" "/nvidia_isaac_ros/publish"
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
(defparameter *sample-frame* #(0 1 0 0 2 0 0 0 2 0 0 0 0 0 0 0 128 2 0 0))
(defparameter *record-fields*
  (list
   (list :rank 0 0 4 1 nil #(2))
   (list :dims 1 1 16 4 nil #(128 2 0 0))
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
      (funcall (robot-client-transport client) "nvidia_isaac_ros.version")
      *default-version*))

(defun robot-profile (client)
  (if (not *has-profile*) 0
      (if (robot-client-transport client)
          (funcall (robot-client-transport client) "nvidia_isaac_ros.profile")
          *default-profile-id*)))

(defun robot-encode-wire (client type-id payload &optional big-endian)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "nvidia_isaac_ros.wire.encode" type-id big-endian (robot-client-memory-index client) payload)
      (values 0 (copy-seq payload))))

(defun robot-decode-wire (client type-id wire &optional rmw-buffer)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "nvidia_isaac_ros.wire.decode" type-id rmw-buffer (robot-client-memory-index client) wire)
      (values 0 (copy-seq wire))))

(defun robot-feedback-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "nvidia_isaac_ros.feedback.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-feedback-take (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "nvidia_isaac_ros.feedback.take" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 #())))

(defun robot-command-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "nvidia_isaac_ros.command.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-command-result (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "nvidia_isaac_ros.command.result" (robot-client-capability client) (robot-client-memory-index client) req)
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
(defparameter *domain-control-hz* 120)
(defparameter *nitros-graph-unconfigured* 1)
(defparameter *nitros-graph-active* 3)
(defparameter *nitros-gpu-zero-copy* 1)
(defparameter *vslam-tracking-ok* 1)
(defparameter *vslam-tracking-lost* 2)
(defparameter *nvblox-esdf-ready* 1)
(defparameter *apriltag-detector-on* 1)
(defparameter *isaac-ros-success* 0)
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
;; Record NitrosGraphConfigCmd: Isaac ROS NITROS GXF graph node configuration command
(defstruct nitros-graph-config-cmd (graph-state-req 3) (zero-copy-gpu-bit 1) (pool-slots-cnt 32) (cuda-device-idx 0) (fps-target-hz 60))
(defun nitros-graph-config-cmd-validate (r)
  (and (nitros-graph-config-cmd-p r) (let ((v (nitros-graph-config-cmd-graph-state-req r))) (and (integerp v) (<= 1 v 4))) (let ((v (nitros-graph-config-cmd-zero-copy-gpu-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (nitros-graph-config-cmd-pool-slots-cnt r))) (and (integerp v) (<= 4 v 128))) (let ((v (nitros-graph-config-cmd-cuda-device-idx r))) (and (integerp v) (<= 0 v 7))) (let ((v (nitros-graph-config-cmd-fps-target-hz r))) (and (integerp v) (<= 10 v 240)))))
(defun nitros-graph-config-cmd-encode (r)
  (when (nitros-graph-config-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464997377)
      (wros-write-i32-le out 4 (nitros-graph-config-cmd-graph-state-req r))
      (wros-write-i32-le out 8 (nitros-graph-config-cmd-zero-copy-gpu-bit r))
      (wros-write-i32-le out 12 (nitros-graph-config-cmd-pool-slots-cnt r))
      (wros-write-i32-le out 16 (nitros-graph-config-cmd-cuda-device-idx r))
      (wros-write-i32-le out 20 (nitros-graph-config-cmd-fps-target-hz r))
      out)))
(defun nitros-graph-config-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464997377))
    (let ((r (make-nitros-graph-config-cmd :graph-state-req (wros-read-i32-le b 4) :zero-copy-gpu-bit (wros-read-i32-le b 8) :pool-slots-cnt (wros-read-i32-le b 12) :cuda-device-idx (wros-read-i32-le b 16) :fps-target-hz (wros-read-i32-le b 20))))
      (when (nitros-graph-config-cmd-validate r) r))))
;; Record VisualSlamPoseQueryCmd: Isaac ROS cuVSLAM stereo tracking & odometry reset command
(defstruct visual-slam-pose-query-cmd (tracking-op-code 1) (imu-fusion-bit 1) (init-x-mm 0) (init-y-mm 0) (init-yaw-mrad 0))
(defun visual-slam-pose-query-cmd-validate (r)
  (and (visual-slam-pose-query-cmd-p r) (let ((v (visual-slam-pose-query-cmd-tracking-op-code r))) (and (integerp v) (<= 0 v 4))) (let ((v (visual-slam-pose-query-cmd-imu-fusion-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (visual-slam-pose-query-cmd-init-x-mm r))) (and (integerp v) (<= -100000 v 100000))) (let ((v (visual-slam-pose-query-cmd-init-y-mm r))) (and (integerp v) (<= -100000 v 100000))) (let ((v (visual-slam-pose-query-cmd-init-yaw-mrad r))) (and (integerp v) (<= -3142 v 3142)))))
(defun visual-slam-pose-query-cmd-encode (r)
  (when (visual-slam-pose-query-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464997378)
      (wros-write-i32-le out 4 (visual-slam-pose-query-cmd-tracking-op-code r))
      (wros-write-i32-le out 8 (visual-slam-pose-query-cmd-imu-fusion-bit r))
      (wros-write-i32-le out 12 (visual-slam-pose-query-cmd-init-x-mm r))
      (wros-write-i32-le out 16 (visual-slam-pose-query-cmd-init-y-mm r))
      (wros-write-i32-le out 20 (visual-slam-pose-query-cmd-init-yaw-mrad r))
      out)))
(defun visual-slam-pose-query-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464997378))
    (let ((r (make-visual-slam-pose-query-cmd :tracking-op-code (wros-read-i32-le b 4) :imu-fusion-bit (wros-read-i32-le b 8) :init-x-mm (wros-read-i32-le b 12) :init-y-mm (wros-read-i32-le b 16) :init-yaw-mrad (wros-read-i32-le b 20))))
      (when (visual-slam-pose-query-cmd-validate r) r))))
;; Record NvbloxMeshSliceCmd: Isaac ROS nvblox 3D TSDF/ESDF slice update command
(defstruct nvblox-mesh-slice-cmd (esdf-slice-enable 1) (voxel-size-mm 50) (slice-height-mm 450) (clear-radius-mm 8000) (mesh-rate-hz 10))
(defun nvblox-mesh-slice-cmd-validate (r)
  (and (nvblox-mesh-slice-cmd-p r) (let ((v (nvblox-mesh-slice-cmd-esdf-slice-enable r))) (and (integerp v) (<= 0 v 1))) (let ((v (nvblox-mesh-slice-cmd-voxel-size-mm r))) (and (integerp v) (<= 10 v 500))) (let ((v (nvblox-mesh-slice-cmd-slice-height-mm r))) (and (integerp v) (<= -500 v 3000))) (let ((v (nvblox-mesh-slice-cmd-clear-radius-mm r))) (and (integerp v) (<= 500 v 50000))) (let ((v (nvblox-mesh-slice-cmd-mesh-rate-hz r))) (and (integerp v) (<= 1 v 60)))))
(defun nvblox-mesh-slice-cmd-encode (r)
  (when (nvblox-mesh-slice-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464997379)
      (wros-write-i32-le out 4 (nvblox-mesh-slice-cmd-esdf-slice-enable r))
      (wros-write-i32-le out 8 (nvblox-mesh-slice-cmd-voxel-size-mm r))
      (wros-write-i32-le out 12 (nvblox-mesh-slice-cmd-slice-height-mm r))
      (wros-write-i32-le out 16 (nvblox-mesh-slice-cmd-clear-radius-mm r))
      (wros-write-i32-le out 20 (nvblox-mesh-slice-cmd-mesh-rate-hz r))
      out)))
(defun nvblox-mesh-slice-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464997379))
    (let ((r (make-nvblox-mesh-slice-cmd :esdf-slice-enable (wros-read-i32-le b 4) :voxel-size-mm (wros-read-i32-le b 8) :slice-height-mm (wros-read-i32-le b 12) :clear-radius-mm (wros-read-i32-le b 16) :mesh-rate-hz (wros-read-i32-le b 20))))
      (when (nvblox-mesh-slice-cmd-validate r) r))))
;; Record NitrosPerfTelemetry: Isaac ROS TensorShape, VSLAM tracking state, and ESDF telemetry
(defstruct nitros-perf-telemetry (vslam-state-code 1) (tracked-features 420) (tensor-height-px 480) (tensor-width-px 640) (pipeline-lat-us 4800))
(defun nitros-perf-telemetry-validate (r)
  (and (nitros-perf-telemetry-p r) (let ((v (nitros-perf-telemetry-vslam-state-code r))) (and (integerp v) (<= 0 v 4))) (let ((v (nitros-perf-telemetry-tracked-features r))) (and (integerp v) (<= 0 v 8192))) (let ((v (nitros-perf-telemetry-tensor-height-px r))) (and (integerp v) (<= 64 v 4096))) (let ((v (nitros-perf-telemetry-tensor-width-px r))) (and (integerp v) (<= 64 v 4096))) (let ((v (nitros-perf-telemetry-pipeline-lat-us r))) (and (integerp v) (<= 100 v 100000)))))
(defun nitros-perf-telemetry-encode (r)
  (when (nitros-perf-telemetry-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464997380)
      (wros-write-i32-le out 4 (nitros-perf-telemetry-vslam-state-code r))
      (wros-write-i32-le out 8 (nitros-perf-telemetry-tracked-features r))
      (wros-write-i32-le out 12 (nitros-perf-telemetry-tensor-height-px r))
      (wros-write-i32-le out 16 (nitros-perf-telemetry-tensor-width-px r))
      (wros-write-i32-le out 20 (nitros-perf-telemetry-pipeline-lat-us r))
      out)))
(defun nitros-perf-telemetry-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464997380))
    (let ((r (make-nitros-perf-telemetry :vslam-state-code (wros-read-i32-le b 4) :tracked-features (wros-read-i32-le b 8) :tensor-height-px (wros-read-i32-le b 12) :tensor-width-px (wros-read-i32-le b 16) :pipeline-lat-us (wros-read-i32-le b 20))))
      (when (nitros-perf-telemetry-validate r) r))))
;; Subsystem NitrosGraphLifecycleClient: nvidia::isaac_ros::nitros::NitrosNode
(defstruct nitros-graph-lifecycle-client client (next-seq 1))
(defun nitros-graph-lifecycle-client-activate-nitros-pipeline (s cmd)
  (let ((wire (nitros-graph-config-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (nitros-graph-lifecycle-client-next-seq s))) (incf (nitros-graph-lifecycle-client-next-seq s)) (robot-submit-command-seq (nitros-graph-lifecycle-client-client s) seq wire)))))
;; Subsystem VisualSlamTrackingClient: isaac_ros_visual_slam::VisualSlamNode
(defstruct visual-slam-tracking-client client (next-seq 1))
(defun visual-slam-tracking-client-run-visual-slam-reset (s cmd)
  (let ((wire (visual-slam-pose-query-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (visual-slam-tracking-client-next-seq s))) (incf (visual-slam-tracking-client-next-seq s)) (robot-submit-command-seq (visual-slam-tracking-client-client s) seq wire)))))
;; Subsystem NvbloxReconstructionClient: nvblox::NvbloxNode
(defstruct nvblox-reconstruction-client client (next-seq 1))
(defun nvblox-reconstruction-client-update-nvblox-esdf-slice (s cmd)
  (let ((wire (nvblox-mesh-slice-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (nvblox-reconstruction-client-next-seq s))) (incf (nvblox-reconstruction-client-next-seq s)) (robot-submit-command-seq (nvblox-reconstruction-client-client s) seq wire)))))
;; Subsystem NitrosPerfTelemetryClient: isaac_ros_tensor_list_interfaces::msg::TensorShape
(defstruct nitros-perf-telemetry-client client (next-seq 1))
(defun nitros-perf-telemetry-client-decode-tensor-and-slam-metrics (s cmd)
  (let ((wire (nitros-perf-telemetry-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (nitros-perf-telemetry-client-next-seq s))) (incf (nitros-perf-telemetry-client-next-seq s)) (robot-submit-feedback-seq (nitros-perf-telemetry-client-client s) seq wire)))))
(defparameter *mujoco-submit-bytes* 288)
(defparameter *mujoco-result-bytes* 40)
(defparameter *mujoco-status-out-of-range* 13)
(defparameter *mujoco-nq* 7)
(defparameter *mujoco-nv* 7)
(defparameter *mujoco-nu* 7)
(defparameter *mujoco-direct-steps* 128)
(defparameter *native-method-chunks*
  (list
    ",NitrosNode::onConfigure,NitrosNode::onActivate,NitrosNode::registerSupportedType,VisualSlamNode::RegisterImu,VisualSlamNode::SetOdometryPose,VisualSlamNode::CallbackStereoPair,VisualSlamNode::ResetTracker,NvbloxNode::ProcessDepthImage,NvbloxNode::PublishEsdfSlice,NvbloxNode::SavePlyMap,AprilTagNode::DetectTags,TensorRtNode::Infer,NitrosNode::onDeactivate,VisualSlamNode::GetAllPoses,NvbloxNode::ClearMap,AprilTagNode::GetDetections,"
  ))
(defparameter *native-group-chunks*
  (list
    ",isaac_ros_nitros,isaac_ros_visual_slam,nvblox_ros,isaac_ros_tensor_list_interfaces,"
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
