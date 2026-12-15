"""Complete CPython WasmMTE platform extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for flexiv."""
import struct
from _uwros_runtime import raw as _raw
from uwrosv2.memory import Buffer
import flexiv_observation as _obs

EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.flexiv.v1"
DEFAULT_VERSION = 131328
DEFAULT_PROFILE_ID = 4005340290
HAS_PROFILE = True
HAS_RT = False
BIG_ENDIAN_CDR_FLAG = 1 << 32
RMW_BUFFER_FLAG = 1 << 33
PROFILE_COUNT = 38
WIRE_TYPE_COUNT = 80
OFFICIAL_RECORD_COUNT = 80
OFFICIAL_CONSTANT_COUNT = 34
ROUTE_COUNT = 4915
ROUTE_SAMPLE_COUNT = 16
FEEDBACK_ROUTE_COUNT = 977
COMMAND_ROUTE_COUNT = 3938
RT_OP_COUNT = 0
NATIVE_METHOD_COUNT = 55
SAMPLE_FRAME = bytes([0, 1, 0, 0, 6, 1])

class Profiles:
    PROFILE_FOXY_HEAD_0_9_0 = 1266375369
    PROFILE_FOXY_0_6_0 = 1190304571
    PROFILE_FOXY_0_6_1 = 1173526952
    PROFILE_FOXY_0_7_0 = 1612016852
    PROFILE_FOXY_0_8_0 = 3464912213
    PROFILE_FOXY_0_9_0 = 3886624494
    PROFILE_HUMBLE_V1_HEAD_1_9_4 = 1920793017
    PROFILE_HUMBLE_0_10_0 = 2516920271
    PROFILE_HUMBLE_0_8_0 = 1324895238
    PROFILE_HUMBLE_0_9_1 = 3570721210
    PROFILE_HUMBLE_1_4_0 = 1633839325
    PROFILE_HUMBLE_1_5_0 = 1508325206
    PROFILE_HUMBLE_1_5_1 = 1525102825
    PROFILE_HUMBLE_1_6_0 = 3066256519
    PROFILE_HUMBLE_1_7_0 = 2956307872
    PROFILE_HUMBLE_1_8_0 = 353748297
    PROFILE_HUMBLE_1_9_0 = 775460578
    PROFILE_HUMBLE_1_9_1 = 792238197
    PROFILE_HUMBLE_1_9_3 = 758682959
    PROFILE_HUMBLE_1_9_4 = 708350102
    PROFILE_HUMBLE_2_0_0 = 3154917560
    PROFILE_HUMBLE_2_1_0 = 585670047
    PROFILE_JAZZY_V1_HEAD_1_9_4 = 2661580080
    PROFILE_JAZZY_1_8_0 = 3577699592
    PROFILE_JAZZY_1_9_0 = 998109487
    PROFILE_JAZZY_1_9_1 = 981331868
    PROFILE_JAZZY_1_9_3 = 1014887106
    PROFILE_JAZZY_1_9_4 = 930999011
    PROFILE_JAZZY_2_0_0 = 1436092777
    PROFILE_JAZZY_2_1_0 = 4005340290
    PROFILE_LYRICAL_V1_HEAD_1_9_4 = 84290
    PROFILE_LYRICAL_1_9_4 = 373838385
    PROFILE_MAIN_HEAD_0_10_0 = 284276998
    PROFILE_NOETIC_0_10_0 = 3574946932
    PROFILE_NOETIC_0_6_1 = 1762553342
    PROFILE_NOETIC_0_7_0 = 53611178
    PROFILE_NOETIC_0_8_0 = 2634148287
    PROFILE_NOETIC_0_9_0 = 3055860568

