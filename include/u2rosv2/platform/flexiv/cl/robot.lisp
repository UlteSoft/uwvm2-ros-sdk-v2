;; Complete Common Lisp (SBCL) robot bindings, ObservationRecord, DriverEnvelope, and RobotClient for flexiv.
(unless (find-package :uwrosv2-obs) (load "uwrosv2/platform/flexiv/observation.lisp" :verbose nil :print nil))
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
           :*flexiv-mode-idle*
           :*flexiv-mode-rt-joint-position*
           :*flexiv-mode-rt-joint-torque*
           :*flexiv-mode-nrt-cartesian*
           :*flexiv-mode-nrt-plan-exec*
           :*flexiv-gripper-move*
           :*flexiv-gripper-grasp*
           :*flexiv-fault-none*
           :flexiv-operational-mode-cmd :make-flexiv-operational-mode-cmd :flexiv-operational-mode-cmd-validate :flexiv-operational-mode-cmd-encode :flexiv-operational-mode-cmd-decode
           :flexiv-rt-joint-torque-cmd :make-flexiv-rt-joint-torque-cmd :flexiv-rt-joint-torque-cmd-validate :flexiv-rt-joint-torque-cmd-encode :flexiv-rt-joint-torque-cmd-decode
           :flexiv-cartesian-impedance-cmd :make-flexiv-cartesian-impedance-cmd :flexiv-cartesian-impedance-cmd-validate :flexiv-cartesian-impedance-cmd-encode :flexiv-cartesian-impedance-cmd-decode
           :flexiv-robot-states-telemetry :make-flexiv-robot-states-telemetry :flexiv-robot-states-telemetry-validate :flexiv-robot-states-telemetry-encode :flexiv-robot-states-telemetry-decode
           :make-flexiv-mode-lifecycle-client :flexiv-mode-lifecycle-client-enable-and-set-rdk-mode
           :make-flexiv-rt-torque-motion-client :flexiv-rt-torque-motion-client-stream-joint-torque-command
           :make-flexiv-cartesian-gripper-client :flexiv-cartesian-gripper-client-set-cartesian-stiffness-and-gripper
           :make-flexiv-robot-states-client :flexiv-robot-states-client-decode-robot-states-and-digital-io
           :*mujoco-submit-bytes* :*mujoco-result-bytes* :*mujoco-status-out-of-range*
           :*mujoco-nq* :*mujoco-nv* :*mujoco-nu* :*mujoco-direct-steps*
           :has-native-method :has-native-group
           :mujoco-admit-target-mrad :mujoco-compute-pd-milli
           :mujoco-encode-driver-submit :mujoco-decode-driver-result
           ))
(in-package :uwrosv2-robot)
(defparameter *extension-module* "uwvm_ros_v2.platform_extension.flexiv.v1")
(defparameter *default-version* 131328)
(defparameter *default-profile-id* 4005340290)
(defparameter *has-profile* t)
(defparameter *has-rt* nil)
(defparameter *profile-count* 38)
(defparameter *wire-type-count* 80)
(defparameter *official-record-count* 80)
(defparameter *official-constant-count* 34)
(defparameter *route-count* 4915)
(defparameter *route-sample-count* 16)
(defparameter *feedback-route-count* 977)
(defparameter *command-route-count* 3938)
(defparameter *rt-op-count* 0)
(defparameter *native-method-count* 55)
(defparameter *operations*
  '(
    "flexiv.version" "flexiv.profile" "flexiv.wire.decode" "flexiv.wire.encode"
    "flexiv.feedback.submit" "flexiv.feedback.take" "flexiv.command.submit" "flexiv.command.result"
  ))
