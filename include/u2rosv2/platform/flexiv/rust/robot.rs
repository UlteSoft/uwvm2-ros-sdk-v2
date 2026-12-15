//! Complete flexiv Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.

pub const EXTENSION_MODULE: &str = "uwvm_ros_v2.platform_extension.flexiv.v1";
pub const DEFAULT_VERSION: u32 = 131328u32;
pub const DEFAULT_PROFILE_ID: u32 = 4005340290u32;
pub const HAS_PROFILE: bool = true;
pub const HAS_RT: bool = false;
pub const BIG_ENDIAN_CDR_FLAG: u64 = 1u64 << 32;
pub const RMW_BUFFER_FLAG: u64 = 1u64 << 33;
pub const WIRE_TYPE_COUNT: usize = 80;
pub const PROFILE_COUNT: usize = 38;
pub const OFFICIAL_RECORD_COUNT: usize = 80;
pub const OFFICIAL_CONSTANT_COUNT: usize = 34;
pub const ROUTE_COUNT: usize = 4915;
pub const ROUTE_SAMPLE_COUNT: usize = 16;
pub const FEEDBACK_ROUTE_COUNT: usize = 977;
pub const COMMAND_ROUTE_COUNT: usize = 3938;
pub const RT_OP_COUNT: usize = 0;
pub const NATIVE_METHOD_COUNT: usize = 55;

pub mod profiles {
    //! Pinned driver profile identifiers for this platform.
    pub const PROFILE_FOXY_HEAD_0_9_0: u32 = 1266375369u32;
    pub const PROFILE_FOXY_0_6_0: u32 = 1190304571u32;
    pub const PROFILE_FOXY_0_6_1: u32 = 1173526952u32;
    pub const PROFILE_FOXY_0_7_0: u32 = 1612016852u32;
    pub const PROFILE_FOXY_0_8_0: u32 = 3464912213u32;
    pub const PROFILE_FOXY_0_9_0: u32 = 3886624494u32;
    pub const PROFILE_HUMBLE_V1_HEAD_1_9_4: u32 = 1920793017u32;
    pub const PROFILE_HUMBLE_0_10_0: u32 = 2516920271u32;
    pub const PROFILE_HUMBLE_0_8_0: u32 = 1324895238u32;
    pub const PROFILE_HUMBLE_0_9_1: u32 = 3570721210u32;
    pub const PROFILE_HUMBLE_1_4_0: u32 = 1633839325u32;
    pub const PROFILE_HUMBLE_1_5_0: u32 = 1508325206u32;
    pub const PROFILE_HUMBLE_1_5_1: u32 = 1525102825u32;
    pub const PROFILE_HUMBLE_1_6_0: u32 = 3066256519u32;
    pub const PROFILE_HUMBLE_1_7_0: u32 = 2956307872u32;
    pub const PROFILE_HUMBLE_1_8_0: u32 = 353748297u32;
    pub const PROFILE_HUMBLE_1_9_0: u32 = 775460578u32;
    pub const PROFILE_HUMBLE_1_9_1: u32 = 792238197u32;
    pub const PROFILE_HUMBLE_1_9_3: u32 = 758682959u32;
    pub const PROFILE_HUMBLE_1_9_4: u32 = 708350102u32;
    pub const PROFILE_HUMBLE_2_0_0: u32 = 3154917560u32;
    pub const PROFILE_HUMBLE_2_1_0: u32 = 585670047u32;
    pub const PROFILE_JAZZY_V1_HEAD_1_9_4: u32 = 2661580080u32;
    pub const PROFILE_JAZZY_1_8_0: u32 = 3577699592u32;
    pub const PROFILE_JAZZY_1_9_0: u32 = 998109487u32;
    pub const PROFILE_JAZZY_1_9_1: u32 = 981331868u32;
    pub const PROFILE_JAZZY_1_9_3: u32 = 1014887106u32;
    pub const PROFILE_JAZZY_1_9_4: u32 = 930999011u32;
    pub const PROFILE_JAZZY_2_0_0: u32 = 1436092777u32;
    pub const PROFILE_JAZZY_2_1_0: u32 = 4005340290u32;
    pub const PROFILE_LYRICAL_V1_HEAD_1_9_4: u32 = 84290u32;
    pub const PROFILE_LYRICAL_1_9_4: u32 = 373838385u32;
    pub const PROFILE_MAIN_HEAD_0_10_0: u32 = 284276998u32;
    pub const PROFILE_NOETIC_0_10_0: u32 = 3574946932u32;
    pub const PROFILE_NOETIC_0_6_1: u32 = 1762553342u32;
    pub const PROFILE_NOETIC_0_7_0: u32 = 53611178u32;
    pub const PROFILE_NOETIC_0_8_0: u32 = 2634148287u32;
    pub const PROFILE_NOETIC_0_9_0: u32 = 3055860568u32;
}

