;; Complete Common Lisp (SBCL) robot bindings, ObservationRecord, DriverEnvelope, and RobotClient for abb.
(unless (find-package :uwrosv2-obs) (load "uwrosv2/platform/abb/observation.lisp" :verbose nil :print nil))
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
           :*abb-rws-opmode-init*
           :*abb-rws-opmode-auto*
           :*abb-rws-opmode-manual-reduced*
           :*abb-egm-state-stopped*
           :*abb-egm-state-running*
           :*abb-motors-off*
           :*abb-motors-on*
           :*abb-rapid-exec-running*
           :abb-rws-state-cmd :make-abb-rws-state-cmd :abb-rws-state-cmd-validate :abb-rws-state-cmd-encode :abb-rws-state-cmd-decode
           :abb-egm-joint-cmd :make-abb-egm-joint-cmd :abb-egm-joint-cmd-validate :abb-egm-joint-cmd-encode :abb-egm-joint-cmd-decode
           :abb-rapid-io-cmd :make-abb-rapid-io-cmd :abb-rapid-io-cmd-validate :abb-rapid-io-cmd-encode :abb-rapid-io-cmd-decode
           :abb-egm-controller-telemetry :make-abb-egm-controller-telemetry :abb-egm-controller-telemetry-validate :abb-egm-controller-telemetry-encode :abb-egm-controller-telemetry-decode
           :make-abb-rws-state-machine-client :abb-rws-state-machine-client-set-auto-motors-and-rapid
           :make-abb-egm-guidance-client :abb-egm-guidance-client-send-egm-joint-reference
           :make-abb-rapid-io-client :abb-rapid-io-client-write-signal-and-symbol
           :make-abb-controller-monitor-client :abb-controller-monitor-client-monitor-controller-state
           :*mujoco-submit-bytes* :*mujoco-result-bytes* :*mujoco-status-out-of-range*
           :*mujoco-nq* :*mujoco-nv* :*mujoco-nu* :*mujoco-direct-steps*
           :has-native-method :has-native-group
           :mujoco-admit-target-mrad :mujoco-compute-pd-milli
           :mujoco-encode-driver-submit :mujoco-decode-driver-result
           ))
(in-package :uwrosv2-robot)
(defparameter *extension-module* "uwvm_ros_v2.platform_extension.abb.v1")
(defparameter *default-version* 1280)
(defparameter *default-profile-id* 66756009)
(defparameter *has-profile* t)
(defparameter *has-rt* nil)
(defparameter *profile-count* 2)
(defparameter *wire-type-count* 3)
(defparameter *official-record-count* 139)
(defparameter *official-constant-count* 127)
(defparameter *route-count* 6)
(defparameter *route-sample-count* 6)
(defparameter *feedback-route-count* 2)
(defparameter *command-route-count* 4)
(defparameter *rt-op-count* 0)
(defparameter *native-method-count* 286)
(defparameter *operations*
  '(
    "abb.version" "abb.profile" "abb.wire.decode" "abb.wire.encode"
    "abb.feedback.submit" "abb.feedback.take" "abb.command.submit" "abb.command.result"
  ))
(defparameter *profiles*
  '(
    ("PROFILE_ABB_ROBOT_DRIVER_0_5_0" . 66756009) ("PROFILE_ABB_ROS2_1_0_0" . 1147717684)
  ))
(defparameter *wire-types*
  '(
    ("WIRE_TYPE_ABB_RAPID_MSGS_POS" . 1) ("WIRE_TYPE_ABB_RAPID_MSGS_ORIENT" . 2) ("WIRE_TYPE_ABB_RAPID_MSGS_POSE" . 3)
  ))
