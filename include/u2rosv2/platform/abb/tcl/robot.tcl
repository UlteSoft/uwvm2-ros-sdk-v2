if {![namespace exists ::uwrosv2_obs]} {
    source [file join [file dirname [info script]] observation.tcl]
}
namespace eval ::uwrosv2_robot {
    variable extension_module "uwvm_ros_v2.platform_extension.abb.v1"
    variable default_version 1280
    variable default_profile_id 66756009
    variable has_profile 1
    variable has_rt 0
    variable profile_count 2
    variable wire_type_count 3
    variable official_record_count 139
    variable official_constant_count 127
    variable route_count 6
    variable route_sample_count 6
    variable feedback_route_count 2
    variable command_route_count 4
    variable rt_op_count 0
    variable native_method_count 286
    variable operations [list \
        [list abb.version] \
        [list abb.profile] \
        [list abb.wire.decode] \
        [list abb.wire.encode] \
        [list abb.feedback.submit] \
        [list abb.feedback.take] \
        [list abb.command.submit] \
        [list abb.command.result] \
    ]
    variable sample_frame [list 0 0 72 65 0 0 48 192 0 0 0 63]
    variable record_fields [list {x 0 0 0 4 0 {0 0 72 65}} {y 1 0 4 4 0 {0 0 48 192}} {z 2 0 8 4 0 {0 0 0 63}}]
    array set profiles {
        PROFILE_ABB_ROBOT_DRIVER_0_5_0 66756009 PROFILE_ABB_ROS2_1_0_0 1147717684
    }
    array set wire_types {
        WIRE_TYPE_ABB_RAPID_MSGS_POS 1 WIRE_TYPE_ABB_RAPID_MSGS_ORIENT 2 WIRE_TYPE_ABB_RAPID_MSGS_POSE 3
    }
    variable official_records [list \
        "std_msgs/Header" \
        "abb_egm_msgs/EGMChannelState" \
        "abb_egm_msgs/EGMState" \
        "abb_rapid_msgs/ConfData" \
        "abb_rapid_msgs/ExtJoint" \
        "abb_rapid_msgs/RobJoint" \
        "abb_rapid_msgs/JointTarget" \
        "abb_rapid_msgs/Pos" \
        "abb_rapid_msgs/Orient" \
        "abb_rapid_msgs/LoadData" \
        "abb_rapid_msgs/Pose" \
        "abb_rapid_msgs/RobTarget" \
        "abb_rapid_msgs/ToolData" \
        "abb_rapid_msgs/WObjData" \
        "abb_rapid_sm_addin_msgs/EGMActivateSettings" \
        "abb_rapid_sm_addin_msgs/EGMRunSettings" \
        "abb_rapid_sm_addin_msgs/EGMSetupSettings" \
        "abb_rapid_sm_addin_msgs/EGMStopSettings" \
        "abb_rapid_sm_addin_msgs/EGMSettings" \
        "abb_rapid_sm_addin_msgs/StateMachineState" \
        "abb_rapid_sm_addin_msgs/RuntimeState" \
        "abb_rapid_sm_addin_msgs/GetEGMSettingsRequest" \
        "abb_rapid_sm_addin_msgs/GetEGMSettingsResponse" \
        "abb_rapid_sm_addin_msgs/SetEGMSettingsRequest" \
        "abb_rapid_sm_addin_msgs/SetEGMSettingsResponse" \
        "abb_rapid_sm_addin_msgs/SetRAPIDRoutineRequest" \
        "abb_rapid_sm_addin_msgs/SetRAPIDRoutineResponse" \
        "abb_rapid_sm_addin_msgs/SetSGCommandRequest" \
        "abb_rapid_sm_addin_msgs/SetSGCommandResponse" \
        "abb_robot_msgs/MechanicalUnitState" \
        "abb_robot_msgs/RAPIDSymbolPath" \
        "abb_robot_msgs/RAPIDTaskState" \
        "abb_robot_msgs/ServiceResponses" \
        "abb_robot_msgs/SystemState" \
        "abb_robot_msgs/GetFileContentsRequest" \
        "abb_robot_msgs/GetFileContentsResponse" \
        "abb_robot_msgs/GetIOSignalRequest" \
        "abb_robot_msgs/GetIOSignalResponse" \
        "abb_robot_msgs/GetRAPIDBoolRequest" \
        "abb_robot_msgs/GetRAPIDBoolResponse" \
        "abb_robot_msgs/GetRAPIDDnumRequest" \
        "abb_robot_msgs/GetRAPIDDnumResponse" \
        "abb_robot_msgs/GetRAPIDNumRequest" \
        "abb_robot_msgs/GetRAPIDNumResponse" \
        "abb_robot_msgs/GetRAPIDStringRequest" \
        "abb_robot_msgs/GetRAPIDStringResponse" \
        "abb_robot_msgs/GetRAPIDSymbolRequest" \
        "abb_robot_msgs/GetRAPIDSymbolResponse" \
        "abb_robot_msgs/GetRobotControllerDescriptionRequest" \
        "abb_robot_msgs/GetRobotControllerDescriptionResponse" \
        "abb_robot_msgs/GetSpeedRatioRequest" \
        "abb_robot_msgs/GetSpeedRatioResponse" \
        "abb_robot_msgs/SetFileContentsRequest" \
        "abb_robot_msgs/SetFileContentsResponse" \
        "abb_robot_msgs/SetIOSignalRequest" \
        "abb_robot_msgs/SetIOSignalResponse" \
        "abb_robot_msgs/SetRAPIDBoolRequest" \
        "abb_robot_msgs/SetRAPIDBoolResponse" \
        "abb_robot_msgs/SetRAPIDDnumRequest" \
        "abb_robot_msgs/SetRAPIDDnumResponse" \
        "abb_robot_msgs/SetRAPIDNumRequest" \
        "abb_robot_msgs/SetRAPIDNumResponse" \
        "abb_robot_msgs/SetRAPIDStringRequest" \
        "abb_robot_msgs/SetRAPIDStringResponse" \
        "abb_robot_msgs/SetRAPIDSymbolRequest" \
        "abb_robot_msgs/SetRAPIDSymbolResponse" \
        "abb_robot_msgs/SetSpeedRatioRequest" \
        "abb_robot_msgs/SetSpeedRatioResponse" \
        "abb_robot_msgs/TriggerWithResultCodeRequest" \
        "abb_robot_msgs/TriggerWithResultCodeResponse" \
        "abb_proto/abb.robot.Header" \
        "abb_proto/abb.robot.RobotControllerDescription" \
        "abb_proto/abb.robot.RobotWareVersion" \
        "abb_proto/abb.robot.Cartesian" \
        "abb_proto/abb.robot.Quaternion" \
        "abb_proto/abb.robot.Pose" \
        "abb_proto/abb.robot.RobotIndicators" \
        "abb_proto/abb.robot.OptionIndicators" \
        "abb_proto/abb.robot.AddInIndicators" \
        "abb_proto/abb.robot.SystemIndicators" \
        "abb_proto/abb.robot.Transmission" \
        "abb_proto/abb.robot.Arm" \
        "abb_proto/abb.robot.Joint" \
        "abb_proto/abb.robot.StandardizedJoint" \
        "abb_proto/abb.robot.Single" \
        "abb_proto/abb.robot.Robot" \
        "abb_proto/abb.robot.MechanicalUnit" \
        "abb_proto/abb.robot.MechanicalUnitGroup" \
        "abb_proto/abb.robot.RAPIDModule" \
        "abb_proto/abb.robot.RAPIDTask" \
        "abb_proto/abb.egm.EgmHeader" \
        "abb_proto/abb.egm.EgmCartesian" \
        "abb_proto/abb.egm.EgmQuaternion" \
        "abb_proto/abb.egm.EgmEuler" \
        "abb_proto/abb.egm.EgmClock" \
        "abb_proto/abb.egm.EgmPose" \
        "abb_proto/abb.egm.EgmCartesianSpeed" \
        "abb_proto/abb.egm.EgmJoints" \
        "abb_proto/abb.egm.EgmExternalJoints" \
        "abb_proto/abb.egm.EgmPlanned" \
        "abb_proto/abb.egm.EgmSpeedRef" \
        "abb_proto/abb.egm.EgmPathCorr" \
        "abb_proto/abb.egm.EgmFeedBack" \
        "abb_proto/abb.egm.EgmMotorState" \
        "abb_proto/abb.egm.EgmMCIState" \
        "abb_proto/abb.egm.EgmRapidCtrlExecState" \
        "abb_proto/abb.egm.EgmTestSignals" \
        "abb_proto/abb.egm.EgmMeasuredForce" \
        "abb_proto/abb.egm.EgmRobot" \
        "abb_proto/abb.egm.EgmSensor" \
        "abb_proto/abb.egm.EgmSensorPathCorr" \
        "abb_proto/abb.egm.wrapper.Header" \
        "abb_proto/abb.egm.wrapper.Status" \
        "abb_proto/abb.egm.wrapper.Clock" \
        "abb_proto/abb.egm.wrapper.Joints" \
        "abb_proto/abb.egm.wrapper.JointSpace" \
        "abb_proto/abb.egm.wrapper.Cartesian" \
        "abb_proto/abb.egm.wrapper.Euler" \
        "abb_proto/abb.egm.wrapper.Quaternion" \
        "abb_proto/abb.egm.wrapper.CartesianPose" \
        "abb_proto/abb.egm.wrapper.CartesianVelocity" \
        "abb_proto/abb.egm.wrapper.CartesianSpace" \
        "abb_proto/abb.egm.wrapper.Robot" \
        "abb_proto/abb.egm.wrapper.External" \
        "abb_proto/abb.egm.wrapper.Feedback" \
        "abb_proto/abb.egm.wrapper.Planned" \
        "abb_proto/abb.egm.wrapper.Input" \
        "abb_proto/abb.egm.wrapper.Output" \
        "abb_proto/abb.egm.wrapper.trajectory.JointGoal" \
        "abb_proto/abb.egm.wrapper.trajectory.CartesianGoal" \
        "abb_proto/abb.egm.wrapper.trajectory.RobotGoal" \
        "abb_proto/abb.egm.wrapper.trajectory.ExternalGoal" \
        "abb_proto/abb.egm.wrapper.trajectory.PointGoal" \
        "abb_proto/abb.egm.wrapper.trajectory.RobotPositionGoal" \
        "abb_proto/abb.egm.wrapper.trajectory.RobotVelocityGoal" \
        "abb_proto/abb.egm.wrapper.trajectory.TrajectoryGoal" \
        "abb_proto/abb.egm.wrapper.trajectory.StaticPositionGoal" \
        "abb_proto/abb.egm.wrapper.trajectory.StaticVelocityGoal" \
        "abb_proto/abb.egm.wrapper.trajectory.ExecutionProgress" \
    ]
    variable routes [list \
        "/abb/read" \
        "/abb/read" \
        "/abb/publish" \
        "/abb/call" \
        "/abb/call" \
        "/abb/publish" \
    ]
    array set official_constants {
        CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_UNDEFINED 1
        CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_ERROR 2
        CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_STOPPED 3
        CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_RUNNING 4
        CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_MOTORS_UNDEFINED 1
        CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_MOTORS_ON 2
        CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_MOTORS_OFF 3
        CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_RAPID_UNDEFINED 1
        CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_RAPID_STOPPED 2
        CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_RAPID_RUNNING 3
        CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_UNKNOWN 1
        CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_IDLE 2
        CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_INITIALIZE 3
        CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_RUN_RAPID_ROUTINE 4
        CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_RUN_EGM_ROUTINE 5
        CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_UNKNOWN 1
        CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_NONE 2
        CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_RUN_JOINT 3
        CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_RUN_POSE 4
        CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_STOP 5
        CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_START_STREAM 6
        CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_STOP_STREAM 7
        CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_UNKNOWN 1
        CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_NONE 2
        CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_INITIALIZE 3
        CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_CALIBRATE 4
        CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_MOVE_TO 5
        CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_GRIP_IN 6
        CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_GRIP_OUT 7
        CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_ON_1 8
        CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_ON_2 9
        CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_OFF_1 10
        CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_OFF_2 11
        CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_ON_1 12
        CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_ON_2 13
        CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_OFF_1 14
        CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_OFF_2 15
        CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_UNKNOWN 1
        CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_READY 2
        CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_STOPPED 3
        CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_STARTED 4
        CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_UNINITIALIZED 5
        CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SUCCESS ""
        CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SUCCESS 1
        CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_FAILED "Service failed (e.g. timeout or resource not found, see the DEBUG log for details)"
        CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_FAILED 2
        CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SERVER_IS_BUSY "Server is busy"
        CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SERVER_IS_BUSY 1001
        CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_FILENAME "Filename is empty"
        CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_FILENAME 2001
        CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_SIGNAL_NAME "Signal name is empty"
        CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_SIGNAL_NAME 2002
        CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_RAPID_TASK_NAME "RAPID task name is empty"
        CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_RAPID_TASK_NAME 2003
        CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_RAPID_MODULE_NAME "RAPID module name is empty"
        CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_RAPID_MODULE_NAME 2004
        CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_RAPID_SYMBOL_NAME "RAPID symbol name is empty"
        CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_RAPID_SYMBOL_NAME 2005
        CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_NOT_IN_AUTO_MODE "Robot controller is not in AUTO mode"
        CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_NOT_IN_AUTO_MODE 3001
        CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_MOTORS_ARE_OFF "Motors are off"
        CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_MOTORS_ARE_OFF 3002
        CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_MOTORS_ARE_ON "Motors are on"
        CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_MOTORS_ARE_ON 3003
        CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RAPID_NOT_STOPPED "RAPID has not been stopped"
        CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_RAPID_NOT_STOPPED 3004
        CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RAPID_NOT_RUNNING "RAPID is not running"
        CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_RAPID_NOT_RUNNING 3005
        CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SM_RUNTIME_STATES_MISSING "No runtime states received for any StateMachine Add-In instance"
        CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SM_RUNTIME_STATES_MISSING 4001
        CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SM_UNKNOWN_RAPID_TASK "RAPID task not found among known StateMachine Add-In instances"
        CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SM_UNKNOWN_RAPID_TASK 4002
        CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SM_UNINITIALIZED "StateMachine Add-In instance has not been initialized"
        CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SM_UNINITIALIZED 4003
        CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_UNDEFINED 0
        CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_NONE 1
        CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_TCP_ROBOT 2
        CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_ROBOT 3
        CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_SINGLE 4
        CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_MODE_DEACTIVATED 0
        CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_MODE_ACTIVATED 1
        CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_UNKNOWN 1
        CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_READY 2
        CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_STOPPED 3
        CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_STARTED 4
        CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_UNINITIALIZED 5
        CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_UNDEFINED 0
        CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_COMMAND 1
        CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_DATA 2
        CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_CORRECTION 3
        CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_PATH_CORRECTION 4
        CONST_ABB_PROTO_ABB_EGM_EGMMOTORSTATE_MOTORSTATETYPE_MOTORS_UNDEFINED 0
        CONST_ABB_PROTO_ABB_EGM_EGMMOTORSTATE_MOTORSTATETYPE_MOTORS_ON 1
        CONST_ABB_PROTO_ABB_EGM_EGMMOTORSTATE_MOTORSTATETYPE_MOTORS_OFF 2
        CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_UNDEFINED 0
        CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_ERROR 1
        CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_STOPPED 2
        CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_RUNNING 3
        CONST_ABB_PROTO_ABB_EGM_EGMRAPIDCTRLEXECSTATE_RAPIDCTRLEXECSTATETYPE_RAPID_UNDEFINED 0
        CONST_ABB_PROTO_ABB_EGM_EGMRAPIDCTRLEXECSTATE_RAPIDCTRLEXECSTATETYPE_RAPID_STOPPED 1
        CONST_ABB_PROTO_ABB_EGM_EGMRAPIDCTRLEXECSTATE_RAPIDCTRLEXECSTATETYPE_RAPID_RUNNING 2
        CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_MESSAGETYPE_UNDEFINED 0
        CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_MESSAGETYPE_DATA 1
        CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_UNKNOWN 0
        CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_6_10_AND_NEWER 1
        CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_BETWEEN_6_AND_6_06_03 2
        CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_BETWEEN_6_07_AND_6_09_02 3
        CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_EGMVERSION_EGM_UNKNOWN 0
        CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_EGMVERSION_EGM_1_0 1
        CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_EGMVERSION_EGM_1_1 2
        CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_UNDEFINED 0
        CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_ERROR 1
        CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_STOPPED 2
        CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_RUNNING 3
        CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_MOTORSTATE_MOTORS_UNDEFINED 0
        CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_MOTORSTATE_MOTORS_ON 1
        CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_MOTORSTATE_MOTORS_OFF 2
        CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_RAPIDEXECUTIONSTATE_RAPID_UNDEFINED 0
        CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_RAPIDEXECUTIONSTATE_RAPID_STOPPED 1
        CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_RAPIDEXECUTIONSTATE_RAPID_RUNNING 2
        CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_UNDEFINED 0
        CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_NORMAL 1
        CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_RAMP_DOWN 2
        CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_STATIC_GOAL 3
        CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_SUBSTATE_NONE 0
        CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_SUBSTATE_RUNNING 1
        CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_SUBSTATE_FINISHED 2
    }
    array set rt_operations {
    }
    array set route_roles {
        "/abb/read" feedback
        "/abb/publish" command
        "/abb/call" command
    }
    array set official_record_set {}
    foreach _k $official_records { set official_record_set($_k) 1 }
    array set route_set {}
    foreach _k $routes { set route_set($_k) 1 }
    proc _plat_is_u32 {v} { expr {[regexp {^(?:0|[1-9][0-9]*)$} $v] && $v <= 4294967295} }
    proc _plat_is_u64 {v} { expr {[regexp {^(?:0|[1-9][0-9]*)$} $v] && $v <= 18446744073709551615} }
    proc _plat_is_bytes {b min} { if {[catch {llength $b} len] || $len < $min} { return 0 }; foreach x $b { if {![regexp {^(?:0|[1-9][0-9]*)$} $x] || $x > 255} { return 0 } }; return 1 }
    proc has_official_record {name} { variable official_record_set; info exists official_record_set($name) }
    proc has_route {ep} { variable route_set; info exists route_set($ep) }
    proc route_role {ep} { variable route_roles; if {[info exists route_roles($ep)]} { return $route_roles($ep) }; return {} }
    proc agp_page_count {total_len page_cap} { if {![_plat_is_u64 $total_len] || $total_len == 0 || ![_plat_is_u32 $page_cap] || $page_cap == 0} { return 0 }; expr {($total_len - 1) / $page_cap + 1} }
    proc rt_op_name {tid} { variable rt_operations; if {[info exists rt_operations($tid)]} { return $rt_operations($tid) }; return {} }
    proc agp_encode_page {flags total_len page_offset payload} {
        if {![_plat_is_u32 $flags] || ![_plat_is_u64 $total_len] || ![_plat_is_u32 $page_offset] || ![_plat_is_bytes $payload 0]} { return {} }
        set plen [llength $payload]
        if {$plen > 4294967295 || ($page_offset + $plen) > $total_len} { return {} }
        set out {65 71 80 1}
        set fl [expr {$flags}]; for {set i 0} {$i < 4} {incr i} { lappend out [expr {($fl >> ($i * 8)) & 0xff}] }
        set tl [expr {$total_len}]; for {set i 0} {$i < 8} {incr i} { lappend out [expr {($tl >> ($i * 8)) & 0xff}] }
        set off [expr {$page_offset}]; for {set i 0} {$i < 4} {incr i} { lappend out [expr {($off >> ($i * 8)) & 0xff}] }
        for {set i 0} {$i < 4} {incr i} { lappend out [expr {($plen >> ($i * 8)) & 0xff}] }
        foreach b $payload { lappend out $b }
        return $out
    }
    proc agp_decode_page {frame} {
        if {![_plat_is_bytes $frame 24]} { return {} }
        set n [llength $frame]
        if {[lindex $frame 0] != 65 || [lindex $frame 1] != 71 || [lindex $frame 2] != 80 || [lindex $frame 3] != 1} { return {} }
        set fl 0; for {set i 0} {$i < 4} {incr i} { set fl [expr {$fl | ([lindex $frame [expr {4 + $i}]] << ($i * 8))}] }
        set tl 0; for {set i 0} {$i < 8} {incr i} { set tl [expr {$tl | ([lindex $frame [expr {8 + $i}]] << ($i * 8))}] }
        set off 0; for {set i 0} {$i < 4} {incr i} { set off [expr {$off | ([lindex $frame [expr {16 + $i}]] << ($i * 8))}] }
        set pl 0; for {set i 0} {$i < 4} {incr i} { set pl [expr {$pl | ([lindex $frame [expr {20 + $i}]] << ($i * 8))}] }
        if {(24 + $pl) != $n || ($off + $pl) > $tl} { return {} }
        return [list $fl $tl $off $pl [lrange $frame 24 end]]
    }