(defparameter *profiles*
  '(
    ("PROFILE_FOXY_HEAD_0_9_0" . 1266375369) ("PROFILE_FOXY_0_6_0" . 1190304571) ("PROFILE_FOXY_0_6_1" . 1173526952) ("PROFILE_FOXY_0_7_0" . 1612016852)
    ("PROFILE_FOXY_0_8_0" . 3464912213) ("PROFILE_FOXY_0_9_0" . 3886624494) ("PROFILE_HUMBLE_V1_HEAD_1_9_4" . 1920793017) ("PROFILE_HUMBLE_0_10_0" . 2516920271)
    ("PROFILE_HUMBLE_0_8_0" . 1324895238) ("PROFILE_HUMBLE_0_9_1" . 3570721210) ("PROFILE_HUMBLE_1_4_0" . 1633839325) ("PROFILE_HUMBLE_1_5_0" . 1508325206)
    ("PROFILE_HUMBLE_1_5_1" . 1525102825) ("PROFILE_HUMBLE_1_6_0" . 3066256519) ("PROFILE_HUMBLE_1_7_0" . 2956307872) ("PROFILE_HUMBLE_1_8_0" . 353748297)
    ("PROFILE_HUMBLE_1_9_0" . 775460578) ("PROFILE_HUMBLE_1_9_1" . 792238197) ("PROFILE_HUMBLE_1_9_3" . 758682959) ("PROFILE_HUMBLE_1_9_4" . 708350102)
    ("PROFILE_HUMBLE_2_0_0" . 3154917560) ("PROFILE_HUMBLE_2_1_0" . 585670047) ("PROFILE_JAZZY_V1_HEAD_1_9_4" . 2661580080) ("PROFILE_JAZZY_1_8_0" . 3577699592)
    ("PROFILE_JAZZY_1_9_0" . 998109487) ("PROFILE_JAZZY_1_9_1" . 981331868) ("PROFILE_JAZZY_1_9_3" . 1014887106) ("PROFILE_JAZZY_1_9_4" . 930999011)
    ("PROFILE_JAZZY_2_0_0" . 1436092777) ("PROFILE_JAZZY_2_1_0" . 4005340290) ("PROFILE_LYRICAL_V1_HEAD_1_9_4" . 84290) ("PROFILE_LYRICAL_1_9_4" . 373838385)
    ("PROFILE_MAIN_HEAD_0_10_0" . 284276998) ("PROFILE_NOETIC_0_10_0" . 3574946932) ("PROFILE_NOETIC_0_6_1" . 1762553342) ("PROFILE_NOETIC_0_7_0" . 53611178)
    ("PROFILE_NOETIC_0_8_0" . 2634148287) ("PROFILE_NOETIC_0_9_0" . 3055860568)
  ))
