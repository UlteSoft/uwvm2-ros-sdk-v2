<?php
declare(strict_types=1);
namespace UwRosV2\Platform;
require_once __DIR__ . '/observation.php';

final class Robot {
    public const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.ubtech.v1";
    public const DEFAULT_VERSION = 65536;
    public const DEFAULT_PROFILE_ID = 4288009472;
    public const HAS_PROFILE = true;
    public const HAS_RT = false;
    public const PROFILE_COUNT = 1;
    public const WIRE_TYPE_COUNT = 1;
    public const OFFICIAL_RECORD_COUNT = 18;
    public const OFFICIAL_CONSTANT_COUNT = 13;
    public const ROUTE_COUNT = 3;
    public const ROUTE_SAMPLE_COUNT = 3;
    public const FEEDBACK_ROUTE_COUNT = 1;
    public const COMMAND_ROUTE_COUNT = 2;
    public const RT_OP_COUNT = 0;
    public const NATIVE_METHOD_COUNT = 16;
    public const OPERATIONS = [
        "ubtech.version", "ubtech.profile", "ubtech.wire.decode", "ubtech.wire.encode",
        "ubtech.feedback.submit", "ubtech.feedback.take", "ubtech.command.submit", "ubtech.command.result"
    ];
    public const PROFILES = [
        "PROFILE_TK_SDK_1_0_0" => 4288009472
    ];
    public const WIRE_TYPES = [
        "WIRE_TYPE_GRAB_DEMO_MSGS_GRASPCANDIDATE" => 1
    ];
    public const OFFICIAL_CONSTANTS = [
        "CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_STAND" => 0, "CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_WALK" => 1, "CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_CROUCH" => 2, "CONST_GRAB_DEMO_MSGS_MSG_GRASPCANDIDATE_HAND_LEFT" => 0,
        "CONST_GRAB_DEMO_MSGS_MSG_GRASPCANDIDATE_HAND_RIGHT" => 1, "CONST_WALKER_MSGS_MSG_JOINTCOMMAND_MODE_POSITION" => 1, "CONST_WALKER_MSGS_MSG_POWERSTATE_SERVO_POWER_ON" => 1, "CONST_WALKER_MSGS_MSG_HANDSTATUS_GRASP_CONFIRMED" => 1,
        "CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_STOP" => 3, "CONST_WALKER_MSGS_MSG_JOINTCOMMAND_MODE_VELOCITY" => 2, "CONST_WALKER_MSGS_MSG_JOINTCOMMAND_MODE_TORQUE" => 3, "CONST_WALKER_MSGS_MSG_POWERSTATE_SERVO_POWER_OFF" => 0,
        "CONST_WALKER_MSGS_MSG_HANDSTATUS_GRASP_IDLE" => 0
    ];
    public const OFFICIAL_RECORDS = [
        "grab_demo_msgs/GraspCandidate", "grab_demo_msgs/msg/GraspCandidate", "walker_msgs/msg/JointState", "walker_msgs/msg/JointCommand",
        "walker_msgs/msg/WalkCommand", "walker_msgs/msg/HandStatus", "walker_msgs/msg/PowerState", "walker_msgs/srv/TaskCall_Request",
        "walker_msgs/srv/TaskCall_Response", "walker_msgs/srv/GetGaitState_Request", "walker_msgs/srv/GetGaitState_Response", "walker_msgs/msg/BimanualPose",
        "walker_msgs/msg/ImuFeedback", "walker_msgs/srv/SetControlMode_Request", "walker_msgs/srv/SetControlMode_Response", "walker_msgs/msg/WalkStatus",
        "walker_msgs/msg/DualArmTrajectory", "walker_msgs/msg/GripperStatus"
    ];
    public const ROUTES = [
        "/ubtech/read", "/ubtech/call", "/ubtech/publish"
    ];
    public const RT_OPERATIONS = [
    ];
    public const ROUTE_ROLES = [
        "/ubtech/read" => 'feedback',
        "/ubtech/call" => 'command',
        "/ubtech/publish" => 'command',
    ];
    private const OFFICIAL_RECORD_SET = [
        "grab_demo_msgs/GraspCandidate" => true, "grab_demo_msgs/msg/GraspCandidate" => true, "walker_msgs/msg/JointState" => true, "walker_msgs/msg/JointCommand" => true,
        "walker_msgs/msg/WalkCommand" => true, "walker_msgs/msg/HandStatus" => true, "walker_msgs/msg/PowerState" => true, "walker_msgs/srv/TaskCall_Request" => true,
        "walker_msgs/srv/TaskCall_Response" => true, "walker_msgs/srv/GetGaitState_Request" => true, "walker_msgs/srv/GetGaitState_Response" => true, "walker_msgs/msg/BimanualPose" => true,
        "walker_msgs/msg/ImuFeedback" => true, "walker_msgs/srv/SetControlMode_Request" => true, "walker_msgs/srv/SetControlMode_Response" => true, "walker_msgs/msg/WalkStatus" => true,
        "walker_msgs/msg/DualArmTrajectory" => true, "walker_msgs/msg/GripperStatus" => true
    ];
    private const ROUTE_SET = [
        "/ubtech/read" => true, "/ubtech/call" => true, "/ubtech/publish" => true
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
    public const SAMPLE_FRAME = [0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 0, 0, 0, 102, 114, 97, 109, 101, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 0, 0, 0, 102, 114, 97, 109, 101, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 192, 63, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 0, 0, 0, 102, 114, 97, 109, 101, 0, 0, 0, 0, 0, 64, 63, 6, 0, 0, 0, 102, 114, 97, 109, 101, 0];
    private const RECORD_FIELDS = [
        ["name" => "confidence", "num" => 14, "idx" => 0, "off" => 112, "w" => 4, "big" => false, "sample" => [0, 0, 64, 63]],
        ["name" => "pose_pose_position_z", "num" => 8, "idx" => 0, "off" => 60, "w" => 8, "big" => false, "sample" => [0, 0, 0, 0, 0, 0, 192, 63]],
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
    public function version(): int { return $this->transport ? ($this->transport)("ubtech.version") : self::DEFAULT_VERSION; }
    public function profile(): int { return !self::HAS_PROFILE ? 0 : ($this->transport ? ($this->transport)("ubtech.profile") : self::DEFAULT_PROFILE_ID); }
    public function encodeWire(int $tid, array $payload, bool $big = false): array { return $this->transport ? ($this->transport)("ubtech.wire.encode", $tid, $big, $this->memoryIndex, $payload) : [0, $payload]; }
    public function decodeWire(int $tid, array $wire, bool $rmw = false): array { return $this->transport ? ($this->transport)("ubtech.wire.decode", $tid, $rmw, $this->memoryIndex, $wire) : [0, $wire]; }
    public function feedbackSubmit(array $req): array { return $this->transport ? ($this->transport)("ubtech.feedback.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function feedbackTake(array $req): array { return $this->transport ? ($this->transport)("ubtech.feedback.take", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function commandSubmit(array $req): array { return $this->transport ? ($this->transport)("ubtech.command.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function commandResult(array $req): array { return $this->transport ? ($this->transport)("ubtech.command.result", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function submitCommandSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->commandSubmit($env); }
    public function submitFeedbackSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->feedbackSubmit($env); }
    public function encodeObservationWire(array $rec, int $tid = 0, bool $big = false): array { $raw = self::encodeObservation($rec); return $raw === null ? [22, []] : $this->encodeWire($tid, $raw, $big); }
    public const DOMAIN_DOF = 32;
    public const DOMAIN_CONTROL_HZ = 500;
    public const WALKER_GAIT_STAND = 0;
    public const WALKER_GAIT_WALK = 1;
    public const WALKER_GAIT_CROUCH = 2;
    public const WALKER_LIMB_UPPER = 1;
    public const WALKER_LIMB_LOWER = 2;
    public const WALKER_HAND_LEFT = 0;
    public const WALKER_HAND_RIGHT = 1;
    public const WALKER_SERVO_ENABLED = 1;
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
        "WalkerSdk::Connect" => true,
        "WalkerSdk::EnableServos" => true,
        "WalkerSdk::SwitchGaitMode" => true,
        "WalkerSdk::SendWalkVelocity" => true,
        "WalkerSdk::SendUpperLimbCmd" => true,
        "WalkerSdk::SendLowerLimbCmd" => true,
        "WalkerSdk::ExecuteGraspCandidate" => true,
        "WalkerSdk::OpenHand" => true,
        "WalkerSdk::CloseHand" => true,
        "WalkerSdk::GetJointState" => true,
        "WalkerSdk::GetImuFeedback" => true,
        "WalkerSdk::GetPowerState" => true,
        "WalkerSdk::Disconnect" => true,
        "WalkerSdk::GetGaitState" => true,
        "WalkerSdk::StopWalk" => true,
        "WalkerSdk::ResetEmergency" => true,
    ];
    private const NATIVE_GROUP_SET = [
        "grab_demo_msgs" => true,
        "walker_msgs" => true,
        "tk_sdk" => true,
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

final class WalkerGaitModeCmd {
    public const MAGIC = 1464999681;
    public int $gaitModeCode;
    public int $servoPowerBit;
    public int $walkStepHzX10;
    public int $stepLengthMm;
    public int $watchdogMs;
    public function __construct(int $gaitModeCode = 1, int $servoPowerBit = 1, int $walkStepHzX10 = 15, int $stepLengthMm = 220, int $watchdogMs = 100) {
        $this->gaitModeCode = $gaitModeCode; $this->servoPowerBit = $servoPowerBit; $this->walkStepHzX10 = $walkStepHzX10; $this->stepLengthMm = $stepLengthMm; $this->watchdogMs = $watchdogMs;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->gaitModeCode >= 0 && $this->gaitModeCode <= 5 && $this->servoPowerBit >= 0 && $this->servoPowerBit <= 1 && $this->walkStepHzX10 >= 5 && $this->walkStepHzX10 <= 30 && $this->stepLengthMm >= 0 && $this->stepLengthMm <= 450 && $this->watchdogMs >= 10 && $this->watchdogMs <= 5000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->gaitModeCode), Robot::writeI32Le($this->servoPowerBit), Robot::writeI32Le($this->walkStepHzX10), Robot::writeI32Le($this->stepLengthMm), Robot::writeI32Le($this->watchdogMs));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class WalkerLimbJointCmd {
    public const MAGIC = 1464999682;
    public int $limbGroupCode;
    public int $jointIndex;
    public int $posQMrad;
    public int $velDqMradS;
    public int $stiffnessPermille;
    public function __construct(int $limbGroupCode = 1, int $jointIndex = 6, int $posQMrad = 480, int $velDqMradS = 950, int $stiffnessPermille = 750) {
        $this->limbGroupCode = $limbGroupCode; $this->jointIndex = $jointIndex; $this->posQMrad = $posQMrad; $this->velDqMradS = $velDqMradS; $this->stiffnessPermille = $stiffnessPermille;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->limbGroupCode >= 1 && $this->limbGroupCode <= 2 && $this->jointIndex >= 0 && $this->jointIndex <= 31 && $this->posQMrad >= -3142 && $this->posQMrad <= 3142 && $this->velDqMradS >= -6000 && $this->velDqMradS <= 6000 && $this->stiffnessPermille >= 0 && $this->stiffnessPermille <= 1000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->limbGroupCode), Robot::writeI32Le($this->jointIndex), Robot::writeI32Le($this->posQMrad), Robot::writeI32Le($this->velDqMradS), Robot::writeI32Le($this->stiffnessPermille));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class WalkerHandGraspCmd {
    public const MAGIC = 1464999683;
    public int $handSideCode;
    public int $candidateScorePermille;
    public int $graspWidthUm;
    public int $graspForceMn;
    public int $objectClassId;
    public function __construct(int $handSideCode = 1, int $candidateScorePermille = 880, int $graspWidthUm = 48000, int $graspForceMn = 12000, int $objectClassId = 12) {
        $this->handSideCode = $handSideCode; $this->candidateScorePermille = $candidateScorePermille; $this->graspWidthUm = $graspWidthUm; $this->graspForceMn = $graspForceMn; $this->objectClassId = $objectClassId;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->handSideCode >= 0 && $this->handSideCode <= 1 && $this->candidateScorePermille >= 0 && $this->candidateScorePermille <= 1000 && $this->graspWidthUm >= 0 && $this->graspWidthUm <= 95000 && $this->graspForceMn >= 500 && $this->graspForceMn <= 30000 && $this->objectClassId >= 0 && $this->objectClassId <= 10000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->handSideCode), Robot::writeI32Le($this->candidateScorePermille), Robot::writeI32Le($this->graspWidthUm), Robot::writeI32Le($this->graspForceMn), Robot::writeI32Le($this->objectClassId));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class WalkerHumanoidTelemetry {
    public const MAGIC = 1464999684;
    public int $gaitModeCode;
    public int $battSocPct;
    public int $jointQMrad;
    public int $servoTempMc;
    public int $graspContactBit;
    public function __construct(int $gaitModeCode = 1, int $battSocPct = 84, int $jointQMrad = 479, int $servoTempMc = 39500, int $graspContactBit = 1) {
        $this->gaitModeCode = $gaitModeCode; $this->battSocPct = $battSocPct; $this->jointQMrad = $jointQMrad; $this->servoTempMc = $servoTempMc; $this->graspContactBit = $graspContactBit;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->gaitModeCode >= 0 && $this->gaitModeCode <= 5 && $this->battSocPct >= 0 && $this->battSocPct <= 100 && $this->jointQMrad >= -3142 && $this->jointQMrad <= 3142 && $this->servoTempMc >= 0 && $this->servoTempMc <= 90000 && $this->graspContactBit >= 0 && $this->graspContactBit <= 1;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->gaitModeCode), Robot::writeI32Le($this->battSocPct), Robot::writeI32Le($this->jointQMrad), Robot::writeI32Le($this->servoTempMc), Robot::writeI32Le($this->graspContactBit));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class WalkerGaitLifecycleClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function switchWalkerGaitMode(WalkerGaitModeCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class WalkerLimbMotionClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function publishLimbJointTarget(WalkerLimbJointCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class WalkerHandGraspClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function executeGraspCandidate(WalkerHandGraspCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class WalkerHumanoidTelemetryClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function decodeWalkerTelemetry(WalkerHumanoidTelemetry $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitFeedbackSeq($seq, $wire);
    }
}
