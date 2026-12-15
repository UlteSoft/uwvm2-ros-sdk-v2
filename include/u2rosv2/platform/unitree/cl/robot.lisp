;; Complete Common Lisp (SBCL) robot bindings, ObservationRecord, DriverEnvelope, and RobotClient for unitree.
(unless (find-package :uwrosv2-obs) (load "uwrosv2/platform/unitree/observation.lisp" :verbose nil :print nil))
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
           :*unitree-sport-damp*
           :*unitree-sport-balance-stand*
           :*unitree-sport-stand-up*
           :*unitree-sport-sit*
           :*unitree-sport-speed-level*
           :*unitree-motor-pos-stop*
           :*unitree-vui-green*
           :*unitree-bms-active*
           :unitree-sport-mode-cmd :make-unitree-sport-mode-cmd :unitree-sport-mode-cmd-validate :unitree-sport-mode-cmd-encode :unitree-sport-mode-cmd-decode
           :unitree-low-motor-cmd :make-unitree-low-motor-cmd :unitree-low-motor-cmd-validate :unitree-low-motor-cmd-encode :unitree-low-motor-cmd-decode
           :unitree-vui-avoid-cmd :make-unitree-vui-avoid-cmd :unitree-vui-avoid-cmd-validate :unitree-vui-avoid-cmd-encode :unitree-vui-avoid-cmd-decode
           :unitree-bms-sport-telemetry :make-unitree-bms-sport-telemetry :unitree-bms-sport-telemetry-validate :unitree-bms-sport-telemetry-encode :unitree-bms-sport-telemetry-decode
           :make-unitree-sport-client :unitree-sport-client-call-sport-api-command
           :make-unitree-low-level-motor-client :unitree-low-level-motor-client-publish-low-cmd-motor
           :make-unitree-vui-obstacle-client :unitree-vui-obstacle-client-configure-vui-and-avoidance
           :make-unitree-bms-telemetry-client :unitree-bms-telemetry-client-decode-bms-and-sport-state
           :*mujoco-submit-bytes* :*mujoco-result-bytes* :*mujoco-status-out-of-range*
           :*mujoco-nq* :*mujoco-nv* :*mujoco-nu* :*mujoco-direct-steps*
           :has-native-method :has-native-group
           :mujoco-admit-target-mrad :mujoco-compute-pd-milli
           :mujoco-encode-driver-submit :mujoco-decode-driver-result
           ))
(in-package :uwrosv2-robot)
(defparameter *extension-module* "uwvm_ros_v2.platform_extension.unitree.v1")
(defparameter *default-version* 131072)
(defparameter *default-profile-id* 3146355910)
(defparameter *has-profile* t)
(defparameter *has-rt* nil)
(defparameter *profile-count* 1)
(defparameter *wire-type-count* 3)
(defparameter *official-record-count* 43)
(defparameter *official-constant-count* 12)
(defparameter *route-count* 3)
(defparameter *route-sample-count* 3)
(defparameter *feedback-route-count* 1)
(defparameter *command-route-count* 2)
(defparameter *rt-op-count* 0)
(defparameter *native-method-count* 16)
(defparameter *operations*
  '(
    "unitree.version" "unitree.profile" "unitree.wire.decode" "unitree.wire.encode"
    "unitree.feedback.submit" "unitree.feedback.take" "unitree.command.submit" "unitree.command.result"
  ))
(defparameter *profiles*
  '(
    ("PROFILE_UNITREE_ROS2_2_0_0" . 3146355910)
  ))
(defparameter *wire-types*
  '(
    ("WIRE_TYPE_UNITREE_GO_BMSSTATE" . 1) ("WIRE_TYPE_UNITREE_GO_IMUSTATE" . 2) ("WIRE_TYPE_UNITREE_GO_AUXFLOAT32" . 3)
  ))
