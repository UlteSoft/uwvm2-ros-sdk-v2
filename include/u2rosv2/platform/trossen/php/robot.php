<?php
declare(strict_types=1);
namespace UwRosV2\Platform;
require_once __DIR__ . '/observation.php';

final class Robot {
    public const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.trossen.v1";
    public const DEFAULT_VERSION = 65536;
    public const DEFAULT_PROFILE_ID = 2513120984;
    public const HAS_PROFILE = true;
    public const HAS_RT = false;
    public const PROFILE_COUNT = 2;
    public const WIRE_TYPE_COUNT = 1;
    public const OFFICIAL_RECORD_COUNT = 19;
    public const OFFICIAL_CONSTANT_COUNT = 13;
    public const ROUTE_COUNT = 6;
    public const ROUTE_SAMPLE_COUNT = 6;
    public const FEEDBACK_ROUTE_COUNT = 2;
    public const COMMAND_ROUTE_COUNT = 4;
    public const RT_OP_COUNT = 0;
    public const NATIVE_METHOD_COUNT = 16;
    public const OPERATIONS = [
        "trossen.version", "trossen.profile", "trossen.wire.decode", "trossen.wire.encode",
        "trossen.feedback.submit", "trossen.feedback.take", "trossen.command.submit", "trossen.command.result"
    ];
    public const PROFILES = [
        "PROFILE_INTERBOTIX_ROS2_2_0_0" => 3548952230, "PROFILE_INTERBOTIX_1_0_0" => 2513120984
    ];
    public const WIRE_TYPES = [
        "WIRE_TYPE_INTERBOTIX_XS_MSGS_JOINTTEMPS" => 1
    ];
    public const OFFICIAL_CONSTANTS = [
        "CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_POSITION" => 0, "CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_EXT_POSITION" => 1, "CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_VELOCITY" => 2, "CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_PWM" => 3,
        "CONST_INTERBOTIX_XS_MSGS_SRV_TORQUEENABLE_CMD_TYPE_GROUP" => 0, "CONST_INTERBOTIX_XS_MSGS_SRV_TORQUEENABLE_CMD_TYPE_SINGLE" => 1, "CONST_INTERBOTIX_XS_MSGS_MSG_JOINTTEMPS_SHUTDOWN_TEMP_C" => 80, "CONST_INTERBOTIX_XS_MSGS_MSG_JOINTSINGLECOMMAND_GRIPPER_DEFAULT_PWM" => 250,
        "CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_CURRENT" => 4, "CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_CURRENT_POS" => 5, "CONST_INTERBOTIX_XS_MSGS_MSG_JOINTTEMPS_WARN_TEMP_C" => 70, "CONST_INTERBOTIX_XS_MSGS_MSG_JOINTSINGLECOMMAND_GRIPPER_MIN_PWM" => 150,
        "CONST_INTERBOTIX_XS_MSGS_MSG_JOINTSINGLECOMMAND_GRIPPER_MAX_PWM" => 350
    ];
    public const OFFICIAL_RECORDS = [
        "interbotix_xs_msgs/JointTemps", "interbotix_xs_msgs/msg/JointTemps", "interbotix_xs_msgs/msg/JointGroupCommand", "interbotix_xs_msgs/msg/JointSingleCommand",
        "interbotix_xs_msgs/msg/JointTrajectoryCommand", "interbotix_xs_msgs/msg/ArmJoy", "interbotix_xs_msgs/srv/OperatingModes_Request", "interbotix_xs_msgs/srv/OperatingModes_Response",
        "interbotix_xs_msgs/srv/TorqueEnable_Request", "interbotix_xs_msgs/srv/TorqueEnable_Response", "interbotix_xs_msgs/srv/RegisterValues_Request", "interbotix_xs_msgs/srv/RegisterValues_Response",
        "interbotix_xs_msgs/srv/RobotInfo_Request", "interbotix_xs_msgs/srv/RobotInfo_Response", "interbotix_xs_msgs/msg/TurretJoy", "interbotix_xs_msgs/msg/LocobotJoy",
        "interbotix_xs_msgs/msg/HexJoy", "interbotix_xs_msgs/srv/Reboot_Request", "interbotix_xs_msgs/srv/Reboot_Response"
    ];
    public const ROUTES = [
        "/trossen/read", "/trossen/read", "/trossen/publish", "/trossen/call",
        "/trossen/call", "/trossen/publish"
    ];
    public const RT_OPERATIONS = [
    ];
    public const ROUTE_ROLES = [
        "/trossen/read" => 'feedback',
        "/trossen/publish" => 'command',
        "/trossen/call" => 'command',
    ];
    private const OFFICIAL_RECORD_SET = [
        "interbotix_xs_msgs/JointTemps" => true, "interbotix_xs_msgs/msg/JointTemps" => true, "interbotix_xs_msgs/msg/JointGroupCommand" => true, "interbotix_xs_msgs/msg/JointSingleCommand" => true,
        "interbotix_xs_msgs/msg/JointTrajectoryCommand" => true, "interbotix_xs_msgs/msg/ArmJoy" => true, "interbotix_xs_msgs/srv/OperatingModes_Request" => true, "interbotix_xs_msgs/srv/OperatingModes_Response" => true,
        "interbotix_xs_msgs/srv/TorqueEnable_Request" => true, "interbotix_xs_msgs/srv/TorqueEnable_Response" => true, "interbotix_xs_msgs/srv/RegisterValues_Request" => true, "interbotix_xs_msgs/srv/RegisterValues_Response" => true,
        "interbotix_xs_msgs/srv/RobotInfo_Request" => true, "interbotix_xs_msgs/srv/RobotInfo_Response" => true, "interbotix_xs_msgs/msg/TurretJoy" => true, "interbotix_xs_msgs/msg/LocobotJoy" => true,
        "interbotix_xs_msgs/msg/HexJoy" => true, "interbotix_xs_msgs/srv/Reboot_Request" => true, "interbotix_xs_msgs/srv/Reboot_Response" => true
    ];
    private const ROUTE_SET = [
        "/trossen/read" => true, "/trossen/read" => true, "/trossen/publish" => true, "/trossen/call" => true,
        "/trossen/call" => true, "/trossen/publish" => true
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
    public const SAMPLE_FRAME = [2, 0, 0, 0, 6, 0, 0, 0, 106, 111, 105, 110, 116, 48, 6, 0, 0, 0, 106, 111, 105, 110, 116, 49, 2, 0, 0, 0, 0, 0, 0, 0, 41, 0, 0, 0];
    private const RECORD_FIELDS = [
        ["name" => "temps", "num" => 1, "idx" => 1, "off" => 32, "w" => 4, "big" => false, "sample" => [41, 0, 0, 0]],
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
    public function version(): int { return $this->transport ? ($this->transport)("trossen.version") : self::DEFAULT_VERSION; }
    public function profile(): int { return !self::HAS_PROFILE ? 0 : ($this->transport ? ($this->transport)("trossen.profile") : self::DEFAULT_PROFILE_ID); }
    public function encodeWire(int $tid, array $payload, bool $big = false): array { return $this->transport ? ($this->transport)("trossen.wire.encode", $tid, $big, $this->memoryIndex, $payload) : [0, $payload]; }
    public function decodeWire(int $tid, array $wire, bool $rmw = false): array { return $this->transport ? ($this->transport)("trossen.wire.decode", $tid, $rmw, $this->memoryIndex, $wire) : [0, $wire]; }
    public function feedbackSubmit(array $req): array { return $this->transport ? ($this->transport)("trossen.feedback.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function feedbackTake(array $req): array { return $this->transport ? ($this->transport)("trossen.feedback.take", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function commandSubmit(array $req): array { return $this->transport ? ($this->transport)("trossen.command.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function commandResult(array $req): array { return $this->transport ? ($this->transport)("trossen.command.result", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function submitCommandSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->commandSubmit($env); }
    public function submitFeedbackSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->feedbackSubmit($env); }
    public function encodeObservationWire(array $rec, int $tid = 0, bool $big = false): array { $raw = self::encodeObservation($rec); return $raw === null ? [22, []] : $this->encodeWire($tid, $raw, $big); }
    public const DOMAIN_DOF = 6;
    public const DOMAIN_CONTROL_HZ = 200;
    public const INTERBOTIX_OP_POSITION = 0;
    public const INTERBOTIX_OP_EXT_POSITION = 1;
    public const INTERBOTIX_OP_VELOCITY = 2;
    public const INTERBOTIX_OP_PWM = 3;
    public const INTERBOTIX_TORQUE_ON = 1;
    public const INTERBOTIX_TORQUE_OFF = 0;
    public const INTERBOTIX_GRIPPER_RELEASE = 0;
    public const INTERBOTIX_GRIPPER_GRASP = 1;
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
        "InterbotixManipulatorXS::start_robot" => true,
        "InterbotixArmXSInterface::set_ee_pose_components" => true,
        "InterbotixArmXSInterface::set_joint_positions" => true,
        "InterbotixArmXSInterface::go_to_home_pose" => true,
        "InterbotixArmXSInterface::go_to_sleep_pose" => true,
        "InterbotixGripperXSInterface::grasp" => true,
        "InterbotixGripperXSInterface::release" => true,
        "InterbotixRobotXSCore::robot_set_operating_modes" => true,
        "InterbotixRobotXSCore::robot_torque_enable" => true,
        "InterbotixRobotXSCore::robot_set_motor_registers" => true,
        "InterbotixRobotXSCore::robot_get_motor_registers" => true,
        "InterbotixRobotXSCore::robot_write_commands" => true,
        "InterbotixManipulatorXS::stop_robot" => true,
        "InterbotixArmXSInterface::set_joint_velocities" => true,
        "InterbotixRobotXSCore::robot_reboot_motors" => true,
        "InterbotixGripperXSInterface::set_pressure" => true,
    ];
    private const NATIVE_GROUP_SET = [
        "interbotix_xs_msgs" => true,
        "interbotix_xs_modules" => true,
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

final class InterbotixOperatingModeCmd {
    public const MAGIC = 1464999425;
    public int $cmdTargetType;
    public int $operatingMode;
    public int $torqueEnableBit;
    public int $profileVelMs;
    public int $profileAccMs;
    public function __construct(int $cmdTargetType = 0, int $operatingMode = 0, int $torqueEnableBit = 1, int $profileVelMs = 1200, int $profileAccMs = 300) {
        $this->cmdTargetType = $cmdTargetType; $this->operatingMode = $operatingMode; $this->torqueEnableBit = $torqueEnableBit; $this->profileVelMs = $profileVelMs; $this->profileAccMs = $profileAccMs;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->cmdTargetType >= 0 && $this->cmdTargetType <= 2 && $this->operatingMode >= 0 && $this->operatingMode <= 5 && $this->torqueEnableBit >= 0 && $this->torqueEnableBit <= 1 && $this->profileVelMs >= 0 && $this->profileVelMs <= 10000 && $this->profileAccMs >= 0 && $this->profileAccMs <= 5000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->cmdTargetType), Robot::writeI32Le($this->operatingMode), Robot::writeI32Le($this->torqueEnableBit), Robot::writeI32Le($this->profileVelMs), Robot::writeI32Le($this->profileAccMs));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class InterbotixJointGroupCmd {
    public const MAGIC = 1464999426;
    public int $groupIdx;
    public int $jointIdx;
    public int $angleMrad;
    public int $movingTimeMs;
    public int $accelTimeMs;
    public function __construct(int $groupIdx = 0, int $jointIdx = 1, int $angleMrad = 520, int $movingTimeMs = 1500, int $accelTimeMs = 300) {
        $this->groupIdx = $groupIdx; $this->jointIdx = $jointIdx; $this->angleMrad = $angleMrad; $this->movingTimeMs = $movingTimeMs; $this->accelTimeMs = $accelTimeMs;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->groupIdx >= 0 && $this->groupIdx <= 4 && $this->jointIdx >= 0 && $this->jointIdx <= 5 && $this->angleMrad >= -3142 && $this->angleMrad <= 3142 && $this->movingTimeMs >= 10 && $this->movingTimeMs <= 30000 && $this->accelTimeMs >= 0 && $this->accelTimeMs <= 10000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->groupIdx), Robot::writeI32Le($this->jointIdx), Robot::writeI32Le($this->angleMrad), Robot::writeI32Le($this->movingTimeMs), Robot::writeI32Le($this->accelTimeMs));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class InterbotixGripperPwmCmd {
    public const MAGIC = 1464999427;
    public int $gripperModeCode;
    public int $pwmCmdTicks;
    public int $delayMs;
    public int $pressurePermille;
    public int $sleepPoseBit;
    public function __construct(int $gripperModeCode = 1, int $pwmCmdTicks = 250, int $delayMs = 400, int $pressurePermille = 550, int $sleepPoseBit = 0) {
        $this->gripperModeCode = $gripperModeCode; $this->pwmCmdTicks = $pwmCmdTicks; $this->delayMs = $delayMs; $this->pressurePermille = $pressurePermille; $this->sleepPoseBit = $sleepPoseBit;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->gripperModeCode >= 0 && $this->gripperModeCode <= 2 && $this->pwmCmdTicks >= -500 && $this->pwmCmdTicks <= 500 && $this->delayMs >= 0 && $this->delayMs <= 5000 && $this->pressurePermille >= 100 && $this->pressurePermille <= 1000 && $this->sleepPoseBit >= 0 && $this->sleepPoseBit <= 1;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->gripperModeCode), Robot::writeI32Le($this->pwmCmdTicks), Robot::writeI32Le($this->delayMs), Robot::writeI32Le($this->pressurePermille), Robot::writeI32Le($this->sleepPoseBit));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class InterbotixArmTelemetry {
    public const MAGIC = 1464999428;
    public int $jointCount;
    public int $waistTempC;
    public int $shoulderTempC;
    public int $measQMrad;
    public int $torqueEnabledBit;
    public function __construct(int $jointCount = 6, int $waistTempC = 41, int $shoulderTempC = 43, int $measQMrad = 518, int $torqueEnabledBit = 1) {
        $this->jointCount = $jointCount; $this->waistTempC = $waistTempC; $this->shoulderTempC = $shoulderTempC; $this->measQMrad = $measQMrad; $this->torqueEnabledBit = $torqueEnabledBit;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->jointCount >= 1 && $this->jointCount <= 8 && $this->waistTempC >= 0 && $this->waistTempC <= 85 && $this->shoulderTempC >= 0 && $this->shoulderTempC <= 85 && $this->measQMrad >= -3142 && $this->measQMrad <= 3142 && $this->torqueEnabledBit >= 0 && $this->torqueEnabledBit <= 1;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->jointCount), Robot::writeI32Le($this->waistTempC), Robot::writeI32Le($this->shoulderTempC), Robot::writeI32Le($this->measQMrad), Robot::writeI32Le($this->torqueEnabledBit));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class InterbotixModeConfigClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function setOperatingModeAndTorque(InterbotixOperatingModeCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class InterbotixJointGroupClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function publishJointGroupCommand(InterbotixJointGroupCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class InterbotixGripperPwmClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function actuateGripperPwm(InterbotixGripperPwmCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class InterbotixArmTelemetryClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function readJointTempsAndLoads(InterbotixArmTelemetry $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitFeedbackSeq($seq, $wire);
    }
}
