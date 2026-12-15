-- Complete Lua 5.4 robot interface, ObservationRecord, DriverEnvelope, and RobotClient for flexiv.
local obs = require("uwrosv2/platform/flexiv/observation")
local M = {}
M.EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.flexiv.v1"
M.DEFAULT_VERSION = 131328
M.DEFAULT_PROFILE_ID = 4005340290
M.HAS_PROFILE = true
M.HAS_RT = false
M.BIG_ENDIAN_CDR_FLAG = 1 << 32
M.RMW_BUFFER_FLAG = 1 << 33
M.PROFILE_COUNT = 38
M.WIRE_TYPE_COUNT = 80
M.OFFICIAL_RECORD_COUNT = 80
M.OFFICIAL_CONSTANT_COUNT = 34
M.ROUTE_COUNT = 4915
M.ROUTE_SAMPLE_COUNT = 16
M.FEEDBACK_ROUTE_COUNT = 977
M.COMMAND_ROUTE_COUNT = 3938
M.RT_OP_COUNT = 0
M.NATIVE_METHOD_COUNT = 55
M.OPERATIONS = {
    "flexiv.version", "flexiv.profile", "flexiv.wire.decode", "flexiv.wire.encode",
    "flexiv.feedback.submit", "flexiv.feedback.take", "flexiv.command.submit", "flexiv.command.result"
}
M.PROFILES = {
    PROFILE_FOXY_HEAD_0_9_0 = 1266375369,
    PROFILE_FOXY_0_6_0 = 1190304571,
    PROFILE_FOXY_0_6_1 = 1173526952,
    PROFILE_FOXY_0_7_0 = 1612016852,
    PROFILE_FOXY_0_8_0 = 3464912213,
    PROFILE_FOXY_0_9_0 = 3886624494,
    PROFILE_HUMBLE_V1_HEAD_1_9_4 = 1920793017,
    PROFILE_HUMBLE_0_10_0 = 2516920271,
    PROFILE_HUMBLE_0_8_0 = 1324895238,
    PROFILE_HUMBLE_0_9_1 = 3570721210,
    PROFILE_HUMBLE_1_4_0 = 1633839325,
    PROFILE_HUMBLE_1_5_0 = 1508325206,
    PROFILE_HUMBLE_1_5_1 = 1525102825,
    PROFILE_HUMBLE_1_6_0 = 3066256519,
    PROFILE_HUMBLE_1_7_0 = 2956307872,
    PROFILE_HUMBLE_1_8_0 = 353748297,
    PROFILE_HUMBLE_1_9_0 = 775460578,
    PROFILE_HUMBLE_1_9_1 = 792238197,
    PROFILE_HUMBLE_1_9_3 = 758682959,
    PROFILE_HUMBLE_1_9_4 = 708350102,
    PROFILE_HUMBLE_2_0_0 = 3154917560,
    PROFILE_HUMBLE_2_1_0 = 585670047,
    PROFILE_JAZZY_V1_HEAD_1_9_4 = 2661580080,
    PROFILE_JAZZY_1_8_0 = 3577699592,
    PROFILE_JAZZY_1_9_0 = 998109487,
    PROFILE_JAZZY_1_9_1 = 981331868,
    PROFILE_JAZZY_1_9_3 = 1014887106,
    PROFILE_JAZZY_1_9_4 = 930999011,
    PROFILE_JAZZY_2_0_0 = 1436092777,
    PROFILE_JAZZY_2_1_0 = 4005340290,
    PROFILE_LYRICAL_V1_HEAD_1_9_4 = 84290,
    PROFILE_LYRICAL_1_9_4 = 373838385,
    PROFILE_MAIN_HEAD_0_10_0 = 284276998,
    PROFILE_NOETIC_0_10_0 = 3574946932,
    PROFILE_NOETIC_0_6_1 = 1762553342,
    PROFILE_NOETIC_0_7_0 = 53611178,
    PROFILE_NOETIC_0_8_0 = 2634148287,
    PROFILE_NOETIC_0_9_0 = 3055860568,
}
M.WIRE_TYPES = {
    WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = 120001644,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = 190631043,
    WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_SENDGOAL_RESPONSE = 197772519,
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE = 233314272,
    WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_FEEDBACKMESSAGE = 278190254,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489,
    WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND = 386927652,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED = 400168000,
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL = 406361709,
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE = 444847766,
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE = 504552599,
    WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GETRESULT_REQUEST = 584285883,
    WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_SENDGOAL_REQUEST = 619031929,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = 674125851,
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = 856739846,
    WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_RESULT = 946705105,
    WIRE_TYPE_FLEXIV_RDK_SRV_INVOKE_REQUEST = 953873090,
    WIRE_TYPE_FLEXIV_RDK_MSG_JOINTTORQUECOMMAND = 962767339,
    WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = 1082430533,
    WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = 1127843338,
    WIRE_TYPE_FLEXIV_RDK_MSG_ROBOTSTATE = 1358283133,
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = 1385888647,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = 1403995258,
    WIRE_TYPE_FLEXIV_MSGS_MSG_ROBOTSTATES = 1457557399,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = 1468727807,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = 1571244019,
    WIRE_TYPE_FLEXIV_RDK_MSG_CARTESIANCOMMAND = 1733319775,
    WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GETRESULT_RESPONSE = 1788634425,
    WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GETRESULT_REQUEST = 1797818901,
    WIRE_TYPE_FLEXIV_RDK_MSG_JOINTPOSITIONCOMMANDS = 1860562381,
    WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_RESULT = 1896446479,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = 2062206021,
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = 2076999440,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = 2078656193,
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT = 2159287147,
    WIRE_TYPE_FLEXIV_RDK_MSG_ROBOTSTATES = 2162092298,
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST = 2164356777,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = 2170580265,
    WIRE_TYPE_FLEXIV_MSGS_MSG_MODE = 2190926896,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH = 2294980202,
    WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_FEEDBACKMESSAGE = 2338475580,
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK = 2443909577,
    WIRE_TYPE_FLEXIV_RDK_MSG_JOINTPOSITIONCOMMAND = 2454548332,
    WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST = 2478991880,
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST = 2481692989,
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE = 2612483939,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = 2709551861,
    WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GETRESULT_RESPONSE = 2710083051,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210,
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673,
    WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_SENDGOAL_RESPONSE = 2792403301,
    WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE = 2793640100,
    WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GOAL = 2814043129,
    WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED = 2848275800,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED = 2868157576,
    WIRE_TYPE_STD_MSGS_MSG_BOOL = 2889004680,
    WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_FEEDBACK = 2896592893,
    WIRE_TYPE_FLEXIV_MSGS_MSG_JOINTPOSVEL = 2917857312,
    WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = 2975255862,
    WIRE_TYPE_FLEXIV_MSGS_MSG_DIGITAL = 3018271517,
    WIRE_TYPE_FLEXIV_RDK_SRV_INVOKE_RESPONSE = 3423280686,
    WIRE_TYPE_FLEXIV_RDK_MSG_CARTESIANCOMMANDS = 3481344324,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = 3490289368,
    WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GOAL = 3495628699,
    WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE = 3505427558,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987,
    WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = 3610239674,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = 3637406015,
    WIRE_TYPE_FLEXIV_MSGS_MSG_GPIOSTATES = 3644633318,
    WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = 3690838273,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = 3732943991,
    WIRE_TYPE_FLEXIV_RDK_MSG_JOINTTORQUECOMMANDS = 3998284360,
    WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = 4013926049,
    WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_FEEDBACK = 4103074159,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = 4103457345,
    WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_SENDGOAL_REQUEST = 4120596831,
    WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST = 4123542794,
}
M.OFFICIAL_CONSTANTS = {
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED = 6,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED = 1,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED = 5,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING = 3,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING = 2,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED = 4,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN = 0,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED = 3,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE = 0,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED = 1,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID = 2,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED = -5,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL = -1,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS = -2,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP = -3,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED = -4,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL = 0,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION = 5,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION = 4,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS = 1,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS = 2,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS = 3,
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_IDLE = 0,
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_CARTESIAN_MOTION_FORCE = 9,
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_JOINT_IMPEDANCE = 3,
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_JOINT_POSITION = 5,
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_PLAN_EXECUTION = 6,
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_PRIMITIVE_EXECUTION = 7,
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_SUPER_PRIMITIVE = 10,
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_CARTESIAN_MOTION_FORCE = 8,
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_IMPEDANCE = 2,
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_POSITION = 4,
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_TORQUE = 1,
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_UNKNOWN = -1,
}
M.OFFICIAL_RECORDS = {
    "action_msgs/msg/GoalInfo", "action_msgs/msg/GoalStatus", "action_msgs/msg/GoalStatusArray", "action_msgs/srv/CancelGoal_Request",
    "action_msgs/srv/CancelGoal_Response", "builtin_interfaces/msg/Duration", "builtin_interfaces/msg/Time", "control_msgs/action/FollowJointTrajectory_Feedback",
    "control_msgs/action/FollowJointTrajectory_FeedbackMessage", "control_msgs/action/FollowJointTrajectory_GetResult_Request", "control_msgs/action/FollowJointTrajectory_GetResult_Response", "control_msgs/action/FollowJointTrajectory_Goal",
    "control_msgs/action/FollowJointTrajectory_Result", "control_msgs/action/FollowJointTrajectory_SendGoal_Request", "control_msgs/action/FollowJointTrajectory_SendGoal_Response", "control_msgs/action/GripperCommand_Feedback",
    "control_msgs/action/GripperCommand_FeedbackMessage", "control_msgs/action/GripperCommand_GetResult_Request", "control_msgs/action/GripperCommand_GetResult_Response", "control_msgs/action/GripperCommand_Goal",
    "control_msgs/action/GripperCommand_Result", "control_msgs/action/GripperCommand_SendGoal_Request", "control_msgs/action/GripperCommand_SendGoal_Response", "control_msgs/msg/GripperCommand",
    "control_msgs/msg/JointComponentTolerance", "control_msgs/msg/JointTolerance", "control_msgs/msg/JointTrajectoryControllerState", "control_msgs/srv/QueryTrajectoryState_Request",
    "control_msgs/srv/QueryTrajectoryState_Response", "flexiv_msgs/action/Grasp_Feedback", "flexiv_msgs/action/Grasp_FeedbackMessage", "flexiv_msgs/action/Grasp_GetResult_Request",
    "flexiv_msgs/action/Grasp_GetResult_Response", "flexiv_msgs/action/Grasp_Goal", "flexiv_msgs/action/Grasp_Result", "flexiv_msgs/action/Grasp_SendGoal_Request",
    "flexiv_msgs/action/Grasp_SendGoal_Response", "flexiv_msgs/action/Move_Feedback", "flexiv_msgs/action/Move_FeedbackMessage", "flexiv_msgs/action/Move_GetResult_Request",
    "flexiv_msgs/action/Move_GetResult_Response", "flexiv_msgs/action/Move_Goal", "flexiv_msgs/action/Move_Result", "flexiv_msgs/action/Move_SendGoal_Request",
    "flexiv_msgs/action/Move_SendGoal_Response", "flexiv_msgs/msg/Digital", "flexiv_msgs/msg/GPIOStates", "flexiv_msgs/msg/JointPosVel",
    "flexiv_msgs/msg/Mode", "flexiv_msgs/msg/RobotStates", "flexiv_rdk/msg/CartesianCommand", "flexiv_rdk/msg/CartesianCommands",
    "flexiv_rdk/msg/JointPositionCommand", "flexiv_rdk/msg/JointPositionCommands", "flexiv_rdk/msg/JointTorqueCommand", "flexiv_rdk/msg/JointTorqueCommands",
    "flexiv_rdk/msg/RobotState", "flexiv_rdk/msg/RobotStates", "flexiv_rdk/srv/Invoke_Request", "flexiv_rdk/srv/Invoke_Response",
    "geometry_msgs/msg/Point", "geometry_msgs/msg/Pose", "geometry_msgs/msg/PoseStamped", "geometry_msgs/msg/Quaternion",
    "geometry_msgs/msg/Transform", "geometry_msgs/msg/Twist", "geometry_msgs/msg/TwistStamped", "geometry_msgs/msg/Vector3",
    "geometry_msgs/msg/Wrench", "geometry_msgs/msg/WrenchStamped", "sensor_msgs/msg/JointState", "std_msgs/msg/Bool",
    "std_msgs/msg/Header", "std_srvs/srv/Trigger_Request", "std_srvs/srv/Trigger_Response", "trajectory_msgs/msg/JointTrajectory",
    "trajectory_msgs/msg/JointTrajectoryPoint", "trajectory_msgs/msg/MultiDOFJointTrajectory", "trajectory_msgs/msg/MultiDOFJointTrajectoryPoint", "unique_identifier_msgs/msg/UUID"
}
M.ROUTES = {
    "/dynamic_joint_states", "/external_wrench_in_base_broadcaster/external_wrench_in_base", "/external_wrench_in_tcp_broadcaster/external_wrench_in_tcp", "/force_torque_sensor_broadcaster/wrench",
    "/joint_states", "/rdk/getRobotStates", "/rizon_arm_controller/follow_joint_trajectory/_action/get_result", "/rizon_arm_controller/follow_joint_trajectory/_action/get_result",
    "/rizon_arm_controller/follow_joint_trajectory/_action/get_result", "/rizon_arm_controller/follow_joint_trajectory/_action/get_result", "/rizon_arm_controller/follow_joint_trajectory/_action/get_result", "/rdk/Gripper/getGripperStates",
    "/rdk/Gripper/grasp", "/rdk/Gripper/move", "/rdk/Gripper/stop", "/rdk/Model/getCoriolisForce"
}
M.RT_OPERATIONS = {
}
local REC_SET = {}; for _, v in ipairs(M.OFFICIAL_RECORDS) do REC_SET[v] = true end
local RTE_SET = {}; for _, v in ipairs(M.ROUTES) do RTE_SET[v] = true end
local ROUTE_ROLES = {
    ["/dynamic_joint_states"] = 'feedback',
    ["/external_wrench_in_base_broadcaster/external_wrench_in_base"] = 'feedback',
    ["/external_wrench_in_tcp_broadcaster/external_wrench_in_tcp"] = 'feedback',
    ["/force_torque_sensor_broadcaster/wrench"] = 'feedback',
    ["/joint_states"] = 'feedback',
    ["/rdk/getRobotStates"] = 'feedback',
    ["/rizon_arm_controller/follow_joint_trajectory/_action/get_result"] = 'command',
    ["/rdk/Gripper/getGripperStates"] = 'command',
    ["/rdk/Gripper/grasp"] = 'command',
    ["/rdk/Gripper/move"] = 'command',
    ["/rdk/Gripper/stop"] = 'command',
    ["/rdk/Model/getCoriolisForce"] = 'command',
}
local function _is_fin_int(v) return type(v) == 'number' and v == v and v ~= math.huge and v ~= -math.huge and math.floor(v) == v end
local function _is_u64_val(v) return _is_fin_int(v) and v >= 0 and ((math.type and math.type(v) == 'integer') or v <= 9007199254740991) end
local function _is_byte_tbl(t, n) if type(t) ~= 'table' or #t < n then return false end for i = 1, n do local x = t[i]; if not _is_fin_int(x) or x < 0 or x > 255 then return false end end return true end
function M.has_official_record(name) return type(name) == 'string' and REC_SET[name] == true end
function M.has_route(endpoint) return type(endpoint) == 'string' and RTE_SET[endpoint] == true end
function M.route_role(endpoint) if type(endpoint) ~= 'string' then return nil end return ROUTE_ROLES[endpoint] end
function M.rt_op_name(type_id) if not _is_fin_int(type_id) then return nil end return M.RT_OPERATIONS[type_id] end
function M.agp_page_count(total_len, page_cap)
    if not _is_u64_val(total_len) or total_len <= 0 or not _is_fin_int(page_cap) or page_cap <= 0 or page_cap > 4294967295 then return 0 end
    local tl, pc = math.tointeger and math.tointeger(total_len), math.tointeger and math.tointeger(page_cap)
    if tl and pc then return ((tl - 1) // pc) + 1 end
    return math.floor((total_len - 1) / page_cap) + 1
end
function M.agp_encode_page(flags, total_len, page_offset, payload)
    if not _is_fin_int(flags) or flags < 0 or flags > 4294967295 then return nil end
    if not _is_u64_val(total_len) or not _is_fin_int(page_offset) or page_offset < 0 or page_offset > 4294967295 then return nil end
    if payload ~= nil and not _is_byte_tbl(payload, #payload) then return nil end
    local pay = payload or {}
    local plen = #pay
    if plen > 4294967295 or page_offset + plen > total_len then return nil end
    local out = {0x41, 0x47, 0x50, 0x01}
    local f = flags; for i = 1, 4 do local b = f % 256; out[4 + i] = b; f = math.floor((f - b) / 256) end
    local tl = total_len; for i = 1, 8 do local b = tl % 256; out[8 + i] = b; tl = math.floor((tl - b) / 256) end
    local o = page_offset; for i = 1, 4 do local b = o % 256; out[16 + i] = b; o = math.floor((o - b) / 256) end
    local pl = plen; for i = 1, 4 do local b = pl % 256; out[20 + i] = b; pl = math.floor((pl - b) / 256) end
    for i = 1, plen do out[24 + i] = pay[i] end
    return out
end
function M.agp_decode_page(frame)
    if not _is_byte_tbl(frame, 24) or not _is_byte_tbl(frame, #frame) or frame[1] ~= 0x41 or frame[2] ~= 0x47 or frame[3] ~= 0x50 or frame[4] ~= 0x01 then return nil end
    local function u32(base)
        local s, m = 0, 1
        for i = 0, 3 do s = s + frame[base + i] * m; m = m * 256 end
        return s
    end
    local fl, off, pl = u32(5), u32(17), u32(21)
    local tl, m = 0, 1
    for i = 0, 7 do tl = tl + frame[9 + i] * m; m = m * 256 end
    if (24 + pl) ~= #frame or (off + pl) > tl then return nil end
    local pay = {}
    for i = 25, #frame do pay[i - 24] = frame[i] end
    return { flags = fl, total_len = tl, page_offset = off, page_len = pl, payload = pay }
end
M.SAMPLE_FRAME = { 0, 1, 0, 0, 6, 1 }

local function copy_array(arr)
    local t = {}
    for i = 1, #arr do t[i] = arr[i] end
    return t
end

local RECORD_FIELDS = {
    { name = "pin", num = 0, idx = 0, off = 5, w = 1, big = false, sample = { 6 } },
    { name = "state", num = 1, idx = 0, off = 6, w = 1, big = false, sample = { 1 } },
}

function M.sample_observation()
    local rec = {}
    for _, f in ipairs(RECORD_FIELDS) do
        rec[f.name] = copy_array(f.sample)
    end
    return rec
end

function M.decode_observation(data)
    if type(data) ~= 'table' then return nil end
    local rec = { _wire = copy_array(data), _positions = {} }
    for _, f in ipairs(RECORD_FIELDS) do
        local loc = {}
        local b = obs.project_bytes(data, #data, 1, f.num, f.idx, loc)
        if not b then return nil end
        rec[f.name] = b
        rec._positions[f.name] = loc
    end
    return rec
end

function M.encode_observation(rec)
    if type(rec) ~= 'table' then return nil end
    local out = copy_array(rec._wire or M.SAMPLE_FRAME)
    for _, f in ipairs(RECORD_FIELDS) do
        local val = rec[f.name]
        local loc = rec._positions and rec._positions[f.name] or f
        if type(val) ~= 'table' or #val ~= f.w then return nil end
        for k = 1, f.w do
            local src_idx = loc.big and (f.w - k + 1) or k
            out[loc.off + k - 1] = val[src_idx] & 0xff
        end
    end
    return out
end

function M.encode_command_envelope(seq, payload)
    if not _is_u64_val(seq) then return nil end
    if payload ~= nil and not _is_byte_tbl(payload, #payload) then return nil end
    local out = {}
    local s = seq
    for i = 1, 8 do
        local b = s % 256
        out[i] = b
        s = math.floor((s - b) / 256)
    end
    if payload then
        for i = 1, #payload do out[8 + i] = payload[i] end
    end
    return out
end

function M.decode_feedback_envelope(frame)
    if not _is_byte_tbl(frame, 8) or not _is_byte_tbl(frame, #frame) then return nil, nil end
    local seq, p = 0, 1
    for i = 1, 8 do
        seq = seq + frame[i] * p
        p = p * 256
    end
    local payload = {}
    for i = 9, #frame do payload[i - 8] = frame[i] end
    return seq, payload
end

function M.new_client(memory_index, capability, transport)
    local self = {
        memory_index = memory_index or 0,
        capability = capability or 0,
        transport = transport,
    }
    function self:version()
        if self.transport then return self.transport("flexiv.version") end
        return M.DEFAULT_VERSION
    end
    function self:profile()
        if not M.HAS_PROFILE then return 0 end
        if self.transport then return self.transport("flexiv.profile") end
        return M.DEFAULT_PROFILE_ID
    end
    function self:encode_wire(type_id, payload, big_endian)
        if self.transport then
            local sel = type_id | (big_endian and M.BIG_ENDIAN_CDR_FLAG or 0)
            return self.transport("flexiv.wire.encode", sel, self.memory_index, payload)
        end
        return 0, copy_array(payload)
    end
    function self:decode_wire(type_id, wire, rmw_buffer)
        if self.transport then
            local sel = type_id | (rmw_buffer and M.RMW_BUFFER_FLAG or 0)
            return self.transport("flexiv.wire.decode", sel, self.memory_index, wire)
        end
        return 0, copy_array(wire)
    end
    function self:feedback_submit(req)
        if self.transport then return self.transport("flexiv.feedback.submit", self.capability, self.memory_index, req) end
        return 0, copy_array(req)
    end
    function self:feedback_take(req)
        if self.transport then return self.transport("flexiv.feedback.take", self.capability, self.memory_index, req) end
        return 0, {}
    end
    function self:command_submit(req)
        if self.transport then return self.transport("flexiv.command.submit", self.capability, self.memory_index, req) end
        return 0, copy_array(req)
    end
    function self:command_result(req)
        if self.transport then return self.transport("flexiv.command.result", self.capability, self.memory_index, req) end
        return 0, {}
    end
    function self:submit_command_seq(seq, payload)
        local env = M.encode_command_envelope(seq, payload)
        if not env then return 22, {} end
        return self:command_submit(env)
    end
    function self:submit_feedback_seq(seq, payload)
        local env = M.encode_command_envelope(seq, payload)
        if not env then return 22, {} end
        return self:feedback_submit(env)
    end
    function self:encode_observation_wire(rec, type_id, big_endian)
        local raw = M.encode_observation(rec)
        if not raw then return 22, {} end
        return self:encode_wire(type_id or 0, raw, big_endian)
    end
    function self:decode_observation(data) return M.decode_observation(data) end
    function self:encode_observation(rec) return M.encode_observation(rec) end
    return self
end

M.DOMAIN_DOF = 7
M.DOMAIN_CONTROL_HZ = 1000
M.DOMAIN_ENUMS = {
    FLEXIV_MODE_IDLE = 0,
    FLEXIV_MODE_RT_JOINT_POSITION = 1,
    FLEXIV_MODE_RT_JOINT_TORQUE = 2,
    FLEXIV_MODE_NRT_CARTESIAN = 4,
    FLEXIV_MODE_NRT_PLAN_EXEC = 5,
    FLEXIV_GRIPPER_MOVE = 1,
    FLEXIV_GRIPPER_GRASP = 2,
    FLEXIV_FAULT_NONE = 0,
}
local function read_i32_le(b, off)
    local u = (b[off] or 0) + ((b[off + 1] or 0) * 256) + ((b[off + 2] or 0) * 65536) + ((b[off + 3] or 0) * 16777216)
    if u >= 2147483648 then return u - 4294967296 end
    return u
end
local function push_i32_le(out, v)
    local u = v < 0 and (v + 4294967296) or v
    for i = 0, 3 do out[#out + 1] = math.floor(u / (256 ^ i)) % 256 end
end
local function is_finite_int(v)
    return type(v) == 'number' and v == v and v ~= math.huge and v ~= -math.huge and math.floor(v) == v
end
local function is_int_in(v, lo, hi)
    return is_finite_int(v) and v >= lo and v <= hi
end
local function is_u64_num(v)
    return is_finite_int(v) and v >= 0 and ((math.type and math.type(v) == 'integer') or v <= 9007199254740991)
end
local function is_bytes_min(b, n)
    if type(b) ~= 'table' or #b < n then return false end
    for i = 1, n do if not is_int_in(b[i], 0, 255) then return false end end
    return true
end
local function is_bytes24(b)
    return type(b) == 'table' and #b == 24 and is_bytes_min(b, 24)
end
function M.flexiv_operational_mode_cmd_sample()
    return { rdk_mode_code = 2, enable_drive_bit = 1, clear_fault_bit = 1, plan_index_id = 0, watchdog_ms = 100 }
end
function M.flexiv_operational_mode_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.rdk_mode_code, 0, 7) then return false end
    if not is_int_in(r.enable_drive_bit, 0, 1) then return false end
    if not is_int_in(r.clear_fault_bit, 0, 1) then return false end
    if not is_int_in(r.plan_index_id, 0, 255) then return false end
    if not is_int_in(r.watchdog_ms, 1, 2000) then return false end
    return true
end
function M.flexiv_operational_mode_cmd_encode(r)
    if not M.flexiv_operational_mode_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464994817)
    push_i32_le(out, r.rdk_mode_code)
    push_i32_le(out, r.enable_drive_bit)
    push_i32_le(out, r.clear_fault_bit)
    push_i32_le(out, r.plan_index_id)
    push_i32_le(out, r.watchdog_ms)
    return out
end
function M.flexiv_operational_mode_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464994817 then return nil end
    local r = { rdk_mode_code = read_i32_le(b, 5), enable_drive_bit = read_i32_le(b, 9), clear_fault_bit = read_i32_le(b, 13), plan_index_id = read_i32_le(b, 17), watchdog_ms = read_i32_le(b, 21) }
    if M.flexiv_operational_mode_cmd_validate(r) then return r end
    return nil
end
M.FlexivOperationalModeCmd = { sample = M.flexiv_operational_mode_cmd_sample, validate = M.flexiv_operational_mode_cmd_validate, encode = M.flexiv_operational_mode_cmd_encode, decode = M.flexiv_operational_mode_cmd_decode }
function M.flexiv_rt_joint_torque_cmd_sample()
    return { control_mode_code = 2, axis_index = 3, pos_q_mrad = 400, torque_mnm = 6500, max_vel_mrad_s = 1500 }
end
function M.flexiv_rt_joint_torque_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.control_mode_code, 1, 3) then return false end
    if not is_int_in(r.axis_index, 0, 6) then return false end
    if not is_int_in(r.pos_q_mrad, -3142, 3142) then return false end
    if not is_int_in(r.torque_mnm, -120000, 120000) then return false end
    if not is_int_in(r.max_vel_mrad_s, 50, 4000) then return false end
    return true
end
function M.flexiv_rt_joint_torque_cmd_encode(r)
    if not M.flexiv_rt_joint_torque_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464994818)
    push_i32_le(out, r.control_mode_code)
    push_i32_le(out, r.axis_index)
    push_i32_le(out, r.pos_q_mrad)
    push_i32_le(out, r.torque_mnm)
    push_i32_le(out, r.max_vel_mrad_s)
    return out
end
function M.flexiv_rt_joint_torque_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464994818 then return nil end
    local r = { control_mode_code = read_i32_le(b, 5), axis_index = read_i32_le(b, 9), pos_q_mrad = read_i32_le(b, 13), torque_mnm = read_i32_le(b, 17), max_vel_mrad_s = read_i32_le(b, 21) }
    if M.flexiv_rt_joint_torque_cmd_validate(r) then return r end
    return nil
end
M.FlexivRtJointTorqueCmd = { sample = M.flexiv_rt_joint_torque_cmd_sample, validate = M.flexiv_rt_joint_torque_cmd_validate, encode = M.flexiv_rt_joint_torque_cmd_encode, decode = M.flexiv_rt_joint_torque_cmd_decode }
function M.flexiv_cartesian_impedance_cmd_sample()
    return { gripper_op_code = 2, width_um = 42000, force_limit_mn = 25000, trans_stiff_n_m = 2500, do_port_mask = 1 }
end
function M.flexiv_cartesian_impedance_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.gripper_op_code, 0, 3) then return false end
    if not is_int_in(r.width_um, 0, 100000) then return false end
    if not is_int_in(r.force_limit_mn, 1000, 60000) then return false end
    if not is_int_in(r.trans_stiff_n_m, 100, 10000) then return false end
    if not is_int_in(r.do_port_mask, 0, 65535) then return false end
    return true
end
function M.flexiv_cartesian_impedance_cmd_encode(r)
    if not M.flexiv_cartesian_impedance_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464994819)
    push_i32_le(out, r.gripper_op_code)
    push_i32_le(out, r.width_um)
    push_i32_le(out, r.force_limit_mn)
    push_i32_le(out, r.trans_stiff_n_m)
    push_i32_le(out, r.do_port_mask)
    return out
end
function M.flexiv_cartesian_impedance_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464994819 then return nil end
    local r = { gripper_op_code = read_i32_le(b, 5), width_um = read_i32_le(b, 9), force_limit_mn = read_i32_le(b, 13), trans_stiff_n_m = read_i32_le(b, 17), do_port_mask = read_i32_le(b, 21) }
    if M.flexiv_cartesian_impedance_cmd_validate(r) then return r end
    return nil
end
M.FlexivCartesianImpedanceCmd = { sample = M.flexiv_cartesian_impedance_cmd_sample, validate = M.flexiv_cartesian_impedance_cmd_validate, encode = M.flexiv_cartesian_impedance_cmd_encode, decode = M.flexiv_cartesian_impedance_cmd_decode }
function M.flexiv_robot_states_telemetry_sample()
    return { rdk_mode_code = 2, fault_state_bit = 0, joint_q_mrad = 398, ext_force_mn = 1250, digital_in_mask = 5 }
end
function M.flexiv_robot_states_telemetry_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.rdk_mode_code, 0, 7) then return false end
    if not is_int_in(r.fault_state_bit, 0, 1) then return false end
    if not is_int_in(r.joint_q_mrad, -3142, 3142) then return false end
    if not is_int_in(r.ext_force_mn, -200000, 200000) then return false end
    if not is_int_in(r.digital_in_mask, 0, 65535) then return false end
    return true
