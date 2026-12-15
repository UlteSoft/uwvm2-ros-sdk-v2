"""Complete CPython WasmMTE platform extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for fourier."""
import struct
from _uwros_runtime import raw as _raw
from uwrosv2.memory import Buffer
import fourier_observation as _obs

EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.fourier.v1"
DEFAULT_VERSION = 262401
DEFAULT_PROFILE_ID = 2370013281
HAS_PROFILE = True
HAS_RT = False
BIG_ENDIAN_CDR_FLAG = 1 << 32
RMW_BUFFER_FLAG = 1 << 33
PROFILE_COUNT = 107
WIRE_TYPE_COUNT = 45
OFFICIAL_RECORD_COUNT = 45
OFFICIAL_CONSTANT_COUNT = 13
ROUTE_COUNT = 7172
ROUTE_SAMPLE_COUNT = 16
FEEDBACK_ROUTE_COUNT = 229
COMMAND_ROUTE_COUNT = 6943
RT_OP_COUNT = 0
NATIVE_METHOD_COUNT = 16
SAMPLE_FRAME = bytes([74, 190, 197, 47, 23, 237, 209, 31, 0, 0, 0, 1, 0, 0, 0, 6, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 191, 192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 208, 0, 0, 0, 0, 0, 0, 63, 232, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])