    proc sample_observation {} {
        variable record_fields
        set rec [dict create]
        foreach f $record_fields {
            lassign $f name num idx off w big smp
            dict set rec $name $smp
        }
        return $rec
    }

    proc decode_observation {data} {
        variable record_fields
        set n [llength $data]
        if {$n == 0} { return {} }
        set rec [dict create _wire $data]
        foreach f $record_fields {
            lassign $f name num idx off w big smp
            set v [::uwrosv2_obs::project_bytes $data $n 0 $num $idx loc]
            if {[llength $v] == 0} { return {} }
            dict set rec $name $v
            dict set rec _positions $name $loc
        }
        return $rec
    }

    proc encode_observation {rec} {
        variable sample_frame; variable record_fields
        set out $sample_frame
        if {[dict exists $rec _wire]} { set out [dict get $rec _wire] }
        foreach f $record_fields {
            lassign $f name num idx off w big smp
            if {[catch {dict exists $rec $name} ok] || !$ok} { return {} }
            if {[dict exists $rec _positions $name]} { lassign [dict get $rec _positions $name] off big }
            set v [dict get $rec $name]
            if {[catch {llength $v} vlen] || $vlen != $w} { return {} }
            for {set k 0} {$k < $w} {incr k} {
                set si [expr {$big ? ($w - 1 - $k) : $k}]
                lset out [expr {$off + $k}] [expr {[lindex $v $si] & 0xff}]
            }
        }
        return $out
    }

