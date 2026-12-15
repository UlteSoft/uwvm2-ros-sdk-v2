//! Complete flexiv Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.

pub const extension_module = "uwvm_ros_v2.platform_extension.flexiv.v1";
pub const default_version: u32 = 131328;
pub const default_profile_id: u32 = 4005340290;
pub const has_profile: bool = true;
pub const has_rt: bool = false;
pub const big_endian_cdr_flag: u64 = 1 << 32;
pub const rmw_buffer_flag: u64 = 1 << 33;
pub const wire_type_count: usize = 80;
pub const profile_count: usize = 38;
pub const official_record_count: usize = 80;
pub const official_constant_count: usize = 34;
pub const route_count: usize = 4915;
pub const route_sample_count: usize = 16;
pub const feedback_route_count: usize = 977;
pub const command_route_count: usize = 3938;
pub const rt_op_count: usize = 0;
pub const native_method_count: usize = 55;

pub const profiles = struct {
    pub const PROFILE_FOXY_HEAD_0_9_0: u32 = 1266375369;
    pub const PROFILE_FOXY_0_6_0: u32 = 1190304571;
    pub const PROFILE_FOXY_0_6_1: u32 = 1173526952;
    pub const PROFILE_FOXY_0_7_0: u32 = 1612016852;
    pub const PROFILE_FOXY_0_8_0: u32 = 3464912213;
    pub const PROFILE_FOXY_0_9_0: u32 = 3886624494;
    pub const PROFILE_HUMBLE_V1_HEAD_1_9_4: u32 = 1920793017;
    pub const PROFILE_HUMBLE_0_10_0: u32 = 2516920271;
    pub const PROFILE_HUMBLE_0_8_0: u32 = 1324895238;
    pub const PROFILE_HUMBLE_0_9_1: u32 = 3570721210;
    pub const PROFILE_HUMBLE_1_4_0: u32 = 1633839325;
    pub const PROFILE_HUMBLE_1_5_0: u32 = 1508325206;
    pub const PROFILE_HUMBLE_1_5_1: u32 = 1525102825;
    pub const PROFILE_HUMBLE_1_6_0: u32 = 3066256519;
    pub const PROFILE_HUMBLE_1_7_0: u32 = 2956307872;
    pub const PROFILE_HUMBLE_1_8_0: u32 = 353748297;
    pub const PROFILE_HUMBLE_1_9_0: u32 = 775460578;
    pub const PROFILE_HUMBLE_1_9_1: u32 = 792238197;
    pub const PROFILE_HUMBLE_1_9_3: u32 = 758682959;
    pub const PROFILE_HUMBLE_1_9_4: u32 = 708350102;
    pub const PROFILE_HUMBLE_2_0_0: u32 = 3154917560;
    pub const PROFILE_HUMBLE_2_1_0: u32 = 585670047;
    pub const PROFILE_JAZZY_V1_HEAD_1_9_4: u32 = 2661580080;
    pub const PROFILE_JAZZY_1_8_0: u32 = 3577699592;
    pub const PROFILE_JAZZY_1_9_0: u32 = 998109487;
    pub const PROFILE_JAZZY_1_9_1: u32 = 981331868;
    pub const PROFILE_JAZZY_1_9_3: u32 = 1014887106;
    pub const PROFILE_JAZZY_1_9_4: u32 = 930999011;
    pub const PROFILE_JAZZY_2_0_0: u32 = 1436092777;
    pub const PROFILE_JAZZY_2_1_0: u32 = 4005340290;
    pub const PROFILE_LYRICAL_V1_HEAD_1_9_4: u32 = 84290;
    pub const PROFILE_LYRICAL_1_9_4: u32 = 373838385;
    pub const PROFILE_MAIN_HEAD_0_10_0: u32 = 284276998;
    pub const PROFILE_NOETIC_0_10_0: u32 = 3574946932;
    pub const PROFILE_NOETIC_0_6_1: u32 = 1762553342;
    pub const PROFILE_NOETIC_0_7_0: u32 = 53611178;
    pub const PROFILE_NOETIC_0_8_0: u32 = 2634148287;
    pub const PROFILE_NOETIC_0_9_0: u32 = 3055860568;
};

