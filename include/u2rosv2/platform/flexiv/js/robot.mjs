/** Complete QuickJS WasmMTE platform extension bindings and RobotClient for flexiv. */
import * as obs from "./observation.mjs";

export const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.flexiv.v1";
export const DEFAULT_VERSION = 131328;
export const DEFAULT_PROFILE_ID = 4005340290;
export const HAS_PROFILE = true;
export const HAS_RT = false;
export const BIG_ENDIAN_CDR_FLAG = 1n << 32n;
export const RMW_BUFFER_FLAG = 1n << 33n;
export const PROFILE_COUNT = 38;
export const WIRE_TYPE_COUNT = 80;
export const OFFICIAL_RECORD_COUNT = 80;
export const OFFICIAL_CONSTANT_COUNT = 34;
export const ROUTE_COUNT = 4915;
export const ROUTE_SAMPLE_COUNT = 16;
export const FEEDBACK_ROUTE_COUNT = 977;
export const COMMAND_ROUTE_COUNT = 3938;
export const RT_OP_COUNT = 0;
export const NATIVE_METHOD_COUNT = 55;

export const Profiles = Object.freeze({
    PROFILE_FOXY_HEAD_0_9_0: 1266375369,
    PROFILE_FOXY_0_6_0: 1190304571,
    PROFILE_FOXY_0_6_1: 1173526952,
    PROFILE_FOXY_0_7_0: 1612016852,
    PROFILE_FOXY_0_8_0: 3464912213,
    PROFILE_FOXY_0_9_0: 3886624494,
    PROFILE_HUMBLE_V1_HEAD_1_9_4: 1920793017,
    PROFILE_HUMBLE_0_10_0: 2516920271,
    PROFILE_HUMBLE_0_8_0: 1324895238,
    PROFILE_HUMBLE_0_9_1: 3570721210,
    PROFILE_HUMBLE_1_4_0: 1633839325,
    PROFILE_HUMBLE_1_5_0: 1508325206,
    PROFILE_HUMBLE_1_5_1: 1525102825,
    PROFILE_HUMBLE_1_6_0: 3066256519,
    PROFILE_HUMBLE_1_7_0: 2956307872,
    PROFILE_HUMBLE_1_8_0: 353748297,
    PROFILE_HUMBLE_1_9_0: 775460578,
    PROFILE_HUMBLE_1_9_1: 792238197,
    PROFILE_HUMBLE_1_9_3: 758682959,
    PROFILE_HUMBLE_1_9_4: 708350102,
    PROFILE_HUMBLE_2_0_0: 3154917560,
    PROFILE_HUMBLE_2_1_0: 585670047,
    PROFILE_JAZZY_V1_HEAD_1_9_4: 2661580080,
    PROFILE_JAZZY_1_8_0: 3577699592,
    PROFILE_JAZZY_1_9_0: 998109487,
    PROFILE_JAZZY_1_9_1: 981331868,
    PROFILE_JAZZY_1_9_3: 1014887106,
    PROFILE_JAZZY_1_9_4: 930999011,
    PROFILE_JAZZY_2_0_0: 1436092777,
    PROFILE_JAZZY_2_1_0: 4005340290,
    PROFILE_LYRICAL_V1_HEAD_1_9_4: 84290,
    PROFILE_LYRICAL_1_9_4: 373838385,
    PROFILE_MAIN_HEAD_0_10_0: 284276998,
    PROFILE_NOETIC_0_10_0: 3574946932,
    PROFILE_NOETIC_0_6_1: 1762553342,
    PROFILE_NOETIC_0_7_0: 53611178,
    PROFILE_NOETIC_0_8_0: 2634148287,
    PROFILE_NOETIC_0_9_0: 3055860568,
});