(defparameter *official-constants*
  '(
    ("CONST_UNITREE_GO_MSG_LOWSTATE_LOW_STATE_CDR_BYTES" . 1054) ("CONST_UNITREE_GO_MSG_BMSSTATE_BMS_STATE_BODY_BYTES" . 44) ("CONST_UNITREE_GO_MSG_MOTORSTATE_MOTOR_COUNT" . 20) ("CONST_UNITREE_HG_MSG_LOWSTATE_HG_LOW_STATE_CDR_BYTES" . 1987)
    ("CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_DAMP" . 1001) ("CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_BALANCE_STAND" . 1002) ("CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_STAND_UP" . 1004) ("CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_STAND_DOWN" . 1005)
    ("CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_MOVE" . 1008) ("CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_SIT" . 1009) ("CONST_UNITREE_GO_MSG_LOWSTATE_GO2_MOTOR_COUNT" . 20) ("CONST_UNITREE_GO_MSG_BMSSTATE_BMS_CELL_COUNT" . 8)
  ))
(defparameter *official-records*
  '(
    "unitree_api/msg/Request" "unitree_api/msg/RequestHeader" "unitree_api/msg/RequestIdentity" "unitree_api/msg/RequestLease"
    "unitree_api/msg/RequestPolicy" "unitree_api/msg/Response" "unitree_api/msg/ResponseHeader" "unitree_api/msg/ResponseStatus"
    "unitree_go/msg/AudioData" "unitree_go/msg/BmsCmd" "unitree_go/msg/BmsState" "unitree_go/msg/Error"
    "unitree_go/msg/Go2FrontVideoData" "unitree_go/msg/HeightMap" "unitree_go/msg/IMUState" "unitree_go/msg/InterfaceConfig"
    "unitree_go/msg/LidarState" "unitree_go/msg/LowCmd" "unitree_go/msg/LowState" "unitree_go/msg/MotorCmd"
    "unitree_go/msg/MotorCmds" "unitree_go/msg/MotorState" "unitree_go/msg/MotorStates" "unitree_go/msg/PathPoint"
    "unitree_go/msg/Req" "unitree_go/msg/Res" "unitree_go/msg/SportModeCmd" "unitree_go/msg/SportModeState"
    "unitree_go/msg/TimeSpec" "unitree_go/msg/UwbState" "unitree_go/msg/UwbSwitch" "unitree_go/msg/WirelessController"
    "unitree_hg/msg/BmsCmd" "unitree_hg/msg/BmsState" "unitree_hg/msg/HandCmd" "unitree_hg/msg/HandState"
    "unitree_hg/msg/IMUState" "unitree_hg/msg/LowCmd" "unitree_hg/msg/LowState" "unitree_hg/msg/MainBoardState"
    "unitree_hg/msg/MotorCmd" "unitree_hg/msg/MotorState" "unitree_hg/msg/PressSensorState"
  ))
(defparameter *routes*
  '(
    "/unitree/read" "/unitree/call" "/unitree/publish"
  ))
(defparameter *rt-operations*
  '(
  ))
(defparameter *feedback-routes* '(
    "/unitree/read"
  ))