pub mod wire_types {
    //! Pinned ROS / vendor wire type identifiers for this platform.
    pub const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS: u32 = 120001644u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT: u32 = 190631043u32;
    pub const WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_SENDGOAL_RESPONSE: u32 = 197772519u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE: u32 = 233314272u32;
    pub const WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_FEEDBACKMESSAGE: u32 = 278190254u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: u32 = 330273489u32;
    pub const WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND: u32 = 386927652u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED: u32 = 400168000u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL: u32 = 406361709u32;
    pub const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE: u32 = 444847766u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE: u32 = 504552599u32;
    pub const WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GETRESULT_REQUEST: u32 = 584285883u32;
    pub const WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_SENDGOAL_REQUEST: u32 = 619031929u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE: u32 = 674125851u32;
    pub const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE: u32 = 856739846u32;
    pub const WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_RESULT: u32 = 946705105u32;
    pub const WIRE_TYPE_FLEXIV_RDK_SRV_INVOKE_REQUEST: u32 = 953873090u32;
    pub const WIRE_TYPE_FLEXIV_RDK_MSG_JOINTTORQUECOMMAND: u32 = 962767339u32;
    pub const WIRE_TYPE_STD_MSGS_MSG_HEADER: u32 = 1051438685u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST: u32 = 1082430533u32;
    pub const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE: u32 = 1127843338u32;
    pub const WIRE_TYPE_FLEXIV_RDK_MSG_ROBOTSTATE: u32 = 1358283133u32;
    pub const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE: u32 = 1385888647u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE: u32 = 1403995258u32;
    pub const WIRE_TYPE_FLEXIV_MSGS_MSG_ROBOTSTATES: u32 = 1457557399u32;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY: u32 = 1468727807u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT: u32 = 1571244019u32;
    pub const WIRE_TYPE_FLEXIV_RDK_MSG_CARTESIANCOMMAND: u32 = 1733319775u32;
    pub const WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GETRESULT_RESPONSE: u32 = 1788634425u32;
    pub const WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GETRESULT_REQUEST: u32 = 1797818901u32;
    pub const WIRE_TYPE_FLEXIV_RDK_MSG_JOINTPOSITIONCOMMANDS: u32 = 1860562381u32;
    pub const WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_RESULT: u32 = 1896446479u32;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT: u32 = 2062206021u32;
    pub const WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION: u32 = 2076999440u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST: u32 = 2078656193u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT: u32 = 2159287147u32;
    pub const WIRE_TYPE_FLEXIV_RDK_MSG_ROBOTSTATES: u32 = 2162092298u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST: u32 = 2164356777u32;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY: u32 = 2170580265u32;
    pub const WIRE_TYPE_FLEXIV_MSGS_MSG_MODE: u32 = 2190926896u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH: u32 = 2294980202u32;
    pub const WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_FEEDBACKMESSAGE: u32 = 2338475580u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK: u32 = 2443909577u32;
    pub const WIRE_TYPE_FLEXIV_RDK_MSG_JOINTPOSITIONCOMMAND: u32 = 2454548332u32;
    pub const WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST: u32 = 2478991880u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST: u32 = 2481692989u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE: u32 = 2612483939u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL: u32 = 2709551861u32;
    pub const WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GETRESULT_RESPONSE: u32 = 2710083051u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST: u32 = 2728878210u32;
    pub const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: u32 = 2749373673u32;
    pub const WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_SENDGOAL_RESPONSE: u32 = 2792403301u32;
    pub const WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE: u32 = 2793640100u32;
    pub const WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GOAL: u32 = 2814043129u32;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE: u32 = 2818941008u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED: u32 = 2848275800u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED: u32 = 2868157576u32;
    pub const WIRE_TYPE_STD_MSGS_MSG_BOOL: u32 = 2889004680u32;
    pub const WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_FEEDBACK: u32 = 2896592893u32;
    pub const WIRE_TYPE_FLEXIV_MSGS_MSG_JOINTPOSVEL: u32 = 2917857312u32;
    pub const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST: u32 = 2975255862u32;
    pub const WIRE_TYPE_FLEXIV_MSGS_MSG_DIGITAL: u32 = 3018271517u32;
    pub const WIRE_TYPE_FLEXIV_RDK_SRV_INVOKE_RESPONSE: u32 = 3423280686u32;
    pub const WIRE_TYPE_FLEXIV_RDK_MSG_CARTESIANCOMMANDS: u32 = 3481344324u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE: u32 = 3490289368u32;
    pub const WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GOAL: u32 = 3495628699u32;
    pub const WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE: u32 = 3505427558u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: u32 = 3542516987u32;
    pub const WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO: u32 = 3610239674u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM: u32 = 3634546013u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE: u32 = 3637406015u32;
    pub const WIRE_TYPE_FLEXIV_MSGS_MSG_GPIOSTATES: u32 = 3644633318u32;
    pub const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY: u32 = 3690838273u32;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT: u32 = 3732943991u32;
    pub const WIRE_TYPE_FLEXIV_RDK_MSG_JOINTTORQUECOMMANDS: u32 = 3998284360u32;
    pub const WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID: u32 = 4013926049u32;
    pub const WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_FEEDBACK: u32 = 4103074159u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK: u32 = 4103457345u32;
    pub const WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_SENDGOAL_REQUEST: u32 = 4120596831u32;
    pub const WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST: u32 = 4123542794u32;
}

pub mod official_constants {
    //! All official IDL / SDK constants registered for this platform.
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED: i32 = 6i32;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED: i32 = 1i32;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED: i32 = 5i32;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING: i32 = 3i32;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING: i32 = 2i32;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED: i32 = 4i32;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN: i32 = 0i32;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED: i32 = 3i32;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE: i32 = 0i32;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED: i32 = 1i32;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID: i32 = 2i32;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED: i32 = -5i32;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL: i32 = -1i32;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS: i32 = -2i32;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP: i32 = -3i32;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED: i32 = -4i32;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL: i32 = 0i32;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION: i32 = 5i32;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION: i32 = 4i32;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS: i32 = 1i32;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS: i32 = 2i32;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS: i32 = 3i32;
    pub const CONST_FLEXIV_MSGS_MSG_MODE_MODE_IDLE: i32 = 0i32;
    pub const CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_CARTESIAN_MOTION_FORCE: i32 = 9i32;
    pub const CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_JOINT_IMPEDANCE: i32 = 3i32;
    pub const CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_JOINT_POSITION: i32 = 5i32;
    pub const CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_PLAN_EXECUTION: i32 = 6i32;
    pub const CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_PRIMITIVE_EXECUTION: i32 = 7i32;
    pub const CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_SUPER_PRIMITIVE: i32 = 10i32;
    pub const CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_CARTESIAN_MOTION_FORCE: i32 = 8i32;
    pub const CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_IMPEDANCE: i32 = 2i32;
    pub const CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_POSITION: i32 = 4i32;
    pub const CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_TORQUE: i32 = 1i32;
    pub const CONST_FLEXIV_MSGS_MSG_MODE_MODE_UNKNOWN: i32 = -1i32;
}