class WireTypes:
    WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = 120001644
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = 190631043
    WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_SENDGOAL_RESPONSE = 197772519
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE = 233314272
    WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_FEEDBACKMESSAGE = 278190254
    WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489
    WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND = 386927652
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED = 400168000
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL = 406361709
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE = 444847766
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE = 504552599
    WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GETRESULT_REQUEST = 584285883
    WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_SENDGOAL_REQUEST = 619031929
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = 674125851
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = 856739846
    WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_RESULT = 946705105
    WIRE_TYPE_FLEXIV_RDK_SRV_INVOKE_REQUEST = 953873090
    WIRE_TYPE_FLEXIV_RDK_MSG_JOINTTORQUECOMMAND = 962767339
    WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = 1082430533
    WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = 1127843338
    WIRE_TYPE_FLEXIV_RDK_MSG_ROBOTSTATE = 1358283133
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = 1385888647
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = 1403995258
    WIRE_TYPE_FLEXIV_MSGS_MSG_ROBOTSTATES = 1457557399
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = 1468727807
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = 1571244019
    WIRE_TYPE_FLEXIV_RDK_MSG_CARTESIANCOMMAND = 1733319775
    WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GETRESULT_RESPONSE = 1788634425
    WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GETRESULT_REQUEST = 1797818901
    WIRE_TYPE_FLEXIV_RDK_MSG_JOINTPOSITIONCOMMANDS = 1860562381
    WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_RESULT = 1896446479
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = 2062206021
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = 2076999440
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = 2078656193
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT = 2159287147
    WIRE_TYPE_FLEXIV_RDK_MSG_ROBOTSTATES = 2162092298
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST = 2164356777
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = 2170580265
    WIRE_TYPE_FLEXIV_MSGS_MSG_MODE = 2190926896
    WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH = 2294980202
    WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_FEEDBACKMESSAGE = 2338475580
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK = 2443909577
    WIRE_TYPE_FLEXIV_RDK_MSG_JOINTPOSITIONCOMMAND = 2454548332
    WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST = 2478991880
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST = 2481692989
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE = 2612483939
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = 2709551861
    WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GETRESULT_RESPONSE = 2710083051
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673
    WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_SENDGOAL_RESPONSE = 2792403301
    WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE = 2793640100
    WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GOAL = 2814043129
    WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED = 2848275800
    WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED = 2868157576
    WIRE_TYPE_STD_MSGS_MSG_BOOL = 2889004680
    WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_FEEDBACK = 2896592893
    WIRE_TYPE_FLEXIV_MSGS_MSG_JOINTPOSVEL = 2917857312
    WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = 2975255862
    WIRE_TYPE_FLEXIV_MSGS_MSG_DIGITAL = 3018271517
    WIRE_TYPE_FLEXIV_RDK_SRV_INVOKE_RESPONSE = 3423280686
    WIRE_TYPE_FLEXIV_RDK_MSG_CARTESIANCOMMANDS = 3481344324
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = 3490289368
    WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GOAL = 3495628699
    WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE = 3505427558
    WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987
    WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = 3610239674
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = 3637406015
    WIRE_TYPE_FLEXIV_MSGS_MSG_GPIOSTATES = 3644633318
    WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = 3690838273
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = 3732943991
    WIRE_TYPE_FLEXIV_RDK_MSG_JOINTTORQUECOMMANDS = 3998284360
    WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = 4013926049
    WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_FEEDBACK = 4103074159
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = 4103457345
    WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_SENDGOAL_REQUEST = 4120596831
    WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST = 4123542794

class OfficialConstants:
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED = 6
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED = 1
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED = 5
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING = 3
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING = 2
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED = 4
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN = 0
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED = 3
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE = 0
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED = 1
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID = 2
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED = -5
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL = -1
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS = -2
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP = -3
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED = -4
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL = 0
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION = 5
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION = 4
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS = 1
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS = 2
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS = 3
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_IDLE = 0
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_CARTESIAN_MOTION_FORCE = 9
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_JOINT_IMPEDANCE = 3
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_JOINT_POSITION = 5
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_PLAN_EXECUTION = 6
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_PRIMITIVE_EXECUTION = 7
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_SUPER_PRIMITIVE = 10
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_CARTESIAN_MOTION_FORCE = 8
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_IMPEDANCE = 2
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_POSITION = 4
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_TORQUE = 1
    CONST_FLEXIV_MSGS_MSG_MODE_MODE_UNKNOWN = -1

