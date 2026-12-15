;; Complete Common Lisp (SBCL) robot bindings, ObservationRecord, DriverEnvelope, and RobotClient for universal_robots.
(unless (find-package :uwrosv2-obs) (load "uwrosv2/platform/universal_robots/observation.lisp" :verbose nil :print nil))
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
           :*ur-mode-power-off*
           :*ur-mode-idle*
           :*ur-mode-running*
           :*ur-safety-normal*
           :*ur-safety-protective-stop*
           :*ur-prog-stopped*
           :*ur-prog-playing*
           :*ur-tool-voltage-24v*
           :ur-dashboard-mode-cmd :make-ur-dashboard-mode-cmd :ur-dashboard-mode-cmd-validate :ur-dashboard-mode-cmd-encode :ur-dashboard-mode-cmd-decode
           :ur-rtde-servo-j-cmd :make-ur-rtde-servo-j-cmd :ur-rtde-servo-j-cmd-validate :ur-rtde-servo-j-cmd-encode :ur-rtde-servo-j-cmd-decode
           :ur-tool-io-payload-cmd :make-ur-tool-io-payload-cmd :ur-tool-io-payload-cmd-validate :ur-tool-io-payload-cmd-encode :ur-tool-io-payload-cmd-decode
           :ur-rtde-receive-telemetry :make-ur-rtde-receive-telemetry :ur-rtde-receive-telemetry-validate :ur-rtde-receive-telemetry-encode :ur-rtde-receive-telemetry-decode
           :make-ur-dashboard-client :ur-dashboard-client-power-on-and-release-brakes
           :make-ur-rtde-control-client :ur-rtde-control-client-send-rtde-servo-j
           :make-ur-tool-io-client :ur-tool-io-client-set-tool-voltage-and-payload
           :make-ur-rtde-receive-client :ur-rtde-receive-client-read-rtde-and-safety-status
           :*mujoco-submit-bytes* :*mujoco-result-bytes* :*mujoco-status-out-of-range*
           :*mujoco-nq* :*mujoco-nv* :*mujoco-nu* :*mujoco-direct-steps*
           :has-native-method :has-native-group
           :mujoco-admit-target-mrad :mujoco-compute-pd-milli
           :mujoco-encode-driver-submit :mujoco-decode-driver-result
           ))
(in-package :uwrosv2-robot)
(defparameter *extension-module* "uwvm_ros_v2.platform_extension.universal_robots.v1")
(defparameter *default-version* 459520)
(defparameter *default-profile-id* 3501097133)
(defparameter *has-profile* t)
(defparameter *has-rt* nil)
(defparameter *profile-count* 1)
(defparameter *wire-type-count* 3)
(defparameter *official-record-count* 96)
(defparameter *official-constant-count* 114)
(defparameter *route-count* 3)
(defparameter *route-sample-count* 3)
(defparameter *feedback-route-count* 1)
(defparameter *command-route-count* 2)
(defparameter *rt-op-count* 0)
(defparameter *native-method-count* 16)
(defparameter *operations*
  '(
    "universal_robots.version" "universal_robots.profile" "universal_robots.wire.decode" "universal_robots.wire.encode"
    "universal_robots.feedback.submit" "universal_robots.feedback.take" "universal_robots.command.submit" "universal_robots.command.result"
  ))
(defparameter *profiles*
  '(
    ("PROFILE_UR_ROS2_7_3_0" . 3501097133)
  ))
(defparameter *wire-types*
  '(
    ("WIRE_TYPE_UR_DASHBOARD_MSGS_SAFETYSTATUS" . 1) ("WIRE_TYPE_UR_DASHBOARD_MSGS_ROBOTMODE" . 2) ("WIRE_TYPE_UR_DASHBOARD_MSGS_PROGRAMSTATE" . 3)
  ))
