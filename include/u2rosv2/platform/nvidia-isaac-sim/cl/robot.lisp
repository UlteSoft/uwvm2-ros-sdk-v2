;; Complete Common Lisp (SBCL) robot bindings, ObservationRecord, DriverEnvelope, and RobotClient for nvidia-isaac-sim.
(unless (find-package :uwrosv2-obs) (load "uwrosv2/platform/nvidia-isaac-sim/observation.lisp" :verbose nil :print nil))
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
           :*isaac-sim-timeline-stop*
           :*isaac-sim-timeline-play*
           :*isaac-sim-timeline-pause*
           :*isaac-sim-ctrl-position*
           :*isaac-sim-ctrl-velocity*
           :*isaac-sim-sensor-rgbd*
           :*isaac-sim-physx-gpu*
           :*isaac-sim-step-ok*
           :isaac-sim-step-mode-cmd :make-isaac-sim-step-mode-cmd :isaac-sim-step-mode-cmd-validate :isaac-sim-step-mode-cmd-encode :isaac-sim-step-mode-cmd-decode
           :isaac-sim-articulation-cmd :make-isaac-sim-articulation-cmd :isaac-sim-articulation-cmd-validate :isaac-sim-articulation-cmd-encode :isaac-sim-articulation-cmd-decode
           :isaac-sim-sensor-rig-cmd :make-isaac-sim-sensor-rig-cmd :isaac-sim-sensor-rig-cmd-validate :isaac-sim-sensor-rig-cmd-encode :isaac-sim-sensor-rig-cmd-decode
           :isaac-sim-physics-telemetry :make-isaac-sim-physics-telemetry :isaac-sim-physics-telemetry-validate :isaac-sim-physics-telemetry-encode :isaac-sim-physics-telemetry-decode
           :make-isaac-sim-timeline-client :isaac-sim-timeline-client-set-simulation-timeline
           :make-isaac-sim-articulation-client :isaac-sim-articulation-client-command-articulation-joints
           :make-isaac-sim-sensor-capture-client :isaac-sim-sensor-capture-client-configure-rtx-sensor-rig
           :make-isaac-sim-physics-telemetry-client :isaac-sim-physics-telemetry-client-decode-sim-clock-telemetry
           :*mujoco-submit-bytes* :*mujoco-result-bytes* :*mujoco-status-out-of-range*
           :*mujoco-nq* :*mujoco-nv* :*mujoco-nu* :*mujoco-direct-steps*
           :has-native-method :has-native-group
           :mujoco-admit-target-mrad :mujoco-compute-pd-milli
           :mujoco-encode-driver-submit :mujoco-decode-driver-result
           ))
(in-package :uwrosv2-robot)
(defparameter *extension-module* "uwvm_ros_v2.platform_extension.nvidia-isaac-sim.v1")
(defparameter *default-version* 262656)
(defparameter *default-profile-id* 3884460128)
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
    "nvidia_isaac_sim.version" "nvidia_isaac_sim.profile" "nvidia_isaac_sim.wire.decode" "nvidia_isaac_sim.wire.encode"
    "nvidia_isaac_sim.feedback.submit" "nvidia_isaac_sim.feedback.take" "nvidia_isaac_sim.command.submit" "nvidia_isaac_sim.command.result"
  ))
(defparameter *profiles*
  '(
    ("PROFILE_ISAAC_SIM_4_2_0" . 3884460128)
  ))
(defparameter *wire-types*
  '(
    ("WIRE_TYPE_ROSGRAPH_MSGS_CLOCK" . 1)
  ))
