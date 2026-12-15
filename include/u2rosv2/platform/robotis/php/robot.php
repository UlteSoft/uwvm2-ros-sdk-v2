<?php
declare(strict_types=1);
namespace UwRosV2\Platform;
require_once __DIR__ . '/observation.php';

final class Robot {
    public const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.robotis.v1";
    public const DEFAULT_VERSION = 66054;
    public const DEFAULT_PROFILE_ID = 169880558;
    public const HAS_PROFILE = true;
    public const HAS_RT = false;
    public const PROFILE_COUNT = 2;
    public const WIRE_TYPE_COUNT = 1;
    public const OFFICIAL_RECORD_COUNT = 18;
    public const OFFICIAL_CONSTANT_COUNT = 16;
    public const ROUTE_COUNT = 6;
    public const ROUTE_SAMPLE_COUNT = 6;
    public const FEEDBACK_ROUTE_COUNT = 2;
    public const COMMAND_ROUTE_COUNT = 4;
    public const RT_OP_COUNT = 0;
    public const NATIVE_METHOD_COUNT = 16;
    public const OPERATIONS = [
        "robotis.version", "robotis.profile", "robotis.wire.decode", "robotis.wire.encode",
        "robotis.feedback.submit", "robotis.feedback.take", "robotis.command.submit", "robotis.command.result"
    ];
    public const PROFILES = [
        "PROFILE_TURTLEBOT3_ROS2_2_2_6" => 2017983292, "PROFILE_TURTLEBOT3_1_2_6" => 169880558
    ];
    public const WIRE_TYPES = [
        "WIRE_TYPE_TURTLEBOT3_MSGS_SENSORSTATE" => 1
    ];
    public const OFFICIAL_CONSTANTS = [
        "CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUMPER_FORWARD" => 1, "CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUMPER_BACKWARD" => 2, "CONST_TURTLEBOT3_MSGS_SENSORSTATE_CLIFF" => 1, "CONST_TURTLEBOT3_MSGS_SENSORSTATE_SONAR" => 1,
        "CONST_TURTLEBOT3_MSGS_SENSORSTATE_ILLUMINATION" => 1, "CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUTTON0" => 1, "CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUTTON1" => 2, "CONST_TURTLEBOT3_MSGS_SENSORSTATE_ERROR_LEFT_MOTOR" => 1,
        "CONST_TURTLEBOT3_MSGS_SENSORSTATE_ERROR_RIGHT_MOTOR" => 2, "CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_ON" => 1, "CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_OFF" => 2, "CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_DISABLE" => 0,
        "CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_ENABLE" => 1, "CONST_DYNAMIXEL_SDK_PROTOCOL_VERSION_2_0" => 2, "CONST_DYNAMIXEL_SDK_COMM_SUCCESS" => 0, "CONST_DYNAMIXEL_SDK_COMM_TX_FAIL" => -1001
    ];
    public const OFFICIAL_RECORDS = [
        "turtlebot3_msgs/SensorState", "turtlebot3_msgs/msg/SensorState", "turtlebot3_msgs/msg/Sound", "turtlebot3_msgs/msg/VersionInfo",
        "turtlebot3_msgs/srv/Sound_Request", "turtlebot3_msgs/srv/Sound_Response", "dynamixel_sdk_custom_interfaces/msg/SetPosition", "dynamixel_sdk_custom_interfaces/srv/GetPosition_Request",
        "dynamixel_sdk_custom_interfaces/srv/GetPosition_Response", "dynamixel_workbench_msgs/msg/DynamixelState", "dynamixel_workbench_msgs/msg/DynamixelStateList", "dynamixel_workbench_msgs/srv/DynamixelCommand_Request",
        "dynamixel_workbench_msgs/srv/DynamixelCommand_Response", "dynamixel_workbench_msgs/msg/XM", "dynamixel_workbench_msgs/srv/GetDynamixelInfo_Request", "dynamixel_workbench_msgs/srv/GetDynamixelInfo_Response",
        "turtlebot3_msgs/srv/TakePanorama_Request", "turtlebot3_msgs/srv/TakePanorama_Response"
    ];
    public const ROUTES = [
        "/robotis/read", "/robotis/read", "/robotis/call", "/robotis/call",
        "/robotis/publish", "/robotis/publish"
    ];
    public const RT_OPERATIONS = [
    ];
    public const ROUTE_ROLES = [
        "/robotis/read" => 'feedback',
        "/robotis/call" => 'command',
        "/robotis/publish" => 'command',
    ];
    private const OFFICIAL_RECORD_SET = [
        "turtlebot3_msgs/SensorState" => true, "turtlebot3_msgs/msg/SensorState" => true, "turtlebot3_msgs/msg/Sound" => true, "turtlebot3_msgs/msg/VersionInfo" => true,
        "turtlebot3_msgs/srv/Sound_Request" => true, "turtlebot3_msgs/srv/Sound_Response" => true, "dynamixel_sdk_custom_interfaces/msg/SetPosition" => true, "dynamixel_sdk_custom_interfaces/srv/GetPosition_Request" => true,
        "dynamixel_sdk_custom_interfaces/srv/GetPosition_Response" => true, "dynamixel_workbench_msgs/msg/DynamixelState" => true, "dynamixel_workbench_msgs/msg/DynamixelStateList" => true, "dynamixel_workbench_msgs/srv/DynamixelCommand_Request" => true,
        "dynamixel_workbench_msgs/srv/DynamixelCommand_Response" => true, "dynamixel_workbench_msgs/msg/XM" => true, "dynamixel_workbench_msgs/srv/GetDynamixelInfo_Request" => true, "dynamixel_workbench_msgs/srv/GetDynamixelInfo_Response" => true,
        "turtlebot3_msgs/srv/TakePanorama_Request" => true, "turtlebot3_msgs/srv/TakePanorama_Response" => true
    ];
    private const ROUTE_SET = [
        "/robotis/read" => true, "/robotis/read" => true, "/robotis/call" => true, "/robotis/call" => true,
        "/robotis/publish" => true, "/robotis/publish" => true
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
    public const SAMPLE_FRAME = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 0, 0, 0, 102, 114, 97, 109, 101, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 151, 255, 255, 255, 44, 1, 0, 0, 0, 0, 68, 65];
    private const RECORD_FIELDS = [
        ["name" => "bumper", "num" => 4, "idx" => 0, "off" => 21, "w" => 1, "big" => false, "sample" => [3]],
        ["name" => "left_encoder", "num" => 11, "idx" => 0, "off" => 37, "w" => 4, "big" => false, "sample" => [151, 255, 255, 255]],
        ["name" => "right_encoder", "num" => 12, "idx" => 0, "off" => 41, "w" => 4, "big" => false, "sample" => [44, 1, 0, 0]],
        ["name" => "battery", "num" => 13, "idx" => 0, "off" => 45, "w" => 4, "big" => false, "sample" => [0, 0, 68, 65]],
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
    public function version(): int { return $this->transport ? ($this->transport)("robotis.version") : self::DEFAULT_VERSION; }
    public function profile(): int { return !self::HAS_PROFILE ? 0 : ($this->transport ? ($this->transport)("robotis.profile") : self::DEFAULT_PROFILE_ID); }
    public function encodeWire(int $tid, array $payload, bool $big = false): array { return $this->transport ? ($this->transport)("robotis.wire.encode", $tid, $big, $this->memoryIndex, $payload) : [0, $payload]; }
    public function decodeWire(int $tid, array $wire, bool $rmw = false): array { return $this->transport ? ($this->transport)("robotis.wire.decode", $tid, $rmw, $this->memoryIndex, $wire) : [0, $wire]; }
    public function feedbackSubmit(array $req): array { return $this->transport ? ($this->transport)("robotis.feedback.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function feedbackTake(array $req): array { return $this->transport ? ($this->transport)("robotis.feedback.take", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function commandSubmit(array $req): array { return $this->transport ? ($this->transport)("robotis.command.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function commandResult(array $req): array { return $this->transport ? ($this->transport)("robotis.command.result", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function submitCommandSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->commandSubmit($env); }
    public function submitFeedbackSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->feedbackSubmit($env); }
    public function encodeObservationWire(array $rec, int $tid = 0, bool $big = false): array { $raw = self::encodeObservation($rec); return $raw === null ? [22, []] : $this->encodeWire($tid, $raw, $big); }
    public const DOMAIN_DOF = 6;
    public const DOMAIN_CONTROL_HZ = 250;
    public const DXL_TORQUE_DISABLE = 0;
    public const DXL_TORQUE_ENABLE = 1;
    public const DXL_MODE_CURRENT = 0;
    public const DXL_MODE_VELOCITY = 1;
    public const DXL_MODE_POSITION = 3;
    public const DXL_MODE_EXT_POSITION = 4;
    public const TB3_BUMPER_NONE = 0;
    public const DXL_COMM_SUCCESS = 0;
    public const MUJOCO_SUBMIT_BYTES = 288;
    public const MUJOCO_RESULT_BYTES = 40;
    public const MUJOCO_STATUS_OUT_OF_RANGE = 13;
    public const MUJOCO_NQ = 27;
    public const MUJOCO_NV = 26;
    public const MUJOCO_NU = 20;
    public const MUJOCO_DIRECT_STEPS = 128;
    public static function writeI32Le(int $v): array { $u = $v & 0xffffffff; return [$u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff]; }
    public static function readI32Le(array $b, int $o): int { $u = ($b[$o] & 0xff) | (($b[$o+1] & 0xff) << 8) | (($b[$o+2] & 0xff) << 16) | (($b[$o+3] & 0xff) << 24); return ($u >= 2147483648) ? ($u - 4294967296) : $u; }
    private const NATIVE_METHOD_SET = [
        "PortHandler::openPort" => true,
        "PortHandler::setBaudRate" => true,
        "PacketHandler::ping" => true,
        "PacketHandler::write1ByteTxRx" => true,
        "PacketHandler::write4ByteTxRx" => true,
        "PacketHandler::read4ByteTxRx" => true,
        "GroupSyncWrite::addParam" => true,
        "GroupSyncWrite::txPacket" => true,
        "GroupSyncRead::txRxPacket" => true,
        "GroupBulkWrite::txPacket" => true,
        "GroupBulkRead::txRxPacket" => true,
        "TurtleBot3::drive" => true,
        "TurtleBot3::setSound" => true,
        "TurtleBot3::getSensorState" => true,
        "PortHandler::closePort" => true,
        "PacketHandler::getRxPacketError" => true,
    ];
    private const NATIVE_GROUP_SET = [
        "dynamixel_sdk" => true,
        "turtlebot3_msgs" => true,
        "dynamixel_workbench_msgs" => true,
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

final class DynamixelOperatingModeCmd {
    public const MAGIC = 1464998401;
    public int $dxlMotorId;
    public int $operatingMode;
    public int $torqueEnableBit;
    public int $protocolVer;
    public int $baudrateCode;
    public function __construct(int $dxlMotorId = 1, int $operatingMode = 3, int $torqueEnableBit = 1, int $protocolVer = 2, int $baudrateCode = 3) {
        $this->dxlMotorId = $dxlMotorId; $this->operatingMode = $operatingMode; $this->torqueEnableBit = $torqueEnableBit; $this->protocolVer = $protocolVer; $this->baudrateCode = $baudrateCode;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->dxlMotorId >= 1 && $this->dxlMotorId <= 252 && $this->operatingMode >= 0 && $this->operatingMode <= 16 && $this->torqueEnableBit >= 0 && $this->torqueEnableBit <= 1 && $this->protocolVer >= 1 && $this->protocolVer <= 2 && $this->baudrateCode >= 0 && $this->baudrateCode <= 7;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->dxlMotorId), Robot::writeI32Le($this->operatingMode), Robot::writeI32Le($this->torqueEnableBit), Robot::writeI32Le($this->protocolVer), Robot::writeI32Le($this->baudrateCode));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class DynamixelSyncGoalCmd {
    public const MAGIC = 1464998402;
    public int $servoCount;
    public int $targetMotorId;
    public int $goalTickPos;
    public int $profileVelTicks;
    public int $goalCurrentMa;
    public function __construct(int $servoCount = 4, int $targetMotorId = 2, int $goalTickPos = 2048, int $profileVelTicks = 150, int $goalCurrentMa = 600) {
        $this->servoCount = $servoCount; $this->targetMotorId = $targetMotorId; $this->goalTickPos = $goalTickPos; $this->profileVelTicks = $profileVelTicks; $this->goalCurrentMa = $goalCurrentMa;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->servoCount >= 1 && $this->servoCount <= 12 && $this->targetMotorId >= 1 && $this->targetMotorId <= 252 && $this->goalTickPos >= -1048575 && $this->goalTickPos <= 1048575 && $this->profileVelTicks >= 0 && $this->profileVelTicks <= 32767 && $this->goalCurrentMa >= -5000 && $this->goalCurrentMa <= 5000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->servoCount), Robot::writeI32Le($this->targetMotorId), Robot::writeI32Le($this->goalTickPos), Robot::writeI32Le($this->profileVelTicks), Robot::writeI32Le($this->goalCurrentMa));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class DynamixelRegisterIoCmd {
    public const MAGIC = 1464998403;
    public int $regAddr;
    public int $regWidthBytes;
    public int $regVal;
    public int $tb3SoundId;
    public int $ledStatusBit;
    public function __construct(int $regAddr = 116, int $regWidthBytes = 4, int $regVal = 2048, int $tb3SoundId = 1, int $ledStatusBit = 1) {
        $this->regAddr = $regAddr; $this->regWidthBytes = $regWidthBytes; $this->regVal = $regVal; $this->tb3SoundId = $tb3SoundId; $this->ledStatusBit = $ledStatusBit;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->regAddr >= 0 && $this->regAddr <= 650 && $this->regWidthBytes >= 1 && $this->regWidthBytes <= 4 && $this->regVal >= -1000000 && $this->regVal <= 1000000 && $this->tb3SoundId >= 0 && $this->tb3SoundId <= 6 && $this->ledStatusBit >= 0 && $this->ledStatusBit <= 1;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->regAddr), Robot::writeI32Le($this->regWidthBytes), Robot::writeI32Le($this->regVal), Robot::writeI32Le($this->tb3SoundId), Robot::writeI32Le($this->ledStatusBit));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class DynamixelBusTelemetry {
    public const MAGIC = 1464998404;
    public int $bumperStateMask;
    public int $battVoltageMv;
    public int $leftEncTicks;
    public int $rightEncTicks;
    public int $hwErrStatus;
    public function __construct(int $bumperStateMask = 0, int $battVoltageMv = 11800, int $leftEncTicks = 4096, int $rightEncTicks = 4100, int $hwErrStatus = 0) {
        $this->bumperStateMask = $bumperStateMask; $this->battVoltageMv = $battVoltageMv; $this->leftEncTicks = $leftEncTicks; $this->rightEncTicks = $rightEncTicks; $this->hwErrStatus = $hwErrStatus;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->bumperStateMask >= 0 && $this->bumperStateMask <= 15 && $this->battVoltageMv >= 9500 && $this->battVoltageMv <= 13200 && $this->leftEncTicks >= -10000000 && $this->leftEncTicks <= 10000000 && $this->rightEncTicks >= -10000000 && $this->rightEncTicks <= 10000000 && $this->hwErrStatus >= 0 && $this->hwErrStatus <= 255;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->bumperStateMask), Robot::writeI32Le($this->battVoltageMv), Robot::writeI32Le($this->leftEncTicks), Robot::writeI32Le($this->rightEncTicks), Robot::writeI32Le($this->hwErrStatus));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class DynamixelTorqueModeClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function setOperatingModeAndTorque(DynamixelOperatingModeCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class DynamixelSyncWriteClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function groupSyncWriteGoalPositions(DynamixelSyncGoalCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class DynamixelControlTableClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function writeControlTableRegister(DynamixelRegisterIoCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class DynamixelBusTelemetryClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function decodeTurtleBot3SensorState(DynamixelBusTelemetry $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitFeedbackSeq($seq, $wire);
    }
}