(defparameter *official-constants*
  '(
    ("CONST_UR_DASHBOARD_MSGS_MSG_OPERATIONALMODE_MANUAL" . "MANUAL") ("CONST_UR_DASHBOARD_MSGS_MSG_OPERATIONALMODE_AUTOMATIC" . "AUTOMATIC") ("CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMINFORMATION_PROGRAM_STATE_DRAFT" . "DRAFT") ("CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMINFORMATION_PROGRAM_STATE_FINAL" . "FINAL")
    ("CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_STOPPED" . "STOPPED") ("CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_PLAYING" . "PLAYING") ("CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_PAUSED" . "PAUSED") ("CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_NO_CONTROLLER" . -1)
    ("CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_DISCONNECTED" . 0) ("CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_CONFIRM_SAFETY" . 1) ("CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_BOOTING" . 2) ("CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_POWER_OFF" . 3)
    ("CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_POWER_ON" . 4) ("CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_IDLE" . 5) ("CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_BACKDRIVE" . 6) ("CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_RUNNING" . 7)
    ("CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_UPDATING_FIRMWARE" . 8) ("CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_NORMAL" . 1) ("CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_REDUCED" . 2) ("CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_PROTECTIVE_STOP" . 3)
    ("CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_RECOVERY" . 4) ("CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SAFEGUARD_STOP" . 5) ("CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SYSTEM_EMERGENCY_STOP" . 6) ("CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_ROBOT_EMERGENCY_STOP" . 7)
    ("CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_VIOLATION" . 8) ("CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_FAULT" . 9) ("CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_VALIDATE_JOINT_ID" . 10) ("CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_UNDEFINED_SAFETY_MODE" . 11)
    ("CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_AUTOMATIC_MODE_SAFEGUARD_STOP" . 12) ("CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SYSTEM_THREE_POSITION_ENABLING_STOP" . 13) ("CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_NORMAL" . 1) ("CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_REDUCED" . 2)
    ("CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROTECTIVE_STOP" . 3) ("CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_RECOVERY" . 4) ("CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SAFEGUARD_STOP" . 5) ("CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SYSTEM_EMERGENCY_STOP" . 6)
    ("CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_ROBOT_EMERGENCY_STOP" . 7) ("CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_VIOLATION" . 8) ("CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_FAULT" . 9) ("CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_VALIDATE_JOINT_ID" . 10)
    ("CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_UNDEFINED_SAFETY_MODE" . 11) ("CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_AUTOMATIC_MODE_SAFEGUARD_STOP" . 12) ("CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SYSTEM_THREE_POSITION_ENABLING_STOP" . 13) ("CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_TP_THREE_POSITION_ENABLING_STOP" . 14)
    ("CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IMMI_EMERGENCY_STOP" . 15) ("CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IMMI_SAFEGUARD_STOP" . 16) ("CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_WAITING_FOR_PARAMETERS" . 17) ("CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_AUTOMATIC_MODE_SAFEGUARD_STOP" . 18)
    ("CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_SAFEGUARD_STOP" . 19) ("CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_EMERGENCY_STOP" . 20) ("CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SAFETY_API_SAFEGUARD_STOP" . 22) ("CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IO_PLANE_STOP" . 23)
    ("CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_PROGRAMMER" . "PROGRAMMER") ("CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_OPERATOR" . "OPERATOR") ("CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_NONE" . "NONE") ("CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_LOCKED" . "LOCKED")
    ("CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_RESTRICTED" . "RESTRICTED") ("CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_CONTROLLER" . "controller") ("CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_SOFTWARE" . "software") ("CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_SYSTEM" . "system")
    ("CONST_UR_MSGS_MSG_ANALOG_CURRENT" . 0) ("CONST_UR_MSGS_MSG_ANALOG_VOLTAGE" . 1) ("CONST_UR_MSGS_MSG_TOOLDATAMSG_ANALOG_INPUT_RANGE_CURRENT" . 0) ("CONST_UR_MSGS_MSG_TOOLDATAMSG_ANALOG_INPUT_RANGE_VOLTAGE" . 1)
    ("CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_BOOTLOADER_MODE" . 249) ("CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_RUNNING_MODE" . 253) ("CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_IDLE_MODE" . 255) ("CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_TCP_TO_ORIGIN" . 1)
    ("CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_NO_TRANSFORM" . 2) ("CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_TCP_VELOCITY_TO_X_Y" . 3) ("CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_AOUT0" . 0) ("CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_AOUT1" . 1)
    ("CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT0" . 0) ("CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT1" . 1) ("CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT2" . 2) ("CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT3" . 3)
    ("CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT4" . 4) ("CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT5" . 5) ("CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT6" . 6) ("CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT7" . 7)
    ("CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT0" . 8) ("CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT1" . 9) ("CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT2" . 10) ("CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT3" . 11)
    ("CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT4" . 12) ("CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT5" . 13) ("CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT6" . 14) ("CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT7" . 15)
    ("CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_DOUT0" . 16) ("CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_DOUT1" . 17) ("CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT0" . 18) ("CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT1" . 19)
    ("CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT2" . 20) ("CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT3" . 21) ("CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_DIGITAL_OUT" . 1) ("CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_FLAG" . 2)
    ("CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_ANALOG_OUT" . 3) ("CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_TOOL_VOLTAGE" . 4) ("CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_TOOL_VOLTAGE_T2" . 5) ("CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_OFF" . 0)
    ("CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_ON" . 1) ("CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_0V" . 0) ("CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_12V" . 12) ("CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_24V" . 24)
    ("CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_48V" . 48) ("CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_GOAL_TOOL_CONTACT" . 0) ("CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_SUCCESSFUL" . 0) ("CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_INVALID_GOAL" . -1)
    ("CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_INVALID_JOINTS" . -2) ("CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_OLD_HEADER_TIMESTAMP" . -3) ("CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_PATH_TOLERANCE_VIOLATED" . -4) ("CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_GOAL_TOLERANCE_VIOLATED" . -5)
    ("CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_TRIGGERED" . 0) ("CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_NOT_TRIGGERED" . 1)
  ))