end
function M.flexiv_robot_states_telemetry_encode(r)
    if not M.flexiv_robot_states_telemetry_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464994820)
    push_i32_le(out, r.rdk_mode_code)
    push_i32_le(out, r.fault_state_bit)
    push_i32_le(out, r.joint_q_mrad)
    push_i32_le(out, r.ext_force_mn)
    push_i32_le(out, r.digital_in_mask)
    return out
end
function M.flexiv_robot_states_telemetry_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464994820 then return nil end
    local r = { rdk_mode_code = read_i32_le(b, 5), fault_state_bit = read_i32_le(b, 9), joint_q_mrad = read_i32_le(b, 13), ext_force_mn = read_i32_le(b, 17), digital_in_mask = read_i32_le(b, 21) }
    if M.flexiv_robot_states_telemetry_validate(r) then return r end
    return nil
end
M.FlexivRobotStatesTelemetry = { sample = M.flexiv_robot_states_telemetry_sample, validate = M.flexiv_robot_states_telemetry_validate, encode = M.flexiv_robot_states_telemetry_encode, decode = M.flexiv_robot_states_telemetry_decode }
function M.new_flexiv_mode_lifecycle_client(client)
    local s = { client = client, next_seq = 1 }
    function s:enable_and_set_rdk_mode(cmd)
        local wire = M.flexiv_operational_mode_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.FlexivModeLifecycleClient = M.new_flexiv_mode_lifecycle_client
