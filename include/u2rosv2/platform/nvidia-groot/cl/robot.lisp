;; Complete Common Lisp (SBCL) robot bindings, ObservationRecord, DriverEnvelope, and RobotClient for nvidia-groot.
(unless (find-package :uwrosv2-obs) (load "uwrosv2/platform/nvidia-groot/observation.lisp" :verbose nil :print nil))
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
           :*groot-policy-idle*
           :*groot-policy-warmup*
           :*groot-policy-infer*
           :*groot-embodiment-gr1*
           :*groot-embodiment-franka*
           :*groot-diffusion-steps-4*
           :*groot-chunk-ready*
           :*groot-safety-clamp-on*
           :groot-policy-config-cmd :make-groot-policy-config-cmd :groot-policy-config-cmd-validate :groot-policy-config-cmd-encode :groot-policy-config-cmd-decode
           :groot-action-chunk-cmd :make-groot-action-chunk-cmd :groot-action-chunk-cmd-validate :groot-action-chunk-cmd-encode :groot-action-chunk-cmd-decode
           :groot-observation-token-cmd :make-groot-observation-token-cmd :groot-observation-token-cmd-validate :groot-observation-token-cmd-encode :groot-observation-token-cmd-decode
           :groot-inference-telemetry :make-groot-inference-telemetry :groot-inference-telemetry-validate :groot-inference-telemetry-encode :groot-inference-telemetry-decode
           :make-groot-policy-lifecycle-client :groot-policy-lifecycle-client-load-and-warmup-policy
           :make-groot-action-chunk-client :groot-action-chunk-client-validate-and-dispatch-action-chunk
           :make-groot-observation-token-client :groot-observation-token-client-encode-multi-modal-observation
           :make-groot-inference-telemetry-client :groot-inference-telemetry-client-monitor-policy-latency
           :*mujoco-submit-bytes* :*mujoco-result-bytes* :*mujoco-status-out-of-range*
           :*mujoco-nq* :*mujoco-nv* :*mujoco-nu* :*mujoco-direct-steps*
           :has-native-method :has-native-group
           :mujoco-admit-target-mrad :mujoco-compute-pd-milli
           :mujoco-encode-driver-submit :mujoco-decode-driver-result
           ))
(in-package :uwrosv2-robot)
(defparameter *extension-module* "uwvm_ros_v2.platform_extension.nvidia-groot.v1")
(defparameter *default-version* 65536)
(defparameter *default-profile-id* 3366076661)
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
    "nvidia_groot.version" "nvidia_groot.profile" "nvidia_groot.wire.decode" "nvidia_groot.wire.encode"
    "nvidia_groot.feedback.submit" "nvidia_groot.feedback.take" "nvidia_groot.command.submit" "nvidia_groot.command.result"
  ))
(defparameter *profiles*
  '(
    ("PROFILE_GROOT_1_0_0" . 3366076661)
  ))
(defparameter *wire-types*
  '(
    ("WIRE_TYPE_DROID_OBSERVATION_STATE" . 1)
  ))
(defparameter *official-constants*
  '(
    ("CONST_GR00T_EMBODIMENTTAG_GR1" . 1) ("CONST_GR00T_EMBODIMENTTAG_OXE_DROID" . 2) ("CONST_GR00T_EMBODIMENTTAG_NEW_EMBODIMENT" . 31) ("CONST_GR00T_POLICYMETADATA_DEFAULT_HORIZON" . 16)
    ("CONST_GR00T_POLICYMETADATA_DENOISING_STEPS_FAST" . 4) ("CONST_GR00T_POLICYMETADATA_DROID_OBS_BYTES" . 68) ("CONST_GR00T_SAFETYACTIONCLAMP_CLAMP_ACTIVE" . 1) ("CONST_GR00T_ACTIONCHUNK_MAX_DOF" . 32)
    ("CONST_GR00T_EMBODIMENTTAG_B1K_HUMANOID" . 24) ("CONST_GR00T_EMBODIMENTTAG_UNITREE_G1" . 28) ("CONST_GR00T_ACTIONCHUNK_DEFAULT_CHUNK_STEPS" . 16) ("CONST_GR00T_POLICYMETADATA_INFERENCE_HZ" . 50)
    ("CONST_GR00T_SAFETYACTIONCLAMP_CLAMP_NONE" . 0)
  ))