class Profiles:
    PROFILE_AURORA_CLIENT_0_1_1 = 2892376631
    PROFILE_AURORA_CLIENT_0_1_8 = 2741378060
    PROFILE_AURORA_1_3_0 = 2011830247
    PROFILE_AURORA_1_3_0_MAIN = 2376261751
    PROFILE_AURORA_4_0_6 = 3978289731
    PROFILE_AURORA_4_0_6_INTEGRATION = 4240708892
    PROFILE_AURORA_4_1_0 = 2353235662
    PROFILE_AURORA_4_1_1 = 2370013281
    PROFILE_AURORA_4_1_1_PREMERGE = 3803469215
    PROFILE_DEXHAND_0_2_2 = 2943553531
    PROFILE_DEXHAND_0_2_4 = 3044219245
    PROFILE_DHX_0_0_2 = 1420821209
    PROFILE_DYNALINK_GR1_0_0_0 = 1436029982
    PROFILE_DYNALINK_GR2_0_0_0 = 1218649427
    PROFILE_DYNALINK_M4_0_0_0 = 1017925311
    PROFILE_DYNALINK_N1_4_0_0 = 3786196247
    PROFILE_FSA_CPP_2_0_0_2 = 1514622335
    PROFILE_FSA_CPP_3_0_0_15 = 411255628
    PROFILE_FSA_0_1_1 = 578879137
    PROFILE_FSA_0_2_4 = 3668693491
    PROFILE_FSA_0_2_6 = 3702248729
    PROFILE_FSA_0_2_7 = 3685471110
    PROFILE_FSA_0_2_8 = 3870024919
    PROFILE_FSA_0_2_9 = 3853247300
    PROFILE_FSA_0_3_1 = 4174293867
    PROFILE_FSA_0_3_10 = 139968577
    PROFILE_FSA_0_3_11 = 123190958
    PROFILE_FSA_0_3_12 = 106413339
    PROFILE_FSA_0_3_13 = 89635720
    PROFILE_FSA_0_3_14 = 207079053
    PROFILE_FSA_0_3_15 = 190301434
    PROFILE_FSA_0_3_16 = 173523815
    PROFILE_FSA_0_3_17 = 156746196
    PROFILE_FSA_0_3_2 = 4191071486
    PROFILE_FSA_0_3_3 = 4207849105
    PROFILE_FSA_0_3_6 = 4258181962
    PROFILE_FSA_0_3_7 = 4274959581
    PROFILE_FSA_0_3_8 = 4023295296
    PROFILE_FSA_0_3_9 = 4040072915
    PROFILE_GRX_CLIENT_0_1_0 = 2637727115
    PROFILE_GRX_CLIENT_0_1_1 = 2620949496
    PROFILE_GRX_CLIENT_0_1_1_RC_3 = 3537502543
    PROFILE_GRX_CLIENT_0_1_1_RC_6 = 3453614448
    PROFILE_GRX_CLIENT_0_1_2 = 2671282353
    PROFILE_GRX_CLIENT_0_1_3 = 2654504734
    PROFILE_GRX_CLIENT_0_1_4 = 2704837591
    PROFILE_GRX_CLIENT_0_1_5 = 2688059972
    PROFILE_GRX_CLIENT_0_2_0_DEVEL = 2570195493
    PROFILE_GRX_CLIENT_0_2_0_MAIN = 4250951320
    PROFILE_GRX_CLIENT_0_2_0A1 = 2055065136
    PROFILE_GRX_CLIENT_0_2_0A3 = 2088620374
    PROFILE_GRX_CLIENT_0_2_0A4 = 2138953231
    PROFILE_GRX_CLIENT_0_2_0A5 = 2122175612
    PROFILE_GRX_CLIENT_0_2_0A6 = 2172508469
    PROFILE_GRX_CLIENT_0_2_0A7 = 2155730850
    PROFILE_GRX_CLIENT_0_2_0A8 = 2206063707
    PROFILE_GRX_DDS_0_1_0B0 = 89502285
    PROFILE_GRX_DDS_0_1_2B0 = 3666791687
    PROFILE_GRX_DDS_0_1_3B0 = 3818782136
    PROFILE_GRX_DDS_0_1_4B0 = 1216222561
    PROFILE_GRX_DDS_0_1_5B0 = 3795812666
    PROFILE_GRX_DDS_0_1_6B0 = 2645976731
    PROFILE_GRX_DDS_0_1_7B0 = 660877708
    PROFILE_GRX_DDS_0_1_8B0 = 2353285429
    PROFILE_GRX_DDS_0_1_9B0 = 627565646
    PROFILE_GRX_DDS_0_2_1A0 = 2549930728
    PROFILE_GRX_DDS_0_2_2A0 = 1206630649
    PROFILE_GRX_DDS_0_2_3A0 = 986543986
    PROFILE_GRX_DDS_0_2_3B0 = 885731177
    PROFILE_GRX_DDS_0_2_4A0 = 1643297115
    PROFILE_GRX_DDS_0_2_4B0 = 3488290752
    PROFILE_GRX_DDS_0_2_5_DEV1 = 3026990059
    PROFILE_GRX_DDS_0_2_5B0 = 1178422479
    PROFILE_GRX_DDS_0_2_6_DEV1 = 3331445604
    PROFILE_GRX_DDS_0_2_6_DEV2 = 3381778461
    PROFILE_GRX_DDS_0_2_6B0 = 2328258414
    PROFILE_GRX_DDS_0_2_7A0 = 2007358942
    PROFILE_GRX_DDS_0_2_7B0 = 1906546133
    PROFILE_GRX_DDS_0_2_8_DEV1 = 962966290
    PROFILE_GRX_DDS_0_2_8A0 = 2622535367
    PROFILE_GRX_DDS_0_2_8B0 = 172561708
    PROFILE_GRX_DEPLOY_0_0_0 = 1209231448
    PROFILE_NOETIC_0_0_0 = 2478883527
    PROFILE_NOETIC_0_0_0_FEATURE_STAND = 3090560993
    PROFILE_ROCS_1_1_3 = 2261680913
    PROFILE_ROCS_1_1_4 = 2278458532
    PROFILE_ROCS_1_2_0 = 341653109
    PROFILE_ROCS_1_2_1 = 324875490
    PROFILE_ROCS_1_2_2 = 308097871
    PROFILE_ROCS_1_2_3 = 291320252
    PROFILE_ROCS_1_2_4 = 274542633
    PROFILE_ROCS_1_2_6 = 240987395
    PROFILE_ROCS_1_2_7 = 224209776
    PROFILE_ROCS_1_2_8 = 475874061
    PROFILE_ROCS_1_3_0 = 2910900622
    PROFILE_ROCS_1_3_1 = 2927678241
    PROFILE_ROCS_1_3_10 = 3318498243
    PROFILE_ROCS_1_3_11 = 3301720624
    PROFILE_ROCS_1_3_2 = 2877345384
    PROFILE_ROCS_1_3_3 = 2894123003
    PROFILE_ROCS_1_3_4 = 2978011098
    PROFILE_ROCS_1_3_5 = 2994788717
    PROFILE_ROCS_1_3_6 = 2944455860
    PROFILE_ROCS_1_3_7 = 2961233479
    PROFILE_ROCS_1_3_8 = 2776679670
    PROFILE_ROCS_1_3_9 = 2793457289
    PROFILE_WEBOTS_0_0_1 = 2437704512