pub const wire_types = struct {
    pub const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS: u32 = 120001644;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT: u32 = 190631043;
    pub const WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_SENDGOAL_RESPONSE: u32 = 197772519;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE: u32 = 233314272;
    pub const WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_FEEDBACKMESSAGE: u32 = 278190254;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: u32 = 330273489;
    pub const WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND: u32 = 386927652;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED: u32 = 400168000;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL: u32 = 406361709;
    pub const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE: u32 = 444847766;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE: u32 = 504552599;
    pub const WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GETRESULT_REQUEST: u32 = 584285883;
    pub const WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_SENDGOAL_REQUEST: u32 = 619031929;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE: u32 = 674125851;
    pub const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE: u32 = 856739846;
    pub const WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_RESULT: u32 = 946705105;
    pub const WIRE_TYPE_FLEXIV_RDK_SRV_INVOKE_REQUEST: u32 = 953873090;
    pub const WIRE_TYPE_FLEXIV_RDK_MSG_JOINTTORQUECOMMAND: u32 = 962767339;
    pub const WIRE_TYPE_STD_MSGS_MSG_HEADER: u32 = 1051438685;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST: u32 = 1082430533;
    pub const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE: u32 = 1127843338;
    pub const WIRE_TYPE_FLEXIV_RDK_MSG_ROBOTSTATE: u32 = 1358283133;
    pub const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE: u32 = 1385888647;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE: u32 = 1403995258;
    pub const WIRE_TYPE_FLEXIV_MSGS_MSG_ROBOTSTATES: u32 = 1457557399;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY: u32 = 1468727807;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT: u32 = 1571244019;
    pub const WIRE_TYPE_FLEXIV_RDK_MSG_CARTESIANCOMMAND: u32 = 1733319775;
    pub const WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GETRESULT_RESPONSE: u32 = 1788634425;
    pub const WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GETRESULT_REQUEST: u32 = 1797818901;
    pub const WIRE_TYPE_FLEXIV_RDK_MSG_JOINTPOSITIONCOMMANDS: u32 = 1860562381;
    pub const WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_RESULT: u32 = 1896446479;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT: u32 = 2062206021;
    pub const WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION: u32 = 2076999440;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST: u32 = 2078656193;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT: u32 = 2159287147;
    pub const WIRE_TYPE_FLEXIV_RDK_MSG_ROBOTSTATES: u32 = 2162092298;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST: u32 = 2164356777;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY: u32 = 2170580265;
    pub const WIRE_TYPE_FLEXIV_MSGS_MSG_MODE: u32 = 2190926896;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH: u32 = 2294980202;
    pub const WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_FEEDBACKMESSAGE: u32 = 2338475580;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK: u32 = 2443909577;
    pub const WIRE_TYPE_FLEXIV_RDK_MSG_JOINTPOSITIONCOMMAND: u32 = 2454548332;
    pub const WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST: u32 = 2478991880;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST: u32 = 2481692989;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE: u32 = 2612483939;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL: u32 = 2709551861;
    pub const WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GETRESULT_RESPONSE: u32 = 2710083051;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST: u32 = 2728878210;
    pub const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: u32 = 2749373673;
    pub const WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_SENDGOAL_RESPONSE: u32 = 2792403301;
    pub const WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE: u32 = 2793640100;
    pub const WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GOAL: u32 = 2814043129;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE: u32 = 2818941008;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED: u32 = 2848275800;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED: u32 = 2868157576;
    pub const WIRE_TYPE_STD_MSGS_MSG_BOOL: u32 = 2889004680;
    pub const WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_FEEDBACK: u32 = 2896592893;
    pub const WIRE_TYPE_FLEXIV_MSGS_MSG_JOINTPOSVEL: u32 = 2917857312;
    pub const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST: u32 = 2975255862;
    pub const WIRE_TYPE_FLEXIV_MSGS_MSG_DIGITAL: u32 = 3018271517;
    pub const WIRE_TYPE_FLEXIV_RDK_SRV_INVOKE_RESPONSE: u32 = 3423280686;
    pub const WIRE_TYPE_FLEXIV_RDK_MSG_CARTESIANCOMMANDS: u32 = 3481344324;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE: u32 = 3490289368;
    pub const WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GOAL: u32 = 3495628699;
    pub const WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE: u32 = 3505427558;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: u32 = 3542516987;
    pub const WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO: u32 = 3610239674;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM: u32 = 3634546013;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE: u32 = 3637406015;
    pub const WIRE_TYPE_FLEXIV_MSGS_MSG_GPIOSTATES: u32 = 3644633318;
    pub const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY: u32 = 3690838273;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT: u32 = 3732943991;
    pub const WIRE_TYPE_FLEXIV_RDK_MSG_JOINTTORQUECOMMANDS: u32 = 3998284360;
    pub const WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID: u32 = 4013926049;
    pub const WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_FEEDBACK: u32 = 4103074159;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK: u32 = 4103457345;
    pub const WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_SENDGOAL_REQUEST: u32 = 4120596831;
    pub const WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST: u32 = 4123542794;
};

pub const official_constants = struct {
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED: i32 = 6;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED: i32 = 1;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED: i32 = 5;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING: i32 = 3;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING: i32 = 2;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED: i32 = 4;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN: i32 = 0;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED: i32 = 3;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE: i32 = 0;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED: i32 = 1;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID: i32 = 2;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED: i32 = -5;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL: i32 = -1;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS: i32 = -2;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP: i32 = -3;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED: i32 = -4;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL: i32 = 0;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION: i32 = 5;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION: i32 = 4;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS: i32 = 1;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS: i32 = 2;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS: i32 = 3;
    pub const CONST_FLEXIV_MSGS_MSG_MODE_MODE_IDLE: i32 = 0;
    pub const CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_CARTESIAN_MOTION_FORCE: i32 = 9;
    pub const CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_JOINT_IMPEDANCE: i32 = 3;
    pub const CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_JOINT_POSITION: i32 = 5;
    pub const CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_PLAN_EXECUTION: i32 = 6;
    pub const CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_PRIMITIVE_EXECUTION: i32 = 7;
    pub const CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_SUPER_PRIMITIVE: i32 = 10;
    pub const CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_CARTESIAN_MOTION_FORCE: i32 = 8;
    pub const CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_IMPEDANCE: i32 = 2;
    pub const CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_POSITION: i32 = 4;
    pub const CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_TORQUE: i32 = 1;
    pub const CONST_FLEXIV_MSGS_MSG_MODE_MODE_UNKNOWN: i32 = -1;
};

