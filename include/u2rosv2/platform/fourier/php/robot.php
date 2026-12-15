<?php
declare(strict_types=1);
namespace UwRosV2\Platform;
require_once __DIR__ . '/observation.php';

final class Robot {
    public const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.fourier.v1";
    public const DEFAULT_VERSION = 262401;
    public const DEFAULT_PROFILE_ID = 2370013281;
    public const HAS_PROFILE = true;
    public const HAS_RT = false;
    public const PROFILE_COUNT = 107;
    public const WIRE_TYPE_COUNT = 45;
    public const OFFICIAL_RECORD_COUNT = 45;
    public const OFFICIAL_CONSTANT_COUNT = 13;
    public const ROUTE_COUNT = 7172;
    public const ROUTE_SAMPLE_COUNT = 16;
    public const FEEDBACK_ROUTE_COUNT = 229;
    public const COMMAND_ROUTE_COUNT = 6943;
    public const RT_OP_COUNT = 0;
    public const NATIVE_METHOD_COUNT = 16;
    public const OPERATIONS = [
        "fourier.version", "fourier.profile", "fourier.wire.decode", "fourier.wire.encode",
        "fourier.feedback.submit", "fourier.feedback.take", "fourier.command.submit", "fourier.command.result"
    ];
    public const PROFILES = [
        "PROFILE_AURORA_CLIENT_0_1_1" => 2892376631, "PROFILE_AURORA_CLIENT_0_1_8" => 2741378060, "PROFILE_AURORA_1_3_0" => 2011830247, "PROFILE_AURORA_1_3_0_MAIN" => 2376261751,
        "PROFILE_AURORA_4_0_6" => 3978289731, "PROFILE_AURORA_4_0_6_INTEGRATION" => 4240708892, "PROFILE_AURORA_4_1_0" => 2353235662, "PROFILE_AURORA_4_1_1" => 2370013281,
        "PROFILE_AURORA_4_1_1_PREMERGE" => 3803469215, "PROFILE_DEXHAND_0_2_2" => 2943553531, "PROFILE_DEXHAND_0_2_4" => 3044219245, "PROFILE_DHX_0_0_2" => 1420821209,
        "PROFILE_DYNALINK_GR1_0_0_0" => 1436029982, "PROFILE_DYNALINK_GR2_0_0_0" => 1218649427, "PROFILE_DYNALINK_M4_0_0_0" => 1017925311, "PROFILE_DYNALINK_N1_4_0_0" => 3786196247,
        "PROFILE_FSA_CPP_2_0_0_2" => 1514622335, "PROFILE_FSA_CPP_3_0_0_15" => 411255628, "PROFILE_FSA_0_1_1" => 578879137, "PROFILE_FSA_0_2_4" => 3668693491,
        "PROFILE_FSA_0_2_6" => 3702248729, "PROFILE_FSA_0_2_7" => 3685471110, "PROFILE_FSA_0_2_8" => 3870024919, "PROFILE_FSA_0_2_9" => 3853247300,
        "PROFILE_FSA_0_3_1" => 4174293867, "PROFILE_FSA_0_3_10" => 139968577, "PROFILE_FSA_0_3_11" => 123190958, "PROFILE_FSA_0_3_12" => 106413339,
        "PROFILE_FSA_0_3_13" => 89635720, "PROFILE_FSA_0_3_14" => 207079053, "PROFILE_FSA_0_3_15" => 190301434, "PROFILE_FSA_0_3_16" => 173523815,
        "PROFILE_FSA_0_3_17" => 156746196, "PROFILE_FSA_0_3_2" => 4191071486, "PROFILE_FSA_0_3_3" => 4207849105, "PROFILE_FSA_0_3_6" => 4258181962,
        "PROFILE_FSA_0_3_7" => 4274959581, "PROFILE_FSA_0_3_8" => 4023295296, "PROFILE_FSA_0_3_9" => 4040072915, "PROFILE_GRX_CLIENT_0_1_0" => 2637727115,
        "PROFILE_GRX_CLIENT_0_1_1" => 2620949496, "PROFILE_GRX_CLIENT_0_1_1_RC_3" => 3537502543, "PROFILE_GRX_CLIENT_0_1_1_RC_6" => 3453614448, "PROFILE_GRX_CLIENT_0_1_2" => 2671282353,
        "PROFILE_GRX_CLIENT_0_1_3" => 2654504734, "PROFILE_GRX_CLIENT_0_1_4" => 2704837591, "PROFILE_GRX_CLIENT_0_1_5" => 2688059972, "PROFILE_GRX_CLIENT_0_2_0_DEVEL" => 2570195493,
        "PROFILE_GRX_CLIENT_0_2_0_MAIN" => 4250951320, "PROFILE_GRX_CLIENT_0_2_0A1" => 2055065136, "PROFILE_GRX_CLIENT_0_2_0A3" => 2088620374, "PROFILE_GRX_CLIENT_0_2_0A4" => 2138953231,
        "PROFILE_GRX_CLIENT_0_2_0A5" => 2122175612, "PROFILE_GRX_CLIENT_0_2_0A6" => 2172508469, "PROFILE_GRX_CLIENT_0_2_0A7" => 2155730850, "PROFILE_GRX_CLIENT_0_2_0A8" => 2206063707,
        "PROFILE_GRX_DDS_0_1_0B0" => 89502285, "PROFILE_GRX_DDS_0_1_2B0" => 3666791687, "PROFILE_GRX_DDS_0_1_3B0" => 3818782136, "PROFILE_GRX_DDS_0_1_4B0" => 1216222561,
        "PROFILE_GRX_DDS_0_1_5B0" => 3795812666, "PROFILE_GRX_DDS_0_1_6B0" => 2645976731, "PROFILE_GRX_DDS_0_1_7B0" => 660877708, "PROFILE_GRX_DDS_0_1_8B0" => 2353285429,
        "PROFILE_GRX_DDS_0_1_9B0" => 627565646, "PROFILE_GRX_DDS_0_2_1A0" => 2549930728, "PROFILE_GRX_DDS_0_2_2A0" => 1206630649, "PROFILE_GRX_DDS_0_2_3A0" => 986543986,
        "PROFILE_GRX_DDS_0_2_3B0" => 885731177, "PROFILE_GRX_DDS_0_2_4A0" => 1643297115, "PROFILE_GRX_DDS_0_2_4B0" => 3488290752, "PROFILE_GRX_DDS_0_2_5_DEV1" => 3026990059,
        "PROFILE_GRX_DDS_0_2_5B0" => 1178422479, "PROFILE_GRX_DDS_0_2_6_DEV1" => 3331445604, "PROFILE_GRX_DDS_0_2_6_DEV2" => 3381778461, "PROFILE_GRX_DDS_0_2_6B0" => 2328258414,
        "PROFILE_GRX_DDS_0_2_7A0" => 2007358942, "PROFILE_GRX_DDS_0_2_7B0" => 1906546133, "PROFILE_GRX_DDS_0_2_8_DEV1" => 962966290, "PROFILE_GRX_DDS_0_2_8A0" => 2622535367,
        "PROFILE_GRX_DDS_0_2_8B0" => 172561708, "PROFILE_GRX_DEPLOY_0_0_0" => 1209231448, "PROFILE_NOETIC_0_0_0" => 2478883527, "PROFILE_NOETIC_0_0_0_FEATURE_STAND" => 3090560993,
        "PROFILE_ROCS_1_1_3" => 2261680913, "PROFILE_ROCS_1_1_4" => 2278458532, "PROFILE_ROCS_1_2_0" => 341653109, "PROFILE_ROCS_1_2_1" => 324875490,
        "PROFILE_ROCS_1_2_2" => 308097871, "PROFILE_ROCS_1_2_3" => 291320252, "PROFILE_ROCS_1_2_4" => 274542633, "PROFILE_ROCS_1_2_6" => 240987395,
        "PROFILE_ROCS_1_2_7" => 224209776, "PROFILE_ROCS_1_2_8" => 475874061, "PROFILE_ROCS_1_3_0" => 2910900622, "PROFILE_ROCS_1_3_1" => 2927678241,
        "PROFILE_ROCS_1_3_10" => 3318498243, "PROFILE_ROCS_1_3_11" => 3301720624, "PROFILE_ROCS_1_3_2" => 2877345384, "PROFILE_ROCS_1_3_3" => 2894123003,
        "PROFILE_ROCS_1_3_4" => 2978011098, "PROFILE_ROCS_1_3_5" => 2994788717, "PROFILE_ROCS_1_3_6" => 2944455860, "PROFILE_ROCS_1_3_7" => 2961233479,
        "PROFILE_ROCS_1_3_8" => 2776679670, "PROFILE_ROCS_1_3_9" => 2793457289, "PROFILE_WEBOTS_0_0_1" => 2437704512
    ];
    public const WIRE_TYPES = [
        "WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE_RESULT" => 55612778, "WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND" => 266683178, "WIRE_TYPE_FOURIER_AURORA_MSG_LEASERESULT" => 291363906, "WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES_RESULT" => 330320585,
        "WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODEENTRY" => 365132990, "WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND_RESULT" => 439292324, "WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTMATCHSTATUS" => 533032029, "WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND_RESULT" => 576723152,
        "WIRE_TYPE_FOURIER_AURORA_MSG_MESSAGEHEADER" => 769455799, "WIRE_TYPE_FOURIER_BRIDGE_MSG_RESULT" => 869664793, "WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE_RESULT" => 995209720, "WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA" => 1180376929,
        "WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES" => 1188020143, "WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANSTATEENTRY" => 1201726192, "WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA" => 1260248895, "WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE" => 1520577427,
        "WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND" => 1602578552, "WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE" => 1616528380, "WIRE_TYPE_FOURIER_AURORA_MSG_ROBOTINFO" => 1764886989, "WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLLERPARAM" => 1799113704,
        "WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA_RESULT" => 1983510070, "WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATEENTRY" => 2112844464, "WIRE_TYPE_FOURIER_AURORA_MSG_STATEINFO" => 2245434116, "WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE" => 2283311854,
        "WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPSTATE" => 2375212114, "WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANCOMMAND" => 2486149816, "WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE" => 2565791024, "WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND_RESULT" => 2728161305,
        "WIRE_TYPE_FOURIER_AURORA_MSG_OPERATIONRESULT" => 2734410941, "WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND" => 2788916863, "WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE_RESULT" => 2954359500, "WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND" => 3088926404,
        "WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA_RESULT" => 3236017369, "WIRE_TYPE_FOURIER_AURORA_MSG_GROUPOVERRIDEPARAM" => 3236428031, "WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTSTATUS" => 3326552388, "WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND_RESULT" => 3355762774,
        "WIRE_TYPE_FOURIER_AURORA_MSG_CONNECTIONOPTIONS" => 3577675531, "WIRE_TYPE_FOURIER_AURORA_MSG_LEASEOPTION" => 3627151910, "WIRE_TYPE_FOURIER_AURORA_MSG_AUTHORITYRESOURCESTATUS" => 4017605162, "WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE_RESULT" => 4069950077,
        "WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA_RESULT" => 4158059459, "WIRE_TYPE_FOURIER_AURORA_MSG_JOINTCOMMAND" => 4186617398, "WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPCOMMAND" => 4189478350, "WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA" => 4255332106,
        "WIRE_TYPE_FOURIER_BRIDGE_MSG_ARGUMENTS" => 4294830324
    ];
    public const OFFICIAL_CONSTANTS = [
        "CONST_FOURIER_FSMSTATE_PASSIVE" => 0, "CONST_FOURIER_FSMSTATE_PD_STAND" => 1, "CONST_FOURIER_FSMSTATE_WALK" => 2, "CONST_FOURIER_FSMSTATE_RL_LOCOMOTION" => 10,
        "CONST_FOURIER_UPPERBODYMODE_IDLE" => 0, "CONST_FOURIER_UPPERBODYMODE_ACTUATED" => 1, "CONST_FOURIER_HANDSIDE_LEFT" => 0, "CONST_FOURIER_HANDSIDE_RIGHT" => 1,
        "CONST_FOURIER_CONTROLMODE_TORQUE" => 0, "CONST_FOURIER_CONTROLMODE_VELOCITY" => 1, "CONST_FOURIER_CONTROLMODE_POSITION" => 2, "CONST_FOURIER_CONTROLMODE_PD_IMPEDANCE" => 3,
        "CONST_FOURIER_AURORASTATUS_OK" => 0
    ];
    public const OFFICIAL_RECORDS = [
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
    ];
    public const ROUTES = [
        "/aurora_state", "/base_data_pub", "/contact_data_pub", "/dds/aurora_state",
        "/dds/base_data_pub", "/dds/contact_data_pub", "/fourier_aurora_client/AuroraClient/get_base_data", "/fourier_aurora_client/AuroraClient/get_cartesian_state",
        "/fourier_aurora_client/AuroraClient/get_contact_data", "/fourier_aurora_client/AuroraClient/get_fsm_state", "/fourier_aurora_client/AuroraClient/get_group_state", "/fourier_aurora_client/AuroraClient/close",
        "/fourier_aurora_client/AuroraClient/set_fsm_state", "/fourier_aurora_client/AuroraClient/set_joint_positions", "/fourier_aurora_client/AuroraClient/set_motor_cfg", "/fourier_aurora_client/AuroraClient/set_stand_pose"
    ];
    public const RT_OPERATIONS = [
    ];
    public const ROUTE_ROLES = [
        "/aurora_state" => 'feedback',
        "/base_data_pub" => 'feedback',
        "/contact_data_pub" => 'feedback',
        "/dds/aurora_state" => 'feedback',
        "/dds/base_data_pub" => 'feedback',
        "/dds/contact_data_pub" => 'feedback',
        "/fourier_aurora_client/AuroraClient/get_base_data" => 'command',
        "/fourier_aurora_client/AuroraClient/get_cartesian_state" => 'command',
        "/fourier_aurora_client/AuroraClient/get_contact_data" => 'command',
        "/fourier_aurora_client/AuroraClient/get_fsm_state" => 'command',
        "/fourier_aurora_client/AuroraClient/get_group_state" => 'command',
        "/fourier_aurora_client/AuroraClient/close" => 'command',
        "/fourier_aurora_client/AuroraClient/set_fsm_state" => 'command',
        "/fourier_aurora_client/AuroraClient/set_joint_positions" => 'command',
        "/fourier_aurora_client/AuroraClient/set_motor_cfg" => 'command',
        "/fourier_aurora_client/AuroraClient/set_stand_pose" => 'command',
    ];
    private const OFFICIAL_RECORD_SET = [
        "fourier_aurora/msg/AuroraState" => true, "fourier_aurora/msg/AuroraState_Result" => true, "fourier_aurora/msg/AuthorityResourceStatus" => true, "fourier_aurora/msg/BaseData" => true,
        "fourier_aurora/msg/BaseData_Result" => true, "fourier_aurora/msg/CartesianCommand" => true, "fourier_aurora/msg/CartesianStateEntry" => true, "fourier_aurora/msg/ConnectionOptions" => true,
        "fourier_aurora/msg/ContactData" => true, "fourier_aurora/msg/ContactData_Result" => true, "fourier_aurora/msg/ControlGroupCommand" => true, "fourier_aurora/msg/ControlGroupCommand_Result" => true,
        "fourier_aurora/msg/ControlGroupState" => true, "fourier_aurora/msg/ControlGroupStateEntry" => true, "fourier_aurora/msg/ControlGroupState_Result" => true, "fourier_aurora/msg/ControllerParam" => true,
        "fourier_aurora/msg/EndpointMatchStatus" => true, "fourier_aurora/msg/EndpointStatus" => true, "fourier_aurora/msg/ErrorCodeEntry" => true, "fourier_aurora/msg/ErrorCodes" => true,
        "fourier_aurora/msg/ErrorCodes_Result" => true, "fourier_aurora/msg/EstimatorData" => true, "fourier_aurora/msg/EstimatorData_Result" => true, "fourier_aurora/msg/GroupOverrideParam" => true,
        "fourier_aurora/msg/JointCommand" => true, "fourier_aurora/msg/LeaseOption" => true, "fourier_aurora/msg/LeaseResult" => true, "fourier_aurora/msg/MessageHeader" => true,
        "fourier_aurora/msg/MotionCommand" => true, "fourier_aurora/msg/MotionCommand_Result" => true, "fourier_aurora/msg/MotionState" => true, "fourier_aurora/msg/MotionState_Result" => true,
        "fourier_aurora/msg/MotorConfigurationCommand" => true, "fourier_aurora/msg/MotorConfigurationCommand_Result" => true, "fourier_aurora/msg/MotorConfigurationGroupCommand" => true, "fourier_aurora/msg/MotorConfigurationGroupState" => true,
        "fourier_aurora/msg/MotorConfigurationState" => true, "fourier_aurora/msg/MotorConfigurationState_Result" => true, "fourier_aurora/msg/OperationResult" => true, "fourier_aurora/msg/RobotInfo" => true,
        "fourier_aurora/msg/StateInfo" => true, "fourier_aurora/msg/SubControllerCommand" => true, "fourier_aurora/msg/SubControllerCommand_Result" => true, "fourier_bridge/msg/Arguments" => true,
        "fourier_bridge/msg/Result" => true
    ];
    private const ROUTE_SET = [
        "/aurora_state" => true, "/base_data_pub" => true, "/contact_data_pub" => true, "/dds/aurora_state" => true,
        "/dds/base_data_pub" => true, "/dds/contact_data_pub" => true, "/fourier_aurora_client/AuroraClient/get_base_data" => true, "/fourier_aurora_client/AuroraClient/get_cartesian_state" => true,
        "/fourier_aurora_client/AuroraClient/get_contact_data" => true, "/fourier_aurora_client/AuroraClient/get_fsm_state" => true, "/fourier_aurora_client/AuroraClient/get_group_state" => true, "/fourier_aurora_client/AuroraClient/close" => true,
        "/fourier_aurora_client/AuroraClient/set_fsm_state" => true, "/fourier_aurora_client/AuroraClient/set_joint_positions" => true, "/fourier_aurora_client/AuroraClient/set_motor_cfg" => true, "/fourier_aurora_client/AuroraClient/set_stand_pose" => true
    ];
    public static function hasOfficialRecord(string $name): bool { return isset(self::OFFICIAL_RECORD_SET[$name]); }
    public static function hasRoute(string $endpoint): bool { return isset(self::ROUTE_SET[$endpoint]); }
    public static function routeRole(string $endpoint): ?string { return self::ROUTE_ROLES[$endpoint] ?? null; }
    public static function agpPageCount(int $totalLen, int $pageCap): int { return ($totalLen <= 0 || $pageCap <= 0) ? 0 : intdiv($totalLen - 1, $pageCap) + 1; }
    public static function rtOpName(int $typeId): ?string { return self::RT_OPERATIONS[$typeId] ?? null; }
    private static function isByteList(array $arr, int $min): bool {
        $n = count($arr);
        if ($n < $min) return false;
        for ($i = 0; $i < $n; ++$i) { if (!array_key_exists($i, $arr) || !is_int($arr[$i]) || $arr[$i] < 0 || $arr[$i] > 255) return false; }
        return true;
    }
    public static function encodeAgpPage(int $flags, int $totalLen, int $pageOffset, array $payload): ?array {
        if ($flags < 0 || $flags > 0xffffffff || $totalLen < 0 || $pageOffset < 0 || $pageOffset > 0xffffffff) return null;
        if (!self::isByteList($payload, 0)) return null;
        $plen = count($payload);
        if ($plen > 0xffffffff || $plen > $totalLen - $pageOffset) return null;
        $out = [0x41, 0x47, 0x50, 0x01];
        $f = $flags; for ($i = 0; $i < 4; ++$i) { $out[] = $f & 0xff; $f >>= 8; }
        $lo = $totalLen % 4294967296; $hi = intdiv($totalLen, 4294967296);
        for ($i = 0; $i < 4; ++$i) { $out[] = $lo & 0xff; $lo = intdiv($lo, 256); }
        for ($i = 0; $i < 4; ++$i) { $out[] = $hi & 0xff; $hi = intdiv($hi, 256); }
        $o = $pageOffset; for ($i = 0; $i < 4; ++$i) { $out[] = $o & 0xff; $o >>= 8; }
        $pl = $plen; for ($i = 0; $i < 4; ++$i) { $out[] = $pl & 0xff; $pl >>= 8; }
        foreach ($payload as $b) $out[] = $b;
        return $out;
    }
    public static function decodeAgpPage(array $frame): ?array {
        if (!self::isByteList($frame, 24) || $frame[0] !== 0x41 || $frame[1] !== 0x47 || $frame[2] !== 0x50 || $frame[3] !== 0x01) return null;
        $fl = $frame[4] + $frame[5] * 256 + $frame[6] * 65536 + $frame[7] * 16777216;
        $lo = $frame[8] + $frame[9] * 256 + $frame[10] * 65536 + $frame[11] * 16777216;
        $hi = $frame[12] + $frame[13] * 256 + $frame[14] * 65536 + $frame[15] * 16777216;
        $tl = $lo + $hi * 4294967296;
        $off = $frame[16] + $frame[17] * 256 + $frame[18] * 65536 + $frame[19] * 16777216;
        $pl = $frame[20] + $frame[21] * 256 + $frame[22] * 65536 + $frame[23] * 16777216;
        if (24 + $pl !== count($frame) || $off + $pl > $tl) return null;
        return ["flags" => $fl, "totalLen" => $tl, "pageOffset" => $off, "pageLen" => $pl, "payload" => array_slice($frame, 24)];
    }
    public const SAMPLE_FRAME = [74, 190, 197, 47, 23, 237, 209, 31, 0, 0, 0, 1, 0, 0, 0, 6, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 191, 192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 208, 0, 0, 0, 0, 0, 0, 63, 232, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0];
    private const RECORD_FIELDS = [
        ["name" => "timestamp", "num" => 0, "idx" => 0, "off" => 8, "w" => 8, "big" => true, "sample" => [6, 0, 0, 0, 1, 0, 0, 0]],
        ["name" => "q", "num" => 2, "idx" => 1, "off" => 28, "w" => 8, "big" => true, "sample" => [0, 0, 0, 0, 0, 0, 192, 191]],
        ["name" => "q_dot", "num" => 3, "idx" => 1, "off" => 44, "w" => 8, "big" => true, "sample" => [0, 0, 0, 0, 0, 0, 224, 63]],
        ["name" => "lf_touch", "num" => 7, "idx" => 0, "off" => 132, "w" => 8, "big" => true, "sample" => [0, 0, 0, 0, 0, 0, 208, 63]],
        ["name" => "rf_touch", "num" => 8, "idx" => 0, "off" => 140, "w" => 8, "big" => true, "sample" => [0, 0, 0, 0, 0, 0, 232, 63]],
    ];