class WireTypes:
    WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE_RESULT = 55612778
    WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND = 266683178
    WIRE_TYPE_FOURIER_AURORA_MSG_LEASERESULT = 291363906
    WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES_RESULT = 330320585
    WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODEENTRY = 365132990
    WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND_RESULT = 439292324
    WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTMATCHSTATUS = 533032029
    WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND_RESULT = 576723152
    WIRE_TYPE_FOURIER_AURORA_MSG_MESSAGEHEADER = 769455799
    WIRE_TYPE_FOURIER_BRIDGE_MSG_RESULT = 869664793
    WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE_RESULT = 995209720
    WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA = 1180376929
    WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES = 1188020143
    WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANSTATEENTRY = 1201726192
    WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA = 1260248895
    WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE = 1520577427
    WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND = 1602578552
    WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE = 1616528380
    WIRE_TYPE_FOURIER_AURORA_MSG_ROBOTINFO = 1764886989
    WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLLERPARAM = 1799113704
    WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA_RESULT = 1983510070
    WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATEENTRY = 2112844464
    WIRE_TYPE_FOURIER_AURORA_MSG_STATEINFO = 2245434116
    WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE = 2283311854
    WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPSTATE = 2375212114
    WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANCOMMAND = 2486149816
    WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE = 2565791024
    WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND_RESULT = 2728161305
    WIRE_TYPE_FOURIER_AURORA_MSG_OPERATIONRESULT = 2734410941
    WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND = 2788916863
    WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE_RESULT = 2954359500
    WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND = 3088926404
    WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA_RESULT = 3236017369
    WIRE_TYPE_FOURIER_AURORA_MSG_GROUPOVERRIDEPARAM = 3236428031
    WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTSTATUS = 3326552388
    WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND_RESULT = 3355762774
    WIRE_TYPE_FOURIER_AURORA_MSG_CONNECTIONOPTIONS = 3577675531
    WIRE_TYPE_FOURIER_AURORA_MSG_LEASEOPTION = 3627151910
    WIRE_TYPE_FOURIER_AURORA_MSG_AUTHORITYRESOURCESTATUS = 4017605162
    WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE_RESULT = 4069950077
    WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA_RESULT = 4158059459
    WIRE_TYPE_FOURIER_AURORA_MSG_JOINTCOMMAND = 4186617398
    WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPCOMMAND = 4189478350
    WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA = 4255332106
    WIRE_TYPE_FOURIER_BRIDGE_MSG_ARGUMENTS = 4294830324

class OfficialConstants:
    CONST_FOURIER_FSMSTATE_PASSIVE = 0
    CONST_FOURIER_FSMSTATE_PD_STAND = 1
    CONST_FOURIER_FSMSTATE_WALK = 2
    CONST_FOURIER_FSMSTATE_RL_LOCOMOTION = 10
    CONST_FOURIER_UPPERBODYMODE_IDLE = 0
    CONST_FOURIER_UPPERBODYMODE_ACTUATED = 1
    CONST_FOURIER_HANDSIDE_LEFT = 0
    CONST_FOURIER_HANDSIDE_RIGHT = 1
    CONST_FOURIER_CONTROLMODE_TORQUE = 0
    CONST_FOURIER_CONTROLMODE_VELOCITY = 1
    CONST_FOURIER_CONTROLMODE_POSITION = 2
    CONST_FOURIER_CONTROLMODE_PD_IMPEDANCE = 3
    CONST_FOURIER_AURORASTATUS_OK = 0

