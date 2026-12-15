<?php
declare(strict_types=1);
namespace UwRosV2\Platform;
require_once __DIR__ . '/observation.php';

final class Robot {
    public const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.nvidia.v1";
    public const DEFAULT_VERSION = 196864;
    public const DEFAULT_PROFILE_ID = 4155559655;
    public const HAS_PROFILE = true;
    public const HAS_RT = false;
    public const PROFILE_COUNT = 1;
    public const WIRE_TYPE_COUNT = 1;
    public const OFFICIAL_RECORD_COUNT = 19;
    public const OFFICIAL_CONSTANT_COUNT = 13;
    public const ROUTE_COUNT = 3;
    public const ROUTE_SAMPLE_COUNT = 3;
    public const FEEDBACK_ROUTE_COUNT = 1;
    public const COMMAND_ROUTE_COUNT = 2;
    public const RT_OP_COUNT = 0;
    public const NATIVE_METHOD_COUNT = 16;
    public const OPERATIONS = [
        "nvidia.version", "nvidia.profile", "nvidia.wire.decode", "nvidia.wire.encode",
        "nvidia.feedback.submit", "nvidia.feedback.take", "nvidia.command.submit", "nvidia.command.result"
    ];
    public const PROFILES = [
        "PROFILE_ISAAC_NOVA_3_1_0" => 4155559655
    ];
    public const WIRE_TYPES = [
        "WIRE_TYPE_ISAAC_ROS_NOVA_INTERFACES_ENCODERTICKS" => 1
    ];
    public const OFFICIAL_CONSTANTS = [
        "CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_CORRELATEDTIMESTAMP_SYNC_PTP_LOCKED" => 1, "CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_CORRELATEDTIMESTAMP_SYNC_PHC_READY" => 2, "CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_ENCODERTICKS_WHEEL_LEFT" => 0, "CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_ENCODERTICKS_WHEEL_RIGHT" => 1,
        "CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_NOVADIAGNOSTICS_ORIN_NOMINAL" => 0, "CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_NOVADIAGNOSTICS_ORIN_THERMAL_WARN" => 1, "CONST_NAV2_CONTROLLER_NAV_CMD_AUTONOMOUS" => 2, "CONST_ISAAC_ROS_SEGWAY_RMP_RMP_ENABLE_MOTORS" => 1,
        "CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_NOVADIAGNOSTICS_ORIN_THERMAL_CRIT" => 2, "CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_CORRELATEDTIMESTAMP_SYNC_HOLDOVER" => 3, "CONST_ISAAC_ROS_SEGWAY_RMP_RMP_DISABLE_MOTORS" => 0, "CONST_NAV2_CONTROLLER_NAV_CMD_TELEOP" => 1,
        "CONST_ISAAC_ROS_NOVA_NOVA_CARTER_DOF" => 2
    ];
    public const OFFICIAL_RECORDS = [
        "isaac_ros_nova_interfaces/EncoderTicks", "isaac_ros_nova_interfaces/msg/EncoderTicks", "isaac_ros_nova_interfaces/msg/CorrelatedTimestamp", "isaac_ros_nova_interfaces/msg/NovaDiagnostics",
        "sensor_msgs/msg/JointState", "sensor_msgs/msg/Imu", "sensor_msgs/msg/BatteryState", "nav_msgs/msg/Odometry",
        "geometry_msgs/msg/Twist", "geometry_msgs/msg/TwistStamped", "diagnostic_msgs/msg/DiagnosticArray", "std_srvs/srv/SetBool_Request",
        "std_srvs/srv/SetBool_Response", "isaac_ros_nova_interfaces/msg/NovaStatus", "isaac_ros_segway_rmp/msg/SegwayStatus", "isaac_ros_segway_rmp/srv/ResetIntegrator_Request",
        "isaac_ros_segway_rmp/srv/ResetIntegrator_Response", "sensor_msgs/msg/LaserScan", "nav_msgs/msg/Path"
    ];
    public const ROUTES = [
        "/nvidia/read", "/nvidia/call", "/nvidia/publish"
    ];
    public const RT_OPERATIONS = [
    ];
    public const ROUTE_ROLES = [
        "/nvidia/read" => 'feedback',
        "/nvidia/call" => 'command',
        "/nvidia/publish" => 'command',
    ];
    private const OFFICIAL_RECORD_SET = [
        "isaac_ros_nova_interfaces/EncoderTicks" => true, "isaac_ros_nova_interfaces/msg/EncoderTicks" => true, "isaac_ros_nova_interfaces/msg/CorrelatedTimestamp" => true, "isaac_ros_nova_interfaces/msg/NovaDiagnostics" => true,
        "sensor_msgs/msg/JointState" => true, "sensor_msgs/msg/Imu" => true, "sensor_msgs/msg/BatteryState" => true, "nav_msgs/msg/Odometry" => true,
        "geometry_msgs/msg/Twist" => true, "geometry_msgs/msg/TwistStamped" => true, "diagnostic_msgs/msg/DiagnosticArray" => true, "std_srvs/srv/SetBool_Request" => true,
        "std_srvs/srv/SetBool_Response" => true, "isaac_ros_nova_interfaces/msg/NovaStatus" => true, "isaac_ros_segway_rmp/msg/SegwayStatus" => true, "isaac_ros_segway_rmp/srv/ResetIntegrator_Request" => true,
        "isaac_ros_segway_rmp/srv/ResetIntegrator_Response" => true, "sensor_msgs/msg/LaserScan" => true, "nav_msgs/msg/Path" => true
    ];
    private const ROUTE_SET = [
        "/nvidia/read" => true, "/nvidia/call" => true, "/nvidia/publish" => true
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
    public const SAMPLE_FRAME = [0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 0, 0, 0, 102, 114, 97, 109, 101, 0, 0, 0, 120, 86, 52, 18, 177, 203, 116, 0, 0, 0, 0, 0, 5, 0, 0, 0, 1, 0, 0, 0];
    private const RECORD_FIELDS = [
        ["name" => "left_ticks", "num" => 3, "idx" => 0, "off" => 24, "w" => 4, "big" => false, "sample" => [120, 86, 52, 18]],
        ["name" => "right_ticks", "num" => 4, "idx" => 0, "off" => 28, "w" => 4, "big" => false, "sample" => [177, 203, 116, 0]],
        ["name" => "encoder_timestamp", "num" => 5, "idx" => 0, "off" => 36, "w" => 8, "big" => false, "sample" => [5, 0, 0, 0, 1, 0, 0, 0]],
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
    public function version(): int { return $this->transport ? ($this->transport)("nvidia.version") : self::DEFAULT_VERSION; }
    public function profile(): int { return !self::HAS_PROFILE ? 0 : ($this->transport ? ($this->transport)("nvidia.profile") : self::DEFAULT_PROFILE_ID); }
    public function encodeWire(int $tid, array $payload, bool $big = false): array { return $this->transport ? ($this->transport)("nvidia.wire.encode", $tid, $big, $this->memoryIndex, $payload) : [0, $payload]; }
    public function decodeWire(int $tid, array $wire, bool $rmw = false): array { return $this->transport ? ($this->transport)("nvidia.wire.decode", $tid, $rmw, $this->memoryIndex, $wire) : [0, $wire]; }
    public function feedbackSubmit(array $req): array { return $this->transport ? ($this->transport)("nvidia.feedback.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function feedbackTake(array $req): array { return $this->transport ? ($this->transport)("nvidia.feedback.take", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function commandSubmit(array $req): array { return $this->transport ? ($this->transport)("nvidia.command.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function commandResult(array $req): array { return $this->transport ? ($this->transport)("nvidia.command.result", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function submitCommandSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->commandSubmit($env); }
    public function submitFeedbackSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->feedbackSubmit($env); }
    public function encodeObservationWire(array $rec, int $tid = 0, bool $big = false): array { $raw = self::encodeObservation($rec); return $raw === null ? [22, []] : $this->encodeWire($tid, $raw, $big); }
    public const DOMAIN_DOF = 4;
    public const DOMAIN_CONTROL_HZ = 100;
    public const NOVA_STATE_UNCONFIGURED = 1;
    public const NOVA_STATE_ACTIVE = 3;
    public const NOVA_NAV_TELEOP = 1;
    public const NOVA_NAV_AUTONOMOUS = 2;
    public const NOVA_HAWK_SYNC_ON = 1;
    public const NOVA_LIDAR_XT32 = 2;
    public const NOVA_CORRELATE_OK = 0;
    public const NOVA_FAULT_NONE = 0;
    public const MUJOCO_SUBMIT_BYTES = 288;
    public const MUJOCO_RESULT_BYTES = 40;
    public const MUJOCO_STATUS_OUT_OF_RANGE = 13;
    public const MUJOCO_NQ = 15;
    public const MUJOCO_NV = 14;
    public const MUJOCO_NU = 8;
    public const MUJOCO_DIRECT_STEPS = 128;
    public static function writeI32Le(int $v): array { $u = $v & 0xffffffff; return [$u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff]; }
    public static function readI32Le(array $b, int $o): int { $u = ($b[$o] & 0xff) | (($b[$o+1] & 0xff) << 8) | (($b[$o+2] & 0xff) << 16) | (($b[$o+3] & 0xff) << 24); return ($u >= 2147483648) ? ($u - 4294967296) : $u; }
    private const NATIVE_METHOD_SET = [
        "NovaNode::OnConfigure" => true,
        "NovaNode::OnActivate" => true,
        "CorrelatedTimestampDriver::Publish" => true,
        "EncoderTicksNode::PublishTicks" => true,
        "HawkDriverNode::StartStream" => true,
        "LidarDriverNode::StartScan" => true,
        "SegwayRmpNode::SendCmdVel" => true,
        "SegwayRmpNode::GetOdometry" => true,
        "SegwayRmpNode::GetBatteryState" => true,
        "NovaPreflightChecker::RunAll" => true,
        "NovaDiagAggregator::Collect" => true,
        "PtpClockSync::CheckOffset" => true,
        "NovaNode::OnDeactivate" => true,
        "SegwayRmpNode::ResetOdometry" => true,
        "CorrelatedTimestampDriver::Sync" => true,
        "PtpClockSync::GetClockState" => true,
    ];
    private const NATIVE_GROUP_SET = [
        "isaac_ros_nova_interfaces" => true,
        "isaac_ros_nova" => true,
        "isaac_ros_segway_rmp" => true,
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

final class NovaLifecycleModeCmd {
    public const MAGIC = 1464996865;
    public int $lifecycleReqCode;
    public int $navModeCode;
    public int $rmpDriveEnable;
    public int $sensorRigMask;
    public int $watchdogMs;
    public function __construct(int $lifecycleReqCode = 3, int $navModeCode = 2, int $rmpDriveEnable = 1, int $sensorRigMask = 15, int $watchdogMs = 200) {
        $this->lifecycleReqCode = $lifecycleReqCode; $this->navModeCode = $navModeCode; $this->rmpDriveEnable = $rmpDriveEnable; $this->sensorRigMask = $sensorRigMask; $this->watchdogMs = $watchdogMs;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->lifecycleReqCode >= 1 && $this->lifecycleReqCode <= 4 && $this->navModeCode >= 0 && $this->navModeCode <= 3 && $this->rmpDriveEnable >= 0 && $this->rmpDriveEnable <= 1 && $this->sensorRigMask >= 0 && $this->sensorRigMask <= 63 && $this->watchdogMs >= 20 && $this->watchdogMs <= 5000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->lifecycleReqCode), Robot::writeI32Le($this->navModeCode), Robot::writeI32Le($this->rmpDriveEnable), Robot::writeI32Le($this->sensorRigMask), Robot::writeI32Le($this->watchdogMs));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class NovaChassisNavCmd {
    public const MAGIC = 1464996866;
    public int $cmdPriorityCode;
    public int $vxMmS;
    public int $vyMmS;
    public int $wzMradS;
    public int $wheelLimitRpm;
    public function __construct(int $cmdPriorityCode = 2, int $vxMmS = 1100, int $vyMmS = 0, int $wzMradS = 350, int $wheelLimitRpm = 180) {
        $this->cmdPriorityCode = $cmdPriorityCode; $this->vxMmS = $vxMmS; $this->vyMmS = $vyMmS; $this->wzMradS = $wzMradS; $this->wheelLimitRpm = $wheelLimitRpm;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->cmdPriorityCode >= 0 && $this->cmdPriorityCode <= 4 && $this->vxMmS >= -2000 && $this->vxMmS <= 2000 && $this->vyMmS >= -500 && $this->vyMmS <= 500 && $this->wzMradS >= -2500 && $this->wzMradS <= 2500 && $this->wheelLimitRpm >= 10 && $this->wheelLimitRpm <= 400;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->cmdPriorityCode), Robot::writeI32Le($this->vxMmS), Robot::writeI32Le($this->vyMmS), Robot::writeI32Le($this->wzMradS), Robot::writeI32Le($this->wheelLimitRpm));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class NovaSensorSyncCmd {
    public const MAGIC = 1464996867;
    public int $syncEnableBit;
    public int $hawkFpsHz;
    public int $lidarHz;
    public int $ptpOffsetUs;
    public int $exposureUs;
    public function __construct(int $syncEnableBit = 1, int $hawkFpsHz = 30, int $lidarHz = 10, int $ptpOffsetUs = 12, int $exposureUs = 8500) {
        $this->syncEnableBit = $syncEnableBit; $this->hawkFpsHz = $hawkFpsHz; $this->lidarHz = $lidarHz; $this->ptpOffsetUs = $ptpOffsetUs; $this->exposureUs = $exposureUs;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->syncEnableBit >= 0 && $this->syncEnableBit <= 1 && $this->hawkFpsHz >= 10 && $this->hawkFpsHz <= 60 && $this->lidarHz >= 5 && $this->lidarHz <= 20 && $this->ptpOffsetUs >= -1000 && $this->ptpOffsetUs <= 1000 && $this->exposureUs >= 100 && $this->exposureUs <= 30000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->syncEnableBit), Robot::writeI32Le($this->hawkFpsHz), Robot::writeI32Le($this->lidarHz), Robot::writeI32Le($this->ptpOffsetUs), Robot::writeI32Le($this->exposureUs));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class NovaHealthTelemetry {
    public const MAGIC = 1464996868;
    public int $platformStateCode;
    public int $leftTicksDelta;
    public int $rightTicksDelta;
    public int $correlateErrUs;
    public int $orinTempMc;
    public function __construct(int $platformStateCode = 3, int $leftTicksDelta = 2048, int $rightTicksDelta = 2052, int $correlateErrUs = 45, int $orinTempMc = 54200) {
        $this->platformStateCode = $platformStateCode; $this->leftTicksDelta = $leftTicksDelta; $this->rightTicksDelta = $rightTicksDelta; $this->correlateErrUs = $correlateErrUs; $this->orinTempMc = $orinTempMc;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->platformStateCode >= 1 && $this->platformStateCode <= 4 && $this->leftTicksDelta >= -100000 && $this->leftTicksDelta <= 100000 && $this->rightTicksDelta >= -100000 && $this->rightTicksDelta <= 100000 && $this->correlateErrUs >= 0 && $this->correlateErrUs <= 5000 && $this->orinTempMc >= 0 && $this->orinTempMc <= 95000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->platformStateCode), Robot::writeI32Le($this->leftTicksDelta), Robot::writeI32Le($this->rightTicksDelta), Robot::writeI32Le($this->correlateErrUs), Robot::writeI32Le($this->orinTempMc));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class NovaSystemLifecycleClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function activateNovaManager(NovaLifecycleModeCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class NovaOdometryNavClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function sendCarterTwistCommand(NovaChassisNavCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class NovaHawkSensorSyncClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function configureHawkPtpSync(NovaSensorSyncCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class NovaHealthTelemetryClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function decodeEncoderTicks(NovaHealthTelemetry $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitFeedbackSeq($seq, $wire);
    }
}