(defparameter *official-records*
  '(
    "DROID observation.state" "gr00t/ObservationBatch" "gr00t/ActionChunk" "gr00t/PolicyMetadata"
    "gr00t/EmbodimentTag" "gr00t/VideoFrameToken" "gr00t/LanguageInstruction" "gr00t/ProprioState32"
    "gr00t/ActionHorizon16" "gr00t/SafetyActionClamp" "gr00t/GetActionRequest" "gr00t/GetActionResponse"
    "gr00t/EmbodimentStats" "gr00t/ModalityConfig" "gr00t/JointStateFrame" "gr00t/DenoisingSchedule"
    "gr00t/ResetPolicyRequest" "gr00t/ResetPolicyResponse"
  ))
(defparameter *routes*
  '(
    "/nvidia_groot/read" "/nvidia_groot/publish" "/nvidia_groot/call"
  ))
(defparameter *rt-operations*
  '(
  ))
(defparameter *feedback-routes* '(
    "/nvidia_groot/read"
  ))
(defparameter *command-routes* '(
    "/nvidia_groot/publish" "/nvidia_groot/call"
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
(defparameter *sample-frame* #(0 0 0 0 0 0 0 62 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 64 63 0 0 0 0 0 0 128 190 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0))
(defparameter *record-fields*
  (list
   (list :eef-9d 0 1 4 4 nil #(0 0 0 62))
   (list :gripper-position 1 0 36 4 nil #(0 0 64 63))
   (list :joint-position 2 1 44 4 nil #(0 0 128 190))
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
      (funcall (robot-client-transport client) "nvidia_groot.version")
      *default-version*))

(defun robot-profile (client)
  (if (not *has-profile*) 0
      (if (robot-client-transport client)
          (funcall (robot-client-transport client) "nvidia_groot.profile")
          *default-profile-id*)))

(defun robot-encode-wire (client type-id payload &optional big-endian)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "nvidia_groot.wire.encode" type-id big-endian (robot-client-memory-index client) payload)
      (values 0 (copy-seq payload))))

(defun robot-decode-wire (client type-id wire &optional rmw-buffer)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "nvidia_groot.wire.decode" type-id rmw-buffer (robot-client-memory-index client) wire)
      (values 0 (copy-seq wire))))

(defun robot-feedback-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "nvidia_groot.feedback.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-feedback-take (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "nvidia_groot.feedback.take" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 #())))

(defun robot-command-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "nvidia_groot.command.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-command-result (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "nvidia_groot.command.result" (robot-client-capability client) (robot-client-memory-index client) req)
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

(defparameter *domain-dof* 16)
(defparameter *domain-control-hz* 100)
(defparameter *groot-policy-idle* 0)
(defparameter *groot-policy-warmup* 1)
(defparameter *groot-policy-infer* 2)
(defparameter *groot-embodiment-gr1* 1)
(defparameter *groot-embodiment-franka* 2)
(defparameter *groot-diffusion-steps-4* 4)
(defparameter *groot-chunk-ready* 1)
(defparameter *groot-safety-clamp-on* 1)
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
;; Record GrootPolicyConfigCmd: GR00T embodiment, diffusion denoising step, and horizon setup
(defstruct groot-policy-config-cmd (policy-mode-code 2) (embodiment-id 1) (denoising-steps 4) (action-horizon 16) (safety-clamp-bit 1))
(defun groot-policy-config-cmd-validate (r)
  (and (groot-policy-config-cmd-p r) (let ((v (groot-policy-config-cmd-policy-mode-code r))) (and (integerp v) (<= 0 v 3))) (let ((v (groot-policy-config-cmd-embodiment-id r))) (and (integerp v) (<= 1 v 16))) (let ((v (groot-policy-config-cmd-denoising-steps r))) (and (integerp v) (<= 1 v 16))) (let ((v (groot-policy-config-cmd-action-horizon r))) (and (integerp v) (<= 1 v 32))) (let ((v (groot-policy-config-cmd-safety-clamp-bit r))) (and (integerp v) (<= 0 v 1)))))
(defun groot-policy-config-cmd-encode (r)
  (when (groot-policy-config-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464997121)
      (wros-write-i32-le out 4 (groot-policy-config-cmd-policy-mode-code r))
      (wros-write-i32-le out 8 (groot-policy-config-cmd-embodiment-id r))
      (wros-write-i32-le out 12 (groot-policy-config-cmd-denoising-steps r))
      (wros-write-i32-le out 16 (groot-policy-config-cmd-action-horizon r))
      (wros-write-i32-le out 20 (groot-policy-config-cmd-safety-clamp-bit r))
      out)))
(defun groot-policy-config-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464997121))
    (let ((r (make-groot-policy-config-cmd :policy-mode-code (wros-read-i32-le b 4) :embodiment-id (wros-read-i32-le b 8) :denoising-steps (wros-read-i32-le b 12) :action-horizon (wros-read-i32-le b 16) :safety-clamp-bit (wros-read-i32-le b 20))))
      (when (groot-policy-config-cmd-validate r) r))))
