;; Complete Common Lisp (SBCL) robot bindings, ObservationRecord, DriverEnvelope, and RobotClient for kinova.
(unless (find-package :uwrosv2-obs) (load "uwrosv2/platform/kinova/observation.lisp" :verbose nil :print nil))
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
           :*kortex-servo-single-level*
           :*kortex-servo-low-level*
           :*kortex-arm-ready*
           :*kortex-fault-clear*
           :*kortex-ctrl-position*
           :*kortex-ctrl-torque*
           :*kortex-gripper-position*
           :*kortex-tool-twist*
           :kortex-servoing-mode-cmd :make-kortex-servoing-mode-cmd :kortex-servoing-mode-cmd-validate :kortex-servoing-mode-cmd-encode :kortex-servoing-mode-cmd-decode
           :kortex-cyclic-actuator-cmd :make-kortex-cyclic-actuator-cmd :kortex-cyclic-actuator-cmd-validate :kortex-cyclic-actuator-cmd-encode :kortex-cyclic-actuator-cmd-decode
           :kortex-gripper-finger-cmd :make-kortex-gripper-finger-cmd :kortex-gripper-finger-cmd-validate :kortex-gripper-finger-cmd-encode :kortex-gripper-finger-cmd-decode
           :kortex-cyclic-telemetry :make-kortex-cyclic-telemetry :kortex-cyclic-telemetry-validate :kortex-cyclic-telemetry-encode :kortex-cyclic-telemetry-decode
           :make-kortex-base-config-client :kortex-base-config-client-configure-servoing-and-faults
           :make-kortex-base-cyclic-client :kortex-base-cyclic-client-refresh-cyclic-actuator-cmd
           :make-kortex-gripper-client :kortex-gripper-client-send-gripper-command
           :make-kortex-feedback-telemetry-client :kortex-feedback-telemetry-client-decode-actuator-cyclic-feedback
           :*mujoco-submit-bytes* :*mujoco-result-bytes* :*mujoco-status-out-of-range*
           :*mujoco-nq* :*mujoco-nv* :*mujoco-nu* :*mujoco-direct-steps*
           :has-native-method :has-native-group
           :mujoco-admit-target-mrad :mujoco-compute-pd-milli
           :mujoco-encode-driver-submit :mujoco-decode-driver-result
           ))
(in-package :uwrosv2-robot)
(defparameter *extension-module* "uwvm_ros_v2.platform_extension.kinova.v1")
(defparameter *default-version* 518)
(defparameter *default-profile-id* 1530776326)
(defparameter *has-profile* t)
(defparameter *has-rt* nil)
(defparameter *profile-count* 55)
(defparameter *wire-type-count* 55)
(defparameter *official-record-count* 55)
(defparameter *official-constant-count* 22)
(defparameter *route-count* 11489)
(defparameter *route-sample-count* 16)
(defparameter *feedback-route-count* 1921)
(defparameter *command-route-count* 9568)
(defparameter *rt-op-count* 0)
(defparameter *native-method-count* 601)
(defparameter *operations*
  '(
    "kinova.version" "kinova.profile" "kinova.wire.decode" "kinova.wire.encode"
    "kinova.feedback.submit" "kinova.feedback.take" "kinova.command.submit" "kinova.command.result"
  ))
(defparameter *profiles*
  '(
    ("PROFILE_JACO_1_0_0_1_0_0" . 996754363) ("PROFILE_JACO_1_0_1_1_0_1" . 4252020531) ("PROFILE_JACO_INDIGO_0_0_1" . 2517841796) ("PROFILE_JACO_JACO_0_0_1_0_0_1" . 1537690239)
    ("PROFILE_JACO_KINETIC_0_0_1" . 1110659435) ("PROFILE_JACO_MELODIC_0_0_1" . 2070572997) ("PROFILE_JACO_NOETIC_0_0_1" . 1004187800) ("PROFILE_JACO_V1_1_0_1_1_0" . 2626538407)
    ("PROFILE_JACO_V1_1_1_1_1_1" . 3778592903) ("PROFILE_JACO_V1_2_1_1_2_1" . 237490063) ("PROFILE_KORTEX_2_0_0" . 1316056010) ("PROFILE_KORTEX_2_1_0" . 894343729)
    ("PROFILE_KORTEX_2_2_0" . 2764038676) ("PROFILE_KORTEX_2_3_0" . 2342326395) ("PROFILE_KORTEX_2_5_0" . 161479101) ("PROFILE_KORTEX_2_6_0" . 3631379712)
    ("PROFILE_KORTEX_2_7_0" . 3762116711) ("PROFILE_KORTEX_2_8_0" . 3618856002) ("PROFILE_KORTEX_3_2_0" . 654712647) ("PROFILE_KORTEX_3_3_0" . 544764000)
    ("PROFILE_KORTEX_3_4_0" . 4250127377) ("PROFILE_LINK6_HUMBLE_1_0_0" . 1324670092) ("PROFILE_LINK6_JAZZY_1_0_0" . 1330559455) ("PROFILE_MOVO_KINETIC_1_0_0" . 1002977135)
    ("PROFILE_MOVO_MASTER_1_0_0" . 551253184) ("PROFILE_MOVO_V1_0_0_1_0_0" . 395688067) ("PROFILE_MOVO_V1_1_0_1_1_0" . 1701847651) ("PROFILE_ROS1_1_1_4_1_1_4" . 2728073951)
    ("PROFILE_ROS1_KINETIC_2_2_2" . 233354514) ("PROFILE_ROS1_MELODIC_2_2_2" . 3908212288) ("PROFILE_ROS1_NOETIC_2_2_2" . 1737363909) ("PROFILE_ROS1_V1_1_6_1_1_6" . 1224086875)
    ("PROFILE_ROS1_V2_0_0_2_0_0" . 2412909835) ("PROFILE_ROS1_V2_1_0_2_1_0" . 3121615379) ("PROFILE_ROS1_V2_1_1_2_1_1" . 1120935907) ("PROFILE_ROS1_V2_2_0_2_2_0" . 523281883)
    ("PROFILE_ROS1_V2_2_1_2_2_1" . 1445346019) ("PROFILE_ROS1_V2_2_2_2_2_2" . 3150080011) ("PROFILE_ROS1_V2_3_0_2_3_0" . 3458421539) ("PROFILE_ROS1_V2_5_2_2_5_2" . 3913900867)
    ("PROFILE_ROS2_0_1_0_0_1_0" . 1953192282) ("PROFILE_ROS2_0_2_0_0_2_0" . 2493831218) ("PROFILE_ROS2_0_2_1_0_2_1" . 532909482) ("PROFILE_ROS2_0_2_2_0_2_2" . 1078484162)
    ("PROFILE_ROS2_0_2_3_0_2_3" . 3236675610) ("PROFILE_ROS2_0_2_4_0_2_4" . 3299391026) ("PROFILE_ROS2_0_2_5_0_2_5" . 462246282) ("PROFILE_ROS2_0_2_6_0_2_6" . 1379672706)
    ("PROFILE_ROS2_04_24_2023_FREEZE_0_1_0" . 957899054) ("PROFILE_ROS2_HUMBLE_0_2_3" . 3128152166) ("PROFILE_ROS2_JAZZY_0_2_6" . 1530776326) ("PROFILE_ROS2_MAIN_0_2_5" . 826630046)
    ("PROFILE_VISION1_1_1_4_1_1_4" . 3432281237) ("PROFILE_VISION1_MASTER_1_0_0" . 2160365658) ("PROFILE_VISION2_ROS2_1_0_0" . 1004327165)
  ))