export const WireTypes = Object.freeze({
    WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS: 120001644,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT: 190631043,
    WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_SENDGOAL_RESPONSE: 197772519,
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE: 233314272,
    WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_FEEDBACKMESSAGE: 278190254,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: 330273489,
    WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND: 386927652,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED: 400168000,
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL: 406361709,
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE: 444847766,
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE: 504552599,
    WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GETRESULT_REQUEST: 584285883,
    WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_SENDGOAL_REQUEST: 619031929,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE: 674125851,
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE: 856739846,
    WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_RESULT: 946705105,
    WIRE_TYPE_FLEXIV_RDK_SRV_INVOKE_REQUEST: 953873090,
    WIRE_TYPE_FLEXIV_RDK_MSG_JOINTTORQUECOMMAND: 962767339,
    WIRE_TYPE_STD_MSGS_MSG_HEADER: 1051438685,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST: 1082430533,
    WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE: 1127843338,
    WIRE_TYPE_FLEXIV_RDK_MSG_ROBOTSTATE: 1358283133,
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE: 1385888647,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE: 1403995258,
    WIRE_TYPE_FLEXIV_MSGS_MSG_ROBOTSTATES: 1457557399,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY: 1468727807,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT: 1571244019,
    WIRE_TYPE_FLEXIV_RDK_MSG_CARTESIANCOMMAND: 1733319775,
    WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GETRESULT_RESPONSE: 1788634425,
    WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GETRESULT_REQUEST: 1797818901,
    WIRE_TYPE_FLEXIV_RDK_MSG_JOINTPOSITIONCOMMANDS: 1860562381,
    WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_RESULT: 1896446479,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT: 2062206021,
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION: 2076999440,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST: 2078656193,
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT: 2159287147,
    WIRE_TYPE_FLEXIV_RDK_MSG_ROBOTSTATES: 2162092298,
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST: 2164356777,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY: 2170580265,
    WIRE_TYPE_FLEXIV_MSGS_MSG_MODE: 2190926896,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH: 2294980202,
    WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_FEEDBACKMESSAGE: 2338475580,
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK: 2443909577,
    WIRE_TYPE_FLEXIV_RDK_MSG_JOINTPOSITIONCOMMAND: 2454548332,
    WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST: 2478991880,
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST: 2481692989,
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE: 2612483939,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL: 2709551861,
    WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GETRESULT_RESPONSE: 2710083051,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST: 2728878210,
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: 2749373673,
    WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_SENDGOAL_RESPONSE: 2792403301,
    WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE: 2793640100,
    WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GOAL: 2814043129,
    WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE: 2818941008,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED: 2848275800,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED: 2868157576,
    WIRE_TYPE_STD_MSGS_MSG_BOOL: 2889004680,
    WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_FEEDBACK: 2896592893,
    WIRE_TYPE_FLEXIV_MSGS_MSG_JOINTPOSVEL: 2917857312,
    WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST: 2975255862,
    WIRE_TYPE_FLEXIV_MSGS_MSG_DIGITAL: 3018271517,
    WIRE_TYPE_FLEXIV_RDK_SRV_INVOKE_RESPONSE: 3423280686,
    WIRE_TYPE_FLEXIV_RDK_MSG_CARTESIANCOMMANDS: 3481344324,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE: 3490289368,
    WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GOAL: 3495628699,
    WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE: 3505427558,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: 3542516987,
    WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO: 3610239674,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM: 3634546013,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE: 3637406015,
    WIRE_TYPE_FLEXIV_MSGS_MSG_GPIOSTATES: 3644633318,
    WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY: 3690838273,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT: 3732943991,
    WIRE_TYPE_FLEXIV_RDK_MSG_JOINTTORQUECOMMANDS: 3998284360,
    WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID: 4013926049,
    WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_FEEDBACK: 4103074159,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK: 4103457345,
    WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_SENDGOAL_REQUEST: 4120596831,
    WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST: 4123542794,
});

export const OfficialConstants = Object.freeze({
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED: 6,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED: 1,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED: 5,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING: 3,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING: 2,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED: 4,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN: 0,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED: 3,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE: 0,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED: 1,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID: 2,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED: -5,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL: -1,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS: -2,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP: -3,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED: -4,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL: 0,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION: 5,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION: 4,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS: 1,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS: 2,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS: 3,
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_IDLE: 0,
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_CARTESIAN_MOTION_FORCE: 9,
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_JOINT_IMPEDANCE: 3,
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_JOINT_POSITION: 5,
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_PLAN_EXECUTION: 6,
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_PRIMITIVE_EXECUTION: 7,
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_SUPER_PRIMITIVE: 10,
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_CARTESIAN_MOTION_FORCE: 8,
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_IMPEDANCE: 2,
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_POSITION: 4,
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_TORQUE: 1,
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_UNKNOWN: -1,
});