OFFICIAL_RECORDS = (
    "fourier_aurora/msg/AuroraState", "fourier_aurora/msg/AuroraState_Result", "fourier_aurora/msg/AuthorityResourceStatus", "fourier_aurora/msg/BaseData",
    "fourier_aurora/msg/BaseData_Result", "fourier_aurora/msg/CartesianCommand", "fourier_aurora/msg/CartesianStateEntry", "fourier_aurora/msg/ConnectionOptions",
    "fourier_aurora/msg/ContactData", "fourier_aurora/msg/ContactData_Result", "fourier_aurora/msg/ControlGroupCommand", "fourier_aurora/msg/ControlGroupCommand_Result",
    "fourier_aurora/msg/ControlGroupState", "fourier_aurora/msg/ControlGroupStateEntry", "fourier_aurora/msg/ControlGroupState_Result", "fourier_aurora/msg/ControllerParam",
    "fourier_aurora/msg/EndpointMatchStatus", "fourier_aurora/msg/EndpointStatus", "fourier_aurora/msg/ErrorCodeEntry", "fourier_aurora/msg/ErrorCodes",
    "fourier_aurora/msg/ErrorCodes_Result", "fourier_aurora/msg/EstimatorData", "fourier_aurora/msg/EstimatorData_Result", "fourier_aurora/msg/GroupOverrideParam",
    "fourier_aurora/msg/JointCommand", "fourier_aurora/msg/LeaseOption", "fourier_aurora/msg/LeaseResult", "fourier_aurora/msg/MessageHeader",
    "fourier_aurora/msg/MotionCommand", "fourier_aurora/msg/MotionCommand_Result", "fourier_aurora/msg/MotionState", "fourier_aurora/msg/MotionState_Result",
    "fourier_aurora/msg/MotorConfigurationCommand", "fourier_aurora/msg/MotorConfigurationCommand_Result", "fourier_aurora/msg/MotorConfigurationGroupCommand", "fourier_aurora/msg/MotorConfigurationGroupState",
    "fourier_aurora/msg/MotorConfigurationState", "fourier_aurora/msg/MotorConfigurationState_Result", "fourier_aurora/msg/OperationResult", "fourier_aurora/msg/RobotInfo",
    "fourier_aurora/msg/StateInfo", "fourier_aurora/msg/SubControllerCommand", "fourier_aurora/msg/SubControllerCommand_Result", "fourier_bridge/msg/Arguments",
    "fourier_bridge/msg/Result"
)
ROUTES = (
    "/aurora_state", "/base_data_pub", "/contact_data_pub", "/dds/aurora_state",
    "/dds/base_data_pub", "/dds/contact_data_pub", "/fourier_aurora_client/AuroraClient/get_base_data", "/fourier_aurora_client/AuroraClient/get_cartesian_state",
    "/fourier_aurora_client/AuroraClient/get_contact_data", "/fourier_aurora_client/AuroraClient/get_fsm_state", "/fourier_aurora_client/AuroraClient/get_group_state", "/fourier_aurora_client/AuroraClient/close",
    "/fourier_aurora_client/AuroraClient/set_fsm_state", "/fourier_aurora_client/AuroraClient/set_joint_positions", "/fourier_aurora_client/AuroraClient/set_motor_cfg", "/fourier_aurora_client/AuroraClient/set_stand_pose"
)
FEEDBACK_ROUTES = (
    "/aurora_state", "/base_data_pub", "/contact_data_pub", "/dds/aurora_state",
    "/dds/base_data_pub", "/dds/contact_data_pub"
)
COMMAND_ROUTES = (
    "/fourier_aurora_client/AuroraClient/get_base_data", "/fourier_aurora_client/AuroraClient/get_cartesian_state", "/fourier_aurora_client/AuroraClient/get_contact_data", "/fourier_aurora_client/AuroraClient/get_fsm_state",
    "/fourier_aurora_client/AuroraClient/get_group_state", "/fourier_aurora_client/AuroraClient/close", "/fourier_aurora_client/AuroraClient/set_fsm_state", "/fourier_aurora_client/AuroraClient/set_joint_positions",
    "/fourier_aurora_client/AuroraClient/set_motor_cfg", "/fourier_aurora_client/AuroraClient/set_stand_pose"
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
_OBS_REQS = ((0, 0, _obs._S_timestamp_LE, _obs._S_timestamp_BE, False), (2, 1, _obs._S_q_LE, _obs._S_q_BE, False), (3, 1, _obs._S_q_dot_LE, _obs._S_q_dot_BE, False), (7, 0, _obs._S_lf_touch_LE, _obs._S_lf_touch_BE, False), (8, 0, _obs._S_rf_touch_LE, _obs._S_rf_touch_BE, False),)
_ENC_ST_0 = struct.Struct('>q')
_ENC_ST_1 = struct.Struct('>d')
_ENC_ST_2 = struct.Struct('>d')
_ENC_ST_3 = struct.Struct('>d')
_ENC_ST_4 = struct.Struct('>d')

class ObservationRecord:
    __slots__ = ('__dict__', '_wire', '_positions')
    def __init__(self, timestamp=4294967302, q=-0.125, q_dot=0.5, lf_touch=0.25, rf_touch=0.75):
        self._wire, self._positions = SAMPLE_FRAME, None
        self.timestamp = timestamp
        self.q = q
        self.q_dot = q_dot
        self.lf_touch = lf_touch
        self.rf_touch = rf_touch

    @classmethod
    def sample(cls):
        return cls()

    @classmethod
    def decode(cls, data):
        if not isinstance(data, (bytes, bytearray, memoryview)):
            return None
        data = bytes(data)
        positions = [None] * len(_OBS_REQS)
        vals = _obs.project_batch_raw(data, 2, _OBS_REQS, positions)
        if vals is None:
            return None
        rec = cls.__new__(cls)
        rec._wire, rec._positions = data, tuple(positions)
        rec.timestamp = vals[0]
        rec.q = vals[1]
        rec.q_dot = vals[2]
        rec.lf_touch = vals[3]
        rec.rf_touch = vals[4]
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
        pos, big = self._positions[0] if self._positions else (8, True)
        _ENC_ST_0.pack_into(buf, pos, self.timestamp)
        if big != True:
            buf[pos:pos+8] = buf[pos:pos+8][::-1]
        pos, big = self._positions[1] if self._positions else (28, True)
        _ENC_ST_1.pack_into(buf, pos, self.q)
        if big != True:
            buf[pos:pos+8] = buf[pos:pos+8][::-1]
        pos, big = self._positions[2] if self._positions else (44, True)
        _ENC_ST_2.pack_into(buf, pos, self.q_dot)
        if big != True:
            buf[pos:pos+8] = buf[pos:pos+8][::-1]
        pos, big = self._positions[3] if self._positions else (132, True)
        _ENC_ST_3.pack_into(buf, pos, self.lf_touch)
        if big != True:
            buf[pos:pos+8] = buf[pos:pos+8][::-1]
        pos, big = self._positions[4] if self._positions else (140, True)
        _ENC_ST_4.pack_into(buf, pos, self.rf_touch)
        if big != True:
            buf[pos:pos+8] = buf[pos:pos+8][::-1]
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

_INDEXED_OPS = ('fourier.wire.encode', 'fourier.wire.decode', 'fourier.feedback.submit', 'fourier.feedback.take', 'fourier.command.submit', 'fourier.command.result')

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

    def version(self): return _raw("fourier.version")
    def profile(self): return _raw("fourier.profile")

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
        return self._call_io("fourier.wire.encode", sel, src, capacity)

    def decode_wire(self, type_id, src, *, rmw_buffer=False, capacity=512):
        sel = (int(type_id) & 0xFFFFFFFF) | (RMW_BUFFER_FLAG if rmw_buffer else 0)
        return self._call_io("fourier.wire.decode", sel, src, capacity)
    def feedback_submit(self, req, *, capacity=256): return self._call_io("fourier.feedback.submit", self.capability, req, capacity)
    def feedback_take(self, req, *, capacity=256): return self._call_io("fourier.feedback.take", self.capability, req, capacity)
    def command_submit(self, req, *, capacity=256): return self._call_io("fourier.command.submit", self.capability, req, capacity)
    def command_result(self, req, *, capacity=256): return self._call_io("fourier.command.result", self.capability, req, capacity)
    def submit_command_seq(self, seq, payload=b'', *, capacity=256): return self.command_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def submit_feedback_seq(self, seq, payload=b'', *, capacity=256): return self.feedback_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def encode_observation_wire(self, rec, type_id, *, big_endian=False, capacity=512):
        raw = rec.encode()
        return (22, b'', 0) if raw is None else self.encode_wire(type_id, raw, big_endian=big_endian, capacity=capacity)
    def decode_observation(self, data): return ObservationRecord.decode(data)
    def encode_observation(self, rec, out=None): return rec.encode(out)

DOMAIN_DOF = 32
DOMAIN_CONTROL_HZ = 500
class DomainEnums:
    FOURIER_FSM_PASSIVE = 0
    FOURIER_FSM_STAND_UP = 1
    FOURIER_FSM_WALK = 2
    FOURIER_FSM_RL_CONTROL = 10
    FOURIER_PD_LOW_LEVEL = 1
    FOURIER_HAND_LEFT = 0
    FOURIER_HAND_RIGHT = 1
    FOURIER_UPPER_ACTIVE = 1

class FourierFsmStateCmd:
    MAGIC = 1464995073
    WIRE_BYTES = 24
    def __init__(self, fsm_state_code=2, upper_mode_code=1, vx_cmd_mm_s=500, vyaw_mrad_s=0, safety_stand_bit=1):
        self.fsm_state_code = fsm_state_code
        self.upper_mode_code = upper_mode_code
        self.vx_cmd_mm_s = vx_cmd_mm_s
        self.vyaw_mrad_s = vyaw_mrad_s
        self.safety_stand_bit = safety_stand_bit
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.fsm_state_code, int) and not isinstance(self.fsm_state_code, bool) and 0 <= self.fsm_state_code <= 12 and isinstance(self.upper_mode_code, int) and not isinstance(self.upper_mode_code, bool) and 0 <= self.upper_mode_code <= 4 and isinstance(self.vx_cmd_mm_s, int) and not isinstance(self.vx_cmd_mm_s, bool) and -1500 <= self.vx_cmd_mm_s <= 2000 and isinstance(self.vyaw_mrad_s, int) and not isinstance(self.vyaw_mrad_s, bool) and -1500 <= self.vyaw_mrad_s <= 1500 and isinstance(self.safety_stand_bit, int) and not isinstance(self.safety_stand_bit, bool) and 0 <= self.safety_stand_bit <= 1)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.fsm_state_code, self.upper_mode_code, self.vx_cmd_mm_s, self.vyaw_mrad_s, self.safety_stand_bit)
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
        r = cls(fsm_state_code=v0, upper_mode_code=v1, vx_cmd_mm_s=v2, vyaw_mrad_s=v3, safety_stand_bit=v4)
        return r if r.validate() else None