(defparameter *wire-types*
  '(
    ("WIRE_TYPE_EXAMPLE_INTERFACES_MSG_BOOL" . 73513993) ("WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS" . 120001644) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT" . 190631043) ("WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE" . 233314272)
    ("WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3" . 330273489) ("WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_SENDGOAL_REQUEST" . 384301588) ("WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND" . 386927652) ("WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL" . 406361709)
    ("WIRE_TYPE_STD_MSGS_MSG_FLOAT64" . 429464344) ("WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE" . 444847766) ("WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE" . 504552599) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE" . 674125851)
    ("WIRE_TYPE_EXAMPLE_INTERFACES_SRV_TRIGGER_RESPONSE" . 676667939) ("WIRE_TYPE_EXAMPLE_INTERFACES_SRV_TRIGGER_REQUEST" . 828386813) ("WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE" . 856739846) ("WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_GETRESULT_RESPONSE" . 966192562)
    ("WIRE_TYPE_STD_MSGS_MSG_HEADER" . 1051438685) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST" . 1082430533) ("WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE" . 1127843338) ("WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY" . 1303890382)
    ("WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE" . 1385888647) ("WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY" . 1468727807) ("WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_RESULT" . 1954551322) ("WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION" . 2007778622)
    ("WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT" . 2062206021) ("WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION" . 2076999440) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST" . 2078656193) ("WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT" . 2159287147)
    ("WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST" . 2164356777) ("WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY" . 2170580265) ("WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK" . 2443909577) ("WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST" . 2478991880)
    ("WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST" . 2481692989) ("WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE" . 2612483939) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL" . 2709551861) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST" . 2728878210)
    ("WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME" . 2749373673) ("WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE" . 2793640100) ("WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_GETRESULT_REQUEST" . 2795060334) ("WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE" . 2818941008)
    ("WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_GOAL" . 2875813468) ("WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST" . 2975255862) ("WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_FEEDBACKMESSAGE" . 2989102479) ("WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_FEEDBACK" . 3026667480)
    ("WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT" . 3073711352) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE" . 3490289368) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION" . 3542516987) ("WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_SENDGOAL_RESPONSE" . 3604609272)
    ("WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO" . 3610239674) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM" . 3634546013) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE" . 3637406015) ("WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY" . 3690838273)
    ("WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT" . 3732943991) ("WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID" . 4013926049) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK" . 4103457345)
  ))
(defparameter *official-constants*
  '(
    ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED" . 6) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED" . 1) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED" . 5) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING" . 3)
    ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING" . 2) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED" . 4) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN" . 0) ("CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED" . 3)
    ("CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE" . 0) ("CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED" . 1) ("CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID" . 2) ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED" . -5)
    ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL" . -1) ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS" . -2) ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP" . -3) ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED" . -4)
    ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL" . 0) ("CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION" . 5) ("CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION" . 4) ("CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS" . 1)
    ("CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS" . 2) ("CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS" . 3)
  ))
(defparameter *official-records*
  '(
    "action_msgs/msg/GoalInfo" "action_msgs/msg/GoalStatus" "action_msgs/msg/GoalStatusArray" "action_msgs/srv/CancelGoal_Request"
    "action_msgs/srv/CancelGoal_Response" "builtin_interfaces/msg/Duration" "builtin_interfaces/msg/Time" "control_msgs/action/FollowJointTrajectory_Feedback"
    "control_msgs/action/FollowJointTrajectory_FeedbackMessage" "control_msgs/action/FollowJointTrajectory_GetResult_Request" "control_msgs/action/FollowJointTrajectory_GetResult_Response" "control_msgs/action/FollowJointTrajectory_Goal"
    "control_msgs/action/FollowJointTrajectory_Result" "control_msgs/action/FollowJointTrajectory_SendGoal_Request" "control_msgs/action/FollowJointTrajectory_SendGoal_Response" "control_msgs/action/GripperCommand_Feedback"
    "control_msgs/action/GripperCommand_FeedbackMessage" "control_msgs/action/GripperCommand_GetResult_Request" "control_msgs/action/GripperCommand_GetResult_Response" "control_msgs/action/GripperCommand_Goal"
    "control_msgs/action/GripperCommand_Result" "control_msgs/action/GripperCommand_SendGoal_Request" "control_msgs/action/GripperCommand_SendGoal_Response" "control_msgs/action/ParallelGripperCommand_Feedback"
    "control_msgs/action/ParallelGripperCommand_FeedbackMessage" "control_msgs/action/ParallelGripperCommand_GetResult_Request" "control_msgs/action/ParallelGripperCommand_GetResult_Response" "control_msgs/action/ParallelGripperCommand_Goal"
    "control_msgs/action/ParallelGripperCommand_Result" "control_msgs/action/ParallelGripperCommand_SendGoal_Request" "control_msgs/action/ParallelGripperCommand_SendGoal_Response" "control_msgs/msg/GripperCommand"
    "control_msgs/msg/JointComponentTolerance" "control_msgs/msg/JointTolerance" "control_msgs/msg/JointTrajectoryControllerState" "control_msgs/srv/QueryTrajectoryState_Request"
    "control_msgs/srv/QueryTrajectoryState_Response" "example_interfaces/msg/Bool" "example_interfaces/srv/Trigger_Request" "example_interfaces/srv/Trigger_Response"
    "geometry_msgs/msg/Quaternion" "geometry_msgs/msg/Transform" "geometry_msgs/msg/Twist" "geometry_msgs/msg/Vector3"
    "sensor_msgs/msg/JointState" "std_msgs/msg/Float64" "std_msgs/msg/Float64MultiArray" "std_msgs/msg/Header"
    "std_msgs/msg/MultiArrayDimension" "std_msgs/msg/MultiArrayLayout" "trajectory_msgs/msg/JointTrajectory" "trajectory_msgs/msg/JointTrajectoryPoint"
    "trajectory_msgs/msg/MultiDOFJointTrajectory" "trajectory_msgs/msg/MultiDOFJointTrajectoryPoint" "unique_identifier_msgs/msg/UUID"
  ))
(defparameter *routes*
  '(
    "/arm_joint_angles/feedback" "/arm_joint_angles/result" "/arm_joint_angles/status" "/arm_pose/feedback"
    "/arm_pose/result" "/arm_pose/status" "/classic/comm/GetDeviceCount" "/classic/comm/GetDevices"
    "/classic/usbcommand/GetAPIVersion" "/classic/usbcommand/GetActualTrajectoryInfo" "/classic/usbcommand/GetActuatorAcceleration" "/classic/comm/CloseCommunication"
    "/classic/comm/InitCommunication" "/classic/comm/ScanForNewDevice" "/classic/comm/SendPacket" "/classic/comm/SetActiveDevice"
  ))
