<?php
declare(strict_types=1);
namespace UwRosV2\Platform;
require_once __DIR__ . '/observation.php';

final class Robot {
    public const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.ros.v1";
    public const DEFAULT_VERSION = 131072;
    public const DEFAULT_PROFILE_ID = 2483816442;
    public const HAS_PROFILE = true;
    public const HAS_RT = false;
    public const PROFILE_COUNT = 2;
    public const WIRE_TYPE_COUNT = 1;
    public const OFFICIAL_RECORD_COUNT = 16;
    public const OFFICIAL_CONSTANT_COUNT = 13;
    public const ROUTE_COUNT = 6;
    public const ROUTE_SAMPLE_COUNT = 6;
    public const FEEDBACK_ROUTE_COUNT = 2;
    public const COMMAND_ROUTE_COUNT = 4;
    public const RT_OP_COUNT = 0;
    public const NATIVE_METHOD_COUNT = 16;
    public const OPERATIONS = [
        "ros.version", "ros.profile", "ros.wire.decode", "ros.wire.encode",
        "ros.feedback.submit", "ros.feedback.take", "ros.command.submit", "ros.command.result"
    ];
    public const PROFILES = [
        "PROFILE_COMMON_2_0_0" => 2483816442, "PROFILE_ROS1_1_15_0" => 3097326217
    ];
    public const WIRE_TYPES = [
        "WIRE_TYPE_GEOMETRY_MSGS_QUATERNION" => 1
    ];
    public const OFFICIAL_CONSTANTS = [
        "CONST_ROS1_BRIDGE_BRIDGE_ROS1_TO_ROS2" => 1, "CONST_ROS1_BRIDGE_BRIDGE_ROS2_TO_ROS1" => 2, "CONST_ROS1_BRIDGE_BRIDGE_BIDIRECTIONAL" => 3, "CONST_GEOMETRY_MSGS_MSG_QUATERNION_QUATERNION_BYTES" => 32,
        "CONST_TF2_ROS_TF_STATIC_TRUE" => 1, "CONST_TF2_ROS_TF_STATIC_FALSE" => 0, "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_CHARGING" => 1, "CONST_STD_SRVS_SRV_SETBOOL_SUCCESS_TRUE" => 1,
        "CONST_GEOMETRY_MSGS_MSG_POSE_POSE_BYTES" => 56, "CONST_GEOMETRY_MSGS_MSG_TRANSFORM_TRANSFORM_BYTES" => 56, "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_DISCHARGING" => 2, "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_FULL" => 4,
        "CONST_STD_SRVS_SRV_SETBOOL_SUCCESS_FALSE" => 0
    ];
    public const OFFICIAL_RECORDS = [
        "geometry_msgs/Quaternion", "geometry_msgs/msg/Quaternion", "geometry_msgs/msg/Vector3", "geometry_msgs/msg/Point",
        "geometry_msgs/msg/Pose", "geometry_msgs/msg/PoseStamped", "geometry_msgs/msg/Twist", "geometry_msgs/msg/Transform",
        "geometry_msgs/msg/TransformStamped", "geometry_msgs/msg/WrenchStamped", "tf2_msgs/msg/TFMessage", "tf2_msgs/srv/FrameGraph_Request",
        "tf2_msgs/srv/FrameGraph_Response", "sensor_msgs/msg/JointState", "nav_msgs/msg/Odometry", "std_msgs/msg/Header"
    ];
    public const ROUTES = [
        "/ros/read", "/ros/read", "/ros/publish", "/ros/call",
        "/ros/publish", "/ros/call"
    ];
    public const RT_OPERATIONS = [
    ];
    public const ROUTE_ROLES = [
        "/ros/read" => 'feedback',
        "/ros/publish" => 'command',
        "/ros/call" => 'command',
    ];
    private const OFFICIAL_RECORD_SET = [
        "geometry_msgs/Quaternion" => true, "geometry_msgs/msg/Quaternion" => true, "geometry_msgs/msg/Vector3" => true, "geometry_msgs/msg/Point" => true,
        "geometry_msgs/msg/Pose" => true, "geometry_msgs/msg/PoseStamped" => true, "geometry_msgs/msg/Twist" => true, "geometry_msgs/msg/Transform" => true,
        "geometry_msgs/msg/TransformStamped" => true, "geometry_msgs/msg/WrenchStamped" => true, "tf2_msgs/msg/TFMessage" => true, "tf2_msgs/srv/FrameGraph_Request" => true,
        "tf2_msgs/srv/FrameGraph_Response" => true, "sensor_msgs/msg/JointState" => true, "nav_msgs/msg/Odometry" => true, "std_msgs/msg/Header" => true
    ];
    private const ROUTE_SET = [
        "/ros/read" => true, "/ros/read" => true, "/ros/publish" => true, "/ros/call" => true,
        "/ros/publish" => true, "/ros/call" => true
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
    public const SAMPLE_FRAME = [0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 224, 63, 0, 0, 0, 0, 0, 0, 224, 191, 0, 0, 0, 0, 0, 0, 224, 63, 0, 0, 0, 0, 0, 0, 224, 63];
    private const RECORD_FIELDS = [
        ["name" => "x", "num" => 0, "idx" => 0, "off" => 4, "w" => 8, "big" => false, "sample" => [0, 0, 0, 0, 0, 0, 224, 63]],
        ["name" => "y", "num" => 1, "idx" => 0, "off" => 12, "w" => 8, "big" => false, "sample" => [0, 0, 0, 0, 0, 0, 224, 191]],
        ["name" => "z", "num" => 2, "idx" => 0, "off" => 20, "w" => 8, "big" => false, "sample" => [0, 0, 0, 0, 0, 0, 224, 63]],
        ["name" => "w", "num" => 3, "idx" => 0, "off" => 28, "w" => 8, "big" => false, "sample" => [0, 0, 0, 0, 0, 0, 224, 63]],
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
            $b = Observation::projectBytes($data, $n, 3, $f["num"], $f["idx"], $loc);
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
    public function version(): int { return $this->transport ? ($this->transport)("ros.version") : self::DEFAULT_VERSION; }
    public function profile(): int { return !self::HAS_PROFILE ? 0 : ($this->transport ? ($this->transport)("ros.profile") : self::DEFAULT_PROFILE_ID); }
    public function encodeWire(int $tid, array $payload, bool $big = false): array { return $this->transport ? ($this->transport)("ros.wire.encode", $tid, $big, $this->memoryIndex, $payload) : [0, $payload]; }
    public function decodeWire(int $tid, array $wire, bool $rmw = false): array { return $this->transport ? ($this->transport)("ros.wire.decode", $tid, $rmw, $this->memoryIndex, $wire) : [0, $wire]; }
    public function feedbackSubmit(array $req): array { return $this->transport ? ($this->transport)("ros.feedback.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function feedbackTake(array $req): array { return $this->transport ? ($this->transport)("ros.feedback.take", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function commandSubmit(array $req): array { return $this->transport ? ($this->transport)("ros.command.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function commandResult(array $req): array { return $this->transport ? ($this->transport)("ros.command.result", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function submitCommandSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->commandSubmit($env); }
    public function submitFeedbackSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->feedbackSubmit($env); }
    public function encodeObservationWire(array $rec, int $tid = 0, bool $big = false): array { $raw = self::encodeObservation($rec); return $raw === null ? [22, []] : $this->encodeWire($tid, $raw, $big); }
    public const DOMAIN_DOF = 8;
    public const DOMAIN_CONTROL_HZ = 200;
    public const ROS_BRIDGE_INACTIVE = 0;
    public const ROS_BRIDGE_ROS1_TO_ROS2 = 1;
    public const ROS_BRIDGE_ROS2_TO_ROS1 = 2;
    public const ROS_BRIDGE_BIDIRECTIONAL = 3;
    public const ROS_QOS_RELIABLE = 1;
    public const ROS_QOS_BEST_EFFORT = 2;
    public const ROS_TF_STATIC = 1;
    public const ROS_TF_DYNAMIC = 0;
    public const MUJOCO_SUBMIT_BYTES = 288;
    public const MUJOCO_RESULT_BYTES = 40;
    public const MUJOCO_STATUS_OUT_OF_RANGE = 13;
    public const MUJOCO_NQ = 7;
    public const MUJOCO_NV = 7;
    public const MUJOCO_NU = 7;
    public const MUJOCO_DIRECT_STEPS = 128;
    public static function writeI32Le(int $v): array { $u = $v & 0xffffffff; return [$u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff]; }
    public static function readI32Le(array $b, int $o): int { $u = ($b[$o] & 0xff) | (($b[$o+1] & 0xff) << 8) | (($b[$o+2] & 0xff) << 16) | (($b[$o+3] & 0xff) << 24); return ($u >= 2147483648) ? ($u - 4294967296) : $u; }
    private const NATIVE_METHOD_SET = [
        "BridgeFactory::create_bridge" => true,
        "BridgeFactory::convert_ros1_to_ros2" => true,
        "BridgeFactory::convert_ros2_to_ros1" => true,
        "TransformBroadcaster::sendTransform" => true,
        "StaticTransformBroadcaster::sendTransform" => true,
        "BufferCore::lookupTransform" => true,
        "Quaternion::normalize" => true,
        "Quaternion::toMatrix" => true,
        "Header::stampNow" => true,
        "Header::setFrameId" => true,
        "Odometry::getPose" => true,
        "BridgeStats::getDroppedCount" => true,
        "BufferCore::canTransform" => true,
        "TransformBroadcaster::sendTransforms" => true,
        "Quaternion::fromRPY" => true,
        "BridgeFactory::destroy_bridge" => true,
    ];
    private const NATIVE_GROUP_SET = [
        "geometry_msgs" => true,
        "tf2_msgs" => true,
        "sensor_msgs" => true,
        "ros1_bridge" => true,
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

final class RosBridgeRouteModeCmd {
    public const MAGIC = 1464998657;
    public int $bridgeDirCode;
    public int $qosReliability;
    public int $latchDurability;
    public int $queueDepth;
    public int $bridgeChannelId;
    public function __construct(int $bridgeDirCode = 3, int $qosReliability = 1, int $latchDurability = 1, int $queueDepth = 16, int $bridgeChannelId = 1) {
        $this->bridgeDirCode = $bridgeDirCode; $this->qosReliability = $qosReliability; $this->latchDurability = $latchDurability; $this->queueDepth = $queueDepth; $this->bridgeChannelId = $bridgeChannelId;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->bridgeDirCode >= 0 && $this->bridgeDirCode <= 3 && $this->qosReliability >= 1 && $this->qosReliability <= 2 && $this->latchDurability >= 0 && $this->latchDurability <= 2 && $this->queueDepth >= 1 && $this->queueDepth <= 1024 && $this->bridgeChannelId >= 1 && $this->bridgeChannelId <= 4096;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->bridgeDirCode), Robot::writeI32Le($this->qosReliability), Robot::writeI32Le($this->latchDurability), Robot::writeI32Le($this->queueDepth), Robot::writeI32Le($this->bridgeChannelId));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class RosTf2TransformFrameCmd {
    public const MAGIC = 1464998658;
    public int $tfStaticBit;
    public int $quatXMilli;
    public int $quatYMilli;
    public int $quatZMilli;
    public int $quatWMilli;
    public function __construct(int $tfStaticBit = 0, int $quatXMilli = 0, int $quatYMilli = 0, int $quatZMilli = 707, int $quatWMilli = 707) {
        $this->tfStaticBit = $tfStaticBit; $this->quatXMilli = $quatXMilli; $this->quatYMilli = $quatYMilli; $this->quatZMilli = $quatZMilli; $this->quatWMilli = $quatWMilli;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->tfStaticBit >= 0 && $this->tfStaticBit <= 1 && $this->quatXMilli >= -1000 && $this->quatXMilli <= 1000 && $this->quatYMilli >= -1000 && $this->quatYMilli <= 1000 && $this->quatZMilli >= -1000 && $this->quatZMilli <= 1000 && $this->quatWMilli >= -1000 && $this->quatWMilli <= 1000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->tfStaticBit), Robot::writeI32Le($this->quatXMilli), Robot::writeI32Le($this->quatYMilli), Robot::writeI32Le($this->quatZMilli), Robot::writeI32Le($this->quatWMilli));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class RosRelayTopicCmd {
    public const MAGIC = 1464998659;
    public int $topicHashMod;
    public int $payloadCapBytes;
    public int $bigEndianBit;
    public int $rmwWrapBit;
    public int $throttleHz;
    public function __construct(int $topicHashMod = 1042, int $payloadCapBytes = 512, int $bigEndianBit = 0, int $rmwWrapBit = 1, int $throttleHz = 50) {
        $this->topicHashMod = $topicHashMod; $this->payloadCapBytes = $payloadCapBytes; $this->bigEndianBit = $bigEndianBit; $this->rmwWrapBit = $rmwWrapBit; $this->throttleHz = $throttleHz;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->topicHashMod >= 1 && $this->topicHashMod <= 999999 && $this->payloadCapBytes >= 8 && $this->payloadCapBytes <= 65536 && $this->bigEndianBit >= 0 && $this->bigEndianBit <= 1 && $this->rmwWrapBit >= 0 && $this->rmwWrapBit <= 1 && $this->throttleHz >= 1 && $this->throttleHz <= 1000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->topicHashMod), Robot::writeI32Le($this->payloadCapBytes), Robot::writeI32Le($this->bigEndianBit), Robot::writeI32Le($this->rmwWrapBit), Robot::writeI32Le($this->throttleHz));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class RosBridgeTelemetry {
    public const MAGIC = 1464998660;
    public int $bridgeDirCode;
    public int $txMsgCount;
    public int $dropCount;
    public int $transcodeLatUs;
    public int $clockSkewUs;
    public function __construct(int $bridgeDirCode = 3, int $txMsgCount = 1024, int $dropCount = 0, int $transcodeLatUs = 18, int $clockSkewUs = 4) {
        $this->bridgeDirCode = $bridgeDirCode; $this->txMsgCount = $txMsgCount; $this->dropCount = $dropCount; $this->transcodeLatUs = $transcodeLatUs; $this->clockSkewUs = $clockSkewUs;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->bridgeDirCode >= 0 && $this->bridgeDirCode <= 3 && $this->txMsgCount >= 0 && $this->txMsgCount <= 10000000 && $this->dropCount >= 0 && $this->dropCount <= 100000 && $this->transcodeLatUs >= 1 && $this->transcodeLatUs <= 50000 && $this->clockSkewUs >= -100000 && $this->clockSkewUs <= 100000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->bridgeDirCode), Robot::writeI32Le($this->txMsgCount), Robot::writeI32Le($this->dropCount), Robot::writeI32Le($this->transcodeLatUs), Robot::writeI32Le($this->clockSkewUs));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class RosBridgeLifecycleClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function configureBridgeDirection(RosBridgeRouteModeCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class RosTf2TransformClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function broadcastTransformQuaternion(RosTf2TransformFrameCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class RosRelayChannelClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function transcodeAndRelayTopic(RosRelayTopicCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class RosBridgeTelemetryClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function decodeBridgeHealth(RosBridgeTelemetry $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitFeedbackSeq($seq, $wire);
    }
}