export const OFFICIAL_RECORDS = Object.freeze([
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
]);
export const ROUTES = Object.freeze([
    "/dynamic_joint_states", "/external_wrench_in_base_broadcaster/external_wrench_in_base", "/external_wrench_in_tcp_broadcaster/external_wrench_in_tcp", "/force_torque_sensor_broadcaster/wrench",
    "/joint_states", "/rdk/getRobotStates", "/rizon_arm_controller/follow_joint_trajectory/_action/get_result", "/rizon_arm_controller/follow_joint_trajectory/_action/get_result",
    "/rizon_arm_controller/follow_joint_trajectory/_action/get_result", "/rizon_arm_controller/follow_joint_trajectory/_action/get_result", "/rizon_arm_controller/follow_joint_trajectory/_action/get_result", "/rdk/Gripper/getGripperStates",
    "/rdk/Gripper/grasp", "/rdk/Gripper/move", "/rdk/Gripper/stop", "/rdk/Model/getCoriolisForce"
]);
export const FEEDBACK_ROUTES = Object.freeze([
    "/dynamic_joint_states", "/external_wrench_in_base_broadcaster/external_wrench_in_base", "/external_wrench_in_tcp_broadcaster/external_wrench_in_tcp", "/force_torque_sensor_broadcaster/wrench",
    "/joint_states", "/rdk/getRobotStates"
]);
export const COMMAND_ROUTES = Object.freeze([
    "/rizon_arm_controller/follow_joint_trajectory/_action/get_result", "/rdk/Gripper/getGripperStates", "/rdk/Gripper/grasp", "/rdk/Gripper/move",
    "/rdk/Gripper/stop", "/rdk/Model/getCoriolisForce"
]);
export const RT_OPERATIONS = Object.freeze({
});
const OFFICIAL_RECORD_SET = new Set(OFFICIAL_RECORDS);
const ROUTE_SET = new Set(ROUTES);
const FEEDBACK_ROUTE_SET = new Set(FEEDBACK_ROUTES);
const COMMAND_ROUTE_SET = new Set(COMMAND_ROUTES);
export function hasOfficialRecord(name) { return OFFICIAL_RECORD_SET.has(name); }
export function hasRoute(endpoint) { return ROUTE_SET.has(endpoint); }
export function routeRole(endpoint) { return FEEDBACK_ROUTE_SET.has(endpoint) ? "feedback" : (COMMAND_ROUTE_SET.has(endpoint) ? "command" : null); }
function _asU64(v) { return (typeof v === "bigint" && v >= 0n && v <= 0xffffffffffffffffn) || (typeof v === "number" && Number.isSafeInteger(v) && v >= 0) ? BigInt(v) : null; }
export function agpPageCount(totalLen, pageCap) { const tl = _asU64(totalLen); const pc = _asU64(pageCap); return (tl === null || pc === null || tl === 0n || pc === 0n || pc > 0xffffffffn) ? 0n : (tl - 1n) / pc + 1n; }
export function rtOpName(typeId) { return Object.prototype.hasOwnProperty.call(RT_OPERATIONS, typeId) ? RT_OPERATIONS[typeId] : null; }

const _dummyBuf1 = new ArrayBuffer(1);
const _wBuf8 = new ArrayBuffer(8);
const _wU8 = new Uint8Array(_wBuf8);
const _wView8 = new DataView(_wBuf8);

export class AgpPage {
    static encode(flags, totalLen, pageOffset, payload, out) {
        if (payload != null && !(payload instanceof Uint8Array)) return -1;
        if (!Number.isInteger(flags) || flags < 0 || flags > 0xffffffff) return -1;
        const pay = payload instanceof Uint8Array ? payload : null;
        const plen = pay ? pay.length : 0;
        if (!Number.isInteger(pageOffset) || pageOffset < 0 || pageOffset > 0xffffffff) return -1;
        const tl = _asU64(totalLen);
        if (tl === null) return -1;
        const off = pageOffset >>> 0;
        if (BigInt(off) + BigInt(plen) > tl) return -1;
        const need = 24 + plen;
        if (!(out instanceof Uint8Array) || out.length < need) return -1;
        out[0] = 0x41; out[1] = 0x47; out[2] = 0x50; out[3] = 0x01;
        const fl = flags >>> 0;
        out[4] = fl & 0xff; out[5] = (fl >>> 8) & 0xff; out[6] = (fl >>> 16) & 0xff; out[7] = (fl >>> 24) & 0xff;
        _wView8.setBigUint64(0, tl, true);
        out[8] = _wU8[0]; out[9] = _wU8[1]; out[10] = _wU8[2]; out[11] = _wU8[3];
        out[12] = _wU8[4]; out[13] = _wU8[5]; out[14] = _wU8[6]; out[15] = _wU8[7];
        out[16] = off & 0xff; out[17] = (off >>> 8) & 0xff; out[18] = (off >>> 16) & 0xff; out[19] = (off >>> 24) & 0xff;
        const pl = plen >>> 0;
        out[20] = pl & 0xff; out[21] = (pl >>> 8) & 0xff; out[22] = (pl >>> 16) & 0xff; out[23] = (pl >>> 24) & 0xff;
        if (pay && plen > 0) out.set(pay, 24);
        return need;
    }
    static decode(frame) {
        if (!(frame instanceof Uint8Array) || frame.length < 24 || frame[0] !== 0x41 || frame[1] !== 0x47 || frame[2] !== 0x50 || frame[3] !== 0x01) return null;
        const flags = (frame[4] | (frame[5] << 8) | (frame[6] << 16) | (frame[7] << 24)) >>> 0;
        const lo = (frame[8] | (frame[9] << 8) | (frame[10] << 16) | (frame[11] << 24)) >>> 0;
        const hi = (frame[12] | (frame[13] << 8) | (frame[14] << 16) | (frame[15] << 24)) >>> 0;
        const totalLen = (BigInt(hi) << 32n) | BigInt(lo);
        const pageOffset = (frame[16] | (frame[17] << 8) | (frame[18] << 16) | (frame[19] << 24)) >>> 0;
        const pageLen = (frame[20] | (frame[21] << 8) | (frame[22] << 16) | (frame[23] << 24)) >>> 0;
        if (24 + pageLen !== frame.length || BigInt(pageOffset) + BigInt(pageLen) > totalLen) return null;
        return { flags, totalLen, pageOffset, pageLen, payload: frame.slice(24) };
    }
}