(defparameter *official-records*
  '(
    "ur_dashboard_msgs/msg/OperationalMode" "ur_dashboard_msgs/msg/ProgramInformation" "ur_dashboard_msgs/msg/ProgramState" "ur_dashboard_msgs/msg/RobotMode"
    "ur_dashboard_msgs/msg/SafetyMode" "ur_dashboard_msgs/msg/SafetyStatus" "ur_dashboard_msgs/msg/UserRole" "ur_dashboard_msgs/msg/VersionInformation"
    "ur_dashboard_msgs/srv/AddToLog_Request" "ur_dashboard_msgs/srv/AddToLog_Response" "ur_dashboard_msgs/srv/DownloadProgram_Request" "ur_dashboard_msgs/srv/DownloadProgram_Response"
    "ur_dashboard_msgs/srv/DownloadSupportFile_Request" "ur_dashboard_msgs/srv/DownloadSupportFile_Response" "ur_dashboard_msgs/srv/GenerateFlightReport_Request" "ur_dashboard_msgs/srv/GenerateFlightReport_Response"
    "ur_dashboard_msgs/srv/GenerateSupportFile_Request" "ur_dashboard_msgs/srv/GenerateSupportFile_Response" "ur_dashboard_msgs/srv/GetLoadedProgram_Request" "ur_dashboard_msgs/srv/GetLoadedProgram_Response"
    "ur_dashboard_msgs/srv/GetOperationalMode_Request" "ur_dashboard_msgs/srv/GetOperationalMode_Response" "ur_dashboard_msgs/srv/GetPolyScopeVersion_Request" "ur_dashboard_msgs/srv/GetPolyScopeVersion_Response"
    "ur_dashboard_msgs/srv/GetProgramState_Request" "ur_dashboard_msgs/srv/GetProgramState_Response" "ur_dashboard_msgs/srv/GetPrograms_Request" "ur_dashboard_msgs/srv/GetPrograms_Response"
    "ur_dashboard_msgs/srv/GetRobotMode_Request" "ur_dashboard_msgs/srv/GetRobotMode_Response" "ur_dashboard_msgs/srv/GetRobotModel_Request" "ur_dashboard_msgs/srv/GetRobotModel_Response"
    "ur_dashboard_msgs/srv/GetSafetyMode_Request" "ur_dashboard_msgs/srv/GetSafetyMode_Response" "ur_dashboard_msgs/srv/GetSafetyStatus_Request" "ur_dashboard_msgs/srv/GetSafetyStatus_Response"
    "ur_dashboard_msgs/srv/GetSerialNumber_Request" "ur_dashboard_msgs/srv/GetSerialNumber_Response" "ur_dashboard_msgs/srv/GetUserRole_Request" "ur_dashboard_msgs/srv/GetUserRole_Response"
    "ur_dashboard_msgs/srv/IsInRemoteControl_Request" "ur_dashboard_msgs/srv/IsInRemoteControl_Response" "ur_dashboard_msgs/srv/IsProgramRunning_Request" "ur_dashboard_msgs/srv/IsProgramRunning_Response"
    "ur_dashboard_msgs/srv/IsProgramSaved_Request" "ur_dashboard_msgs/srv/IsProgramSaved_Response" "ur_dashboard_msgs/srv/Load_Request" "ur_dashboard_msgs/srv/Load_Response"
    "ur_dashboard_msgs/srv/Popup_Request" "ur_dashboard_msgs/srv/Popup_Response" "ur_dashboard_msgs/srv/RawRequest_Request" "ur_dashboard_msgs/srv/RawRequest_Response"
    "ur_dashboard_msgs/srv/SetOperationalMode_Request" "ur_dashboard_msgs/srv/SetOperationalMode_Response" "ur_dashboard_msgs/srv/SetUserRole_Request" "ur_dashboard_msgs/srv/SetUserRole_Response"
    "ur_dashboard_msgs/srv/UploadProgram_Request" "ur_dashboard_msgs/srv/UploadProgram_Response" "ur_dashboard_msgs/action/SetMode_Goal" "ur_dashboard_msgs/action/SetMode_Result"
    "ur_dashboard_msgs/action/SetMode_Feedback" "ur_msgs/msg/Analog" "ur_msgs/msg/Digital" "ur_msgs/msg/FrictionModelParameters"
    "ur_msgs/msg/IOStates" "ur_msgs/msg/MasterboardDataMsg" "ur_msgs/msg/RobotModeDataMsg" "ur_msgs/msg/RobotStateRTMsg"
    "ur_msgs/msg/ToolDataMsg" "ur_msgs/msg/ToolDataT1Msg" "ur_msgs/msg/ToolDataT2Msg" "ur_msgs/srv/GetRobotSoftwareVersion_Request"
    "ur_msgs/srv/GetRobotSoftwareVersion_Response" "ur_msgs/srv/SetAnalogOutput_Request" "ur_msgs/srv/SetAnalogOutput_Response" "ur_msgs/srv/SetForceMode_Request"
    "ur_msgs/srv/SetForceMode_Response" "ur_msgs/srv/SetFrictionModelParameters_Request" "ur_msgs/srv/SetFrictionModelParameters_Response" "ur_msgs/srv/SetGravity_Request"
    "ur_msgs/srv/SetGravity_Response" "ur_msgs/srv/SetIO_Request" "ur_msgs/srv/SetIO_Response" "ur_msgs/srv/SetPayload_Request"
    "ur_msgs/srv/SetPayload_Response" "ur_msgs/srv/SetSpeedSliderFraction_Request" "ur_msgs/srv/SetSpeedSliderFraction_Response" "ur_msgs/action/FollowJointTrajectoryUntil_Goal"
    "ur_msgs/action/FollowJointTrajectoryUntil_Result" "ur_msgs/action/FollowJointTrajectoryUntil_Feedback" "ur_msgs/action/SendScript_Goal" "ur_msgs/action/SendScript_Result"
    "ur_msgs/action/SendScript_Feedback" "ur_msgs/action/ToolContact_Goal" "ur_msgs/action/ToolContact_Result" "ur_msgs/action/ToolContact_Feedback"
  ))