(defparameter *rt-operations*
  '(
  ))
(defparameter *feedback-routes* '(
    "/arm_joint_angles/feedback" "/arm_joint_angles/result" "/arm_joint_angles/status" "/arm_pose/feedback"
    "/arm_pose/result" "/arm_pose/status"
  ))
(defparameter *command-routes* '(
    "/classic/comm/GetDeviceCount" "/classic/comm/GetDevices" "/classic/usbcommand/GetAPIVersion" "/classic/usbcommand/GetActualTrajectoryInfo"
    "/classic/usbcommand/GetActuatorAcceleration" "/classic/comm/CloseCommunication" "/classic/comm/InitCommunication" "/classic/comm/ScanForNewDevice"
    "/classic/comm/SendPacket" "/classic/comm/SetActiveDevice"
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
(defparameter *sample-frame* #(210 4 0 0 0 0 0 0 150 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 62 66 0 0 41 66 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0))
(defparameter *record-fields*
  (list
   (list :feedback-id-identifier 0 0 0 4 nil #(210 4 0 0))
   (list :jitter-comm 2 0 8 4 nil #(150 0 0 0))
   (list :voltage 7 0 28 4 nil #(0 0 62 66))
   (list :temperature-motor 8 0 32 4 nil #(0 0 41 66))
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
      (funcall (robot-client-transport client) "kinova.version")
      *default-version*))

(defun robot-profile (client)
  (if (not *has-profile*) 0
      (if (robot-client-transport client)
          (funcall (robot-client-transport client) "kinova.profile")
          *default-profile-id*)))

(defun robot-encode-wire (client type-id payload &optional big-endian)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "kinova.wire.encode" type-id big-endian (robot-client-memory-index client) payload)
      (values 0 (copy-seq payload))))

(defun robot-decode-wire (client type-id wire &optional rmw-buffer)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "kinova.wire.decode" type-id rmw-buffer (robot-client-memory-index client) wire)
      (values 0 (copy-seq wire))))

(defun robot-feedback-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "kinova.feedback.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-feedback-take (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "kinova.feedback.take" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 #())))

(defun robot-command-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "kinova.command.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-command-result (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "kinova.command.result" (robot-client-capability client) (robot-client-memory-index client) req)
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

(defparameter *domain-dof* 7)
(defparameter *domain-control-hz* 1000)
(defparameter *kortex-servo-single-level* 2)
(defparameter *kortex-servo-low-level* 3)
(defparameter *kortex-arm-ready* 3)
(defparameter *kortex-fault-clear* 1)
(defparameter *kortex-ctrl-position* 1)
(defparameter *kortex-ctrl-torque* 3)
(defparameter *kortex-gripper-position* 3)
(defparameter *kortex-tool-twist* 2)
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
;; Record KortexServoingModeCmd: Kortex SetServoingMode, ClearFaults, and ActuatorConfig mode
(defstruct kortex-servoing-mode-cmd (servoing-mode-code 3) (ctrl-mode-code 1) (clear-faults-bit 1) (brake-engage-bit 0) (session-id 100))
(defun kortex-servoing-mode-cmd-validate (r)
  (and (kortex-servoing-mode-cmd-p r) (let ((v (kortex-servoing-mode-cmd-servoing-mode-code r))) (and (integerp v) (<= 0 v 4))) (let ((v (kortex-servoing-mode-cmd-ctrl-mode-code r))) (and (integerp v) (<= 0 v 4))) (let ((v (kortex-servoing-mode-cmd-clear-faults-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (kortex-servoing-mode-cmd-brake-engage-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (kortex-servoing-mode-cmd-session-id r))) (and (integerp v) (<= 1 v 99999)))))
(defun kortex-servoing-mode-cmd-encode (r)
  (when (kortex-servoing-mode-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464995841)
      (wros-write-i32-le out 4 (kortex-servoing-mode-cmd-servoing-mode-code r))
      (wros-write-i32-le out 8 (kortex-servoing-mode-cmd-ctrl-mode-code r))
      (wros-write-i32-le out 12 (kortex-servoing-mode-cmd-clear-faults-bit r))
      (wros-write-i32-le out 16 (kortex-servoing-mode-cmd-brake-engage-bit r))
      (wros-write-i32-le out 20 (kortex-servoing-mode-cmd-session-id r))
      out)))
(defun kortex-servoing-mode-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464995841))
    (let ((r (make-kortex-servoing-mode-cmd :servoing-mode-code (wros-read-i32-le b 4) :ctrl-mode-code (wros-read-i32-le b 8) :clear-faults-bit (wros-read-i32-le b 12) :brake-engage-bit (wros-read-i32-le b 16) :session-id (wros-read-i32-le b 20))))
      (when (kortex-servoing-mode-cmd-validate r) r))))
;; Record KortexCyclicActuatorCmd: 1kHz Kinova BaseCyclic actuator position/velocity/torque command
(defstruct kortex-cyclic-actuator-cmd (actuator-idx 2) (cmd-flags 1) (position-mdeg 90000) (velocity-mdeg-s 12000) (torque-mnm 4200))
(defun kortex-cyclic-actuator-cmd-validate (r)
  (and (kortex-cyclic-actuator-cmd-p r) (let ((v (kortex-cyclic-actuator-cmd-actuator-idx r))) (and (integerp v) (<= 0 v 6))) (let ((v (kortex-cyclic-actuator-cmd-cmd-flags r))) (and (integerp v) (<= 0 v 15))) (let ((v (kortex-cyclic-actuator-cmd-position-mdeg r))) (and (integerp v) (<= 0 v 360000))) (let ((v (kortex-cyclic-actuator-cmd-velocity-mdeg-s r))) (and (integerp v) (<= -80000 v 80000))) (let ((v (kortex-cyclic-actuator-cmd-torque-mnm r))) (and (integerp v) (<= -50000 v 50000)))))
(defun kortex-cyclic-actuator-cmd-encode (r)
  (when (kortex-cyclic-actuator-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464995842)
      (wros-write-i32-le out 4 (kortex-cyclic-actuator-cmd-actuator-idx r))
      (wros-write-i32-le out 8 (kortex-cyclic-actuator-cmd-cmd-flags r))
      (wros-write-i32-le out 12 (kortex-cyclic-actuator-cmd-position-mdeg r))
      (wros-write-i32-le out 16 (kortex-cyclic-actuator-cmd-velocity-mdeg-s r))
      (wros-write-i32-le out 20 (kortex-cyclic-actuator-cmd-torque-mnm r))
      out)))
(defun kortex-cyclic-actuator-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464995842))
    (let ((r (make-kortex-cyclic-actuator-cmd :actuator-idx (wros-read-i32-le b 4) :cmd-flags (wros-read-i32-le b 8) :position-mdeg (wros-read-i32-le b 12) :velocity-mdeg-s (wros-read-i32-le b 16) :torque-mnm (wros-read-i32-le b 20))))
      (when (kortex-cyclic-actuator-cmd-validate r) r))))
