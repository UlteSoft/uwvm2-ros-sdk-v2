<?php
declare(strict_types=1);
namespace UwRosV2\Platform;
require_once __DIR__ . '/observation.php';

final class Robot {
    public const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.nvidia-isaac-sim.v1";
    public const DEFAULT_VERSION = 262656;
    public const DEFAULT_PROFILE_ID = 3884460128;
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
        "nvidia_isaac_sim.version", "nvidia_isaac_sim.profile", "nvidia_isaac_sim.wire.decode", "nvidia_isaac_sim.wire.encode",
        "nvidia_isaac_sim.feedback.submit", "nvidia_isaac_sim.feedback.take", "nvidia_isaac_sim.command.submit", "nvidia_isaac_sim.command.result"
    ];
    public const PROFILES = [
        "PROFILE_ISAAC_SIM_4_2_0" => 3884460128
    ];
    public const WIRE_TYPES = [
        "WIRE_TYPE_ROSGRAPH_MSGS_CLOCK" => 1
    ];
    public const OFFICIAL_CONSTANTS = [
        "CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_STOPPED" => 0, "CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_PLAYING" => 1, "CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_PAUSED" => 2, "CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_QUITTING" => 3,
        "CONST_OMNI_ISAAC_ROS2_BRIDGE_PHYSX_GPU_PIPELINE" => 1, "CONST_OMNI_ISAAC_ROS2_BRIDGE_DEFAULT_PHYSICS_HZ" => 240, "CONST_OMNI_ISAAC_ROS2_BRIDGE_RTX_LIDAR_ENABLED" => 1, "CONST_ROSGRAPH_MSGS_MSG_CLOCK_CLOCK_SEC_WIDTH" => 4,
        "CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_STEPPING" => 4, "CONST_OMNI_ISAAC_ROS2_BRIDGE_DEFAULT_RENDER_HZ" => 60, "CONST_OMNI_ISAAC_ROS2_BRIDGE_RTX_CAMERA_ENABLED" => 1, "CONST_OMNI_ISAAC_ROS2_BRIDGE_ISAAC_HUMANOID_DOF" => 21,
        "CONST_ROSGRAPH_MSGS_MSG_CLOCK_CLOCK_NSEC_WIDTH" => 4
    ];
    public const OFFICIAL_RECORDS = [
        "rosgraph_msgs/Clock", "Isaac Sim ROS2 Publish Clock / rosgraph_msgs/Clock", "rosgraph_msgs/msg/Clock", "builtin_interfaces/msg/Time",
        "simulation_interfaces/msg/SimulationState", "simulation_interfaces/srv/SetSimulationState_Request", "simulation_interfaces/srv/SetSimulationState_Response", "simulation_interfaces/srv/StepSimulation_Request",
        "simulation_interfaces/srv/StepSimulation_Response", "simulation_interfaces/srv/GetEntityState_Request", "simulation_interfaces/srv/GetEntityState_Response", "sensor_msgs/msg/JointState",
        "sensor_msgs/msg/Image", "sensor_msgs/msg/PointCloud2", "simulation_interfaces/srv/GetSimulationState_Request", "simulation_interfaces/srv/GetSimulationState_Response",
        "simulation_interfaces/srv/ResetSimulation_Request", "simulation_interfaces/srv/ResetSimulation_Response", "rosgraph_msgs/msg/TopicStatistics"
    ];
    public const ROUTES = [
        "/nvidia_isaac_sim/read", "/nvidia_isaac_sim/call", "/nvidia_isaac_sim/publish"
    ];
    public const RT_OPERATIONS = [
    ];
    public const ROUTE_ROLES = [
        "/nvidia_isaac_sim/read" => 'feedback',
        "/nvidia_isaac_sim/call" => 'command',
        "/nvidia_isaac_sim/publish" => 'command',
    ];
    private const OFFICIAL_RECORD_SET = [
        "rosgraph_msgs/Clock" => true, "Isaac Sim ROS2 Publish Clock / rosgraph_msgs/Clock" => true, "rosgraph_msgs/msg/Clock" => true, "builtin_interfaces/msg/Time" => true,
        "simulation_interfaces/msg/SimulationState" => true, "simulation_interfaces/srv/SetSimulationState_Request" => true, "simulation_interfaces/srv/SetSimulationState_Response" => true, "simulation_interfaces/srv/StepSimulation_Request" => true,
        "simulation_interfaces/srv/StepSimulation_Response" => true, "simulation_interfaces/srv/GetEntityState_Request" => true, "simulation_interfaces/srv/GetEntityState_Response" => true, "sensor_msgs/msg/JointState" => true,
        "sensor_msgs/msg/Image" => true, "sensor_msgs/msg/PointCloud2" => true, "simulation_interfaces/srv/GetSimulationState_Request" => true, "simulation_interfaces/srv/GetSimulationState_Response" => true,
        "simulation_interfaces/srv/ResetSimulation_Request" => true, "simulation_interfaces/srv/ResetSimulation_Response" => true, "rosgraph_msgs/msg/TopicStatistics" => true
    ];
    private const ROUTE_SET = [
        "/nvidia_isaac_sim/read" => true, "/nvidia_isaac_sim/call" => true, "/nvidia_isaac_sim/publish" => true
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
    public const SAMPLE_FRAME = [0, 1, 0, 0, 5, 0, 0, 0, 160, 172, 185, 3];
    private const RECORD_FIELDS = [
        ["name" => "clock_sec", "num" => 0, "idx" => 0, "off" => 4, "w" => 4, "big" => false, "sample" => [5, 0, 0, 0]],
        ["name" => "clock_nanosec", "num" => 1, "idx" => 0, "off" => 8, "w" => 4, "big" => false, "sample" => [160, 172, 185, 3]],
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
    public function version(): int { return $this->transport ? ($this->transport)("nvidia_isaac_sim.version") : self::DEFAULT_VERSION; }
    public function profile(): int { return !self::HAS_PROFILE ? 0 : ($this->transport ? ($this->transport)("nvidia_isaac_sim.profile") : self::DEFAULT_PROFILE_ID); }
    public function encodeWire(int $tid, array $payload, bool $big = false): array { return $this->transport ? ($this->transport)("nvidia_isaac_sim.wire.encode", $tid, $big, $this->memoryIndex, $payload) : [0, $payload]; }
    public function decodeWire(int $tid, array $wire, bool $rmw = false): array { return $this->transport ? ($this->transport)("nvidia_isaac_sim.wire.decode", $tid, $rmw, $this->memoryIndex, $wire) : [0, $wire]; }
    public function feedbackSubmit(array $req): array { return $this->transport ? ($this->transport)("nvidia_isaac_sim.feedback.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function feedbackTake(array $req): array { return $this->transport ? ($this->transport)("nvidia_isaac_sim.feedback.take", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function commandSubmit(array $req): array { return $this->transport ? ($this->transport)("nvidia_isaac_sim.command.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function commandResult(array $req): array { return $this->transport ? ($this->transport)("nvidia_isaac_sim.command.result", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function submitCommandSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->commandSubmit($env); }
    public function submitFeedbackSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->feedbackSubmit($env); }
    public function encodeObservationWire(array $rec, int $tid = 0, bool $big = false): array { $raw = self::encodeObservation($rec); return $raw === null ? [22, []] : $this->encodeWire($tid, $raw, $big); }
    public const DOMAIN_DOF = 8;
    public const DOMAIN_CONTROL_HZ = 240;
    public const ISAAC_SIM_TIMELINE_STOP = 0;
    public const ISAAC_SIM_TIMELINE_PLAY = 1;
    public const ISAAC_SIM_TIMELINE_PAUSE = 2;
    public const ISAAC_SIM_CTRL_POSITION = 1;
    public const ISAAC_SIM_CTRL_VELOCITY = 2;
    public const ISAAC_SIM_SENSOR_RGBD = 1;
    public const ISAAC_SIM_PHYSX_GPU = 1;
    public const ISAAC_SIM_STEP_OK = 0;
    public const MUJOCO_SUBMIT_BYTES = 288;
    public const MUJOCO_RESULT_BYTES = 40;
    public const MUJOCO_STATUS_OUT_OF_RANGE = 13;
    public const MUJOCO_NQ = 28;
    public const MUJOCO_NV = 27;
    public const MUJOCO_NU = 21;
    public const MUJOCO_DIRECT_STEPS = 128;
    public static function writeI32Le(int $v): array { $u = $v & 0xffffffff; return [$u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff]; }
    public static function readI32Le(array $b, int $o): int { $u = ($b[$o] & 0xff) | (($b[$o+1] & 0xff) << 8) | (($b[$o+2] & 0xff) << 16) | (($b[$o+3] & 0xff) << 24); return ($u >= 2147483648) ? ($u - 4294967296) : $u; }
    private const NATIVE_METHOD_SET = [
        "SimulationContext::play" => true,
        "SimulationContext::pause" => true,
        "SimulationContext::step" => true,
        "SimulationContext::reset" => true,
        "Articulation::apply_action" => true,
        "Articulation::get_joint_positions" => true,
        "Articulation::get_joint_velocities" => true,
        "Articulation::set_joint_gains" => true,
        "RtxLidar::initialize" => true,
        "RtxLidar::attach_ros2_publisher" => true,
        "Camera::initialize" => true,
        "OmniGraphRos2Clock::publish_sim_time" => true,
        "SimulationContext::stop" => true,
        "Articulation::get_applied_actions" => true,
        "Articulation::set_joint_positions" => true,
        "OmniGraphRos2Clock::reset" => true,
    ];
    private const NATIVE_GROUP_SET = [
        "simulation_interfaces" => true,
        "rosgraph_msgs" => true,
        "omni.isaac.ros2_bridge" => true,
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

final class IsaacSimStepModeCmd {
    public const MAGIC = 1464997633;
    public int $timelineStateCode;
    public int $physxGpuBit;
    public int $physicsDtUs;
    public int $substepsCnt;
    public int $stepFramesCnt;
    public function __construct(int $timelineStateCode = 1, int $physxGpuBit = 1, int $physicsDtUs = 4166, int $substepsCnt = 2, int $stepFramesCnt = 1) {
        $this->timelineStateCode = $timelineStateCode; $this->physxGpuBit = $physxGpuBit; $this->physicsDtUs = $physicsDtUs; $this->substepsCnt = $substepsCnt; $this->stepFramesCnt = $stepFramesCnt;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->timelineStateCode >= 0 && $this->timelineStateCode <= 3 && $this->physxGpuBit >= 0 && $this->physxGpuBit <= 1 && $this->physicsDtUs >= 1000 && $this->physicsDtUs <= 50000 && $this->substepsCnt >= 1 && $this->substepsCnt <= 32 && $this->stepFramesCnt >= 0 && $this->stepFramesCnt <= 1000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->timelineStateCode), Robot::writeI32Le($this->physxGpuBit), Robot::writeI32Le($this->physicsDtUs), Robot::writeI32Le($this->substepsCnt), Robot::writeI32Le($this->stepFramesCnt));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class IsaacSimArticulationCmd {
    public const MAGIC = 1464997634;
    public int $driveModeCode;
    public int $jointIndex;
    public int $targetPosMrad;
    public int $targetVelMradS;
    public int $maxEffortMnm;
    public function __construct(int $driveModeCode = 1, int $jointIndex = 3, int $targetPosMrad = 785, int $targetVelMradS = 1200, int $maxEffortMnm = 25000) {
        $this->driveModeCode = $driveModeCode; $this->jointIndex = $jointIndex; $this->targetPosMrad = $targetPosMrad; $this->targetVelMradS = $targetVelMradS; $this->maxEffortMnm = $maxEffortMnm;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->driveModeCode >= 1 && $this->driveModeCode <= 3 && $this->jointIndex >= 0 && $this->jointIndex <= 31 && $this->targetPosMrad >= -3142 && $this->targetPosMrad <= 3142 && $this->targetVelMradS >= -8000 && $this->targetVelMradS <= 8000 && $this->maxEffortMnm >= 0 && $this->maxEffortMnm <= 200000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->driveModeCode), Robot::writeI32Le($this->jointIndex), Robot::writeI32Le($this->targetPosMrad), Robot::writeI32Le($this->targetVelMradS), Robot::writeI32Le($this->maxEffortMnm));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class IsaacSimSensorRigCmd {
    public const MAGIC = 1464997635;
    public int $rtxLidarEnable;
    public int $rgbdCameraEnable;
    public int $renderWidthPx;
    public int $renderHeightPx;
    public int $publishFpsHz;
    public function __construct(int $rtxLidarEnable = 1, int $rgbdCameraEnable = 1, int $renderWidthPx = 640, int $renderHeightPx = 480, int $publishFpsHz = 30) {
        $this->rtxLidarEnable = $rtxLidarEnable; $this->rgbdCameraEnable = $rgbdCameraEnable; $this->renderWidthPx = $renderWidthPx; $this->renderHeightPx = $renderHeightPx; $this->publishFpsHz = $publishFpsHz;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->rtxLidarEnable >= 0 && $this->rtxLidarEnable <= 1 && $this->rgbdCameraEnable >= 0 && $this->rgbdCameraEnable <= 1 && $this->renderWidthPx >= 64 && $this->renderWidthPx <= 1920 && $this->renderHeightPx >= 64 && $this->renderHeightPx <= 1080 && $this->publishFpsHz >= 5 && $this->publishFpsHz <= 120;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->rtxLidarEnable), Robot::writeI32Le($this->rgbdCameraEnable), Robot::writeI32Le($this->renderWidthPx), Robot::writeI32Le($this->renderHeightPx), Robot::writeI32Le($this->publishFpsHz));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class IsaacSimPhysicsTelemetry {
    public const MAGIC = 1464997636;
    public int $timelineStateCode;
    public int $simSec;
    public int $simSubsecUs;
    public int $physxStepUs;
    public int $activeContacts;
    public function __construct(int $timelineStateCode = 1, int $simSec = 42, int $simSubsecUs = 50000, int $physxStepUs = 1250, int $activeContacts = 4) {
        $this->timelineStateCode = $timelineStateCode; $this->simSec = $simSec; $this->simSubsecUs = $simSubsecUs; $this->physxStepUs = $physxStepUs; $this->activeContacts = $activeContacts;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->timelineStateCode >= 0 && $this->timelineStateCode <= 3 && $this->simSec >= 0 && $this->simSec <= 8640000 && $this->simSubsecUs >= 0 && $this->simSubsecUs <= 999999 && $this->physxStepUs >= 10 && $this->physxStepUs <= 50000 && $this->activeContacts >= 0 && $this->activeContacts <= 10000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->timelineStateCode), Robot::writeI32Le($this->simSec), Robot::writeI32Le($this->simSubsecUs), Robot::writeI32Le($this->physxStepUs), Robot::writeI32Le($this->activeContacts));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class IsaacSimTimelineClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function setSimulationTimeline(IsaacSimStepModeCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class IsaacSimArticulationClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function commandArticulationJoints(IsaacSimArticulationCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class IsaacSimSensorCaptureClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function configureRtxSensorRig(IsaacSimSensorRigCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class IsaacSimPhysicsTelemetryClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function decodeSimClockTelemetry(IsaacSimPhysicsTelemetry $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitFeedbackSeq($seq, $wire);
    }
}