(defparameter *routes*
  '(
    "/universal_robots/read" "/universal_robots/call" "/universal_robots/publish"
  ))
(defparameter *rt-operations*
  '(
  ))
(defparameter *feedback-routes* '(
    "/universal_robots/read"
  ))
(defparameter *command-routes* '(
    "/universal_robots/call" "/universal_robots/publish"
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
(defparameter *sample-frame* #(0 1 0 0 3))
(defparameter *record-fields*
  (list
   (list :status 0 0 4 1 nil #(3))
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
      (funcall (robot-client-transport client) "universal_robots.version")
      *default-version*))

(defun robot-profile (client)
  (if (not *has-profile*) 0
      (if (robot-client-transport client)
          (funcall (robot-client-transport client) "universal_robots.profile")
          *default-profile-id*)))

(defun robot-encode-wire (client type-id payload &optional big-endian)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "universal_robots.wire.encode" type-id big-endian (robot-client-memory-index client) payload)
      (values 0 (copy-seq payload))))

(defun robot-decode-wire (client type-id wire &optional rmw-buffer)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "universal_robots.wire.decode" type-id rmw-buffer (robot-client-memory-index client) wire)
      (values 0 (copy-seq wire))))

(defun robot-feedback-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "universal_robots.feedback.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-feedback-take (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "universal_robots.feedback.take" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 #())))

(defun robot-command-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "universal_robots.command.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-command-result (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "universal_robots.command.result" (robot-client-capability client) (robot-client-memory-index client) req)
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

(defparameter *domain-dof* 6)
(defparameter *domain-control-hz* 500)
(defparameter *ur-mode-power-off* 3)
(defparameter *ur-mode-idle* 5)
(defparameter *ur-mode-running* 7)
(defparameter *ur-safety-normal* 1)
(defparameter *ur-safety-protective-stop* 3)
(defparameter *ur-prog-stopped* 0)
(defparameter *ur-prog-playing* 1)
(defparameter *ur-tool-voltage-24v* 24)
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
;; Record UrDashboardModeCmd: UR Dashboard PowerOn, BrakeRelease, LoadProgram, and Play command
(defstruct ur-dashboard-mode-cmd (dashboard-op-code 1) (robot-mode-target 7) (safety-reset-bit 1) (program-slot-id 12) (speed-slider-pct 80))
(defun ur-dashboard-mode-cmd-validate (r)
  (and (ur-dashboard-mode-cmd-p r) (let ((v (ur-dashboard-mode-cmd-dashboard-op-code r))) (and (integerp v) (<= 0 v 8))) (let ((v (ur-dashboard-mode-cmd-robot-mode-target r))) (and (integerp v) (<= 0 v 8))) (let ((v (ur-dashboard-mode-cmd-safety-reset-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (ur-dashboard-mode-cmd-program-slot-id r))) (and (integerp v) (<= 0 v 1024))) (let ((v (ur-dashboard-mode-cmd-speed-slider-pct r))) (and (integerp v) (<= 1 v 100)))))
(defun ur-dashboard-mode-cmd-encode (r)
  (when (ur-dashboard-mode-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1465000449)
      (wros-write-i32-le out 4 (ur-dashboard-mode-cmd-dashboard-op-code r))
      (wros-write-i32-le out 8 (ur-dashboard-mode-cmd-robot-mode-target r))
      (wros-write-i32-le out 12 (ur-dashboard-mode-cmd-safety-reset-bit r))
      (wros-write-i32-le out 16 (ur-dashboard-mode-cmd-program-slot-id r))
      (wros-write-i32-le out 20 (ur-dashboard-mode-cmd-speed-slider-pct r))
      out)))
(defun ur-dashboard-mode-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1465000449))
    (let ((r (make-ur-dashboard-mode-cmd :dashboard-op-code (wros-read-i32-le b 4) :robot-mode-target (wros-read-i32-le b 8) :safety-reset-bit (wros-read-i32-le b 12) :program-slot-id (wros-read-i32-le b 16) :speed-slider-pct (wros-read-i32-le b 20))))
      (when (ur-dashboard-mode-cmd-validate r) r))))
