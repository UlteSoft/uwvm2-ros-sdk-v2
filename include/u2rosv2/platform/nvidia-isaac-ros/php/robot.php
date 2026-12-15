<?php
declare(strict_types=1);
namespace UwRosV2\Platform;
require_once __DIR__ . '/observation.php';

final class Robot {
    public const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.nvidia-isaac-ros.v1";
    public const DEFAULT_VERSION = 196864;
    public const DEFAULT_PROFILE_ID = 3259767355;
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
        "nvidia_isaac_ros.version", "nvidia_isaac_ros.profile", "nvidia_isaac_ros.wire.decode", "nvidia_isaac_ros.wire.encode",
        "nvidia_isaac_ros.feedback.submit", "nvidia_isaac_ros.feedback.take", "nvidia_isaac_ros.command.submit", "nvidia_isaac_ros.command.result"
    ];
    public const PROFILES = [
        "PROFILE_ISAAC_ROS_3_1_0" => 3259767355
    ];
    public const WIRE_TYPES = [
        "WIRE_TYPE_ISAAC_ROS_TENSOR_LIST_INTERFACES_TENSORSHAPE" => 1
    ];
    public const OFFICIAL_CONSTANTS = [
        "CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_UNKNOWN" => 0, "CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_SUCCESS" => 1, "CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_FAILED" => 2, "CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_FLOAT32" => 9,
        "CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_UINT8" => 2, "CONST_NVBLOX_MSGS_MSG_DISTANCEMAPSLICE_UNKNOWN_COST" => 1000, "CONST_NVIDIA_ISAAC_ROS_NITROS_NITROS_RANK_DEFAULT" => 2, "CONST_NVIDIA_ISAAC_ROS_NITROS_NITROS_ZERO_COPY_ENABLED" => 1,
        "CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_TRACKING_LOST" => 3, "CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_FLOAT64" => 10, "CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_INT32" => 5, "CONST_NVIDIA_ISAAC_ROS_NITROS_NITROS_ZERO_COPY_DISABLED" => 0,
        "CONST_NVBLOX_MSGS_MSG_DISTANCEMAPSLICE_FREE_COST" => 0
    ];
    public const OFFICIAL_RECORDS = [
        "isaac_ros_tensor_list_interfaces/TensorShape", "isaac_ros_tensor_list_interfaces/msg/TensorShape", "isaac_ros_tensor_list_interfaces/msg/Tensor", "isaac_ros_tensor_list_interfaces/msg/TensorList",
        "isaac_ros_visual_slam_interfaces/msg/VisualSlamStatus", "isaac_ros_visual_slam_interfaces/srv/Reset_Request", "isaac_ros_visual_slam_interfaces/srv/Reset_Response", "isaac_ros_visual_slam_interfaces/srv/SetOdometryPose_Request",
        "isaac_ros_visual_slam_interfaces/srv/SetOdometryPose_Response", "isaac_ros_apriltag_interfaces/msg/AprilTagDetection", "isaac_ros_apriltag_interfaces/msg/AprilTagDetectionArray", "nvblox_msgs/msg/DistanceMapSlice",
        "nvblox_msgs/msg/Mesh", "isaac_ros_visual_slam_interfaces/srv/GetAllPoses_Request", "isaac_ros_visual_slam_interfaces/srv/GetAllPoses_Response", "nvblox_msgs/srv/FilePath_Request",
        "nvblox_msgs/srv/FilePath_Response", "isaac_ros_apriltag_interfaces/msg/AprilTagInfo"
    ];
    public const ROUTES = [
        "/nvidia_isaac_ros/read", "/nvidia_isaac_ros/call", "/nvidia_isaac_ros/publish"
    ];
    public const RT_OPERATIONS = [
    ];
    public const ROUTE_ROLES = [
        "/nvidia_isaac_ros/read" => 'feedback',
        "/nvidia_isaac_ros/call" => 'command',
        "/nvidia_isaac_ros/publish" => 'command',
    ];
    private const OFFICIAL_RECORD_SET = [
        "isaac_ros_tensor_list_interfaces/TensorShape" => true, "isaac_ros_tensor_list_interfaces/msg/TensorShape" => true, "isaac_ros_tensor_list_interfaces/msg/Tensor" => true, "isaac_ros_tensor_list_interfaces/msg/TensorList" => true,
        "isaac_ros_visual_slam_interfaces/msg/VisualSlamStatus" => true, "isaac_ros_visual_slam_interfaces/srv/Reset_Request" => true, "isaac_ros_visual_slam_interfaces/srv/Reset_Response" => true, "isaac_ros_visual_slam_interfaces/srv/SetOdometryPose_Request" => true,
        "isaac_ros_visual_slam_interfaces/srv/SetOdometryPose_Response" => true, "isaac_ros_apriltag_interfaces/msg/AprilTagDetection" => true, "isaac_ros_apriltag_interfaces/msg/AprilTagDetectionArray" => true, "nvblox_msgs/msg/DistanceMapSlice" => true,
        "nvblox_msgs/msg/Mesh" => true, "isaac_ros_visual_slam_interfaces/srv/GetAllPoses_Request" => true, "isaac_ros_visual_slam_interfaces/srv/GetAllPoses_Response" => true, "nvblox_msgs/srv/FilePath_Request" => true,
        "nvblox_msgs/srv/FilePath_Response" => true, "isaac_ros_apriltag_interfaces/msg/AprilTagInfo" => true
    ];
    private const ROUTE_SET = [
        "/nvidia_isaac_ros/read" => true, "/nvidia_isaac_ros/call" => true, "/nvidia_isaac_ros/publish" => true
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
    public const SAMPLE_FRAME = [0, 1, 0, 0, 2, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 128, 2, 0, 0];
    private const RECORD_FIELDS = [
        ["name" => "rank", "num" => 0, "idx" => 0, "off" => 4, "w" => 1, "big" => false, "sample" => [2]],
        ["name" => "dims", "num" => 1, "idx" => 1, "off" => 16, "w" => 4, "big" => false, "sample" => [128, 2, 0, 0]],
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
    public function version(): int { return $this->transport ? ($this->transport)("nvidia_isaac_ros.version") : self::DEFAULT_VERSION; }
    public function profile(): int { return !self::HAS_PROFILE ? 0 : ($this->transport ? ($this->transport)("nvidia_isaac_ros.profile") : self::DEFAULT_PROFILE_ID); }
    public function encodeWire(int $tid, array $payload, bool $big = false): array { return $this->transport ? ($this->transport)("nvidia_isaac_ros.wire.encode", $tid, $big, $this->memoryIndex, $payload) : [0, $payload]; }
    public function decodeWire(int $tid, array $wire, bool $rmw = false): array { return $this->transport ? ($this->transport)("nvidia_isaac_ros.wire.decode", $tid, $rmw, $this->memoryIndex, $wire) : [0, $wire]; }
    public function feedbackSubmit(array $req): array { return $this->transport ? ($this->transport)("nvidia_isaac_ros.feedback.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function feedbackTake(array $req): array { return $this->transport ? ($this->transport)("nvidia_isaac_ros.feedback.take", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function commandSubmit(array $req): array { return $this->transport ? ($this->transport)("nvidia_isaac_ros.command.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function commandResult(array $req): array { return $this->transport ? ($this->transport)("nvidia_isaac_ros.command.result", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function submitCommandSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->commandSubmit($env); }
    public function submitFeedbackSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->feedbackSubmit($env); }
    public function encodeObservationWire(array $rec, int $tid = 0, bool $big = false): array { $raw = self::encodeObservation($rec); return $raw === null ? [22, []] : $this->encodeWire($tid, $raw, $big); }
    public const DOMAIN_DOF = 8;
    public const DOMAIN_CONTROL_HZ = 120;
    public const NITROS_GRAPH_UNCONFIGURED = 1;
    public const NITROS_GRAPH_ACTIVE = 3;
    public const NITROS_GPU_ZERO_COPY = 1;
    public const VSLAM_TRACKING_OK = 1;
    public const VSLAM_TRACKING_LOST = 2;
    public const NVBLOX_ESDF_READY = 1;
    public const APRILTAG_DETECTOR_ON = 1;
    public const ISAAC_ROS_SUCCESS = 0;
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
        "NitrosNode::onConfigure" => true,
        "NitrosNode::onActivate" => true,
        "NitrosNode::registerSupportedType" => true,
        "VisualSlamNode::RegisterImu" => true,
        "VisualSlamNode::SetOdometryPose" => true,
        "VisualSlamNode::CallbackStereoPair" => true,
        "VisualSlamNode::ResetTracker" => true,
        "NvbloxNode::ProcessDepthImage" => true,
        "NvbloxNode::PublishEsdfSlice" => true,
        "NvbloxNode::SavePlyMap" => true,
        "AprilTagNode::DetectTags" => true,
        "TensorRtNode::Infer" => true,
        "NitrosNode::onDeactivate" => true,
        "VisualSlamNode::GetAllPoses" => true,
        "NvbloxNode::ClearMap" => true,
        "AprilTagNode::GetDetections" => true,
    ];
    private const NATIVE_GROUP_SET = [
        "isaac_ros_nitros" => true,
        "isaac_ros_visual_slam" => true,
        "nvblox_ros" => true,
        "isaac_ros_tensor_list_interfaces" => true,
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

final class NitrosGraphConfigCmd {
    public const MAGIC = 1464997377;
    public int $graphStateReq;
    public int $zeroCopyGpuBit;
    public int $poolSlotsCnt;
    public int $cudaDeviceIdx;
    public int $fpsTargetHz;
    public function __construct(int $graphStateReq = 3, int $zeroCopyGpuBit = 1, int $poolSlotsCnt = 32, int $cudaDeviceIdx = 0, int $fpsTargetHz = 60) {
        $this->graphStateReq = $graphStateReq; $this->zeroCopyGpuBit = $zeroCopyGpuBit; $this->poolSlotsCnt = $poolSlotsCnt; $this->cudaDeviceIdx = $cudaDeviceIdx; $this->fpsTargetHz = $fpsTargetHz;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->graphStateReq >= 1 && $this->graphStateReq <= 4 && $this->zeroCopyGpuBit >= 0 && $this->zeroCopyGpuBit <= 1 && $this->poolSlotsCnt >= 4 && $this->poolSlotsCnt <= 128 && $this->cudaDeviceIdx >= 0 && $this->cudaDeviceIdx <= 7 && $this->fpsTargetHz >= 10 && $this->fpsTargetHz <= 240;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->graphStateReq), Robot::writeI32Le($this->zeroCopyGpuBit), Robot::writeI32Le($this->poolSlotsCnt), Robot::writeI32Le($this->cudaDeviceIdx), Robot::writeI32Le($this->fpsTargetHz));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class VisualSlamPoseQueryCmd {
    public const MAGIC = 1464997378;
    public int $trackingOpCode;
    public int $imuFusionBit;
    public int $initXMm;
    public int $initYMm;
    public int $initYawMrad;
    public function __construct(int $trackingOpCode = 1, int $imuFusionBit = 1, int $initXMm = 0, int $initYMm = 0, int $initYawMrad = 0) {
        $this->trackingOpCode = $trackingOpCode; $this->imuFusionBit = $imuFusionBit; $this->initXMm = $initXMm; $this->initYMm = $initYMm; $this->initYawMrad = $initYawMrad;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->trackingOpCode >= 0 && $this->trackingOpCode <= 4 && $this->imuFusionBit >= 0 && $this->imuFusionBit <= 1 && $this->initXMm >= -100000 && $this->initXMm <= 100000 && $this->initYMm >= -100000 && $this->initYMm <= 100000 && $this->initYawMrad >= -3142 && $this->initYawMrad <= 3142;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->trackingOpCode), Robot::writeI32Le($this->imuFusionBit), Robot::writeI32Le($this->initXMm), Robot::writeI32Le($this->initYMm), Robot::writeI32Le($this->initYawMrad));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class NvbloxMeshSliceCmd {
    public const MAGIC = 1464997379;
    public int $esdfSliceEnable;
    public int $voxelSizeMm;
    public int $sliceHeightMm;
    public int $clearRadiusMm;
    public int $meshRateHz;
    public function __construct(int $esdfSliceEnable = 1, int $voxelSizeMm = 50, int $sliceHeightMm = 450, int $clearRadiusMm = 8000, int $meshRateHz = 10) {
        $this->esdfSliceEnable = $esdfSliceEnable; $this->voxelSizeMm = $voxelSizeMm; $this->sliceHeightMm = $sliceHeightMm; $this->clearRadiusMm = $clearRadiusMm; $this->meshRateHz = $meshRateHz;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->esdfSliceEnable >= 0 && $this->esdfSliceEnable <= 1 && $this->voxelSizeMm >= 10 && $this->voxelSizeMm <= 500 && $this->sliceHeightMm >= -500 && $this->sliceHeightMm <= 3000 && $this->clearRadiusMm >= 500 && $this->clearRadiusMm <= 50000 && $this->meshRateHz >= 1 && $this->meshRateHz <= 60;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->esdfSliceEnable), Robot::writeI32Le($this->voxelSizeMm), Robot::writeI32Le($this->sliceHeightMm), Robot::writeI32Le($this->clearRadiusMm), Robot::writeI32Le($this->meshRateHz));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class NitrosPerfTelemetry {
    public const MAGIC = 1464997380;
    public int $vslamStateCode;
    public int $trackedFeatures;
    public int $tensorHeightPx;
    public int $tensorWidthPx;
    public int $pipelineLatUs;
    public function __construct(int $vslamStateCode = 1, int $trackedFeatures = 420, int $tensorHeightPx = 480, int $tensorWidthPx = 640, int $pipelineLatUs = 4800) {
        $this->vslamStateCode = $vslamStateCode; $this->trackedFeatures = $trackedFeatures; $this->tensorHeightPx = $tensorHeightPx; $this->tensorWidthPx = $tensorWidthPx; $this->pipelineLatUs = $pipelineLatUs;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->vslamStateCode >= 0 && $this->vslamStateCode <= 4 && $this->trackedFeatures >= 0 && $this->trackedFeatures <= 8192 && $this->tensorHeightPx >= 64 && $this->tensorHeightPx <= 4096 && $this->tensorWidthPx >= 64 && $this->tensorWidthPx <= 4096 && $this->pipelineLatUs >= 100 && $this->pipelineLatUs <= 100000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->vslamStateCode), Robot::writeI32Le($this->trackedFeatures), Robot::writeI32Le($this->tensorHeightPx), Robot::writeI32Le($this->tensorWidthPx), Robot::writeI32Le($this->pipelineLatUs));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class NitrosGraphLifecycleClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function activateNitrosPipeline(NitrosGraphConfigCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class VisualSlamTrackingClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function runVisualSlamReset(VisualSlamPoseQueryCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class NvbloxReconstructionClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function updateNvbloxEsdfSlice(NvbloxMeshSliceCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class NitrosPerfTelemetryClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function decodeTensorAndSlamMetrics(NitrosPerfTelemetry $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitFeedbackSeq($seq, $wire);
    }
}