(defparameter *wire-types*
  '(
    ("WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS" . 120001644) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT" . 190631043) ("WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_SENDGOAL_RESPONSE" . 197772519) ("WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE" . 233314272)
    ("WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_FEEDBACKMESSAGE" . 278190254) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3" . 330273489) ("WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND" . 386927652) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED" . 400168000)
    ("WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL" . 406361709) ("WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE" . 444847766) ("WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE" . 504552599) ("WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GETRESULT_REQUEST" . 584285883)
    ("WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_SENDGOAL_REQUEST" . 619031929) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE" . 674125851) ("WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE" . 856739846) ("WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_RESULT" . 946705105)
    ("WIRE_TYPE_FLEXIV_RDK_SRV_INVOKE_REQUEST" . 953873090) ("WIRE_TYPE_FLEXIV_RDK_MSG_JOINTTORQUECOMMAND" . 962767339) ("WIRE_TYPE_STD_MSGS_MSG_HEADER" . 1051438685) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST" . 1082430533)
    ("WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE" . 1127843338) ("WIRE_TYPE_FLEXIV_RDK_MSG_ROBOTSTATE" . 1358283133) ("WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE" . 1385888647) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE" . 1403995258)
    ("WIRE_TYPE_FLEXIV_MSGS_MSG_ROBOTSTATES" . 1457557399) ("WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY" . 1468727807) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT" . 1571244019) ("WIRE_TYPE_FLEXIV_RDK_MSG_CARTESIANCOMMAND" . 1733319775)
    ("WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GETRESULT_RESPONSE" . 1788634425) ("WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GETRESULT_REQUEST" . 1797818901) ("WIRE_TYPE_FLEXIV_RDK_MSG_JOINTPOSITIONCOMMANDS" . 1860562381) ("WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_RESULT" . 1896446479)
    ("WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT" . 2062206021) ("WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION" . 2076999440) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST" . 2078656193) ("WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT" . 2159287147)
    ("WIRE_TYPE_FLEXIV_RDK_MSG_ROBOTSTATES" . 2162092298) ("WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST" . 2164356777) ("WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY" . 2170580265) ("WIRE_TYPE_FLEXIV_MSGS_MSG_MODE" . 2190926896)
    ("WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH" . 2294980202) ("WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_FEEDBACKMESSAGE" . 2338475580) ("WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK" . 2443909577) ("WIRE_TYPE_FLEXIV_RDK_MSG_JOINTPOSITIONCOMMAND" . 2454548332)
    ("WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST" . 2478991880) ("WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST" . 2481692989) ("WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE" . 2612483939) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL" . 2709551861)
    ("WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GETRESULT_RESPONSE" . 2710083051) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST" . 2728878210) ("WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME" . 2749373673) ("WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_SENDGOAL_RESPONSE" . 2792403301)
    ("WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE" . 2793640100) ("WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GOAL" . 2814043129) ("WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE" . 2818941008) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED" . 2848275800)
    ("WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED" . 2868157576) ("WIRE_TYPE_STD_MSGS_MSG_BOOL" . 2889004680) ("WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_FEEDBACK" . 2896592893) ("WIRE_TYPE_FLEXIV_MSGS_MSG_JOINTPOSVEL" . 2917857312)
    ("WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST" . 2975255862) ("WIRE_TYPE_FLEXIV_MSGS_MSG_DIGITAL" . 3018271517) ("WIRE_TYPE_FLEXIV_RDK_SRV_INVOKE_RESPONSE" . 3423280686) ("WIRE_TYPE_FLEXIV_RDK_MSG_CARTESIANCOMMANDS" . 3481344324)
    ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE" . 3490289368) ("WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GOAL" . 3495628699) ("WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE" . 3505427558) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION" . 3542516987)
    ("WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO" . 3610239674) ("WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM" . 3634546013) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE" . 3637406015) ("WIRE_TYPE_FLEXIV_MSGS_MSG_GPIOSTATES" . 3644633318)
    ("WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY" . 3690838273) ("WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT" . 3732943991) ("WIRE_TYPE_FLEXIV_RDK_MSG_JOINTTORQUECOMMANDS" . 3998284360) ("WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID" . 4013926049)
    ("WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_FEEDBACK" . 4103074159) ("WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK" . 4103457345) ("WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_SENDGOAL_REQUEST" . 4120596831) ("WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST" . 4123542794)
  ))
(defparameter *official-constants*
  '(
    ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED" . 6) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED" . 1) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED" . 5) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING" . 3)
    ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING" . 2) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED" . 4) ("CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN" . 0) ("CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED" . 3)
    ("CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE" . 0) ("CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED" . 1) ("CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID" . 2) ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED" . -5)
    ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL" . -1) ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS" . -2) ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP" . -3) ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED" . -4)
    ("CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL" . 0) ("CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION" . 5) ("CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION" . 4) ("CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS" . 1)
    ("CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS" . 2) ("CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS" . 3) ("CONST_FLEXIV_MSGS_MSG_MODE_MODE_IDLE" . 0) ("CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_CARTESIAN_MOTION_FORCE" . 9)
    ("CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_JOINT_IMPEDANCE" . 3) ("CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_JOINT_POSITION" . 5) ("CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_PLAN_EXECUTION" . 6) ("CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_PRIMITIVE_EXECUTION" . 7)
    ("CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_SUPER_PRIMITIVE" . 10) ("CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_CARTESIAN_MOTION_FORCE" . 8) ("CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_IMPEDANCE" . 2) ("CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_POSITION" . 4)
    ("CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_TORQUE" . 1) ("CONST_FLEXIV_MSGS_MSG_MODE_MODE_UNKNOWN" . -1)
  ))