;; Record KortexGripperFingerCmd: Kinova Robotiq 2F-85 gripper finger position/speed/force
(defstruct kortex-gripper-finger-cmd (gripper-mode-code 3) (finger-id 0) (position-permille 480) (speed-permille 500) (force-permille 350))
(defun kortex-gripper-finger-cmd-validate (r)
  (and (kortex-gripper-finger-cmd-p r) (let ((v (kortex-gripper-finger-cmd-gripper-mode-code r))) (and (integerp v) (<= 1 v 3))) (let ((v (kortex-gripper-finger-cmd-finger-id r))) (and (integerp v) (<= 0 v 1))) (let ((v (kortex-gripper-finger-cmd-position-permille r))) (and (integerp v) (<= 0 v 1000))) (let ((v (kortex-gripper-finger-cmd-speed-permille r))) (and (integerp v) (<= 0 v 1000))) (let ((v (kortex-gripper-finger-cmd-force-permille r))) (and (integerp v) (<= 0 v 1000)))))
(defun kortex-gripper-finger-cmd-encode (r)
  (when (kortex-gripper-finger-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464995843)
      (wros-write-i32-le out 4 (kortex-gripper-finger-cmd-gripper-mode-code r))
      (wros-write-i32-le out 8 (kortex-gripper-finger-cmd-finger-id r))
      (wros-write-i32-le out 12 (kortex-gripper-finger-cmd-position-permille r))
      (wros-write-i32-le out 16 (kortex-gripper-finger-cmd-speed-permille r))
      (wros-write-i32-le out 20 (kortex-gripper-finger-cmd-force-permille r))
      out)))
(defun kortex-gripper-finger-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464995843))
    (let ((r (make-kortex-gripper-finger-cmd :gripper-mode-code (wros-read-i32-le b 4) :finger-id (wros-read-i32-le b 8) :position-permille (wros-read-i32-le b 12) :speed-permille (wros-read-i32-le b 16) :force-permille (wros-read-i32-le b 20))))
      (when (kortex-gripper-finger-cmd-validate r) r))))
;; Record KortexCyclicTelemetry: Kortex ActuatorCyclic_Feedback voltage, current, and torque
(defstruct kortex-cyclic-telemetry (arm-state-code 3) (bus-voltage-mv 24100) (actuator-pos-mdeg 89980) (motor-current-ma 1450) (fault-bank-a 0))
(defun kortex-cyclic-telemetry-validate (r)
  (and (kortex-cyclic-telemetry-p r) (let ((v (kortex-cyclic-telemetry-arm-state-code r))) (and (integerp v) (<= 0 v 8))) (let ((v (kortex-cyclic-telemetry-bus-voltage-mv r))) (and (integerp v) (<= 18000 v 29000))) (let ((v (kortex-cyclic-telemetry-actuator-pos-mdeg r))) (and (integerp v) (<= 0 v 360000))) (let ((v (kortex-cyclic-telemetry-motor-current-ma r))) (and (integerp v) (<= -10000 v 10000))) (let ((v (kortex-cyclic-telemetry-fault-bank-a r))) (and (integerp v) (<= 0 v 65535)))))
(defun kortex-cyclic-telemetry-encode (r)
  (when (kortex-cyclic-telemetry-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464995844)
      (wros-write-i32-le out 4 (kortex-cyclic-telemetry-arm-state-code r))
      (wros-write-i32-le out 8 (kortex-cyclic-telemetry-bus-voltage-mv r))
      (wros-write-i32-le out 12 (kortex-cyclic-telemetry-actuator-pos-mdeg r))
      (wros-write-i32-le out 16 (kortex-cyclic-telemetry-motor-current-ma r))
      (wros-write-i32-le out 20 (kortex-cyclic-telemetry-fault-bank-a r))
      out)))
(defun kortex-cyclic-telemetry-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464995844))
    (let ((r (make-kortex-cyclic-telemetry :arm-state-code (wros-read-i32-le b 4) :bus-voltage-mv (wros-read-i32-le b 8) :actuator-pos-mdeg (wros-read-i32-le b 12) :motor-current-ma (wros-read-i32-le b 16) :fault-bank-a (wros-read-i32-le b 20))))
      (when (kortex-cyclic-telemetry-validate r) r))))
;; Subsystem KortexBaseConfigClient: Kinova::Api::Base::BaseClient / ActuatorConfigClient
(defstruct kortex-base-config-client client (next-seq 1))
(defun kortex-base-config-client-configure-servoing-and-faults (s cmd)
  (let ((wire (kortex-servoing-mode-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (kortex-base-config-client-next-seq s))) (incf (kortex-base-config-client-next-seq s)) (robot-submit-command-seq (kortex-base-config-client-client s) seq wire)))))
;; Subsystem KortexBaseCyclicClient: Kinova::Api::BaseCyclic::BaseCyclicClient::Refresh
(defstruct kortex-base-cyclic-client client (next-seq 1))
(defun kortex-base-cyclic-client-refresh-cyclic-actuator-cmd (s cmd)
  (let ((wire (kortex-cyclic-actuator-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (kortex-base-cyclic-client-next-seq s))) (incf (kortex-base-cyclic-client-next-seq s)) (robot-submit-command-seq (kortex-base-cyclic-client-client s) seq wire)))))
;; Subsystem KortexGripperClient: Kinova::Api::Base::SendGripperCommand
(defstruct kortex-gripper-client client (next-seq 1))
(defun kortex-gripper-client-send-gripper-command (s cmd)
  (let ((wire (kortex-gripper-finger-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (kortex-gripper-client-next-seq s))) (incf (kortex-gripper-client-next-seq s)) (robot-submit-command-seq (kortex-gripper-client-client s) seq wire)))))
;; Subsystem KortexFeedbackTelemetryClient: kortex_driver::ActuatorCyclic_Feedback
(defstruct kortex-feedback-telemetry-client client (next-seq 1))
(defun kortex-feedback-telemetry-client-decode-actuator-cyclic-feedback (s cmd)
  (let ((wire (kortex-cyclic-telemetry-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (kortex-feedback-telemetry-client-next-seq s))) (incf (kortex-feedback-telemetry-client-next-seq s)) (robot-submit-feedback-seq (kortex-feedback-telemetry-client-client s) seq wire)))))