(defparameter *official-constants*
  '(
    ("CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_UNDEFINED" . 1) ("CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_ERROR" . 2) ("CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_STOPPED" . 3) ("CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_RUNNING" . 4)
    ("CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_MOTORS_UNDEFINED" . 1) ("CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_MOTORS_ON" . 2) ("CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_MOTORS_OFF" . 3) ("CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_RAPID_UNDEFINED" . 1)
    ("CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_RAPID_STOPPED" . 2) ("CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_RAPID_RUNNING" . 3) ("CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_UNKNOWN" . 1) ("CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_IDLE" . 2)
    ("CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_INITIALIZE" . 3) ("CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_RUN_RAPID_ROUTINE" . 4) ("CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_RUN_EGM_ROUTINE" . 5) ("CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_UNKNOWN" . 1)
    ("CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_NONE" . 2) ("CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_RUN_JOINT" . 3) ("CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_RUN_POSE" . 4) ("CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_STOP" . 5)
    ("CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_START_STREAM" . 6) ("CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_STOP_STREAM" . 7) ("CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_UNKNOWN" . 1) ("CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_NONE" . 2)
    ("CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_INITIALIZE" . 3) ("CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_CALIBRATE" . 4) ("CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_MOVE_TO" . 5) ("CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_GRIP_IN" . 6)
    ("CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_GRIP_OUT" . 7) ("CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_ON_1" . 8) ("CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_ON_2" . 9) ("CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_OFF_1" . 10)
    ("CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_OFF_2" . 11) ("CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_ON_1" . 12) ("CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_ON_2" . 13) ("CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_OFF_1" . 14)
    ("CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_OFF_2" . 15) ("CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_UNKNOWN" . 1) ("CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_READY" . 2) ("CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_STOPPED" . 3)
    ("CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_STARTED" . 4) ("CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_UNINITIALIZED" . 5) ("CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SUCCESS" . "") ("CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SUCCESS" . 1)
    ("CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_FAILED" . "Service failed (e.g. timeout or resource not found, see the DEBUG log for details)") ("CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_FAILED" . 2) ("CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SERVER_IS_BUSY" . "Server is busy") ("CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SERVER_IS_BUSY" . 1001)
    ("CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_FILENAME" . "Filename is empty") ("CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_FILENAME" . 2001) ("CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_SIGNAL_NAME" . "Signal name is empty") ("CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_SIGNAL_NAME" . 2002)
    ("CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_RAPID_TASK_NAME" . "RAPID task name is empty") ("CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_RAPID_TASK_NAME" . 2003) ("CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_RAPID_MODULE_NAME" . "RAPID module name is empty") ("CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_RAPID_MODULE_NAME" . 2004)
    ("CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_RAPID_SYMBOL_NAME" . "RAPID symbol name is empty") ("CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_RAPID_SYMBOL_NAME" . 2005) ("CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_NOT_IN_AUTO_MODE" . "Robot controller is not in AUTO mode") ("CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_NOT_IN_AUTO_MODE" . 3001)
    ("CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_MOTORS_ARE_OFF" . "Motors are off") ("CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_MOTORS_ARE_OFF" . 3002) ("CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_MOTORS_ARE_ON" . "Motors are on") ("CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_MOTORS_ARE_ON" . 3003)
    ("CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RAPID_NOT_STOPPED" . "RAPID has not been stopped") ("CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_RAPID_NOT_STOPPED" . 3004) ("CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RAPID_NOT_RUNNING" . "RAPID is not running") ("CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_RAPID_NOT_RUNNING" . 3005)
    ("CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SM_RUNTIME_STATES_MISSING" . "No runtime states received for any StateMachine Add-In instance") ("CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SM_RUNTIME_STATES_MISSING" . 4001) ("CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SM_UNKNOWN_RAPID_TASK" . "RAPID task not found among known StateMachine Add-In instances") ("CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SM_UNKNOWN_RAPID_TASK" . 4002)
    ("CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SM_UNINITIALIZED" . "StateMachine Add-In instance has not been initialized") ("CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SM_UNINITIALIZED" . 4003) ("CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_UNDEFINED" . 0) ("CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_NONE" . 1)
    ("CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_TCP_ROBOT" . 2) ("CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_ROBOT" . 3) ("CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_SINGLE" . 4) ("CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_MODE_DEACTIVATED" . 0)
    ("CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_MODE_ACTIVATED" . 1) ("CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_UNKNOWN" . 1) ("CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_READY" . 2) ("CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_STOPPED" . 3)
    ("CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_STARTED" . 4) ("CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_UNINITIALIZED" . 5) ("CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_UNDEFINED" . 0) ("CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_COMMAND" . 1)
    ("CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_DATA" . 2) ("CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_CORRECTION" . 3) ("CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_PATH_CORRECTION" . 4) ("CONST_ABB_PROTO_ABB_EGM_EGMMOTORSTATE_MOTORSTATETYPE_MOTORS_UNDEFINED" . 0)
    ("CONST_ABB_PROTO_ABB_EGM_EGMMOTORSTATE_MOTORSTATETYPE_MOTORS_ON" . 1) ("CONST_ABB_PROTO_ABB_EGM_EGMMOTORSTATE_MOTORSTATETYPE_MOTORS_OFF" . 2) ("CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_UNDEFINED" . 0) ("CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_ERROR" . 1)
    ("CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_STOPPED" . 2) ("CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_RUNNING" . 3) ("CONST_ABB_PROTO_ABB_EGM_EGMRAPIDCTRLEXECSTATE_RAPIDCTRLEXECSTATETYPE_RAPID_UNDEFINED" . 0) ("CONST_ABB_PROTO_ABB_EGM_EGMRAPIDCTRLEXECSTATE_RAPIDCTRLEXECSTATETYPE_RAPID_STOPPED" . 1)
    ("CONST_ABB_PROTO_ABB_EGM_EGMRAPIDCTRLEXECSTATE_RAPIDCTRLEXECSTATETYPE_RAPID_RUNNING" . 2) ("CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_MESSAGETYPE_UNDEFINED" . 0) ("CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_MESSAGETYPE_DATA" . 1) ("CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_UNKNOWN" . 0)
    ("CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_6_10_AND_NEWER" . 1) ("CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_BETWEEN_6_AND_6_06_03" . 2) ("CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_BETWEEN_6_07_AND_6_09_02" . 3) ("CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_EGMVERSION_EGM_UNKNOWN" . 0)
    ("CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_EGMVERSION_EGM_1_0" . 1) ("CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_EGMVERSION_EGM_1_1" . 2) ("CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_UNDEFINED" . 0) ("CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_ERROR" . 1)
    ("CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_STOPPED" . 2) ("CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_RUNNING" . 3) ("CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_MOTORSTATE_MOTORS_UNDEFINED" . 0) ("CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_MOTORSTATE_MOTORS_ON" . 1)
    ("CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_MOTORSTATE_MOTORS_OFF" . 2) ("CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_RAPIDEXECUTIONSTATE_RAPID_UNDEFINED" . 0) ("CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_RAPIDEXECUTIONSTATE_RAPID_STOPPED" . 1) ("CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_RAPIDEXECUTIONSTATE_RAPID_RUNNING" . 2)
    ("CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_UNDEFINED" . 0) ("CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_NORMAL" . 1) ("CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_RAMP_DOWN" . 2) ("CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_STATIC_GOAL" . 3)
    ("CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_SUBSTATE_NONE" . 0) ("CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_SUBSTATE_RUNNING" . 1) ("CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_SUBSTATE_FINISHED" . 2)
  ))