const OFFICIAL_RECORD_CHUNKS: &[&str] = &[
    ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/action/GripperCommand_Feedback,control_msgs/action/GripperCommand_FeedbackMessage,control_msgs/action/GripperCommand_GetResult_Request,control_msgs/action/GripperCommand_GetResult_Response,control_msgs/action/GripperCommand_Goal,control_msgs/action/GripperCommand_Result,control_msgs/action/GripperCommand_SendGoal_Request,control_msgs/action/GripperCommand_SendGoal_Response,control_msgs/msg/GripperCommand,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,control_msgs/msg/JointTrajectoryControllerState,control_msgs/srv/QueryTrajectoryState_Request,control_msgs/srv/QueryTrajectoryState_Response,flexiv_msgs/action/Grasp_Feedback,flexiv_msgs/action/Grasp_FeedbackMessage,flexiv_msgs/action/Grasp_GetResult_Request,flexiv_msgs/action/Grasp_GetResult_Response,flexiv_msgs/action/Grasp_Goal,flexiv_msgs/action/Grasp_Result,flexiv_msgs/action/Grasp_SendGoal_Request,flexiv_msgs/action/Grasp_SendGoal_Response,flexiv_msgs/action/Move_Feedback,flexiv_msgs/action/Move_FeedbackMessage,flexiv_msgs/action/Move_GetResult_Request,flexiv_msgs/action/Move_GetResult_Response,flexiv_msgs/action/Move_Goal,",
    ",flexiv_msgs/action/Move_Result,flexiv_msgs/action/Move_SendGoal_Request,flexiv_msgs/action/Move_SendGoal_Response,flexiv_msgs/msg/Digital,flexiv_msgs/msg/GPIOStates,flexiv_msgs/msg/JointPosVel,flexiv_msgs/msg/Mode,flexiv_msgs/msg/RobotStates,flexiv_rdk/msg/CartesianCommand,flexiv_rdk/msg/CartesianCommands,flexiv_rdk/msg/JointPositionCommand,flexiv_rdk/msg/JointPositionCommands,flexiv_rdk/msg/JointTorqueCommand,flexiv_rdk/msg/JointTorqueCommands,flexiv_rdk/msg/RobotState,flexiv_rdk/msg/RobotStates,flexiv_rdk/srv/Invoke_Request,flexiv_rdk/srv/Invoke_Response,geometry_msgs/msg/Point,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseStamped,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistStamped,geometry_msgs/msg/Vector3,geometry_msgs/msg/Wrench,geometry_msgs/msg/WrenchStamped,sensor_msgs/msg/JointState,std_msgs/msg/Bool,std_msgs/msg/Header,std_srvs/srv/Trigger_Request,std_srvs/srv/Trigger_Response,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,",
];
const ROUTE_CHUNKS: &[&str] = &[
    ",/dynamic_joint_states,/external_wrench_in_base_broadcaster/external_wrench_in_base,/external_wrench_in_tcp_broadcaster/external_wrench_in_tcp,/force_torque_sensor_broadcaster/wrench,/joint_states,/rdk/getRobotStates,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rdk/Gripper/getGripperStates,/rdk/Gripper/grasp,/rdk/Gripper/move,/rdk/Gripper/stop,/rdk/Model/getCoriolisForce,",
];
const FEEDBACK_ROUTE_CHUNKS: &[&str] = &[
    ",/dynamic_joint_states,/external_wrench_in_base_broadcaster/external_wrench_in_base,/external_wrench_in_tcp_broadcaster/external_wrench_in_tcp,/force_torque_sensor_broadcaster/wrench,/joint_states,/rdk/getRobotStates,",
];
const COMMAND_ROUTE_CHUNKS: &[&str] = &[
    ",/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rdk/Gripper/getGripperStates,/rdk/Gripper/grasp,/rdk/Gripper/move,/rdk/Gripper/stop,/rdk/Model/getCoriolisForce,",
];

fn chunk_contains(chunks: &[&str], name: &str) -> bool {
    let nb = name.as_bytes();
    if nb.is_empty() || nb.contains(&b',') { return false; }
    for &chunk in chunks {
        let cb = chunk.as_bytes();
        if cb.len() < nb.len() + 2 { continue; }
        let limit = cb.len() - nb.len() - 1;
        let mut pos = 0usize;
        while pos < limit {
            let Some(rel) = cb[pos..limit].iter().position(|&b| b == b',') else { break; };
            let idx = pos + rel;
            if &cb[idx + 1..idx + 1 + nb.len()] == nb && cb[idx + 1 + nb.len()] == b',' {
                return true;
            }
            pos = idx + 1;
        }
    }
    false
}

pub fn has_official_record(name: &str) -> bool { chunk_contains(OFFICIAL_RECORD_CHUNKS, name) }
pub fn has_route(endpoint: &str) -> bool { chunk_contains(ROUTE_CHUNKS, endpoint) }
pub fn route_role(endpoint: &str) -> Option<&'static str> {
    if chunk_contains(FEEDBACK_ROUTE_CHUNKS, endpoint) { return Some("feedback"); }
    if chunk_contains(COMMAND_ROUTE_CHUNKS, endpoint) { return Some("command"); }
    None
}
pub fn agp_page_count(total_len: u64, page_cap: u32) -> u64 {
    if total_len == 0 || page_cap == 0 { return 0; }
    let cap = page_cap as u64;
    (total_len - 1) / cap + 1
}

