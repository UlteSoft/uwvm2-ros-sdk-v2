<?php
declare(strict_types=1);
namespace UwRosV2\Platform;
require_once __DIR__ . '/observation.php';

final class Robot {
    public const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.ros2.v1";
    public const DEFAULT_VERSION = 131072;
    public const DEFAULT_PROFILE_ID = 1436092777;
    public const HAS_PROFILE = true;
    public const HAS_RT = false;
    public const PROFILE_COUNT = 4;
    public const WIRE_TYPE_COUNT = 6;
    public const OFFICIAL_RECORD_COUNT = 21;
    public const OFFICIAL_CONSTANT_COUNT = 13;
    public const ROUTE_COUNT = 17;
    public const ROUTE_SAMPLE_COUNT = 12;
    public const FEEDBACK_ROUTE_COUNT = 13;
    public const COMMAND_ROUTE_COUNT = 4;
    public const RT_OP_COUNT = 0;
    public const NATIVE_METHOD_COUNT = 16;
    public const OPERATIONS = [
        "ros2.version", "ros2.profile", "ros2.wire.decode", "ros2.wire.encode",
        "ros2.feedback.submit", "ros2.feedback.take", "ros2.command.submit", "ros2.command.result"
    ];
    public const PROFILES = [
        "PROFILE_HUMBLE_2_0_0" => 3154917560, "PROFILE_JAZZY_2_0_0" => 1436092777, "PROFILE_KHI_ROS2_1_0_0" => 2383469745, "PROFILE_MELFA_ROS2_1_0_0" => 1090713434
    ];
    public const WIRE_TYPES = [
        "WIRE_TYPE_BUILTIN_INTERFACES_DURATION" => 1, "WIRE_TYPE_KHI_MSGS_MSG_ACTUALCURRENT" => 391925530, "WIRE_TYPE_KHI_MSGS_MSG_ERRORINFO" => 1673698667, "WIRE_TYPE_MELFA_MSGS_MSG_CONTROLMODE" => 3875915072,
        "WIRE_TYPE_MELFA_MSGS_MSG_CONTROLLERTYPE" => 3450438218, "WIRE_TYPE_MELFA_MSGS_MSG_GPIOSTATE" => 1865653082
    ];
    public const OFFICIAL_CONSTANTS = [
        "CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNCONFIGURED" => 1, "CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_INACTIVE" => 2, "CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_ACTIVE" => 3, "CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_FINALIZED" => 4,
        "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CONFIGURE" => 1, "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVATE" => 3, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING" => 2, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED" => 4,
        "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DEACTIVATE" => 4, "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CLEANUP" => 2, "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_UNCONFIGURED_SHUTDOWN" => 5, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN" => 0,
        "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED" => 6
    ];
    public const OFFICIAL_RECORDS = [
        "builtin_interfaces/Duration", "khi_msgs/msg/ActualCurrent", "khi_msgs/msg/ErrorInfo", "melfa_msgs/msg/ControlMode",
        "melfa_msgs/msg/ControllerType", "melfa_msgs/msg/GpioState", "builtin_interfaces/msg/Duration", "builtin_interfaces/msg/Time",
        "rcl_interfaces/msg/Parameter", "rcl_interfaces/msg/ParameterValue", "rcl_interfaces/srv/SetParameters_Request", "rcl_interfaces/srv/SetParameters_Response",
        "lifecycle_msgs/msg/State", "lifecycle_msgs/msg/Transition", "lifecycle_msgs/srv/ChangeState_Request", "lifecycle_msgs/srv/ChangeState_Response",
        "action_msgs/msg/GoalInfo", "action_msgs/msg/GoalStatus", "action_msgs/srv/CancelGoal_Request", "action_msgs/srv/CancelGoal_Response",
        "unique_identifier_msgs/msg/UUID"
    ];
    public const ROUTES = [
        "/ros2/read", "/ros2/read", "/ros2/publish", "/ros2/publish",
        "/ros2/call", "/ros2/call", "/khi_controller0/khi_publisher/actual_current", "/khi_controller0/khi_publisher/error_info",
        "/gpio_controller/controller_type", "/gpio_controller/hand_io_state", "/gpio_controller/io_control_mode", "/gpio_controller/io_unit_state"
    ];
    public const RT_OPERATIONS = [
    ];
    public const ROUTE_ROLES = [
        "/ros2/read" => 'feedback',
        "/khi_controller0/khi_publisher/actual_current" => 'feedback',
        "/khi_controller0/khi_publisher/error_info" => 'feedback',
        "/gpio_controller/controller_type" => 'feedback',
        "/gpio_controller/hand_io_state" => 'feedback',
        "/gpio_controller/io_control_mode" => 'feedback',
        "/gpio_controller/io_unit_state" => 'feedback',
        "/ros2/publish" => 'command',
        "/ros2/call" => 'command',
    ];
    private const OFFICIAL_RECORD_SET = [
        "builtin_interfaces/Duration" => true, "khi_msgs/msg/ActualCurrent" => true, "khi_msgs/msg/ErrorInfo" => true, "melfa_msgs/msg/ControlMode" => true,
        "melfa_msgs/msg/ControllerType" => true, "melfa_msgs/msg/GpioState" => true, "builtin_interfaces/msg/Duration" => true, "builtin_interfaces/msg/Time" => true,
        "rcl_interfaces/msg/Parameter" => true, "rcl_interfaces/msg/ParameterValue" => true, "rcl_interfaces/srv/SetParameters_Request" => true, "rcl_interfaces/srv/SetParameters_Response" => true,
        "lifecycle_msgs/msg/State" => true, "lifecycle_msgs/msg/Transition" => true, "lifecycle_msgs/srv/ChangeState_Request" => true, "lifecycle_msgs/srv/ChangeState_Response" => true,
        "action_msgs/msg/GoalInfo" => true, "action_msgs/msg/GoalStatus" => true, "action_msgs/srv/CancelGoal_Request" => true, "action_msgs/srv/CancelGoal_Response" => true,
        "unique_identifier_msgs/msg/UUID" => true
    ];
    private const ROUTE_SET = [
        "/ros2/read" => true, "/ros2/read" => true, "/ros2/publish" => true, "/ros2/publish" => true,
        "/ros2/call" => true, "/ros2/call" => true, "/khi_controller0/khi_publisher/actual_current" => true, "/khi_controller0/khi_publisher/error_info" => true,
        "/gpio_controller/controller_type" => true, "/gpio_controller/hand_io_state" => true, "/gpio_controller/io_control_mode" => true, "/gpio_controller/io_unit_state" => true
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
    public const SAMPLE_FRAME = [0, 1, 0, 0, 254, 255, 255, 255, 0, 163, 225, 17];
    private const RECORD_FIELDS = [
        ["name" => "sec", "num" => 0, "idx" => 0, "off" => 4, "w" => 4, "big" => false, "sample" => [254, 255, 255, 255]],
        ["name" => "nanosec", "num" => 1, "idx" => 0, "off" => 8, "w" => 4, "big" => false, "sample" => [0, 163, 225, 17]],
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
    public function version(): int { return $this->transport ? ($this->transport)("ros2.version") : self::DEFAULT_VERSION; }
    public function profile(): int { return !self::HAS_PROFILE ? 0 : ($this->transport ? ($this->transport)("ros2.profile") : self::DEFAULT_PROFILE_ID); }
    public function encodeWire(int $tid, array $payload, bool $big = false): array { return $this->transport ? ($this->transport)("ros2.wire.encode", $tid, $big, $this->memoryIndex, $payload) : [0, $payload]; }
    public function decodeWire(int $tid, array $wire, bool $rmw = false): array { return $this->transport ? ($this->transport)("ros2.wire.decode", $tid, $rmw, $this->memoryIndex, $wire) : [0, $wire]; }
    public function feedbackSubmit(array $req): array { return $this->transport ? ($this->transport)("ros2.feedback.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function feedbackTake(array $req): array { return $this->transport ? ($this->transport)("ros2.feedback.take", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function commandSubmit(array $req): array { return $this->transport ? ($this->transport)("ros2.command.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function commandResult(array $req): array { return $this->transport ? ($this->transport)("ros2.command.result", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function submitCommandSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->commandSubmit($env); }
    public function submitFeedbackSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->feedbackSubmit($env); }
    public function encodeObservationWire(array $rec, int $tid = 0, bool $big = false): array { $raw = self::encodeObservation($rec); return $raw === null ? [22, []] : $this->encodeWire($tid, $raw, $big); }
    public const DOMAIN_DOF = 8;
    public const DOMAIN_CONTROL_HZ = 500;
    public const ROS2_LC_UNCONFIGURED = 1;
    public const ROS2_LC_INACTIVE = 2;
    public const ROS2_LC_ACTIVE = 3;
    public const ROS2_LC_FINALIZED = 4;
    public const ROS2_QOS_SYSTEM_DEFAULT = 0;
    public const ROS2_QOS_SENSOR_DATA = 1;
    public const ROS2_QOS_RELIABLE = 1;
    public const ROS2_ACTION_EXECUTING = 2;
    public const MUJOCO_SUBMIT_BYTES = 288;
    public const MUJOCO_RESULT_BYTES = 40;
    public const MUJOCO_STATUS_OUT_OF_RANGE = 13;
    public const MUJOCO_NQ = 13;
    public const MUJOCO_NV = 13;
    public const MUJOCO_NU = 8;
    public const MUJOCO_DIRECT_STEPS = 128;
    public static function writeI32Le(int $v): array { $u = $v & 0xffffffff; return [$u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff]; }
    public static function readI32Le(array $b, int $o): int { $u = ($b[$o] & 0xff) | (($b[$o+1] & 0xff) << 8) | (($b[$o+2] & 0xff) << 16) | (($b[$o+3] & 0xff) << 24); return ($u >= 2147483648) ? ($u - 4294967296) : $u; }
    private const NATIVE_METHOD_SET = [
        "rclcpp::Node::create_publisher" => true,
        "rclcpp::Node::create_subscription" => true,
        "rclcpp::Node::create_client" => true,
        "rclcpp::Node::create_service" => true,
        "rclcpp::Node::create_wall_timer" => true,
        "rclcpp::Node::declare_parameter" => true,
        "LifecycleNode::on_configure" => true,
        "LifecycleNode::on_activate" => true,
        "LifecycleNode::trigger_transition" => true,
        "rclcpp_action::Client::async_send_goal" => true,
        "rclcpp_action::Client::async_cancel_goal" => true,
        "SingleThreadedExecutor::spin" => true,
        "rclcpp::init" => true,
        "rclcpp::shutdown" => true,
        "LifecycleNode::on_deactivate" => true,
        "LifecycleNode::on_cleanup" => true,
    ];
    private const NATIVE_GROUP_SET = [
        "rclcpp" => true,
        "rclcpp_lifecycle" => true,
        "rclcpp_action" => true,
        "builtin_interfaces" => true,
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

final class Ros2LifecycleTransitionCmd {
    public const MAGIC = 1464999169;
    public int $transitionId;
    public int $targetStateId;
    public int $intraProcessBit;
    public int $executorThreads;
    public int $livelinessMs;
    public function __construct(int $transitionId = 3, int $targetStateId = 3, int $intraProcessBit = 1, int $executorThreads = 1, int $livelinessMs = 500) {
        $this->transitionId = $transitionId; $this->targetStateId = $targetStateId; $this->intraProcessBit = $intraProcessBit; $this->executorThreads = $executorThreads; $this->livelinessMs = $livelinessMs;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->transitionId >= 1 && $this->transitionId <= 7 && $this->targetStateId >= 1 && $this->targetStateId <= 4 && $this->intraProcessBit >= 0 && $this->intraProcessBit <= 1 && $this->executorThreads >= 1 && $this->executorThreads <= 16 && $this->livelinessMs >= 10 && $this->livelinessMs <= 10000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->transitionId), Robot::writeI32Le($this->targetStateId), Robot::writeI32Le($this->intraProcessBit), Robot::writeI32Le($this->executorThreads), Robot::writeI32Le($this->livelinessMs));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class Ros2QosPublishCmd {
    public const MAGIC = 1464999170;
    public int $reliabilityCode;
    public int $durabilityCode;
    public int $historyDepth;
    public int $deadlineMs;
    public int $durationSec;
    public function __construct(int $reliabilityCode = 1, int $durabilityCode = 1, int $historyDepth = 10, int $deadlineMs = 20, int $durationSec = 2) {
        $this->reliabilityCode = $reliabilityCode; $this->durabilityCode = $durabilityCode; $this->historyDepth = $historyDepth; $this->deadlineMs = $deadlineMs; $this->durationSec = $durationSec;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->reliabilityCode >= 0 && $this->reliabilityCode <= 2 && $this->durabilityCode >= 0 && $this->durabilityCode <= 2 && $this->historyDepth >= 1 && $this->historyDepth <= 1024 && $this->deadlineMs >= 1 && $this->deadlineMs <= 10000 && $this->durationSec >= 0 && $this->durationSec <= 86400;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->reliabilityCode), Robot::writeI32Le($this->durabilityCode), Robot::writeI32Le($this->historyDepth), Robot::writeI32Le($this->deadlineMs), Robot::writeI32Le($this->durationSec));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class Ros2ActionGoalCmd {
    public const MAGIC = 1464999171;
    public int $goalOpCode;
    public int $uuidTagHi;
    public int $feedbackRateHz;
    public int $timeoutMs;
    public int $cancelAllBit;
    public function __construct(int $goalOpCode = 1, int $uuidTagHi = 2048, int $feedbackRateHz = 50, int $timeoutMs = 5000, int $cancelAllBit = 0) {
        $this->goalOpCode = $goalOpCode; $this->uuidTagHi = $uuidTagHi; $this->feedbackRateHz = $feedbackRateHz; $this->timeoutMs = $timeoutMs; $this->cancelAllBit = $cancelAllBit;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->goalOpCode >= 1 && $this->goalOpCode <= 4 && $this->uuidTagHi >= 1 && $this->uuidTagHi <= 999999 && $this->feedbackRateHz >= 1 && $this->feedbackRateHz <= 500 && $this->timeoutMs >= 10 && $this->timeoutMs <= 60000 && $this->cancelAllBit >= 0 && $this->cancelAllBit <= 1;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->goalOpCode), Robot::writeI32Le($this->uuidTagHi), Robot::writeI32Le($this->feedbackRateHz), Robot::writeI32Le($this->timeoutMs), Robot::writeI32Le($this->cancelAllBit));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class Ros2ExecutorTelemetry {
    public const MAGIC = 1464999172;
    public int $lifecycleStateId;
    public int $durSec;
    public int $durSubsecUs;
    public int $qosDeadlineMissed;
    public int $executorJitterUs;
    public function __construct(int $lifecycleStateId = 3, int $durSec = 4, int $durSubsecUs = 50000, int $qosDeadlineMissed = 0, int $executorJitterUs = 42) {
        $this->lifecycleStateId = $lifecycleStateId; $this->durSec = $durSec; $this->durSubsecUs = $durSubsecUs; $this->qosDeadlineMissed = $qosDeadlineMissed; $this->executorJitterUs = $executorJitterUs;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->lifecycleStateId >= 1 && $this->lifecycleStateId <= 4 && $this->durSec >= -1000000 && $this->durSec <= 1000000 && $this->durSubsecUs >= 0 && $this->durSubsecUs <= 999999 && $this->qosDeadlineMissed >= 0 && $this->qosDeadlineMissed <= 10000 && $this->executorJitterUs >= 0 && $this->executorJitterUs <= 50000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->lifecycleStateId), Robot::writeI32Le($this->durSec), Robot::writeI32Le($this->durSubsecUs), Robot::writeI32Le($this->qosDeadlineMissed), Robot::writeI32Le($this->executorJitterUs));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class Ros2LifecycleNodeClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function triggerLifecycleTransition(Ros2LifecycleTransitionCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class Ros2QosPublisherClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function publishWithQosProfile(Ros2QosPublishCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class Ros2ActionServiceClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function sendGoalOrCancelAction(Ros2ActionGoalCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class Ros2ExecutorTelemetryClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function readDurationAndQosMetrics(Ros2ExecutorTelemetry $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitFeedbackSeq($seq, $wire);
    }
}