;; Record GrootActionChunkCmd: GR00T predicted 16-DOF bimanual/arm action chunk delta
(defstruct groot-action-chunk-cmd (horizon-step-idx 0) (dof-channel-idx 2) (delta-q-mrad 85) (eef-vel-mm-s 220) (confidence-permille 940))
(defun groot-action-chunk-cmd-validate (r)
  (and (groot-action-chunk-cmd-p r) (let ((v (groot-action-chunk-cmd-horizon-step-idx r))) (and (integerp v) (<= 0 v 15))) (let ((v (groot-action-chunk-cmd-dof-channel-idx r))) (and (integerp v) (<= 0 v 15))) (let ((v (groot-action-chunk-cmd-delta-q-mrad r))) (and (integerp v) (<= -500 v 500))) (let ((v (groot-action-chunk-cmd-eef-vel-mm-s r))) (and (integerp v) (<= -800 v 800))) (let ((v (groot-action-chunk-cmd-confidence-permille r))) (and (integerp v) (<= 100 v 1000)))))
(defun groot-action-chunk-cmd-encode (r)
  (when (groot-action-chunk-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464997122)
      (wros-write-i32-le out 4 (groot-action-chunk-cmd-horizon-step-idx r))
      (wros-write-i32-le out 8 (groot-action-chunk-cmd-dof-channel-idx r))
      (wros-write-i32-le out 12 (groot-action-chunk-cmd-delta-q-mrad r))
      (wros-write-i32-le out 16 (groot-action-chunk-cmd-eef-vel-mm-s r))
      (wros-write-i32-le out 20 (groot-action-chunk-cmd-confidence-permille r))
      out)))
(defun groot-action-chunk-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464997122))
    (let ((r (make-groot-action-chunk-cmd :horizon-step-idx (wros-read-i32-le b 4) :dof-channel-idx (wros-read-i32-le b 8) :delta-q-mrad (wros-read-i32-le b 12) :eef-vel-mm-s (wros-read-i32-le b 16) :confidence-permille (wros-read-i32-le b 20))))
      (when (groot-action-chunk-cmd-validate r) r))))
;; Record GrootObservationTokenCmd: GR00T multi-view camera + proprioceptive observation packet
(defstruct groot-observation-token-cmd (camera-rig-mask 3) (img-width-px 224) (img-height-px 224) (proprio-dim 17) (prompt-hash-id 4201))
(defun groot-observation-token-cmd-validate (r)
  (and (groot-observation-token-cmd-p r) (let ((v (groot-observation-token-cmd-camera-rig-mask r))) (and (integerp v) (<= 1 v 15))) (let ((v (groot-observation-token-cmd-img-width-px r))) (and (integerp v) (<= 64 v 1280))) (let ((v (groot-observation-token-cmd-img-height-px r))) (and (integerp v) (<= 64 v 720))) (let ((v (groot-observation-token-cmd-proprio-dim r))) (and (integerp v) (<= 7 v 64))) (let ((v (groot-observation-token-cmd-prompt-hash-id r))) (and (integerp v) (<= 1 v 999999)))))
(defun groot-observation-token-cmd-encode (r)
  (when (groot-observation-token-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464997123)
      (wros-write-i32-le out 4 (groot-observation-token-cmd-camera-rig-mask r))
      (wros-write-i32-le out 8 (groot-observation-token-cmd-img-width-px r))
      (wros-write-i32-le out 12 (groot-observation-token-cmd-img-height-px r))
      (wros-write-i32-le out 16 (groot-observation-token-cmd-proprio-dim r))
      (wros-write-i32-le out 20 (groot-observation-token-cmd-prompt-hash-id r))
      out)))
(defun groot-observation-token-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464997123))
    (let ((r (make-groot-observation-token-cmd :camera-rig-mask (wros-read-i32-le b 4) :img-width-px (wros-read-i32-le b 8) :img-height-px (wros-read-i32-le b 12) :proprio-dim (wros-read-i32-le b 16) :prompt-hash-id (wros-read-i32-le b 20))))
      (when (groot-observation-token-cmd-validate r) r))))
