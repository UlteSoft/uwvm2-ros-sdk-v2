<?php
declare(strict_types=1);
namespace UwRosV2\Platform;
require_once __DIR__ . '/observation.php';

final class Robot {
    public const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.leju.v1";
    public const DEFAULT_VERSION = 65536;
    public const DEFAULT_PROFILE_ID = 1738202912;
    public const HAS_PROFILE = true;
    public const HAS_RT = false;
    public const PROFILE_COUNT = 2;
    public const WIRE_TYPE_COUNT = 1;
    public const OFFICIAL_RECORD_COUNT = 17;
    public const OFFICIAL_CONSTANT_COUNT = 13;
    public const ROUTE_COUNT = 6;
    public const ROUTE_SAMPLE_COUNT = 6;
    public const FEEDBACK_ROUTE_COUNT = 2;
    public const COMMAND_ROUTE_COUNT = 4;
    public const RT_OP_COUNT = 0;
    public const NATIVE_METHOD_COUNT = 16;
    public const OPERATIONS = [
        "leju.version", "leju.profile", "leju.wire.decode", "leju.wire.encode",
        "leju.feedback.submit", "leju.feedback.take", "leju.command.submit", "leju.command.result"
    ];
    public const PROFILES = [
        "PROFILE_KUAVO_ROS2_1_0_0" => 3019308907, "PROFILE_KUAVO_1_0_0" => 1738202912
    ];
    public const WIRE_TYPES = [
        "WIRE_TYPE_KUAVO_MSGS_BATTERYINFO" => 1
    ];
    public const OFFICIAL_CONSTANTS = [
        "CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_KEEP" => 0, "CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_AUTO" => 1, "CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_EXTERN" => 2, "CONST_KUAVO_MSGS_MSG_BATTERYINFO_BATT_STATUS_DISCHARGING" => 0,
        "CONST_KUAVO_MSGS_MSG_BATTERYINFO_BATT_STATUS_CHARGING" => 1, "CONST_KUAVO_MSGS_MSG_ROBOTHANDPOSITION_HAND_LEFT" => 0, "CONST_KUAVO_MSGS_MSG_ROBOTHANDPOSITION_HAND_RIGHT" => 1, "CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_TROT" => 2,
        "CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_STANCE" => 0, "CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_WALK" => 1, "CONST_KUAVO_MSGS_MSG_SENSORSDATA_KUAVO_CONTROL_HZ" => 500, "CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_RL" => 3,
        "CONST_KUAVO_MSGS_SRV_CHANGEARMCTRLMODE_RESULT_OK" => 0
    ];
    public const OFFICIAL_RECORDS = [
        "kuavo_msgs/BatteryInfo", "kuavo_msgs/msg/BatteryInfo", "kuavo_msgs/msg/sensorsData", "kuavo_msgs/msg/jointCmd",
        "kuavo_msgs/msg/jointData", "kuavo_msgs/msg/imuData", "kuavo_msgs/msg/endEffectorData", "kuavo_msgs/msg/robotHandPosition",
        "kuavo_msgs/msg/robotHeadMotionData", "kuavo_msgs/msg/gaitTimeName", "kuavo_msgs/msg/footPose", "kuavo_msgs/srv/changeArmCtrlMode_Request",
        "kuavo_msgs/srv/changeArmCtrlMode_Response", "kuavo_msgs/srv/changeTorsoCtrlMode_Request", "kuavo_msgs/srv/changeTorsoCtrlMode_Response", "kuavo_msgs/srv/fkSrv_Request",
        "kuavo_msgs/srv/fkSrv_Response"
    ];
    public const ROUTES = [
        "/leju/read", "/leju/read", "/leju/publish", "/leju/call",
        "/leju/call", "/leju/publish"
    ];
    public const RT_OPERATIONS = [
    ];
    public const ROUTE_ROLES = [
        "/leju/read" => 'feedback',
        "/leju/publish" => 'command',
        "/leju/call" => 'command',
    ];
    private const OFFICIAL_RECORD_SET = [
        "kuavo_msgs/BatteryInfo" => true, "kuavo_msgs/msg/BatteryInfo" => true, "kuavo_msgs/msg/sensorsData" => true, "kuavo_msgs/msg/jointCmd" => true,
        "kuavo_msgs/msg/jointData" => true, "kuavo_msgs/msg/imuData" => true, "kuavo_msgs/msg/endEffectorData" => true, "kuavo_msgs/msg/robotHandPosition" => true,
        "kuavo_msgs/msg/robotHeadMotionData" => true, "kuavo_msgs/msg/gaitTimeName" => true, "kuavo_msgs/msg/footPose" => true, "kuavo_msgs/srv/changeArmCtrlMode_Request" => true,
        "kuavo_msgs/srv/changeArmCtrlMode_Response" => true, "kuavo_msgs/srv/changeTorsoCtrlMode_Request" => true, "kuavo_msgs/srv/changeTorsoCtrlMode_Response" => true, "kuavo_msgs/srv/fkSrv_Request" => true,
        "kuavo_msgs/srv/fkSrv_Response" => true
    ];
    private const ROUTE_SET = [
        "/leju/read" => true, "/leju/read" => true, "/leju/publish" => true, "/leju/call" => true,
        "/leju/call" => true, "/leju/publish" => true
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
    public const SAMPLE_FRAME = [0, 110, 190, 0, 0, 204, 247, 255, 255, 0, 0, 0, 0, 0, 0, 0, 0, 65, 0, 0, 0, 0, 0, 0, 0, 0, 253, 255, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0];
    private const RECORD_FIELDS = [
        ["name" => "voltage", "num" => 1, "idx" => 0, "off" => 1, "w" => 4, "big" => false, "sample" => [110, 190, 0, 0]],
        ["name" => "current", "num" => 2, "idx" => 0, "off" => 5, "w" => 4, "big" => false, "sample" => [204, 247, 255, 255]],
        ["name" => "percentage", "num" => 5, "idx" => 0, "off" => 17, "w" => 1, "big" => false, "sample" => [65]],
        ["name" => "temperatures", "num" => 8, "idx" => 1, "off" => 26, "w" => 2, "big" => false, "sample" => [253, 255]],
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
    public function version(): int { return $this->transport ? ($this->transport)("leju.version") : self::DEFAULT_VERSION; }
    public function profile(): int { return !self::HAS_PROFILE ? 0 : ($this->transport ? ($this->transport)("leju.profile") : self::DEFAULT_PROFILE_ID); }
    public function encodeWire(int $tid, array $payload, bool $big = false): array { return $this->transport ? ($this->transport)("leju.wire.encode", $tid, $big, $this->memoryIndex, $payload) : [0, $payload]; }
    public function decodeWire(int $tid, array $wire, bool $rmw = false): array { return $this->transport ? ($this->transport)("leju.wire.decode", $tid, $rmw, $this->memoryIndex, $wire) : [0, $wire]; }
    public function feedbackSubmit(array $req): array { return $this->transport ? ($this->transport)("leju.feedback.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function feedbackTake(array $req): array { return $this->transport ? ($this->transport)("leju.feedback.take", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function commandSubmit(array $req): array { return $this->transport ? ($this->transport)("leju.command.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function commandResult(array $req): array { return $this->transport ? ($this->transport)("leju.command.result", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function submitCommandSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->commandSubmit($env); }
    public function submitFeedbackSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->feedbackSubmit($env); }
    public function encodeObservationWire(array $rec, int $tid = 0, bool $big = false): array { $raw = self::encodeObservation($rec); return $raw === null ? [22, []] : $this->encodeWire($tid, $raw, $big); }
    public const DOMAIN_DOF = 28;
    public const DOMAIN_CONTROL_HZ = 500;
    public const KUAVO_PHASE_PASSIVE = 0;
    public const KUAVO_PHASE_STAND = 1;
    public const KUAVO_PHASE_TROT_WALK = 2;
    public const KUAVO_PHASE_ARM_TRAJ = 3;
    public const KUAVO_ARM_MODE_AUTO = 2;
    public const KUAVO_HAND_SIDE_LEFT = 0;
    public const KUAVO_HAND_SIDE_RIGHT = 1;
    public const KUAVO_BMS_NORMAL = 1;
    public const MUJOCO_SUBMIT_BYTES = 288;
    public const MUJOCO_RESULT_BYTES = 40;
    public const MUJOCO_STATUS_OUT_OF_RANGE = 13;
    public const MUJOCO_NQ = 15;
    public const MUJOCO_NV = 13;
    public const MUJOCO_NU = 3;
    public const MUJOCO_DIRECT_STEPS = 128;
    public static function writeI32Le(int $v): array { $u = $v & 0xffffffff; return [$u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff]; }
    public static function readI32Le(array $b, int $o): int { $u = ($b[$o] & 0xff) | (($b[$o+1] & 0xff) << 8) | (($b[$o+2] & 0xff) << 16) | (($b[$o+3] & 0xff) << 24); return ($u >= 2147483648) ? ($u - 4294967296) : $u; }
    private const NATIVE_METHOD_SET = [
        "KuavoRobot::init" => true,
        "KuavoRobot::controlArm" => true,
        "KuavoRobot::controlHand" => true,
        "KuavoRobot::controlHead" => true,
        "KuavoRobot::walk" => true,
        "KuavoRobot::stance" => true,
        "KuavoRobot::trot" => true,
        "KuavoRobot::changeArmCtrlMode" => true,
        "KuavoRobot::changeTorsoCtrlMode" => true,
        "KuavoRobot::getRobotState" => true,
        "KuavoRobot::getBatteryInfo" => true,
        "KuavoRobot::getImuData" => true,
        "KuavoRobot::solveFK" => true,
        "KuavoRobot::solveIK" => true,
        "KuavoRobot::emergencyStop" => true,
        "KuavoRobot::resetFault" => true,
    ];
    private const NATIVE_GROUP_SET = [
        "kuavo_msgs" => true,
        "kuavo_sdk" => true,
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

final class KuavoPhaseModeCmd {
    public const MAGIC = 1464996353;
    public int $gaitPhaseCode;
    public int $armCtrlMode;
    public int $chassisEnableBit;
    public int $calibZeroBit;
    public int $watchdogMs;
    public function __construct(int $gaitPhaseCode = 2, int $armCtrlMode = 2, int $chassisEnableBit = 1, int $calibZeroBit = 0, int $watchdogMs = 100) {
        $this->gaitPhaseCode = $gaitPhaseCode; $this->armCtrlMode = $armCtrlMode; $this->chassisEnableBit = $chassisEnableBit; $this->calibZeroBit = $calibZeroBit; $this->watchdogMs = $watchdogMs;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->gaitPhaseCode >= 0 && $this->gaitPhaseCode <= 6 && $this->armCtrlMode >= 0 && $this->armCtrlMode <= 3 && $this->chassisEnableBit >= 0 && $this->chassisEnableBit <= 1 && $this->calibZeroBit >= 0 && $this->calibZeroBit <= 1 && $this->watchdogMs >= 10 && $this->watchdogMs <= 5000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->gaitPhaseCode), Robot::writeI32Le($this->armCtrlMode), Robot::writeI32Le($this->chassisEnableBit), Robot::writeI32Le($this->calibZeroBit), Robot::writeI32Le($this->watchdogMs));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class KuavoWholeBodyJointCmd {
    public const MAGIC = 1464996354;
    public int $jointSlotIdx;
    public int $qDesMrad;
    public int $dqDesMradS;
    public int $cmdVxMmS;
    public int $cmdWzMradS;
    public function __construct(int $jointSlotIdx = 4, int $qDesMrad = 320, int $dqDesMradS = 600, int $cmdVxMmS = 450, int $cmdWzMradS = 0) {
        $this->jointSlotIdx = $jointSlotIdx; $this->qDesMrad = $qDesMrad; $this->dqDesMradS = $dqDesMradS; $this->cmdVxMmS = $cmdVxMmS; $this->cmdWzMradS = $cmdWzMradS;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->jointSlotIdx >= 0 && $this->jointSlotIdx <= 27 && $this->qDesMrad >= -3142 && $this->qDesMrad <= 3142 && $this->dqDesMradS >= -8000 && $this->dqDesMradS <= 8000 && $this->cmdVxMmS >= -1200 && $this->cmdVxMmS <= 1500 && $this->cmdWzMradS >= -1200 && $this->cmdWzMradS <= 1200;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->jointSlotIdx), Robot::writeI32Le($this->qDesMrad), Robot::writeI32Le($this->dqDesMradS), Robot::writeI32Le($this->cmdVxMmS), Robot::writeI32Le($this->cmdWzMradS));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class KuavoDexHandHeadCmd {
    public const MAGIC = 1464996355;
    public int $handSideCode;
    public int $fingerMask;
    public int $graspPermille;
    public int $headYawMrad;
    public int $headPitchMrad;
    public function __construct(int $handSideCode = 1, int $fingerMask = 31, int $graspPermille = 700, int $headYawMrad = 100, int $headPitchMrad = -150) {
        $this->handSideCode = $handSideCode; $this->fingerMask = $fingerMask; $this->graspPermille = $graspPermille; $this->headYawMrad = $headYawMrad; $this->headPitchMrad = $headPitchMrad;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->handSideCode >= 0 && $this->handSideCode <= 1 && $this->fingerMask >= 0 && $this->fingerMask <= 63 && $this->graspPermille >= 0 && $this->graspPermille <= 1000 && $this->headYawMrad >= -1200 && $this->headYawMrad <= 1200 && $this->headPitchMrad >= -600 && $this->headPitchMrad <= 600;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->handSideCode), Robot::writeI32Le($this->fingerMask), Robot::writeI32Le($this->graspPermille), Robot::writeI32Le($this->headYawMrad), Robot::writeI32Le($this->headPitchMrad));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class KuavoHumanoidTelemetry {
    public const MAGIC = 1464996356;
    public int $gaitPhaseCode;
    public int $packVoltageMv;
    public int $battSocPct;
    public int $jointQMrad;
    public int $tempMaxMc;
    public function __construct(int $gaitPhaseCode = 2, int $packVoltageMv = 51200, int $battSocPct = 86, int $jointQMrad = 318, int $tempMaxMc = 38500) {
        $this->gaitPhaseCode = $gaitPhaseCode; $this->packVoltageMv = $packVoltageMv; $this->battSocPct = $battSocPct; $this->jointQMrad = $jointQMrad; $this->tempMaxMc = $tempMaxMc;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->gaitPhaseCode >= 0 && $this->gaitPhaseCode <= 6 && $this->packVoltageMv >= 38000 && $this->packVoltageMv <= 58800 && $this->battSocPct >= 0 && $this->battSocPct <= 100 && $this->jointQMrad >= -3142 && $this->jointQMrad <= 3142 && $this->tempMaxMc >= -10000 && $this->tempMaxMc <= 90000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->gaitPhaseCode), Robot::writeI32Le($this->packVoltageMv), Robot::writeI32Le($this->battSocPct), Robot::writeI32Le($this->jointQMrad), Robot::writeI32Le($this->tempMaxMc));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class KuavoPhaseLifecycleClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function changeGaitPhaseAndArmMode(KuavoPhaseModeCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class KuavoWholeBodyMotionClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function publishWholeBodyCmd(KuavoWholeBodyJointCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class KuavoDexHandHeadClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function controlDexHandAndHead(KuavoDexHandHeadCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class KuavoHumanoidTelemetryClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function readBatteryAndSensors(KuavoHumanoidTelemetry $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitFeedbackSeq($seq, $wire);
    }
}