(defparameter *official-records*
  '(
    "std_msgs/Header" "abb_egm_msgs/EGMChannelState" "abb_egm_msgs/EGMState" "abb_rapid_msgs/ConfData"
    "abb_rapid_msgs/ExtJoint" "abb_rapid_msgs/RobJoint" "abb_rapid_msgs/JointTarget" "abb_rapid_msgs/Pos"
    "abb_rapid_msgs/Orient" "abb_rapid_msgs/LoadData" "abb_rapid_msgs/Pose" "abb_rapid_msgs/RobTarget"
    "abb_rapid_msgs/ToolData" "abb_rapid_msgs/WObjData" "abb_rapid_sm_addin_msgs/EGMActivateSettings" "abb_rapid_sm_addin_msgs/EGMRunSettings"
    "abb_rapid_sm_addin_msgs/EGMSetupSettings" "abb_rapid_sm_addin_msgs/EGMStopSettings" "abb_rapid_sm_addin_msgs/EGMSettings" "abb_rapid_sm_addin_msgs/StateMachineState"
    "abb_rapid_sm_addin_msgs/RuntimeState" "abb_rapid_sm_addin_msgs/GetEGMSettingsRequest" "abb_rapid_sm_addin_msgs/GetEGMSettingsResponse" "abb_rapid_sm_addin_msgs/SetEGMSettingsRequest"
    "abb_rapid_sm_addin_msgs/SetEGMSettingsResponse" "abb_rapid_sm_addin_msgs/SetRAPIDRoutineRequest" "abb_rapid_sm_addin_msgs/SetRAPIDRoutineResponse" "abb_rapid_sm_addin_msgs/SetSGCommandRequest"
    "abb_rapid_sm_addin_msgs/SetSGCommandResponse" "abb_robot_msgs/MechanicalUnitState" "abb_robot_msgs/RAPIDSymbolPath" "abb_robot_msgs/RAPIDTaskState"
    "abb_robot_msgs/ServiceResponses" "abb_robot_msgs/SystemState" "abb_robot_msgs/GetFileContentsRequest" "abb_robot_msgs/GetFileContentsResponse"
    "abb_robot_msgs/GetIOSignalRequest" "abb_robot_msgs/GetIOSignalResponse" "abb_robot_msgs/GetRAPIDBoolRequest" "abb_robot_msgs/GetRAPIDBoolResponse"
    "abb_robot_msgs/GetRAPIDDnumRequest" "abb_robot_msgs/GetRAPIDDnumResponse" "abb_robot_msgs/GetRAPIDNumRequest" "abb_robot_msgs/GetRAPIDNumResponse"
    "abb_robot_msgs/GetRAPIDStringRequest" "abb_robot_msgs/GetRAPIDStringResponse" "abb_robot_msgs/GetRAPIDSymbolRequest" "abb_robot_msgs/GetRAPIDSymbolResponse"
    "abb_robot_msgs/GetRobotControllerDescriptionRequest" "abb_robot_msgs/GetRobotControllerDescriptionResponse" "abb_robot_msgs/GetSpeedRatioRequest" "abb_robot_msgs/GetSpeedRatioResponse"
    "abb_robot_msgs/SetFileContentsRequest" "abb_robot_msgs/SetFileContentsResponse" "abb_robot_msgs/SetIOSignalRequest" "abb_robot_msgs/SetIOSignalResponse"
    "abb_robot_msgs/SetRAPIDBoolRequest" "abb_robot_msgs/SetRAPIDBoolResponse" "abb_robot_msgs/SetRAPIDDnumRequest" "abb_robot_msgs/SetRAPIDDnumResponse"
    "abb_robot_msgs/SetRAPIDNumRequest" "abb_robot_msgs/SetRAPIDNumResponse" "abb_robot_msgs/SetRAPIDStringRequest" "abb_robot_msgs/SetRAPIDStringResponse"
    "abb_robot_msgs/SetRAPIDSymbolRequest" "abb_robot_msgs/SetRAPIDSymbolResponse" "abb_robot_msgs/SetSpeedRatioRequest" "abb_robot_msgs/SetSpeedRatioResponse"
    "abb_robot_msgs/TriggerWithResultCodeRequest" "abb_robot_msgs/TriggerWithResultCodeResponse" "abb_proto/abb.robot.Header" "abb_proto/abb.robot.RobotControllerDescription"
    "abb_proto/abb.robot.RobotWareVersion" "abb_proto/abb.robot.Cartesian" "abb_proto/abb.robot.Quaternion" "abb_proto/abb.robot.Pose"
    "abb_proto/abb.robot.RobotIndicators" "abb_proto/abb.robot.OptionIndicators" "abb_proto/abb.robot.AddInIndicators" "abb_proto/abb.robot.SystemIndicators"
    "abb_proto/abb.robot.Transmission" "abb_proto/abb.robot.Arm" "abb_proto/abb.robot.Joint" "abb_proto/abb.robot.StandardizedJoint"
    "abb_proto/abb.robot.Single" "abb_proto/abb.robot.Robot" "abb_proto/abb.robot.MechanicalUnit" "abb_proto/abb.robot.MechanicalUnitGroup"
    "abb_proto/abb.robot.RAPIDModule" "abb_proto/abb.robot.RAPIDTask" "abb_proto/abb.egm.EgmHeader" "abb_proto/abb.egm.EgmCartesian"
    "abb_proto/abb.egm.EgmQuaternion" "abb_proto/abb.egm.EgmEuler" "abb_proto/abb.egm.EgmClock" "abb_proto/abb.egm.EgmPose"
    "abb_proto/abb.egm.EgmCartesianSpeed" "abb_proto/abb.egm.EgmJoints" "abb_proto/abb.egm.EgmExternalJoints" "abb_proto/abb.egm.EgmPlanned"
    "abb_proto/abb.egm.EgmSpeedRef" "abb_proto/abb.egm.EgmPathCorr" "abb_proto/abb.egm.EgmFeedBack" "abb_proto/abb.egm.EgmMotorState"
    "abb_proto/abb.egm.EgmMCIState" "abb_proto/abb.egm.EgmRapidCtrlExecState" "abb_proto/abb.egm.EgmTestSignals" "abb_proto/abb.egm.EgmMeasuredForce"
    "abb_proto/abb.egm.EgmRobot" "abb_proto/abb.egm.EgmSensor" "abb_proto/abb.egm.EgmSensorPathCorr" "abb_proto/abb.egm.wrapper.Header"
    "abb_proto/abb.egm.wrapper.Status" "abb_proto/abb.egm.wrapper.Clock" "abb_proto/abb.egm.wrapper.Joints" "abb_proto/abb.egm.wrapper.JointSpace"
    "abb_proto/abb.egm.wrapper.Cartesian" "abb_proto/abb.egm.wrapper.Euler" "abb_proto/abb.egm.wrapper.Quaternion" "abb_proto/abb.egm.wrapper.CartesianPose"
    "abb_proto/abb.egm.wrapper.CartesianVelocity" "abb_proto/abb.egm.wrapper.CartesianSpace" "abb_proto/abb.egm.wrapper.Robot" "abb_proto/abb.egm.wrapper.External"
    "abb_proto/abb.egm.wrapper.Feedback" "abb_proto/abb.egm.wrapper.Planned" "abb_proto/abb.egm.wrapper.Input" "abb_proto/abb.egm.wrapper.Output"
    "abb_proto/abb.egm.wrapper.trajectory.JointGoal" "abb_proto/abb.egm.wrapper.trajectory.CartesianGoal" "abb_proto/abb.egm.wrapper.trajectory.RobotGoal" "abb_proto/abb.egm.wrapper.trajectory.ExternalGoal"
    "abb_proto/abb.egm.wrapper.trajectory.PointGoal" "abb_proto/abb.egm.wrapper.trajectory.RobotPositionGoal" "abb_proto/abb.egm.wrapper.trajectory.RobotVelocityGoal" "abb_proto/abb.egm.wrapper.trajectory.TrajectoryGoal"
    "abb_proto/abb.egm.wrapper.trajectory.StaticPositionGoal" "abb_proto/abb.egm.wrapper.trajectory.StaticVelocityGoal" "abb_proto/abb.egm.wrapper.trajectory.ExecutionProgress"
  ))