function M.new_flexiv_rt_torque_motion_client(client)
    local s = { client = client, next_seq = 1 }
    function s:stream_joint_torque_command(cmd)
        local wire = M.flexiv_rt_joint_torque_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.FlexivRtTorqueMotionClient = M.new_flexiv_rt_torque_motion_client
function M.new_flexiv_cartesian_gripper_client(client)
    local s = { client = client, next_seq = 1 }
    function s:set_cartesian_stiffness_and_gripper(cmd)
        local wire = M.flexiv_cartesian_impedance_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.FlexivCartesianGripperClient = M.new_flexiv_cartesian_gripper_client
function M.new_flexiv_robot_states_client(client)
    local s = { client = client, next_seq = 1 }
    function s:decode_robot_states_and_digital_io(cmd)
        local wire = M.flexiv_robot_states_telemetry_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_feedback_seq(seq, wire)
    end
    return s
end
M.FlexivRobotStatesClient = M.new_flexiv_robot_states_client
M.MUJOCO_SUBMIT_BYTES = 288
M.MUJOCO_RESULT_BYTES = 40
M.MUJOCO_STATUS_OUT_OF_RANGE = 13
M.MUJOCO_NQ = 7
M.MUJOCO_NV = 7
M.MUJOCO_NU = 7
M.MUJOCO_DIRECT_STEPS = 128
local _NATIVE_METHOD_CHUNKS = {
    ',Gripper.getGripperStates,Gripper.grasp,Gripper.move,Gripper.stop,Model.getCoriolisForce,Model.getCoriolisMatrix,Model.getGravityForce,Model.getJacobian,Model.getJacobianDot,Model.getMassMatrix,Model.reload,Model.update,Robot.clearFault,Robot.connect,Robot.disconnect,Robot.enable,Robot.executePlan,Robot.executePrimitive,Robot.getGlobalVariables,Robot.getMode,Robot.getPlanInfo,Robot.getPlanNameList,Robot.getPrimitiveStates,Robot.info,Robot.isBusy,Robot.isConnected,Robot.isEnablingButtonPressed,Robot.isEstopReleased,Robot.isFault,Robot.isOperational,Robot.isRecoveryState,Robot.isStopped,Robot.pausePlan,Robot.readDigitalInput,Robot.resetCartesianStiffness,Robot.resetMaxContactWrench,Robot.resetNullSpacePosture,Robot.runAutoRecovery,Robot.sendCartesianMotionForce,Robot.sendJointPosition,Robot.setCartesianStiffness,Robot.setForceControlAxis,Robot.setForceControlFrame,Robot.setGlobalVariables,Robot.setMaxContactWrench,Robot.setMode,Robot.setNullSpacePosture,Robot.setPassiveForceControl,Robot.stop,Robot.switchTcp,Robot.writeDigitalOutput,getRobotStates,streamCartesianMotionForce,streamJointPosition,streamJointTorque,',
}
local _NATIVE_GROUP_CHUNKS = {
    ',flexiv_rdk,',
}
function M.has_native_method(name)
    if type(name) ~= 'string' or #name == 0 or string.find(name, ',', 1, true) ~= nil then return false end
    local needle = ',' .. name .. ','
    for i = 1, #_NATIVE_METHOD_CHUNKS do
        if string.find(_NATIVE_METHOD_CHUNKS[i], needle, 1, true) ~= nil then return true end
    end
    return false