(defparameter *official-records*
  '(
    "action_msgs/msg/GoalInfo" "action_msgs/msg/GoalStatus" "action_msgs/msg/GoalStatusArray" "action_msgs/srv/CancelGoal_Request"
    "action_msgs/srv/CancelGoal_Response" "builtin_interfaces/msg/Duration" "builtin_interfaces/msg/Time" "control_msgs/action/FollowJointTrajectory_Feedback"
    "control_msgs/action/FollowJointTrajectory_FeedbackMessage" "control_msgs/action/FollowJointTrajectory_GetResult_Request" "control_msgs/action/FollowJointTrajectory_GetResult_Response" "control_msgs/action/FollowJointTrajectory_Goal"
    "control_msgs/action/FollowJointTrajectory_Result" "control_msgs/action/FollowJointTrajectory_SendGoal_Request" "control_msgs/action/FollowJointTrajectory_SendGoal_Response" "control_msgs/action/GripperCommand_Feedback"
    "control_msgs/action/GripperCommand_FeedbackMessage" "control_msgs/action/GripperCommand_GetResult_Request" "control_msgs/action/GripperCommand_GetResult_Response" "control_msgs/action/GripperCommand_Goal"
    "control_msgs/action/GripperCommand_Result" "control_msgs/action/GripperCommand_SendGoal_Request" "control_msgs/action/GripperCommand_SendGoal_Response" "control_msgs/msg/GripperCommand"
    "control_msgs/msg/JointComponentTolerance" "control_msgs/msg/JointTolerance" "control_msgs/msg/JointTrajectoryControllerState" "control_msgs/srv/QueryTrajectoryState_Request"
    "control_msgs/srv/QueryTrajectoryState_Response" "flexiv_msgs/action/Grasp_Feedback" "flexiv_msgs/action/Grasp_FeedbackMessage" "flexiv_msgs/action/Grasp_GetResult_Request"
    "flexiv_msgs/action/Grasp_GetResult_Response" "flexiv_msgs/action/Grasp_Goal" "flexiv_msgs/action/Grasp_Result" "flexiv_msgs/action/Grasp_SendGoal_Request"
    "flexiv_msgs/action/Grasp_SendGoal_Response" "flexiv_msgs/action/Move_Feedback" "flexiv_msgs/action/Move_FeedbackMessage" "flexiv_msgs/action/Move_GetResult_Request"
    "flexiv_msgs/action/Move_GetResult_Response" "flexiv_msgs/action/Move_Goal" "flexiv_msgs/action/Move_Result" "flexiv_msgs/action/Move_SendGoal_Request"
    "flexiv_msgs/action/Move_SendGoal_Response" "flexiv_msgs/msg/Digital" "flexiv_msgs/msg/GPIOStates" "flexiv_msgs/msg/JointPosVel"
    "flexiv_msgs/msg/Mode" "flexiv_msgs/msg/RobotStates" "flexiv_rdk/msg/CartesianCommand" "flexiv_rdk/msg/CartesianCommands"
    "flexiv_rdk/msg/JointPositionCommand" "flexiv_rdk/msg/JointPositionCommands" "flexiv_rdk/msg/JointTorqueCommand" "flexiv_rdk/msg/JointTorqueCommands"
    "flexiv_rdk/msg/RobotState" "flexiv_rdk/msg/RobotStates" "flexiv_rdk/srv/Invoke_Request" "flexiv_rdk/srv/Invoke_Response"
    "geometry_msgs/msg/Point" "geometry_msgs/msg/Pose" "geometry_msgs/msg/PoseStamped" "geometry_msgs/msg/Quaternion"
    "geometry_msgs/msg/Transform" "geometry_msgs/msg/Twist" "geometry_msgs/msg/TwistStamped" "geometry_msgs/msg/Vector3"
    "geometry_msgs/msg/Wrench" "geometry_msgs/msg/WrenchStamped" "sensor_msgs/msg/JointState" "std_msgs/msg/Bool"
    "std_msgs/msg/Header" "std_srvs/srv/Trigger_Request" "std_srvs/srv/Trigger_Response" "trajectory_msgs/msg/JointTrajectory"
    "trajectory_msgs/msg/JointTrajectoryPoint" "trajectory_msgs/msg/MultiDOFJointTrajectory" "trajectory_msgs/msg/MultiDOFJointTrajectoryPoint" "unique_identifier_msgs/msg/UUID"
  ))