export const SAMPLE_FRAME = new Uint8Array([0x00, 0x01, 0x00, 0x00, 0x06, 0x01]);
const _OBS_REQS = [[0, 0], [1, 0]];

const _originals = new WeakMap();
export class ObservationRecord {
    constructor(init = {}) {
        this.pin = init.pin !== undefined ? init.pin : 6;
        this.state = init.state !== undefined ? init.state : true;
    }

    static sample() {
        return new ObservationRecord();
    }

    static decode(data) {
        if (!(data instanceof Uint8Array)) return null;
        data = Uint8Array.from(data);
        const positions = [];
        const res = obs.projectBatchObs(data, _OBS_REQS, positions);
        if (!res) return null;
        const rec = Object.create(ObservationRecord.prototype);
        _originals.set(rec, {data, positions});
        rec.pin = res[0];
        rec.state = res[1];
        return rec;
    }

    encode(out) {
        const saved = _originals.get(this);
        const wire = saved ? saved.data : SAMPLE_FRAME;
        if (!(out instanceof Uint8Array) || out.length < wire.length) return -1;
        out.set(wire);
        const view = new DataView(out.buffer, out.byteOffset, out.byteLength);
        const [pos0, le0] = saved ? saved.positions[0] : [4, true];
        view.setUint8(pos0, this.pin, le0);
        const [pos1, le1] = saved ? saved.positions[1] : [5, true];
        view.setUint8(pos1, this.state ? 1 : 0, le1);
        return wire.length;
    }
}

export class DriverEnvelope {
    static encodeCommand(sequence, payload, out) {
        if (payload != null && !(payload instanceof Uint8Array)) return -1;
        const p = payload instanceof Uint8Array ? payload : new Uint8Array(0);
        const need = 8 + p.length;
        if (!(out instanceof Uint8Array) || out.length < need) return -1;
        const seq = _asU64(sequence);
        if (seq === null) return -1;
        _wView8.setBigUint64(0, seq, true);
        out[0] = _wU8[0]; out[1] = _wU8[1]; out[2] = _wU8[2]; out[3] = _wU8[3];
        out[4] = _wU8[4]; out[5] = _wU8[5]; out[6] = _wU8[6]; out[7] = _wU8[7];
        out.set(p, 8);
        return need;
    }

    static decodeFeedback(frame) {
        if (!(frame instanceof Uint8Array) || frame.length < 8) return null;
        const lo = (frame[0] | (frame[1] << 8) | (frame[2] << 16) | (frame[3] << 24)) >>> 0;
        const hi = (frame[4] | (frame[5] << 8) | (frame[6] << 16) | (frame[7] << 24)) >>> 0;
        return { sequence: (BigInt(hi) << 32n) | BigInt(lo), payload: frame.slice(8) };
    }
}

const indexedOps = new Set(["flexiv.wire.encode", "flexiv.wire.decode", "flexiv.feedback.submit", "flexiv.feedback.take", "flexiv.command.submit", "flexiv.command.result"]);
export function callRawAt(opName, key, memory, input, size, output, capacity, written) {
    if (!Number.isInteger(memory) || memory < 0 || memory > 0xffffffff) return 22;
    for (const x of [key, input, size, output, capacity, written])
        if (typeof x !== 'bigint' || x < 0n || x > 0xffffffffffffffffn) return 22;
    if (!indexedOps.has(opName) || typeof globalThis.wros.raw[opName] !== 'function') return 22;
    return globalThis.wros.raw[opName](key, memory, input, size, output, capacity, written);
}