;; Record UrRtdeServoJCmd: 500Hz UR RTDE servoJ joint angle, velocity, and lookahead frame
(defstruct ur-rtde-servo-j-cmd (axis-index 2) (q-des-mrad 1570) (dq-des-mrad-s 900) (lookahead-ms 100) (gain-p 300))
(defun ur-rtde-servo-j-cmd-validate (r)
  (and (ur-rtde-servo-j-cmd-p r) (let ((v (ur-rtde-servo-j-cmd-axis-index r))) (and (integerp v) (<= 0 v 5))) (let ((v (ur-rtde-servo-j-cmd-q-des-mrad r))) (and (integerp v) (<= -6283 v 6283))) (let ((v (ur-rtde-servo-j-cmd-dq-des-mrad-s r))) (and (integerp v) (<= -3300 v 3300))) (let ((v (ur-rtde-servo-j-cmd-lookahead-ms r))) (and (integerp v) (<= 30 v 200))) (let ((v (ur-rtde-servo-j-cmd-gain-p r))) (and (integerp v) (<= 100 v 2000)))))
(defun ur-rtde-servo-j-cmd-encode (r)
  (when (ur-rtde-servo-j-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1465000450)
      (wros-write-i32-le out 4 (ur-rtde-servo-j-cmd-axis-index r))
      (wros-write-i32-le out 8 (ur-rtde-servo-j-cmd-q-des-mrad r))
      (wros-write-i32-le out 12 (ur-rtde-servo-j-cmd-dq-des-mrad-s r))
      (wros-write-i32-le out 16 (ur-rtde-servo-j-cmd-lookahead-ms r))
      (wros-write-i32-le out 20 (ur-rtde-servo-j-cmd-gain-p r))
      out)))