class FourierWholeBodyPdCmd:
    MAGIC = 1464995074
    WIRE_BYTES = 24
    def __init__(self, body_segment_code=0, joint_index=5, q_des_mrad=250, dq_des_mrad_s=400, kp_gain_milli=120000):
        self.body_segment_code = body_segment_code
        self.joint_index = joint_index
        self.q_des_mrad = q_des_mrad
        self.dq_des_mrad_s = dq_des_mrad_s
        self.kp_gain_milli = kp_gain_milli
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.body_segment_code, int) and not isinstance(self.body_segment_code, bool) and 0 <= self.body_segment_code <= 4 and isinstance(self.joint_index, int) and not isinstance(self.joint_index, bool) and 0 <= self.joint_index <= 31 and isinstance(self.q_des_mrad, int) and not isinstance(self.q_des_mrad, bool) and -3142 <= self.q_des_mrad <= 3142 and isinstance(self.dq_des_mrad_s, int) and not isinstance(self.dq_des_mrad_s, bool) and -8000 <= self.dq_des_mrad_s <= 8000 and isinstance(self.kp_gain_milli, int) and not isinstance(self.kp_gain_milli, bool) and 0 <= self.kp_gain_milli <= 600000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.body_segment_code, self.joint_index, self.q_des_mrad, self.dq_des_mrad_s, self.kp_gain_milli)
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
        r = cls(body_segment_code=v0, joint_index=v1, q_des_mrad=v2, dq_des_mrad_s=v3, kp_gain_milli=v4)
        return r if r.validate() else None