(defparameter *routes*
  '(
    "/abb/read" "/abb/read" "/abb/publish" "/abb/call"
    "/abb/call" "/abb/publish"
  ))
(defparameter *rt-operations*
  '(
  ))
(defparameter *feedback-routes* '(
    "/abb/read"
  ))
(defparameter *command-routes* '(
    "/abb/publish" "/abb/call"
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
(defparameter *sample-frame* #(0 0 72 65 0 0 48 192 0 0 0 63))
(defparameter *record-fields*
  (list
   (list :x 0 0 0 4 nil #(0 0 72 65))
   (list :y 1 0 4 4 nil #(0 0 48 192))
   (list :z 2 0 8 4 nil #(0 0 0 63))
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
      (funcall (robot-client-transport client) "abb.version")
      *default-version*))

(defun robot-profile (client)
  (if (not *has-profile*) 0
      (if (robot-client-transport client)
          (funcall (robot-client-transport client) "abb.profile")
          *default-profile-id*)))

(defun robot-encode-wire (client type-id payload &optional big-endian)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "abb.wire.encode" type-id big-endian (robot-client-memory-index client) payload)
      (values 0 (copy-seq payload))))

(defun robot-decode-wire (client type-id wire &optional rmw-buffer)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "abb.wire.decode" type-id rmw-buffer (robot-client-memory-index client) wire)
      (values 0 (copy-seq wire))))

(defun robot-feedback-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "abb.feedback.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-feedback-take (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "abb.feedback.take" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 #())))

(defun robot-command-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "abb.command.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-command-result (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "abb.command.result" (robot-client-capability client) (robot-client-memory-index client) req)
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
(defparameter *domain-control-hz* 250)
(defparameter *abb-rws-opmode-init* 0)
(defparameter *abb-rws-opmode-auto* 1)
(defparameter *abb-rws-opmode-manual-reduced* 2)
(defparameter *abb-egm-state-stopped* 0)
(defparameter *abb-egm-state-running* 2)
(defparameter *abb-motors-off* 0)
(defparameter *abb-motors-on* 1)
(defparameter *abb-rapid-exec-running* 1)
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
;; Record AbbRwsStateCmd: RWS state machine and motor power transition command
(defstruct abb-rws-state-cmd (op-mode-code 1) (motors-state 1) (rapid-exec-flag 1) (sm-addin-state 2) (mech-unit-idx 0))
(defun abb-rws-state-cmd-validate (r)
  (and (abb-rws-state-cmd-p r) (let ((v (abb-rws-state-cmd-op-mode-code r))) (and (integerp v) (<= 0 v 4))) (let ((v (abb-rws-state-cmd-motors-state r))) (and (integerp v) (<= 0 v 2))) (let ((v (abb-rws-state-cmd-rapid-exec-flag r))) (and (integerp v) (<= 0 v 1))) (let ((v (abb-rws-state-cmd-sm-addin-state r))) (and (integerp v) (<= 0 v 8))) (let ((v (abb-rws-state-cmd-mech-unit-idx r))) (and (integerp v) (<= 0 v 7)))))
(defun abb-rws-state-cmd-encode (r)
  (when (abb-rws-state-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464992001)
      (wros-write-i32-le out 4 (abb-rws-state-cmd-op-mode-code r))
      (wros-write-i32-le out 8 (abb-rws-state-cmd-motors-state r))
      (wros-write-i32-le out 12 (abb-rws-state-cmd-rapid-exec-flag r))
      (wros-write-i32-le out 16 (abb-rws-state-cmd-sm-addin-state r))
      (wros-write-i32-le out 20 (abb-rws-state-cmd-mech-unit-idx r))
      out)))
(defun abb-rws-state-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464992001))
    (let ((r (make-abb-rws-state-cmd :op-mode-code (wros-read-i32-le b 4) :motors-state (wros-read-i32-le b 8) :rapid-exec-flag (wros-read-i32-le b 12) :sm-addin-state (wros-read-i32-le b 16) :mech-unit-idx (wros-read-i32-le b 20))))
      (when (abb-rws-state-cmd-validate r) r))))