(defparameter *routes*
  '(
    "/dynamic_joint_states" "/external_wrench_in_base_broadcaster/external_wrench_in_base" "/external_wrench_in_tcp_broadcaster/external_wrench_in_tcp" "/force_torque_sensor_broadcaster/wrench"
    "/joint_states" "/rdk/getRobotStates" "/rizon_arm_controller/follow_joint_trajectory/_action/get_result" "/rizon_arm_controller/follow_joint_trajectory/_action/get_result"
    "/rizon_arm_controller/follow_joint_trajectory/_action/get_result" "/rizon_arm_controller/follow_joint_trajectory/_action/get_result" "/rizon_arm_controller/follow_joint_trajectory/_action/get_result" "/rdk/Gripper/getGripperStates"
    "/rdk/Gripper/grasp" "/rdk/Gripper/move" "/rdk/Gripper/stop" "/rdk/Model/getCoriolisForce"
  ))
(defparameter *rt-operations*
  '(
  ))
(defparameter *feedback-routes* '(
    "/dynamic_joint_states" "/external_wrench_in_base_broadcaster/external_wrench_in_base" "/external_wrench_in_tcp_broadcaster/external_wrench_in_tcp" "/force_torque_sensor_broadcaster/wrench"
    "/joint_states" "/rdk/getRobotStates"
  ))
(defparameter *command-routes* '(
    "/rizon_arm_controller/follow_joint_trajectory/_action/get_result" "/rdk/Gripper/getGripperStates" "/rdk/Gripper/grasp" "/rdk/Gripper/move"
    "/rdk/Gripper/stop" "/rdk/Model/getCoriolisForce"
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
(defparameter *sample-frame* #(0 1 0 0 6 1))
(defparameter *record-fields*
  (list
   (list :pin 0 0 4 1 nil #(6))
   (list :state 1 0 5 1 nil #(1))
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
      (funcall (robot-client-transport client) "flexiv.version")
      *default-version*))

(defun robot-profile (client)
  (if (not *has-profile*) 0
      (if (robot-client-transport client)
          (funcall (robot-client-transport client) "flexiv.profile")
          *default-profile-id*)))

(defun robot-encode-wire (client type-id payload &optional big-endian)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "flexiv.wire.encode" type-id big-endian (robot-client-memory-index client) payload)
      (values 0 (copy-seq payload))))

(defun robot-decode-wire (client type-id wire &optional rmw-buffer)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "flexiv.wire.decode" type-id rmw-buffer (robot-client-memory-index client) wire)
      (values 0 (copy-seq wire))))

(defun robot-feedback-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "flexiv.feedback.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-feedback-take (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "flexiv.feedback.take" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 #())))

(defun robot-command-submit (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "flexiv.command.submit" (robot-client-capability client) (robot-client-memory-index client) req)
      (values 0 (copy-seq req))))

(defun robot-command-result (client req)
  (if (robot-client-transport client)
      (funcall (robot-client-transport client) "flexiv.command.result" (robot-client-capability client) (robot-client-memory-index client) req)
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
(defparameter *flexiv-mode-idle* 0)
(defparameter *flexiv-mode-rt-joint-position* 1)
(defparameter *flexiv-mode-rt-joint-torque* 2)
(defparameter *flexiv-mode-nrt-cartesian* 4)
(defparameter *flexiv-mode-nrt-plan-exec* 5)
(defparameter *flexiv-gripper-move* 1)
(defparameter *flexiv-gripper-grasp* 2)
(defparameter *flexiv-fault-none* 0)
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
;; Record FlexivOperationalModeCmd: Flexiv RDK SetMode, Enable, and ClearFault command
(defstruct flexiv-operational-mode-cmd (rdk-mode-code 2) (enable-drive-bit 1) (clear-fault-bit 1) (plan-index-id 0) (watchdog-ms 100))
(defun flexiv-operational-mode-cmd-validate (r)
  (and (flexiv-operational-mode-cmd-p r) (let ((v (flexiv-operational-mode-cmd-rdk-mode-code r))) (and (integerp v) (<= 0 v 7))) (let ((v (flexiv-operational-mode-cmd-enable-drive-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (flexiv-operational-mode-cmd-clear-fault-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (flexiv-operational-mode-cmd-plan-index-id r))) (and (integerp v) (<= 0 v 255))) (let ((v (flexiv-operational-mode-cmd-watchdog-ms r))) (and (integerp v) (<= 1 v 2000)))))
(defun flexiv-operational-mode-cmd-encode (r)
  (when (flexiv-operational-mode-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464994817)
      (wros-write-i32-le out 4 (flexiv-operational-mode-cmd-rdk-mode-code r))
      (wros-write-i32-le out 8 (flexiv-operational-mode-cmd-enable-drive-bit r))
      (wros-write-i32-le out 12 (flexiv-operational-mode-cmd-clear-fault-bit r))
      (wros-write-i32-le out 16 (flexiv-operational-mode-cmd-plan-index-id r))
      (wros-write-i32-le out 20 (flexiv-operational-mode-cmd-watchdog-ms r))
      out)))
(defun flexiv-operational-mode-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464994817))
    (let ((r (make-flexiv-operational-mode-cmd :rdk-mode-code (wros-read-i32-le b 4) :enable-drive-bit (wros-read-i32-le b 8) :clear-fault-bit (wros-read-i32-le b 12) :plan-index-id (wros-read-i32-le b 16) :watchdog-ms (wros-read-i32-le b 20))))
      (when (flexiv-operational-mode-cmd-validate r) r))))
