<?php
declare(strict_types=1);
namespace UwRosV2\Platform;
require_once __DIR__ . '/observation.php';

final class Robot {
    public const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.pal.v1";
    public const DEFAULT_VERSION = 3840;
    public const DEFAULT_PROFILE_ID = 3372065317;
    public const HAS_PROFILE = true;
    public const HAS_RT = false;
    public const PROFILE_COUNT = 2;
    public const WIRE_TYPE_COUNT = 1;
    public const OFFICIAL_RECORD_COUNT = 18;
    public const OFFICIAL_CONSTANT_COUNT = 13;
    public const ROUTE_COUNT = 6;
    public const ROUTE_SAMPLE_COUNT = 6;
    public const FEEDBACK_ROUTE_COUNT = 2;
    public const COMMAND_ROUTE_COUNT = 4;
    public const RT_OP_COUNT = 0;
    public const NATIVE_METHOD_COUNT = 16;
    public const OPERATIONS = [
        "pal.version", "pal.profile", "pal.wire.decode", "pal.wire.encode",
        "pal.feedback.submit", "pal.feedback.take", "pal.command.submit", "pal.command.result"
    ];
    public const PROFILES = [
        "PROFILE_PAL_MSGS_0_15_0" => 3372065317, "PROFILE_PAL_MSGS_ROS2_2_0_0" => 3179888030
    ];
    public const WIRE_TYPES = [
        "WIRE_TYPE_PAL_DEVICE_MSGS_BATTERYSTATE" => 1
    ];
    public const OFFICIAL_CONSTANTS = [
        "CONST_PAL_DEVICE_MSGS_BATTERYSTATE_FULL" => 5, "CONST_PAL_DEVICE_MSGS_BATTERYSTATE_HIGH" => 4, "CONST_PAL_DEVICE_MSGS_BATTERYSTATE_MEDIUM" => 3, "CONST_PAL_DEVICE_MSGS_BATTERYSTATE_LOW" => 2,
        "CONST_PAL_DEVICE_MSGS_BATTERYSTATE_CRITICAL_LOW" => 1, "CONST_PLAY_MOTION_MSGS_ACTION_PLAYMOTION_RESULT_SUCCEEDED" => 1, "CONST_PLAY_MOTION_MSGS_ACTION_PLAYMOTION_RESULT_MOTION_NOT_FOUND" => -1, "CONST_PAL_INTERACTION_MSGS_ACTION_TTS_GOAL_MAX_RATE" => 100,
        "CONST_PAL_DEVICE_MSGS_BATTERYSTATE_UNKNOWN" => 0, "CONST_PLAY_MOTION_MSGS_ACTION_PLAYMOTION_RESULT_TIMED_OUT" => -2, "CONST_PLAY_MOTION_MSGS_ACTION_PLAYMOTION_RESULT_IN_COLLISION" => -3, "CONST_PAL_INTERACTION_MSGS_ACTION_TTS_GOAL_MIN_RATE" => 10,
        "CONST_PAL_CONTROL_MSGS_MSG_ACTUATORCURRENTLIMIT_TIAGO_ARM_DOF" => 7
    ];
    public const OFFICIAL_RECORDS = [
        "pal_device_msgs/BatteryState", "pal_device_msgs/msg/BatteryState", "pal_device_msgs/msg/LedBlinkParams", "pal_device_msgs/msg/LedDataArrayParams",
        "pal_device_msgs/srv/TimedColourEffect_Request", "pal_device_msgs/srv/TimedColourEffect_Response", "play_motion_msgs/action/PlayMotion_Goal", "play_motion_msgs/action/PlayMotion_Result",
        "play_motion_msgs/action/PlayMotion_Feedback", "pal_interaction_msgs/msg/TtsMark", "pal_interaction_msgs/action/Tts_Goal", "pal_interaction_msgs/action/Tts_Result",
        "pal_control_msgs/msg/ActuatorCurrentLimit", "pal_device_msgs/msg/BumperState", "pal_device_msgs/msg/ShutdownAndWakeUpParams", "pal_control_msgs/msg/MotionCurrentLimit",
        "control_msgs/action/FollowJointTrajectory_Goal", "control_msgs/action/FollowJointTrajectory_Result"
    ];
    public const ROUTES = [
        "/pal/read", "/pal/read", "/pal/call", "/pal/publish",
        "/pal/call", "/pal/publish"
    ];
    public const RT_OPERATIONS = [
    ];
    public const ROUTE_ROLES = [
        "/pal/read" => 'feedback',
        "/pal/call" => 'command',
        "/pal/publish" => 'command',
    ];
    private const OFFICIAL_RECORD_SET = [
        "pal_device_msgs/BatteryState" => true, "pal_device_msgs/msg/BatteryState" => true, "pal_device_msgs/msg/LedBlinkParams" => true, "pal_device_msgs/msg/LedDataArrayParams" => true,
        "pal_device_msgs/srv/TimedColourEffect_Request" => true, "pal_device_msgs/srv/TimedColourEffect_Response" => true, "play_motion_msgs/action/PlayMotion_Goal" => true, "play_motion_msgs/action/PlayMotion_Result" => true,
        "play_motion_msgs/action/PlayMotion_Feedback" => true, "pal_interaction_msgs/msg/TtsMark" => true, "pal_interaction_msgs/action/Tts_Goal" => true, "pal_interaction_msgs/action/Tts_Result" => true,
        "pal_control_msgs/msg/ActuatorCurrentLimit" => true, "pal_device_msgs/msg/BumperState" => true, "pal_device_msgs/msg/ShutdownAndWakeUpParams" => true, "pal_control_msgs/msg/MotionCurrentLimit" => true,
        "control_msgs/action/FollowJointTrajectory_Goal" => true, "control_msgs/action/FollowJointTrajectory_Result" => true
    ];
    private const ROUTE_SET = [
        "/pal/read" => true, "/pal/read" => true, "/pal/call" => true, "/pal/publish" => true,
        "/pal/call" => true, "/pal/publish" => true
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
    public const SAMPLE_FRAME = [3, 0, 0, 135, 66];
    private const RECORD_FIELDS = [
        ["name" => "charge_state", "num" => 0, "idx" => 0, "off" => 0, "w" => 1, "big" => false, "sample" => [3]],
        ["name" => "battery_percentage", "num" => 1, "idx" => 0, "off" => 1, "w" => 4, "big" => false, "sample" => [0, 0, 135, 66]],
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
    public function version(): int { return $this->transport ? ($this->transport)("pal.version") : self::DEFAULT_VERSION; }
    public function profile(): int { return !self::HAS_PROFILE ? 0 : ($this->transport ? ($this->transport)("pal.profile") : self::DEFAULT_PROFILE_ID); }
    public function encodeWire(int $tid, array $payload, bool $big = false): array { return $this->transport ? ($this->transport)("pal.wire.encode", $tid, $big, $this->memoryIndex, $payload) : [0, $payload]; }
    public function decodeWire(int $tid, array $wire, bool $rmw = false): array { return $this->transport ? ($this->transport)("pal.wire.decode", $tid, $rmw, $this->memoryIndex, $wire) : [0, $wire]; }
    public function feedbackSubmit(array $req): array { return $this->transport ? ($this->transport)("pal.feedback.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function feedbackTake(array $req): array { return $this->transport ? ($this->transport)("pal.feedback.take", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function commandSubmit(array $req): array { return $this->transport ? ($this->transport)("pal.command.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function commandResult(array $req): array { return $this->transport ? ($this->transport)("pal.command.result", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function submitCommandSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->commandSubmit($env); }
    public function submitFeedbackSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->feedbackSubmit($env); }
    public function encodeObservationWire(array $rec, int $tid = 0, bool $big = false): array { $raw = self::encodeObservation($rec); return $raw === null ? [22, []] : $this->encodeWire($tid, $raw, $big); }
    public const DOMAIN_DOF = 14;
    public const DOMAIN_CONTROL_HZ = 200;
    public const PAL_CHARGE_FULL = 5;
    public const PAL_CHARGE_HIGH = 4;
    public const PAL_CHARGE_MEDIUM = 3;
    public const PAL_CHARGE_LOW = 2;
    public const PAL_MOTION_STOPPED = 0;
    public const PAL_MOTION_ACTIVE = 2;
    public const PAL_GRIPPER_OPEN = 1;
    public const PAL_TTS_EN = 1;
    public const MUJOCO_SUBMIT_BYTES = 288;
    public const MUJOCO_RESULT_BYTES = 40;
    public const MUJOCO_STATUS_OUT_OF_RANGE = 13;
    public const MUJOCO_NQ = 29;
    public const MUJOCO_NV = 28;
    public const MUJOCO_NU = 14;
    public const MUJOCO_DIRECT_STEPS = 128;
    public static function writeI32Le(int $v): array { $u = $v & 0xffffffff; return [$u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff]; }
    public static function readI32Le(array $b, int $o): int { $u = ($b[$o] & 0xff) | (($b[$o+1] & 0xff) << 8) | (($b[$o+2] & 0xff) << 16) | (($b[$o+3] & 0xff) << 24); return ($u >= 2147483648) ? ($u - 4294967296) : $u; }
    private const NATIVE_METHOD_SET = [
        "PlayMotionClient::sendGoal" => true,
        "PlayMotionClient::cancelMotion" => true,
        "PlayMotionClient::isMotionAvailable" => true,
        "ControllerManager::switchControllers" => true,
        "TorsoController::sendPositionGoal" => true,
        "ArmController::followJointTrajectory" => true,
        "GripperController::setGapWidth" => true,
        "HeadController::pointHeadAt" => true,
        "TtsActionClient::speakText" => true,
        "BatteryMonitor::getBatteryLevel" => true,
        "LedManager::setColourEffect" => true,
        "SafetyMonitor::getEmergencyStop" => true,
        "PlayMotionClient::listMotions" => true,
        "HeadController::getHeadPosition" => true,
        "GripperController::getGapWidth" => true,
        "BatteryMonitor::getPowerSource" => true,
    ];
    private const NATIVE_GROUP_SET = [
        "pal_device_msgs" => true,
        "play_motion_msgs" => true,
        "pal_interaction_msgs" => true,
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

final class PalPlayMotionModeCmd {
    public const MAGIC = 1464997889;
    public int $motionPresetCode;
    public int $skipPlanningBit;
    public int $controllerSlotIdx;
    public int $activateCtrlBit;
    public int $watchdogMs;
    public function __construct(int $motionPresetCode = 2, int $skipPlanningBit = 0, int $controllerSlotIdx = 1, int $activateCtrlBit = 1, int $watchdogMs = 250) {
        $this->motionPresetCode = $motionPresetCode; $this->skipPlanningBit = $skipPlanningBit; $this->controllerSlotIdx = $controllerSlotIdx; $this->activateCtrlBit = $activateCtrlBit; $this->watchdogMs = $watchdogMs;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->motionPresetCode >= 0 && $this->motionPresetCode <= 12 && $this->skipPlanningBit >= 0 && $this->skipPlanningBit <= 1 && $this->controllerSlotIdx >= 0 && $this->controllerSlotIdx <= 7 && $this->activateCtrlBit >= 0 && $this->activateCtrlBit <= 1 && $this->watchdogMs >= 20 && $this->watchdogMs <= 5000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->motionPresetCode), Robot::writeI32Le($this->skipPlanningBit), Robot::writeI32Le($this->controllerSlotIdx), Robot::writeI32Le($this->activateCtrlBit), Robot::writeI32Le($this->watchdogMs));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class PalWholeBodyJointCmd {
    public const MAGIC = 1464997890;
    public int $groupIdx;
    public int $jointIdx;
    public int $torsoLiftMm;
    public int $armQMrad;
    public int $baseVxMmS;
    public function __construct(int $groupIdx = 1, int $jointIdx = 3, int $torsoLiftMm = 200, int $armQMrad = 650, int $baseVxMmS = 300) {
        $this->groupIdx = $groupIdx; $this->jointIdx = $jointIdx; $this->torsoLiftMm = $torsoLiftMm; $this->armQMrad = $armQMrad; $this->baseVxMmS = $baseVxMmS;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->groupIdx >= 0 && $this->groupIdx <= 3 && $this->jointIdx >= 0 && $this->jointIdx <= 13 && $this->torsoLiftMm >= 0 && $this->torsoLiftMm <= 350 && $this->armQMrad >= -2749 && $this->armQMrad <= 2749 && $this->baseVxMmS >= -1000 && $this->baseVxMmS <= 1000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->groupIdx), Robot::writeI32Le($this->jointIdx), Robot::writeI32Le($this->torsoLiftMm), Robot::writeI32Le($this->armQMrad), Robot::writeI32Le($this->baseVxMmS));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class PalGripperSpeechCmd {
    public const MAGIC = 1464997891;
    public int $gripperOpCode;
    public int $fingerGapUm;
    public int $effortMn;
    public int $ttsPhraseId;
    public int $headTiltMrad;
    public function __construct(int $gripperOpCode = 1, int $fingerGapUm = 45000, int $effortMn = 18000, int $ttsPhraseId = 12, int $headTiltMrad = -200) {
        $this->gripperOpCode = $gripperOpCode; $this->fingerGapUm = $fingerGapUm; $this->effortMn = $effortMn; $this->ttsPhraseId = $ttsPhraseId; $this->headTiltMrad = $headTiltMrad;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->gripperOpCode >= 0 && $this->gripperOpCode <= 2 && $this->fingerGapUm >= 0 && $this->fingerGapUm <= 90000 && $this->effortMn >= 500 && $this->effortMn <= 45000 && $this->ttsPhraseId >= 0 && $this->ttsPhraseId <= 1024 && $this->headTiltMrad >= -980 && $this->headTiltMrad <= 790;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->gripperOpCode), Robot::writeI32Le($this->fingerGapUm), Robot::writeI32Le($this->effortMn), Robot::writeI32Le($this->ttsPhraseId), Robot::writeI32Le($this->headTiltMrad));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class PalControllerTelemetry {
    public const MAGIC = 1464997892;
    public int $chargeLevelCode;
    public int $battVoltageMv;
    public int $torsoMeasMm;
    public int $armMeasMrad;
    public int $estopActiveBit;
    public function __construct(int $chargeLevelCode = 4, int $battVoltageMv = 25200, int $torsoMeasMm = 199, int $armMeasMrad = 648, int $estopActiveBit = 0) {
        $this->chargeLevelCode = $chargeLevelCode; $this->battVoltageMv = $battVoltageMv; $this->torsoMeasMm = $torsoMeasMm; $this->armMeasMrad = $armMeasMrad; $this->estopActiveBit = $estopActiveBit;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->chargeLevelCode >= 0 && $this->chargeLevelCode <= 5 && $this->battVoltageMv >= 21000 && $this->battVoltageMv <= 29400 && $this->torsoMeasMm >= 0 && $this->torsoMeasMm <= 350 && $this->armMeasMrad >= -2749 && $this->armMeasMrad <= 2749 && $this->estopActiveBit >= 0 && $this->estopActiveBit <= 1;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->chargeLevelCode), Robot::writeI32Le($this->battVoltageMv), Robot::writeI32Le($this->torsoMeasMm), Robot::writeI32Le($this->armMeasMrad), Robot::writeI32Le($this->estopActiveBit));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class PalMotionManagerClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function executePlayMotionPreset(PalPlayMotionModeCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class PalWholeBodyTrajClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function sendTorsoAndArmGoal(PalWholeBodyJointCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class PalGripperTtsClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function commandGripperAndTts(PalGripperSpeechCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class PalDiagnosticsClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function readBatteryAndDiagnostics(PalControllerTelemetry $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitFeedbackSeq($seq, $wire);
    }
}