;; Record GrootInferenceTelemetry: GR00T TensorRT inference latency, denoising, and action chunk status
(defstruct groot-inference-telemetry (policy-state-code 2) (infer-latency-us 14500) (active-horizon-len 16) (proprio-q-mrad 410) (clamp-triggered-bit 0))
(defun groot-inference-telemetry-validate (r)
  (and (groot-inference-telemetry-p r) (let ((v (groot-inference-telemetry-policy-state-code r))) (and (integerp v) (<= 0 v 3))) (let ((v (groot-inference-telemetry-infer-latency-us r))) (and (integerp v) (<= 100 v 100000))) (let ((v (groot-inference-telemetry-active-horizon-len r))) (and (integerp v) (<= 1 v 32))) (let ((v (groot-inference-telemetry-proprio-q-mrad r))) (and (integerp v) (<= -3142 v 3142))) (let ((v (groot-inference-telemetry-clamp-triggered-bit r))) (and (integerp v) (<= 0 v 1)))))
(defun groot-inference-telemetry-encode (r)
  (when (groot-inference-telemetry-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464997124)
      (wros-write-i32-le out 4 (groot-inference-telemetry-policy-state-code r))
      (wros-write-i32-le out 8 (groot-inference-telemetry-infer-latency-us r))
      (wros-write-i32-le out 12 (groot-inference-telemetry-active-horizon-len r))
      (wros-write-i32-le out 16 (groot-inference-telemetry-proprio-q-mrad r))
      (wros-write-i32-le out 20 (groot-inference-telemetry-clamp-triggered-bit r))
      out)))
(defun groot-inference-telemetry-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464997124))
    (let ((r (make-groot-inference-telemetry :policy-state-code (wros-read-i32-le b 4) :infer-latency-us (wros-read-i32-le b 8) :active-horizon-len (wros-read-i32-le b 12) :proprio-q-mrad (wros-read-i32-le b 16) :clamp-triggered-bit (wros-read-i32-le b 20))))
      (when (groot-inference-telemetry-validate r) r))))
;; Subsystem GrootPolicyLifecycleClient: gr00t.model.policy.Gr00tPolicy
(defstruct groot-policy-lifecycle-client client (next-seq 1))
(defun groot-policy-lifecycle-client-load-and-warmup-policy (s cmd)
  (let ((wire (groot-policy-config-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (groot-policy-lifecycle-client-next-seq s))) (incf (groot-policy-lifecycle-client-next-seq s)) (robot-submit-command-seq (groot-policy-lifecycle-client-client s) seq wire)))))
;; Subsystem GrootActionChunkClient: gr00t.model.policy.Gr00tPolicy.get_action
(defstruct groot-action-chunk-client client (next-seq 1))
(defun groot-action-chunk-client-validate-and-dispatch-action-chunk (s cmd)
  (let ((wire (groot-action-chunk-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (groot-action-chunk-client-next-seq s))) (incf (groot-action-chunk-client-next-seq s)) (robot-submit-command-seq (groot-action-chunk-client-client s) seq wire)))))
;; Subsystem GrootObservationTokenClient: gr00t.data.embodiment_tags / observation.state
(defstruct groot-observation-token-client client (next-seq 1))
(defun groot-observation-token-client-encode-multi-modal-observation (s cmd)
  (let ((wire (groot-observation-token-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (groot-observation-token-client-next-seq s))) (incf (groot-observation-token-client-next-seq s)) (robot-submit-command-seq (groot-observation-token-client-client s) seq wire)))))
;; Subsystem GrootInferenceTelemetryClient: gr00t.eval.service.RobotInferenceClient
(defstruct groot-inference-telemetry-client client (next-seq 1))
(defun groot-inference-telemetry-client-monitor-policy-latency (s cmd)
  (let ((wire (groot-inference-telemetry-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (groot-inference-telemetry-client-next-seq s))) (incf (groot-inference-telemetry-client-next-seq s)) (robot-submit-feedback-seq (groot-inference-telemetry-client-client s) seq wire)))))
(defparameter *mujoco-submit-bytes* 288)
(defparameter *mujoco-result-bytes* 40)
(defparameter *mujoco-status-out-of-range* 13)
(defparameter *mujoco-nq* 36)
(defparameter *mujoco-nv* 35)
(defparameter *mujoco-nu* 29)
(defparameter *mujoco-direct-steps* 128)
(defparameter *native-method-chunks*
  (list
    ",Gr00tPolicy::load_from_pretrained,Gr00tPolicy::get_action,Gr00tPolicy::reset,Gr00tPolicy::get_modality_config,RobotInferenceServer::start,RobotInferenceClient::get_action,ObservationEncoder::encode_video,ObservationEncoder::encode_state,ObservationEncoder::encode_language,ActionHead::denoise_step,ActionHead::unnormalize_action,SafetyFilter::clamp_joint_deltas,Gr00tPolicy::eval_action,RobotInferenceClient::ping,RobotInferenceServer::stop,ActionHead::sample_action,"
  ))
(defparameter *native-group-chunks*
  (list
    ",gr00t.model.policy,gr00t.eval.service,DROID,"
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
