<?php
declare(strict_types=1);
namespace UwRosV2\Platform;
require_once __DIR__ . '/observation.php';

final class Robot {
    public const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.unitree.v1";
    public const DEFAULT_VERSION = 131072;
    public const DEFAULT_PROFILE_ID = 3146355910;
    public const HAS_PROFILE = true;
    public const HAS_RT = false;
    public const PROFILE_COUNT = 1;
    public const WIRE_TYPE_COUNT = 3;
    public const OFFICIAL_RECORD_COUNT = 43;
    public const OFFICIAL_CONSTANT_COUNT = 12;
    public const ROUTE_COUNT = 3;
    public const ROUTE_SAMPLE_COUNT = 3;
    public const FEEDBACK_ROUTE_COUNT = 1;
    public const COMMAND_ROUTE_COUNT = 2;
    public const RT_OP_COUNT = 0;
    public const NATIVE_METHOD_COUNT = 16;
    public const OPERATIONS = [
        "unitree.version", "unitree.profile", "unitree.wire.decode", "unitree.wire.encode",
        "unitree.feedback.submit", "unitree.feedback.take", "unitree.command.submit", "unitree.command.result"
    ];
    public const PROFILES = [
        "PROFILE_UNITREE_ROS2_2_0_0" => 3146355910
    ];
    public const WIRE_TYPES = [
        "WIRE_TYPE_UNITREE_GO_BMSSTATE" => 1, "WIRE_TYPE_UNITREE_GO_IMUSTATE" => 2, "WIRE_TYPE_UNITREE_GO_AUXFLOAT32" => 3
    ];
    public const OFFICIAL_CONSTANTS = [
        "CONST_UNITREE_GO_MSG_LOWSTATE_LOW_STATE_CDR_BYTES" => 1054, "CONST_UNITREE_GO_MSG_BMSSTATE_BMS_STATE_BODY_BYTES" => 44, "CONST_UNITREE_GO_MSG_MOTORSTATE_MOTOR_COUNT" => 20, "CONST_UNITREE_HG_MSG_LOWSTATE_HG_LOW_STATE_CDR_BYTES" => 1987,
        "CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_DAMP" => 1001, "CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_BALANCE_STAND" => 1002, "CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_STAND_UP" => 1004, "CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_STAND_DOWN" => 1005,
        "CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_MOVE" => 1008, "CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_SIT" => 1009, "CONST_UNITREE_GO_MSG_LOWSTATE_GO2_MOTOR_COUNT" => 20, "CONST_UNITREE_GO_MSG_BMSSTATE_BMS_CELL_COUNT" => 8
    ];
    public const OFFICIAL_RECORDS = [
        "unitree_api/msg/Request", "unitree_api/msg/RequestHeader", "unitree_api/msg/RequestIdentity", "unitree_api/msg/RequestLease",
        "unitree_api/msg/RequestPolicy", "unitree_api/msg/Response", "unitree_api/msg/ResponseHeader", "unitree_api/msg/ResponseStatus",
        "unitree_go/msg/AudioData", "unitree_go/msg/BmsCmd", "unitree_go/msg/BmsState", "unitree_go/msg/Error",
        "unitree_go/msg/Go2FrontVideoData", "unitree_go/msg/HeightMap", "unitree_go/msg/IMUState", "unitree_go/msg/InterfaceConfig",
        "unitree_go/msg/LidarState", "unitree_go/msg/LowCmd", "unitree_go/msg/LowState", "unitree_go/msg/MotorCmd",
        "unitree_go/msg/MotorCmds", "unitree_go/msg/MotorState", "unitree_go/msg/MotorStates", "unitree_go/msg/PathPoint",
        "unitree_go/msg/Req", "unitree_go/msg/Res", "unitree_go/msg/SportModeCmd", "unitree_go/msg/SportModeState",
        "unitree_go/msg/TimeSpec", "unitree_go/msg/UwbState", "unitree_go/msg/UwbSwitch", "unitree_go/msg/WirelessController",
        "unitree_hg/msg/BmsCmd", "unitree_hg/msg/BmsState", "unitree_hg/msg/HandCmd", "unitree_hg/msg/HandState",
        "unitree_hg/msg/IMUState", "unitree_hg/msg/LowCmd", "unitree_hg/msg/LowState", "unitree_hg/msg/MainBoardState",
        "unitree_hg/msg/MotorCmd", "unitree_hg/msg/MotorState", "unitree_hg/msg/PressSensorState"
    ];
    public const ROUTES = [
        "/unitree/read", "/unitree/call", "/unitree/publish"
    ];
    public const RT_OPERATIONS = [
    ];
    public const ROUTE_ROLES = [
        "/unitree/read" => 'feedback',
        "/unitree/call" => 'command',
        "/unitree/publish" => 'command',
    ];
    private const OFFICIAL_RECORD_SET = [
        "unitree_api/msg/Request" => true, "unitree_api/msg/RequestHeader" => true, "unitree_api/msg/RequestIdentity" => true, "unitree_api/msg/RequestLease" => true,
        "unitree_api/msg/RequestPolicy" => true, "unitree_api/msg/Response" => true, "unitree_api/msg/ResponseHeader" => true, "unitree_api/msg/ResponseStatus" => true,
        "unitree_go/msg/AudioData" => true, "unitree_go/msg/BmsCmd" => true, "unitree_go/msg/BmsState" => true, "unitree_go/msg/Error" => true,
        "unitree_go/msg/Go2FrontVideoData" => true, "unitree_go/msg/HeightMap" => true, "unitree_go/msg/IMUState" => true, "unitree_go/msg/InterfaceConfig" => true,
        "unitree_go/msg/LidarState" => true, "unitree_go/msg/LowCmd" => true, "unitree_go/msg/LowState" => true, "unitree_go/msg/MotorCmd" => true,
        "unitree_go/msg/MotorCmds" => true, "unitree_go/msg/MotorState" => true, "unitree_go/msg/MotorStates" => true, "unitree_go/msg/PathPoint" => true,
        "unitree_go/msg/Req" => true, "unitree_go/msg/Res" => true, "unitree_go/msg/SportModeCmd" => true, "unitree_go/msg/SportModeState" => true,
        "unitree_go/msg/TimeSpec" => true, "unitree_go/msg/UwbState" => true, "unitree_go/msg/UwbSwitch" => true, "unitree_go/msg/WirelessController" => true,
        "unitree_hg/msg/BmsCmd" => true, "unitree_hg/msg/BmsState" => true, "unitree_hg/msg/HandCmd" => true, "unitree_hg/msg/HandState" => true,
        "unitree_hg/msg/IMUState" => true, "unitree_hg/msg/LowCmd" => true, "unitree_hg/msg/LowState" => true, "unitree_hg/msg/MainBoardState" => true,
        "unitree_hg/msg/MotorCmd" => true, "unitree_hg/msg/MotorState" => true, "unitree_hg/msg/PressSensorState" => true
    ];
    private const ROUTE_SET = [
        "/unitree/read" => true, "/unitree/call" => true, "/unitree/publish" => true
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
    public const SAMPLE_FRAME = [0, 1, 0, 0, 0, 0, 0, 85, 30, 251, 255, 255, 42, 0, 0, 0, 0, 0, 0, 0, 140, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0];
    private const RECORD_FIELDS = [
        ["name" => "soc", "num" => 3, "idx" => 0, "off" => 7, "w" => 1, "big" => false, "sample" => [85]],
        ["name" => "current", "num" => 4, "idx" => 0, "off" => 8, "w" => 4, "big" => false, "sample" => [30, 251, 255, 255]],
        ["name" => "cycle", "num" => 5, "idx" => 0, "off" => 12, "w" => 2, "big" => false, "sample" => [42, 0]],
        ["name" => "cell_vol", "num" => 8, "idx" => 1, "off" => 20, "w" => 2, "big" => false, "sample" => [140, 15]],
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
    public function version(): int { return $this->transport ? ($this->transport)("unitree.version") : self::DEFAULT_VERSION; }
    public function profile(): int { return !self::HAS_PROFILE ? 0 : ($this->transport ? ($this->transport)("unitree.profile") : self::DEFAULT_PROFILE_ID); }
    public function encodeWire(int $tid, array $payload, bool $big = false): array { return $this->transport ? ($this->transport)("unitree.wire.encode", $tid, $big, $this->memoryIndex, $payload) : [0, $payload]; }
    public function decodeWire(int $tid, array $wire, bool $rmw = false): array { return $this->transport ? ($this->transport)("unitree.wire.decode", $tid, $rmw, $this->memoryIndex, $wire) : [0, $wire]; }
    public function feedbackSubmit(array $req): array { return $this->transport ? ($this->transport)("unitree.feedback.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function feedbackTake(array $req): array { return $this->transport ? ($this->transport)("unitree.feedback.take", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function commandSubmit(array $req): array { return $this->transport ? ($this->transport)("unitree.command.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function commandResult(array $req): array { return $this->transport ? ($this->transport)("unitree.command.result", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function submitCommandSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->commandSubmit($env); }
    public function submitFeedbackSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->feedbackSubmit($env); }
    public function encodeObservationWire(array $rec, int $tid = 0, bool $big = false): array { $raw = self::encodeObservation($rec); return $raw === null ? [22, []] : $this->encodeWire($tid, $raw, $big); }
    public const DOMAIN_DOF = 20;
    public const DOMAIN_CONTROL_HZ = 1000;
    public const UNITREE_SPORT_DAMP = 1001;
    public const UNITREE_SPORT_BALANCE_STAND = 1002;
    public const UNITREE_SPORT_STAND_UP = 1004;
    public const UNITREE_SPORT_SIT = 1009;
    public const UNITREE_SPORT_SPEED_LEVEL = 1015;
    public const UNITREE_MOTOR_POS_STOP = 21460000;
    public const UNITREE_VUI_GREEN = 2;
    public const UNITREE_BMS_ACTIVE = 1;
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
        "SportClient::Init" => true,
        "SportClient::Damp" => true,
        "SportClient::BalanceStand" => true,
        "SportClient::StandUp" => true,
        "SportClient::StandDown" => true,
        "SportClient::Move" => true,
        "SportClient::Sit" => true,
        "SportClient::RecoveryStand" => true,
        "SportClient::SpeedLevel" => true,
        "VuiClient::SetBrightness" => true,
        "VuiClient::SetVolume" => true,
        "ObstaclesAvoidClient::SwitchSet" => true,
        "LowClient::PublishLowCmd" => true,
        "LowStateSubscriber::Read" => true,
        "BmsStateSubscriber::Read" => true,
        "ImuStateSubscriber::Read" => true,
    ];
    private const NATIVE_GROUP_SET = [
        "unitree_api" => true,
        "unitree_go" => true,
        "unitree_hg" => true,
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

final class UnitreeSportModeCmd {
    public const MAGIC = 1465000193;
    public int $sportApiId;
    public int $speedLevel;
    public int $vxMmS;
    public int $vyMmS;
    public int $vyawMradS;
    public function __construct(int $sportApiId = 1004, int $speedLevel = 1, int $vxMmS = 800, int $vyMmS = 0, int $vyawMradS = 500) {
        $this->sportApiId = $sportApiId; $this->speedLevel = $speedLevel; $this->vxMmS = $vxMmS; $this->vyMmS = $vyMmS; $this->vyawMradS = $vyawMradS;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->sportApiId >= 1001 && $this->sportApiId <= 1050 && $this->speedLevel >= -1 && $this->speedLevel <= 1 && $this->vxMmS >= -2500 && $this->vxMmS <= 3500 && $this->vyMmS >= -1500 && $this->vyMmS <= 1500 && $this->vyawMradS >= -4000 && $this->vyawMradS <= 4000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->sportApiId), Robot::writeI32Le($this->speedLevel), Robot::writeI32Le($this->vxMmS), Robot::writeI32Le($this->vyMmS), Robot::writeI32Le($this->vyawMradS));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class UnitreeLowMotorCmd {
    public const MAGIC = 1465000194;
    public int $motorIndex;
    public int $qMrad;
    public int $dqMradS;
    public int $tauMnm;
    public int $kpMilli;
    public function __construct(int $motorIndex = 0, int $qMrad = 125, int $dqMradS = 600, int $tauMnm = 3200, int $kpMilli = 20000) {
        $this->motorIndex = $motorIndex; $this->qMrad = $qMrad; $this->dqMradS = $dqMradS; $this->tauMnm = $tauMnm; $this->kpMilli = $kpMilli;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->motorIndex >= 0 && $this->motorIndex <= 19 && $this->qMrad >= -3142 && $this->qMrad <= 3142 && $this->dqMradS >= -12000 && $this->dqMradS <= 12000 && $this->tauMnm >= -45000 && $this->tauMnm <= 45000 && $this->kpMilli >= 0 && $this->kpMilli <= 200000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->motorIndex), Robot::writeI32Le($this->qMrad), Robot::writeI32Le($this->dqMradS), Robot::writeI32Le($this->tauMnm), Robot::writeI32Le($this->kpMilli));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class UnitreeVuiAvoidCmd {
    public const MAGIC = 1465000195;
    public int $vuiVolumeLvl;
    public int $ledBrightness;
    public int $ledColorCode;
    public int $avoidEnableBit;
    public int $radarFreqHz;
    public function __construct(int $vuiVolumeLvl = 6, int $ledBrightness = 8, int $ledColorCode = 2, int $avoidEnableBit = 1, int $radarFreqHz = 15) {
        $this->vuiVolumeLvl = $vuiVolumeLvl; $this->ledBrightness = $ledBrightness; $this->ledColorCode = $ledColorCode; $this->avoidEnableBit = $avoidEnableBit; $this->radarFreqHz = $radarFreqHz;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->vuiVolumeLvl >= 0 && $this->vuiVolumeLvl <= 10 && $this->ledBrightness >= 0 && $this->ledBrightness <= 10 && $this->ledColorCode >= 0 && $this->ledColorCode <= 6 && $this->avoidEnableBit >= 0 && $this->avoidEnableBit <= 1 && $this->radarFreqHz >= 5 && $this->radarFreqHz <= 30;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->vuiVolumeLvl), Robot::writeI32Le($this->ledBrightness), Robot::writeI32Le($this->ledColorCode), Robot::writeI32Le($this->avoidEnableBit), Robot::writeI32Le($this->radarFreqHz));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class UnitreeBmsSportTelemetry {
    public const MAGIC = 1465000196;
    public int $bmsSocPct;
    public int $bmsCurrentMa;
    public int $bmsCycleCnt;
    public int $cellTempC;
    public int $tickMs;
    public function __construct(int $bmsSocPct = 92, int $bmsCurrentMa = -4200, int $bmsCycleCnt = 38, int $cellTempC = 29, int $tickMs = 41347) {
        $this->bmsSocPct = $bmsSocPct; $this->bmsCurrentMa = $bmsCurrentMa; $this->bmsCycleCnt = $bmsCycleCnt; $this->cellTempC = $cellTempC; $this->tickMs = $tickMs;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->bmsSocPct >= 0 && $this->bmsSocPct <= 100 && $this->bmsCurrentMa >= -60000 && $this->bmsCurrentMa <= 60000 && $this->bmsCycleCnt >= 0 && $this->bmsCycleCnt <= 5000 && $this->cellTempC >= -20 && $this->cellTempC <= 80 && $this->tickMs >= 0 && $this->tickMs <= 10000000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->bmsSocPct), Robot::writeI32Le($this->bmsCurrentMa), Robot::writeI32Le($this->bmsCycleCnt), Robot::writeI32Le($this->cellTempC), Robot::writeI32Le($this->tickMs));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class UnitreeSportClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function callSportApiCommand(UnitreeSportModeCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class UnitreeLowLevelMotorClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function publishLowCmdMotor(UnitreeLowMotorCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class UnitreeVuiObstacleClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function configureVuiAndAvoidance(UnitreeVuiAvoidCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class UnitreeBmsTelemetryClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function decodeBmsAndSportState(UnitreeBmsSportTelemetry $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitFeedbackSeq($seq, $wire);
    }
}