;; Record FlexivRtJointTorqueCmd: 1kHz Flexiv RDK StreamJointTorque / StreamJointPosition
(defstruct flexiv-rt-joint-torque-cmd (control-mode-code 2) (axis-index 3) (pos-q-mrad 400) (torque-mnm 6500) (max-vel-mrad-s 1500))
(defun flexiv-rt-joint-torque-cmd-validate (r)
  (and (flexiv-rt-joint-torque-cmd-p r) (let ((v (flexiv-rt-joint-torque-cmd-control-mode-code r))) (and (integerp v) (<= 1 v 3))) (let ((v (flexiv-rt-joint-torque-cmd-axis-index r))) (and (integerp v) (<= 0 v 6))) (let ((v (flexiv-rt-joint-torque-cmd-pos-q-mrad r))) (and (integerp v) (<= -3142 v 3142))) (let ((v (flexiv-rt-joint-torque-cmd-torque-mnm r))) (and (integerp v) (<= -120000 v 120000))) (let ((v (flexiv-rt-joint-torque-cmd-max-vel-mrad-s r))) (and (integerp v) (<= 50 v 4000)))))
(defun flexiv-rt-joint-torque-cmd-encode (r)
  (when (flexiv-rt-joint-torque-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464994818)
      (wros-write-i32-le out 4 (flexiv-rt-joint-torque-cmd-control-mode-code r))
      (wros-write-i32-le out 8 (flexiv-rt-joint-torque-cmd-axis-index r))
      (wros-write-i32-le out 12 (flexiv-rt-joint-torque-cmd-pos-q-mrad r))
      (wros-write-i32-le out 16 (flexiv-rt-joint-torque-cmd-torque-mnm r))
      (wros-write-i32-le out 20 (flexiv-rt-joint-torque-cmd-max-vel-mrad-s r))
      out)))
(defun flexiv-rt-joint-torque-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464994818))
    (let ((r (make-flexiv-rt-joint-torque-cmd :control-mode-code (wros-read-i32-le b 4) :axis-index (wros-read-i32-le b 8) :pos-q-mrad (wros-read-i32-le b 12) :torque-mnm (wros-read-i32-le b 16) :max-vel-mrad-s (wros-read-i32-le b 20))))
      (when (flexiv-rt-joint-torque-cmd-validate r) r))))
;; Record FlexivCartesianImpedanceCmd: Flexiv RDK Cartesian impedance stiffness and Gripper command
(defstruct flexiv-cartesian-impedance-cmd (gripper-op-code 2) (width-um 42000) (force-limit-mn 25000) (trans-stiff-n-m 2500) (do-port-mask 1))
(defun flexiv-cartesian-impedance-cmd-validate (r)
  (and (flexiv-cartesian-impedance-cmd-p r) (let ((v (flexiv-cartesian-impedance-cmd-gripper-op-code r))) (and (integerp v) (<= 0 v 3))) (let ((v (flexiv-cartesian-impedance-cmd-width-um r))) (and (integerp v) (<= 0 v 100000))) (let ((v (flexiv-cartesian-impedance-cmd-force-limit-mn r))) (and (integerp v) (<= 1000 v 60000))) (let ((v (flexiv-cartesian-impedance-cmd-trans-stiff-n-m r))) (and (integerp v) (<= 100 v 10000))) (let ((v (flexiv-cartesian-impedance-cmd-do-port-mask r))) (and (integerp v) (<= 0 v 65535)))))
