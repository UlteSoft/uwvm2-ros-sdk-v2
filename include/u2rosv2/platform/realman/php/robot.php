<?php
declare(strict_types=1);
namespace UwRosV2\Platform;
require_once __DIR__ . '/observation.php';

final class Robot {
    public const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.realman.v1";
    public const DEFAULT_VERSION = 131584;
    public const DEFAULT_PROFILE_ID = 1788676199;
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
        "realman.version", "realman.profile", "realman.wire.decode", "realman.wire.encode",
        "realman.feedback.submit", "realman.feedback.take", "realman.command.submit", "realman.command.result"
    ];
    public const PROFILES = [
        "PROFILE_RM_ROS2_2_2_0" => 1788676199
    ];
    public const WIRE_TYPES = [
        "WIRE_TYPE_RM_ROS_INTERFACES_JOINTERRORCODE" => 1
    ];
    public const OFFICIAL_CONSTANTS = [
        "CONST_RM_ROS_INTERFACES_MSG_JOINTERRORCODE_DOF_RM65" => 6, "CONST_RM_ROS_INTERFACES_MSG_JOINTERRORCODE_DOF_RM75" => 7, "CONST_RM_ROS_INTERFACES_MSG_MOVEJ_MAX_SPEED_PCT" => 100, "CONST_RM_ROS_INTERFACES_MSG_GRIPPERPICK_GRIPPER_PICK_FORCE" => 350,
        "CONST_RM_ROS_INTERFACES_MSG_HANDPOSTURE_POSTURE_OPEN" => 1, "CONST_RM_ROS_INTERFACES_MSG_HANDPOSTURE_POSTURE_GRASP" => 2, "CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_2" => 2, "CONST_RM_ROS_INTERFACES_MSG_STOP_EMERGENCY_HALT" => 1,
        "CONST_RM_ROS_INTERFACES_MSG_MOVEJ_DEFAULT_SPEED_PCT" => 20, "CONST_RM_ROS_INTERFACES_MSG_GRIPPERPICK_GRIPPER_DEFAULT_SPEED" => 500, "CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_5" => 5, "CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_10" => 10,
        "CONST_RM_ROS_INTERFACES_MSG_STOP_SOFT_STOP" => 0
    ];
    public const OFFICIAL_RECORDS = [
        "rm_ros_interfaces/Jointerrorcode", "rm_ros_interfaces/msg/Jointerrorcode", "rm_ros_interfaces/msg/Movej", "rm_ros_interfaces/msg/Movel",
        "rm_ros_interfaces/msg/Movec", "rm_ros_interfaces/msg/Jointpos", "rm_ros_interfaces/msg/Gripperpick", "rm_ros_interfaces/msg/Gripperset",
        "rm_ros_interfaces/msg/Handposture", "rm_ros_interfaces/msg/Sixforce", "rm_ros_interfaces/msg/Armcurrentstate", "rm_ros_interfaces/msg/Setrealtimepush",
        "rm_ros_interfaces/msg/Stop", "rm_ros_interfaces/msg/Jointspeed", "rm_ros_interfaces/msg/Cartepos", "rm_ros_interfaces/msg/Liftstate",
        "rm_ros_interfaces/srv/Getarmstate_Request", "rm_ros_interfaces/srv/Getarmstate_Response"
    ];
    public const ROUTES = [
        "/realman/read", "/realman/call", "/realman/publish"
    ];
    public const RT_OPERATIONS = [
    ];
    public const ROUTE_ROLES = [
        "/realman/read" => 'feedback',
        "/realman/call" => 'command',
        "/realman/publish" => 'command',
    ];
    private const OFFICIAL_RECORD_SET = [
        "rm_ros_interfaces/Jointerrorcode" => true, "rm_ros_interfaces/msg/Jointerrorcode" => true, "rm_ros_interfaces/msg/Movej" => true, "rm_ros_interfaces/msg/Movel" => true,
        "rm_ros_interfaces/msg/Movec" => true, "rm_ros_interfaces/msg/Jointpos" => true, "rm_ros_interfaces/msg/Gripperpick" => true, "rm_ros_interfaces/msg/Gripperset" => true,
        "rm_ros_interfaces/msg/Handposture" => true, "rm_ros_interfaces/msg/Sixforce" => true, "rm_ros_interfaces/msg/Armcurrentstate" => true, "rm_ros_interfaces/msg/Setrealtimepush" => true,
        "rm_ros_interfaces/msg/Stop" => true, "rm_ros_interfaces/msg/Jointspeed" => true, "rm_ros_interfaces/msg/Cartepos" => true, "rm_ros_interfaces/msg/Liftstate" => true,
        "rm_ros_interfaces/srv/Getarmstate_Request" => true, "rm_ros_interfaces/srv/Getarmstate_Response" => true
    ];
    private const ROUTE_SET = [
        "/realman/read" => true, "/realman/call" => true, "/realman/publish" => true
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
    public const SAMPLE_FRAME = [0, 1, 0, 0, 2, 0, 0, 0, 0, 0, 2, 1, 2];
    private const RECORD_FIELDS = [
        ["name" => "joint_error", "num" => 0, "idx" => 1, "off" => 10, "w" => 2, "big" => false, "sample" => [2, 1]],
        ["name" => "dof", "num" => 1, "idx" => 0, "off" => 12, "w" => 1, "big" => false, "sample" => [2]],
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
    public function version(): int { return $this->transport ? ($this->transport)("realman.version") : self::DEFAULT_VERSION; }
    public function profile(): int { return !self::HAS_PROFILE ? 0 : ($this->transport ? ($this->transport)("realman.profile") : self::DEFAULT_PROFILE_ID); }
    public function encodeWire(int $tid, array $payload, bool $big = false): array { return $this->transport ? ($this->transport)("realman.wire.encode", $tid, $big, $this->memoryIndex, $payload) : [0, $payload]; }
    public function decodeWire(int $tid, array $wire, bool $rmw = false): array { return $this->transport ? ($this->transport)("realman.wire.decode", $tid, $rmw, $this->memoryIndex, $wire) : [0, $wire]; }
    public function feedbackSubmit(array $req): array { return $this->transport ? ($this->transport)("realman.feedback.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function feedbackTake(array $req): array { return $this->transport ? ($this->transport)("realman.feedback.take", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function commandSubmit(array $req): array { return $this->transport ? ($this->transport)("realman.command.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function commandResult(array $req): array { return $this->transport ? ($this->transport)("realman.command.result", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function submitCommandSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->commandSubmit($env); }
    public function submitFeedbackSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->feedbackSubmit($env); }
    public function encodeObservationWire(array $rec, int $tid = 0, bool $big = false): array { $raw = self::encodeObservation($rec); return $raw === null ? [22, []] : $this->encodeWire($tid, $raw, $big); }
    public const DOMAIN_DOF = 7;
    public const DOMAIN_CONTROL_HZ = 500;
    public const REALMAN_ARM_DISABLED = 0;
    public const REALMAN_ARM_ENABLED = 1;
    public const REALMAN_MOVE_JOINT = 1;
    public const REALMAN_MOVE_CANFD = 2;
    public const REALMAN_GRIPPER_RELEASE = 0;
    public const REALMAN_GRIPPER_PICK = 1;
    public const REALMAN_COLLISION_STAGE_2 = 2;
    public const REALMAN_ERR_NONE = 0;
    public const MUJOCO_SUBMIT_BYTES = 288;
    public const MUJOCO_RESULT_BYTES = 40;
    public const MUJOCO_STATUS_OUT_OF_RANGE = 13;
    public const MUJOCO_NQ = 6;
    public const MUJOCO_NV = 6;
    public const MUJOCO_NU = 0;
    public const MUJOCO_DIRECT_STEPS = 128;
    public static function writeI32Le(int $v): array { $u = $v & 0xffffffff; return [$u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff]; }
    public static function readI32Le(array $b, int $o): int { $u = ($b[$o] & 0xff) | (($b[$o+1] & 0xff) << 8) | (($b[$o+2] & 0xff) << 16) | (($b[$o+3] & 0xff) << 24); return ($u >= 2147483648) ? ($u - 4294967296) : $u; }
    private const NATIVE_METHOD_SET = [
        "RM_Arm::rm_create_robot_arm" => true,
        "RM_Arm::rm_get_arm_software_info" => true,
        "RM_Arm::rm_movej" => true,
        "RM_Arm::rm_movel" => true,
        "RM_Arm::rm_movec" => true,
        "RM_Arm::rm_movej_canfd" => true,
        "RM_Arm::rm_movep_canfd" => true,
        "RM_Arm::rm_set_arm_stop" => true,
        "RM_Arm::rm_clear_system_err" => true,
        "RM_Arm::rm_set_gripper_pick" => true,
        "RM_Arm::rm_set_gripper_position" => true,
        "RM_Arm::rm_set_hand_posture" => true,
        "RM_Arm::rm_get_joint_err_flag" => true,
        "RM_Arm::rm_get_force_data" => true,
        "RM_Arm::rm_zero_force_data" => true,
        "RM_Arm::rm_set_collision_stage" => true,
    ];
    private const NATIVE_GROUP_SET = [
        "rm_ros_interfaces" => true,
        "rm_driver" => true,
        "rm_control" => true,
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

final class RealmanArmEnableCmd {
    public const MAGIC = 1464998145;
    public int $armEnableBit;
    public int $clearErrBit;
    public int $collisionStage;
    public int $workFrameIdx;
    public int $toolFrameIdx;
    public function __construct(int $armEnableBit = 1, int $clearErrBit = 1, int $collisionStage = 3, int $workFrameIdx = 0, int $toolFrameIdx = 1) {
        $this->armEnableBit = $armEnableBit; $this->clearErrBit = $clearErrBit; $this->collisionStage = $collisionStage; $this->workFrameIdx = $workFrameIdx; $this->toolFrameIdx = $toolFrameIdx;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->armEnableBit >= 0 && $this->armEnableBit <= 1 && $this->clearErrBit >= 0 && $this->clearErrBit <= 1 && $this->collisionStage >= 0 && $this->collisionStage <= 8 && $this->workFrameIdx >= 0 && $this->workFrameIdx <= 10 && $this->toolFrameIdx >= 0 && $this->toolFrameIdx <= 10;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->armEnableBit), Robot::writeI32Le($this->clearErrBit), Robot::writeI32Le($this->collisionStage), Robot::writeI32Le($this->workFrameIdx), Robot::writeI32Le($this->toolFrameIdx));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class RealmanMoveJServoCmd {
    public const MAGIC = 1464998146;
    public int $cmdKindCode;
    public int $jointIdx;
    public int $angleMdeg;
    public int $speedPct;
    public int $followFlagBit;
    public function __construct(int $cmdKindCode = 2, int $jointIdx = 2, int $angleMdeg = 45000, int $speedPct = 40, int $followFlagBit = 1) {
        $this->cmdKindCode = $cmdKindCode; $this->jointIdx = $jointIdx; $this->angleMdeg = $angleMdeg; $this->speedPct = $speedPct; $this->followFlagBit = $followFlagBit;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->cmdKindCode >= 1 && $this->cmdKindCode <= 3 && $this->jointIdx >= 0 && $this->jointIdx <= 6 && $this->angleMdeg >= -360000 && $this->angleMdeg <= 360000 && $this->speedPct >= 1 && $this->speedPct <= 100 && $this->followFlagBit >= 0 && $this->followFlagBit <= 1;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->cmdKindCode), Robot::writeI32Le($this->jointIdx), Robot::writeI32Le($this->angleMdeg), Robot::writeI32Le($this->speedPct), Robot::writeI32Le($this->followFlagBit));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class RealmanForceGripperCmd {
    public const MAGIC = 1464998147;
    public int $effectorOpCode;
    public int $gripperSpeedU16;
    public int $gripperForceU16;
    public int $forceZeroBit;
    public int $handPostureIdx;
    public function __construct(int $effectorOpCode = 1, int $gripperSpeedU16 = 500, int $gripperForceU16 = 350, int $forceZeroBit = 1, int $handPostureIdx = 2) {
        $this->effectorOpCode = $effectorOpCode; $this->gripperSpeedU16 = $gripperSpeedU16; $this->gripperForceU16 = $gripperForceU16; $this->forceZeroBit = $forceZeroBit; $this->handPostureIdx = $handPostureIdx;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->effectorOpCode >= 0 && $this->effectorOpCode <= 3 && $this->gripperSpeedU16 >= 1 && $this->gripperSpeedU16 <= 1000 && $this->gripperForceU16 >= 50 && $this->gripperForceU16 <= 1000 && $this->forceZeroBit >= 0 && $this->forceZeroBit <= 1 && $this->handPostureIdx >= 0 && $this->handPostureIdx <= 40;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->effectorOpCode), Robot::writeI32Le($this->gripperSpeedU16), Robot::writeI32Le($this->gripperForceU16), Robot::writeI32Le($this->forceZeroBit), Robot::writeI32Le($this->handPostureIdx));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class RealmanArmTelemetry {
    public const MAGIC = 1464998148;
    public int $armErrCode;
    public int $jointErrMask;
    public int $measAngleMdeg;
    public int $jointCurrentMa;
    public int $forceFzMn;
    public function __construct(int $armErrCode = 0, int $jointErrMask = 0, int $measAngleMdeg = 44990, int $jointCurrentMa = 1600, int $forceFzMn = 2400) {
        $this->armErrCode = $armErrCode; $this->jointErrMask = $jointErrMask; $this->measAngleMdeg = $measAngleMdeg; $this->jointCurrentMa = $jointCurrentMa; $this->forceFzMn = $forceFzMn;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->armErrCode >= 0 && $this->armErrCode <= 65535 && $this->jointErrMask >= 0 && $this->jointErrMask <= 255 && $this->measAngleMdeg >= -360000 && $this->measAngleMdeg <= 360000 && $this->jointCurrentMa >= -20000 && $this->jointCurrentMa <= 20000 && $this->forceFzMn >= -200000 && $this->forceFzMn <= 200000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->armErrCode), Robot::writeI32Le($this->jointErrMask), Robot::writeI32Le($this->measAngleMdeg), Robot::writeI32Le($this->jointCurrentMa), Robot::writeI32Le($this->forceFzMn));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class RealmanArmStateClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function setArmPowerAndCollision(RealmanArmEnableCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class RealmanCanfdMoveClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function sendMovejCanfd(RealmanMoveJServoCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class RealmanForceGripperClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function pickGripperAndZeroForce(RealmanForceGripperCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class RealmanRealtimeTelemetryClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function decodeJointErrorAndState(RealmanArmTelemetry $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitFeedbackSeq($seq, $wire);
    }
}