;; Record AbbEgmJointCmd: 250Hz EGM joint position and speed reference
(defstruct abb-egm-joint-cmd (egm-channel-idx 0) (axis-index 2) (joint-target-mdeg 45000) (speed-ref-mdeg-s 25000) (cond-min-ms 200))
(defun abb-egm-joint-cmd-validate (r)
  (and (abb-egm-joint-cmd-p r) (let ((v (abb-egm-joint-cmd-egm-channel-idx r))) (and (integerp v) (<= 0 v 3))) (let ((v (abb-egm-joint-cmd-axis-index r))) (and (integerp v) (<= 0 v 5))) (let ((v (abb-egm-joint-cmd-joint-target-mdeg r))) (and (integerp v) (<= -180000 v 180000))) (let ((v (abb-egm-joint-cmd-speed-ref-mdeg-s r))) (and (integerp v) (<= -120000 v 120000))) (let ((v (abb-egm-joint-cmd-cond-min-ms r))) (and (integerp v) (<= 1 v 5000)))))
(defun abb-egm-joint-cmd-encode (r)
  (when (abb-egm-joint-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464992002)
      (wros-write-i32-le out 4 (abb-egm-joint-cmd-egm-channel-idx r))
      (wros-write-i32-le out 8 (abb-egm-joint-cmd-axis-index r))
      (wros-write-i32-le out 12 (abb-egm-joint-cmd-joint-target-mdeg r))
      (wros-write-i32-le out 16 (abb-egm-joint-cmd-speed-ref-mdeg-s r))
      (wros-write-i32-le out 20 (abb-egm-joint-cmd-cond-min-ms r))
      out)))
(defun abb-egm-joint-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464992002))
    (let ((r (make-abb-egm-joint-cmd :egm-channel-idx (wros-read-i32-le b 4) :axis-index (wros-read-i32-le b 8) :joint-target-mdeg (wros-read-i32-le b 12) :speed-ref-mdeg-s (wros-read-i32-le b 16) :cond-min-ms (wros-read-i32-le b 20))))
      (when (abb-egm-joint-cmd-validate r) r))))
;; Record AbbRapidIoCmd: RAPID symbol write and digital/analog signal command
(defstruct abb-rapid-io-cmd (signal-port-idx 4) (digital-out-val 1) (analog-mv-out 5000) (rapid-task-idx 0) (symbol-tag-id 101))
(defun abb-rapid-io-cmd-validate (r)
  (and (abb-rapid-io-cmd-p r) (let ((v (abb-rapid-io-cmd-signal-port-idx r))) (and (integerp v) (<= 0 v 63))) (let ((v (abb-rapid-io-cmd-digital-out-val r))) (and (integerp v) (<= 0 v 1))) (let ((v (abb-rapid-io-cmd-analog-mv-out r))) (and (integerp v) (<= -10000 v 10000))) (let ((v (abb-rapid-io-cmd-rapid-task-idx r))) (and (integerp v) (<= 0 v 7))) (let ((v (abb-rapid-io-cmd-symbol-tag-id r))) (and (integerp v) (<= 1 v 99999)))))