const official_record_chunks = [_][]const u8{
    ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/action/GripperCommand_Feedback,control_msgs/action/GripperCommand_FeedbackMessage,control_msgs/action/GripperCommand_GetResult_Request,control_msgs/action/GripperCommand_GetResult_Response,control_msgs/action/GripperCommand_Goal,control_msgs/action/GripperCommand_Result,control_msgs/action/GripperCommand_SendGoal_Request,control_msgs/action/GripperCommand_SendGoal_Response,control_msgs/msg/GripperCommand,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,control_msgs/msg/JointTrajectoryControllerState,control_msgs/srv/QueryTrajectoryState_Request,control_msgs/srv/QueryTrajectoryState_Response,flexiv_msgs/action/Grasp_Feedback,flexiv_msgs/action/Grasp_FeedbackMessage,flexiv_msgs/action/Grasp_GetResult_Request,flexiv_msgs/action/Grasp_GetResult_Response,flexiv_msgs/action/Grasp_Goal,flexiv_msgs/action/Grasp_Result,flexiv_msgs/action/Grasp_SendGoal_Request,flexiv_msgs/action/Grasp_SendGoal_Response,flexiv_msgs/action/Move_Feedback,flexiv_msgs/action/Move_FeedbackMessage,flexiv_msgs/action/Move_GetResult_Request,flexiv_msgs/action/Move_GetResult_Response,flexiv_msgs/action/Move_Goal,",
    ",flexiv_msgs/action/Move_Result,flexiv_msgs/action/Move_SendGoal_Request,flexiv_msgs/action/Move_SendGoal_Response,flexiv_msgs/msg/Digital,flexiv_msgs/msg/GPIOStates,flexiv_msgs/msg/JointPosVel,flexiv_msgs/msg/Mode,flexiv_msgs/msg/RobotStates,flexiv_rdk/msg/CartesianCommand,flexiv_rdk/msg/CartesianCommands,flexiv_rdk/msg/JointPositionCommand,flexiv_rdk/msg/JointPositionCommands,flexiv_rdk/msg/JointTorqueCommand,flexiv_rdk/msg/JointTorqueCommands,flexiv_rdk/msg/RobotState,flexiv_rdk/msg/RobotStates,flexiv_rdk/srv/Invoke_Request,flexiv_rdk/srv/Invoke_Response,geometry_msgs/msg/Point,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseStamped,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistStamped,geometry_msgs/msg/Vector3,geometry_msgs/msg/Wrench,geometry_msgs/msg/WrenchStamped,sensor_msgs/msg/JointState,std_msgs/msg/Bool,std_msgs/msg/Header,std_srvs/srv/Trigger_Request,std_srvs/srv/Trigger_Response,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,",
};
const route_chunks = [_][]const u8{
    ",/dynamic_joint_states,/external_wrench_in_base_broadcaster/external_wrench_in_base,/external_wrench_in_tcp_broadcaster/external_wrench_in_tcp,/force_torque_sensor_broadcaster/wrench,/joint_states,/rdk/getRobotStates,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rdk/Gripper/getGripperStates,/rdk/Gripper/grasp,/rdk/Gripper/move,/rdk/Gripper/stop,/rdk/Model/getCoriolisForce,",
};
const feedback_route_chunks = [_][]const u8{
    ",/dynamic_joint_states,/external_wrench_in_base_broadcaster/external_wrench_in_base,/external_wrench_in_tcp_broadcaster/external_wrench_in_tcp,/force_torque_sensor_broadcaster/wrench,/joint_states,/rdk/getRobotStates,",
};
const command_route_chunks = [_][]const u8{
    ",/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rdk/Gripper/getGripperStates,/rdk/Gripper/grasp,/rdk/Gripper/move,/rdk/Gripper/stop,/rdk/Model/getCoriolisForce,",
};

fn chunkContains(chunks: []const []const u8, name: []const u8) bool {
    if (name.len == 0 or std.mem.indexOfScalar(u8, name, ',') != null) return false;
    for (chunks) |ch| {
        if (ch.len < name.len + 2) continue;
        const limit = ch.len - name.len - 1;
        var pos: usize = 0;
        while (pos < limit) {
            const rel = std.mem.indexOfScalar(u8, ch[pos..limit], ',') orelse break;
            const idx = pos + rel;
            if (std.mem.eql(u8, ch[idx + 1 .. idx + 1 + name.len], name) and ch[idx + 1 + name.len] == ',') return true;
            pos = idx + 1;
        }
    }
    return false;
}

pub fn hasOfficialRecord(name: []const u8) bool { return chunkContains(&official_record_chunks, name); }
pub fn hasRoute(endpoint: []const u8) bool { return chunkContains(&route_chunks, endpoint); }
pub fn routeRole(endpoint: []const u8) ?[]const u8 {
    if (chunkContains(&feedback_route_chunks, endpoint)) return "feedback";
    if (chunkContains(&command_route_chunks, endpoint)) return "command";
    return null;
}
pub fn agpPageCount(total_len: u64, page_cap: u32) u64 {
    if (total_len == 0 or page_cap == 0) return 0;
    const cap: u64 = @intCast(page_cap);
    return (total_len - 1) / cap + 1;
}

pub fn rtOpName(type_id: u32) ?[]const u8 {
    _ = type_id; return null;
}

pub const AgpPage = struct {
    pub const header_len: usize = 24;
    flags: u32,
    total_len: u64,
    page_offset: u32,
    page_len: u32,
    payload: []const u8,

    pub fn encode(flags: u32, total_len: u64, page_offset: u32, payload: []const u8, out: []u8) ?usize {
        if (@as(u64, payload.len) > 0xffffffff) return null;
        if (@as(u64, page_offset) + @as(u64, payload.len) > total_len) return null;
        if (@as(u64, out.len) < 24 + @as(u64, payload.len)) return null;
        const need: usize = 24 + payload.len;
        out[0] = 0x41; out[1] = 0x47; out[2] = 0x50; out[3] = 0x01;
        std.mem.writeInt(u32, out[4..8], flags, .little);
        std.mem.writeInt(u64, out[8..16], total_len, .little);
        std.mem.writeInt(u32, out[16..20], page_offset, .little);
        std.mem.writeInt(u32, out[20..24], @intCast(payload.len), .little);
        if (payload.len > 0) @memcpy(out[24..need], payload);
        return need;
    }

    pub fn decode(frame: []const u8) ?AgpPage {
        if (frame.len < 24 or frame[0] != 0x41 or frame[1] != 0x47 or frame[2] != 0x50 or frame[3] != 0x01) return null;
        const flags = std.mem.readInt(u32, frame[4..8], .little);
        const total_len = std.mem.readInt(u64, frame[8..16], .little);
        const off = std.mem.readInt(u32, frame[16..20], .little);
        const plen = std.mem.readInt(u32, frame[20..24], .little);
        if (24 + @as(u64, plen) != @as(u64, frame.len)) return null;
        if (@as(u64, off) + @as(u64, plen) > total_len) return null;
        return .{ .flags = flags, .total_len = total_len, .page_offset = off, .page_len = plen, .payload = frame[24..] };
    }
};

pub const ext = struct {
    pub extern "uwvm_ros_v2.platform_extension.flexiv.v1" fn version() u32;
    pub extern "uwvm_ros_v2.platform_extension.flexiv.v1" fn profile() u32;
    pub extern "uwvm_ros_v2.platform_extension.flexiv.v1" fn @"wire.decode"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.flexiv.v1" fn @"wire.encode"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub const decode = @"wire.decode";
    pub const encode = @"wire.encode";
    pub extern "uwvm_ros_v2.platform_extension.flexiv.v1" fn @"feedback.submit"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.flexiv.v1" fn @"feedback.take"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.flexiv.v1" fn @"command.submit"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.flexiv.v1" fn @"command.result"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub const feedbackSubmit = @"feedback.submit";
    pub const feedbackTake = @"feedback.take";
    pub const commandSubmit = @"command.submit";
    pub const commandResult = @"command.result";
};