OFFICIAL_RECORDS = (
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
)
ROUTES = (
    "/dynamic_joint_states", "/external_wrench_in_base_broadcaster/external_wrench_in_base", "/external_wrench_in_tcp_broadcaster/external_wrench_in_tcp", "/force_torque_sensor_broadcaster/wrench",
    "/joint_states", "/rdk/getRobotStates", "/rizon_arm_controller/follow_joint_trajectory/_action/get_result", "/rizon_arm_controller/follow_joint_trajectory/_action/get_result",
    "/rizon_arm_controller/follow_joint_trajectory/_action/get_result", "/rizon_arm_controller/follow_joint_trajectory/_action/get_result", "/rizon_arm_controller/follow_joint_trajectory/_action/get_result", "/rdk/Gripper/getGripperStates",
    "/rdk/Gripper/grasp", "/rdk/Gripper/move", "/rdk/Gripper/stop", "/rdk/Model/getCoriolisForce"
)
FEEDBACK_ROUTES = (
    "/dynamic_joint_states", "/external_wrench_in_base_broadcaster/external_wrench_in_base", "/external_wrench_in_tcp_broadcaster/external_wrench_in_tcp", "/force_torque_sensor_broadcaster/wrench",
    "/joint_states", "/rdk/getRobotStates"
)
COMMAND_ROUTES = (
    "/rizon_arm_controller/follow_joint_trajectory/_action/get_result", "/rdk/Gripper/getGripperStates", "/rdk/Gripper/grasp", "/rdk/Gripper/move",
    "/rdk/Gripper/stop", "/rdk/Model/getCoriolisForce"
)
RT_OPERATIONS = {
}
_OFFICIAL_RECORD_SET = frozenset(OFFICIAL_RECORDS)
_ROUTE_SET = frozenset(ROUTES)
_FEEDBACK_ROUTE_SET = frozenset(FEEDBACK_ROUTES)
_COMMAND_ROUTE_SET = frozenset(COMMAND_ROUTES)
def has_official_record(name): return name in _OFFICIAL_RECORD_SET
def has_route(endpoint): return endpoint in _ROUTE_SET
def route_role(endpoint): return "feedback" if endpoint in _FEEDBACK_ROUTE_SET else ("command" if endpoint in _COMMAND_ROUTE_SET else None)
def _wros_as_int(v): return isinstance(v, int) and not isinstance(v, bool)
def _wros_as_bytes(raw):
    if isinstance(raw, (bytes, bytearray, memoryview)): return raw
    if isinstance(raw, (list, tuple)) and all(isinstance(x, int) and not isinstance(x, bool) and 0 <= x <= 255 for x in raw): return bytes(raw)
    return None
def agp_page_count(total_len, page_cap):
    if not (_wros_as_int(total_len) and _wros_as_int(page_cap)): return 0
    if total_len <= 0 or total_len > 0xFFFFFFFFFFFFFFFF or page_cap <= 0 or page_cap > 0xFFFFFFFF: return 0
    return (total_len - 1) // page_cap + 1
def rt_op_name(type_id): return RT_OPERATIONS.get(type_id) if _wros_as_int(type_id) else None

_AGP_HDR_ST = struct.Struct('<4sIQII')
_AGP_VAL_ST = struct.Struct('<IQII')
_U64_LE_ST = struct.Struct('<Q')
class AgpPage:
    HEADER_LEN = 24
    MAGIC = b"AGP\x01"
    @staticmethod
    def encode(flags, total_len, page_offset, payload=b'', out=None):
        pay = _wros_as_bytes(payload)
        if pay is None or not (_wros_as_int(flags) and _wros_as_int(total_len) and _wros_as_int(page_offset)):
            return -1 if out is not None else None
        plen = len(pay)
        if flags < 0 or flags > 0xFFFFFFFF or page_offset < 0 or page_offset > 0xFFFFFFFF or total_len < 0 or total_len > 0xFFFFFFFFFFFFFFFF or page_offset + plen > total_len:
            return -1 if out is not None else None
        if out is not None:
            if not isinstance(out, (bytearray, memoryview)) or len(out) < 24 + plen: return -1
            try:
                _AGP_HDR_ST.pack_into(out, 0, AgpPage.MAGIC, flags, total_len, page_offset, plen)
                if plen: out[24 : 24 + plen] = pay
            except TypeError: return -1
            return 24 + plen
        return _AGP_HDR_ST.pack(AgpPage.MAGIC, flags, total_len, page_offset, plen) + bytes(pay)
    @staticmethod
    def decode(frame):
        mv = _wros_as_bytes(frame)
        if mv is None or len(mv) < 24 or bytes(mv[:4]) != AgpPage.MAGIC:
            return None
        flags, total_len, page_offset, page_len = _AGP_VAL_ST.unpack_from(mv, 4)
        if 24 + page_len != len(mv) or page_offset + page_len > total_len:
            return None
        return flags, total_len, page_offset, page_len, bytes(mv[24:])
