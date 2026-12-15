;; Complete Common Lisp (SBCL) robot bindings, ObservationRecord, DriverEnvelope, and RobotClient for wasi.
(unless (find-package :uwrosv2-obs) (load "uwrosv2/platform/wasi/observation.lisp" :verbose nil :print nil))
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
           :*wasi-right-fd-read*
           :*wasi-right-fd-seek*
           :*wasi-right-fd-write*
           :*wasi-right-path-open*
           :*wasi-clock-realtime*
           :*wasi-clock-monotonic*
           :*wasi-event-clock*
           :*wasi-errno-success*
           :wasi-rights-mode-cmd :make-wasi-rights-mode-cmd :wasi-rights-mode-cmd-validate :wasi-rights-mode-cmd-encode :wasi-rights-mode-cmd-decode
           :wasi-fd-read-write-cmd :make-wasi-fd-read-write-cmd :wasi-fd-read-write-cmd-validate :wasi-fd-read-write-cmd-encode :wasi-fd-read-write-cmd-decode
           :wasi-clock-poll-sub-cmd :make-wasi-clock-poll-sub-cmd :wasi-clock-poll-sub-cmd-validate :wasi-clock-poll-sub-cmd-encode :wasi-clock-poll-sub-cmd-decode
           :wasi-fd-stat-telemetry :make-wasi-fd-stat-telemetry :wasi-fd-stat-telemetry-validate :wasi-fd-stat-telemetry-encode :wasi-fd-stat-telemetry-decode
           :make-wasi-capability-grant-client :wasi-capability-grant-client-verify-preopen-fd-stat
           :make-wasi-descriptor-io-client :wasi-descriptor-io-client-execute-bounded-fd-io
           :make-wasi-clock-poll-client :wasi-clock-poll-client-sample-clock-and-poll
           :make-wasi-fd-stat-telemetry-client :wasi-fd-stat-telemetry-client-decode-fd-stat-struct
           :*mujoco-submit-bytes* :*mujoco-result-bytes* :*mujoco-status-out-of-range*
           :*mujoco-nq* :*mujoco-nv* :*mujoco-nu* :*mujoco-direct-steps*
           :has-native-method :has-native-group
           :mujoco-admit-target-mrad :mujoco-compute-pd-milli
           :mujoco-encode-driver-submit :mujoco-decode-driver-result
           ))
(in-package :uwrosv2-robot)
(defparameter *extension-module* "uwvm_ros_v2.platform_extension.wasi.v1")
(defparameter *default-version* 256)
(defparameter *default-profile-id* 127807053)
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
(defparameter *native-method-count* 18)
(defparameter *operations*
  '(
    "wasi.version" "wasi.profile" "wasi.wire.decode" "wasi.wire.encode"
    "wasi.feedback.submit" "wasi.feedback.take" "wasi.command.submit" "wasi.command.result"
  ))
(defparameter *profiles*
  '(
    ("PROFILE_WASIP1_0_1_0" . 127807053)
  ))
(defparameter *wire-types*
  '(
    ("WIRE_TYPE_WASI_FDSTAT_T" . 1)
  ))
(defparameter *official-constants*
  '(
    ("CONST_WASI_FDSTAT_T_FILETYPE_UNKNOWN" . 0) ("CONST_WASI_FDSTAT_T_FILETYPE_BLOCK_DEVICE" . 1) ("CONST_WASI_FDSTAT_T_FILETYPE_CHARACTER_DEVICE" . 2) ("CONST_WASI_FDSTAT_T_FILETYPE_DIRECTORY" . 3)
    ("CONST_WASI_FDSTAT_T_FILETYPE_REGULAR_FILE" . 4) ("CONST_WASI_FDSTAT_T_FILETYPE_SOCKET_DGRAM" . 5) ("CONST_WASI_FDSTAT_T_FILETYPE_SOCKET_STREAM" . 6) ("CONST_WASI_FDSTAT_T_FILETYPE_SYMBOLIC_LINK" . 7)
    ("CONST_WASI_FDSTAT_T_FDFLAG_APPEND" . 1) ("CONST_WASI_FDSTAT_T_FDFLAG_DSYNC" . 2) ("CONST_WASI_FDSTAT_T_FDFLAG_NONBLOCK" . 4) ("CONST_WASI_FDSTAT_T_FDFLAG_RSYNC" . 8)
    ("CONST_WASI_FDSTAT_T_FDFLAG_SYNC" . 16)
  ))