(defun abb-rapid-io-cmd-encode (r)
  (when (abb-rapid-io-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464992003)
      (wros-write-i32-le out 4 (abb-rapid-io-cmd-signal-port-idx r))
      (wros-write-i32-le out 8 (abb-rapid-io-cmd-digital-out-val r))
      (wros-write-i32-le out 12 (abb-rapid-io-cmd-analog-mv-out r))
      (wros-write-i32-le out 16 (abb-rapid-io-cmd-rapid-task-idx r))
      (wros-write-i32-le out 20 (abb-rapid-io-cmd-symbol-tag-id r))
      out)))
(defun abb-rapid-io-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464992003))
    (let ((r (make-abb-rapid-io-cmd :signal-port-idx (wros-read-i32-le b 4) :digital-out-val (wros-read-i32-le b 8) :analog-mv-out (wros-read-i32-le b 12) :rapid-task-idx (wros-read-i32-le b 16) :symbol-tag-id (wros-read-i32-le b 20))))
      (when (abb-rapid-io-cmd-validate r) r))))
;; Record AbbEgmControllerTelemetry: ABB controller EGM utilization and RWS motor telemetry
(defstruct abb-egm-controller-telemetry (ctrl-mode-code 1) (egm-util-pct 73) (axis-pos-mdeg 44950) (axis-vel-mdeg-s 12000) (motors-on-bit 1))
(defun abb-egm-controller-telemetry-validate (r)
  (and (abb-egm-controller-telemetry-p r) (let ((v (abb-egm-controller-telemetry-ctrl-mode-code r))) (and (integerp v) (<= 0 v 4))) (let ((v (abb-egm-controller-telemetry-egm-util-pct r))) (and (integerp v) (<= 0 v 100))) (let ((v (abb-egm-controller-telemetry-axis-pos-mdeg r))) (and (integerp v) (<= -180000 v 180000))) (let ((v (abb-egm-controller-telemetry-axis-vel-mdeg-s r))) (and (integerp v) (<= -120000 v 120000))) (let ((v (abb-egm-controller-telemetry-motors-on-bit r))) (and (integerp v) (<= 0 v 1)))))
(defun abb-egm-controller-telemetry-encode (r)
  (when (abb-egm-controller-telemetry-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464992004)
      (wros-write-i32-le out 4 (abb-egm-controller-telemetry-ctrl-mode-code r))
      (wros-write-i32-le out 8 (abb-egm-controller-telemetry-egm-util-pct r))
      (wros-write-i32-le out 12 (abb-egm-controller-telemetry-axis-pos-mdeg r))
      (wros-write-i32-le out 16 (abb-egm-controller-telemetry-axis-vel-mdeg-s r))
      (wros-write-i32-le out 20 (abb-egm-controller-telemetry-motors-on-bit r))
      out)))
(defun abb-egm-controller-telemetry-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464992004))
    (let ((r (make-abb-egm-controller-telemetry :ctrl-mode-code (wros-read-i32-le b 4) :egm-util-pct (wros-read-i32-le b 8) :axis-pos-mdeg (wros-read-i32-le b 12) :axis-vel-mdeg-s (wros-read-i32-le b 16) :motors-on-bit (wros-read-i32-le b 20))))
      (when (abb-egm-controller-telemetry-validate r) r))))
;; Subsystem AbbRwsStateMachineClient: abb::rws::RWSStateMachineInterface::services
(defstruct abb-rws-state-machine-client client (next-seq 1))
(defun abb-rws-state-machine-client-set-auto-motors-and-rapid (s cmd)
  (let ((wire (abb-rws-state-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (abb-rws-state-machine-client-next-seq s))) (incf (abb-rws-state-machine-client-next-seq s)) (robot-submit-command-seq (abb-rws-state-machine-client-client s) seq wire)))))
;; Subsystem AbbEgmGuidanceClient: abb::egm::EGMControllerInterface::write
(defstruct abb-egm-guidance-client client (next-seq 1))
(defun abb-egm-guidance-client-send-egm-joint-reference (s cmd)
  (let ((wire (abb-egm-joint-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (abb-egm-guidance-client-next-seq s))) (incf (abb-egm-guidance-client-next-seq s)) (robot-submit-command-seq (abb-egm-guidance-client-client s) seq wire)))))
;; Subsystem AbbRapidIoClient: abb::rws::RWSInterface::setIOSignal
(defstruct abb-rapid-io-client client (next-seq 1))
(defun abb-rapid-io-client-write-signal-and-symbol (s cmd)
  (let ((wire (abb-rapid-io-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (abb-rapid-io-client-next-seq s))) (incf (abb-rapid-io-client-next-seq s)) (robot-submit-command-seq (abb-rapid-io-client-client s) seq wire)))))
;; Subsystem AbbControllerMonitorClient: abb::egm::EGMControllerInterface::read
(defstruct abb-controller-monitor-client client (next-seq 1))
(defun abb-controller-monitor-client-monitor-controller-state (s cmd)
  (let ((wire (abb-egm-controller-telemetry-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (abb-controller-monitor-client-next-seq s))) (incf (abb-controller-monitor-client-next-seq s)) (robot-submit-feedback-seq (abb-controller-monitor-client-client s) seq wire)))))