const Field = struct { w: u8, r: i16, k: u8 };
const layout = [_]Field{ .{ .w = 1, .r = 1, .k = 0 }, .{ .w = 1, .r = 1, .k = 1 } };
pub const sample_frame = [_]u8{ 0x00, 0x01, 0x00, 0x00, 0x06, 0x01 };

fn word(b: []const u8, w: usize, big_e: bool) u64 {
    const end: std.builtin.Endian = if (big_e) .big else .little;
    return switch (w) {
        1 => b[0],
        2 => std.mem.readInt(u16, b[0..2], end),
        4 => std.mem.readInt(u32, b[0..4], end),
        8 => std.mem.readInt(u64, b[0..8], end),
        else => blk: {
            var res: u64 = 0;
            var i: usize = 0;
            while (i < w) : (i += 1) {
                const byte = b[if (big_e) w - 1 - i else i];
                res |= (@as(u64, byte) << @intCast(8 * i));
            }
            break :blk res;
        },
    };
}

fn obsValidUtf8(s: []const u8, forbid_nul: bool) bool {
    var i: usize = 0;
    while (i + 8 <= s.len) {
        const w = @as(*align(1) const u64, @ptrCast(s[i..][0..8])).*; 
        if ((w & 0x8080808080808080) != 0) break;
        if (forbid_nul and ((~(w +% 0x7f7f7f7f7f7f7f7f) & 0x8080808080808080) != 0)) return false;
        i += 8;
    }
    while (i < s.len) {
        const b = s[i];
        if (b < 0x80) {
            if (forbid_nul and b == 0) return false;
            i += 1;
        } else if (b >= 0xc2 and b <= 0xdf) {
            if (i + 2 > s.len or (s[i + 1] & 0xc0) != 0x80) return false;
            i += 2;
        } else if (b >= 0xe0 and b <= 0xef) {
            if (i + 3 > s.len) return false;
            const b1 = s[i + 1];
            if ((b1 & 0xc0) != 0x80 or (s[i + 2] & 0xc0) != 0x80) return false;
            if ((b == 0xe0 and b1 < 0xa0) or (b == 0xed and b1 >= 0xa0)) return false;
            i += 3;
        } else if (b >= 0xf0 and b <= 0xf4) {
            if (i + 4 > s.len) return false;
            const b1 = s[i + 1];
            if ((b1 & 0xc0) != 0x80 or (s[i + 2] & 0xc0) != 0x80 or (s[i + 3] & 0xc0) != 0x80) return false;
            if ((b == 0xf0 and b1 < 0x90) or (b == 0xf4 and b1 > 0x8f)) return false;
            i += 4;
        } else return false;
    }
    return true;
}

fn projectBatch(data: []const u8, fmt: u8, reqs: []const [2]usize, results: []u64, positions: ?[]usize) bool {
    if (results.len < reqs.len) return false;
    const cdr = (fmt == 1) or (fmt == 3 and data.len != 32);
    var big_e = (fmt == 2);
    var prefix: usize = 0;
    var tail: usize = 0;
    if (cdr) {
        if (data.len < 4 or data[0] != 0 or data[1] > 1 or data[2] != 0 or data[3] > 3) return false;
        big_e = (data[1] == 0);
        prefix = 4;
        tail = data[3];
    } else if (fmt == 2) {
        if (data.len < 8 or word(data[0..8], 8, true) != 0x4abec52f17edd11f) return false;
        prefix = 8;
    }
    const body = data[prefix..];
    var off: usize = 0;
    var saved: usize = 0;
    var found_total: usize = 0;
    for (layout, 0..) |f, j| {
        if (f.w != 0 and f.w != 1 and f.w != 2 and f.w != 4 and f.w != 8) return false;
        var count: usize = 0;
        if (f.r > 0) { count = @intCast(f.r); }
        else if (f.r == 0) {
            const pad = if (cdr) (0 -% off) & 3 else 0;
            if (pad > body.len - off) return false;
            off += pad;
            if (4 > body.len - off) return false;
            const cu = word(body[off..off+4], 4, big_e);
            if (cu > 0x7fffffff) return false;
            count = @intCast(cu);
            off += 4;
        } else if (f.r == -1) { count = saved; }
        else {
            if (f.w == 0 or f.r == -32768) return false;
            const stride: usize = @as(usize, @intCast(-1 - @as(i32, f.r))) * f.w;
            if (stride == 0 or (body.len - off) % stride != 0) return false;
            count = (body.len - off) / f.w;
        }
        if (f.w == 0) {
            var s: usize = 0;
            while (s < count) : (s += 1) {
                const pad = if (cdr) (0 -% off) & 3 else 0;
                if (pad > body.len - off) return false;
                off += pad;
                if (4 > body.len - off) return false;
                const slen_u = word(body[off..off+4], 4, big_e);
                off += 4;
                if (slen_u > body.len - off) return false;
                const slen: usize = @intCast(slen_u);
                if (cdr) {
                    if (slen == 0 or body[off + slen - 1] != 0) return false;
                    if (!obsValidUtf8(body[off .. off + slen - 1], true)) return false;
                } else if (!obsValidUtf8(body[off .. off + slen], false)) return false;
                off += slen;
            }
            continue;
        }
        if (count == 0) continue;
        const pad = if (cdr) (0 -% off) & (f.w - 1) else 0;
        if (pad > body.len - off) return false;
        off += pad;
        if (count > (body.len - off) / f.w) return false;
        const elems = body[off .. off + count * f.w];
        off += count * f.w;
        if (f.k == 2) {
            if (f.w != 4) return false;
            const c = word(elems[0..4], 4, big_e);
            if (c > 0x7fffffff) return false;
            saved = @intCast(c);
        } else if (f.k == 1) {
            for (elems) |eb| { if (eb > 1) return false; }
        }
        for (reqs, 0..) |req, q| {
            if (req[0] == j and req[1] < count) {
                results[q] = word(elems[req[1] * f.w .. req[1] * f.w + f.w], f.w, big_e);
                if (positions) |pos| pos[q] = prefix + off - elems.len + req[1] * f.w;
                found_total += 1;
            }
        }
    }
    const left = body.len - off;
    const exp_tail = (0 -% off) & 3;
    if (found_total != reqs.len or left != tail or (tail != 0 and tail != exp_tail)) return false;
    return true;
}