_OBS_REQS = ((0, 0, _obs._S_pin_LE, _obs._S_pin_BE, False), (1, 0, _obs._S_state_LE, _obs._S_state_BE, True),)
_ENC_ST_0 = struct.Struct('<B')
_ENC_ST_1 = struct.Struct('<?')

class ObservationRecord:
    __slots__ = ('__dict__', '_wire', '_positions')
    def __init__(self, pin=6, state=True):
        self._wire, self._positions = SAMPLE_FRAME, None
        self.pin = pin
        self.state = state

    @classmethod
    def sample(cls):
        return cls()

    @classmethod
    def decode(cls, data):
        if not isinstance(data, (bytes, bytearray, memoryview)):
            return None
        data = bytes(data)
        positions = [None] * len(_OBS_REQS)
        vals = _obs.project_batch_raw(data, 1, _OBS_REQS, positions)
        if vals is None:
            return None
        rec = cls.__new__(cls)
        rec._wire, rec._positions = data, tuple(positions)
        rec.pin = vals[0]
        rec.state = vals[1]
        return rec

    def encode(self, out=None):
        slen = len(self._wire)
        if out is not None:
            if len(out) < slen:
                return -1
            out[:slen] = self._wire
            buf = out
        else:
            buf = bytearray(self._wire)
        pos, big = self._positions[0] if self._positions else (4, False)
        _ENC_ST_0.pack_into(buf, pos, self.pin)
        pos, big = self._positions[1] if self._positions else (5, False)
        _ENC_ST_1.pack_into(buf, pos, self.state)
        if out is not None:
            return slen
        return bytes(buf)

class DriverEnvelope:
    @staticmethod
    def encode_command(sequence, payload=b''):
        if not _wros_as_int(sequence) or sequence < 0 or sequence > 0xFFFFFFFFFFFFFFFF: return None
        body = _wros_as_bytes(payload)
        if body is None: return None
        return _U64_LE_ST.pack(sequence) + bytes(body)

    @staticmethod
    def decode_feedback(frame):
        mv = _wros_as_bytes(frame)
        if mv is None or len(mv) < 8:
            return None
        seq = _U64_LE_ST.unpack_from(mv, 0)[0]
        return seq, bytes(mv[8:])

_INDEXED_OPS = ('flexiv.wire.encode', 'flexiv.wire.decode', 'flexiv.feedback.submit', 'flexiv.feedback.take', 'flexiv.command.submit', 'flexiv.command.result')

def call_raw_at(op_name, key, memory, request, size, output, capacity, written):
    if type(op_name) is not str or op_name not in _INDEXED_OPS: return 22
    if type(memory) is not int or not 0 <= memory < 1 << 32: return 22
    for value in (key, request, size, output, capacity, written):
        if type(value) is not int or not 0 <= value < 1 << 64: return 22
    return _raw(op_name, key, memory, request, size, output, capacity, written)