class FourierDexHandCmd:
    MAGIC = 1464995075
    WIRE_BYTES = 24
    def __init__(self, hand_side_code=1, finger_idx=0, angle_permille=650, force_cap_mn=6000, speed_permille=500):
        self.hand_side_code = hand_side_code
        self.finger_idx = finger_idx
        self.angle_permille = angle_permille
        self.force_cap_mn = force_cap_mn
        self.speed_permille = speed_permille
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.hand_side_code, int) and not isinstance(self.hand_side_code, bool) and 0 <= self.hand_side_code <= 1 and isinstance(self.finger_idx, int) and not isinstance(self.finger_idx, bool) and 0 <= self.finger_idx <= 5 and isinstance(self.angle_permille, int) and not isinstance(self.angle_permille, bool) and 0 <= self.angle_permille <= 1000 and isinstance(self.force_cap_mn, int) and not isinstance(self.force_cap_mn, bool) and 200 <= self.force_cap_mn <= 20000 and isinstance(self.speed_permille, int) and not isinstance(self.speed_permille, bool) and 10 <= self.speed_permille <= 1000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.hand_side_code, self.finger_idx, self.angle_permille, self.force_cap_mn, self.speed_permille)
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
        r = cls(hand_side_code=v0, finger_idx=v1, angle_permille=v2, force_cap_mn=v3, speed_permille=v4)
        return r if r.validate() else None