    proc encode_command_envelope {seq payload} {
        if {![_plat_is_u64 $seq] || ![_plat_is_bytes $payload 0]} { return {} }
        set out {}
        set s [expr {$seq}]
        for {set i 0} {$i < 8} {incr i} {
            lappend out [expr {($s >> ($i * 8)) & 0xff}]
        }
        foreach b $payload { lappend out $b }
        return $out
    }

    proc decode_feedback_envelope {frame} {
        if {![_plat_is_bytes $frame 8]} { return {} }
        set seq 0
        for {set i 0} {$i < 8} {incr i} {
            set b [lindex $frame $i]
            set seq [expr {$seq | ($b << ($i * 8))}]
        }
        set payload [lrange $frame 8 end]
        return [list $seq $payload]
    }

    proc version {{transport {}}} {
        variable default_version
        if {$transport ne ""} { return [uplevel #0 [list $transport "abb.version"]] }
        return $default_version
    }
    proc profile {{transport {}}} {
        variable has_profile; variable default_profile_id
        if {!$has_profile} { return 0 }
        if {$transport ne ""} { return [uplevel #0 [list $transport "abb.profile"]] }
        return $default_profile_id
    }
    proc encode_wire {tid payload {big 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "abb.wire.encode" $tid $big $mem $payload]] }
        return [list 0 $payload]
    }
    proc decode_wire {tid wire {rmw 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "abb.wire.decode" $tid $rmw $mem $wire]] }
        return [list 0 $wire]
    }
    proc feedback_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "abb.feedback.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc feedback_take {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "abb.feedback.take" $cap $mem $req]] }
        return [list 0 {}]
    }
    proc command_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "abb.command.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc command_result {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "abb.command.result" $cap $mem $req]] }
        return [list 0 {}]
    }
    proc submit_command_seq {seq payload {cap 0} {mem 0} {transport {}}} {
        set env [encode_command_envelope $seq $payload]
        if {[llength $env] == 0} { return [list 22 {}] }
        return [command_submit $env $cap $mem $transport]
    }
    proc submit_feedback_seq {seq payload {cap 0} {mem 0} {transport {}}} {
        set env [encode_command_envelope $seq $payload]
        if {[llength $env] == 0} { return [list 22 {}] }
        return [feedback_submit $env $cap $mem $transport]
    }
    proc encode_observation_wire {rec {tid 0} {big 0} {mem 0} {transport {}}} {
        set raw [encode_observation $rec]
        if {[llength $raw] == 0} { return [list 22 {}] }
        return [encode_wire $tid $raw $big $mem $transport]
    }
    variable domain_dof 6
    variable domain_control_hz 250
    variable domain_records [list AbbRwsStateCmd AbbEgmJointCmd AbbRapidIoCmd AbbEgmControllerTelemetry]
    variable domain_subsystems [list AbbRwsStateMachineClient AbbEgmGuidanceClient AbbRapidIoClient AbbControllerMonitorClient]
    array set domain_enums {
        ABB_RWS_OPMODE_INIT 0
        ABB_RWS_OPMODE_AUTO 1
        ABB_RWS_OPMODE_MANUAL_REDUCED 2
        ABB_EGM_STATE_STOPPED 0
        ABB_EGM_STATE_RUNNING 2
        ABB_MOTORS_OFF 0
        ABB_MOTORS_ON 1
        ABB_RAPID_EXEC_RUNNING 1
    }
    proc write_i32_le {v} {
        set u [expr {wide($v) & 0xffffffff}]
        return [list [expr {$u & 0xff}] [expr {($u >> 8) & 0xff}] [expr {($u >> 16) & 0xff}] [expr {($u >> 24) & 0xff}]]
    }
    proc read_i32_le {b o} {
        set u [expr {([lindex $b $o] & 0xff) | (([lindex $b [expr {$o+1}]] & 0xff) << 8) | (([lindex $b [expr {$o+2}]] & 0xff) << 16) | (([lindex $b [expr {$o+3}]] & 0xff) << 24)}]
        if {$u >= 2147483648} { return [expr {$u - 4294967296}] }
        return $u
    }
    proc is_int_in {v lo hi} {
        return [expr {[regexp {^-?(?:0|[1-9][0-9]*)$} $v] && wide($v) >= $lo && wide($v) <= $hi}]
    }
    proc is_bytes24 {b} {
        if {[catch {llength $b} n] || $n != 24} { return 0 }
        foreach x $b {
            if {![regexp {^(?:0|[1-9][0-9]*)$} $x] || $x > 255} { return 0 }
        }
        return 1
    }
    proc abb_rws_state_cmd_sample {} { return [dict create op_mode_code 1 motors_state 1 rapid_exec_flag 1 sm_addin_state 2 mech_unit_idx 0] }
    proc abb_rws_state_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r op_mode_code] || ![is_int_in [dict get $r op_mode_code] 0 4]} { return 0 }
        if {![dict exists $r motors_state] || ![is_int_in [dict get $r motors_state] 0 2]} { return 0 }
        if {![dict exists $r rapid_exec_flag] || ![is_int_in [dict get $r rapid_exec_flag] 0 1]} { return 0 }
        if {![dict exists $r sm_addin_state] || ![is_int_in [dict get $r sm_addin_state] 0 8]} { return 0 }
        if {![dict exists $r mech_unit_idx] || ![is_int_in [dict get $r mech_unit_idx] 0 7]} { return 0 }
        return 1
    }
    proc abb_rws_state_cmd_encode {r} {
        if {![abb_rws_state_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464992001]
        foreach _wb [write_i32_le [dict get $r op_mode_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r motors_state]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r rapid_exec_flag]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r sm_addin_state]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r mech_unit_idx]] { lappend out $_wb }
        return $out
    }
    proc abb_rws_state_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464992001} { return {} }
        set r [dict create op_mode_code [read_i32_le $b 4] motors_state [read_i32_le $b 8] rapid_exec_flag [read_i32_le $b 12] sm_addin_state [read_i32_le $b 16] mech_unit_idx [read_i32_le $b 20]]
        if {[abb_rws_state_cmd_validate $r]} { return $r }; return {}
    }
    proc abb_egm_joint_cmd_sample {} { return [dict create egm_channel_idx 0 axis_index 2 joint_target_mdeg 45000 speed_ref_mdeg_s 25000 cond_min_ms 200] }
    proc abb_egm_joint_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r egm_channel_idx] || ![is_int_in [dict get $r egm_channel_idx] 0 3]} { return 0 }
        if {![dict exists $r axis_index] || ![is_int_in [dict get $r axis_index] 0 5]} { return 0 }
        if {![dict exists $r joint_target_mdeg] || ![is_int_in [dict get $r joint_target_mdeg] -180000 180000]} { return 0 }
        if {![dict exists $r speed_ref_mdeg_s] || ![is_int_in [dict get $r speed_ref_mdeg_s] -120000 120000]} { return 0 }
        if {![dict exists $r cond_min_ms] || ![is_int_in [dict get $r cond_min_ms] 1 5000]} { return 0 }
        return 1
    }
    proc abb_egm_joint_cmd_encode {r} {
        if {![abb_egm_joint_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464992002]
        foreach _wb [write_i32_le [dict get $r egm_channel_idx]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r axis_index]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r joint_target_mdeg]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r speed_ref_mdeg_s]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r cond_min_ms]] { lappend out $_wb }
        return $out
    }
    proc abb_egm_joint_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464992002} { return {} }
        set r [dict create egm_channel_idx [read_i32_le $b 4] axis_index [read_i32_le $b 8] joint_target_mdeg [read_i32_le $b 12] speed_ref_mdeg_s [read_i32_le $b 16] cond_min_ms [read_i32_le $b 20]]
        if {[abb_egm_joint_cmd_validate $r]} { return $r }; return {}
    }
    proc abb_rapid_io_cmd_sample {} { return [dict create signal_port_idx 4 digital_out_val 1 analog_mv_out 5000 rapid_task_idx 0 symbol_tag_id 101] }
    proc abb_rapid_io_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r signal_port_idx] || ![is_int_in [dict get $r signal_port_idx] 0 63]} { return 0 }
        if {![dict exists $r digital_out_val] || ![is_int_in [dict get $r digital_out_val] 0 1]} { return 0 }
        if {![dict exists $r analog_mv_out] || ![is_int_in [dict get $r analog_mv_out] -10000 10000]} { return 0 }
        if {![dict exists $r rapid_task_idx] || ![is_int_in [dict get $r rapid_task_idx] 0 7]} { return 0 }
        if {![dict exists $r symbol_tag_id] || ![is_int_in [dict get $r symbol_tag_id] 1 99999]} { return 0 }
        return 1
    }
    proc abb_rapid_io_cmd_encode {r} {
        if {![abb_rapid_io_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464992003]
        foreach _wb [write_i32_le [dict get $r signal_port_idx]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r digital_out_val]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r analog_mv_out]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r rapid_task_idx]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r symbol_tag_id]] { lappend out $_wb }
        return $out
    }
    proc abb_rapid_io_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464992003} { return {} }
        set r [dict create signal_port_idx [read_i32_le $b 4] digital_out_val [read_i32_le $b 8] analog_mv_out [read_i32_le $b 12] rapid_task_idx [read_i32_le $b 16] symbol_tag_id [read_i32_le $b 20]]
        if {[abb_rapid_io_cmd_validate $r]} { return $r }; return {}
    }
    proc abb_egm_controller_telemetry_sample {} { return [dict create ctrl_mode_code 1 egm_util_pct 73 axis_pos_mdeg 44950 axis_vel_mdeg_s 12000 motors_on_bit 1] }
    proc abb_egm_controller_telemetry_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r ctrl_mode_code] || ![is_int_in [dict get $r ctrl_mode_code] 0 4]} { return 0 }
        if {![dict exists $r egm_util_pct] || ![is_int_in [dict get $r egm_util_pct] 0 100]} { return 0 }
        if {![dict exists $r axis_pos_mdeg] || ![is_int_in [dict get $r axis_pos_mdeg] -180000 180000]} { return 0 }
        if {![dict exists $r axis_vel_mdeg_s] || ![is_int_in [dict get $r axis_vel_mdeg_s] -120000 120000]} { return 0 }
        if {![dict exists $r motors_on_bit] || ![is_int_in [dict get $r motors_on_bit] 0 1]} { return 0 }
        return 1
    }
    proc abb_egm_controller_telemetry_encode {r} {
        if {![abb_egm_controller_telemetry_validate $r]} { return {} }
        set out [write_i32_le 1464992004]
        foreach _wb [write_i32_le [dict get $r ctrl_mode_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r egm_util_pct]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r axis_pos_mdeg]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r axis_vel_mdeg_s]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r motors_on_bit]] { lappend out $_wb }
        return $out
    }
    proc abb_egm_controller_telemetry_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464992004} { return {} }
        set r [dict create ctrl_mode_code [read_i32_le $b 4] egm_util_pct [read_i32_le $b 8] axis_pos_mdeg [read_i32_le $b 12] axis_vel_mdeg_s [read_i32_le $b 16] motors_on_bit [read_i32_le $b 20]]
        if {[abb_egm_controller_telemetry_validate $r]} { return $r }; return {}
    }
    variable _abb_rws_state_machine_client_seq 1
    proc abb_rws_state_machine_client_set_auto_motors_and_rapid {cmd {cap 0} {mem 0} {transport {}}} {
        variable _abb_rws_state_machine_client_seq
        set wire [abb_rws_state_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_abb_rws_state_machine_client_seq; incr _abb_rws_state_machine_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _abb_egm_guidance_client_seq 1
    proc abb_egm_guidance_client_send_egm_joint_reference {cmd {cap 0} {mem 0} {transport {}}} {
        variable _abb_egm_guidance_client_seq
        set wire [abb_egm_joint_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_abb_egm_guidance_client_seq; incr _abb_egm_guidance_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _abb_rapid_io_client_seq 1
    proc abb_rapid_io_client_write_signal_and_symbol {cmd {cap 0} {mem 0} {transport {}}} {
        variable _abb_rapid_io_client_seq
        set wire [abb_rapid_io_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_abb_rapid_io_client_seq; incr _abb_rapid_io_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _abb_controller_monitor_client_seq 1
    proc abb_controller_monitor_client_monitor_controller_state {cmd {cap 0} {mem 0} {transport {}}} {
        variable _abb_controller_monitor_client_seq
        set wire [abb_egm_controller_telemetry_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_abb_controller_monitor_client_seq; incr _abb_controller_monitor_client_seq
        return [submit_feedback_seq $seq $wire $cap $mem $transport]
    }
    variable mujoco_submit_bytes 288
    variable mujoco_result_bytes 40
    variable mujoco_status_out_of_range 13
    variable mujoco_nq 6
    variable mujoco_nv 6
    variable mujoco_nu 0
    variable mujoco_direct_steps 128
    variable native_method_chunks [list \
        ",Channel::getMechanicalUnitGroupName,Channel::read,Channel::write,Controller::calculate,Controller::update,ControllerMotion::initialize,ControllerMotion::readInputs,ControllerMotion::readOutputs,ControllerMotion::waitForMessage,ControllerMotion::writeInputs,ControllerMotion::writeOutputs,EGM::getCurrentAction,EGM::getSettings,EGM::setSettings,EGM::signalEGMStartJoint,EGM::signalEGMStartPose,EGM::signalEGMStartStream,EGM::signalEGMStop,EGM::signalEGMStopStream,EGMBaseInterface::getConfiguration,EGMBaseInterface::getStatus,EGMBaseInterface::isConnected,EGMBaseInterface::isInitialized,EGMBaseInterface::setConfiguration,EGMControllerInterface::read,EGMControllerInterface::waitForMessage,EGMControllerInterface::write,EGMInterpolator::evaluate,EGMInterpolator::getDuration,EGMInterpolator::update,EGMLogger::add,EGMLogger::calculateTimeLogged,EGMLogger::flush,EGMManager::read,EGMManager::waitForMessage,EGMManager::write,EGMStateController::init,EGMStateController::starting,EGMStateController::stopping,EGMStateController::update,EGMTrajectoryInterface::addTrajectory,EGMTrajectoryInterface::finishStaticGoal,EGMTrajectoryInterface::getConfiguration,EGMTrajectoryInterface::resumeTrajectory,EGMTrajectoryInterface::retrieveExecutionProgress,EGMTrajectoryInterface::setConfiguration,EGMTrajectoryInterface::setStaticGoal,EGMTrajectoryInterface::startStaticGoal,EGMTrajectoryInterface::stopTrajectory,EGMTrajectoryInterface::updateDurationFactor,InputContainer::current,InputContainer::estimatedSampleTime,InputContainer::extractParsedInformation,InputContainer::initial,InputContainer::isFirstMessage,InputContainer::parseFromArray,InputContainer::previous,InputContainer::statesOk,InputContainer::updatePrevious,Main::getCurrentState,Main::isStateIdle,Main::isStationary," \
        ",MotionStep::conditionMet,MotionStep::evaluateInterpolator,MotionStep::interpolationDurationReached,MotionStep::prepareNormalGoal,MotionStep::prepareRampDownGoal,MotionStep::prepareStaticGoal,MotionStep::resetMotionStep,MotionStep::updateConfigurations,MotionStep::updateInterpolator,OutputContainer::clearReply,OutputContainer::constructReply,OutputContainer::generateDemoOutputs,OutputContainer::prepareOutputs,OutputContainer::previous,OutputContainer::reply,OutputContainer::sequenceNumber,OutputContainer::updatePrevious,POCOClient::findSubstringContent,POCOClient::httpDelete,POCOClient::httpGet,POCOClient::httpPost,POCOClient::httpPut,POCOClient::setHTTPTimeout,POCOClient::webSocketConnect,POCOClient::webSocketExist,POCOClient::webSocketReceiveFrame,POCOClient::webSocketShutdown,RAPID::runCallByVar,RAPID::runModuleLoad,RAPID::runModuleUnload,RAPID::runMoveAbsJ,RAPID::runMoveJ,RAPID::runMoveToCalibrationPosition,RAPID::setMoveSpeed,RAPID::setRoutineName,RAPID::signalRunRAPIDRoutine,RWSInterface::collectRuntimeInfo,RWSInterface::collectStaticInfo,RWSInterface::deleteFile,RWSInterface::endSubscription,RWSInterface::forceCloseSubscription,RWSInterface::getCFGArms,RWSInterface::getCFGJoints,RWSInterface::getCFGMechanicalUnitGroups,RWSInterface::getCFGMechanicalUnits,RWSInterface::getCFGPresentOptions,RWSInterface::getCFGRobots,RWSInterface::getCFGSingles,RWSInterface::getCFGTransmission,RWSInterface::getFile,RWSInterface::getIOSignal,RWSInterface::getLogText,RWSInterface::getLogTextLatestEvent,RWSInterface::getMechanicalUnitDynamicInfo,RWSInterface::getMechanicalUnitJointTarget,RWSInterface::getMechanicalUnitRobTarget,RWSInterface::getMechanicalUnitStaticInfo,RWSInterface::getPresentRobotWareOptions,RWSInterface::getRAPIDModulesInfo,RWSInterface::getRAPIDSymbolData," \
        ",RWSInterface::getRAPIDTasks,RWSInterface::getSpeedRatio,RWSInterface::getSystemInfo,RWSInterface::isAutoMode,RWSInterface::isMotorsOn,RWSInterface::isRAPIDRunning,RWSInterface::registerLocalUser,RWSInterface::registerRemoteUser,RWSInterface::resetRAPIDProgramPointer,RWSInterface::setHTTPTimeout,RWSInterface::setIOSignal,RWSInterface::setMotorsOff,RWSInterface::setMotorsOn,RWSInterface::setRAPIDSymbolData,RWSInterface::setSpeedRatio,RWSInterface::startRAPIDExecution,RWSInterface::startSubscription,RWSInterface::stopRAPIDExecution,RWSInterface::uploadFile,RWSInterface::waitForSubscriptionEvent,RWSManager::collectAndParseSystemData,RWSManager::collectAndUpdateRuntimeData,RWSManager::debugText,RWSManager::isInterfaceReady,RWSManager::runPriorityService,RWSManager::runService,RWSStateMachineInterface::services,SG::dualBlow1Off,SG::dualBlow1On,SG::dualBlow2Off,SG::dualBlow2On,SG::dualCalibrate,SG::dualGetSettings,SG::dualGripIn,SG::dualGripOut,SG::dualInitialize,SG::dualMoveTo,SG::dualSetSettings,SG::dualVacuum1Off,SG::dualVacuum1On,SG::dualVacuum2Off,SG::dualVacuum2On,SG::leftBlow1Off,SG::leftBlow1On,SG::leftBlow2Off,SG::leftBlow2On,SG::leftCalibrate,SG::leftGetSettings,SG::leftGripIn,SG::leftGripOut,SG::leftInitialize,SG::leftMoveTo,SG::leftSetSettings,SG::leftVacuum1Off,SG::leftVacuum1On,SG::leftVacuum2Off,SG::leftVacuum2On,SG::rightBlow1Off,SG::rightBlow1On,SG::rightBlow2Off,SG::rightBlow2On,SG::rightCalibrate,SG::rightGetSettings,SG::rightGripIn,SG::rightGripOut,SG::rightInitialize,SG::rightMoveTo,SG::rightSetSettings,SG::rightVacuum1Off,SG::rightVacuum1On,SG::rightVacuum2Off,SG::rightVacuum2On,SG::signalRunSGRoutine,Services::egm,Services::main,Services::rapid,Services::sg,Services::utility,Services::watchdog,Slerp::evaluate,Slerp::update,SoftRamp::evaluate," \
        ",SoftRamp::update,SplineConditions::setConditions,SplinePolynomial::evaluate,SplinePolynomial::update,StateManager::activateStateManager,StateManager::getState,StateManager::getSubState,StateManager::mapState,StateManager::mapSubState,StateManager::resetStateManager,StateManager::setPendingState,StateManager::updateState,StateManager::verifyState,SubscriptionResources::add,SubscriptionResources::addIOSignal,SubscriptionResources::addRAPIDPersistantVariable,SubscriptionResources::getResources,SystemDataParser::description,Trajectory::addTrajectoryPointBack,Trajectory::addTrajectoryPointFront,Trajectory::copyTo,Trajectory::retriveNextTrajectoryPoint,Trajectory::size,TrajectoryMotion::addTrajectory,TrajectoryMotion::finishStaticGoal,TrajectoryMotion::generateOutputs,TrajectoryMotion::resumeTrajectory,TrajectoryMotion::retrieveExecutionProgress,TrajectoryMotion::setStaticGoal,TrajectoryMotion::startStaticGoal,TrajectoryMotion::stopTrajectory,TrajectoryMotion::updateConfigurations,TrajectoryMotion::updateDurationFactor,TriBool::isFalse,TriBool::isTrue,TriBool::isUnknown,TriBool::toString,UDPServer::isInitialized,Utility::getBaseFrame,Utility::getCalibrationTarget,Watchdog::isActive,Watchdog::isCheckingExternalStatus,Watchdog::setExternalStatusSignal,Watchdog::signalStopRequest,RWSClient::deleteFile,RWSClient::endSubscription,RWSClient::forceCloseSubscription,RWSClient::getConfigurationInstances,RWSClient::getContollerService,RWSClient::getFile,RWSClient::getIOSignal,RWSClient::getIOSignals,RWSClient::getLogText,RWSClient::getLogTextLatestEvent,RWSClient::getMechanicalUnitDynamicInfo,RWSClient::getMechanicalUnitJointTarget,RWSClient::getMechanicalUnitRobTarget,RWSClient::getMechanicalUnitStaticInfo,RWSClient::getPanelControllerState,RWSClient::getPanelOperationMode," \
        ",RWSClient::getRAPIDExecution,RWSClient::getRAPIDModulesInfo,RWSClient::getRAPIDSymbolData,RWSClient::getRAPIDSymbolProperties,RWSClient::getRAPIDTasks,RWSClient::getRobotWareSystem,RWSClient::getSpeedRatio,RWSClient::logout,RWSClient::parseMessage,RWSClient::registerLocalUser,RWSClient::registerRemoteUser,RWSClient::resetRAPIDProgramPointer,RWSClient::setIOSignal,RWSClient::setMotorsOff,RWSClient::setMotorsOn,RWSClient::setRAPIDSymbolData,RWSClient::setSpeedRatio,RWSClient::startRAPIDExecution,RWSClient::startSubscription,RWSClient::stopRAPIDExecution,RWSClient::uploadFile,RWSClient::waitForSubscriptionEvent," \
    ]
    variable native_group_chunks [list \
        ",std_msgs,abb_egm_msgs,abb_rapid_msgs,abb_rapid_sm_addin_msgs,abb_robot_msgs,abb_libegm,abb_librws,abb_egm_rws_managers,abb_robot_driver," \
    ]
    array set native_method_set {}
    foreach _ch $native_method_chunks { foreach _k [split [string trim $_ch ","] ","] { if {$_k ne ""} { set native_method_set($_k) 1 } } }
    array set native_group_set {}
    foreach _ch $native_group_chunks { foreach _k [split [string trim $_ch ","] ","] { if {$_k ne ""} { set native_group_set($_k) 1 } } }
    proc has_native_method {name} {
        variable native_method_set
        return [info exists native_method_set($name)]
    }
    proc has_native_group {name} {
        variable native_group_set
        return [info exists native_group_set($name)]
    }
    variable mujoco_submit_template_288 [list \
        0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 \
        8 1 0 0 0 0 0 0 1 0 0 0 0 0 0 0 \
        1 0 0 0 0 0 0 0 1 0 0 0 0 0 0 0 \
        1 0 0 0 0 0 0 0 1 0 0 0 0 0 0 0 \
        1 0 0 0 0 0 0 0 19 0 0 0 0 0 0 0 \
        115 105 109 117 108 97 116 105 111 110 46 112 111 115 105 116 \
        105 111 110 32 0 0 0 0 0 0 0 36 174 149 136 66 \
        81 32 232 249 128 106 124 177 103 119 153 177 76 231 217 21 \
        232 47 195 59 126 246 177 105 126 188 196 25 0 0 0 0 \
        0 0 0 115 105 109 117 108 97 116 105 111 110 46 114 97 \
        100 105 97 110 46 108 111 103 105 99 97 108 32 0 0 0 \
        0 0 0 0 221 100 142 193 224 11 176 172 99 68 14 33 \
        34 201 227 220 155 233 230 53 255 59 178 247 124 138 69 58 \
        32 4 170 36 16 0 0 0 0 0 0 0 115 105 109 117 \
        108 97 116 105 111 110 46 106 111 105 110 116 4 0 0 0 \
        0 0 0 0 108 101 54 52 8 0 0 0 0 0 0 0 \
        0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 \
        0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 \
    ]
    proc write_u64_le_list {outVar off v} {
        upvar 1 $outVar out
        set wv [expr {$v}]
        for {set i 0} {$i < 8} {incr i} {
            lset out [expr {$off + $i}] [expr {($wv >> (8 * $i)) & 0xff}]
        }
    }
    proc read_u64_le {b o} {
        set r 0
        for {set i 0} {$i < 8} {incr i} {
            set r [expr {$r | (([lindex $b [expr {$o + $i}]] & 0xff) << (8 * $i))}]
        }
        return $r
    }
    proc is_int_any {v} { return [regexp {^-?(?:0|[1-9][0-9]*)$} $v] }
    proc is_u64 {v} {
        if {![regexp {^(?:0|[1-9][0-9]*)$} $v]} { return 0 }
        return [expr {$v <= 18446744073709551615}]
    }
    proc is_bytes_min {b n} {
        if {[catch {llength $b} len] || $len < $n} { return 0 }
        foreach x [lrange $b 0 [expr {$n - 1}]] {
            if {![regexp {^(?:0|[1-9][0-9]*)$} $x] || $x > 255} { return 0 }
        }
        return 1
    }
    proc mrad_f64_le_bytes {angle_mrad} {
        set a [expr {wide($angle_mrad)}]
        if {$a == 0} { return {0 0 0 0 0 0 0 0} }
        set sign [expr {$a < 0 ? 1 : 0}]
        set n [expr {$a < 0 ? -$a : $a}]
        set d 1000; set e 0
        while {$n >= ($d * 2)} { set d [expr {$d * 2}]; incr e }
        while {$n < $d} { set n [expr {$n * 2}]; incr e -1 }
        set n [expr {$n - $d}]
        set hi20 0; set mid16 0; set lo16 0
        for {set i 0} {$i < 20} {incr i} { set n [expr {$n * 2}]; set hi20 [expr {$hi20 * 2}]; if {$n >= $d} { incr hi20; set n [expr {$n - $d}] } }
        for {set i 0} {$i < 16} {incr i} { set n [expr {$n * 2}]; set mid16 [expr {$mid16 * 2}]; if {$n >= $d} { incr mid16; set n [expr {$n - $d}] } }
        for {set i 0} {$i < 16} {incr i} { set n [expr {$n * 2}]; set lo16 [expr {$lo16 * 2}]; if {$n >= $d} { incr lo16; set n [expr {$n - $d}] } }
        if {($n * 2) > $d || (($n * 2) == $d && ($lo16 & 1) == 1)} {
            incr lo16
            if {$lo16 == 65536} { set lo16 0; incr mid16; if {$mid16 == 65536} { set mid16 0; incr hi20; if {$hi20 == 1048576} { set hi20 0; incr e } } }
        }
        set b45 [expr {$hi20 & 65535}]
        set b67 [expr {(($sign * 2048 + ($e + 1023)) * 16) + ($hi20 >> 16)}]
        return [list [expr {$lo16 & 255}] [expr {($lo16 >> 8) & 255}] [expr {$mid16 & 255}] [expr {($mid16 >> 8) & 255}] [expr {$b45 & 255}] [expr {($b45 >> 8) & 255}] [expr {$b67 & 255}] [expr {($b67 >> 8) & 255}]]
    }
    proc mujoco_admit_target_mrad {angle_mrad} {
        return [is_int_in $angle_mrad -1000 1000]
    }
    proc mujoco_compute_pd_milli {target_mrad qpos_mrad qvel_mrad_s} {
        if {![is_int_any $target_mrad] || ![is_int_any $qpos_mrad] || ![is_int_any $qvel_mrad_s]} { return {} }
        set num [expr {2000 * ($target_mrad - $qpos_mrad) - 100 * $qvel_mrad_s}]
        set pos [expr {$num < 0 ? -$num : $num}]
        set mag [expr {$pos / 1000}]
        set q [expr {$num < 0 ? -$mag : $mag}]
        if {$q > 1000} { return 1000 }
        if {$q < -1000} { return -1000 }
        return $q
    }
    proc mujoco_encode_driver_submit {seq deadline_ns angle_mrad} {
        variable mujoco_submit_template_288
        if {![is_u64 $seq] || ![is_u64 $deadline_ns] || ![mujoco_admit_target_mrad $angle_mrad]} { return {} }
        set out $mujoco_submit_template_288
        write_u64_le_list out 0 $seq
        write_u64_le_list out 8 $deadline_ns
        write_u64_le_list out 32 $seq
        set fb [mrad_f64_le_bytes $angle_mrad]
        for {set i 0} {$i < 8} {incr i} { lset out [expr {256 + $i}] [lindex $fb $i] }
        write_u64_le_list out 280 $deadline_ns
        return $out
    }
    proc mujoco_decode_driver_result {frame} {
        if {![is_bytes_min $frame 24]} { return {} }
        return [dict create remote_status [read_u64_le $frame 0] body_len [read_u64_le $frame 8] echoed_seq [read_u64_le $frame 16]]
    }
}