class RobotClient:
    def __init__(self, memory_index=0, capability=0):
        if type(memory_index) is not int or not 0 <= memory_index < 1 << 32:
            raise ValueError('memory index')
        self.memory_index = memory_index
        self.capability = int(capability)

    def version(self): return _raw("flexiv.version")
    def profile(self): return _raw("flexiv.profile")

    def _call_io(self, op_name, arg0, src, capacity):
        if type(self.memory_index) is not int or self.memory_index != 0: return 22, b'', 0
        s_bytes = bytes(src) if src is not None else b''
        s_buf = Buffer(s_bytes if len(s_bytes) > 0 else 1)
        d_cap = max(0, int(capacity))
        d_buf = Buffer(d_cap if d_cap > 0 else 1)
        w_buf = Buffer(8)
        st = _raw(op_name, int(arg0), 0, s_buf.address, len(s_bytes), d_buf.address, d_cap, w_buf.address)
        got = w_buf.word(0)
        out_bytes = bytes(d_buf.view[:min(got, d_cap)]) if st == 0 else b''
        return st, out_bytes, got

    def encode_wire(self, type_id, src, *, big_endian=False, capacity=512):
        sel = (int(type_id) & 0xFFFFFFFF) | (BIG_ENDIAN_CDR_FLAG if big_endian else 0)
        return self._call_io("flexiv.wire.encode", sel, src, capacity)

    def decode_wire(self, type_id, src, *, rmw_buffer=False, capacity=512):
        sel = (int(type_id) & 0xFFFFFFFF) | (RMW_BUFFER_FLAG if rmw_buffer else 0)
        return self._call_io("flexiv.wire.decode", sel, src, capacity)
    def feedback_submit(self, req, *, capacity=256): return self._call_io("flexiv.feedback.submit", self.capability, req, capacity)
    def feedback_take(self, req, *, capacity=256): return self._call_io("flexiv.feedback.take", self.capability, req, capacity)
    def command_submit(self, req, *, capacity=256): return self._call_io("flexiv.command.submit", self.capability, req, capacity)
    def command_result(self, req, *, capacity=256): return self._call_io("flexiv.command.result", self.capability, req, capacity)
    def submit_command_seq(self, seq, payload=b'', *, capacity=256): return self.command_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def submit_feedback_seq(self, seq, payload=b'', *, capacity=256): return self.feedback_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def encode_observation_wire(self, rec, type_id, *, big_endian=False, capacity=512):
        raw = rec.encode()
        return (22, b'', 0) if raw is None else self.encode_wire(type_id, raw, big_endian=big_endian, capacity=capacity)
    def decode_observation(self, data): return ObservationRecord.decode(data)
    def encode_observation(self, rec, out=None): return rec.encode(out)

DOMAIN_DOF = 7
DOMAIN_CONTROL_HZ = 1000
class DomainEnums:
    FLEXIV_MODE_IDLE = 0
    FLEXIV_MODE_RT_JOINT_POSITION = 1
    FLEXIV_MODE_RT_JOINT_TORQUE = 2
    FLEXIV_MODE_NRT_CARTESIAN = 4
    FLEXIV_MODE_NRT_PLAN_EXEC = 5
    FLEXIV_GRIPPER_MOVE = 1
    FLEXIV_GRIPPER_GRASP = 2
    FLEXIV_FAULT_NONE = 0

class FlexivOperationalModeCmd:
    MAGIC = 1464994817
    WIRE_BYTES = 24
    def __init__(self, rdk_mode_code=2, enable_drive_bit=1, clear_fault_bit=1, plan_index_id=0, watchdog_ms=100):
        self.rdk_mode_code = rdk_mode_code
        self.enable_drive_bit = enable_drive_bit
        self.clear_fault_bit = clear_fault_bit
        self.plan_index_id = plan_index_id
        self.watchdog_ms = watchdog_ms
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.rdk_mode_code, int) and not isinstance(self.rdk_mode_code, bool) and 0 <= self.rdk_mode_code <= 7 and isinstance(self.enable_drive_bit, int) and not isinstance(self.enable_drive_bit, bool) and 0 <= self.enable_drive_bit <= 1 and isinstance(self.clear_fault_bit, int) and not isinstance(self.clear_fault_bit, bool) and 0 <= self.clear_fault_bit <= 1 and isinstance(self.plan_index_id, int) and not isinstance(self.plan_index_id, bool) and 0 <= self.plan_index_id <= 255 and isinstance(self.watchdog_ms, int) and not isinstance(self.watchdog_ms, bool) and 1 <= self.watchdog_ms <= 2000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.rdk_mode_code, self.enable_drive_bit, self.clear_fault_bit, self.plan_index_id, self.watchdog_ms)
        if out is not None:
            if len(out) < 24: return -1
            out[:24] = raw; return 24
        return raw
    @classmethod
    def decode(cls, data):
        if isinstance(data, (bytes, bytearray, memoryview)): b = bytes(data)
        elif isinstance(data, (list, tuple)) and len(data) == 24 and all(isinstance(x, int) and not isinstance(x, bool) and 0 <= x <= 255 for x in data): b = bytes(data)
        else: return None
        if len(b) != 24: return None
        mg, v0, v1, v2, v3, v4 = struct.unpack('<6i', b)
        if mg != cls.MAGIC: return None
        r = cls(rdk_mode_code=v0, enable_drive_bit=v1, clear_fault_bit=v2, plan_index_id=v3, watchdog_ms=v4)
        return r if r.validate() else None