function callRawIo(opName, arg0, memoryIndex, src, dst) {
    if (memoryIndex !== 0) return { status: 22, written: 0 };
    const sLen = src instanceof Uint8Array ? src.byteLength : 0;
    const dLen = dst instanceof Uint8Array ? dst.byteLength : 0;
    let sBuf = _dummyBuf1;
    if (sLen > 0) { sBuf = new ArrayBuffer(sLen); new Uint8Array(sBuf).set(src); }
    const dBuf = dLen > 0 ? new ArrayBuffer(dLen) : _dummyBuf1;
    _wView8.setBigUint64(0, 0n, true);
    const fn = globalThis.wros.raw[opName];
    const st = fn(BigInt(arg0), memoryIndex >>> 0, globalThis.wros.addressOf(sBuf), BigInt(sLen), globalThis.wros.addressOf(dBuf), BigInt(dLen), globalThis.wros.addressOf(_wBuf8));
    const got = Number(_wView8.getBigUint64(0, true));
    if (st === 0 && got > 0 && dLen > 0) dst.set(new Uint8Array(dBuf, 0, Math.min(got, dLen)), 0);
    return { status: st, written: got };
}

export class RobotClient {
    constructor(memoryIndex = 0, capability = 0n) {
        if (!Number.isInteger(memoryIndex) || memoryIndex < 0 || memoryIndex > 0xffffffff) throw new RangeError('memory index');
        this.memoryIndex = memoryIndex;
        this.capability = BigInt(capability);
    }

    version() { return globalThis.wros.raw["flexiv.version"](); }
    profile() { return globalThis.wros.raw["flexiv.profile"](); }

    encodeWire(typeId, bigEndian, src, dst) {
        const sel = BigInt(typeId >>> 0) | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0n);
        return callRawIo("flexiv.wire.encode", sel, this.memoryIndex, src, dst);
    }

    decodeWire(typeId, rmwBuffer, src, dst) {
        const sel = BigInt(typeId >>> 0) | (rmwBuffer ? RMW_BUFFER_FLAG : 0n);
        return callRawIo("flexiv.wire.decode", sel, this.memoryIndex, src, dst);
    }
    feedbackSubmit(req, dst) { return callRawIo("flexiv.feedback.submit", this.capability, this.memoryIndex, req, dst); }
    feedbackTake(req, dst) { return callRawIo("flexiv.feedback.take", this.capability, this.memoryIndex, req, dst); }
    commandSubmit(req, dst) { return callRawIo("flexiv.command.submit", this.capability, this.memoryIndex, req, dst); }
    commandResult(req, dst) { return callRawIo("flexiv.command.result", this.capability, this.memoryIndex, req, dst); }
    decodeObservation(data) { return ObservationRecord.decode(data); }
    encodeObservation(rec, out) { return rec.encode(out); }
    submitCommandSeq(seq, payload, dst) {
        if (payload != null && !(payload instanceof Uint8Array)) return { status: 22, written: 0 };
        const p = payload instanceof Uint8Array ? payload : new Uint8Array(0);
        const env = new Uint8Array(8 + p.length);
        if (DriverEnvelope.encodeCommand(seq, p, env) < 0) return { status: 22, written: 0 };
        return this.commandSubmit(env, dst);
    }
    submitFeedbackSeq(seq, payload, dst) {
        if (payload != null && !(payload instanceof Uint8Array)) return { status: 22, written: 0 };
        const p = payload instanceof Uint8Array ? payload : new Uint8Array(0);
        const env = new Uint8Array(8 + p.length);
        if (DriverEnvelope.encodeCommand(seq, p, env) < 0) return { status: 22, written: 0 };
        return this.feedbackSubmit(env, dst);
    }
    encodeObservationWire(rec, typeId, bigEndian, dst) {
        if (!rec) return { status: 22, written: 0 };
        const raw = new Uint8Array(_originals.get(rec)?.data.length ?? SAMPLE_FRAME.length);
        const n = rec.encode(raw);
        if (n <= 0) return { status: 22, written: 0 };
        return this.encodeWire(typeId, bigEndian, raw, dst);
    }
}