(defun flexiv-cartesian-impedance-cmd-encode (r)
  (when (flexiv-cartesian-impedance-cmd-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464994819)
      (wros-write-i32-le out 4 (flexiv-cartesian-impedance-cmd-gripper-op-code r))
      (wros-write-i32-le out 8 (flexiv-cartesian-impedance-cmd-width-um r))
      (wros-write-i32-le out 12 (flexiv-cartesian-impedance-cmd-force-limit-mn r))
      (wros-write-i32-le out 16 (flexiv-cartesian-impedance-cmd-trans-stiff-n-m r))
      (wros-write-i32-le out 20 (flexiv-cartesian-impedance-cmd-do-port-mask r))
      out)))
(defun flexiv-cartesian-impedance-cmd-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464994819))
    (let ((r (make-flexiv-cartesian-impedance-cmd :gripper-op-code (wros-read-i32-le b 4) :width-um (wros-read-i32-le b 8) :force-limit-mn (wros-read-i32-le b 12) :trans-stiff-n-m (wros-read-i32-le b 16) :do-port-mask (wros-read-i32-le b 20))))
      (when (flexiv-cartesian-impedance-cmd-validate r) r))))
;; Record FlexivRobotStatesTelemetry: Flexiv RDK RobotStates, digital IO, and external wrench telemetry
(defstruct flexiv-robot-states-telemetry (rdk-mode-code 2) (fault-state-bit 0) (joint-q-mrad 398) (ext-force-mn 1250) (digital-in-mask 5))
(defun flexiv-robot-states-telemetry-validate (r)
  (and (flexiv-robot-states-telemetry-p r) (let ((v (flexiv-robot-states-telemetry-rdk-mode-code r))) (and (integerp v) (<= 0 v 7))) (let ((v (flexiv-robot-states-telemetry-fault-state-bit r))) (and (integerp v) (<= 0 v 1))) (let ((v (flexiv-robot-states-telemetry-joint-q-mrad r))) (and (integerp v) (<= -3142 v 3142))) (let ((v (flexiv-robot-states-telemetry-ext-force-mn r))) (and (integerp v) (<= -200000 v 200000))) (let ((v (flexiv-robot-states-telemetry-digital-in-mask r))) (and (integerp v) (<= 0 v 65535)))))
(defun flexiv-robot-states-telemetry-encode (r)
  (when (flexiv-robot-states-telemetry-validate r)
    (let ((out (make-array 24 :initial-element 0)))
      (wros-write-i32-le out 0 1464994820)
      (wros-write-i32-le out 4 (flexiv-robot-states-telemetry-rdk-mode-code r))
      (wros-write-i32-le out 8 (flexiv-robot-states-telemetry-fault-state-bit r))
      (wros-write-i32-le out 12 (flexiv-robot-states-telemetry-joint-q-mrad r))
      (wros-write-i32-le out 16 (flexiv-robot-states-telemetry-ext-force-mn r))
      (wros-write-i32-le out 20 (flexiv-robot-states-telemetry-digital-in-mask r))
      out)))
(defun flexiv-robot-states-telemetry-decode (b)
  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) 1464994820))
    (let ((r (make-flexiv-robot-states-telemetry :rdk-mode-code (wros-read-i32-le b 4) :fault-state-bit (wros-read-i32-le b 8) :joint-q-mrad (wros-read-i32-le b 12) :ext-force-mn (wros-read-i32-le b 16) :digital-in-mask (wros-read-i32-le b 20))))
      (when (flexiv-robot-states-telemetry-validate r) r))))