end
function M.has_native_group(name)
    if type(name) ~= 'string' or #name == 0 or string.find(name, ',', 1, true) ~= nil then return false end
    local needle = ',' .. name .. ','
    for i = 1, #_NATIVE_GROUP_CHUNKS do
        if string.find(_NATIVE_GROUP_CHUNKS[i], needle, 1, true) ~= nil then return true end
    end
    return false
end
local _MUJOCO_SUBMIT_TEMPLATE_288 = {
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    8, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    1, 0, 0, 0, 0, 0, 0, 0, 19, 0, 0, 0, 0, 0, 0, 0,
    115, 105, 109, 117, 108, 97, 116, 105, 111, 110, 46, 112, 111, 115, 105, 116,
    105, 111, 110, 32, 0, 0, 0, 0, 0, 0, 0, 36, 174, 149, 136, 66,
    81, 32, 232, 249, 128, 106, 124, 177, 103, 119, 153, 177, 76, 231, 217, 21,
    232, 47, 195, 59, 126, 246, 177, 105, 126, 188, 196, 25, 0, 0, 0, 0,
    0, 0, 0, 115, 105, 109, 117, 108, 97, 116, 105, 111, 110, 46, 114, 97,
    100, 105, 97, 110, 46, 108, 111, 103, 105, 99, 97, 108, 32, 0, 0, 0,
    0, 0, 0, 0, 221, 100, 142, 193, 224, 11, 176, 172, 99, 68, 14, 33,
    34, 201, 227, 220, 155, 233, 230, 53, 255, 59, 178, 247, 124, 138, 69, 58,
    32, 4, 170, 36, 16, 0, 0, 0, 0, 0, 0, 0, 115, 105, 109, 117,
    108, 97, 116, 105, 111, 110, 46, 106, 111, 105, 110, 116, 4, 0, 0, 0,
    0, 0, 0, 0, 108, 101, 54, 52, 8, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
}
local function wros_write_u64_le_1(out, off1, v)
    local cur = v
    for i = 0, 7 do
        local b = cur % 256
        out[off1 + i] = b
        cur = math.floor((cur - b) / 256)
    end
