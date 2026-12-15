<?php
declare(strict_types=1);
namespace UwRosV2\Platform;
require_once __DIR__ . '/observation.php';

final class Robot {
    public const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.deep_robotics.v1";
    public const DEFAULT_VERSION = 65792;
    public const DEFAULT_PROFILE_ID = 247606524;
    public const HAS_PROFILE = true;
    public const HAS_RT = false;
    public const PROFILE_COUNT = 21;
    public const WIRE_TYPE_COUNT = 44;
    public const OFFICIAL_RECORD_COUNT = 44;
    public const OFFICIAL_CONSTANT_COUNT = 14;
    public const ROUTE_COUNT = 435;
    public const ROUTE_SAMPLE_COUNT = 16;
    public const FEEDBACK_ROUTE_COUNT = 197;
    public const COMMAND_ROUTE_COUNT = 238;
    public const RT_OP_COUNT = 0;
    public const NATIVE_METHOD_COUNT = 16;
    public const OPERATIONS = [
        "deep_robotics.version", "deep_robotics.profile", "deep_robotics.wire.decode", "deep_robotics.wire.encode",
        "deep_robotics.feedback.submit", "deep_robotics.feedback.take", "deep_robotics.command.submit", "deep_robotics.command.result"
    ];
    public const PROFILES = [
        "PROFILE_DR02_MONITOR_1_0_0" => 1560655757, "PROFILE_DR02_PRO_SIM_1_2_0" => 4030549708, "PROFILE_DR02_PRO_1_4_0" => 2278995488, "PROFILE_DR02_STD_SIM_1_2_0" => 4005795130,
        "PROFILE_DR02_STD_1_3_0" => 2332643467, "PROFILE_DRDDS_1_1_0" => 247606524, "PROFILE_LITE3_TRANSFER_0_0_0" => 3410881450, "PROFILE_LITE3_UDP_0_1_0" => 2832499959,
        "PROFILE_LITE3_1_3_0" => 3602970516, "PROFILE_M20_MONITOR_1_0_0" => 2963382702, "PROFILE_M20_PRO_1_4_1" => 2960084068, "PROFILE_M20_1_4_1" => 1139889934,
        "PROFILE_M20S_MONITOR_1_0_0" => 3213968151, "PROFILE_M20S_1_4_1" => 13283751, "PROFILE_ROBOTSERVER_SDK_MONITOR_0_1_0" => 749285645, "PROFILE_S10_MONITOR_1_0_0" => 3586260183,
        "PROFILE_S10_PIPER_1_0_0" => 1476170863, "PROFILE_S10_1_4_1" => 422194407, "PROFILE_X30_MONITOR_3_0_26" => 4011931858, "PROFILE_X30_ROS1_4_0_0" => 3741754872,
        "PROFILE_X30_UDP_2_2_90" => 83968907
    ];
    public const WIRE_TYPES = [
        "WIRE_TYPE_DRDDS_MSG_JOINTSDATACMD" => 6503542, "WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_RESPONSE" => 88451506, "WIRE_TYPE_DRDDS_MSG_NAVSAT" => 320355540, "WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3" => 330273489,
        "WIRE_TYPE_DRDDS_SRV_STDSRVINT32_RESPONSE" => 455343043, "WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHT" => 500446598, "WIRE_TYPE_DRDDS_MSG_BATTERYDATAVALUE" => 898730677, "WIRE_TYPE_STD_MSGS_MSG_HEADER" => 1051438685,
        "WIRE_TYPE_DRDDS_MSG_FAULTEVENTARRAY" => 1169682312, "WIRE_TYPE_STD_MSGS_MSG_STRING" => 1195749121, "WIRE_TYPE_SENSOR_MSGS_MSG_IMU" => 1719955074, "WIRE_TYPE_DRDDS_MSG_IMUDATA" => 1833565664,
        "WIRE_TYPE_DRDDS_MSG_MOTIONINFO" => 2075917733, "WIRE_TYPE_DRDDS_MSG_GAITVALUE" => 2079150903, "WIRE_TYPE_DRDDS_MSG_STDMSGINT32" => 2207489839, "WIRE_TYPE_DRDDS_MSG_NAVCMDVALUE" => 2261145161,
        "WIRE_TYPE_DRDDS_MSG_JOINTSCMD" => 2305776406, "WIRE_TYPE_DRDDS_MSG_IMUDATAVALUE" => 2431855057, "WIRE_TYPE_DRDDS_MSG_JOINTS" => 2447685958, "WIRE_TYPE_DRDDS_MSG_STEERVALUE" => 2508219293,
        "WIRE_TYPE_DRDDS_MSG_JOINTDATACMD" => 2528055727, "WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME" => 2749373673, "WIRE_TYPE_DRDDS_MSG_JOINTSDATA" => 2828764262, "WIRE_TYPE_DRDDS_MSG_STEER" => 2889427812,
        "WIRE_TYPE_DRDDS_MSG_STDMSGFLOAT32" => 2891988608, "WIRE_TYPE_DRDDS_MSG_BATTERYDATA" => 2960186268, "WIRE_TYPE_DRDDS_MSG_MOTIONINFOVALUE" => 2985065866, "WIRE_TYPE_DRDDS_MSG_MOTIONSTATEVALUE" => 3040727479,
        "WIRE_TYPE_DRDDS_MSG_NAVSATVALUE" => 3047259309, "WIRE_TYPE_DRDDS_MSG_JOINTCMDVALUE" => 3090543092, "WIRE_TYPE_DRDDS_MSG_JOINTDATA" => 3199845825, "WIRE_TYPE_DRDDS_MSG_STDSTATUS" => 3224625190,
        "WIRE_TYPE_DRDDS_MSG_JOINTVALUE" => 3412194622, "WIRE_TYPE_DRDDS_MSG_NAVCMD" => 3535129880, "WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION" => 3542516987, "WIRE_TYPE_DRDDS_MSG_FAULTEVENT" => 3551257139,
        "WIRE_TYPE_DRDDS_MSG_JOINTSDATACMDVALUE" => 3644397911, "WIRE_TYPE_DRDDS_MSG_GAIT" => 3723199382, "WIRE_TYPE_DRDDS_MSG_METATYPE" => 3852858626, "WIRE_TYPE_DRDDS_MSG_MOTIONSTATE" => 3862930198,
        "WIRE_TYPE_DRDDS_SRV_STDSRVINT32_REQUEST" => 3865500445, "WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHTVALUE" => 3920556359, "WIRE_TYPE_DRDDS_MSG_JOINTSDATAVALUE" => 4030343271, "WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_REQUEST" => 4082438254
    ];
    public const OFFICIAL_CONSTANTS = [
        "CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ALERT" => 6, "CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_CRITICAL" => 5, "CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_DEBUG" => 0, "CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_EMERG" => 7,
        "CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ERROR" => 4, "CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_INFO" => 1, "CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_NOTICE" => 2, "CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_WARN" => 3,
        "CONST_DRDDS_MSG_FAULTEVENT_TYPE_START" => 1, "CONST_DRDDS_MSG_FAULTEVENT_TYPE_STOP" => 2, "CONST_DRDDS_MSG_GAIT_GAIT_TROT" => 1, "CONST_DRDDS_MSG_GAIT_GAIT_PRONK" => 2,
        "CONST_DRDDS_MSG_ROBOTSTATE_MODE_STAND" => 1, "CONST_DRDDS_MSG_ROBOTSTATE_MODE_DAMPING" => 0
    ];
    public const OFFICIAL_RECORDS = [
        "builtin_interfaces/msg/Time", "drdds/msg/BatteryData", "drdds/msg/BatteryDataValue", "drdds/msg/FaultEvent",
        "drdds/msg/FaultEventArray", "drdds/msg/Gait", "drdds/msg/GaitValue", "drdds/msg/ImuData",
        "drdds/msg/ImuDataValue", "drdds/msg/JointCmdValue", "drdds/msg/JointData", "drdds/msg/JointDataCmd",
        "drdds/msg/JointValue", "drdds/msg/Joints", "drdds/msg/JointsCmd", "drdds/msg/JointsData",
        "drdds/msg/JointsDataCmd", "drdds/msg/JointsDataCmdValue", "drdds/msg/JointsDataValue", "drdds/msg/LedStatusLight",
        "drdds/msg/LedStatusLightValue", "drdds/msg/MetaType", "drdds/msg/MotionInfo", "drdds/msg/MotionInfoValue",
        "drdds/msg/MotionState", "drdds/msg/MotionStateValue", "drdds/msg/NavCmd", "drdds/msg/NavCmdValue",
        "drdds/msg/NavSat", "drdds/msg/NavSatValue", "drdds/msg/StdMsgFloat32", "drdds/msg/StdMsgInt32",
        "drdds/msg/StdStatus", "drdds/msg/Steer", "drdds/msg/SteerValue", "drdds/srv/StdSrvInt32_Request",
        "drdds/srv/StdSrvInt32_Response", "drdds/srv/StdSrvString_Request", "drdds/srv/StdSrvString_Response", "geometry_msgs/msg/Quaternion",
        "geometry_msgs/msg/Vector3", "sensor_msgs/msg/Imu", "std_msgs/msg/Header", "std_msgs/msg/String"
    ];
    public const ROUTES = [
        "/monitor/3145729/15728640", "/monitor/3145730/15728640", "/monitor/3145828/15728640", "/monitor/3145855/15728640",
        "/IMU_DATA_BASE", "/IMU_DATA_HEAD", "/monitor/3145730/4194305", "/DEVELOPER_MODE",
        "/site_bind/drdds/srv/StdSrvInt32", "/DEVELOPER_MODE", "/site_bind/drdds/srv/StdSrvInt32", "/monitor/3145729/1048578",
        "/monitor/3145729/2097154", "/monitor/3145729/3145730", "/monitor/3145730/4194306", "/monitor/3145828/5"
    ];
    public const RT_OPERATIONS = [
    ];
    public const ROUTE_ROLES = [
        "/monitor/3145729/15728640" => 'feedback',
        "/monitor/3145730/15728640" => 'feedback',
        "/monitor/3145828/15728640" => 'feedback',
        "/monitor/3145855/15728640" => 'feedback',
        "/IMU_DATA_BASE" => 'feedback',
        "/IMU_DATA_HEAD" => 'feedback',
        "/monitor/3145730/4194305" => 'command',
        "/DEVELOPER_MODE" => 'command',
        "/site_bind/drdds/srv/StdSrvInt32" => 'command',
        "/monitor/3145729/1048578" => 'command',
        "/monitor/3145729/2097154" => 'command',
        "/monitor/3145729/3145730" => 'command',
        "/monitor/3145730/4194306" => 'command',
        "/monitor/3145828/5" => 'command',
    ];
    private const OFFICIAL_RECORD_SET = [
        "builtin_interfaces/msg/Time" => true, "drdds/msg/BatteryData" => true, "drdds/msg/BatteryDataValue" => true, "drdds/msg/FaultEvent" => true,
        "drdds/msg/FaultEventArray" => true, "drdds/msg/Gait" => true, "drdds/msg/GaitValue" => true, "drdds/msg/ImuData" => true,
        "drdds/msg/ImuDataValue" => true, "drdds/msg/JointCmdValue" => true, "drdds/msg/JointData" => true, "drdds/msg/JointDataCmd" => true,
        "drdds/msg/JointValue" => true, "drdds/msg/Joints" => true, "drdds/msg/JointsCmd" => true, "drdds/msg/JointsData" => true,
        "drdds/msg/JointsDataCmd" => true, "drdds/msg/JointsDataCmdValue" => true, "drdds/msg/JointsDataValue" => true, "drdds/msg/LedStatusLight" => true,
        "drdds/msg/LedStatusLightValue" => true, "drdds/msg/MetaType" => true, "drdds/msg/MotionInfo" => true, "drdds/msg/MotionInfoValue" => true,
        "drdds/msg/MotionState" => true, "drdds/msg/MotionStateValue" => true, "drdds/msg/NavCmd" => true, "drdds/msg/NavCmdValue" => true,
        "drdds/msg/NavSat" => true, "drdds/msg/NavSatValue" => true, "drdds/msg/StdMsgFloat32" => true, "drdds/msg/StdMsgInt32" => true,
        "drdds/msg/StdStatus" => true, "drdds/msg/Steer" => true, "drdds/msg/SteerValue" => true, "drdds/srv/StdSrvInt32_Request" => true,
        "drdds/srv/StdSrvInt32_Response" => true, "drdds/srv/StdSrvString_Request" => true, "drdds/srv/StdSrvString_Response" => true, "geometry_msgs/msg/Quaternion" => true,
        "geometry_msgs/msg/Vector3" => true, "sensor_msgs/msg/Imu" => true, "std_msgs/msg/Header" => true, "std_msgs/msg/String" => true
    ];
    private const ROUTE_SET = [
        "/monitor/3145729/15728640" => true, "/monitor/3145730/15728640" => true, "/monitor/3145828/15728640" => true, "/monitor/3145855/15728640" => true,
        "/IMU_DATA_BASE" => true, "/IMU_DATA_HEAD" => true, "/monitor/3145730/4194305" => true, "/DEVELOPER_MODE" => true,
        "/site_bind/drdds/srv/StdSrvInt32" => true, "/DEVELOPER_MODE" => true, "/site_bind/drdds/srv/StdSrvInt32" => true, "/monitor/3145729/1048578" => true,
        "/monitor/3145729/2097154" => true, "/monitor/3145729/3145730" => true, "/monitor/3145730/4194306" => true, "/monitor/3145828/5" => true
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
    public const SAMPLE_FRAME = [0, 1, 0, 0, 0, 0, 128, 62, 0, 0, 0, 0, 0, 0, 64, 191, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 192, 63, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 24, 65];
    private const RECORD_FIELDS = [
        ["name" => "roll", "num" => 0, "idx" => 0, "off" => 4, "w" => 4, "big" => false, "sample" => [0, 0, 128, 62]],
        ["name" => "yaw", "num" => 2, "idx" => 0, "off" => 12, "w" => 4, "big" => false, "sample" => [0, 0, 64, 191]],
        ["name" => "omega_z", "num" => 5, "idx" => 0, "off" => 24, "w" => 4, "big" => false, "sample" => [0, 0, 192, 63]],
        ["name" => "acc_z", "num" => 8, "idx" => 0, "off" => 36, "w" => 4, "big" => false, "sample" => [0, 0, 24, 65]],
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
            $b = Observation::projectBytes($data, $n, 1, $f["num"], $f["idx"], $loc);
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
    public function version(): int { return $this->transport ? ($this->transport)("deep_robotics.version") : self::DEFAULT_VERSION; }
    public function profile(): int { return !self::HAS_PROFILE ? 0 : ($this->transport ? ($this->transport)("deep_robotics.profile") : self::DEFAULT_PROFILE_ID); }
    public function encodeWire(int $tid, array $payload, bool $big = false): array { return $this->transport ? ($this->transport)("deep_robotics.wire.encode", $tid, $big, $this->memoryIndex, $payload) : [0, $payload]; }
    public function decodeWire(int $tid, array $wire, bool $rmw = false): array { return $this->transport ? ($this->transport)("deep_robotics.wire.decode", $tid, $rmw, $this->memoryIndex, $wire) : [0, $wire]; }
    public function feedbackSubmit(array $req): array { return $this->transport ? ($this->transport)("deep_robotics.feedback.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function feedbackTake(array $req): array { return $this->transport ? ($this->transport)("deep_robotics.feedback.take", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function commandSubmit(array $req): array { return $this->transport ? ($this->transport)("deep_robotics.command.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function commandResult(array $req): array { return $this->transport ? ($this->transport)("deep_robotics.command.result", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function submitCommandSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->commandSubmit($env); }
    public function submitFeedbackSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->feedbackSubmit($env); }
    public function encodeObservationWire(array $rec, int $tid = 0, bool $big = false): array { $raw = self::encodeObservation($rec); return $raw === null ? [22, []] : $this->encodeWire($tid, $raw, $big); }
    public const DOMAIN_DOF = 12;
    public const DOMAIN_CONTROL_HZ = 1000;
    public const DR_MODE_PASSIVE = 0;
    public const DR_MODE_STAND_UP = 1;
    public const DR_MODE_TROT = 2;
    public const DR_MODE_JOINT_RT = 4;
    public const DR_GAIT_NORMAL = 0;
    public const DR_GAIT_STAIRS = 1;
    public const DR_PAYLOAD_POWER_ON = 1;
    public const DR_IMU_NOMINAL = 0;
    public const MUJOCO_SUBMIT_BYTES = 288;
    public const MUJOCO_RESULT_BYTES = 40;
    public const MUJOCO_STATUS_OUT_OF_RANGE = 13;
    public const MUJOCO_NQ = 19;
    public const MUJOCO_NV = 18;
    public const MUJOCO_NU = 12;
    public const MUJOCO_DIRECT_STEPS = 128;
    public static function writeI32Le(int $v): array { $u = $v & 0xffffffff; return [$u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff]; }
    public static function readI32Le(array $b, int $o): int { $u = ($b[$o] & 0xff) | (($b[$o+1] & 0xff) << 8) | (($b[$o+2] & 0xff) << 16) | (($b[$o+3] & 0xff) << 24); return ($u >= 2147483648) ? ($u - 4294967296) : $u; }
    private const NATIVE_METHOD_SET = [
        "Sender::SendCmd" => true,
        "Sender::RobotCtl" => true,
        "Sender::AllJointBackZero" => true,
        "Receiver::GetRobotData" => true,
        "Receiver::GetImuData" => true,
        "Receiver::GetJointData" => true,
        "ParseCommand::SetGait" => true,
        "ParseCommand::SendMove" => true,
        "ParseCommand::StandUp" => true,
        "ParseCommand::LieDown" => true,
        "ParseCommand::TriggerDamping" => true,
        "ParseCommand::SetPayloadPower" => true,
        "ParseCommand::YawTurn" => true,
        "ParseCommand::RollPitch" => true,
        "Receiver::GetBatteryData" => true,
        "Receiver::GetFaultEvents" => true,
    ];
    private const NATIVE_GROUP_SET = [
        "drdds" => true,
        "dr_sdk" => true,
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

final class DeepRoboticsGaitModeCmd {
    public const MAGIC = 1464993537;
    public int $robotModeCode;
    public int $gaitTypeCode;
    public int $bodyHeightMm;
    public int $standEnableBit;
    public int $watchdogMs;
    public function __construct(int $robotModeCode = 2, int $gaitTypeCode = 1, int $bodyHeightMm = 320, int $standEnableBit = 1, int $watchdogMs = 100) {
        $this->robotModeCode = $robotModeCode; $this->gaitTypeCode = $gaitTypeCode; $this->bodyHeightMm = $bodyHeightMm; $this->standEnableBit = $standEnableBit; $this->watchdogMs = $watchdogMs;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->robotModeCode >= 0 && $this->robotModeCode <= 6 && $this->gaitTypeCode >= 0 && $this->gaitTypeCode <= 4 && $this->bodyHeightMm >= 180 && $this->bodyHeightMm <= 480 && $this->standEnableBit >= 0 && $this->standEnableBit <= 1 && $this->watchdogMs >= 10 && $this->watchdogMs <= 2000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->robotModeCode), Robot::writeI32Le($this->gaitTypeCode), Robot::writeI32Le($this->bodyHeightMm), Robot::writeI32Le($this->standEnableBit), Robot::writeI32Le($this->watchdogMs));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class DeepRoboticsJointTorqueCmd {
    public const MAGIC = 1464993538;
    public int $legIndex;
    public int $jointIndex;
    public int $posQMrad;
    public int $velDqMradS;
    public int $torqueFfMnm;
    public function __construct(int $legIndex = 0, int $jointIndex = 2, int $posQMrad = -780, int $velDqMradS = 1500, int $torqueFfMnm = 12000) {
        $this->legIndex = $legIndex; $this->jointIndex = $jointIndex; $this->posQMrad = $posQMrad; $this->velDqMradS = $velDqMradS; $this->torqueFfMnm = $torqueFfMnm;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->legIndex >= 0 && $this->legIndex <= 3 && $this->jointIndex >= 0 && $this->jointIndex <= 11 && $this->posQMrad >= -3142 && $this->posQMrad <= 3142 && $this->velDqMradS >= -12000 && $this->velDqMradS <= 12000 && $this->torqueFfMnm >= -80000 && $this->torqueFfMnm <= 80000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->legIndex), Robot::writeI32Le($this->jointIndex), Robot::writeI32Le($this->posQMrad), Robot::writeI32Le($this->velDqMradS), Robot::writeI32Le($this->torqueFfMnm));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class DeepRoboticsPayloadIoCmd {
    public const MAGIC = 1464993539;
    public int $payloadRailBit;
    public int $lidarPowerBit;
    public int $headlightPct;
    public int $gaitStepHeightMm;
    public int $auxPortIdx;
    public function __construct(int $payloadRailBit = 1, int $lidarPowerBit = 1, int $headlightPct = 75, int $gaitStepHeightMm = 90, int $auxPortIdx = 1) {
        $this->payloadRailBit = $payloadRailBit; $this->lidarPowerBit = $lidarPowerBit; $this->headlightPct = $headlightPct; $this->gaitStepHeightMm = $gaitStepHeightMm; $this->auxPortIdx = $auxPortIdx;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->payloadRailBit >= 0 && $this->payloadRailBit <= 1 && $this->lidarPowerBit >= 0 && $this->lidarPowerBit <= 1 && $this->headlightPct >= 0 && $this->headlightPct <= 100 && $this->gaitStepHeightMm >= 20 && $this->gaitStepHeightMm <= 180 && $this->auxPortIdx >= 0 && $this->auxPortIdx <= 7;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->payloadRailBit), Robot::writeI32Le($this->lidarPowerBit), Robot::writeI32Le($this->headlightPct), Robot::writeI32Le($this->gaitStepHeightMm), Robot::writeI32Le($this->auxPortIdx));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class DeepRoboticsStateTelemetry {
    public const MAGIC = 1464993540;
    public int $robotModeCode;
    public int $imuRollMrad;
    public int $footContactMask;
    public int $battVoltageMv;
    public int $jointTempMc;
    public function __construct(int $robotModeCode = 2, int $imuRollMrad = 8, int $footContactMask = 10, int $battVoltageMv = 49500, int $jointTempMc = 43000) {
        $this->robotModeCode = $robotModeCode; $this->imuRollMrad = $imuRollMrad; $this->footContactMask = $footContactMask; $this->battVoltageMv = $battVoltageMv; $this->jointTempMc = $jointTempMc;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->robotModeCode >= 0 && $this->robotModeCode <= 6 && $this->imuRollMrad >= -1570 && $this->imuRollMrad <= 1570 && $this->footContactMask >= 0 && $this->footContactMask <= 15 && $this->battVoltageMv >= 36000 && $this->battVoltageMv <= 58800 && $this->jointTempMc >= -10000 && $this->jointTempMc <= 95000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->robotModeCode), Robot::writeI32Le($this->imuRollMrad), Robot::writeI32Le($this->footContactMask), Robot::writeI32Le($this->battVoltageMv), Robot::writeI32Le($this->jointTempMc));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class DeepRoboticsGaitModeClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function setLocomotionGait(DeepRoboticsGaitModeCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class DeepRoboticsJointTorqueClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function sendLegJointCommand(DeepRoboticsJointTorqueCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class DeepRoboticsPayloadIoClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function configurePayloadRails(DeepRoboticsPayloadIoCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class DeepRoboticsStateTelemetryClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function decodeImuAndContact(DeepRoboticsStateTelemetry $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitFeedbackSeq($seq, $wire);
    }
}