;; Subsystem FlexivModeLifecycleClient: flexiv::rdk::Robot::Enable / SetMode / ClearFault
(defstruct flexiv-mode-lifecycle-client client (next-seq 1))
(defun flexiv-mode-lifecycle-client-enable-and-set-rdk-mode (s cmd)
  (let ((wire (flexiv-operational-mode-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (flexiv-mode-lifecycle-client-next-seq s))) (incf (flexiv-mode-lifecycle-client-next-seq s)) (robot-submit-command-seq (flexiv-mode-lifecycle-client-client s) seq wire)))))
;; Subsystem FlexivRtTorqueMotionClient: flexiv::rdk::Robot::StreamJointTorque
(defstruct flexiv-rt-torque-motion-client client (next-seq 1))
(defun flexiv-rt-torque-motion-client-stream-joint-torque-command (s cmd)
  (let ((wire (flexiv-rt-joint-torque-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (flexiv-rt-torque-motion-client-next-seq s))) (incf (flexiv-rt-torque-motion-client-next-seq s)) (robot-submit-command-seq (flexiv-rt-torque-motion-client-client s) seq wire)))))
;; Subsystem FlexivCartesianGripperClient: flexiv::rdk::Gripper::Grasp / Robot::SetCartesianImpedance
(defstruct flexiv-cartesian-gripper-client client (next-seq 1))
(defun flexiv-cartesian-gripper-client-set-cartesian-stiffness-and-gripper (s cmd)
  (let ((wire (flexiv-cartesian-impedance-cmd-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (flexiv-cartesian-gripper-client-next-seq s))) (incf (flexiv-cartesian-gripper-client-next-seq s)) (robot-submit-command-seq (flexiv-cartesian-gripper-client-client s) seq wire)))))
;; Subsystem FlexivRobotStatesClient: flexiv_msgs::msg::Digital / flexiv::rdk::RobotStates
(defstruct flexiv-robot-states-client client (next-seq 1))
(defun flexiv-robot-states-client-decode-robot-states-and-digital-io (s cmd)
  (let ((wire (flexiv-robot-states-telemetry-encode cmd)))
    (if (null wire) (values 22 #())
        (let ((seq (flexiv-robot-states-client-next-seq s))) (incf (flexiv-robot-states-client-next-seq s)) (robot-submit-feedback-seq (flexiv-robot-states-client-client s) seq wire)))))
(defparameter *mujoco-submit-bytes* 288)
(defparameter *mujoco-result-bytes* 40)
(defparameter *mujoco-status-out-of-range* 13)
(defparameter *mujoco-nq* 7)
(defparameter *mujoco-nv* 7)
(defparameter *mujoco-nu* 7)
(defparameter *mujoco-direct-steps* 128)
(defparameter *native-method-chunks*
  (list
    ",Gripper.getGripperStates,Gripper.grasp,Gripper.move,Gripper.stop,Model.getCoriolisForce,Model.getCoriolisMatrix,Model.getGravityForce,Model.getJacobian,Model.getJacobianDot,Model.getMassMatrix,Model.reload,Model.update,Robot.clearFault,Robot.connect,Robot.disconnect,Robot.enable,Robot.executePlan,Robot.executePrimitive,Robot.getGlobalVariables,Robot.getMode,Robot.getPlanInfo,Robot.getPlanNameList,Robot.getPrimitiveStates,Robot.info,Robot.isBusy,Robot.isConnected,Robot.isEnablingButtonPressed,Robot.isEstopReleased,Robot.isFault,Robot.isOperational,Robot.isRecoveryState,Robot.isStopped,Robot.pausePlan,Robot.readDigitalInput,Robot.resetCartesianStiffness,Robot.resetMaxContactWrench,Robot.resetNullSpacePosture,Robot.runAutoRecovery,Robot.sendCartesianMotionForce,Robot.sendJointPosition,Robot.setCartesianStiffness,Robot.setForceControlAxis,Robot.setForceControlFrame,Robot.setGlobalVariables,Robot.setMaxContactWrench,Robot.setMode,Robot.setNullSpacePosture,Robot.setPassiveForceControl,Robot.stop,Robot.switchTcp,Robot.writeDigitalOutput,getRobotStates,streamCartesianMotionForce,streamJointPosition,streamJointTorque,"
  ))
(defparameter *native-group-chunks*
  (list
    ",flexiv_rdk,"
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
