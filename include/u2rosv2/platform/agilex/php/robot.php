<?php
declare(strict_types=1);
namespace UwRosV2\Platform;
require_once __DIR__ . '/observation.php';

final class Robot {
    public const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.agilex.v1";
    public const DEFAULT_VERSION = 771;
    public const DEFAULT_PROFILE_ID = 3566125322;
    public const HAS_PROFILE = true;
    public const HAS_RT = false;
    public const PROFILE_COUNT = 14;
    public const WIRE_TYPE_COUNT = 20;
    public const OFFICIAL_RECORD_COUNT = 20;
    public const OFFICIAL_CONSTANT_COUNT = 14;
    public const ROUTE_COUNT = 89;
    public const ROUTE_SAMPLE_COUNT = 16;
    public const FEEDBACK_ROUTE_COUNT = 66;
    public const COMMAND_ROUTE_COUNT = 23;
    public const RT_OP_COUNT = 0;
    public const NATIVE_METHOD_COUNT = 16;
    public const OPERATIONS = [
        "agilex.version", "agilex.profile", "agilex.wire.decode", "agilex.wire.encode",
        "agilex.feedback.submit", "agilex.feedback.take", "agilex.command.submit", "agilex.command.result"
    ];
    public const PROFILES = [
        "PROFILE_BUNKER_ROS2_0_1_0" => 4088204024, "PROFILE_BUNKER_ROS_0_3_3" => 1158266563, "PROFILE_HUNTER_ROS2_0_0_0" => 602953770, "PROFILE_HUNTER_ROS_0_0_0" => 2556491372,
        "PROFILE_LIMO_ROS2_0_0_1" => 1803409470, "PROFILE_LIMO_ROS_0_0_0" => 2011160489, "PROFILE_RANGER_ROS2_0_0_1" => 3843848140, "PROFILE_RANGER_ROS_0_1_0" => 1994716960,
        "PROFILE_SCOUT_MINI_OMNI_ROS_0_3_3" => 3115481864, "PROFILE_SCOUT_ROS2_0_1_0" => 2966649747, "PROFILE_SCOUT_ROS_0_3_3" => 3566125322, "PROFILE_TITAN_ROS_0_1_0" => 371417601,
        "PROFILE_TRACER_ROS2_0_1_0" => 3984242740, "PROFILE_TRACER_ROS_0_0_0" => 1704217659
    ];
    public const WIRE_TYPES = [
        "WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3" => 330273489, "WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTBMSSTATUS" => 756478153, "WIRE_TYPE_STD_MSGS_MSG_HEADER" => 1051438685, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE" => 1403995258,
        "WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTSTATUS" => 1545351409, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT" => 1571244019, "WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE" => 1872740098, "WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTLIGHTSTATE" => 1904982770,
        "WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY" => 1939916691, "WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE" => 2430634955, "WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST" => 2728878210, "WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME" => 2749373673,
        "WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTMOTORSTATE" => 3246500489, "WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTLIGHTCMD" => 3284720527, "WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION" => 3542516987, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE" => 3617021779,
        "WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM" => 3634546013, "WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED" => 3741478445, "WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTDRIVERSTATE" => 3772078606, "WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTRSSTATUS" => 4263365726
    ];
    public const OFFICIAL_CONSTANTS = [
        "CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_BREATH" => 2, "CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CONST_OFF" => 0, "CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CONST_ON" => 1, "CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CUSTOM" => 3,
        "CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_LIGHT_ID_FRONT" => 0, "CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_LIGHT_ID_REAR" => 1, "CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_FRONT_LEFT" => 1, "CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_FRONT_RIGHT" => 0,
        "CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_REAR_LEFT" => 3, "CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_REAR_RIGHT" => 2, "CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_BASE_STATE_NORMAL" => 0, "CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_BASE_STATE_ESTOP" => 1,
        "CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_CONTROL_MODE_RC" => 0, "CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_CONTROL_MODE_CAN" => 1
    ];
    public const OFFICIAL_RECORDS = [
        "builtin_interfaces/msg/Time", "geometry_msgs/msg/Point", "geometry_msgs/msg/Pose", "geometry_msgs/msg/PoseWithCovariance",
        "geometry_msgs/msg/Quaternion", "geometry_msgs/msg/Transform", "geometry_msgs/msg/TransformStamped", "geometry_msgs/msg/Twist",
        "geometry_msgs/msg/TwistWithCovariance", "geometry_msgs/msg/Vector3", "nav_msgs/msg/Odometry", "scout_msgs/msg/ScoutBmsStatus",
        "scout_msgs/msg/ScoutDriverState", "scout_msgs/msg/ScoutLightCmd", "scout_msgs/msg/ScoutLightState", "scout_msgs/msg/ScoutMotorState",
        "scout_msgs/msg/ScoutRsStatus", "scout_msgs/msg/ScoutStatus", "std_msgs/msg/Header", "tf2_msgs/msg/TFMessage"
    ];
    public const ROUTES = [
        "/bunker_rc_state", "/bunker_status", "/odom", "/tf",
        "/bms_status_msg", "/bunker_status", "/reset_odom_integrator", "/ranger_light_control",
        "/scout_light_control", "/light_control", "/scout_light_control", "/cmd_vel",
        "/cmd_vel", "/cmd_vel", "/cmd_vel", "/cmd_vel"
    ];
    public const RT_OPERATIONS = [
    ];
    public const ROUTE_ROLES = [
        "/bunker_rc_state" => 'feedback',
        "/bunker_status" => 'feedback',
        "/odom" => 'feedback',
        "/tf" => 'feedback',
        "/bms_status_msg" => 'feedback',
        "/reset_odom_integrator" => 'command',
        "/ranger_light_control" => 'command',
        "/scout_light_control" => 'command',
        "/light_control" => 'command',
        "/cmd_vel" => 'command',
    ];
    private const OFFICIAL_RECORD_SET = [
        "builtin_interfaces/msg/Time" => true, "geometry_msgs/msg/Point" => true, "geometry_msgs/msg/Pose" => true, "geometry_msgs/msg/PoseWithCovariance" => true,
        "geometry_msgs/msg/Quaternion" => true, "geometry_msgs/msg/Transform" => true, "geometry_msgs/msg/TransformStamped" => true, "geometry_msgs/msg/Twist" => true,
        "geometry_msgs/msg/TwistWithCovariance" => true, "geometry_msgs/msg/Vector3" => true, "nav_msgs/msg/Odometry" => true, "scout_msgs/msg/ScoutBmsStatus" => true,
        "scout_msgs/msg/ScoutDriverState" => true, "scout_msgs/msg/ScoutLightCmd" => true, "scout_msgs/msg/ScoutLightState" => true, "scout_msgs/msg/ScoutMotorState" => true,
        "scout_msgs/msg/ScoutRsStatus" => true, "scout_msgs/msg/ScoutStatus" => true, "std_msgs/msg/Header" => true, "tf2_msgs/msg/TFMessage" => true
    ];
    private const ROUTE_SET = [
        "/bunker_rc_state" => true, "/bunker_status" => true, "/odom" => true, "/tf" => true,
        "/bms_status_msg" => true, "/bunker_status" => true, "/reset_odom_integrator" => true, "/ranger_light_control" => true,
        "/scout_light_control" => true, "/light_control" => true, "/scout_light_control" => true, "/cmd_vel" => true,
        "/cmd_vel" => true, "/cmd_vel" => true, "/cmd_vel" => true, "/cmd_vel" => true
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
    public const SAMPLE_FRAME = [0, 0, 0, 0, 0, 96, 82, 64, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 32, 72, 64, 0, 0, 0, 0, 0, 0, 248, 191, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0];
    private const RECORD_FIELDS = [
        ["name" => "soc", "num" => 0, "idx" => 0, "off" => 0, "w" => 8, "big" => false, "sample" => [0, 0, 0, 0, 0, 96, 82, 64]],
        ["name" => "battery_voltage", "num" => 2, "idx" => 0, "off" => 16, "w" => 8, "big" => false, "sample" => [0, 0, 0, 0, 0, 32, 72, 64]],
        ["name" => "battery_current", "num" => 3, "idx" => 0, "off" => 24, "w" => 8, "big" => false, "sample" => [0, 0, 0, 0, 0, 0, 248, 191]],
        ["name" => "alarm_status_1", "num" => 5, "idx" => 0, "off" => 40, "w" => 1, "big" => false, "sample" => [2]],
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
            $b = Observation::projectBytes($data, $n, 0, $f["num"], $f["idx"], $loc);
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
    public function version(): int { return $this->transport ? ($this->transport)("agilex.version") : self::DEFAULT_VERSION; }
    public function profile(): int { return !self::HAS_PROFILE ? 0 : ($this->transport ? ($this->transport)("agilex.profile") : self::DEFAULT_PROFILE_ID); }
    public function encodeWire(int $tid, array $payload, bool $big = false): array { return $this->transport ? ($this->transport)("agilex.wire.encode", $tid, $big, $this->memoryIndex, $payload) : [0, $payload]; }
    public function decodeWire(int $tid, array $wire, bool $rmw = false): array { return $this->transport ? ($this->transport)("agilex.wire.decode", $tid, $rmw, $this->memoryIndex, $wire) : [0, $wire]; }
    public function feedbackSubmit(array $req): array { return $this->transport ? ($this->transport)("agilex.feedback.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function feedbackTake(array $req): array { return $this->transport ? ($this->transport)("agilex.feedback.take", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function commandSubmit(array $req): array { return $this->transport ? ($this->transport)("agilex.command.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function commandResult(array $req): array { return $this->transport ? ($this->transport)("agilex.command.result", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function submitCommandSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->commandSubmit($env); }
    public function submitFeedbackSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->feedbackSubmit($env); }
    public function encodeObservationWire(array $rec, int $tid = 0, bool $big = false): array { $raw = self::encodeObservation($rec); return $raw === null ? [22, []] : $this->encodeWire($tid, $raw, $big); }
    public const DOMAIN_DOF = 6;
    public const DOMAIN_CONTROL_HZ = 200;
    public const AGILEX_CTRL_IDLE = 0;
    public const AGILEX_CTRL_CAN = 1;
    public const AGILEX_CTRL_RC = 2;
    public const AGILEX_LIGHT_CONST_ON = 1;
    public const AGILEX_LIGHT_BREATH = 2;
    public const AGILEX_PARK_OFF = 0;
    public const AGILEX_PARK_ON = 1;
    public const AGILEX_GRIPPER_ENABLE = 1;
    public const MUJOCO_SUBMIT_BYTES = 288;
    public const MUJOCO_RESULT_BYTES = 40;
    public const MUJOCO_STATUS_OUT_OF_RANGE = 13;
    public const MUJOCO_NQ = 8;
    public const MUJOCO_NV = 8;
    public const MUJOCO_NU = 7;
    public const MUJOCO_DIRECT_STEPS = 128;
    public static function writeI32Le(int $v): array { $u = $v & 0xffffffff; return [$u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff]; }
    public static function readI32Le(array $b, int $o): int { $u = ($b[$o] & 0xff) | (($b[$o+1] & 0xff) << 8) | (($b[$o+2] & 0xff) << 16) | (($b[$o+3] & 0xff) << 24); return ($u >= 2147483648) ? ($u - 4294967296) : $u; }
    private const NATIVE_METHOD_SET = [
        "ScoutBase::Connect" => true,
        "ScoutBase::EnableCommandedMode" => true,
        "ScoutBase::SetMotionCommand" => true,
        "ScoutBase::SetLightCommand" => true,
        "ScoutBase::GetRobotState" => true,
        "ScoutBase::GetActuatorState" => true,
        "ScoutBase::GetBmsStatus" => true,
        "ScoutBase::ResetErrorStatus" => true,
        "PiperInterface::EnableArm" => true,
        "PiperInterface::DisableArm" => true,
        "PiperInterface::JointCtrl" => true,
        "PiperInterface::EndPoseCtrl" => true,
        "PiperInterface::GripperCtrl" => true,
        "PiperInterface::EmergencyStop" => true,
        "PiperInterface::GetArmStatus" => true,
        "PiperInterface::GetJointFeedback" => true,
    ];
    private const NATIVE_GROUP_SET = [
        "scout_msgs" => true,
        "piper_msgs" => true,
        "ugv_sdk" => true,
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

final class AgilexChassisModeCmd {
    public const MAGIC = 1464992513;
    public int $ctrlModeCode;
    public int $parkBrakeFlag;
    public int $canBusIdx;
    public int $baseStateReq;
    public int $watchdogMs;
    public function __construct(int $ctrlModeCode = 1, int $parkBrakeFlag = 0, int $canBusIdx = 0, int $baseStateReq = 1, int $watchdogMs = 100) {
        $this->ctrlModeCode = $ctrlModeCode; $this->parkBrakeFlag = $parkBrakeFlag; $this->canBusIdx = $canBusIdx; $this->baseStateReq = $baseStateReq; $this->watchdogMs = $watchdogMs;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->ctrlModeCode >= 0 && $this->ctrlModeCode <= 3 && $this->parkBrakeFlag >= 0 && $this->parkBrakeFlag <= 1 && $this->canBusIdx >= 0 && $this->canBusIdx <= 3 && $this->baseStateReq >= 0 && $this->baseStateReq <= 4 && $this->watchdogMs >= 20 && $this->watchdogMs <= 2000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->ctrlModeCode), Robot::writeI32Le($this->parkBrakeFlag), Robot::writeI32Le($this->canBusIdx), Robot::writeI32Le($this->baseStateReq), Robot::writeI32Le($this->watchdogMs));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class AgilexTwistArmCmd {
    public const MAGIC = 1464992514;
    public int $driveModeCode;
    public int $armJointIdx;
    public int $linearXMmS;
    public int $angularZMradS;
    public int $jointPosMrad;
    public function __construct(int $driveModeCode = 1, int $armJointIdx = 0, int $linearXMmS = 600, int $angularZMradS = 300, int $jointPosMrad = 420) {
        $this->driveModeCode = $driveModeCode; $this->armJointIdx = $armJointIdx; $this->linearXMmS = $linearXMmS; $this->angularZMradS = $angularZMradS; $this->jointPosMrad = $jointPosMrad;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->driveModeCode >= 0 && $this->driveModeCode <= 3 && $this->armJointIdx >= 0 && $this->armJointIdx <= 5 && $this->linearXMmS >= -3000 && $this->linearXMmS <= 3000 && $this->angularZMradS >= -2500 && $this->angularZMradS <= 2500 && $this->jointPosMrad >= -3142 && $this->jointPosMrad <= 3142;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->driveModeCode), Robot::writeI32Le($this->armJointIdx), Robot::writeI32Le($this->linearXMmS), Robot::writeI32Le($this->angularZMradS), Robot::writeI32Le($this->jointPosMrad));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class AgilexPiperGripperCmd {
    public const MAGIC = 1464992515;
    public int $gripperEnableFlag;
    public int $strokeUm;
    public int $effortMn;
    public int $lightModeCode;
    public int $lightPct;
    public function __construct(int $gripperEnableFlag = 1, int $strokeUm = 35000, int $effortMn = 15000, int $lightModeCode = 1, int $lightPct = 80) {
        $this->gripperEnableFlag = $gripperEnableFlag; $this->strokeUm = $strokeUm; $this->effortMn = $effortMn; $this->lightModeCode = $lightModeCode; $this->lightPct = $lightPct;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->gripperEnableFlag >= 0 && $this->gripperEnableFlag <= 1 && $this->strokeUm >= 0 && $this->strokeUm <= 70000 && $this->effortMn >= 500 && $this->effortMn <= 50000 && $this->lightModeCode >= 0 && $this->lightModeCode <= 3 && $this->lightPct >= 0 && $this->lightPct <= 100;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->gripperEnableFlag), Robot::writeI32Le($this->strokeUm), Robot::writeI32Le($this->effortMn), Robot::writeI32Le($this->lightModeCode), Robot::writeI32Le($this->lightPct));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class AgilexPlatformTelemetry {
    public const MAGIC = 1464992516;
    public int $ctrlModeCode;
    public int $bmsVoltageMv;
    public int $bmsCurrentMa;
    public int $measVelMmS;
    public int $faultCodeWord;
    public function __construct(int $ctrlModeCode = 1, int $bmsVoltageMv = 26400, int $bmsCurrentMa = 3200, int $measVelMmS = 595, int $faultCodeWord = 0) {
        $this->ctrlModeCode = $ctrlModeCode; $this->bmsVoltageMv = $bmsVoltageMv; $this->bmsCurrentMa = $bmsCurrentMa; $this->measVelMmS = $measVelMmS; $this->faultCodeWord = $faultCodeWord;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->ctrlModeCode >= 0 && $this->ctrlModeCode <= 3 && $this->bmsVoltageMv >= 20000 && $this->bmsVoltageMv <= 30500 && $this->bmsCurrentMa >= -50000 && $this->bmsCurrentMa <= 50000 && $this->measVelMmS >= -3000 && $this->measVelMmS <= 3000 && $this->faultCodeWord >= 0 && $this->faultCodeWord <= 65535;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->ctrlModeCode), Robot::writeI32Le($this->bmsVoltageMv), Robot::writeI32Le($this->bmsCurrentMa), Robot::writeI32Le($this->measVelMmS), Robot::writeI32Le($this->faultCodeWord));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class AgilexChassisModeClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function enableCanControlMode(AgilexChassisModeCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class AgilexMobilityArmClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function sendMotionTwistOrJoint(AgilexTwistArmCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class AgilexPiperGripperClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function setGripperAndLights(AgilexPiperGripperCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class AgilexPlatformTelemetryClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function decodeBmsAndMotion(AgilexPlatformTelemetry $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitFeedbackSeq($seq, $wire);
    }
}