fn project(data: []const u8, fmt: u8, wanted: usize, index: usize) ?u64 {
    var res = [_]u64{0};
    const reqs = [_][2]usize{.{ wanted, index }};
    if (!projectBatch(data, fmt, &reqs, &res, null)) return null;
    return res[0];
}

pub const ObservationRecord = struct {
    wire: [9]u8 = @splat(0),
    positions: [2]usize = @splat(0),
    wire_len: usize = 0,
    pin: u8,
    state: bool,

    pub fn sample() ObservationRecord {
        return .{
            .pin = 6,
            .state = true,
        };
    }

    pub fn decode(data: []const u8) ?ObservationRecord {
        const reqs = [_][2]usize{ .{ 0, 0 }, .{ 1, 0 } };
        var bits: [2]u64 = undefined;
        var positions: [2]usize = undefined;
        var wire: [9]u8 = @splat(0);
        if (data.len > wire.len) return null;
        @memcpy(wire[0..data.len], data);
        if (!projectBatch(data, 1, &reqs, &bits, &positions)) return null;
        return .{
            .wire = wire, .positions = positions, .wire_len = data.len,
            .pin = @as(u8, @truncate(bits[0])),
            .state = (bits[1] != 0),
        };
    }

    pub fn encode(self: ObservationRecord, out: []u8) ?usize {
        if (self.wire_len > self.wire.len) return null;
        const frame: []const u8 = if (self.wire_len == 0) &sample_frame else self.wire[0..self.wire_len];
        if (out.len < frame.len) return null;
        @memcpy(out[0..frame.len], frame);
        const at0: usize = if (self.wire_len == 0) 4 else self.positions[0];
        if (at0 > frame.len or 1 > frame.len - at0) return null;
        out[at0] = self.pin;
        const at1: usize = if (self.wire_len == 0) 5 else self.positions[1];
        if (at1 > frame.len or 1 > frame.len - at1) return null;
        out[at1] = if (self.state) 1 else 0;
        return frame.len;
    }
};

const std = @import("std");

pub const DriverEnvelope = struct {
    pub fn encodeCommand(sequence: u64, payload: []const u8, out: []u8) ?usize {
        if (out.len < 8 or payload.len > out.len - 8) return null;
        std.mem.writeInt(u64, out[0..8], sequence, .little);
        if (payload.len > 0) @memcpy(out[8 .. 8 + payload.len], payload);
        return 8 + payload.len;
    }

    pub fn decodeFeedback(frame: []const u8) ?struct { seq: u64, payload: []const u8 } {
        if (frame.len < 8) return null;
        const seq = std.mem.readInt(u64, frame[0..8], .little);
        return .{ .seq = seq, .payload = frame[8..] };
    }
};

pub const IoResult = struct {
    status: u32,
    written: usize,
};