export const DOMAIN_DOF = 7;
export const DOMAIN_CONTROL_HZ = 1000;
export const DomainEnums = Object.freeze({
    FLEXIV_MODE_IDLE: 0,
    FLEXIV_MODE_RT_JOINT_POSITION: 1,
    FLEXIV_MODE_RT_JOINT_TORQUE: 2,
    FLEXIV_MODE_NRT_CARTESIAN: 4,
    FLEXIV_MODE_NRT_PLAN_EXEC: 5,
    FLEXIV_GRIPPER_MOVE: 1,
    FLEXIV_GRIPPER_GRASP: 2,
    FLEXIV_FAULT_NONE: 0,
});

export class FlexivOperationalModeCmd {
    constructor(init = {}) {
        this.rdkModeCode = init.rdkModeCode !== undefined ? init.rdkModeCode : 2;
        this.enableDriveBit = init.enableDriveBit !== undefined ? init.enableDriveBit : 1;
        this.clearFaultBit = init.clearFaultBit !== undefined ? init.clearFaultBit : 1;
        this.planIndexId = init.planIndexId !== undefined ? init.planIndexId : 0;
        this.watchdogMs = init.watchdogMs !== undefined ? init.watchdogMs : 100;
    }
    static sample() { return new FlexivOperationalModeCmd(); }
    validate() {
        if (!Number.isInteger(this.rdkModeCode) || this.rdkModeCode < 0 || this.rdkModeCode > 7) return false;
        if (!Number.isInteger(this.enableDriveBit) || this.enableDriveBit < 0 || this.enableDriveBit > 1) return false;
        if (!Number.isInteger(this.clearFaultBit) || this.clearFaultBit < 0 || this.clearFaultBit > 1) return false;
        if (!Number.isInteger(this.planIndexId) || this.planIndexId < 0 || this.planIndexId > 255) return false;
        if (!Number.isInteger(this.watchdogMs) || this.watchdogMs < 1 || this.watchdogMs > 2000) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 1; out[1] = 12; out[2] = 82; out[3] = 87;
        const v0 = this.rdkModeCode | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.enableDriveBit | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.clearFaultBit | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.planIndexId | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.watchdogMs | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464994817) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 7) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 1) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < 0 || v2 > 1) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < 0 || v3 > 255) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 1 || v4 > 2000) return null;
        const r = Object.create(FlexivOperationalModeCmd.prototype);
        r.rdkModeCode = v0;
        r.enableDriveBit = v1;
        r.clearFaultBit = v2;
        r.planIndexId = v3;
        r.watchdogMs = v4;
        return r;
    }
}

export class FlexivRtJointTorqueCmd {
    constructor(init = {}) {
        this.controlModeCode = init.controlModeCode !== undefined ? init.controlModeCode : 2;
        this.axisIndex = init.axisIndex !== undefined ? init.axisIndex : 3;
        this.posQMrad = init.posQMrad !== undefined ? init.posQMrad : 400;
        this.torqueMnm = init.torqueMnm !== undefined ? init.torqueMnm : 6500;
        this.maxVelMradS = init.maxVelMradS !== undefined ? init.maxVelMradS : 1500;
    }
    static sample() { return new FlexivRtJointTorqueCmd(); }
    validate() {
        if (!Number.isInteger(this.controlModeCode) || this.controlModeCode < 1 || this.controlModeCode > 3) return false;
        if (!Number.isInteger(this.axisIndex) || this.axisIndex < 0 || this.axisIndex > 6) return false;
        if (!Number.isInteger(this.posQMrad) || this.posQMrad < -3142 || this.posQMrad > 3142) return false;
        if (!Number.isInteger(this.torqueMnm) || this.torqueMnm < -120000 || this.torqueMnm > 120000) return false;
        if (!Number.isInteger(this.maxVelMradS) || this.maxVelMradS < 50 || this.maxVelMradS > 4000) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 2; out[1] = 12; out[2] = 82; out[3] = 87;
        const v0 = this.controlModeCode | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.axisIndex | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.posQMrad | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.torqueMnm | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.maxVelMradS | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464994818) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 1 || v0 > 3) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 6) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < -3142 || v2 > 3142) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < -120000 || v3 > 120000) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 50 || v4 > 4000) return null;
        const r = Object.create(FlexivRtJointTorqueCmd.prototype);
        r.controlModeCode = v0;
        r.axisIndex = v1;
        r.posQMrad = v2;
        r.torqueMnm = v3;
        r.maxVelMradS = v4;
        return r;
    }
}

