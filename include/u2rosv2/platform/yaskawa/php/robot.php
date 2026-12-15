<?php
declare(strict_types=1);
namespace UwRosV2\Platform;
require_once __DIR__ . '/observation.php';

final class Robot {
    public const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.yaskawa.v1";
    public const DEFAULT_VERSION = 512;
    public const DEFAULT_PROFILE_ID = 2733954916;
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
        "yaskawa.version", "yaskawa.profile", "yaskawa.wire.decode", "yaskawa.wire.encode",
        "yaskawa.feedback.submit", "yaskawa.feedback.take", "yaskawa.command.submit", "yaskawa.command.result"
    ];
    public const PROFILES = [
        "PROFILE_MOTOROS2_0_2_0" => 2733954916
    ];
    public const WIRE_TYPES = [
        "WIRE_TYPE_MOTOROS2_INTERFACES_ERRORINFO" => 1
    ];
    public const OFFICIAL_CONSTANTS = [
        "CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_READY" => 0, "CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_UNSPECIFIED" => 1, "CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_ALARM" => 2, "CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_HOLD" => 4,
        "CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_SUCCESS" => 0, "CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_BUSY" => 1, "CONST_MOTOROS2_INTERFACES_MSG_ERRORINFO_ERR_NOT_IN_REMOTE" => 1027, "CONST_MOTOROS2_INTERFACES_SRV_STARTTRAJMODE_RESULT_OK" => 0,
        "CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_ESTOP" => 8, "CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_SERVO_OFF" => 16, "CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_INVALID_DATA" => 2, "CONST_MOTOROS2_INTERFACES_MSG_ERRORINFO_ERR_INVALID_FRAME" => 1028,
        "CONST_MOTOROS2_INTERFACES_SRV_STARTTRAJMODE_RESULT_NOT_READY" => 1
    ];
    public const OFFICIAL_RECORDS = [
        "motoros2_interfaces/ErrorInfo", "motoros2_interfaces/msg/ErrorInfo", "motoros2_interfaces/msg/MotionReady", "motoros2_interfaces/msg/QueueResultEnum",
        "motoros2_interfaces/srv/StartTrajMode_Request", "motoros2_interfaces/srv/StartTrajMode_Response", "motoros2_interfaces/srv/StopTrajMode_Request", "motoros2_interfaces/srv/StopTrajMode_Response",
        "motoros2_interfaces/srv/ReadSingleIO_Request", "motoros2_interfaces/srv/ReadSingleIO_Response", "motoros2_interfaces/srv/WriteSingleIO_Request", "motoros2_interfaces/srv/WriteSingleIO_Response",
        "motoros2_interfaces/srv/ResetError_Request", "motoros2_interfaces/srv/ResetError_Response", "motoros2_interfaces/msg/LogItem", "motoros2_interfaces/srv/StartPointQueueMode_Request",
        "motoros2_interfaces/srv/StartPointQueueMode_Response", "motoros2_interfaces/srv/SelectTool_Request", "motoros2_interfaces/srv/SelectTool_Response"
    ];
    public const ROUTES = [
        "/yaskawa/read", "/yaskawa/publish", "/yaskawa/call"
    ];
    public const RT_OPERATIONS = [
    ];
    public const ROUTE_ROLES = [
        "/yaskawa/read" => 'feedback',
        "/yaskawa/publish" => 'command',
        "/yaskawa/call" => 'command',
    ];
    private const OFFICIAL_RECORD_SET = [
        "motoros2_interfaces/ErrorInfo" => true, "motoros2_interfaces/msg/ErrorInfo" => true, "motoros2_interfaces/msg/MotionReady" => true, "motoros2_interfaces/msg/QueueResultEnum" => true,
        "motoros2_interfaces/srv/StartTrajMode_Request" => true, "motoros2_interfaces/srv/StartTrajMode_Response" => true, "motoros2_interfaces/srv/StopTrajMode_Request" => true, "motoros2_interfaces/srv/StopTrajMode_Response" => true,
        "motoros2_interfaces/srv/ReadSingleIO_Request" => true, "motoros2_interfaces/srv/ReadSingleIO_Response" => true, "motoros2_interfaces/srv/WriteSingleIO_Request" => true, "motoros2_interfaces/srv/WriteSingleIO_Response" => true,
        "motoros2_interfaces/srv/ResetError_Request" => true, "motoros2_interfaces/srv/ResetError_Response" => true, "motoros2_interfaces/msg/LogItem" => true, "motoros2_interfaces/srv/StartPointQueueMode_Request" => true,
        "motoros2_interfaces/srv/StartPointQueueMode_Response" => true, "motoros2_interfaces/srv/SelectTool_Request" => true, "motoros2_interfaces/srv/SelectTool_Response" => true
    ];
    private const ROUTE_SET = [
        "/yaskawa/read" => true, "/yaskawa/publish" => true, "/yaskawa/call" => true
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
    public const SAMPLE_FRAME = [0, 1, 0, 0, 3, 4, 0, 0, 6, 0, 0, 0, 102, 114, 97, 109, 101, 0, 0, 0, 254, 255, 255, 255, 255, 255, 255, 255, 232, 3, 0, 0];
    private const RECORD_FIELDS = [
        ["name" => "number", "num" => 0, "idx" => 0, "off" => 4, "w" => 4, "big" => false, "sample" => [3, 4, 0, 0]],
        ["name" => "sub_code", "num" => 2, "idx" => 0, "off" => 20, "w" => 4, "big" => false, "sample" => [254, 255, 255, 255]],
        ["name" => "datetime_sec", "num" => 3, "idx" => 0, "off" => 24, "w" => 4, "big" => false, "sample" => [255, 255, 255, 255]],
        ["name" => "datetime_nanosec", "num" => 4, "idx" => 0, "off" => 28, "w" => 4, "big" => false, "sample" => [232, 3, 0, 0]],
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
    public function version(): int { return $this->transport ? ($this->transport)("yaskawa.version") : self::DEFAULT_VERSION; }
    public function profile(): int { return !self::HAS_PROFILE ? 0 : ($this->transport ? ($this->transport)("yaskawa.profile") : self::DEFAULT_PROFILE_ID); }
    public function encodeWire(int $tid, array $payload, bool $big = false): array { return $this->transport ? ($this->transport)("yaskawa.wire.encode", $tid, $big, $this->memoryIndex, $payload) : [0, $payload]; }
    public function decodeWire(int $tid, array $wire, bool $rmw = false): array { return $this->transport ? ($this->transport)("yaskawa.wire.decode", $tid, $rmw, $this->memoryIndex, $wire) : [0, $wire]; }
    public function feedbackSubmit(array $req): array { return $this->transport ? ($this->transport)("yaskawa.feedback.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function feedbackTake(array $req): array { return $this->transport ? ($this->transport)("yaskawa.feedback.take", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function commandSubmit(array $req): array { return $this->transport ? ($this->transport)("yaskawa.command.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function commandResult(array $req): array { return $this->transport ? ($this->transport)("yaskawa.command.result", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function submitCommandSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->commandSubmit($env); }
    public function submitFeedbackSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->feedbackSubmit($env); }
    public function encodeObservationWire(array $rec, int $tid = 0, bool $big = false): array { $raw = self::encodeObservation($rec); return $raw === null ? [22, []] : $this->encodeWire($tid, $raw, $big); }
    public const DOMAIN_DOF = 6;
    public const DOMAIN_CONTROL_HZ = 250;
    public const MOTOROS2_READY_CODE = 0;
    public const MOTOROS2_SERVOS_ON = 1;
    public const MOTOROS2_TRAJ_ACTIVE = 1;
    public const MOTOROS2_TRAJ_ABORT = 2;
    public const MOTOROS2_ERR_NOT_READY = 1027;
    public const MOTOROS2_IO_INPUT = 0;
    public const MOTOROS2_IO_OUTPUT = 1;
    public const MOTOROS2_GROUP_R1 = 0;
    public const MUJOCO_SUBMIT_BYTES = 288;
    public const MUJOCO_RESULT_BYTES = 40;
    public const MUJOCO_STATUS_OUT_OF_RANGE = 13;
    public const MUJOCO_NQ = 7;
    public const MUJOCO_NV = 7;
    public const MUJOCO_NU = 0;
    public const MUJOCO_DIRECT_STEPS = 128;
    public static function writeI32Le(int $v): array { $u = $v & 0xffffffff; return [$u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff]; }
    public static function readI32Le(array $b, int $o): int { $u = ($b[$o] & 0xff) | (($b[$o+1] & 0xff) << 8) | (($b[$o+2] & 0xff) << 16) | (($b[$o+3] & 0xff) << 24); return ($u >= 2147483648) ? ($u - 4294967296) : $u; }
    private const NATIVE_METHOD_SET = [
        "MotoRos2::Init" => true,
        "MotoRos2::StartTrajMode" => true,
        "MotoRos2::StopTrajMode" => true,
        "MotoRos2::ResetError" => true,
        "MotoRos2::StartPointQueueMode" => true,
        "MotoRos2::QueueTrajPoint" => true,
        "MotoRos2::ReadSingleIO" => true,
        "MotoRos2::WriteSingleIO" => true,
        "MotoRos2::ReadGroupIO" => true,
        "MotoRos2::WriteGroupIO" => true,
        "MotoRos2::ReadMRegister" => true,
        "MotoRos2::WriteMRegister" => true,
        "MotoRos2::GetMotionReady" => true,
        "MotoRos2::GetErrorInfo" => true,
        "MotoRos2::SelectTool" => true,
        "MotoRos2::StopPointQueueMode" => true,
    ];
    private const NATIVE_GROUP_SET = [
        "motoros2_interfaces" => true,
        "motoros2_client_interface" => true,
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

final class MotoRos2TrajModeCmd {
    public const MAGIC = 1465000961;
    public int $trajModeOp;
    public int $servoEnableBit;
    public int $motionGroupIdx;
    public int $clearAlarmBit;
    public int $watchdogMs;
    public function __construct(int $trajModeOp = 1, int $servoEnableBit = 1, int $motionGroupIdx = 0, int $clearAlarmBit = 1, int $watchdogMs = 100) {
        $this->trajModeOp = $trajModeOp; $this->servoEnableBit = $servoEnableBit; $this->motionGroupIdx = $motionGroupIdx; $this->clearAlarmBit = $clearAlarmBit; $this->watchdogMs = $watchdogMs;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->trajModeOp >= 0 && $this->trajModeOp <= 3 && $this->servoEnableBit >= 0 && $this->servoEnableBit <= 1 && $this->motionGroupIdx >= 0 && $this->motionGroupIdx <= 3 && $this->clearAlarmBit >= 0 && $this->clearAlarmBit <= 1 && $this->watchdogMs >= 10 && $this->watchdogMs <= 5000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->trajModeOp), Robot::writeI32Le($this->servoEnableBit), Robot::writeI32Le($this->motionGroupIdx), Robot::writeI32Le($this->clearAlarmBit), Robot::writeI32Le($this->watchdogMs));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class MotoRos2JointTrajPtCmd {
    public const MAGIC = 1465000962;
    public int $groupIdx;
    public int $jointIdx;
    public int $posMrad;
    public int $velMradS;
    public int $timeFromStartMs;
    public function __construct(int $groupIdx = 0, int $jointIdx = 2, int $posMrad = 523, int $velMradS = 800, int $timeFromStartMs = 40) {
        $this->groupIdx = $groupIdx; $this->jointIdx = $jointIdx; $this->posMrad = $posMrad; $this->velMradS = $velMradS; $this->timeFromStartMs = $timeFromStartMs;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->groupIdx >= 0 && $this->groupIdx <= 3 && $this->jointIdx >= 0 && $this->jointIdx <= 5 && $this->posMrad >= -3142 && $this->posMrad <= 3142 && $this->velMradS >= -4000 && $this->velMradS <= 4000 && $this->timeFromStartMs >= 4 && $this->timeFromStartMs <= 30000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->groupIdx), Robot::writeI32Le($this->jointIdx), Robot::writeI32Le($this->posMrad), Robot::writeI32Le($this->velMradS), Robot::writeI32Le($this->timeFromStartMs));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class MotoRos2SingleIoCmd {
    public const MAGIC = 1465000963;
    public int $ioWriteBit;
    public int $ioAddress;
    public int $ioByteVal;
    public int $groupIoWidth;
    public int $registerVal;
    public function __construct(int $ioWriteBit = 1, int $ioAddress = 1001, int $ioByteVal = 1, int $groupIoWidth = 8, int $registerVal = 42) {
        $this->ioWriteBit = $ioWriteBit; $this->ioAddress = $ioAddress; $this->ioByteVal = $ioByteVal; $this->groupIoWidth = $groupIoWidth; $this->registerVal = $registerVal;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->ioWriteBit >= 0 && $this->ioWriteBit <= 1 && $this->ioAddress >= 1 && $this->ioAddress <= 4096 && $this->ioByteVal >= 0 && $this->ioByteVal <= 255 && $this->groupIoWidth >= 1 && $this->groupIoWidth <= 16 && $this->registerVal >= 0 && $this->registerVal <= 65535;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->ioWriteBit), Robot::writeI32Le($this->ioAddress), Robot::writeI32Le($this->ioByteVal), Robot::writeI32Le($this->groupIoWidth), Robot::writeI32Le($this->registerVal));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class MotoRos2ControllerTelemetry {
    public const MAGIC = 1465000964;
    public int $motionReadyBit;
    public int $errorCode;
    public int $servosOnBit;
    public int $measQMrad;
    public int $teachPendantMode;
    public function __construct(int $motionReadyBit = 1, int $errorCode = 1027, int $servosOnBit = 1, int $measQMrad = 522, int $teachPendantMode = 2) {
        $this->motionReadyBit = $motionReadyBit; $this->errorCode = $errorCode; $this->servosOnBit = $servosOnBit; $this->measQMrad = $measQMrad; $this->teachPendantMode = $teachPendantMode;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->motionReadyBit >= 0 && $this->motionReadyBit <= 1 && $this->errorCode >= 0 && $this->errorCode <= 9999 && $this->servosOnBit >= 0 && $this->servosOnBit <= 1 && $this->measQMrad >= -3142 && $this->measQMrad <= 3142 && $this->teachPendantMode >= 0 && $this->teachPendantMode <= 2;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->motionReadyBit), Robot::writeI32Le($this->errorCode), Robot::writeI32Le($this->servosOnBit), Robot::writeI32Le($this->measQMrad), Robot::writeI32Le($this->teachPendantMode));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class MotoRos2ServoModeClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function startTrajectoryMode(MotoRos2TrajModeCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class MotoRos2TrajQueueClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function sendJointTrajectoryPoint(MotoRos2JointTrajPtCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class MotoRos2IoRegisterClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function writeSingleIoAddress(MotoRos2SingleIoCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class MotoRos2StatusTelemetryClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function decodeErrorInfoAndStatus(MotoRos2ControllerTelemetry $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitFeedbackSeq($seq, $wire);
    }
}