class FourierAuroraTelemetry:
    MAGIC = 1464995076
    WIRE_BYTES = 24
    def __init__(self, fsm_state_code=2, base_vx_mm_s=495, joint_q_mrad=248, imu_pitch_mrad=15, batt_soc_pct=91):
        self.fsm_state_code = fsm_state_code
        self.base_vx_mm_s = base_vx_mm_s
        self.joint_q_mrad = joint_q_mrad
        self.imu_pitch_mrad = imu_pitch_mrad
        self.batt_soc_pct = batt_soc_pct
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.fsm_state_code, int) and not isinstance(self.fsm_state_code, bool) and 0 <= self.fsm_state_code <= 12 and isinstance(self.base_vx_mm_s, int) and not isinstance(self.base_vx_mm_s, bool) and -2000 <= self.base_vx_mm_s <= 2500 and isinstance(self.joint_q_mrad, int) and not isinstance(self.joint_q_mrad, bool) and -3142 <= self.joint_q_mrad <= 3142 and isinstance(self.imu_pitch_mrad, int) and not isinstance(self.imu_pitch_mrad, bool) and -1570 <= self.imu_pitch_mrad <= 1570 and isinstance(self.batt_soc_pct, int) and not isinstance(self.batt_soc_pct, bool) and 0 <= self.batt_soc_pct <= 100)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.fsm_state_code, self.base_vx_mm_s, self.joint_q_mrad, self.imu_pitch_mrad, self.batt_soc_pct)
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
        r = cls(fsm_state_code=v0, base_vx_mm_s=v1, joint_q_mrad=v2, imu_pitch_mrad=v3, batt_soc_pct=v4)
        return r if r.validate() else None

class FourierFsmLifecycleClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def set_aurora_fsm_state(self, cmd, *, capacity=256):
        if not isinstance(cmd, FourierFsmStateCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class FourierWholeBodyPdClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def set_joint_pd_command(self, cmd, *, capacity=256):
        if not isinstance(cmd, FourierWholeBodyPdCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class FourierDexHandClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def set_dex_hand_fingers(self, cmd, *, capacity=256):
        if not isinstance(cmd, FourierDexHandCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class FourierAuroraTelemetryClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def decode_aurora_state(self, cmd, *, capacity=256):
        if not isinstance(cmd, FourierAuroraTelemetry) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_feedback_seq(seq, wire, capacity=capacity)

MUJOCO_SUBMIT_BYTES = 288
MUJOCO_RESULT_BYTES = 40
MUJOCO_STATUS_OUT_OF_RANGE = 13
MUJOCO_NQ = 30
MUJOCO_NV = 29
MUJOCO_NU = 23
MUJOCO_DIRECT_STEPS = 128
_NATIVE_METHOD_CHUNKS = [
    ",AuroraClient::Init,AuroraClient::SetFsmState,AuroraClient::GetFsmState,AuroraClient::SetVelocityCommand,AuroraClient::SetJointPosition,AuroraClient::SetJointPd,AuroraClient::SetUpperBodyMode,AuroraClient::GetJointPosition,AuroraClient::GetJointVelocity,AuroraClient::GetJointEffort,AuroraClient::GetBaseRpy,AuroraClient::GetBaseOmega,AuroraClient::SetDexHand,AuroraClient::GetDexHandState,AuroraClient::Close,AuroraClient::GetBatteryState,",
]
_NATIVE_GROUP_CHUNKS = [
    ",fourier_aurora,lcm_wire,",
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