export class FlexivCartesianImpedanceCmd {
    constructor(init = {}) {
        this.gripperOpCode = init.gripperOpCode !== undefined ? init.gripperOpCode : 2;
        this.widthUm = init.widthUm !== undefined ? init.widthUm : 42000;
        this.forceLimitMn = init.forceLimitMn !== undefined ? init.forceLimitMn : 25000;
        this.transStiffNM = init.transStiffNM !== undefined ? init.transStiffNM : 2500;
        this.doPortMask = init.doPortMask !== undefined ? init.doPortMask : 1;
    }
    static sample() { return new FlexivCartesianImpedanceCmd(); }
    validate() {
        if (!Number.isInteger(this.gripperOpCode) || this.gripperOpCode < 0 || this.gripperOpCode > 3) return false;
        if (!Number.isInteger(this.widthUm) || this.widthUm < 0 || this.widthUm > 100000) return false;
        if (!Number.isInteger(this.forceLimitMn) || this.forceLimitMn < 1000 || this.forceLimitMn > 60000) return false;
        if (!Number.isInteger(this.transStiffNM) || this.transStiffNM < 100 || this.transStiffNM > 10000) return false;
        if (!Number.isInteger(this.doPortMask) || this.doPortMask < 0 || this.doPortMask > 65535) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 3; out[1] = 12; out[2] = 82; out[3] = 87;
        const v0 = this.gripperOpCode | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.widthUm | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.forceLimitMn | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.transStiffNM | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.doPortMask | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464994819) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 3) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 100000) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < 1000 || v2 > 60000) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < 100 || v3 > 10000) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 0 || v4 > 65535) return null;
        const r = Object.create(FlexivCartesianImpedanceCmd.prototype);
        r.gripperOpCode = v0;
        r.widthUm = v1;
        r.forceLimitMn = v2;
        r.transStiffNM = v3;
        r.doPortMask = v4;
        return r;
    }
}

export class FlexivRobotStatesTelemetry {
    constructor(init = {}) {
        this.rdkModeCode = init.rdkModeCode !== undefined ? init.rdkModeCode : 2;
        this.faultStateBit = init.faultStateBit !== undefined ? init.faultStateBit : 0;
        this.jointQMrad = init.jointQMrad !== undefined ? init.jointQMrad : 398;
        this.extForceMn = init.extForceMn !== undefined ? init.extForceMn : 1250;
        this.digitalInMask = init.digitalInMask !== undefined ? init.digitalInMask : 5;
    }
    static sample() { return new FlexivRobotStatesTelemetry(); }
    validate() {
        if (!Number.isInteger(this.rdkModeCode) || this.rdkModeCode < 0 || this.rdkModeCode > 7) return false;
        if (!Number.isInteger(this.faultStateBit) || this.faultStateBit < 0 || this.faultStateBit > 1) return false;
        if (!Number.isInteger(this.jointQMrad) || this.jointQMrad < -3142 || this.jointQMrad > 3142) return false;
        if (!Number.isInteger(this.extForceMn) || this.extForceMn < -200000 || this.extForceMn > 200000) return false;
        if (!Number.isInteger(this.digitalInMask) || this.digitalInMask < 0 || this.digitalInMask > 65535) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 4; out[1] = 12; out[2] = 82; out[3] = 87;
        const v0 = this.rdkModeCode | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.faultStateBit | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.jointQMrad | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.extForceMn | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.digitalInMask | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464994820) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 7) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 1) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < -3142 || v2 > 3142) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < -200000 || v3 > 200000) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 0 || v4 > 65535) return null;
        const r = Object.create(FlexivRobotStatesTelemetry.prototype);
        r.rdkModeCode = v0;
        r.faultStateBit = v1;
        r.jointQMrad = v2;
        r.extForceMn = v3;
        r.digitalInMask = v4;
        return r;
    }
}