(defparameter *command-routes* '(
    "/unitree/call" "/unitree/publish"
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
(defparameter *sample-frame* #(0 1 0 0 0 0 0 85 30 251 255 255 42 0 0 0 0 0 0 0 140 15 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0))
(defparameter *record-fields*
  (list
   (list :soc 3 0 7 1 nil #(85))
   (list :current 4 0 8 4 nil #(30 251 255 255))
   (list :cycle 5 0 12 2 nil #(42 0))
   (list :cell-vol 8 1 20 2 nil #(140 15))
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
      (funcall (robot-client-transport client) "unitree.version")
      *default-version*))

(defun robot-profile (client)
  (if (not *has-profile*) 0
      (if (robot-client-transport client)
          (funcall (robot-client-transport client) "unitree.profile")
          *default-profile-id*)))

(defun robot-encode-wire (client type-id payload &optional big-endian)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "unitree.wire.encode" type-id big-endian (robot-client-memory-index client) payload)
      (values 0 (copy-seq payload))))

(defun robot-decode-wire (client type-id wire &optional rmw-buffer)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "unitree.wire.decode" type-id rmw-buffer (robot-client-memory-index client) wire)
      (values 0 (copy-seq wire))))

(defun robot-feedback-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "unitree.feedback.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-feedback-take (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "unitree.feedback.take" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 #())))

(defun robot-command-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "unitree.command.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-command-result (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "unitree.command.result" (robot-client-capability client) (robot-client-memory-index client) req)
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

(defparameter *domain-dof* 20)
(defparameter *domain-control-hz* 1000)
(defparameter *unitree-sport-damp* 1001)
(defparameter *unitree-sport-balance-stand* 1002)
(defparameter *unitree-sport-stand-up* 1004)
(defparameter *unitree-sport-sit* 1009)
(defparameter *unitree-sport-speed-level* 1015)
(defparameter *unitree-motor-pos-stop* 21460000)
(defparameter *unitree-vui-green* 2)
(defparameter *unitree-bms-active* 1)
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
;; Record UnitreeSportModeCmd: Unitree SportClient RPC API command (StandUp, BalanceStand, Move)
(defstruct unitree-sport-mode-cmd (sport-api-id 1004) (speed-level 1) (vx-mm-s 800) (vy-mm-s 0) (vyaw-mrad-s 500))
(defun unitree-sport-mode-cmd-validate (r)
  (and (unitree-sport-mode-cmd-p r) (let ((v (unitree-sport-mode-cmd-sport-api-id r))) (and (integerp v) (<= 1001 v 1050))) (let ((v (unitree-sport-mode-cmd-speed-level r))) (and (integerp v) (<= -1 v 1))) (let ((v (unitree-sport-mode-cmd-vx-mm-s r))) (and (integerp v) (<= -2500 v 3500))) (let ((v (unitree-sport-mode-cmd-vy-mm-s r))) (and (integerp v) (<= -1500 v 1500))) (let ((v (unitree-sport-mode-cmd-vyaw-mrad-s r))) (and (integerp v) (<= -4000 v 4000)))))
(defun unitree-sport-mode-cmd-encode (r)
  (when (unitree-sport-mode-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1465000193)
      (wros-write-i32-le out 4 (unitree-sport-mode-cmd-sport-api-id r))
      (wros-write-i32-le out 8 (unitree-sport-mode-cmd-speed-level r))
      (wros-write-i32-le out 12 (unitree-sport-mode-cmd-vx-mm-s r))
      (wros-write-i32-le out 16 (unitree-sport-mode-cmd-vy-mm-s r))
      (wros-write-i32-le out 20 (unitree-sport-mode-cmd-vyaw-mrad-s r))
      out)))
(defun unitree-sport-mode-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1465000193))
    (let ((r (make-unitree-sport-mode-cmd :sport-api-id (wros-read-i32-le b 4) :speed-level (wros-read-i32-le b 8) :vx-mm-s (wros-read-i32-le b 12) :vy-mm-s (wros-read-i32-le b 16) :vyaw-mrad-s (wros-read-i32-le b 20))))
      (when (unitree-sport-mode-cmd-validate r) r))))
;; Record UnitreeLowMotorCmd: 1kHz unitree_go/MotorCmd joint q, dq, tau, kp, kd frame
(defstruct unitree-low-motor-cmd (motor-index 0) (q-mrad 125) (dq-mrad-s 600) (tau-mnm 3200) (kp-milli 20000))
(defun unitree-low-motor-cmd-validate (r)
  (and (unitree-low-motor-cmd-p r) (let ((v (unitree-low-motor-cmd-motor-index r))) (and (integerp v) (<= 0 v 19))) (let ((v (unitree-low-motor-cmd-q-mrad r))) (and (integerp v) (<= -3142 v 3142))) (let ((v (unitree-low-motor-cmd-dq-mrad-s r))) (and (integerp v) (<= -12000 v 12000))) (let ((v (unitree-low-motor-cmd-tau-mnm r))) (and (integerp v) (<= -45000 v 45000))) (let ((v (unitree-low-motor-cmd-kp-milli r))) (and (integerp v) (<= 0 v 200000)))))