(defparameter *official-constants*
  '(
    ("CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_STOPPED" . 0) ("CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_PLAYING" . 1) ("CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_PAUSED" . 2) ("CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_QUITTING" . 3)
    ("CONST_OMNI_ISAAC_ROS2_BRIDGE_PHYSX_GPU_PIPELINE" . 1) ("CONST_OMNI_ISAAC_ROS2_BRIDGE_DEFAULT_PHYSICS_HZ" . 240) ("CONST_OMNI_ISAAC_ROS2_BRIDGE_RTX_LIDAR_ENABLED" . 1) ("CONST_ROSGRAPH_MSGS_MSG_CLOCK_CLOCK_SEC_WIDTH" . 4)
    ("CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_STEPPING" . 4) ("CONST_OMNI_ISAAC_ROS2_BRIDGE_DEFAULT_RENDER_HZ" . 60) ("CONST_OMNI_ISAAC_ROS2_BRIDGE_RTX_CAMERA_ENABLED" . 1) ("CONST_OMNI_ISAAC_ROS2_BRIDGE_ISAAC_HUMANOID_DOF" . 21)
    ("CONST_ROSGRAPH_MSGS_MSG_CLOCK_CLOCK_NSEC_WIDTH" . 4)
  ))
(defparameter *official-records*
  '(
    "rosgraph_msgs/Clock" "Isaac Sim ROS2 Publish Clock / rosgraph_msgs/Clock" "rosgraph_msgs/msg/Clock" "builtin_interfaces/msg/Time"
    "simulation_interfaces/msg/SimulationState" "simulation_interfaces/srv/SetSimulationState_Request" "simulation_interfaces/srv/SetSimulationState_Response" "simulation_interfaces/srv/StepSimulation_Request"
    "simulation_interfaces/srv/StepSimulation_Response" "simulation_interfaces/srv/GetEntityState_Request" "simulation_interfaces/srv/GetEntityState_Response" "sensor_msgs/msg/JointState"
    "sensor_msgs/msg/Image" "sensor_msgs/msg/PointCloud2" "simulation_interfaces/srv/GetSimulationState_Request" "simulation_interfaces/srv/GetSimulationState_Response"
    "simulation_interfaces/srv/ResetSimulation_Request" "simulation_interfaces/srv/ResetSimulation_Response" "rosgraph_msgs/msg/TopicStatistics"
  ))
(defparameter *routes*
  '(
    "/nvidia_isaac_sim/read" "/nvidia_isaac_sim/call" "/nvidia_isaac_sim/publish"
  ))
(defparameter *rt-operations*
  '(
  ))
(defparameter *feedback-routes* '(
    "/nvidia_isaac_sim/read"
  ))
(defparameter *command-routes* '(
    "/nvidia_isaac_sim/call" "/nvidia_isaac_sim/publish"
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
(defparameter *sample-frame* #(0 1 0 0 5 0 0 0 160 172 185 3))
(defparameter *record-fields*
  (list
   (list :clock-sec 0 0 4 4 nil #(5 0 0 0))
   (list :clock-nanosec 1 0 8 4 nil #(160 172 185 3))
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
      (funcall (robot-client-transport client) "nvidia_isaac_sim.version")
      *default-version*))

(defun robot-profile (client)
  (if (not *has-profile*) 0
      (if (robot-client-transport client)
          (funcall (robot-client-transport client) "nvidia_isaac_sim.profile")
          *default-profile-id*)))

(defun robot-encode-wire (client type-id payload &optional big-endian)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "nvidia_isaac_sim.wire.encode" type-id big-endian (robot-client-memory-index client) payload)
      (values 0 (copy-seq payload))))

(defun robot-decode-wire (client type-id wire &optional rmw-buffer)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "nvidia_isaac_sim.wire.decode" type-id rmw-buffer (robot-client-memory-index client) wire)
      (values 0 (copy-seq wire))))