pub fn rt_op_name(type_id: u32) -> Option<&'static str> {
    let _ = type_id; None
}

/// AGP\1 24-byte attachment paging frame: [AGP\1 | flags_u32 | total_len_u64 | page_offset_u32 | page_len_u32 | payload].
#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct AgpPage<'a> {
    pub flags: u32,
    pub total_len: u64,
    pub page_offset: u32,
    pub page_len: u32,
    pub payload: &'a [u8],
}

impl<'a> AgpPage<'a> {
    pub const HEADER_LEN: usize = 24;
    pub const MAGIC: [u8; 4] = [0x41, 0x47, 0x50, 0x01];

    pub fn encode(flags: u32, total_len: u64, page_offset: u32, payload: &[u8], out: &mut [u8]) -> Option<usize> {
        let plen_u64 = payload.len() as u64;
        if plen_u64 > (u32::MAX as u64) { return None; }
        let end = (page_offset as u64).checked_add(plen_u64)?;
        if end > total_len { return None; }
        let need = 24usize.checked_add(payload.len())?;
        if out.len() < need { return None; }
        out[0..4].copy_from_slice(&Self::MAGIC);
        out[4..8].copy_from_slice(&flags.to_le_bytes());
        out[8..16].copy_from_slice(&total_len.to_le_bytes());
        out[16..20].copy_from_slice(&page_offset.to_le_bytes());
        out[20..24].copy_from_slice(&(payload.len() as u32).to_le_bytes());
        out[24..need].copy_from_slice(payload);
        Some(need)
    }

    pub fn decode(frame: &'a [u8]) -> Option<Self> {
        if frame.len() < 24 || frame[0..4] != Self::MAGIC { return None; }
        let flags = u32::from_le_bytes(frame[4..8].try_into().ok()?);
        let total_len = u64::from_le_bytes(frame[8..16].try_into().ok()?);
        let page_offset = u32::from_le_bytes(frame[16..20].try_into().ok()?);
        let page_len = u32::from_le_bytes(frame[20..24].try_into().ok()?);
        if 24u64.checked_add(page_len as u64)? != (frame.len() as u64) { return None; }
        if (page_offset as u64).checked_add(page_len as u64)? > total_len { return None; }
        Some(Self { flags, total_len, page_offset, page_len, payload: &frame[24..] })
    }
}

pub mod raw {
    //! Raw Wasm host imports for module `uwvm_ros_v2.platform_extension.flexiv.v1`.
    #[link(wasm_import_module = "uwvm_ros_v2.platform_extension.flexiv.v1")]
    extern "C" {
        pub fn version() -> u32;
        pub fn profile() -> u32;
        #[link_name = "wire.decode"]
        pub fn decode(type_id: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64) -> u32;
        #[link_name = "wire.encode"]
        pub fn encode(type_and_order: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64) -> u32;
        #[link_name = "feedback.submit"]
        pub fn feedback_submit(cap: u64, memory: u32, req: u64, size: u64, out: u64, cap_out: u64, written: u64) -> u32;
        #[link_name = "feedback.take"]
        pub fn feedback_take(cap: u64, memory: u32, req: u64, size: u64, out: u64, cap_out: u64, written: u64) -> u32;
        #[link_name = "command.submit"]
        pub fn command_submit(cap: u64, memory: u32, req: u64, size: u64, out: u64, cap_out: u64, written: u64) -> u32;
        #[link_name = "command.result"]
        pub fn command_result(cap: u64, memory: u32, req: u64, size: u64, out: u64, cap_out: u64, written: u64) -> u32;
    }
}

/// Canonical sample wire frame for offline verification.
pub const SAMPLE_FRAME: [u8; 6] = [
    0x00, 0x01, 0x00, 0x00, 0x06, 0x01
];

#[derive(Debug, Copy, Clone, PartialEq)]
pub struct ObservationRecord {
    wire: [u8; 9],
    positions: [usize; 2],
    wire_len: usize,
    pub pin: u8,
    pub state: bool,
}

impl ObservationRecord {
    pub const SAMPLE_LEN: usize = 6;

    pub const fn sample() -> Self {
        Self {
            wire: [0; 9], wire_len: 0, positions: [0; 2],
            pin: 6u8,
            state: true,
        }
    }

    pub fn decode(data: &[u8]) -> Option<Self> {
        const REQS: [(usize, usize); 2] = [
            (0, 0),
            (1, 0),
        ];
        let mut bits = [0u64; 2];
        let mut positions = [0usize; 2];
        let mut wire = [0u8; 9];
        wire.get_mut(..data.len())?.copy_from_slice(data);
        if !super::project_batch_obs(data, &REQS, &mut bits, &mut positions) { return None; }
        Some(Self {
            wire, positions, wire_len: data.len(),
            pin: bits[0] as u8,
            state: bits[1] != 0,
        })
    }

    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        let frame = if self.wire_len == 0 { &SAMPLE_FRAME[..] } else { &self.wire[..self.wire_len] };
        out.get_mut(..frame.len())?.copy_from_slice(frame);
        let at0 = if self.wire_len == 0 { 4 } else { self.positions[0] };
        out[at0..at0 + 1].copy_from_slice(&self.pin.to_le_bytes());
        let at1 = if self.wire_len == 0 { 5 } else { self.positions[1] };
        out[at1] = if self.state { 1 } else { 0 };
        Some(frame.len())
    }
}

pub struct DriverEnvelope;