    public static function sampleObservation(): array {
        $rec = [];
        foreach (self::RECORD_FIELDS as $f) $rec[$f["name"]] = $f["sample"];
        return $rec;
    }

    public static function decodeObservation(array $data): ?array {
        $n = count($data);
        $rec = ["_wire" => $data];
        foreach (self::RECORD_FIELDS as $f) {
            $b = Observation::projectBytes($data, $n, 2, $f["num"], $f["idx"], $loc);
            if ($b === null) return null;
            $rec[$f["name"]] = $b;
            $rec["_positions"][$f["name"]] = $loc;
        }
        return $rec;
    }

    public static function encodeObservation(array $rec): ?array {
        $out = $rec["_wire"] ?? self::SAMPLE_FRAME;
        foreach (self::RECORD_FIELDS as $f) {
            $n = $f["name"];
            if (!isset($rec[$n]) || !is_array($rec[$n]) || count($rec[$n]) !== $f["w"]) return null;
            [$off, $big] = $rec["_positions"][$n] ?? [$f["off"], $f["big"]];
            for ($k = 0; $k < $f["w"]; ++$k) {
                $si = $big ? ($f["w"] - 1 - $k) : $k;
                $out[$off + $k] = ((int)$rec[$n][$si]) & 0xff;
            }
        }
        return $out;
    }