end
local function wros_read_u64_le_1(b, off1)
    local r = 0
    local p = 1
    for i = 0, 7 do
        r = r + (b[off1 + i] or 0) * p
        p = p * 256
    end
    return r
end
local function wros_mrad_f64_le_bytes(angle_mrad)
    if angle_mrad == 0 then return {0, 0, 0, 0, 0, 0, 0, 0} end
    local sign = angle_mrad < 0 and 1 or 0
    local n = angle_mrad < 0 and -angle_mrad or angle_mrad
    local d = 1000
    local e = 0
    while n >= d * 2 do d = d * 2; e = e + 1 end
    while n < d do n = n * 2; e = e - 1 end
    n = n - d
    local hi20 = 0
    for _i = 1, 20 do n = n * 2; hi20 = hi20 * 2; if n >= d then hi20 = hi20 + 1; n = n - d end end
    local mid16 = 0
    for _i = 1, 16 do n = n * 2; mid16 = mid16 * 2; if n >= d then mid16 = mid16 + 1; n = n - d end end
    local lo16 = 0
    for _i = 1, 16 do n = n * 2; lo16 = lo16 * 2; if n >= d then lo16 = lo16 + 1; n = n - d end end
    if n * 2 > d or (n * 2 == d and (lo16 % 2) == 1) then
        lo16 = lo16 + 1
        if lo16 == 65536 then
            lo16 = 0; mid16 = mid16 + 1
            if mid16 == 65536 then mid16 = 0; hi20 = hi20 + 1; if hi20 == 1048576 then hi20 = 0; e = e + 1 end end
        end
    end
    local hi20_hi4 = math.floor(hi20 / 65536)
    local b45 = hi20 % 65536
    local b67 = (sign * 2048 + (e + 1023)) * 16 + hi20_hi4
    return { lo16 % 256, math.floor(lo16 / 256) % 256, mid16 % 256, math.floor(mid16 / 256) % 256, b45 % 256, math.floor(b45 / 256) % 256, b67 % 256, math.floor(b67 / 256) % 256 }