(defun unitree-low-motor-cmd-encode (r)
  (when (unitree-low-motor-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1465000194)
      (wros-write-i32-le out 4 (unitree-low-motor-cmd-motor-index r))
      (wros-write-i32-le out 8 (unitree-low-motor-cmd-q-mrad r))
      (wros-write-i32-le out 12 (unitree-low-motor-cmd-dq-mrad-s r))
      (wros-write-i32-le out 16 (unitree-low-motor-cmd-tau-mnm r))
      (wros-write-i32-le out 20 (unitree-low-motor-cmd-kp-milli r))
      out)))
(defun unitree-low-motor-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1465000194))
    (let ((r (make-unitree-low-motor-cmd :motor-index (wros-read-i32-le b 4) :q-mrad (wros-read-i32-le b 8) :dq-mrad-s (wros-read-i32-le b 12) :tau-mnm (wros-read-i32-le b 16) :kp-milli (wros-read-i32-le b 20))))
      (when (unitree-low-motor-cmd-validate r) r))))
;; Record UnitreeVuiAvoidCmd: Unitree VUI volume/LED color and obstacle avoidance toggle
(defstruct unitree-vui-avoid-cmd (vui-volume-lvl 6) (led-brightness 8) (led-color-code 2) (avoid-enable-bit 1) (radar-freq-hz 15))
(defun unitree-vui-avoid-cmd-validate (r)
  (and (unitree-vui-avoid-cmd-p r) (let ((v (unitree-vui-avoid-cmd-vui-volume-lvl r))) (and (integerp v) (<= 0 v 10))) (let ((v (unitree-vui-avoid-cmd-led-brightness r))) (and (integerp v) (<= 0 v 10))) (let ((v (unitree-vui-avoid-cmd-led-color-code r))) (and (integerp v) (<= 0 v 6))) (let ((v (unitree-vui-avoid-cmd-avoid-enable-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (unitree-vui-avoid-cmd-radar-freq-hz r))) (and (integerp v) (<= 5 v 30)))))
(defun unitree-vui-avoid-cmd-encode (r)
  (when (unitree-vui-avoid-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1465000195)
      (wros-write-i32-le out 4 (unitree-vui-avoid-cmd-vui-volume-lvl r))
      (wros-write-i32-le out 8 (unitree-vui-avoid-cmd-led-brightness r))
      (wros-write-i32-le out 12 (unitree-vui-avoid-cmd-led-color-code r))
      (wros-write-i32-le out 16 (unitree-vui-avoid-cmd-avoid-enable-bit r))
      (wros-write-i32-le out 20 (unitree-vui-avoid-cmd-radar-freq-hz r))
      out)))
(defun unitree-vui-avoid-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1465000195))
    (let ((r (make-unitree-vui-avoid-cmd :vui-volume-lvl (wros-read-i32-le b 4) :led-brightness (wros-read-i32-le b 8) :led-color-code (wros-read-i32-le b 12) :avoid-enable-bit (wros-read-i32-le b 16) :radar-freq-hz (wros-read-i32-le b 20))))
      (when (unitree-vui-avoid-cmd-validate r) r))))
;; Record UnitreeBmsSportTelemetry: Unitree BmsState SOC, current, cycle count, and IMU telemetry
(defstruct unitree-bms-sport-telemetry (bms-soc-pct 92) (bms-current-ma -4200) (bms-cycle-cnt 38) (cell-temp-c 29) (tick-ms 41347))
(defun unitree-bms-sport-telemetry-validate (r)
  (and (unitree-bms-sport-telemetry-p r) (let ((v (unitree-bms-sport-telemetry-bms-soc-pct r))) (and (integerp v) (<= 0 v 100))) (let ((v (unitree-bms-sport-telemetry-bms-current-ma r))) (and (integerp v) (<= -60000 v 60000))) (let ((v (unitree-bms-sport-telemetry-bms-cycle-cnt r))) (and (integerp v) (<= 0 v 5000))) (let ((v (unitree-bms-sport-telemetry-cell-temp-c r))) (and (integerp v) (<= -20 v 80))) (let ((v (unitree-bms-sport-telemetry-tick-ms r))) (and (integerp v) (<= 0 v 10000000)))))