export class FlexivModeLifecycleClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    enableAndSetRdkMode(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class FlexivRtTorqueMotionClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    streamJointTorqueCommand(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class FlexivCartesianGripperClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    setCartesianStiffnessAndGripper(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class FlexivRobotStatesClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    decodeRobotStatesAndDigitalIo(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitFeedbackSeq(seq, wire, dst);
    }
}

export const MUJOCO_SUBMIT_BYTES = 288;
export const MUJOCO_RESULT_BYTES = 40;
export const MUJOCO_STATUS_OUT_OF_RANGE = 13n;
export const MUJOCO_NQ = 7;
export const MUJOCO_NV = 7;
export const MUJOCO_NU = 7;
export const MUJOCO_DIRECT_STEPS = 128;
const NATIVE_METHOD_CHUNKS = [
    ",Gripper.getGripperStates,Gripper.grasp,Gripper.move,Gripper.stop,Model.getCoriolisForce,Model.getCoriolisMatrix,Model.getGravityForce,Model.getJacobian,Model.getJacobianDot,Model.getMassMatrix,Model.reload,Model.update,Robot.clearFault,Robot.connect,Robot.disconnect,Robot.enable,Robot.executePlan,Robot.executePrimitive,Robot.getGlobalVariables,Robot.getMode,Robot.getPlanInfo,Robot.getPlanNameList,Robot.getPrimitiveStates,Robot.info,Robot.isBusy,Robot.isConnected,Robot.isEnablingButtonPressed,Robot.isEstopReleased,Robot.isFault,Robot.isOperational,Robot.isRecoveryState,Robot.isStopped,Robot.pausePlan,Robot.readDigitalInput,Robot.resetCartesianStiffness,Robot.resetMaxContactWrench,Robot.resetNullSpacePosture,Robot.runAutoRecovery,Robot.sendCartesianMotionForce,Robot.sendJointPosition,Robot.setCartesianStiffness,Robot.setForceControlAxis,Robot.setForceControlFrame,Robot.setGlobalVariables,Robot.setMaxContactWrench,Robot.setMode,Robot.setNullSpacePosture,Robot.setPassiveForceControl,Robot.stop,Robot.switchTcp,Robot.writeDigitalOutput,getRobotStates,streamCartesianMotionForce,streamJointPosition,streamJointTorque,",
];
const NATIVE_GROUP_CHUNKS = [
    ",flexiv_rdk,",
];
export function hasNativeMethod(name) {
    if (typeof name !== "string" || name.length === 0 || name.indexOf(",") >= 0) return false;
    const needle = "," + name + ",";
    for (let i = 0; i < NATIVE_METHOD_CHUNKS.length; i++) if (NATIVE_METHOD_CHUNKS[i].indexOf(needle) >= 0) return true;
    return false;
}
export function hasNativeGroup(name) {
    if (typeof name !== "string" || name.length === 0 || name.indexOf(",") >= 0) return false;
    const needle = "," + name + ",";
    for (let i = 0; i < NATIVE_GROUP_CHUNKS.length; i++) if (NATIVE_GROUP_CHUNKS[i].indexOf(needle) >= 0) return true;
    return false;
}
const MUJOCO_SUBMIT_TEMPLATE_288 = new Uint8Array([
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
]);
function writeU64Le(b, off, v) {
    const big = BigInt(v);
    for (let i = 0; i < 8; i++) b[off + i] = Number((big >> BigInt(i * 8)) & 0xffn);
}
function readU64Le(b, off) {
    let r = 0n;
    for (let i = 0; i < 8; i++) r |= BigInt(b[off + i] & 0xff) << BigInt(i * 8);
    return r;
}
function _isU64(v) {
    return (typeof v === "bigint" && v >= 0n && v <= 0xffffffffffffffffn) || (typeof v === "number" && Number.isSafeInteger(v) && v >= 0);
}
export function mujocoAdmitTargetMrad(angleMrad) {
    return Number.isSafeInteger(angleMrad) && angleMrad >= -1000 && angleMrad <= 1000;
}
export function mujocoComputePdMilli(targetMrad, qposMrad, qvelMradS) {
    if (!Number.isSafeInteger(targetMrad) || !Number.isSafeInteger(qposMrad) || !Number.isSafeInteger(qvelMradS)) return null;
    const diff = BigInt(targetMrad) - BigInt(qposMrad);
    const num = 2000n * diff - 100n * BigInt(qvelMradS);
    const q = num / 1000n;
    if (q > 1000n) return 1000;
    if (q < -1000n) return -1000;
    return Number(q);
}
export function mujocoEncodeDriverSubmit(seq, deadlineNs, angleMrad, out) {
    if (!(out instanceof Uint8Array) || out.length < 288 || !_isU64(seq) || !_isU64(deadlineNs) || !mujocoAdmitTargetMrad(angleMrad)) return -1;
    out.set(MUJOCO_SUBMIT_TEMPLATE_288, 0);
    writeU64Le(out, 0, seq);
    writeU64Le(out, 8, deadlineNs);
    writeU64Le(out, 32, seq);
    const dv = new DataView(out.buffer, out.byteOffset, out.byteLength);
    dv.setFloat64(256, angleMrad / 1000.0, true);
    writeU64Le(out, 280, deadlineNs);
    return 288;
}
export function mujocoDecodeDriverResult(frame) {
    if (!(frame instanceof Uint8Array) || frame.length < 24) return null;
    return {
        remoteStatus: readU64Le(frame, 0),
        bodyLen: readU64Le(frame, 8),
        echoedSeq: readU64Le(frame, 16),
    };
}