impl DriverEnvelope {
    pub fn encode_command(sequence: u64, payload: &[u8], out: &mut [u8]) -> Option<usize> {
        let need = 8usize.checked_add(payload.len())?;
        if out.len() < need { return None; }
        out[..8].copy_from_slice(&sequence.to_le_bytes());
        out[8..need].copy_from_slice(payload);
        Some(need)
    }

    pub fn decode_feedback(frame: &[u8]) -> Option<(u64, &[u8])> {
        if frame.len() < 8 { return None; }
        let seq = u64::from_le_bytes(frame[..8].try_into().ok()?);
        Some((seq, &frame[8..]))
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct IoResult {
    pub status: u32,
    pub written: usize,
}

#[derive(Debug, Copy, Clone)]
pub struct RobotClient {
    pub memory_index: u32,
    pub capability: u64,
}

impl RobotClient {
    pub const fn new(memory_index: u32, capability: u64) -> Self {
        Self { memory_index, capability }
    }

    pub fn version(&self) -> u32 {
        unsafe { raw::version() }
    }

    pub fn profile(&self) -> u32 {
        unsafe { raw::profile() }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn encode_wire_at(&self, selector: u64, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::encode(selector, self.memory_index, src, size, dst, capacity, written) }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn decode_wire_at(&self, selector: u64, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::decode(selector, self.memory_index, src, size, dst, capacity, written) }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn feedback_submit_at(&self, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::feedback_submit(self.capability, self.memory_index, src, size, dst, capacity, written) }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn feedback_take_at(&self, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::feedback_take(self.capability, self.memory_index, src, size, dst, capacity, written) }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn command_submit_at(&self, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::command_submit(self.capability, self.memory_index, src, size, dst, capacity, written) }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn command_result_at(&self, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::command_result(self.capability, self.memory_index, src, size, dst, capacity, written) }
    }

    #[inline(always)]
    fn io_addrs(src: &[u8], dst: &mut [u8], dummy: &mut [u8; 1]) -> (u64, u64, u64, u64) {
        let s_ptr = if src.is_empty() { dummy.as_ptr() } else { src.as_ptr() };
        let d_ptr = if dst.is_empty() { dummy.as_mut_ptr() } else { dst.as_mut_ptr() };
        (s_ptr as usize as u64, src.len() as u64, d_ptr as usize as u64, dst.len() as u64)
    }

    pub fn encode_wire(&self, type_id: u32, big_endian: bool, src: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(src, dst, &mut dummy);
        let sel = (type_id as u64) | if big_endian { BIG_ENDIAN_CDR_FLAG } else { 0 };
        if self.memory_index != 0 { return Err(22); }
        let st = unsafe { raw::encode(sel, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        if st == 0 { Ok(written as usize) } else { Err(st) }
    }

    pub fn decode_wire(&self, type_id: u32, rmw_buffer: bool, src: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(src, dst, &mut dummy);
        let sel = (type_id as u64) | if rmw_buffer { RMW_BUFFER_FLAG } else { 0 };
        if self.memory_index != 0 { return Err(22); }
        let st = unsafe { raw::decode(sel, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        if st == 0 { Ok(written as usize) } else { Err(st) }
    }

    pub fn feedback_submit_io(&self, req: &[u8], dst: &mut [u8]) -> IoResult {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(req, dst, &mut dummy);
        if self.memory_index != 0 { return IoResult { status: 22, written: 0 }; }
        let st = unsafe { raw::feedback_submit(self.capability, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        IoResult { status: st, written: written as usize }
    }

    pub fn feedback_submit(&self, req: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.feedback_submit_io(req, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn feedback_take_io(&self, req: &[u8], dst: &mut [u8]) -> IoResult {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(req, dst, &mut dummy);
        if self.memory_index != 0 { return IoResult { status: 22, written: 0 }; }
        let st = unsafe { raw::feedback_take(self.capability, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        IoResult { status: st, written: written as usize }
    }

    pub fn feedback_take(&self, req: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.feedback_take_io(req, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn command_submit_io(&self, req: &[u8], dst: &mut [u8]) -> IoResult {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(req, dst, &mut dummy);
        if self.memory_index != 0 { return IoResult { status: 22, written: 0 }; }
        let st = unsafe { raw::command_submit(self.capability, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        IoResult { status: st, written: written as usize }
    }

    pub fn command_submit(&self, req: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.command_submit_io(req, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn command_result_io(&self, req: &[u8], dst: &mut [u8]) -> IoResult {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(req, dst, &mut dummy);
        if self.memory_index != 0 { return IoResult { status: 22, written: 0 }; }
        let st = unsafe { raw::command_result(self.capability, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        IoResult { status: st, written: written as usize }
    }

    pub fn command_result(&self, req: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.command_result_io(req, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn submit_command_seq_io(&self, seq: u64, payload: &[u8], dst: &mut [u8]) -> IoResult {
        let mut env = [0u8; 520];
        let Some(n) = DriverEnvelope::encode_command(seq, payload, &mut env) else { return IoResult { status: 22, written: 0 }; };
        self.command_submit_io(&env[..n], dst)
    }

    pub fn submit_feedback_seq_io(&self, seq: u64, payload: &[u8], dst: &mut [u8]) -> IoResult {
        let mut env = [0u8; 520];
        let Some(n) = DriverEnvelope::encode_command(seq, payload, &mut env) else { return IoResult { status: 22, written: 0 }; };
        self.feedback_submit_io(&env[..n], dst)
    }

    pub fn submit_command_seq(&self, seq: u64, payload: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.submit_command_seq_io(seq, payload, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn submit_feedback_seq(&self, seq: u64, payload: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.submit_feedback_seq_io(seq, payload, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn encode_observation_wire(&self, rec: &ObservationRecord, type_id: u32, big_endian: bool, dst: &mut [u8]) -> Result<usize, u32> {
        let mut raw = [0u8; 9];
        let n = rec.encode(&mut raw).ok_or(22u32)?;
        self.encode_wire(type_id, big_endian, &raw[..n], dst)
    }

    pub fn decode_observation(&self, data: &[u8]) -> Option<ObservationRecord> {
        ObservationRecord::decode(data)
    }

    pub fn encode_observation(&self, rec: &ObservationRecord, out: &mut [u8]) -> Option<usize> {
        rec.encode(out)
    }
}

pub const DOMAIN_DOF: usize = 7;
pub const DOMAIN_CONTROL_HZ: u32 = 1000u32;
pub const FLEXIV_MODE_IDLE: i32 = 0;
pub const FLEXIV_MODE_RT_JOINT_POSITION: i32 = 1;
pub const FLEXIV_MODE_RT_JOINT_TORQUE: i32 = 2;
pub const FLEXIV_MODE_NRT_CARTESIAN: i32 = 4;
pub const FLEXIV_MODE_NRT_PLAN_EXEC: i32 = 5;
pub const FLEXIV_GRIPPER_MOVE: i32 = 1;
pub const FLEXIV_GRIPPER_GRASP: i32 = 2;
pub const FLEXIV_FAULT_NONE: i32 = 0;

#[inline]
fn wros_read_i32_le(b: &[u8], off: usize) -> i32 {
    i32::from_le_bytes([b[off], b[off + 1], b[off + 2], b[off + 3]])
}
#[inline]
fn wros_write_i32_le(b: &mut [u8], off: usize, v: i32) {
    b[off..off + 4].copy_from_slice(&v.to_le_bytes());
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct FlexivOperationalModeCmd {
    pub rdk_mode_code: i32,
    pub enable_drive_bit: i32,
    pub clear_fault_bit: i32,
    pub plan_index_id: i32,
    pub watchdog_ms: i32,
}
impl FlexivOperationalModeCmd {
    pub const MAGIC: i32 = 1464994817;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            rdk_mode_code: 2,
            enable_drive_bit: 1,
            clear_fault_bit: 1,
            plan_index_id: 0,
            watchdog_ms: 100,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            rdk_mode_code: 99,
            enable_drive_bit: 1,
            clear_fault_bit: 1,
            plan_index_id: 0,
            watchdog_ms: 100,
        }
    }
    pub fn validate(&self) -> bool {
        if self.rdk_mode_code < 0 || self.rdk_mode_code > 7 { return false; }
        if self.enable_drive_bit < 0 || self.enable_drive_bit > 1 { return false; }
        if self.clear_fault_bit < 0 || self.clear_fault_bit > 1 { return false; }
        if self.plan_index_id < 0 || self.plan_index_id > 255 { return false; }
        if self.watchdog_ms < 1 || self.watchdog_ms > 2000 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.rdk_mode_code);
        wros_write_i32_le(out, 8, self.enable_drive_bit);
        wros_write_i32_le(out, 12, self.clear_fault_bit);
        wros_write_i32_le(out, 16, self.plan_index_id);
        wros_write_i32_le(out, 20, self.watchdog_ms);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            rdk_mode_code: wros_read_i32_le(data, 4),
            enable_drive_bit: wros_read_i32_le(data, 8),
            clear_fault_bit: wros_read_i32_le(data, 12),
            plan_index_id: wros_read_i32_le(data, 16),
            watchdog_ms: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct FlexivRtJointTorqueCmd {
    pub control_mode_code: i32,
    pub axis_index: i32,
    pub pos_q_mrad: i32,
    pub torque_mnm: i32,
    pub max_vel_mrad_s: i32,
}
impl FlexivRtJointTorqueCmd {
    pub const MAGIC: i32 = 1464994818;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            control_mode_code: 2,
            axis_index: 3,
            pos_q_mrad: 400,
            torque_mnm: 6500,
            max_vel_mrad_s: 1500,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            control_mode_code: 18,
            axis_index: 3,
            pos_q_mrad: 400,
            torque_mnm: 6500,
            max_vel_mrad_s: 1500,
        }
    }
    pub fn validate(&self) -> bool {
        if self.control_mode_code < 1 || self.control_mode_code > 3 { return false; }
        if self.axis_index < 0 || self.axis_index > 6 { return false; }
        if self.pos_q_mrad < -3142 || self.pos_q_mrad > 3142 { return false; }
        if self.torque_mnm < -120000 || self.torque_mnm > 120000 { return false; }
        if self.max_vel_mrad_s < 50 || self.max_vel_mrad_s > 4000 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.control_mode_code);
        wros_write_i32_le(out, 8, self.axis_index);
        wros_write_i32_le(out, 12, self.pos_q_mrad);
        wros_write_i32_le(out, 16, self.torque_mnm);
        wros_write_i32_le(out, 20, self.max_vel_mrad_s);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            control_mode_code: wros_read_i32_le(data, 4),
            axis_index: wros_read_i32_le(data, 8),
            pos_q_mrad: wros_read_i32_le(data, 12),
            torque_mnm: wros_read_i32_le(data, 16),
            max_vel_mrad_s: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct FlexivCartesianImpedanceCmd {
    pub gripper_op_code: i32,
    pub width_um: i32,
    pub force_limit_mn: i32,
    pub trans_stiff_n_m: i32,
    pub do_port_mask: i32,
}
impl FlexivCartesianImpedanceCmd {
    pub const MAGIC: i32 = 1464994819;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            gripper_op_code: 2,
            width_um: 42000,
            force_limit_mn: 25000,
            trans_stiff_n_m: 2500,
            do_port_mask: 1,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            gripper_op_code: 19,
            width_um: 42000,
            force_limit_mn: 25000,
            trans_stiff_n_m: 2500,
            do_port_mask: 1,
        }
    }
    pub fn validate(&self) -> bool {
        if self.gripper_op_code < 0 || self.gripper_op_code > 3 { return false; }
        if self.width_um < 0 || self.width_um > 100000 { return false; }
        if self.force_limit_mn < 1000 || self.force_limit_mn > 60000 { return false; }
        if self.trans_stiff_n_m < 100 || self.trans_stiff_n_m > 10000 { return false; }
        if self.do_port_mask < 0 || self.do_port_mask > 65535 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.gripper_op_code);
        wros_write_i32_le(out, 8, self.width_um);
        wros_write_i32_le(out, 12, self.force_limit_mn);
        wros_write_i32_le(out, 16, self.trans_stiff_n_m);
        wros_write_i32_le(out, 20, self.do_port_mask);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            gripper_op_code: wros_read_i32_le(data, 4),
            width_um: wros_read_i32_le(data, 8),
            force_limit_mn: wros_read_i32_le(data, 12),
            trans_stiff_n_m: wros_read_i32_le(data, 16),
            do_port_mask: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct FlexivRobotStatesTelemetry {
    pub rdk_mode_code: i32,
    pub fault_state_bit: i32,
    pub joint_q_mrad: i32,
    pub ext_force_mn: i32,
    pub digital_in_mask: i32,
}
impl FlexivRobotStatesTelemetry {
    pub const MAGIC: i32 = 1464994820;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            rdk_mode_code: 2,
            fault_state_bit: 0,
            joint_q_mrad: 398,
            ext_force_mn: 1250,
            digital_in_mask: 5,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            rdk_mode_code: 99,
            fault_state_bit: 0,
            joint_q_mrad: 398,
            ext_force_mn: 1250,
            digital_in_mask: 5,
        }
    }
    pub fn validate(&self) -> bool {
        if self.rdk_mode_code < 0 || self.rdk_mode_code > 7 { return false; }
        if self.fault_state_bit < 0 || self.fault_state_bit > 1 { return false; }
        if self.joint_q_mrad < -3142 || self.joint_q_mrad > 3142 { return false; }
        if self.ext_force_mn < -200000 || self.ext_force_mn > 200000 { return false; }
        if self.digital_in_mask < 0 || self.digital_in_mask > 65535 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.rdk_mode_code);
        wros_write_i32_le(out, 8, self.fault_state_bit);
        wros_write_i32_le(out, 12, self.joint_q_mrad);
        wros_write_i32_le(out, 16, self.ext_force_mn);
        wros_write_i32_le(out, 20, self.digital_in_mask);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            rdk_mode_code: wros_read_i32_le(data, 4),
            fault_state_bit: wros_read_i32_le(data, 8),
            joint_q_mrad: wros_read_i32_le(data, 12),
            ext_force_mn: wros_read_i32_le(data, 16),
            digital_in_mask: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct FlexivModeLifecycleClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl FlexivModeLifecycleClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn enable_and_set_rdk_mode_io(&mut self, cmd: &FlexivOperationalModeCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn enable_and_set_rdk_mode(&mut self, cmd: &FlexivOperationalModeCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.enable_and_set_rdk_mode_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct FlexivRtTorqueMotionClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl FlexivRtTorqueMotionClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn stream_joint_torque_command_io(&mut self, cmd: &FlexivRtJointTorqueCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn stream_joint_torque_command(&mut self, cmd: &FlexivRtJointTorqueCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.stream_joint_torque_command_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct FlexivCartesianGripperClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl FlexivCartesianGripperClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn set_cartesian_stiffness_and_gripper_io(&mut self, cmd: &FlexivCartesianImpedanceCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn set_cartesian_stiffness_and_gripper(&mut self, cmd: &FlexivCartesianImpedanceCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.set_cartesian_stiffness_and_gripper_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct FlexivRobotStatesClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl FlexivRobotStatesClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn decode_robot_states_and_digital_io_io(&mut self, cmd: &FlexivRobotStatesTelemetry, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_feedback_seq_io(seq, &wire, dst)
    }
    pub fn decode_robot_states_and_digital_io(&mut self, cmd: &FlexivRobotStatesTelemetry, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.decode_robot_states_and_digital_io_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

const NATIVE_METHOD_CHUNKS: &[&str] = &[
    ",Gripper.getGripperStates,Gripper.grasp,Gripper.move,Gripper.stop,Model.getCoriolisForce,Model.getCoriolisMatrix,Model.getGravityForce,Model.getJacobian,Model.getJacobianDot,Model.getMassMatrix,Model.reload,Model.update,Robot.clearFault,Robot.connect,Robot.disconnect,Robot.enable,Robot.executePlan,Robot.executePrimitive,Robot.getGlobalVariables,Robot.getMode,Robot.getPlanInfo,Robot.getPlanNameList,Robot.getPrimitiveStates,Robot.info,Robot.isBusy,Robot.isConnected,Robot.isEnablingButtonPressed,Robot.isEstopReleased,Robot.isFault,Robot.isOperational,Robot.isRecoveryState,Robot.isStopped,Robot.pausePlan,Robot.readDigitalInput,Robot.resetCartesianStiffness,Robot.resetMaxContactWrench,Robot.resetNullSpacePosture,Robot.runAutoRecovery,Robot.sendCartesianMotionForce,Robot.sendJointPosition,Robot.setCartesianStiffness,Robot.setForceControlAxis,Robot.setForceControlFrame,Robot.setGlobalVariables,Robot.setMaxContactWrench,Robot.setMode,Robot.setNullSpacePosture,Robot.setPassiveForceControl,Robot.stop,Robot.switchTcp,Robot.writeDigitalOutput,getRobotStates,streamCartesianMotionForce,streamJointPosition,streamJointTorque,",
];
const NATIVE_GROUP_CHUNKS: &[&str] = &[
    ",flexiv_rdk,",
];
pub fn has_native_method(name: &str) -> bool { chunk_contains(NATIVE_METHOD_CHUNKS, name) }
pub fn has_native_group(name: &str) -> bool { chunk_contains(NATIVE_GROUP_CHUNKS, name) }
pub const NATIVE_GROUP_COUNT: usize = 1;
pub const MUJOCO_SUBMIT_BYTES: usize = 288;
pub const MUJOCO_RESULT_BYTES: usize = 40;
pub const MUJOCO_STATUS_OUT_OF_RANGE: u64 = 13;
pub const MUJOCO_MODEL: &str = "scene.xml";
pub const MUJOCO_JOINT: &str = "joint1";
pub const MUJOCO_ACTUATOR: &str = "joint1";
pub const MUJOCO_ACTUATION: &str = "actuator";
pub const MUJOCO_NQ: usize = 7;
pub const MUJOCO_NV: usize = 7;
pub const MUJOCO_NU: usize = 7;
pub const MUJOCO_DIRECT_STEPS: u32 = 128;
pub const MUJOCO_DIRECT_POS_URAD: i64 = 144024;

static MUJOCO_SUBMIT_TEMPLATE_288: [u8; 288] = [
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x08, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x13, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x73, 0x69, 0x6d, 0x75, 0x6c, 0x61, 0x74, 0x69, 0x6f, 0x6e, 0x2e, 0x70, 0x6f, 0x73, 0x69, 0x74,
    0x69, 0x6f, 0x6e, 0x20, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x24, 0xae, 0x95, 0x88, 0x42,
    0x51, 0x20, 0xe8, 0xf9, 0x80, 0x6a, 0x7c, 0xb1, 0x67, 0x77, 0x99, 0xb1, 0x4c, 0xe7, 0xd9, 0x15,
    0xe8, 0x2f, 0xc3, 0x3b, 0x7e, 0xf6, 0xb1, 0x69, 0x7e, 0xbc, 0xc4, 0x19, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x73, 0x69, 0x6d, 0x75, 0x6c, 0x61, 0x74, 0x69, 0x6f, 0x6e, 0x2e, 0x72, 0x61,
    0x64, 0x69, 0x61, 0x6e, 0x2e, 0x6c, 0x6f, 0x67, 0x69, 0x63, 0x61, 0x6c, 0x20, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0xdd, 0x64, 0x8e, 0xc1, 0xe0, 0x0b, 0xb0, 0xac, 0x63, 0x44, 0x0e, 0x21,
    0x22, 0xc9, 0xe3, 0xdc, 0x9b, 0xe9, 0xe6, 0x35, 0xff, 0x3b, 0xb2, 0xf7, 0x7c, 0x8a, 0x45, 0x3a,
    0x20, 0x04, 0xaa, 0x24, 0x10, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x73, 0x69, 0x6d, 0x75,
    0x6c, 0x61, 0x74, 0x69, 0x6f, 0x6e, 0x2e, 0x6a, 0x6f, 0x69, 0x6e, 0x74, 0x04, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x6c, 0x65, 0x36, 0x34, 0x08, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
];

#[inline]
pub const fn mujoco_admit_target_mrad(angle_mrad: i32) -> bool {
    angle_mrad >= -1000 && angle_mrad <= 1000
}

#[inline]
pub const fn mujoco_compute_pd_milli(target_mrad: i32, qpos_mrad: i32, qvel_mrad_s: i32) -> i32 {
    let diff = (target_mrad as i64) - (qpos_mrad as i64);
    let num = 2000i64 * diff - 100i64 * (qvel_mrad_s as i64);
    let q = num / 1000i64;
    if q > 1000i64 { 1000 } else if q < -1000i64 { -1000 } else { q as i32 }
}

pub fn mujoco_encode_driver_submit(seq: u64, deadline_ns: u64, angle_mrad: i32, out: &mut [u8]) -> Option<usize> {
    if out.len() < 288 || !mujoco_admit_target_mrad(angle_mrad) { return None; }
    out[..288].copy_from_slice(&MUJOCO_SUBMIT_TEMPLATE_288);
    out[0..8].copy_from_slice(&seq.to_le_bytes());
    out[8..16].copy_from_slice(&deadline_ns.to_le_bytes());
    out[32..40].copy_from_slice(&seq.to_le_bytes());
    let abits: u64 = ((angle_mrad as f64) / 1000.0f64).to_bits();
    out[256..264].copy_from_slice(&abits.to_le_bytes());
    out[280..288].copy_from_slice(&deadline_ns.to_le_bytes());
    Some(288)
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct MujocoDriverResult {
    pub remote_status: u64,
    pub body_len: u64,
    pub echoed_seq: u64,
}

pub fn mujoco_decode_driver_result(frame: &[u8]) -> Option<MujocoDriverResult> {
    if frame.len() < 24 { return None; }
    let remote_status = u64::from_le_bytes([frame[0], frame[1], frame[2], frame[3], frame[4], frame[5], frame[6], frame[7]]);
    let body_len = u64::from_le_bytes([frame[8], frame[9], frame[10], frame[11], frame[12], frame[13], frame[14], frame[15]]);
    let echoed_seq = u64::from_le_bytes([frame[16], frame[17], frame[18], frame[19], frame[20], frame[21], frame[22], frame[23]]);
    Some(MujocoDriverResult { remote_status, body_len, echoed_seq })
}