end
function M.mujoco_admit_target_mrad(angle_mrad)
    return is_int_in(angle_mrad, -1000, 1000)
end
function M.mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s)
    if not (is_finite_int(target_mrad) and is_finite_int(qpos_mrad) and is_finite_int(qvel_mrad_s)) then return nil end
    local num = 2000 * (target_mrad - qpos_mrad) - 100 * qvel_mrad_s
    local mag = math.floor((num < 0 and -num or num) / 1000)
    local q = num < 0 and (mag == 0 and 0 or -mag) or mag
    if q > 1000 then return 1000 end
    if q < -1000 then return -1000 end
    return q
end
function M.mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad)
    if not (is_u64_num(seq) and is_u64_num(deadline_ns) and M.mujoco_admit_target_mrad(angle_mrad)) then return nil end
    local out = {}
    for i = 1, 288 do out[i] = _MUJOCO_SUBMIT_TEMPLATE_288[i] end
    wros_write_u64_le_1(out, 1, seq)
    wros_write_u64_le_1(out, 9, deadline_ns)
    wros_write_u64_le_1(out, 33, seq)
    local fb = wros_mrad_f64_le_bytes(angle_mrad)
    for i = 1, 8 do out[256 + i] = fb[i] end
    wros_write_u64_le_1(out, 281, deadline_ns)
    return out
end
function M.mujoco_decode_driver_result(frame)
    if not is_bytes_min(frame, 24) then return nil end
    return { remote_status = wros_read_u64_le_1(frame, 1), body_len = wros_read_u64_le_1(frame, 9), echoed_seq = wros_read_u64_le_1(frame, 17) }
end

return M