(defun ur-rtde-servo-j-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1465000450))
    (let ((r (make-ur-rtde-servo-j-cmd :axis-index (wros-read-i32-le b 4) :q-des-mrad (wros-read-i32-le b 8) :dq-des-mrad-s (wros-read-i32-le b 12) :lookahead-ms (wros-read-i32-le b 16) :gain-p (wros-read-i32-le b 20))))
      (when (ur-rtde-servo-j-cmd-validate r) r))))
;; Record UrToolIoPayloadCmd: UR tool 24V power, digital/analog outputs, and payload mass
(defstruct ur-tool-io-payload-cmd (tool-voltage-v 24) (dout-pin-idx 2) (dout-level-bit 1) (payload-mass-g 1250) (aout-permille 500))
(defun ur-tool-io-payload-cmd-validate (r)
  (and (ur-tool-io-payload-cmd-p r) (let ((v (ur-tool-io-payload-cmd-tool-voltage-v r))) (and (integerp v) (<= 0 v 24))) (let ((v (ur-tool-io-payload-cmd-dout-pin-idx r))) (and (integerp v) (<= 0 v 17))) (let ((v (ur-tool-io-payload-cmd-dout-level-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (ur-tool-io-payload-cmd-payload-mass-g r))) (and (integerp v) (<= 0 v 20000))) (let ((v (ur-tool-io-payload-cmd-aout-permille r))) (and (integerp v) (<= 0 v 1000)))))
(defun ur-tool-io-payload-cmd-encode (r)
  (when (ur-tool-io-payload-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1465000451)
      (wros-write-i32-le out 4 (ur-tool-io-payload-cmd-tool-voltage-v r))
      (wros-write-i32-le out 8 (ur-tool-io-payload-cmd-dout-pin-idx r))
      (wros-write-i32-le out 12 (ur-tool-io-payload-cmd-dout-level-bit r))
      (wros-write-i32-le out 16 (ur-tool-io-payload-cmd-payload-mass-g r))
      (wros-write-i32-le out 20 (ur-tool-io-payload-cmd-aout-permille r))
      out)))
(defun ur-tool-io-payload-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1465000451))
    (let ((r (make-ur-tool-io-payload-cmd :tool-voltage-v (wros-read-i32-le b 4) :dout-pin-idx (wros-read-i32-le b 8) :dout-level-bit (wros-read-i32-le b 12) :payload-mass-g (wros-read-i32-le b 16) :aout-permille (wros-read-i32-le b 20))))
      (when (ur-tool-io-payload-cmd-validate r) r))))
;; Record UrRtdeReceiveTelemetry: UR Dashboard SafetyStatus, RobotMode, and actual RTDE q telemetry
(defstruct ur-rtde-receive-telemetry (robot-mode-code 7) (safety-mode-code 1) (program-running 1) (actual-q-mrad 1569) (speed-scaling-pct 80))
(defun ur-rtde-receive-telemetry-validate (r)
  (and (ur-rtde-receive-telemetry-p r) (let ((v (ur-rtde-receive-telemetry-robot-mode-code r))) (and (integerp v) (<= 0 v 8))) (let ((v (ur-rtde-receive-telemetry-safety-mode-code r))) (and (integerp v) (<= 1 v 11))) (let ((v (ur-rtde-receive-telemetry-program-running r))) (and (integerp v) (<= 0 v 1))) (let ((v (ur-rtde-receive-telemetry-actual-q-mrad r))) (and (integerp v) (<= -6283 v 6283))) (let ((v (ur-rtde-receive-telemetry-speed-scaling-pct r))) (and (integerp v) (<= 0 v 100)))))