(defparameter *official-records*
  '(
    "__wasi_fdstat_t" "__wasi_filestat_t" "__wasi_prestat_t" "__wasi_iovec_t"
    "__wasi_ciovec_t" "__wasi_subscription_t" "__wasi_event_t" "__wasi_subscription_clock_t"
    "__wasi_subscription_fd_readwrite_t" "__wasi_dirent_t" "__wasi_fdstat_set_flags_arg" "__wasi_path_open_arg"
    "__wasi_clockid_t" "__wasi_errno_t" "__wasi_rights_t" "__wasi_whence_t"
    "__wasi_prestat_dir_t" "__wasi_exitcode_t"
  ))
(defparameter *routes*
  '(
    "/wasi/read" "/wasi/publish" "/wasi/call"
  ))
(defparameter *rt-operations*
  '(
  ))
(defparameter *feedback-routes* '(
    "/wasi/read"
  ))
(defparameter *command-routes* '(
    "/wasi/publish" "/wasi/call"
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
(defparameter *sample-frame* #(4 0 1 0 0 0 0 0 66 0 0 0 0 0 0 0 1 0 0 0 1 0 0 0))
(defparameter *record-fields*
  (list
   (list :fs-filetype 0 0 0 1 nil #(4))
   (list :fs-flags 2 0 2 2 nil #(1 0))
   (list :fs-rights-base 4 0 8 8 nil #(66 0 0 0 0 0 0 0))
   (list :fs-rights-inheriting 5 0 16 8 nil #(1 0 0 0 1 0 0 0))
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
      (funcall (robot-client-transport client) "wasi.version")
      *default-version*))

(defun robot-profile (client)
  (if (not *has-profile*) 0
      (if (robot-client-transport client)
          (funcall (robot-client-transport client) "wasi.profile")
          *default-profile-id*)))

(defun robot-encode-wire (client type-id payload &optional big-endian)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "wasi.wire.encode" type-id big-endian (robot-client-memory-index client) payload)
      (values 0 (copy-seq payload))))

(defun robot-decode-wire (client type-id wire &optional rmw-buffer)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "wasi.wire.decode" type-id rmw-buffer (robot-client-memory-index client) wire)
      (values 0 (copy-seq wire))))

(defun robot-feedback-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "wasi.feedback.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-feedback-take (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "wasi.feedback.take" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 #())))

(defun robot-command-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "wasi.command.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-command-result (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "wasi.command.result" (robot-client-capability client) (robot-client-memory-index client) req)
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
(defparameter *domain-control-hz* 1000)
(defparameter *wasi-right-fd-read* 2)
(defparameter *wasi-right-fd-seek* 4)
(defparameter *wasi-right-fd-write* 64)
(defparameter *wasi-right-path-open* 8192)
(defparameter *wasi-clock-realtime* 0)
(defparameter *wasi-clock-monotonic* 1)
(defparameter *wasi-event-clock* 0)
(defparameter *wasi-errno-success* 0)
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
;; Record WasiRightsModeCmd: WASI descriptor rights & capability preopen verification command
(defstruct wasi-rights-mode-cmd (fd-num 3) (filetype-code 3) (fdflags-mask 4) (rights-base-mask 8198) (noinherit-env-bit 1))
(defun wasi-rights-mode-cmd-validate (r)
  (and (wasi-rights-mode-cmd-p r) (let ((v (wasi-rights-mode-cmd-fd-num r))) (and (integerp v) (<= 0 v 1024))) (let ((v (wasi-rights-mode-cmd-filetype-code r))) (and (integerp v) (<= 0 v 7))) (let ((v (wasi-rights-mode-cmd-fdflags-mask r))) (and (integerp v) (<= 0 v 31))) (let ((v (wasi-rights-mode-cmd-rights-base-mask r))) (and (integerp v) (<= 0 v 65535))) (let ((v (wasi-rights-mode-cmd-noinherit-env-bit r))) (and (integerp v) (<= 0 v 1)))))
(defun wasi-rights-mode-cmd-encode (r)
  (when (wasi-rights-mode-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1465000705)
      (wros-write-i32-le out 4 (wasi-rights-mode-cmd-fd-num r))
      (wros-write-i32-le out 8 (wasi-rights-mode-cmd-filetype-code r))
      (wros-write-i32-le out 12 (wasi-rights-mode-cmd-fdflags-mask r))
      (wros-write-i32-le out 16 (wasi-rights-mode-cmd-rights-base-mask r))
      (wros-write-i32-le out 20 (wasi-rights-mode-cmd-noinherit-env-bit r))
      out)))
(defun wasi-rights-mode-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1465000705))
    (let ((r (make-wasi-rights-mode-cmd :fd-num (wros-read-i32-le b 4) :filetype-code (wros-read-i32-le b 8) :fdflags-mask (wros-read-i32-le b 12) :rights-base-mask (wros-read-i32-le b 16) :noinherit-env-bit (wros-read-i32-le b 20))))
      (when (wasi-rights-mode-cmd-validate r) r))))