(defun robot-feedback-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "nvidia_isaac_sim.feedback.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-feedback-take (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "nvidia_isaac_sim.feedback.take" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 #())))

(defun robot-command-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "nvidia_isaac_sim.command.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-command-result (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "nvidia_isaac_sim.command.result" (robot-client-capability client) (robot-client-memory-index client) req)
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
(defparameter *domain-control-hz* 240)
(defparameter *isaac-sim-timeline-stop* 0)
(defparameter *isaac-sim-timeline-play* 1)
(defparameter *isaac-sim-timeline-pause* 2)
(defparameter *isaac-sim-ctrl-position* 1)
(defparameter *isaac-sim-ctrl-velocity* 2)
(defparameter *isaac-sim-sensor-rgbd* 1)
(defparameter *isaac-sim-physx-gpu* 1)
(defparameter *isaac-sim-step-ok* 0)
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
;; Record IsaacSimStepModeCmd: Isaac Sim simulation timeline Play/Pause/Step command
(defstruct isaac-sim-step-mode-cmd (timeline-state-code 1) (physx-gpu-bit 1) (physics-dt-us 4166) (substeps-cnt 2) (step-frames-cnt 1))
(defun isaac-sim-step-mode-cmd-validate (r)
  (and (isaac-sim-step-mode-cmd-p r) (let ((v (isaac-sim-step-mode-cmd-timeline-state-code r))) (and (integerp v) (<= 0 v 3))) (let ((v (isaac-sim-step-mode-cmd-physx-gpu-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (isaac-sim-step-mode-cmd-physics-dt-us r))) (and (integerp v) (<= 1000 v 50000))) (let ((v (isaac-sim-step-mode-cmd-substeps-cnt r))) (and (integerp v) (<= 1 v 32))) (let ((v (isaac-sim-step-mode-cmd-step-frames-cnt r))) (and (integerp v) (<= 0 v 1000)))))
(defun isaac-sim-step-mode-cmd-encode (r)
  (when (isaac-sim-step-mode-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464997633)
      (wros-write-i32-le out 4 (isaac-sim-step-mode-cmd-timeline-state-code r))
      (wros-write-i32-le out 8 (isaac-sim-step-mode-cmd-physx-gpu-bit r))
      (wros-write-i32-le out 12 (isaac-sim-step-mode-cmd-physics-dt-us r))
      (wros-write-i32-le out 16 (isaac-sim-step-mode-cmd-substeps-cnt r))
      (wros-write-i32-le out 20 (isaac-sim-step-mode-cmd-step-frames-cnt r))
      out)))
(defun isaac-sim-step-mode-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464997633))
    (let ((r (make-isaac-sim-step-mode-cmd :timeline-state-code (wros-read-i32-le b 4) :physx-gpu-bit (wros-read-i32-le b 8) :physics-dt-us (wros-read-i32-le b 12) :substeps-cnt (wros-read-i32-le b 16) :step-frames-cnt (wros-read-i32-le b 20))))
      (when (isaac-sim-step-mode-cmd-validate r) r))))
;; Record IsaacSimArticulationCmd: Isaac Sim ArticulationRoot joint position/velocity command
(defstruct isaac-sim-articulation-cmd (drive-mode-code 1) (joint-index 3) (target-pos-mrad 785) (target-vel-mrad-s 1200) (max-effort-mnm 25000))
(defun isaac-sim-articulation-cmd-validate (r)
  (and (isaac-sim-articulation-cmd-p r) (let ((v (isaac-sim-articulation-cmd-drive-mode-code r))) (and (integerp v) (<= 1 v 3))) (let ((v (isaac-sim-articulation-cmd-joint-index r))) (and (integerp v) (<= 0 v 31))) (let ((v (isaac-sim-articulation-cmd-target-pos-mrad r))) (and (integerp v) (<= -3142 v 3142))) (let ((v (isaac-sim-articulation-cmd-target-vel-mrad-s r))) (and (integerp v) (<= -8000 v 8000))) (let ((v (isaac-sim-articulation-cmd-max-effort-mnm r))) (and (integerp v) (<= 0 v 200000)))))
(defun isaac-sim-articulation-cmd-encode (r)
  (when (isaac-sim-articulation-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464997634)
      (wros-write-i32-le out 4 (isaac-sim-articulation-cmd-drive-mode-code r))
      (wros-write-i32-le out 8 (isaac-sim-articulation-cmd-joint-index r))
      (wros-write-i32-le out 12 (isaac-sim-articulation-cmd-target-pos-mrad r))
      (wros-write-i32-le out 16 (isaac-sim-articulation-cmd-target-vel-mrad-s r))
      (wros-write-i32-le out 20 (isaac-sim-articulation-cmd-max-effort-mnm r))
      out)))