class FlexivRtJointTorqueCmd:
    MAGIC = 1464994818
    WIRE_BYTES = 24
    def __init__(self, control_mode_code=2, axis_index=3, pos_q_mrad=400, torque_mnm=6500, max_vel_mrad_s=1500):
        self.control_mode_code = control_mode_code
        self.axis_index = axis_index
        self.pos_q_mrad = pos_q_mrad
        self.torque_mnm = torque_mnm
        self.max_vel_mrad_s = max_vel_mrad_s
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.control_mode_code, int) and not isinstance(self.control_mode_code, bool) and 1 <= self.control_mode_code <= 3 and isinstance(self.axis_index, int) and not isinstance(self.axis_index, bool) and 0 <= self.axis_index <= 6 and isinstance(self.pos_q_mrad, int) and not isinstance(self.pos_q_mrad, bool) and -3142 <= self.pos_q_mrad <= 3142 and isinstance(self.torque_mnm, int) and not isinstance(self.torque_mnm, bool) and -120000 <= self.torque_mnm <= 120000 and isinstance(self.max_vel_mrad_s, int) and not isinstance(self.max_vel_mrad_s, bool) and 50 <= self.max_vel_mrad_s <= 4000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.control_mode_code, self.axis_index, self.pos_q_mrad, self.torque_mnm, self.max_vel_mrad_s)
        if out is not None:
            if len(out) < 24: return -1
            out[:24] = raw; return 24
        return raw
    @classmethod
    def decode(cls, data):
        if isinstance(data, (bytes, bytearray, memoryview)): b = bytes(data)
        elif isinstance(data, (list, tuple)) and len(data) == 24 and all(isinstance(x, int) and not isinstance(x, bool) and 0 <= x <= 255 for x in data): b = bytes(data)
        else: return None
        if len(b) != 24: return None
        mg, v0, v1, v2, v3, v4 = struct.unpack('<6i', b)
        if mg != cls.MAGIC: return None
        r = cls(control_mode_code=v0, axis_index=v1, pos_q_mrad=v2, torque_mnm=v3, max_vel_mrad_s=v4)
        return r if r.validate() else None

class FlexivCartesianImpedanceCmd:
    MAGIC = 1464994819
    WIRE_BYTES = 24
    def __init__(self, gripper_op_code=2, width_um=42000, force_limit_mn=25000, trans_stiff_n_m=2500, do_port_mask=1):
        self.gripper_op_code = gripper_op_code
        self.width_um = width_um
        self.force_limit_mn = force_limit_mn
        self.trans_stiff_n_m = trans_stiff_n_m
        self.do_port_mask = do_port_mask
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.gripper_op_code, int) and not isinstance(self.gripper_op_code, bool) and 0 <= self.gripper_op_code <= 3 and isinstance(self.width_um, int) and not isinstance(self.width_um, bool) and 0 <= self.width_um <= 100000 and isinstance(self.force_limit_mn, int) and not isinstance(self.force_limit_mn, bool) and 1000 <= self.force_limit_mn <= 60000 and isinstance(self.trans_stiff_n_m, int) and not isinstance(self.trans_stiff_n_m, bool) and 100 <= self.trans_stiff_n_m <= 10000 and isinstance(self.do_port_mask, int) and not isinstance(self.do_port_mask, bool) and 0 <= self.do_port_mask <= 65535)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.gripper_op_code, self.width_um, self.force_limit_mn, self.trans_stiff_n_m, self.do_port_mask)
        if out is not None:
            if len(out) < 24: return -1
            out[:24] = raw; return 24
        return raw
    @classmethod
    def decode(cls, data):
        if isinstance(data, (bytes, bytearray, memoryview)): b = bytes(data)
        elif isinstance(data, (list, tuple)) and len(data) == 24 and all(isinstance(x, int) and not isinstance(x, bool) and 0 <= x <= 255 for x in data): b = bytes(data)
        else: return None
        if len(b) != 24: return None
        mg, v0, v1, v2, v3, v4 = struct.unpack('<6i', b)
        if mg != cls.MAGIC: return None
        r = cls(gripper_op_code=v0, width_um=v1, force_limit_mn=v2, trans_stiff_n_m=v3, do_port_mask=v4)
        return r if r.validate() else None