;; Record WasiFdReadWriteCmd: WASI fd_read / fd_write / fd_seek scatter-gather operation descriptor
(defstruct wasi-fd-read-write-cmd (fd-num 1) (io-op-code 1) (iov-len-bytes 4096) (seek-whence-code 0) (seek-offset 0))
(defun wasi-fd-read-write-cmd-validate (r)
  (and (wasi-fd-read-write-cmd-p r) (let ((v (wasi-fd-read-write-cmd-fd-num r))) (and (integerp v) (<= 0 v 1024))) (let ((v (wasi-fd-read-write-cmd-io-op-code r))) (and (integerp v) (<= 0 v 3))) (let ((v (wasi-fd-read-write-cmd-iov-len-bytes r))) (and (integerp v) (<= 0 v 1048576))) (let ((v (wasi-fd-read-write-cmd-seek-whence-code r))) (and (integerp v) (<= 0 v 2))) (let ((v (wasi-fd-read-write-cmd-seek-offset r))) (and (integerp v) (<= -1048576 v 1048576)))))
(defun wasi-fd-read-write-cmd-encode (r)
  (when (wasi-fd-read-write-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1465000706)
      (wros-write-i32-le out 4 (wasi-fd-read-write-cmd-fd-num r))
      (wros-write-i32-le out 8 (wasi-fd-read-write-cmd-io-op-code r))
      (wros-write-i32-le out 12 (wasi-fd-read-write-cmd-iov-len-bytes r))
      (wros-write-i32-le out 16 (wasi-fd-read-write-cmd-seek-whence-code r))
      (wros-write-i32-le out 20 (wasi-fd-read-write-cmd-seek-offset r))
      out)))
(defun wasi-fd-read-write-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1465000706))
    (let ((r (make-wasi-fd-read-write-cmd :fd-num (wros-read-i32-le b 4) :io-op-code (wros-read-i32-le b 8) :iov-len-bytes (wros-read-i32-le b 12) :seek-whence-code (wros-read-i32-le b 16) :seek-offset (wros-read-i32-le b 20))))
      (when (wasi-fd-read-write-cmd-validate r) r))))
;; Record WasiClockPollSubCmd: WASI clock_time_get and poll_oneoff monotonic timer subscription
(defstruct wasi-clock-poll-sub-cmd (clock-id 1) (timeout-us 10000) (precision-us 100) (abs-time-bit 0) (sub-tag-id 42))
(defun wasi-clock-poll-sub-cmd-validate (r)
  (and (wasi-clock-poll-sub-cmd-p r) (let ((v (wasi-clock-poll-sub-cmd-clock-id r))) (and (integerp v) (<= 0 v 3))) (let ((v (wasi-clock-poll-sub-cmd-timeout-us r))) (and (integerp v) (<= 1 v 10000000))) (let ((v (wasi-clock-poll-sub-cmd-precision-us r))) (and (integerp v) (<= 0 v 100000))) (let ((v (wasi-clock-poll-sub-cmd-abs-time-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (wasi-clock-poll-sub-cmd-sub-tag-id r))) (and (integerp v) (<= 1 v 99999)))))
(defun wasi-clock-poll-sub-cmd-encode (r)
  (when (wasi-clock-poll-sub-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1465000707)
      (wros-write-i32-le out 4 (wasi-clock-poll-sub-cmd-clock-id r))
      (wros-write-i32-le out 8 (wasi-clock-poll-sub-cmd-timeout-us r))
      (wros-write-i32-le out 12 (wasi-clock-poll-sub-cmd-precision-us r))
      (wros-write-i32-le out 16 (wasi-clock-poll-sub-cmd-abs-time-bit r))
      (wros-write-i32-le out 20 (wasi-clock-poll-sub-cmd-sub-tag-id r))
      out)))
(defun wasi-clock-poll-sub-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1465000707))
    (let ((r (make-wasi-clock-poll-sub-cmd :clock-id (wros-read-i32-le b 4) :timeout-us (wros-read-i32-le b 8) :precision-us (wros-read-i32-le b 12) :abs-time-bit (wros-read-i32-le b 16) :sub-tag-id (wros-read-i32-le b 20))))
      (when (wasi-clock-poll-sub-cmd-validate r) r))))
;; Record WasiFdStatTelemetry: WASI __wasi_fdstat_t filetype, fdflags, and rights telemetry
(defstruct wasi-fd-stat-telemetry (fs-filetype-code 4) (fs-flags-mask 4) (bytes-xferred 4096) (errno-code 0) (monotonic-ticks-us 12500))
(defun wasi-fd-stat-telemetry-validate (r)
  (and (wasi-fd-stat-telemetry-p r) (let ((v (wasi-fd-stat-telemetry-fs-filetype-code r))) (and (integerp v) (<= 0 v 7))) (let ((v (wasi-fd-stat-telemetry-fs-flags-mask r))) (and (integerp v) (<= 0 v 31))) (let ((v (wasi-fd-stat-telemetry-bytes-xferred r))) (and (integerp v) (<= 0 v 10485760))) (let ((v (wasi-fd-stat-telemetry-errno-code r))) (and (integerp v) (<= 0 v 76))) (let ((v (wasi-fd-stat-telemetry-monotonic-ticks-us r))) (and (integerp v) (<= 0 v 10000000)))))