(defun isaac-sim-articulation-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464997634))
    (let ((r (make-isaac-sim-articulation-cmd :drive-mode-code (wros-read-i32-le b 4) :joint-index (wros-read-i32-le b 8) :target-pos-mrad (wros-read-i32-le b 12) :target-vel-mrad-s (wros-read-i32-le b 16) :max-effort-mnm (wros-read-i32-le b 20))))
      (when (isaac-sim-articulation-cmd-validate r) r))))
;; Record IsaacSimSensorRigCmd: Isaac Sim RTX LiDAR, depth camera, and contact sensor toggle
(defstruct isaac-sim-sensor-rig-cmd (rtx-lidar-enable 1) (rgbd-camera-enable 1) (render-width-px 640) (render-height-px 480) (publish-fps-hz 30))
(defun isaac-sim-sensor-rig-cmd-validate (r)
  (and (isaac-sim-sensor-rig-cmd-p r) (let ((v (isaac-sim-sensor-rig-cmd-rtx-lidar-enable r))) (and (integerp v) (<= 0 v 1))) (let ((v (isaac-sim-sensor-rig-cmd-rgbd-camera-enable r))) (and (integerp v) (<= 0 v 1))) (let ((v (isaac-sim-sensor-rig-cmd-render-width-px r))) (and (integerp v) (<= 64 v 1920))) (let ((v (isaac-sim-sensor-rig-cmd-render-height-px r))) (and (integerp v) (<= 64 v 1080))) (let ((v (isaac-sim-sensor-rig-cmd-publish-fps-hz r))) (and (integerp v) (<= 5 v 120)))))
(defun isaac-sim-sensor-rig-cmd-encode (r)
  (when (isaac-sim-sensor-rig-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464997635)
      (wros-write-i32-le out 4 (isaac-sim-sensor-rig-cmd-rtx-lidar-enable r))
      (wros-write-i32-le out 8 (isaac-sim-sensor-rig-cmd-rgbd-camera-enable r))
      (wros-write-i32-le out 12 (isaac-sim-sensor-rig-cmd-render-width-px r))
      (wros-write-i32-le out 16 (isaac-sim-sensor-rig-cmd-render-height-px r))
      (wros-write-i32-le out 20 (isaac-sim-sensor-rig-cmd-publish-fps-hz r))
      out)))
(defun isaac-sim-sensor-rig-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464997635))
    (let ((r (make-isaac-sim-sensor-rig-cmd :rtx-lidar-enable (wros-read-i32-le b 4) :rgbd-camera-enable (wros-read-i32-le b 8) :render-width-px (wros-read-i32-le b 12) :render-height-px (wros-read-i32-le b 16) :publish-fps-hz (wros-read-i32-le b 20))))
      (when (isaac-sim-sensor-rig-cmd-validate r) r))))
;; Record IsaacSimPhysicsTelemetry: Isaac Sim rosgraph/Clock time and PhysX contact telemetry
(defstruct isaac-sim-physics-telemetry (timeline-state-code 1) (sim-sec 42) (sim-subsec-us 50000) (physx-step-us 1250) (active-contacts 4))
(defun isaac-sim-physics-telemetry-validate (r)
  (and (isaac-sim-physics-telemetry-p r) (let ((v (isaac-sim-physics-telemetry-timeline-state-code r))) (and (integerp v) (<= 0 v 3))) (let ((v (isaac-sim-physics-telemetry-sim-sec r))) (and (integerp v) (<= 0 v 8640000))) (let ((v (isaac-sim-physics-telemetry-sim-subsec-us r))) (and (integerp v) (<= 0 v 999999))) (let ((v (isaac-sim-physics-telemetry-physx-step-us r))) (and (integerp v) (<= 10 v 50000))) (let ((v (isaac-sim-physics-telemetry-active-contacts r))) (and (integerp v) (<= 0 v 10000)))))
