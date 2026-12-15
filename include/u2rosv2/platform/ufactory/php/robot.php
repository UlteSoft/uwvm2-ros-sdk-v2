<?php
declare(strict_types=1);
namespace UwRosV2\Platform;
require_once __DIR__ . '/observation.php';

final class Robot {
    public const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.ufactory.v1";
    public const DEFAULT_VERSION = 65536;
    public const DEFAULT_PROFILE_ID = 740312003;
    public const HAS_PROFILE = true;
    public const HAS_RT = false;
    public const PROFILE_COUNT = 2;
    public const WIRE_TYPE_COUNT = 1;
    public const OFFICIAL_RECORD_COUNT = 20;
    public const OFFICIAL_CONSTANT_COUNT = 13;
    public const ROUTE_COUNT = 6;
    public const ROUTE_SAMPLE_COUNT = 6;
    public const FEEDBACK_ROUTE_COUNT = 2;
    public const COMMAND_ROUTE_COUNT = 4;
    public const RT_OP_COUNT = 0;
    public const NATIVE_METHOD_COUNT = 16;
    public const OPERATIONS = [
        "ufactory.version", "ufactory.profile", "ufactory.wire.decode", "ufactory.wire.encode",
        "ufactory.feedback.submit", "ufactory.feedback.take", "ufactory.command.submit", "ufactory.command.result"
    ];
    public const PROFILES = [
        "PROFILE_XARM_ROS2_2_0_0" => 2924500240, "PROFILE_XARM_ROS_1_0_0" => 740312003
    ];
    public const WIRE_TYPES = [
        "WIRE_TYPE_XARM_MSGS_IOSTATE" => 1
    ];
    public const OFFICIAL_CONSTANTS = [
        "CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_POS_TRAJ" => 0, "CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_SERVO_J" => 1, "CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_TEACH_J" => 2, "CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_CART_VEL" => 5,
        "CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_SPORT" => 1, "CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_READY" => 2, "CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_STOP" => 4, "CONST_XARM_MSGS_MSG_IOSTATE_DIGITAL_PORT_COUNT" => 8,
        "CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_PAUSE" => 3, "CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_SYS_ERROR" => 5, "CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_CART_LINEAR" => 4, "CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_JOG" => 6,
        "CONST_XARM_MSGS_MSG_IOSTATE_CGPIO_INPUT_COUNT" => 16
    ];
    public const OFFICIAL_RECORDS = [
        "xarm_msgs/IOState", "xarm_msgs/msg/IOState", "xarm_msgs/msg/RobotMsg", "xarm_msgs/msg/CIOState",
        "xarm_msgs/msg/MoveVelocity", "xarm_msgs/srv/MoveJoint_Request", "xarm_msgs/srv/MoveJoint_Response", "xarm_msgs/srv/MoveCartesian_Request",
        "xarm_msgs/srv/MoveCartesian_Response", "xarm_msgs/srv/SetInt16_Request", "xarm_msgs/srv/SetInt16_Response", "xarm_msgs/srv/GripperMove_Request",
        "xarm_msgs/srv/GripperMove_Response", "xarm_msgs/srv/SetDigitalIO_Request", "xarm_msgs/srv/SetDigitalIO_Response", "xarm_msgs/msg/FtcSnapshot",
        "xarm_msgs/srv/SetFloat32_Request", "xarm_msgs/srv/SetFloat32_Response", "xarm_msgs/srv/Call_Request", "xarm_msgs/srv/Call_Response"
    ];
    public const ROUTES = [
        "/ufactory/read", "/ufactory/read", "/ufactory/call", "/ufactory/publish",
        "/ufactory/call", "/ufactory/publish"
    ];
    public const RT_OPERATIONS = [
    ];
    public const ROUTE_ROLES = [
        "/ufactory/read" => 'feedback',
        "/ufactory/call" => 'command',
        "/ufactory/publish" => 'command',
    ];
    private const OFFICIAL_RECORD_SET = [
        "xarm_msgs/IOState" => true, "xarm_msgs/msg/IOState" => true, "xarm_msgs/msg/RobotMsg" => true, "xarm_msgs/msg/CIOState" => true,
        "xarm_msgs/msg/MoveVelocity" => true, "xarm_msgs/srv/MoveJoint_Request" => true, "xarm_msgs/srv/MoveJoint_Response" => true, "xarm_msgs/srv/MoveCartesian_Request" => true,
        "xarm_msgs/srv/MoveCartesian_Response" => true, "xarm_msgs/srv/SetInt16_Request" => true, "xarm_msgs/srv/SetInt16_Response" => true, "xarm_msgs/srv/GripperMove_Request" => true,
        "xarm_msgs/srv/GripperMove_Response" => true, "xarm_msgs/srv/SetDigitalIO_Request" => true, "xarm_msgs/srv/SetDigitalIO_Response" => true, "xarm_msgs/msg/FtcSnapshot" => true,
        "xarm_msgs/srv/SetFloat32_Request" => true, "xarm_msgs/srv/SetFloat32_Response" => true, "xarm_msgs/srv/Call_Request" => true, "xarm_msgs/srv/Call_Response" => true
    ];
    private const ROUTE_SET = [
        "/ufactory/read" => true, "/ufactory/read" => true, "/ufactory/call" => true, "/ufactory/publish" => true,
        "/ufactory/call" => true, "/ufactory/publish" => true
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
    public const SAMPLE_FRAME = [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 160, 63, 0, 0, 96, 64];
    private const RECORD_FIELDS = [
        ["name" => "digital_1", "num" => 0, "idx" => 0, "off" => 0, "w" => 4, "big" => false, "sample" => [1, 0, 0, 0]],
        ["name" => "digital_2", "num" => 1, "idx" => 0, "off" => 4, "w" => 4, "big" => false, "sample" => [0, 0, 0, 0]],
        ["name" => "analog_1", "num" => 2, "idx" => 0, "off" => 8, "w" => 4, "big" => false, "sample" => [0, 0, 160, 63]],
        ["name" => "analog_2", "num" => 3, "idx" => 0, "off" => 12, "w" => 4, "big" => false, "sample" => [0, 0, 96, 64]],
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
    public function version(): int { return $this->transport ? ($this->transport)("ufactory.version") : self::DEFAULT_VERSION; }
    public function profile(): int { return !self::HAS_PROFILE ? 0 : ($this->transport ? ($this->transport)("ufactory.profile") : self::DEFAULT_PROFILE_ID); }
    public function encodeWire(int $tid, array $payload, bool $big = false): array { return $this->transport ? ($this->transport)("ufactory.wire.encode", $tid, $big, $this->memoryIndex, $payload) : [0, $payload]; }
    public function decodeWire(int $tid, array $wire, bool $rmw = false): array { return $this->transport ? ($this->transport)("ufactory.wire.decode", $tid, $rmw, $this->memoryIndex, $wire) : [0, $wire]; }
    public function feedbackSubmit(array $req): array { return $this->transport ? ($this->transport)("ufactory.feedback.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function feedbackTake(array $req): array { return $this->transport ? ($this->transport)("ufactory.feedback.take", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function commandSubmit(array $req): array { return $this->transport ? ($this->transport)("ufactory.command.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function commandResult(array $req): array { return $this->transport ? ($this->transport)("ufactory.command.result", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function submitCommandSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->commandSubmit($env); }
    public function submitFeedbackSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->feedbackSubmit($env); }
    public function encodeObservationWire(array $rec, int $tid = 0, bool $big = false): array { $raw = self::encodeObservation($rec); return $raw === null ? [22, []] : $this->encodeWire($tid, $raw, $big); }
    public const DOMAIN_DOF = 7;
    public const DOMAIN_CONTROL_HZ = 250;
    public const XARM_MODE_POS_TRAJ = 0;
    public const XARM_MODE_SERVO_J = 1;
    public const XARM_MODE_JOINT_TEACH = 2;
    public const XARM_MODE_CART_VEL = 5;
    public const XARM_STATE_SPORT = 1;
    public const XARM_STATE_READY = 2;
    public const XARM_STATE_STOP = 4;
    public const XARM_ERR_NONE = 0;
    public const MUJOCO_SUBMIT_BYTES = 288;
    public const MUJOCO_RESULT_BYTES = 40;
    public const MUJOCO_STATUS_OUT_OF_RANGE = 13;
    public const MUJOCO_NQ = 6;
    public const MUJOCO_NV = 6;
    public const MUJOCO_NU = 6;
    public const MUJOCO_DIRECT_STEPS = 128;
    public static function writeI32Le(int $v): array { $u = $v & 0xffffffff; return [$u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff]; }
    public static function readI32Le(array $b, int $o): int { $u = ($b[$o] & 0xff) | (($b[$o+1] & 0xff) << 8) | (($b[$o+2] & 0xff) << 16) | (($b[$o+3] & 0xff) << 24); return ($u >= 2147483648) ? ($u - 4294967296) : $u; }
    private const NATIVE_METHOD_SET = [
        "XArmAPI::motion_enable" => true,
        "XArmAPI::set_mode" => true,
        "XArmAPI::set_state" => true,
        "XArmAPI::clean_error" => true,
        "XArmAPI::clean_warn" => true,
        "XArmAPI::set_servo_angle" => true,
        "XArmAPI::set_servo_angle_j" => true,
        "XArmAPI::set_position" => true,
        "XArmAPI::set_servo_cartesian" => true,
        "XArmAPI::set_gripper_enable" => true,
        "XArmAPI::set_gripper_position" => true,
        "XArmAPI::set_tgpio_digital" => true,
        "XArmAPI::set_cgpio_digital" => true,
        "XArmAPI::get_state" => true,
        "XArmAPI::get_err_warn_code" => true,
        "XArmAPI::emergency_stop" => true,
    ];
    private const NATIVE_GROUP_SET = [
        "xarm_msgs" => true,
        "xarm_api" => true,
        "XArmAPI" => true,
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

final class XArmAxisStateModeCmd {
    public const MAGIC = 1464999937;
    public int $motionEnableBit;
    public int $ctrlModeCode;
    public int $robotStateReq;
    public int $cleanErrorBit;
    public int $axisDofCnt;
    public function __construct(int $motionEnableBit = 1, int $ctrlModeCode = 1, int $robotStateReq = 0, int $cleanErrorBit = 1, int $axisDofCnt = 7) {
        $this->motionEnableBit = $motionEnableBit; $this->ctrlModeCode = $ctrlModeCode; $this->robotStateReq = $robotStateReq; $this->cleanErrorBit = $cleanErrorBit; $this->axisDofCnt = $axisDofCnt;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->motionEnableBit >= 0 && $this->motionEnableBit <= 1 && $this->ctrlModeCode >= 0 && $this->ctrlModeCode <= 7 && $this->robotStateReq >= 0 && $this->robotStateReq <= 5 && $this->cleanErrorBit >= 0 && $this->cleanErrorBit <= 1 && $this->axisDofCnt >= 5 && $this->axisDofCnt <= 7;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->motionEnableBit), Robot::writeI32Le($this->ctrlModeCode), Robot::writeI32Le($this->robotStateReq), Robot::writeI32Le($this->cleanErrorBit), Robot::writeI32Le($this->axisDofCnt));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class XArmServoJointCmd {
    public const MAGIC = 1464999938;
    public int $servoStreamBit;
    public int $axisIndex;
    public int $angleMdeg;
    public int $speedMdegS;
    public int $accMdegS2;
    public function __construct(int $servoStreamBit = 1, int $axisIndex = 2, int $angleMdeg = 45000, int $speedMdegS = 30000, int $accMdegS2 = 60000) {
        $this->servoStreamBit = $servoStreamBit; $this->axisIndex = $axisIndex; $this->angleMdeg = $angleMdeg; $this->speedMdegS = $speedMdegS; $this->accMdegS2 = $accMdegS2;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->servoStreamBit >= 0 && $this->servoStreamBit <= 1 && $this->axisIndex >= 0 && $this->axisIndex <= 6 && $this->angleMdeg >= -360000 && $this->angleMdeg <= 360000 && $this->speedMdegS >= 100 && $this->speedMdegS <= 180000 && $this->accMdegS2 >= 100 && $this->accMdegS2 <= 500000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->servoStreamBit), Robot::writeI32Le($this->axisIndex), Robot::writeI32Le($this->angleMdeg), Robot::writeI32Le($this->speedMdegS), Robot::writeI32Le($this->accMdegS2));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class XArmGripperIoCmd {
    public const MAGIC = 1464999939;
    public int $gripperEnableBit;
    public int $gripperPosTicks;
    public int $gripperSpeedTicks;
    public int $tgpioDoMask;
    public int $cgpioDoMask;
    public function __construct(int $gripperEnableBit = 1, int $gripperPosTicks = 450, int $gripperSpeedTicks = 1500, int $tgpioDoMask = 1, int $cgpioDoMask = 2) {
        $this->gripperEnableBit = $gripperEnableBit; $this->gripperPosTicks = $gripperPosTicks; $this->gripperSpeedTicks = $gripperSpeedTicks; $this->tgpioDoMask = $tgpioDoMask; $this->cgpioDoMask = $cgpioDoMask;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->gripperEnableBit >= 0 && $this->gripperEnableBit <= 1 && $this->gripperPosTicks >= 0 && $this->gripperPosTicks <= 850 && $this->gripperSpeedTicks >= 100 && $this->gripperSpeedTicks <= 5000 && $this->tgpioDoMask >= 0 && $this->tgpioDoMask <= 3 && $this->cgpioDoMask >= 0 && $this->cgpioDoMask <= 255;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->gripperEnableBit), Robot::writeI32Le($this->gripperPosTicks), Robot::writeI32Le($this->gripperSpeedTicks), Robot::writeI32Le($this->tgpioDoMask), Robot::writeI32Le($this->cgpioDoMask));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class XArmRealtimeTelemetry {
    public const MAGIC = 1464999940;
    public int $errCode;
    public int $warnCode;
    public int $digitalIoWord;
    public int $measQMdeg;
    public int $collisionSens;
    public function __construct(int $errCode = 0, int $warnCode = 0, int $digitalIoWord = 1, int $measQMdeg = 44990, int $collisionSens = 3) {
        $this->errCode = $errCode; $this->warnCode = $warnCode; $this->digitalIoWord = $digitalIoWord; $this->measQMdeg = $measQMdeg; $this->collisionSens = $collisionSens;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->errCode >= 0 && $this->errCode <= 255 && $this->warnCode >= 0 && $this->warnCode <= 255 && $this->digitalIoWord >= 0 && $this->digitalIoWord <= 65535 && $this->measQMdeg >= -360000 && $this->measQMdeg <= 360000 && $this->collisionSens >= 0 && $this->collisionSens <= 5;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->errCode), Robot::writeI32Le($this->warnCode), Robot::writeI32Le($this->digitalIoWord), Robot::writeI32Le($this->measQMdeg), Robot::writeI32Le($this->collisionSens));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class XArmMotionStateClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function enableAndConfigureMode(XArmAxisStateModeCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class XArmServoMotionClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function sendServoJointSetpoint(XArmServoJointCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class XArmGripperCioClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function controlGripperAndGpio(XArmGripperIoCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class XArmRealtimeTelemetryClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function decodeIoAndErrorState(XArmRealtimeTelemetry $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitFeedbackSeq($seq, $wire);
    }
}