(defparameter *mujoco-submit-bytes* 288)
(defparameter *mujoco-result-bytes* 40)
(defparameter *mujoco-status-out-of-range* 13)
(defparameter *mujoco-nq* 6)
(defparameter *mujoco-nv* 6)
(defparameter *mujoco-nu* 0)
(defparameter *mujoco-direct-steps* 128)
(defparameter *native-method-chunks*
  (list
    ",Channel::getMechanicalUnitGroupName,Channel::read,Channel::write,Controller::calculate,Controller::update,ControllerMotion::initialize,ControllerMotion::readInputs,ControllerMotion::readOutputs,ControllerMotion::waitForMessage,ControllerMotion::writeInputs,ControllerMotion::writeOutputs,EGM::getCurrentAction,EGM::getSettings,EGM::setSettings,EGM::signalEGMStartJoint,EGM::signalEGMStartPose,EGM::signalEGMStartStream,EGM::signalEGMStop,EGM::signalEGMStopStream,EGMBaseInterface::getConfiguration,EGMBaseInterface::getStatus,EGMBaseInterface::isConnected,EGMBaseInterface::isInitialized,EGMBaseInterface::setConfiguration,EGMControllerInterface::read,EGMControllerInterface::waitForMessage,EGMControllerInterface::write,EGMInterpolator::evaluate,EGMInterpolator::getDuration,EGMInterpolator::update,EGMLogger::add,EGMLogger::calculateTimeLogged,EGMLogger::flush,EGMManager::read,EGMManager::waitForMessage,EGMManager::write,EGMStateController::init,EGMStateController::starting,EGMStateController::stopping,EGMStateController::update,EGMTrajectoryInterface::addTrajectory,EGMTrajectoryInterface::finishStaticGoal,EGMTrajectoryInterface::getConfiguration,EGMTrajectoryInterface::resumeTrajectory,EGMTrajectoryInterface::retrieveExecutionProgress,EGMTrajectoryInterface::setConfiguration,EGMTrajectoryInterface::setStaticGoal,EGMTrajectoryInterface::startStaticGoal,EGMTrajectoryInterface::stopTrajectory,EGMTrajectoryInterface::updateDurationFactor,InputContainer::current,InputContainer::estimatedSampleTime,InputContainer::extractParsedInformation,InputContainer::initial,InputContainer::isFirstMessage,InputContainer::parseFromArray,InputContainer::previous,InputContainer::statesOk,InputContainer::updatePrevious,Main::getCurrentState,Main::isStateIdle,Main::isStationary,"
    ",MotionStep::conditionMet,MotionStep::evaluateInterpolator,MotionStep::interpolationDurationReached,MotionStep::prepareNormalGoal,MotionStep::prepareRampDownGoal,MotionStep::prepareStaticGoal,MotionStep::resetMotionStep,MotionStep::updateConfigurations,MotionStep::updateInterpolator,OutputContainer::clearReply,OutputContainer::constructReply,OutputContainer::generateDemoOutputs,OutputContainer::prepareOutputs,OutputContainer::previous,OutputContainer::reply,OutputContainer::sequenceNumber,OutputContainer::updatePrevious,POCOClient::findSubstringContent,POCOClient::httpDelete,POCOClient::httpGet,POCOClient::httpPost,POCOClient::httpPut,POCOClient::setHTTPTimeout,POCOClient::webSocketConnect,POCOClient::webSocketExist,POCOClient::webSocketReceiveFrame,POCOClient::webSocketShutdown,RAPID::runCallByVar,RAPID::runModuleLoad,RAPID::runModuleUnload,RAPID::runMoveAbsJ,RAPID::runMoveJ,RAPID::runMoveToCalibrationPosition,RAPID::setMoveSpeed,RAPID::setRoutineName,RAPID::signalRunRAPIDRoutine,RWSInterface::collectRuntimeInfo,RWSInterface::collectStaticInfo,RWSInterface::deleteFile,RWSInterface::endSubscription,RWSInterface::forceCloseSubscription,RWSInterface::getCFGArms,RWSInterface::getCFGJoints,RWSInterface::getCFGMechanicalUnitGroups,RWSInterface::getCFGMechanicalUnits,RWSInterface::getCFGPresentOptions,RWSInterface::getCFGRobots,RWSInterface::getCFGSingles,RWSInterface::getCFGTransmission,RWSInterface::getFile,RWSInterface::getIOSignal,RWSInterface::getLogText,RWSInterface::getLogTextLatestEvent,RWSInterface::getMechanicalUnitDynamicInfo,RWSInterface::getMechanicalUnitJointTarget,RWSInterface::getMechanicalUnitRobTarget,RWSInterface::getMechanicalUnitStaticInfo,RWSInterface::getPresentRobotWareOptions,RWSInterface::getRAPIDModulesInfo,RWSInterface::getRAPIDSymbolData,"
    ",RWSInterface::getRAPIDTasks,RWSInterface::getSpeedRatio,RWSInterface::getSystemInfo,RWSInterface::isAutoMode,RWSInterface::isMotorsOn,RWSInterface::isRAPIDRunning,RWSInterface::registerLocalUser,RWSInterface::registerRemoteUser,RWSInterface::resetRAPIDProgramPointer,RWSInterface::setHTTPTimeout,RWSInterface::setIOSignal,RWSInterface::setMotorsOff,RWSInterface::setMotorsOn,RWSInterface::setRAPIDSymbolData,RWSInterface::setSpeedRatio,RWSInterface::startRAPIDExecution,RWSInterface::startSubscription,RWSInterface::stopRAPIDExecution,RWSInterface::uploadFile,RWSInterface::waitForSubscriptionEvent,RWSManager::collectAndParseSystemData,RWSManager::collectAndUpdateRuntimeData,RWSManager::debugText,RWSManager::isInterfaceReady,RWSManager::runPriorityService,RWSManager::runService,RWSStateMachineInterface::services,SG::dualBlow1Off,SG::dualBlow1On,SG::dualBlow2Off,SG::dualBlow2On,SG::dualCalibrate,SG::dualGetSettings,SG::dualGripIn,SG::dualGripOut,SG::dualInitialize,SG::dualMoveTo,SG::dualSetSettings,SG::dualVacuum1Off,SG::dualVacuum1On,SG::dualVacuum2Off,SG::dualVacuum2On,SG::leftBlow1Off,SG::leftBlow1On,SG::leftBlow2Off,SG::leftBlow2On,SG::leftCalibrate,SG::leftGetSettings,SG::leftGripIn,SG::leftGripOut,SG::leftInitialize,SG::leftMoveTo,SG::leftSetSettings,SG::leftVacuum1Off,SG::leftVacuum1On,SG::leftVacuum2Off,SG::leftVacuum2On,SG::rightBlow1Off,SG::rightBlow1On,SG::rightBlow2Off,SG::rightBlow2On,SG::rightCalibrate,SG::rightGetSettings,SG::rightGripIn,SG::rightGripOut,SG::rightInitialize,SG::rightMoveTo,SG::rightSetSettings,SG::rightVacuum1Off,SG::rightVacuum1On,SG::rightVacuum2Off,SG::rightVacuum2On,SG::signalRunSGRoutine,Services::egm,Services::main,Services::rapid,Services::sg,Services::utility,Services::watchdog,Slerp::evaluate,Slerp::update,SoftRamp::evaluate,"
    ",SoftRamp::update,SplineConditions::setConditions,SplinePolynomial::evaluate,SplinePolynomial::update,StateManager::activateStateManager,StateManager::getState,StateManager::getSubState,StateManager::mapState,StateManager::mapSubState,StateManager::resetStateManager,StateManager::setPendingState,StateManager::updateState,StateManager::verifyState,SubscriptionResources::add,SubscriptionResources::addIOSignal,SubscriptionResources::addRAPIDPersistantVariable,SubscriptionResources::getResources,SystemDataParser::description,Trajectory::addTrajectoryPointBack,Trajectory::addTrajectoryPointFront,Trajectory::copyTo,Trajectory::retriveNextTrajectoryPoint,Trajectory::size,TrajectoryMotion::addTrajectory,TrajectoryMotion::finishStaticGoal,TrajectoryMotion::generateOutputs,TrajectoryMotion::resumeTrajectory,TrajectoryMotion::retrieveExecutionProgress,TrajectoryMotion::setStaticGoal,TrajectoryMotion::startStaticGoal,TrajectoryMotion::stopTrajectory,TrajectoryMotion::updateConfigurations,TrajectoryMotion::updateDurationFactor,TriBool::isFalse,TriBool::isTrue,TriBool::isUnknown,TriBool::toString,UDPServer::isInitialized,Utility::getBaseFrame,Utility::getCalibrationTarget,Watchdog::isActive,Watchdog::isCheckingExternalStatus,Watchdog::setExternalStatusSignal,Watchdog::signalStopRequest,RWSClient::deleteFile,RWSClient::endSubscription,RWSClient::forceCloseSubscription,RWSClient::getConfigurationInstances,RWSClient::getContollerService,RWSClient::getFile,RWSClient::getIOSignal,RWSClient::getIOSignals,RWSClient::getLogText,RWSClient::getLogTextLatestEvent,RWSClient::getMechanicalUnitDynamicInfo,RWSClient::getMechanicalUnitJointTarget,RWSClient::getMechanicalUnitRobTarget,RWSClient::getMechanicalUnitStaticInfo,RWSClient::getPanelControllerState,RWSClient::getPanelOperationMode,"
    ",RWSClient::getRAPIDExecution,RWSClient::getRAPIDModulesInfo,RWSClient::getRAPIDSymbolData,RWSClient::getRAPIDSymbolProperties,RWSClient::getRAPIDTasks,RWSClient::getRobotWareSystem,RWSClient::getSpeedRatio,RWSClient::logout,RWSClient::parseMessage,RWSClient::registerLocalUser,RWSClient::registerRemoteUser,RWSClient::resetRAPIDProgramPointer,RWSClient::setIOSignal,RWSClient::setMotorsOff,RWSClient::setMotorsOn,RWSClient::setRAPIDSymbolData,RWSClient::setSpeedRatio,RWSClient::startRAPIDExecution,RWSClient::startSubscription,RWSClient::stopRAPIDExecution,RWSClient::uploadFile,RWSClient::waitForSubscriptionEvent,"
  ))
(defparameter *native-group-chunks*
  (list
    ",std_msgs,abb_egm_msgs,abb_rapid_msgs,abb_rapid_sm_addin_msgs,abb_robot_msgs,abb_libegm,abb_librws,abb_egm_rws_managers,abb_robot_driver,"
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