(defun wasi-fd-stat-telemetry-encode (r)
  (when (wasi-fd-stat-telemetry-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1465000708)
      (wros-write-i32-le out 4 (wasi-fd-stat-telemetry-fs-filetype-code r))
      (wros-write-i32-le out 8 (wasi-fd-stat-telemetry-fs-flags-mask r))
      (wros-write-i32-le out 12 (wasi-fd-stat-telemetry-bytes-xferred r))
      (wros-write-i32-le out 16 (wasi-fd-stat-telemetry-errno-code r))
      (wros-write-i32-le out 20 (wasi-fd-stat-telemetry-monotonic-ticks-us r))
      out)))
(defun wasi-fd-stat-telemetry-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1465000708))
    (let ((r (make-wasi-fd-stat-telemetry :fs-filetype-code (wros-read-i32-le b 4) :fs-flags-mask (wros-read-i32-le b 8) :bytes-xferred (wros-read-i32-le b 12) :errno-code (wros-read-i32-le b 16) :monotonic-ticks-us (wros-read-i32-le b 20))))
      (when (wasi-fd-stat-telemetry-validate r) r))))
;; Subsystem WasiCapabilityGrantClient: wasi_snapshot_preview1::fd_fdstat_get / fd_prestat_get
(defstruct wasi-capability-grant-client client (next-seq 1))
(defun wasi-capability-grant-client-verify-preopen-fd-stat (s cmd)
  (let ((wire (wasi-rights-mode-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (wasi-capability-grant-client-next-seq s))) (incf (wasi-capability-grant-client-next-seq s)) (robot-submit-command-seq (wasi-capability-grant-client-client s) seq wire)))))
;; Subsystem WasiDescriptorIoClient: wasi_snapshot_preview1::fd_read / fd_write / fd_seek
(defstruct wasi-descriptor-io-client client (next-seq 1))
(defun wasi-descriptor-io-client-execute-bounded-fd-io (s cmd)
  (let ((wire (wasi-fd-read-write-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (wasi-descriptor-io-client-next-seq s))) (incf (wasi-descriptor-io-client-next-seq s)) (robot-submit-command-seq (wasi-descriptor-io-client-client s) seq wire)))))
;; Subsystem WasiClockPollClient: wasi_snapshot_preview1::clock_time_get / poll_oneoff
(defstruct wasi-clock-poll-client client (next-seq 1))
(defun wasi-clock-poll-client-sample-clock-and-poll (s cmd)
  (let ((wire (wasi-clock-poll-sub-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (wasi-clock-poll-client-next-seq s))) (incf (wasi-clock-poll-client-next-seq s)) (robot-submit-command-seq (wasi-clock-poll-client-client s) seq wire)))))
;; Subsystem WasiFdStatTelemetryClient: __wasi_fdstat_t
(defstruct wasi-fd-stat-telemetry-client client (next-seq 1))
(defun wasi-fd-stat-telemetry-client-decode-fd-stat-struct (s cmd)
  (let ((wire (wasi-fd-stat-telemetry-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (wasi-fd-stat-telemetry-client-next-seq s))) (incf (wasi-fd-stat-telemetry-client-next-seq s)) (robot-submit-feedback-seq (wasi-fd-stat-telemetry-client-client s) seq wire)))))
(defparameter *mujoco-submit-bytes* 288)
(defparameter *mujoco-result-bytes* 40)
(defparameter *mujoco-status-out-of-range* 13)
(defparameter *mujoco-nq* 28)
(defparameter *mujoco-nv* 27)
(defparameter *mujoco-nu* 21)
(defparameter *mujoco-direct-steps* 128)
(defparameter *native-method-chunks*
  (list
    ",wasi::args_get,wasi::args_sizes_get,wasi::environ_get,wasi::clock_time_get,wasi::clock_res_get,wasi::fd_close,wasi::fd_fdstat_get,wasi::fd_fdstat_set_flags,wasi::fd_prestat_get,wasi::fd_prestat_dir_name,wasi::fd_read,wasi::fd_readdir,wasi::fd_seek,wasi::fd_write,wasi::path_open,wasi::poll_oneoff,wasi::random_get,wasi::proc_exit,"
  ))
(defparameter *native-group-chunks*
  (list
    ",wasi_snapshot_preview1,"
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