(defun ur-rtde-receive-telemetry-encode (r)
  (when (ur-rtde-receive-telemetry-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1465000452)
      (wros-write-i32-le out 4 (ur-rtde-receive-telemetry-robot-mode-code r))
      (wros-write-i32-le out 8 (ur-rtde-receive-telemetry-safety-mode-code r))
      (wros-write-i32-le out 12 (ur-rtde-receive-telemetry-program-running r))
      (wros-write-i32-le out 16 (ur-rtde-receive-telemetry-actual-q-mrad r))
      (wros-write-i32-le out 20 (ur-rtde-receive-telemetry-speed-scaling-pct r))
      out)))
(defun ur-rtde-receive-telemetry-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1465000452))
    (let ((r (make-ur-rtde-receive-telemetry :robot-mode-code (wros-read-i32-le b 4) :safety-mode-code (wros-read-i32-le b 8) :program-running (wros-read-i32-le b 12) :actual-q-mrad (wros-read-i32-le b 16) :speed-scaling-pct (wros-read-i32-le b 20))))
      (when (ur-rtde-receive-telemetry-validate r) r))))
;; Subsystem UrDashboardClient: ur_dashboard_msgs::srv::RawRequest / Load / Play
(defstruct ur-dashboard-client client (next-seq 1))
(defun ur-dashboard-client-power-on-and-release-brakes (s cmd)
  (let ((wire (ur-dashboard-mode-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (ur-dashboard-client-next-seq s))) (incf (ur-dashboard-client-next-seq s)) (robot-submit-command-seq (ur-dashboard-client-client s) seq wire)))))
;; Subsystem UrRtdeControlClient: ur_rtde::RTDEControlInterface::servoJ / moveJ
(defstruct ur-rtde-control-client client (next-seq 1))
(defun ur-rtde-control-client-send-rtde-servo-j (s cmd)
  (let ((wire (ur-rtde-servo-j-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (ur-rtde-control-client-next-seq s))) (incf (ur-rtde-control-client-next-seq s)) (robot-submit-command-seq (ur-rtde-control-client-client s) seq wire)))))
;; Subsystem UrToolIoClient: ur_msgs::srv::SetIO / SetPayload
(defstruct ur-tool-io-client client (next-seq 1))
(defun ur-tool-io-client-set-tool-voltage-and-payload (s cmd)
  (let ((wire (ur-tool-io-payload-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (ur-tool-io-client-next-seq s))) (incf (ur-tool-io-client-next-seq s)) (robot-submit-command-seq (ur-tool-io-client-client s) seq wire)))))
;; Subsystem UrRtdeReceiveClient: ur_dashboard_msgs::msg::SafetyStatus / RTDE
(defstruct ur-rtde-receive-client client (next-seq 1))
(defun ur-rtde-receive-client-read-rtde-and-safety-status (s cmd)
  (let ((wire (ur-rtde-receive-telemetry-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (ur-rtde-receive-client-next-seq s))) (incf (ur-rtde-receive-client-next-seq s)) (robot-submit-feedback-seq (ur-rtde-receive-client-client s) seq wire)))))
(defparameter *mujoco-submit-bytes* 288)
(defparameter *mujoco-result-bytes* 40)
(defparameter *mujoco-status-out-of-range* 13)
(defparameter *mujoco-nq* 6)
(defparameter *mujoco-nv* 6)
(defparameter *mujoco-nu* 6)
(defparameter *mujoco-direct-steps* 128)
(defparameter *native-method-chunks*
  (list
    ",RTDEControlInterface::moveJ,RTDEControlInterface::moveL,RTDEControlInterface::servoJ,RTDEControlInterface::speedJ,RTDEControlInterface::stopJ,RTDEControlInterface::setPayload,RTDEControlInterface::zeroFtSensor,RTDEReceiveInterface::getActualQ,RTDEReceiveInterface::getRobotMode,RTDEReceiveInterface::getSafetyMode,DashboardClient::powerOn,DashboardClient::brakeRelease,DashboardClient::play,DashboardClient::stop,DashboardClient::unlockProtectiveStop,RTDEIOInterface::setStandardDigitalOut,"
  ))
(defparameter *native-group-chunks*
  (list
    ",ur_dashboard_msgs,ur_msgs,"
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