(defun unitree-bms-sport-telemetry-encode (r)
  (when (unitree-bms-sport-telemetry-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1465000196)
      (wros-write-i32-le out 4 (unitree-bms-sport-telemetry-bms-soc-pct r))
      (wros-write-i32-le out 8 (unitree-bms-sport-telemetry-bms-current-ma r))
      (wros-write-i32-le out 12 (unitree-bms-sport-telemetry-bms-cycle-cnt r))
      (wros-write-i32-le out 16 (unitree-bms-sport-telemetry-cell-temp-c r))
      (wros-write-i32-le out 20 (unitree-bms-sport-telemetry-tick-ms r))
      out)))
(defun unitree-bms-sport-telemetry-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1465000196))
    (let ((r (make-unitree-bms-sport-telemetry :bms-soc-pct (wros-read-i32-le b 4) :bms-current-ma (wros-read-i32-le b 8) :bms-cycle-cnt (wros-read-i32-le b 12) :cell-temp-c (wros-read-i32-le b 16) :tick-ms (wros-read-i32-le b 20))))
      (when (unitree-bms-sport-telemetry-validate r) r))))
;; Subsystem UnitreeSportClient: unitree::robot::go2::SportClient / SportModeCmd
(defstruct unitree-sport-client client (next-seq 1))
(defun unitree-sport-client-call-sport-api-command (s cmd)
  (let ((wire (unitree-sport-mode-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (unitree-sport-client-next-seq s))) (incf (unitree-sport-client-next-seq s)) (robot-submit-command-seq (unitree-sport-client-client s) seq wire)))))
;; Subsystem UnitreeLowLevelMotorClient: unitree_go::msg::dds_::LowCmd_ / MotorCmd_
(defstruct unitree-low-level-motor-client client (next-seq 1))
(defun unitree-low-level-motor-client-publish-low-cmd-motor (s cmd)
  (let ((wire (unitree-low-motor-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (unitree-low-level-motor-client-next-seq s))) (incf (unitree-low-level-motor-client-next-seq s)) (robot-submit-command-seq (unitree-low-level-motor-client-client s) seq wire)))))
;; Subsystem UnitreeVuiObstacleClient: unitree::robot::go2::VuiClient / ObstaclesAvoidClient
(defstruct unitree-vui-obstacle-client client (next-seq 1))
(defun unitree-vui-obstacle-client-configure-vui-and-avoidance (s cmd)
  (let ((wire (unitree-vui-avoid-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (unitree-vui-obstacle-client-next-seq s))) (incf (unitree-vui-obstacle-client-next-seq s)) (robot-submit-command-seq (unitree-vui-obstacle-client-client s) seq wire)))))
;; Subsystem UnitreeBmsTelemetryClient: unitree_go::msg::BmsState / SportModeState
(defstruct unitree-bms-telemetry-client client (next-seq 1))
(defun unitree-bms-telemetry-client-decode-bms-and-sport-state (s cmd)
  (let ((wire (unitree-bms-sport-telemetry-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (unitree-bms-telemetry-client-next-seq s))) (incf (unitree-bms-telemetry-client-next-seq s)) (robot-submit-feedback-seq (unitree-bms-telemetry-client-client s) seq wire)))))
(defparameter *mujoco-submit-bytes* 288)
(defparameter *mujoco-result-bytes* 40)
(defparameter *mujoco-status-out-of-range* 13)
(defparameter *mujoco-nq* 19)
(defparameter *mujoco-nv* 18)
(defparameter *mujoco-nu* 12)
(defparameter *mujoco-direct-steps* 128)
(defparameter *native-method-chunks*
  (list
    ",SportClient::Init,SportClient::Damp,SportClient::BalanceStand,SportClient::StandUp,SportClient::StandDown,SportClient::Move,SportClient::Sit,SportClient::RecoveryStand,SportClient::SpeedLevel,VuiClient::SetBrightness,VuiClient::SetVolume,ObstaclesAvoidClient::SwitchSet,LowClient::PublishLowCmd,LowStateSubscriber::Read,BmsStateSubscriber::Read,ImuStateSubscriber::Read,"
  ))
(defparameter *native-group-chunks*
  (list
    ",unitree_api,unitree_go,unitree_hg,"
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