pub const RobotClient = struct {
    memory_index: u32 = 0,
    capability: u64 = 0,

    pub fn init(memory_index: u32, capability: u64) RobotClient {
        return .{ .memory_index = memory_index, .capability = capability };
    }

    pub fn version(_: RobotClient) u32 {
        return ext.version();
    }

    pub fn profile(_: RobotClient) u32 {
        return ext.profile();
    }

    pub fn encodeWire(self: RobotClient, type_id: u32, big_endian: bool, src: []const u8, dst: []u8) !usize {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (src.len == 0) &dummy[0] else &src[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        const sel: u64 = @as(u64, type_id) | (if (big_endian) big_endian_cdr_flag else 0);
        if (self.memory_index != 0) return error.HostError;
        const st = ext.encode(sel, self.memory_index, sp, src.len, dp, dst.len, @intFromPtr(&written));
        if (st != 0) return error.HostError;
        return @intCast(written);
    }

    pub fn decodeWire(self: RobotClient, type_id: u32, rmw_buffer: bool, src: []const u8, dst: []u8) !usize {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (src.len == 0) &dummy[0] else &src[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        const sel: u64 = @as(u64, type_id) | (if (rmw_buffer) rmw_buffer_flag else 0);
        if (self.memory_index != 0) return error.HostError;
        const st = ext.decode(sel, self.memory_index, sp, src.len, dp, dst.len, @intFromPtr(&written));
        if (st != 0) return error.HostError;
        return @intCast(written);
    }

    pub fn feedbackSubmitIo(self: RobotClient, req: []const u8, dst: []u8) IoResult {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        if (self.memory_index != 0) return .{ .status = 22, .written = 0 };
        const st = ext.feedbackSubmit(self.capability, self.memory_index, sp, req.len, dp, dst.len, @intFromPtr(&written));
        return .{ .status = st, .written = @intCast(written) };
    }

    pub fn feedbackSubmit(self: RobotClient, req: []const u8, dst: []u8) !usize {
        const r = self.feedbackSubmitIo(req, dst);
        if (r.status != 0) return error.HostError;
        return r.written;
    }

    pub fn feedbackTakeIo(self: RobotClient, req: []const u8, dst: []u8) IoResult {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        if (self.memory_index != 0) return .{ .status = 22, .written = 0 };
        const st = ext.feedbackTake(self.capability, self.memory_index, sp, req.len, dp, dst.len, @intFromPtr(&written));
        return .{ .status = st, .written = @intCast(written) };
    }

    pub fn feedbackTake(self: RobotClient, req: []const u8, dst: []u8) !usize {
        const r = self.feedbackTakeIo(req, dst);
        if (r.status != 0) return error.HostError;
        return r.written;
    }

    pub fn commandSubmitIo(self: RobotClient, req: []const u8, dst: []u8) IoResult {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        if (self.memory_index != 0) return .{ .status = 22, .written = 0 };
        const st = ext.commandSubmit(self.capability, self.memory_index, sp, req.len, dp, dst.len, @intFromPtr(&written));
        return .{ .status = st, .written = @intCast(written) };
    }

    pub fn commandSubmit(self: RobotClient, req: []const u8, dst: []u8) !usize {
        const r = self.commandSubmitIo(req, dst);
        if (r.status != 0) return error.HostError;
        return r.written;
    }

    pub fn commandResultIo(self: RobotClient, req: []const u8, dst: []u8) IoResult {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        if (self.memory_index != 0) return .{ .status = 22, .written = 0 };
        const st = ext.commandResult(self.capability, self.memory_index, sp, req.len, dp, dst.len, @intFromPtr(&written));
        return .{ .status = st, .written = @intCast(written) };
    }

    pub fn commandResult(self: RobotClient, req: []const u8, dst: []u8) !usize {
        const r = self.commandResultIo(req, dst);
        if (r.status != 0) return error.HostError;
        return r.written;
    }

    pub fn submitCommandSeqIo(self: RobotClient, seq: u64, payload: []const u8, dst: []u8) IoResult {
        var env: [520]u8 = undefined;
        const n = DriverEnvelope.encodeCommand(seq, payload, &env) orelse return .{ .status = 22, .written = 0 };
        return self.commandSubmitIo(env[0..n], dst);
    }

    pub fn submitFeedbackSeqIo(self: RobotClient, seq: u64, payload: []const u8, dst: []u8) IoResult {
        var env: [520]u8 = undefined;
        const n = DriverEnvelope.encodeCommand(seq, payload, &env) orelse return .{ .status = 22, .written = 0 };
        return self.feedbackSubmitIo(env[0..n], dst);
    }

    pub fn submitCommandSeq(self: RobotClient, seq: u64, payload: []const u8, dst: []u8) !usize {
        var env: [520]u8 = undefined;
        const n = DriverEnvelope.encodeCommand(seq, payload, &env) orelse return error.InvalidInput;
        return self.commandSubmit(env[0..n], dst);
    }

    pub fn submitFeedbackSeq(self: RobotClient, seq: u64, payload: []const u8, dst: []u8) !usize {
        var env: [520]u8 = undefined;
        const n = DriverEnvelope.encodeCommand(seq, payload, &env) orelse return error.InvalidInput;
        return self.feedbackSubmit(env[0..n], dst);
    }

    pub fn encodeObservationWire(self: RobotClient, rec: ObservationRecord, type_id: u32, big_endian: bool, dst: []u8) !usize {
        var raw: [9]u8 = undefined;
        const n = rec.encode(&raw) orelse return error.InvalidInput;
        return self.encodeWire(type_id, big_endian, raw[0..n], dst);
    }

    pub fn decodeObservation(_: RobotClient, data: []const u8) ?ObservationRecord {
        return ObservationRecord.decode(data);
    }

    pub fn encodeObservation(_: RobotClient, rec: ObservationRecord, out: []u8) ?usize {
        return rec.encode(out);
    }
};

pub const domain_dof: usize = 7;
pub const domain_control_hz: u32 = 1000;
pub const domain_enums = struct {
    pub const FLEXIV_MODE_IDLE: i32 = 0;
    pub const FLEXIV_MODE_RT_JOINT_POSITION: i32 = 1;
    pub const FLEXIV_MODE_RT_JOINT_TORQUE: i32 = 2;
    pub const FLEXIV_MODE_NRT_CARTESIAN: i32 = 4;
    pub const FLEXIV_MODE_NRT_PLAN_EXEC: i32 = 5;
    pub const FLEXIV_GRIPPER_MOVE: i32 = 1;
    pub const FLEXIV_GRIPPER_GRASP: i32 = 2;
    pub const FLEXIV_FAULT_NONE: i32 = 0;
};

fn readI32Le(b: []const u8, off: usize) i32 {
    const u: u32 = @as(u32, b[off]) | (@as(u32, b[off + 1]) << 8) | (@as(u32, b[off + 2]) << 16) | (@as(u32, b[off + 3]) << 24);
    return @bitCast(u);
}
fn writeI32Le(b: []u8, off: usize, v: i32) void {
    const u: u32 = @bitCast(v);
    b[off] = @truncate(u);
    b[off + 1] = @truncate(u >> 8);
    b[off + 2] = @truncate(u >> 16);
    b[off + 3] = @truncate(u >> 24);
}

pub const FlexivOperationalModeCmd = struct {
    pub const magic: i32 = 1464994817;
    pub const wire_bytes: usize = 24;
    rdk_mode_code: i32,
    enable_drive_bit: i32,
    clear_fault_bit: i32,
    plan_index_id: i32,
    watchdog_ms: i32,

    pub fn sample() FlexivOperationalModeCmd {
        return .{
            .rdk_mode_code = 2,
            .enable_drive_bit = 1,
            .clear_fault_bit = 1,
            .plan_index_id = 0,
            .watchdog_ms = 100,
        };
    }
    pub fn invalidSample() FlexivOperationalModeCmd {
        return .{
            .rdk_mode_code = 99,
            .enable_drive_bit = 1,
            .clear_fault_bit = 1,
            .plan_index_id = 0,
            .watchdog_ms = 100,
        };
    }
    pub fn validate(self: FlexivOperationalModeCmd) bool {
        if (self.rdk_mode_code < 0 or self.rdk_mode_code > 7) return false;
        if (self.enable_drive_bit < 0 or self.enable_drive_bit > 1) return false;
        if (self.clear_fault_bit < 0 or self.clear_fault_bit > 1) return false;
        if (self.plan_index_id < 0 or self.plan_index_id > 255) return false;
        if (self.watchdog_ms < 1 or self.watchdog_ms > 2000) return false;
        return true;
    }
    pub fn encode(self: FlexivOperationalModeCmd, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.rdk_mode_code);
        writeI32Le(out, 8, self.enable_drive_bit);
        writeI32Le(out, 12, self.clear_fault_bit);
        writeI32Le(out, 16, self.plan_index_id);
        writeI32Le(out, 20, self.watchdog_ms);
        return 24;
    }
    pub fn decode(data: []const u8) ?FlexivOperationalModeCmd {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = FlexivOperationalModeCmd{
            .rdk_mode_code = readI32Le(data, 4),
            .enable_drive_bit = readI32Le(data, 8),
            .clear_fault_bit = readI32Le(data, 12),
            .plan_index_id = readI32Le(data, 16),
            .watchdog_ms = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const FlexivRtJointTorqueCmd = struct {
    pub const magic: i32 = 1464994818;
    pub const wire_bytes: usize = 24;
    control_mode_code: i32,
    axis_index: i32,
    pos_q_mrad: i32,
    torque_mnm: i32,
    max_vel_mrad_s: i32,

    pub fn sample() FlexivRtJointTorqueCmd {
        return .{
            .control_mode_code = 2,
            .axis_index = 3,
            .pos_q_mrad = 400,
            .torque_mnm = 6500,
            .max_vel_mrad_s = 1500,
        };
    }
    pub fn invalidSample() FlexivRtJointTorqueCmd {
        return .{
            .control_mode_code = 18,
            .axis_index = 3,
            .pos_q_mrad = 400,
            .torque_mnm = 6500,
            .max_vel_mrad_s = 1500,
        };
    }
    pub fn validate(self: FlexivRtJointTorqueCmd) bool {
        if (self.control_mode_code < 1 or self.control_mode_code > 3) return false;
        if (self.axis_index < 0 or self.axis_index > 6) return false;
        if (self.pos_q_mrad < -3142 or self.pos_q_mrad > 3142) return false;
        if (self.torque_mnm < -120000 or self.torque_mnm > 120000) return false;
        if (self.max_vel_mrad_s < 50 or self.max_vel_mrad_s > 4000) return false;
        return true;
    }
    pub fn encode(self: FlexivRtJointTorqueCmd, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.control_mode_code);
        writeI32Le(out, 8, self.axis_index);
        writeI32Le(out, 12, self.pos_q_mrad);
        writeI32Le(out, 16, self.torque_mnm);
        writeI32Le(out, 20, self.max_vel_mrad_s);
        return 24;
    }
    pub fn decode(data: []const u8) ?FlexivRtJointTorqueCmd {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = FlexivRtJointTorqueCmd{
            .control_mode_code = readI32Le(data, 4),
            .axis_index = readI32Le(data, 8),
            .pos_q_mrad = readI32Le(data, 12),
            .torque_mnm = readI32Le(data, 16),
            .max_vel_mrad_s = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const FlexivCartesianImpedanceCmd = struct {
    pub const magic: i32 = 1464994819;
    pub const wire_bytes: usize = 24;
    gripper_op_code: i32,
    width_um: i32,
    force_limit_mn: i32,
    trans_stiff_n_m: i32,
    do_port_mask: i32,

    pub fn sample() FlexivCartesianImpedanceCmd {
        return .{
            .gripper_op_code = 2,
            .width_um = 42000,
            .force_limit_mn = 25000,
            .trans_stiff_n_m = 2500,
            .do_port_mask = 1,
        };
    }
    pub fn invalidSample() FlexivCartesianImpedanceCmd {
        return .{
            .gripper_op_code = 19,
            .width_um = 42000,
            .force_limit_mn = 25000,
            .trans_stiff_n_m = 2500,
            .do_port_mask = 1,
        };
    }
    pub fn validate(self: FlexivCartesianImpedanceCmd) bool {
        if (self.gripper_op_code < 0 or self.gripper_op_code > 3) return false;
        if (self.width_um < 0 or self.width_um > 100000) return false;
        if (self.force_limit_mn < 1000 or self.force_limit_mn > 60000) return false;
        if (self.trans_stiff_n_m < 100 or self.trans_stiff_n_m > 10000) return false;
        if (self.do_port_mask < 0 or self.do_port_mask > 65535) return false;
        return true;
    }
    pub fn encode(self: FlexivCartesianImpedanceCmd, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.gripper_op_code);
        writeI32Le(out, 8, self.width_um);
        writeI32Le(out, 12, self.force_limit_mn);
        writeI32Le(out, 16, self.trans_stiff_n_m);
        writeI32Le(out, 20, self.do_port_mask);
        return 24;
    }
    pub fn decode(data: []const u8) ?FlexivCartesianImpedanceCmd {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = FlexivCartesianImpedanceCmd{
            .gripper_op_code = readI32Le(data, 4),
            .width_um = readI32Le(data, 8),
            .force_limit_mn = readI32Le(data, 12),
            .trans_stiff_n_m = readI32Le(data, 16),
            .do_port_mask = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const FlexivRobotStatesTelemetry = struct {
    pub const magic: i32 = 1464994820;
    pub const wire_bytes: usize = 24;
    rdk_mode_code: i32,
    fault_state_bit: i32,
    joint_q_mrad: i32,
    ext_force_mn: i32,
    digital_in_mask: i32,

    pub fn sample() FlexivRobotStatesTelemetry {
        return .{
            .rdk_mode_code = 2,
            .fault_state_bit = 0,
            .joint_q_mrad = 398,
            .ext_force_mn = 1250,
            .digital_in_mask = 5,
        };
    }
    pub fn invalidSample() FlexivRobotStatesTelemetry {
        return .{
            .rdk_mode_code = 99,
            .fault_state_bit = 0,
            .joint_q_mrad = 398,
            .ext_force_mn = 1250,
            .digital_in_mask = 5,
        };
    }
    pub fn validate(self: FlexivRobotStatesTelemetry) bool {
        if (self.rdk_mode_code < 0 or self.rdk_mode_code > 7) return false;
        if (self.fault_state_bit < 0 or self.fault_state_bit > 1) return false;
        if (self.joint_q_mrad < -3142 or self.joint_q_mrad > 3142) return false;
        if (self.ext_force_mn < -200000 or self.ext_force_mn > 200000) return false;
        if (self.digital_in_mask < 0 or self.digital_in_mask > 65535) return false;
        return true;
    }
    pub fn encode(self: FlexivRobotStatesTelemetry, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.rdk_mode_code);
        writeI32Le(out, 8, self.fault_state_bit);
        writeI32Le(out, 12, self.joint_q_mrad);
        writeI32Le(out, 16, self.ext_force_mn);
        writeI32Le(out, 20, self.digital_in_mask);
        return 24;
    }
    pub fn decode(data: []const u8) ?FlexivRobotStatesTelemetry {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = FlexivRobotStatesTelemetry{
            .rdk_mode_code = readI32Le(data, 4),
            .fault_state_bit = readI32Le(data, 8),
            .joint_q_mrad = readI32Le(data, 12),
            .ext_force_mn = readI32Le(data, 16),
            .digital_in_mask = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const FlexivModeLifecycleClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) FlexivModeLifecycleClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn enableAndSetRdkModeIo(self: *FlexivModeLifecycleClient, cmd: FlexivOperationalModeCmd, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeqIo(seq, &wire, dst);
    }
    pub fn enableAndSetRdkMode(self: *FlexivModeLifecycleClient, cmd: FlexivOperationalModeCmd, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeq(seq, &wire, dst);
    }
};

pub const FlexivRtTorqueMotionClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) FlexivRtTorqueMotionClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn streamJointTorqueCommandIo(self: *FlexivRtTorqueMotionClient, cmd: FlexivRtJointTorqueCmd, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeqIo(seq, &wire, dst);
    }
    pub fn streamJointTorqueCommand(self: *FlexivRtTorqueMotionClient, cmd: FlexivRtJointTorqueCmd, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeq(seq, &wire, dst);
    }
};

pub const FlexivCartesianGripperClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) FlexivCartesianGripperClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn setCartesianStiffnessAndGripperIo(self: *FlexivCartesianGripperClient, cmd: FlexivCartesianImpedanceCmd, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeqIo(seq, &wire, dst);
    }
    pub fn setCartesianStiffnessAndGripper(self: *FlexivCartesianGripperClient, cmd: FlexivCartesianImpedanceCmd, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeq(seq, &wire, dst);
    }
};

pub const FlexivRobotStatesClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) FlexivRobotStatesClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn decodeRobotStatesAndDigitalIoIo(self: *FlexivRobotStatesClient, cmd: FlexivRobotStatesTelemetry, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitFeedbackSeqIo(seq, &wire, dst);
    }
    pub fn decodeRobotStatesAndDigitalIo(self: *FlexivRobotStatesClient, cmd: FlexivRobotStatesTelemetry, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitFeedbackSeq(seq, &wire, dst);
    }
};

const native_method_chunks = [_][]const u8{
    ",Gripper.getGripperStates,Gripper.grasp,Gripper.move,Gripper.stop,Model.getCoriolisForce,Model.getCoriolisMatrix,Model.getGravityForce,Model.getJacobian,Model.getJacobianDot,Model.getMassMatrix,Model.reload,Model.update,Robot.clearFault,Robot.connect,Robot.disconnect,Robot.enable,Robot.executePlan,Robot.executePrimitive,Robot.getGlobalVariables,Robot.getMode,Robot.getPlanInfo,Robot.getPlanNameList,Robot.getPrimitiveStates,Robot.info,Robot.isBusy,Robot.isConnected,Robot.isEnablingButtonPressed,Robot.isEstopReleased,Robot.isFault,Robot.isOperational,Robot.isRecoveryState,Robot.isStopped,Robot.pausePlan,Robot.readDigitalInput,Robot.resetCartesianStiffness,Robot.resetMaxContactWrench,Robot.resetNullSpacePosture,Robot.runAutoRecovery,Robot.sendCartesianMotionForce,Robot.sendJointPosition,Robot.setCartesianStiffness,Robot.setForceControlAxis,Robot.setForceControlFrame,Robot.setGlobalVariables,Robot.setMaxContactWrench,Robot.setMode,Robot.setNullSpacePosture,Robot.setPassiveForceControl,Robot.stop,Robot.switchTcp,Robot.writeDigitalOutput,getRobotStates,streamCartesianMotionForce,streamJointPosition,streamJointTorque,",
};
const native_group_chunks = [_][]const u8{
    ",flexiv_rdk,",
};
pub fn hasNativeMethod(name: []const u8) bool { return chunkContains(&native_method_chunks, name); }
pub fn hasNativeGroup(name: []const u8) bool { return chunkContains(&native_group_chunks, name); }
pub const native_group_count: usize = 1;
pub const mujoco_submit_bytes: usize = 288;
pub const mujoco_result_bytes: usize = 40;
pub const mujoco_status_out_of_range: u64 = 13;
pub const mujoco_model: []const u8 = "scene.xml";
pub const mujoco_joint: []const u8 = "joint1";
pub const mujoco_actuator: []const u8 = "joint1";
pub const mujoco_actuation: []const u8 = "actuator";
pub const mujoco_nq: usize = 7;
pub const mujoco_nv: usize = 7;
pub const mujoco_nu: usize = 7;
pub const mujoco_direct_steps: u32 = 128;
pub const mujoco_direct_pos_urad: i64 = 144024;

const mujoco_submit_template_288 = [288]u8{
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
};

pub fn mujocoAdmitTargetMrad(angle_mrad: i32) bool {
    return angle_mrad >= -1000 and angle_mrad <= 1000;
}

pub fn mujocoComputePdMilli(target_mrad: i32, qpos_mrad: i32, qvel_mrad_s: i32) i32 {
    const diff: i64 = @as(i64, target_mrad) - @as(i64, qpos_mrad);
    const num: i64 = 2000 * diff - 100 * @as(i64, qvel_mrad_s);
    const q: i64 = @divTrunc(num, 1000);
    if (q > 1000) return 1000;
    if (q < -1000) return -1000;
    return @intCast(q);
}

pub fn mujocoEncodeDriverSubmit(seq: u64, deadline_ns: u64, angle_mrad: i32, out: []u8) ?usize {
    if (out.len < 288 or !mujocoAdmitTargetMrad(angle_mrad)) return null;
    @memcpy(out[0..288], &mujoco_submit_template_288);
    std.mem.writeInt(u64, out[0..8], seq, .little);
    std.mem.writeInt(u64, out[8..16], deadline_ns, .little);
    std.mem.writeInt(u64, out[32..40], seq, .little);
    const abits: u64 = @bitCast(@as(f64, @floatFromInt(angle_mrad)) / 1000.0);
    std.mem.writeInt(u64, out[256..264], abits, .little);
    std.mem.writeInt(u64, out[280..288], deadline_ns, .little);
    return 288;
}

pub const MujocoDriverResult = struct {
    remote_status: u64,
    body_len: u64,
    echoed_seq: u64,
};

pub fn mujocoDecodeDriverResult(frame: []const u8) ?MujocoDriverResult {
    if (frame.len < 24) return null;
    return .{
        .remote_status = std.mem.readInt(u64, frame[0..8], .little),
        .body_len = std.mem.readInt(u64, frame[8..16], .little),
        .echoed_seq = std.mem.readInt(u64, frame[16..24], .little),
    };
}