(defun isaac-sim-physics-telemetry-encode (r)
  (when (isaac-sim-physics-telemetry-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464997636)
      (wros-write-i32-le out 4 (isaac-sim-physics-telemetry-timeline-state-code r))
      (wros-write-i32-le out 8 (isaac-sim-physics-telemetry-sim-sec r))
      (wros-write-i32-le out 12 (isaac-sim-physics-telemetry-sim-subsec-us r))
      (wros-write-i32-le out 16 (isaac-sim-physics-telemetry-physx-step-us r))
      (wros-write-i32-le out 20 (isaac-sim-physics-telemetry-active-contacts r))
      out)))
(defun isaac-sim-physics-telemetry-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464997636))
    (let ((r (make-isaac-sim-physics-telemetry :timeline-state-code (wros-read-i32-le b 4) :sim-sec (wros-read-i32-le b 8) :sim-subsec-us (wros-read-i32-le b 12) :physx-step-us (wros-read-i32-le b 16) :active-contacts (wros-read-i32-le b 20))))
      (when (isaac-sim-physics-telemetry-validate r) r))))
;; Subsystem IsaacSimTimelineClient: simulation_interfaces::srv::SetSimulationState / StepSimulation
(defstruct isaac-sim-timeline-client client (next-seq 1))
(defun isaac-sim-timeline-client-set-simulation-timeline (s cmd)
  (let ((wire (isaac-sim-step-mode-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (isaac-sim-timeline-client-next-seq s))) (incf (isaac-sim-timeline-client-next-seq s)) (robot-submit-command-seq (isaac-sim-timeline-client-client s) seq wire)))))
;; Subsystem IsaacSimArticulationClient: omni.isaac.ros2_bridge / JointStateCmd
(defstruct isaac-sim-articulation-client client (next-seq 1))
(defun isaac-sim-articulation-client-command-articulation-joints (s cmd)
  (let ((wire (isaac-sim-articulation-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (isaac-sim-articulation-client-next-seq s))) (incf (isaac-sim-articulation-client-next-seq s)) (robot-submit-command-seq (isaac-sim-articulation-client-client s) seq wire)))))
;; Subsystem IsaacSimSensorCaptureClient: omni.isaac.sensor.RtxLidar / Camera
(defstruct isaac-sim-sensor-capture-client client (next-seq 1))
(defun isaac-sim-sensor-capture-client-configure-rtx-sensor-rig (s cmd)
  (let ((wire (isaac-sim-sensor-rig-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (isaac-sim-sensor-capture-client-next-seq s))) (incf (isaac-sim-sensor-capture-client-next-seq s)) (robot-submit-command-seq (isaac-sim-sensor-capture-client-client s) seq wire)))))
;; Subsystem IsaacSimPhysicsTelemetryClient: rosgraph_msgs::msg::Clock
(defstruct isaac-sim-physics-telemetry-client client (next-seq 1))
(defun isaac-sim-physics-telemetry-client-decode-sim-clock-telemetry (s cmd)
  (let ((wire (isaac-sim-physics-telemetry-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (isaac-sim-physics-telemetry-client-next-seq s))) (incf (isaac-sim-physics-telemetry-client-next-seq s)) (robot-submit-feedback-seq (isaac-sim-physics-telemetry-client-client s) seq wire)))))
(defparameter *mujoco-submit-bytes* 288)
(defparameter *mujoco-result-bytes* 40)
(defparameter *mujoco-status-out-of-range* 13)
(defparameter *mujoco-nq* 28)
(defparameter *mujoco-nv* 27)
(defparameter *mujoco-nu* 21)
(defparameter *mujoco-direct-steps* 128)
(defparameter *native-method-chunks*
  (list
    ",SimulationContext::play,SimulationContext::pause,SimulationContext::step,SimulationContext::reset,Articulation::apply_action,Articulation::get_joint_positions,Articulation::get_joint_velocities,Articulation::set_joint_gains,RtxLidar::initialize,RtxLidar::attach_ros2_publisher,Camera::initialize,OmniGraphRos2Clock::publish_sim_time,SimulationContext::stop,Articulation::get_applied_actions,Articulation::set_joint_positions,OmniGraphRos2Clock::reset,"
  ))
(defparameter *native-group-chunks*
  (list
    ",simulation_interfaces,rosgraph_msgs,omni.isaac.ros2_bridge,"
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