(defparameter *mujoco-submit-bytes* 288)
(defparameter *mujoco-result-bytes* 40)
(defparameter *mujoco-status-out-of-range* 13)
(defparameter *mujoco-nq* 7)
(defparameter *mujoco-nv* 7)
(defparameter *mujoco-nu* 7)
(defparameter *mujoco-direct-steps* 128)
(defparameter *native-method-chunks*
  (list
    ",ethcomm.Ethernet_Communication_BroadcastSendPacket,ethcomm.Ethernet_Communication_CloseCommunication,ethcomm.Ethernet_Communication_GetActiveDevice,ethcomm.Ethernet_Communication_GetDeviceCount,ethcomm.Ethernet_Communication_GetDevices,ethcomm.Ethernet_Communication_InitCommunication,ethcomm.Ethernet_Communication_InitCommunicationEthernet,ethcomm.Ethernet_Communication_InitDataStructures,ethcomm.Ethernet_Communication_OpenRS485_Activate,ethcomm.Ethernet_Communication_OpenRS485_Read,ethcomm.Ethernet_Communication_OpenRS485_Write,ethcomm.Ethernet_Communication_ScanForNewDevice,ethcomm.Ethernet_Communication_SendPacket,ethcomm.Ethernet_Communication_SendPacketList,ethcomm.Ethernet_Communication_SetActiveDevice,ethcommand.Ethernet_ActivateCollisionAutomaticAvoidance,ethcommand.Ethernet_ActivateExtraProtectionPinchingWrist,ethcommand.Ethernet_ActivateSingularityAutomaticAvoidance,ethcommand.Ethernet_ClearErrorLog,ethcommand.Ethernet_CloseAPI,ethcommand.Ethernet_EraseAllProtectionZones,ethcommand.Ethernet_EraseAllTrajectories,ethcommand.Ethernet_GetAPIVersion,ethcommand.Ethernet_GetActualTrajectoryInfo,ethcommand.Ethernet_GetActuatorAcceleration,ethcommand.Ethernet_GetActuatorsPosition,ethcommand.Ethernet_GetAllRobotIdentity,ethcommand.Ethernet_GetAngularCommand,ethcommand.Ethernet_GetAngularCurrent,ethcommand.Ethernet_GetAngularCurrentMotor,ethcommand.Ethernet_GetAngularForce,ethcommand.Ethernet_GetAngularForceGravityFree,ethcommand.Ethernet_GetAngularPosition,ethcommand.Ethernet_GetAngularTorqueCommand,ethcommand.Ethernet_GetAngularTorqueGravityEstimation,ethcommand.Ethernet_GetAngularVelocity,ethcommand.Ethernet_GetCartesianCommand,ethcommand.Ethernet_GetCartesianForce,ethcommand.Ethernet_GetCartesianPosition,ethcommand.Ethernet_GetClientConfigurations,"
    ",ethcommand.Ethernet_GetCodeVersion,ethcommand.Ethernet_GetCommandVelocity,ethcommand.Ethernet_GetControlMapping,ethcommand.Ethernet_GetControlType,ethcommand.Ethernet_GetDevValue,ethcommand.Ethernet_GetDevices,ethcommand.Ethernet_GetEndEffectorOffset,ethcommand.Ethernet_GetEthernetConfiguration,ethcommand.Ethernet_GetForcesInfo,ethcommand.Ethernet_GetGeneralInformations,ethcommand.Ethernet_GetGlobalTrajectoryInfo,ethcommand.Ethernet_GetGripperStatus,ethcommand.Ethernet_GetJoystickValue,ethcommand.Ethernet_GetPeripheralInventory,ethcommand.Ethernet_GetPositionCurrentActuators,ethcommand.Ethernet_GetProtectionZone,ethcommand.Ethernet_GetQuickStatus,ethcommand.Ethernet_GetRobotIdentity,ethcommand.Ethernet_GetSensorsInfo,ethcommand.Ethernet_GetSingularityVector,ethcommand.Ethernet_GetSpasmFilterValues,ethcommand.Ethernet_GetSystemError,ethcommand.Ethernet_GetSystemErrorCount,ethcommand.Ethernet_GetTrajectoryTorqueMode,ethcommand.Ethernet_InitAPI,ethcommand.Ethernet_InitEthernetAPI,ethcommand.Ethernet_InitFingers,ethcommand.Ethernet_MoveHome,ethcommand.Ethernet_ProgramFlash,ethcommand.Ethernet_RefresDevicesList,ethcommand.Ethernet_RestoreFactoryDefault,ethcommand.Ethernet_RunGravityZEstimationSequence,ethcommand.Ethernet_RunGravityZEstimationSequence7DOF,ethcommand.Ethernet_SendAdvanceTrajectory,ethcommand.Ethernet_SendAngularTorqueCommand,ethcommand.Ethernet_SendBasicTrajectory,ethcommand.Ethernet_SendCartesianForceCommand,ethcommand.Ethernet_SendJoystickCommand,ethcommand.Ethernet_SetActiveDevice,ethcommand.Ethernet_SetActiveDeviceEthernet,ethcommand.Ethernet_SetActuatorAddress,ethcommand.Ethernet_SetActuatorMaxVelocity,ethcommand.Ethernet_SetActuatorPID,ethcommand.Ethernet_SetActuatorPIDFilter,ethcommand.Ethernet_SetAngularControl,"
    ",ethcommand.Ethernet_SetAngularInertiaDamping,ethcommand.Ethernet_SetAngularTorqueMinMax,ethcommand.Ethernet_SetCartesianControl,ethcommand.Ethernet_SetCartesianForceMinMax,ethcommand.Ethernet_SetCartesianInertiaDamping,ethcommand.Ethernet_SetClientConfigurations,ethcommand.Ethernet_SetControlMapping,ethcommand.Ethernet_SetDefaultGravityParam,ethcommand.Ethernet_SetDevValue,ethcommand.Ethernet_SetEndEffectorOffset,ethcommand.Ethernet_SetEthernetConfiguration,ethcommand.Ethernet_SetFrameType,ethcommand.Ethernet_SetGravityManualInputParam,ethcommand.Ethernet_SetGravityOptimalZParam,ethcommand.Ethernet_SetGravityPayload,ethcommand.Ethernet_SetGravityType,ethcommand.Ethernet_SetGravityVector,ethcommand.Ethernet_SetJointZero,ethcommand.Ethernet_SetLocalMACAddress,ethcommand.Ethernet_SetModel,ethcommand.Ethernet_SetPositionLimitDistance,ethcommand.Ethernet_SetProtectionZone,ethcommand.Ethernet_SetRobotConfiguration,ethcommand.Ethernet_SetSerialNumber,ethcommand.Ethernet_SetSpasmFilterValues,ethcommand.Ethernet_SetSwitchThreshold,ethcommand.Ethernet_SetTorqueActuatorDamping,ethcommand.Ethernet_SetTorqueActuatorGain,ethcommand.Ethernet_SetTorqueBrake,ethcommand.Ethernet_SetTorqueCommandMax,ethcommand.Ethernet_SetTorqueControlType,ethcommand.Ethernet_SetTorqueDampingMax,ethcommand.Ethernet_SetTorqueErrorDeadband,ethcommand.Ethernet_SetTorqueErrorResend,ethcommand.Ethernet_SetTorqueFeedCurrent,ethcommand.Ethernet_SetTorqueFeedCurrentVoltage,ethcommand.Ethernet_SetTorqueFeedFilter,ethcommand.Ethernet_SetTorqueFeedVelocity,ethcommand.Ethernet_SetTorqueFeedVelocityUnderGain,ethcommand.Ethernet_SetTorqueFilterControlEffort,ethcommand.Ethernet_SetTorqueFilterError,ethcommand.Ethernet_SetTorqueFilterMeasuredTorque,ethcommand.Ethernet_SetTorqueFilterVelocity,"
    ",ethcommand.Ethernet_SetTorqueGain,ethcommand.Ethernet_SetTorqueGainMax,ethcommand.Ethernet_SetTorqueInactivityTimeActuator,ethcommand.Ethernet_SetTorqueInactivityTimeMainController,ethcommand.Ethernet_SetTorqueInactivityType,ethcommand.Ethernet_SetTorquePositionLimitDampingGain,ethcommand.Ethernet_SetTorquePositionLimitDampingMax,ethcommand.Ethernet_SetTorquePositionLimitRepulsGain,ethcommand.Ethernet_SetTorquePositionLimitRepulsMax,ethcommand.Ethernet_SetTorqueRateLimiter,ethcommand.Ethernet_SetTorqueRobotProtection,ethcommand.Ethernet_SetTorqueSafetyFactor,ethcommand.Ethernet_SetTorqueStaticFriction,ethcommand.Ethernet_SetTorqueStaticFrictionMax,ethcommand.Ethernet_SetTorqueVelocityLimitFilter,ethcommand.Ethernet_SetTorqueVibrationController,ethcommand.Ethernet_SetTorqueZero,ethcommand.Ethernet_StartControlAPI,ethcommand.Ethernet_StartCurrentLimitation,ethcommand.Ethernet_StartForceControl,ethcommand.Ethernet_StartRedundantJointNullSpaceMotion,ethcommand.Ethernet_StopControlAPI,ethcommand.Ethernet_StopCurrentLimitation,ethcommand.Ethernet_StopForceControl,ethcommand.Ethernet_StopRedundantJointNullSpaceMotion,ethcommand.Ethernet_SwitchTrajectoryTorque,usbcomm.BroadcastSendPacket,usbcomm.CloseCommunication,usbcomm.GetActiveDevice,usbcomm.GetDeviceCount,usbcomm.GetDevices,usbcomm.InitCommunication,usbcomm.InitCommunicationEthernet,usbcomm.InitDataStructures,usbcomm.OpenRS485_Activate,usbcomm.OpenRS485_Read,usbcomm.OpenRS485_Write,usbcomm.ScanForNewDevice,usbcomm.SendPacket,usbcomm.SendPacketList,usbcomm.SetActiveDevice,usbcommand.ActivateCollisionAutomaticAvoidance,usbcommand.ActivateExtraProtectionPinchingWrist,usbcommand.ActivateSingularityAutomaticAvoidance,usbcommand.ClearErrorLog,usbcommand.CloseAPI,usbcommand.EraseAllProtectionZones,"
    ",usbcommand.EraseAllTrajectories,usbcommand.GetAPIVersion,usbcommand.GetActualTrajectoryInfo,usbcommand.GetActuatorAcceleration,usbcommand.GetActuatorsPosition,usbcommand.GetAllRobotIdentity,usbcommand.GetAngularCommand,usbcommand.GetAngularCurrent,usbcommand.GetAngularCurrentMotor,usbcommand.GetAngularForce,usbcommand.GetAngularForceGravityFree,usbcommand.GetAngularPosition,usbcommand.GetAngularTorqueCommand,usbcommand.GetAngularTorqueGravityEstimation,usbcommand.GetAngularVelocity,usbcommand.GetCartesianCommand,usbcommand.GetCartesianForce,usbcommand.GetCartesianPosition,usbcommand.GetClientConfigurations,usbcommand.GetCodeVersion,usbcommand.GetCommandVelocity,usbcommand.GetControlMapping,usbcommand.GetControlType,usbcommand.GetDevValue,usbcommand.GetDevices,usbcommand.GetEndEffectorOffset,usbcommand.GetEthernetConfiguration,usbcommand.GetForcesInfo,usbcommand.GetGeneralInformations,usbcommand.GetGlobalTrajectoryInfo,usbcommand.GetGripperStatus,usbcommand.GetJoystickValue,usbcommand.GetPeripheralInventory,usbcommand.GetPositionCurrentActuators,usbcommand.GetProtectionZone,usbcommand.GetQuickStatus,usbcommand.GetRobotIdentity,usbcommand.GetSensorsInfo,usbcommand.GetSingularityVector,usbcommand.GetSpasmFilterValues,usbcommand.GetSystemError,usbcommand.GetSystemErrorCount,usbcommand.GetTrajectoryTorqueMode,usbcommand.InitAPI,usbcommand.InitEthernetAPI,usbcommand.InitFingers,usbcommand.MoveHome,usbcommand.ProgramFlash,usbcommand.RefresDevicesList,usbcommand.RestoreFactoryDefault,usbcommand.RunGravityZEstimationSequence,usbcommand.RunGravityZEstimationSequence7DOF,usbcommand.SendAdvanceTrajectory,usbcommand.SendAngularTorqueCommand,usbcommand.SendBasicTrajectory,usbcommand.SendCartesianForceCommand,usbcommand.SendJoystickCommand,usbcommand.SetActiveDevice,"
    ",usbcommand.SetActiveDeviceEthernet,usbcommand.SetActuatorAddress,usbcommand.SetActuatorMaxVelocity,usbcommand.SetActuatorPID,usbcommand.SetActuatorPIDFilter,usbcommand.SetAngularControl,usbcommand.SetAngularInertiaDamping,usbcommand.SetAngularTorqueMinMax,usbcommand.SetCartesianControl,usbcommand.SetCartesianForceMinMax,usbcommand.SetCartesianInertiaDamping,usbcommand.SetClientConfigurations,usbcommand.SetControlMapping,usbcommand.SetDefaultGravityParam,usbcommand.SetDevValue,usbcommand.SetEndEffectorOffset,usbcommand.SetEthernetConfiguration,usbcommand.SetFrameType,usbcommand.SetGravityManualInputParam,usbcommand.SetGravityOptimalZParam,usbcommand.SetGravityPayload,usbcommand.SetGravityType,usbcommand.SetGravityVector,usbcommand.SetJointZero,usbcommand.SetLocalMACAddress,usbcommand.SetModel,usbcommand.SetPositionLimitDistance,usbcommand.SetProtectionZone,usbcommand.SetRobotConfiguration,usbcommand.SetSerialNumber,usbcommand.SetSpasmFilterValues,usbcommand.SetSwitchThreshold,usbcommand.SetTorqueActuatorDamping,usbcommand.SetTorqueActuatorGain,usbcommand.SetTorqueBrake,usbcommand.SetTorqueCommandMax,usbcommand.SetTorqueControlType,usbcommand.SetTorqueDampingMax,usbcommand.SetTorqueErrorDeadband,usbcommand.SetTorqueErrorResend,usbcommand.SetTorqueFeedCurrent,usbcommand.SetTorqueFeedCurrentVoltage,usbcommand.SetTorqueFeedFilter,usbcommand.SetTorqueFeedVelocity,usbcommand.SetTorqueFeedVelocityUnderGain,usbcommand.SetTorqueFilterControlEffort,usbcommand.SetTorqueFilterError,usbcommand.SetTorqueFilterMeasuredTorque,usbcommand.SetTorqueFilterVelocity,usbcommand.SetTorqueGain,usbcommand.SetTorqueGainMax,usbcommand.SetTorqueInactivityTimeActuator,usbcommand.SetTorqueInactivityTimeMainController,usbcommand.SetTorqueInactivityType,usbcommand.SetTorquePositionLimitDampingGain,"
    ",usbcommand.SetTorquePositionLimitDampingMax,usbcommand.SetTorquePositionLimitRepulsGain,usbcommand.SetTorquePositionLimitRepulsMax,usbcommand.SetTorqueRateLimiter,usbcommand.SetTorqueRobotProtection,usbcommand.SetTorqueSafetyFactor,usbcommand.SetTorqueStaticFriction,usbcommand.SetTorqueStaticFrictionMax,usbcommand.SetTorqueVelocityLimitFilter,usbcommand.SetTorqueVibrationController,usbcommand.SetTorqueZero,usbcommand.StartControlAPI,usbcommand.StartCurrentLimitation,usbcommand.StartForceControl,usbcommand.StartRedundantJointNullSpaceMotion,usbcommand.StopControlAPI,usbcommand.StopCurrentLimitation,usbcommand.StopForceControl,usbcommand.StopRedundantJointNullSpaceMotion,usbcommand.SwitchTrajectoryTorque,Base/ActivateRobot,Base/ApplyQuickStop,Base/ChangePassword,Base/ClearFaults,Base/ComputeForwardKinematics,Base/ComputeInverseKinematics,Base/CreateUserProfile,Base/DeactivateRobot,Base/DeleteUserProfile,Base/ExecuteAction,Base/ExecuteWaypointTrajectory,Base/ExitRecoveryState,Base/FileRead,Base/FileSystemList,Base/FileWrite,Base/GetActuatorCount,Base/GetArmState,Base/GetCurrentOperatingMode,Base/GetFirmwareBundleVersions,Base/GetHandGuidingMode,Base/GetIPv4Configuration,Base/GetIPv4Information,Base/GetLastRecordedJointAngles,Base/GetMeasuredCartesianPose,Base/GetMeasuredJointAngles,Base/GetProductConfiguration,Base/GetServoingMode,Base/GetStorageList,Base/GetTrajectoryErrorReport,Base/GetUpdatingMode,Base/OnNotificationAcknowledgeActionTopic,Base/OnNotificationActionTopic,Base/OnNotificationArmStateTopic,Base/OnNotificationConfigurationChangeTopic,Base/OnNotificationControllerTopic,Base/OnNotificationEnablingDeviceTopic,Base/OnNotificationHandGuidingModeTopic,Base/OnNotificationMotionTopic,Base/OnNotificationOperatingModeTopic,Base/OnNotificationProgramRequestTopic,"
    ",Base/OnNotificationRobotEventTopic,Base/OnNotificationServoingModeTopic,Base/OnNotificationUpdatingModeTopic,Base/PauseAction,Base/ReadAllUserProfiles,Base/ReadAllUserRoles,Base/ReadAllUsers,Base/ReadUserProfile,Base/Reboot,Base/ResumeAction,Base/SelectOperatingMode,Base/SendJointSpeedsCommand,Base/SendJointSpeedsJoystickCommand,Base/SendSelectedJointSpeedCommand,Base/SendSelectedJointSpeedJoystickCommand,Base/SendTwistCommand,Base/SendTwistJoystickCommand,Base/SetHandGuidingMode,Base/SetServoingMode,Base/SetUpdatingMode,Base/Stop,Base/StopAction,Base/Unsubscribe,Base/UpdateUserProfile,Base/ValidateWaypointList,BaseCyclic/Refresh,BaseCyclic/RefreshFeedback,ControlConfig/GetAllCollisionDetectionLimits,ControlConfig/GetAllEnergyLimits,ControlConfig/GetArmSpeedFactor,ControlConfig/GetCartesianReferenceFrame,ControlConfig/GetCollisionDetectionRangesList,ControlConfig/GetControlMode,ControlConfig/GetDesiredSpeeds,ControlConfig/GetEnergyLimitsRangesList,ControlConfig/GetGravityVector,ControlConfig/GetKinematicHardLimits,ControlConfig/GetLockedCartesianAxes,ControlConfig/GetPayloadInformation,ControlConfig/GetTcpTranslationSpeedSaturation,ControlConfig/GetToolConfiguration,ControlConfig/OnNotificationArmSpeedFactorTopic,ControlConfig/OnNotificationControlConfigurationTopic,ControlConfig/OnNotificationControlModeTopic,ControlConfig/ResetExternalWrenchFromFTSensor,ControlConfig/ResetGravityVector,ControlConfig/ResetPayloadInformation,ControlConfig/SetAllCollisionDetectionLimits,ControlConfig/SetAllEnergyLimits,ControlConfig/SetArmSpeedFactor,ControlConfig/SetCartesianReferenceFrame,ControlConfig/SetDesiredAngularTwist,ControlConfig/SetDesiredJointSpeeds,ControlConfig/SetDesiredLinearTwist,ControlConfig/SetGravityVector,ControlConfig/SetLockedCartesianAxes,"
    ",ControlConfig/SetPayloadInformation,ControlConfig/Unsubscribe,ControlConfig/ZeroExternalWrenchFromFTSensor,ControllerDevices/Unsubscribe,DeviceConfig/GetBootloaderVersion,DeviceConfig/GetDeviceType,DeviceConfig/GetFirmwareVersion,DeviceConfig/GetMACAddress,DeviceConfig/GetModelNumber,DeviceConfig/GetPartNumber,DeviceConfig/GetPartNumberRevision,DeviceConfig/GetSerialNumber,DeviceManager/ReadAllDevices,EditingContext/SetEditingContext,EditingContext/UnsetEditingContext,EventBroker/ClearAllEvents,EventBroker/ClearEvent,EventBroker/GetEvents,EventBroker/LogEvent,EventBroker/LogEvents,EventBroker/OnNotificationEventTopic,EventBroker/Unsubscribe,IndustrialIO/ClearFaults,IndustrialIO/GetAllAnalogIOInfo,IndustrialIO/GetAllDigitalInputInfo,IndustrialIO/GetAllDigitalOutputInfo,IndustrialIO/GetAnalogIOConfiguration,IndustrialIO/GetAnalogIOInfo,IndustrialIO/GetDigitalInputConfiguration,IndustrialIO/GetDigitalInputInfo,IndustrialIO/GetDigitalOutputConfiguration,IndustrialIO/GetDigitalOutputInfo,IndustrialIO/OnNotificationAnalogIOChangeTopic,IndustrialIO/OnNotificationDigitalInputChangeTopic,IndustrialIO/OnNotificationDigitalOutputChangeTopic,IndustrialIO/OnNotificationWristAnalogIOChangeTopic,IndustrialIO/SetAnalogIOConfiguration,IndustrialIO/SetAnalogValue,IndustrialIO/SetDigitalInputConfiguration,IndustrialIO/SetDigitalOutputConfiguration,IndustrialIO/SetDigitalOutputHighState,IndustrialIO/SetDigitalOutputLowState,IndustrialIO/Unsubscribe,Modbus/CloseConnection,Modbus/InitConnection,Modbus/ReadCoils,Modbus/ReadDiscreteInputs,Modbus/ReadHoldingRegisters,Modbus/ReadInputRegisters,Modbus/WriteMultipleCoils,Modbus/WriteMultipleHoldRegisters,Modbus/WriteSingleCoil,Modbus/WriteSingleHoldRegister,Plugin/GetActionTypes,Plugin/GetConfiguration,Plugin/GetConfigurationSchema,"
    ",Plugin/GetFeedback,Plugin/GetFeedbackSchema,Plugin/GetMetaData,Plugin/GetStatus,Plugin/GetVisualizers,Plugin/OnNotificationActionTopic,Plugin/OnNotificationConfigurationChangeTopic,Plugin/OnNotificationInfoChangeTopic,Plugin/OnNotificationStateTopic,Plugin/PauseAction,Plugin/ResetConfiguration,Plugin/ResumeAction,Plugin/SetConfiguration,Plugin/StartAction,Plugin/StopAction,Plugin/Unsubscribe,PluginManager/GetPluginInfo,PluginManager/GetPluginsList,PluginManager/LaunchPlugin,PluginManager/OnNotificationPluginInstallationTopic,PluginManager/OnNotificationPluginUpdatedTopic,PluginManager/ShutDownAllPlugins,PluginManager/ShutDownPlugin,PluginManager/Unsubscribe,ProgramRunner/CreateProgram,ProgramRunner/DeleteProgram,ProgramRunner/ExportProgram,ProgramRunner/GetStatus,ProgramRunner/ImportProgram,ProgramRunner/MigrateAllPrograms,ProgramRunner/MigrateProgram,ProgramRunner/OnNotificationConfigurationChangeTopic,ProgramRunner/OnNotificationExecutionEventTopic,ProgramRunner/OnNotificationStateChangeTopic,ProgramRunner/OnNotificationStatusChangeTopic,ProgramRunner/Pause,ProgramRunner/ReadAllPrograms,ProgramRunner/ReadProgram,ProgramRunner/Resume,ProgramRunner/Start,ProgramRunner/StartActions,ProgramRunner/Stop,ProgramRunner/Unsubscribe,ProgramRunner/UpdateProgram,ProgramRunner/ValidateProgram,ProtectionZone/CreateProtectionZone,ProtectionZone/DeleteProtectionZone,ProtectionZone/GetToolSphere,ProtectionZone/OnNotificationProtectionZoneChangeTopic,ProtectionZone/OnNotificationToolSphereChangeTopic,ProtectionZone/ReadAllProtectionZones,ProtectionZone/ReadProtectionZone,ProtectionZone/SetToolSphere,ProtectionZone/Unsubscribe,ProtectionZone/UpdateProtectionZone,SafetyControlUnitConfig/Unsubscribe,SafetyFunctions/GetAllElbowSpeedLimit,SafetyFunctions/GetAllJointPositionLimits,"
    ",SafetyFunctions/GetAllJointSpeedLimit,SafetyFunctions/GetAllTcpSpeedLimits,SafetyFunctions/GetElbowSpeedLimit,SafetyFunctions/GetJointPositionLimits,SafetyFunctions/GetJointSpeedLimit,SafetyFunctions/GetProtectiveStopStatus,SafetyFunctions/GetSafetyFunctionsLimits,SafetyFunctions/GetSafetyFunctionsLimitsRange,SafetyFunctions/GetSafetyFunctionsStatus,SafetyFunctions/GetSafetySystemMode,SafetyFunctions/GetTcpSpeedLimits,SafetyFunctions/OnNotificationProtectiveStopChangeTopic,SafetyFunctions/OnNotificationSafetyFunctionChangeTopic,SafetyFunctions/OnNotificationSafetyModeChangeTopic,SafetyFunctions/SetAllElbowSpeedLimit,SafetyFunctions/SetAllJointPositionLimits,SafetyFunctions/SetAllJointSpeedLimit,SafetyFunctions/SetAllTcpSpeedLimits,SafetyFunctions/SetElbowSpeedLimit,SafetyFunctions/SetJointPositionLimits,SafetyFunctions/SetJointSpeedLimit,SafetyFunctions/SetSafetySystemMode,SafetyFunctions/SetTcpSpeedLimits,SafetyFunctions/Unsubscribe,SafetyIO/GetAllSafetyIOConfiguration,SafetyIO/GetSafetyIOConfiguration,SafetyIO/GetSafetyIOStatus,SafetyIO/OnNotificationSafetyIOChangeTopic,SafetyIO/SetAllSafetyIOConfiguration,SafetyIO/SetSafetyIOConfiguration,SafetyIO/Unsubscribe,Session/AddTemporaryUserRole,Session/CloseSession,Session/CreateSession,Session/GetConnections,Session/KeepAlive,Session/RemoveTemporaryUserRole,ToolManager/CreateCustomTool,ToolManager/DeleteCustomTool,ToolManager/GetActiveToolInformationList,ToolManager/GetAllToolsInformation,ToolManager/GetToolInformation,ToolManager/OnNotificationActiveToolInformationChangedTopic,ToolManager/OnNotificationToolInformationTopic,ToolManager/SelectActiveToolList,ToolManager/Unsubscribe,ToolManager/UpdateToolInformation,ToolPlugin/GetToolFeedback,ToolPlugin/GetToolInformation,ToolPlugin/GetToolsInformation,ToolPlugin/Jog,"
    ",ToolPlugin/MoveRelative,ToolPlugin/OnNotificationToolInformationTopic,ToolPlugin/Unsubscribe,VariableManager/CreateNamespace,VariableManager/DeleteNamespace,VariableManager/DeleteVariable,VariableManager/GetAllNamespaces,VariableManager/GetAllVariableJsonSchemas,VariableManager/GetAllVariables,VariableManager/GetVariable,VariableManager/Interpolate,VariableManager/OnNotificationVariableChangeTopic,VariableManager/OnNotificationVariableJsonSchemasChangedTopic,VariableManager/SetVariable,VariableManager/Unsubscribe,WristConfigC61/ClearFaults,WristConfigC61/GetAllAnalogIOInfo,WristConfigC61/GetAllDigitalIOInfo,WristConfigC61/GetAnalogIOConfiguration,WristConfigC61/GetAnalogIOInfo,WristConfigC61/GetArmSerialNumber,WristConfigC61/GetDigitalIOConfiguration,WristConfigC61/GetDigitalIOInfo,WristConfigC61/GetPowerSupply24VState,WristConfigC61/GetRS485Configuration,WristConfigC61/SetAnalogIOConfiguration,WristConfigC61/SetAnalogValue,WristConfigC61/SetDigitalIOConfiguration,WristConfigC61/SetDigitalOutputHighState,WristConfigC61/SetDigitalOutputLowState,WristConfigC61/SetPowerSupply24VState,WristConfigC61/SetRS485Configuration,"
  ))
(defparameter *native-group-chunks*
  (list
    ",kinova_classic,kinova_cyclic,vendor_native,"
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