    public static function encodeCommandEnvelope(int $seq, array $payload): ?array {
        if ($seq < 0 || !self::isByteList($payload, 0)) return null;
        $out = [];
        $lo = $seq % 4294967296;
        $hi = intdiv($seq, 4294967296);
        for ($i = 0; $i < 4; ++$i) { $out[] = $lo & 0xff; $lo = intdiv($lo, 256); }
        for ($i = 0; $i < 4; ++$i) { $out[] = $hi & 0xff; $hi = intdiv($hi, 256); }
        foreach ($payload as $b) $out[] = $b;
        return $out;
    }

    public static function decodeFeedbackEnvelope(array $frame): ?array {
        if (!self::isByteList($frame, 8)) return null;
        $lo = $frame[0] + $frame[1] * 256 + $frame[2] * 65536 + $frame[3] * 16777216;
        $hi = $frame[4] + $frame[5] * 256 + $frame[6] * 65536 + $frame[7] * 16777216;
        $seq = $lo + $hi * 4294967296;
        return ["sequence" => $seq, "payload" => array_slice($frame, 8)];
    }

    public int $memoryIndex;
    public int $capability;
    private $transport;

    public function __construct(int $memoryIndex = 0, int $capability = 0, $transport = null) {
        $this->memoryIndex = $memoryIndex;
        $this->capability = $capability;
        $this->transport = $transport;
    }
    public function version(): int { return $this->transport ? ($this->transport)("fourier.version") : self::DEFAULT_VERSION; }
    public function profile(): int { return !self::HAS_PROFILE ? 0 : ($this->transport ? ($this->transport)("fourier.profile") : self::DEFAULT_PROFILE_ID); }
    public function encodeWire(int $tid, array $payload, bool $big = false): array { return $this->transport ? ($this->transport)("fourier.wire.encode", $tid, $big, $this->memoryIndex, $payload) : [0, $payload]; }
    public function decodeWire(int $tid, array $wire, bool $rmw = false): array { return $this->transport ? ($this->transport)("fourier.wire.decode", $tid, $rmw, $this->memoryIndex, $wire) : [0, $wire]; }
    public function feedbackSubmit(array $req): array { return $this->transport ? ($this->transport)("fourier.feedback.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function feedbackTake(array $req): array { return $this->transport ? ($this->transport)("fourier.feedback.take", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function commandSubmit(array $req): array { return $this->transport ? ($this->transport)("fourier.command.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function commandResult(array $req): array { return $this->transport ? ($this->transport)("fourier.command.result", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function submitCommandSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->commandSubmit($env); }
    public function submitFeedbackSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->feedbackSubmit($env); }
    public function encodeObservationWire(array $rec, int $tid = 0, bool $big = false): array { $raw = self::encodeObservation($rec); return $raw === null ? [22, []] : $this->encodeWire($tid, $raw, $big); }
    public const DOMAIN_DOF = 32;
    public const DOMAIN_CONTROL_HZ = 500;
    public const FOURIER_FSM_PASSIVE = 0;
    public const FOURIER_FSM_STAND_UP = 1;
    public const FOURIER_FSM_WALK = 2;
    public const FOURIER_FSM_RL_CONTROL = 10;
    public const FOURIER_PD_LOW_LEVEL = 1;
    public const FOURIER_HAND_LEFT = 0;
    public const FOURIER_HAND_RIGHT = 1;
    public const FOURIER_UPPER_ACTIVE = 1;
    public const MUJOCO_SUBMIT_BYTES = 288;
    public const MUJOCO_RESULT_BYTES = 40;
    public const MUJOCO_STATUS_OUT_OF_RANGE = 13;
    public const MUJOCO_NQ = 30;
    public const MUJOCO_NV = 29;
    public const MUJOCO_NU = 23;
    public const MUJOCO_DIRECT_STEPS = 128;
    public static function writeI32Le(int $v): array { $u = $v & 0xffffffff; return [$u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff]; }
    public static function readI32Le(array $b, int $o): int { $u = ($b[$o] & 0xff) | (($b[$o+1] & 0xff) << 8) | (($b[$o+2] & 0xff) << 16) | (($b[$o+3] & 0xff) << 24); return ($u >= 2147483648) ? ($u - 4294967296) : $u; }
    private const NATIVE_METHOD_SET = [
        "AuroraClient::Init" => true,
        "AuroraClient::SetFsmState" => true,
        "AuroraClient::GetFsmState" => true,
        "AuroraClient::SetVelocityCommand" => true,
        "AuroraClient::SetJointPosition" => true,
        "AuroraClient::SetJointPd" => true,
        "AuroraClient::SetUpperBodyMode" => true,
        "AuroraClient::GetJointPosition" => true,
        "AuroraClient::GetJointVelocity" => true,
        "AuroraClient::GetJointEffort" => true,
        "AuroraClient::GetBaseRpy" => true,
        "AuroraClient::GetBaseOmega" => true,
        "AuroraClient::SetDexHand" => true,
        "AuroraClient::GetDexHandState" => true,
        "AuroraClient::Close" => true,
        "AuroraClient::GetBatteryState" => true,
    ];
    private const NATIVE_GROUP_SET = [
        "fourier_aurora" => true,
        "lcm_wire" => true,
    ];
    public static function hasNativeMethod(string $name): bool {
        return isset(self::NATIVE_METHOD_SET[$name]);
    }
    public static function hasNativeGroup(string $name): bool {
        return isset(self::NATIVE_GROUP_SET[$name]);
    }
    private static function mujocoSubmitTemplate288(): array {
        return [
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
        ];
    }
    private static function writeU64Le(array &$out, int $off, $v): void {
        if (PHP_INT_SIZE >= 8 && is_int($v) && $v >= 0) {
            $cur = $v;
            for ($i = 0; $i < 8; $i++) { $out[$off + $i] = $cur & 0xff; $cur >>= 8; }
            return;
        }
        $s = (string)$v; $l = [0, 0, 0, 0]; $pos = 0; $len = strlen($s);
        while ($pos < $len) {
            $chunk = ($pos === 0 && ($len % 9) !== 0) ? ($len % 9) : 9;
            $mul = 10 ** $chunk; $carry = (int)substr($s, $pos, $chunk); $pos += $chunk;
            for ($i = 0; $i < 4; $i++) { $acc = (float)$l[$i] * (float)$mul + (float)$carry; $q = floor($acc / 65536.0); $l[$i] = (int)($acc - $q * 65536.0); $carry = (int)$q; }
        }
        for ($i = 0; $i < 4; $i++) { $out[$off + $i * 2] = $l[$i] & 0xff; $out[$off + $i * 2 + 1] = ($l[$i] >> 8) & 0xff; }
    }
    private static function readU64Le(array $b, int $off) {
        $r = 0; $p = 1;
        for ($i = 0; $i < 8; $i++) { $r += ($b[$off + $i] & 0xff) * $p; $p *= 256; }
        return $r;
    }
    private static function mradF64LeBytes(int $angleMrad): array {
        if ($angleMrad === 0) return [0, 0, 0, 0, 0, 0, 0, 0];
        $sign = ($angleMrad < 0) ? 1 : 0;
        $n = ($angleMrad < 0) ? -$angleMrad : $angleMrad;
        $d = 1000; $e = 0;
        while ($n >= $d * 2) { $d *= 2; $e++; }
        while ($n < $d) { $n *= 2; $e--; }
        $n -= $d;
        $hi20 = 0; $mid16 = 0; $lo16 = 0;
        for ($i = 0; $i < 20; $i++) { $n *= 2; $hi20 *= 2; if ($n >= $d) { $hi20++; $n -= $d; } }
        for ($i = 0; $i < 16; $i++) { $n *= 2; $mid16 *= 2; if ($n >= $d) { $mid16++; $n -= $d; } }
        for ($i = 0; $i < 16; $i++) { $n *= 2; $lo16 *= 2; if ($n >= $d) { $lo16++; $n -= $d; } }
        if ($n * 2 > $d || ($n * 2 === $d && ($lo16 % 2) === 1)) {
            $lo16++;
            if ($lo16 === 65536) { $lo16 = 0; $mid16++; if ($mid16 === 65536) { $mid16 = 0; $hi20++; if ($hi20 === 1048576) { $hi20 = 0; $e++; } } }
        }
        $hi20Hi4 = intdiv($hi20, 65536);
        $b45 = $hi20 % 65536;
        $b67 = ($sign * 2048 + ($e + 1023)) * 16 + $hi20Hi4;
        return [$lo16 % 256, intdiv($lo16, 256) % 256, $mid16 % 256, intdiv($mid16, 256) % 256, $b45 % 256, intdiv($b45, 256) % 256, $b67 % 256, intdiv($b67, 256) % 256];
    }
    public static function isByteSlice(array $b, int $need): bool {
        if (count($b) < $need) return false;
        for ($i = 0; $i < $need; $i++) { if (!array_key_exists($i, $b) || !is_int($b[$i]) || $b[$i] < 0 || $b[$i] > 255) return false; }
        return true;
    }
    private static function isU64Arg($v): bool {
        if (is_int($v)) return $v >= 0;
        if (is_string($v) && preg_match('/^(?:0|[1-9][0-9]*)$/', $v) === 1) {
            $l = strlen($v); return $l < 20 || ($l === 20 && strcmp($v, '18446744073709551615') <= 0);
        }
        return false;
    }
    public static function mujocoAdmitTargetMrad($angleMrad): bool { return is_int($angleMrad) && $angleMrad >= -1000 && $angleMrad <= 1000; }
    public static function mujocoComputePdMilli($targetMrad, $qposMrad, $qvelMradS): ?int {
        if (!is_int($targetMrad) || !is_int($qposMrad) || !is_int($qvelMradS)) return null;
        $num = 2000.0 * ((float)$targetMrad - (float)$qposMrad) - 100.0 * (float)$qvelMradS;
        $mag = (int)floor(($num < 0.0 ? -$num : $num) / 1000.0);
        $q = ($num < 0.0) ? -$mag : $mag;
        if ($q > 1000) return 1000;
        if ($q < -1000) return -1000;
        return $q;
    }
    public static function mujocoEncodeDriverSubmit($seq, $deadlineNs, $angleMrad): ?array {
        if (!self::isU64Arg($seq) || !self::isU64Arg($deadlineNs) || !self::mujocoAdmitTargetMrad($angleMrad)) return null;
        $out = self::mujocoSubmitTemplate288();
        self::writeU64Le($out, 0, $seq);
        self::writeU64Le($out, 8, $deadlineNs);
        self::writeU64Le($out, 32, $seq);
        $fb = self::mradF64LeBytes($angleMrad);
        for ($i = 0; $i < 8; $i++) $out[256 + $i] = $fb[$i];
        self::writeU64Le($out, 280, $deadlineNs);
        return $out;
    }
    public static function mujocoDecodeDriverResult(array $frame): ?array {
        if (!self::isByteSlice($frame, 24)) return null;
        return ['remote_status' => self::readU64Le($frame, 0), 'body_len' => self::readU64Le($frame, 8), 'echoed_seq' => self::readU64Le($frame, 16)];
    }
}

final class FourierFsmStateCmd {
    public const MAGIC = 1464995073;
    public int $fsmStateCode;
    public int $upperModeCode;
    public int $vxCmdMmS;
    public int $vyawMradS;
    public int $safetyStandBit;
    public function __construct(int $fsmStateCode = 2, int $upperModeCode = 1, int $vxCmdMmS = 500, int $vyawMradS = 0, int $safetyStandBit = 1) {
        $this->fsmStateCode = $fsmStateCode; $this->upperModeCode = $upperModeCode; $this->vxCmdMmS = $vxCmdMmS; $this->vyawMradS = $vyawMradS; $this->safetyStandBit = $safetyStandBit;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->fsmStateCode >= 0 && $this->fsmStateCode <= 12 && $this->upperModeCode >= 0 && $this->upperModeCode <= 4 && $this->vxCmdMmS >= -1500 && $this->vxCmdMmS <= 2000 && $this->vyawMradS >= -1500 && $this->vyawMradS <= 1500 && $this->safetyStandBit >= 0 && $this->safetyStandBit <= 1;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->fsmStateCode), Robot::writeI32Le($this->upperModeCode), Robot::writeI32Le($this->vxCmdMmS), Robot::writeI32Le($this->vyawMradS), Robot::writeI32Le($this->safetyStandBit));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class FourierWholeBodyPdCmd {
    public const MAGIC = 1464995074;
    public int $bodySegmentCode;
    public int $jointIndex;
    public int $qDesMrad;
    public int $dqDesMradS;
    public int $kpGainMilli;
    public function __construct(int $bodySegmentCode = 0, int $jointIndex = 5, int $qDesMrad = 250, int $dqDesMradS = 400, int $kpGainMilli = 120000) {
        $this->bodySegmentCode = $bodySegmentCode; $this->jointIndex = $jointIndex; $this->qDesMrad = $qDesMrad; $this->dqDesMradS = $dqDesMradS; $this->kpGainMilli = $kpGainMilli;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->bodySegmentCode >= 0 && $this->bodySegmentCode <= 4 && $this->jointIndex >= 0 && $this->jointIndex <= 31 && $this->qDesMrad >= -3142 && $this->qDesMrad <= 3142 && $this->dqDesMradS >= -8000 && $this->dqDesMradS <= 8000 && $this->kpGainMilli >= 0 && $this->kpGainMilli <= 600000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->bodySegmentCode), Robot::writeI32Le($this->jointIndex), Robot::writeI32Le($this->qDesMrad), Robot::writeI32Le($this->dqDesMradS), Robot::writeI32Le($this->kpGainMilli));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class FourierDexHandCmd {
    public const MAGIC = 1464995075;
    public int $handSideCode;
    public int $fingerIdx;
    public int $anglePermille;
    public int $forceCapMn;
    public int $speedPermille;
    public function __construct(int $handSideCode = 1, int $fingerIdx = 0, int $anglePermille = 650, int $forceCapMn = 6000, int $speedPermille = 500) {
        $this->handSideCode = $handSideCode; $this->fingerIdx = $fingerIdx; $this->anglePermille = $anglePermille; $this->forceCapMn = $forceCapMn; $this->speedPermille = $speedPermille;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->handSideCode >= 0 && $this->handSideCode <= 1 && $this->fingerIdx >= 0 && $this->fingerIdx <= 5 && $this->anglePermille >= 0 && $this->anglePermille <= 1000 && $this->forceCapMn >= 200 && $this->forceCapMn <= 20000 && $this->speedPermille >= 10 && $this->speedPermille <= 1000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->handSideCode), Robot::writeI32Le($this->fingerIdx), Robot::writeI32Le($this->anglePermille), Robot::writeI32Le($this->forceCapMn), Robot::writeI32Le($this->speedPermille));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class FourierAuroraTelemetry {
    public const MAGIC = 1464995076;
    public int $fsmStateCode;
    public int $baseVxMmS;
    public int $jointQMrad;
    public int $imuPitchMrad;
    public int $battSocPct;
    public function __construct(int $fsmStateCode = 2, int $baseVxMmS = 495, int $jointQMrad = 248, int $imuPitchMrad = 15, int $battSocPct = 91) {
        $this->fsmStateCode = $fsmStateCode; $this->baseVxMmS = $baseVxMmS; $this->jointQMrad = $jointQMrad; $this->imuPitchMrad = $imuPitchMrad; $this->battSocPct = $battSocPct;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->fsmStateCode >= 0 && $this->fsmStateCode <= 12 && $this->baseVxMmS >= -2000 && $this->baseVxMmS <= 2500 && $this->jointQMrad >= -3142 && $this->jointQMrad <= 3142 && $this->imuPitchMrad >= -1570 && $this->imuPitchMrad <= 1570 && $this->battSocPct >= 0 && $this->battSocPct <= 100;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->fsmStateCode), Robot::writeI32Le($this->baseVxMmS), Robot::writeI32Le($this->jointQMrad), Robot::writeI32Le($this->imuPitchMrad), Robot::writeI32Le($this->battSocPct));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class FourierFsmLifecycleClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function setAuroraFsmState(FourierFsmStateCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class FourierWholeBodyPdClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function setJointPdCommand(FourierWholeBodyPdCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class FourierDexHandClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function setDexHandFingers(FourierDexHandCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class FourierAuroraTelemetryClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function decodeAuroraState(FourierAuroraTelemetry $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitFeedbackSeq($seq, $wire);
    }
}