class FlexivRobotStatesTelemetry:
    MAGIC = 1464994820
    WIRE_BYTES = 24
    def __init__(self, rdk_mode_code=2, fault_state_bit=0, joint_q_mrad=398, ext_force_mn=1250, digital_in_mask=5):
        self.rdk_mode_code = rdk_mode_code
        self.fault_state_bit = fault_state_bit
        self.joint_q_mrad = joint_q_mrad
        self.ext_force_mn = ext_force_mn
        self.digital_in_mask = digital_in_mask
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.rdk_mode_code, int) and not isinstance(self.rdk_mode_code, bool) and 0 <= self.rdk_mode_code <= 7 and isinstance(self.fault_state_bit, int) and not isinstance(self.fault_state_bit, bool) and 0 <= self.fault_state_bit <= 1 and isinstance(self.joint_q_mrad, int) and not isinstance(self.joint_q_mrad, bool) and -3142 <= self.joint_q_mrad <= 3142 and isinstance(self.ext_force_mn, int) and not isinstance(self.ext_force_mn, bool) and -200000 <= self.ext_force_mn <= 200000 and isinstance(self.digital_in_mask, int) and not isinstance(self.digital_in_mask, bool) and 0 <= self.digital_in_mask <= 65535)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.rdk_mode_code, self.fault_state_bit, self.joint_q_mrad, self.ext_force_mn, self.digital_in_mask)
        if out is not None:
            if len(out) < 24: return -1
            out[:24] = raw; return 24
        return raw
    @classmethod
    def decode(cls, data):
        if isinstance(data, (bytes, bytearray, memoryview)): b = bytes(data)
        elif isinstance(data, (list, tuple)) and len(data) == 24 and all(isinstance(x, int) and not isinstance(x, bool) and 0 <= x <= 255 for x in data): b = bytes(data)
        else: return None
        if len(b) != 24: return None
        mg, v0, v1, v2, v3, v4 = struct.unpack('<6i', b)
        if mg != cls.MAGIC: return None
        r = cls(rdk_mode_code=v0, fault_state_bit=v1, joint_q_mrad=v2, ext_force_mn=v3, digital_in_mask=v4)
        return r if r.validate() else None

class FlexivModeLifecycleClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def enable_and_set_rdk_mode(self, cmd, *, capacity=256):
        if not isinstance(cmd, FlexivOperationalModeCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class FlexivRtTorqueMotionClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def stream_joint_torque_command(self, cmd, *, capacity=256):
        if not isinstance(cmd, FlexivRtJointTorqueCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class FlexivCartesianGripperClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def set_cartesian_stiffness_and_gripper(self, cmd, *, capacity=256):
        if not isinstance(cmd, FlexivCartesianImpedanceCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class FlexivRobotStatesClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def decode_robot_states_and_digital_io(self, cmd, *, capacity=256):
        if not isinstance(cmd, FlexivRobotStatesTelemetry) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_feedback_seq(seq, wire, capacity=capacity)

MUJOCO_SUBMIT_BYTES = 288
MUJOCO_RESULT_BYTES = 40
MUJOCO_STATUS_OUT_OF_RANGE = 13
MUJOCO_NQ = 7
MUJOCO_NV = 7
MUJOCO_NU = 7
MUJOCO_DIRECT_STEPS = 128
_NATIVE_METHOD_CHUNKS = [
    ",Gripper.getGripperStates,Gripper.grasp,Gripper.move,Gripper.stop,Model.getCoriolisForce,Model.getCoriolisMatrix,Model.getGravityForce,Model.getJacobian,Model.getJacobianDot,Model.getMassMatrix,Model.reload,Model.update,Robot.clearFault,Robot.connect,Robot.disconnect,Robot.enable,Robot.executePlan,Robot.executePrimitive,Robot.getGlobalVariables,Robot.getMode,Robot.getPlanInfo,Robot.getPlanNameList,Robot.getPrimitiveStates,Robot.info,Robot.isBusy,Robot.isConnected,Robot.isEnablingButtonPressed,Robot.isEstopReleased,Robot.isFault,Robot.isOperational,Robot.isRecoveryState,Robot.isStopped,Robot.pausePlan,Robot.readDigitalInput,Robot.resetCartesianStiffness,Robot.resetMaxContactWrench,Robot.resetNullSpacePosture,Robot.runAutoRecovery,Robot.sendCartesianMotionForce,Robot.sendJointPosition,Robot.setCartesianStiffness,Robot.setForceControlAxis,Robot.setForceControlFrame,Robot.setGlobalVariables,Robot.setMaxContactWrench,Robot.setMode,Robot.setNullSpacePosture,Robot.setPassiveForceControl,Robot.stop,Robot.switchTcp,Robot.writeDigitalOutput,getRobotStates,streamCartesianMotionForce,streamJointPosition,streamJointTorque,",
]
_NATIVE_GROUP_CHUNKS = [
    ",flexiv_rdk,",
]
def has_native_method(name):
    if not isinstance(name, str) or not name or ',' in name: return False
    needle = ',' + name + ','
    return any(needle in ch for ch in _NATIVE_METHOD_CHUNKS)
def has_native_group(name):
    if not isinstance(name, str) or not name or ',' in name: return False
    needle = ',' + name + ','
    return any(needle in ch for ch in _NATIVE_GROUP_CHUNKS)
_MUJOCO_SUBMIT_TEMPLATE_288 = bytes([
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
])
def _wros_is_int(v): return isinstance(v, int) and not isinstance(v, bool)
def _wros_is_u64(v): return isinstance(v, int) and not isinstance(v, bool) and 0 <= v <= 0xffffffffffffffff
def mujoco_admit_target_mrad(angle_mrad):
    return _wros_is_int(angle_mrad) and -1000 <= angle_mrad <= 1000
def mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s):
    if not (_wros_is_int(target_mrad) and _wros_is_int(qpos_mrad) and _wros_is_int(qvel_mrad_s)): return None
    num = 2000 * (target_mrad - qpos_mrad) - 100 * qvel_mrad_s
    q = (num // 1000) if num >= 0 else -((-num) // 1000)
    if q > 1000: return 1000
    if q < -1000: return -1000
    return q
def mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out=None):
    if not (_wros_is_u64(seq) and _wros_is_u64(deadline_ns) and mujoco_admit_target_mrad(angle_mrad)):
        return -1 if out is not None else None
    buf = bytearray(_MUJOCO_SUBMIT_TEMPLATE_288)
    struct.pack_into('<Q', buf, 0, seq)
    struct.pack_into('<Q', buf, 8, deadline_ns)
    struct.pack_into('<Q', buf, 32, seq)
    struct.pack_into('<d', buf, 256, angle_mrad / 1000.0)
    struct.pack_into('<Q', buf, 280, deadline_ns)
    if out is not None:
        if not isinstance(out, (bytearray, memoryview)) or len(out) < 288: return -1
        try: out[:288] = buf
        except TypeError: return -1
        return 288
    return bytes(buf)
def mujoco_decode_driver_result(frame):
    if isinstance(frame, (bytes, bytearray, memoryview)): b = frame
    elif isinstance(frame, (list, tuple)) and len(frame) >= 24 and all(_wros_is_int(x) and 0 <= x <= 255 for x in frame[:24]): b = bytes(frame[:24])
    else: return None
    if len(b) < 24: return None
    st, bl, sq = struct.unpack_from('<3Q', b, 0)
    return {'remote_status': st, 'body_len': bl, 'echoed_seq': sq}
