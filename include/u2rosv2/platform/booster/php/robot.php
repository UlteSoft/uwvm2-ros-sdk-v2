<?php
declare(strict_types=1);
namespace UwRosV2\Platform;
require_once __DIR__ . '/observation.php';

final class Robot {
    public const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.booster.v1";
    public const DEFAULT_VERSION = 0;
    public const DEFAULT_PROFILE_ID = 1381128135;
    public const HAS_PROFILE = true;
    public const HAS_RT = false;
    public const PROFILE_COUNT = 3;
    public const WIRE_TYPE_COUNT = 44;
    public const OFFICIAL_RECORD_COUNT = 44;
    public const OFFICIAL_CONSTANT_COUNT = 22;
    public const ROUTE_COUNT = 256;
    public const ROUTE_SAMPLE_COUNT = 16;
    public const FEEDBACK_ROUTE_COUNT = 77;
    public const COMMAND_ROUTE_COUNT = 179;
    public const RT_OP_COUNT = 0;
    public const NATIVE_METHOD_COUNT = 16;
    public const OPERATIONS = [
        "booster.version", "booster.profile", "booster.wire.decode", "booster.wire.encode",
        "booster.feedback.submit", "booster.feedback.take", "booster.command.submit", "booster.command.result"
    ];
    public const PROFILES = [
        "PROFILE_DDS_0_1_0" => 2156572553, "PROFILE_ROBOCUP_0_0_0" => 3719475107, "PROFILE_ROS2_0_0_0" => 1381128135
    ];
    public const WIRE_TYPES = [
        "WIRE_TYPE_BOOSTER_INTERFACE_MSG_ODOMETER" => 133884411, "WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE" => 232456162, "WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3" => 330273489, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_ROBOTSTATESMSG" => 921379441,
        "WIRE_TYPE_STD_MSGS_MSG_HEADER" => 1051438685, "WIRE_TYPE_BOOSTER_INTERFACE_SRV_AGENTSERVICE_RESPONSE" => 1212298560, "WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO" => 1264000006, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDCOMMAND" => 1328383740,
        "WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE" => 1403995258, "WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2" => 1505041768, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG" => 1539807115, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_MOTORSTATE" => 1566055396,
        "WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT" => 1571244019, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_LOWCMD" => 1574650312, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE" => 1590628540, "WIRE_TYPE_SENSOR_MSGS_MSG_IMU" => 1719955074,
        "WIRE_TYPE_BOOSTER_INTERFACE_MSG_MOTORCMD" => 1741710169, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_BOOSTERAPIRESPMSG" => 1759816953, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_ROBOTREPLAYTRAJID" => 1794595277, "WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE" => 1872740098,
        "WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDACTIONSTATUS" => 1896550415, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_REMOTECONTROLLERSTATE" => 1912194301, "WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY" => 1939916691, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_PRONEBODYCONTROLSTATUS" => 2035415419,
        "WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST" => 2356305858, "WIRE_TYPE_BOOSTER_INTERFACE_SRV_AGENTSERVICE_REQUEST" => 2423911084, "WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE" => 2430634955, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_BOOSTERAPIREQMSG" => 2625770875,
        "WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST" => 2728878210, "WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME" => 2749373673, "WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE" => 2818941008, "WIRE_TYPE_BOOSTER_INTERFACE_SRV_RPCSERVICE_REQUEST" => 2949663358,
        "WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDDDSMSG" => 3202059037, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_IMUSTATE" => 3345205692, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDPARAM" => 3398891788, "WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD" => 3512663715,
        "WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION" => 3542516987, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE" => 3617021779, "WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM" => 3634546013, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_LOWSTATE" => 3714408117,
        "WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED" => 3741478445, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_SUBTITLE" => 3785134926, "WIRE_TYPE_BOOSTER_INTERFACE_SRV_RPCSERVICE_RESPONSE" => 3951959874, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_RAWBYTESMSG" => 4207518768
    ];
    public const OFFICIAL_CONSTANTS = [
        "CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_DOUBLE_CLICK" => 1, "CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_END" => 1, "CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_HOLD" => 0, "CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_START" => 1,
        "CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_PRESS_DOWN" => 0, "CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_PRESS_UP" => 1, "CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_SINGLE_CLICK" => 0, "CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_TRIPLE_CLICK" => 0,
        "CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_HAS_FALLEN" => 2, "CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_FALLING" => 1, "CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_GETTING_UP" => 3, "CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_READY" => 0,
        "CONST_BOOSTER_INTERFACE_MSG_LOWCMD_CMD_TYPE_PARALLEL" => 0, "CONST_BOOSTER_INTERFACE_MSG_LOWCMD_CMD_TYPE_SERIAL" => 1, "CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32" => 7, "CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64" => 8,
        "CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16" => 3, "CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32" => 5, "CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8" => 1, "CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16" => 4,
        "CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32" => 6, "CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8" => 2
    ];
    public const OFFICIAL_RECORDS = [
        "booster_interface/msg/BoosterApiReqMsg", "booster_interface/msg/BoosterApiRespMsg", "booster_interface/msg/ButtonEventMsg", "booster_interface/msg/FallDownState",
        "booster_interface/msg/HandActionStatus", "booster_interface/msg/HandCommand", "booster_interface/msg/HandDdsMsg", "booster_interface/msg/HandParam",
        "booster_interface/msg/ImuState", "booster_interface/msg/LowCmd", "booster_interface/msg/LowState", "booster_interface/msg/MotorCmd",
        "booster_interface/msg/MotorState", "booster_interface/msg/Odometer", "booster_interface/msg/ProneBodyControlStatus", "booster_interface/msg/RawBytesMsg",
        "booster_interface/msg/RemoteControllerState", "booster_interface/msg/RobotReplayTrajID", "booster_interface/msg/RobotStatesMsg", "booster_interface/msg/Subtitle",
        "booster_interface/srv/AgentService_Request", "booster_interface/srv/AgentService_Response", "booster_interface/srv/RpcService_Request", "booster_interface/srv/RpcService_Response",
        "builtin_interfaces/msg/Time", "geometry_msgs/msg/Point", "geometry_msgs/msg/Pose", "geometry_msgs/msg/PoseWithCovariance",
        "geometry_msgs/msg/Quaternion", "geometry_msgs/msg/Transform", "geometry_msgs/msg/TransformStamped", "geometry_msgs/msg/Twist",
        "geometry_msgs/msg/TwistWithCovariance", "geometry_msgs/msg/Vector3", "nav_msgs/msg/Odometry", "sensor_msgs/msg/CameraInfo",
        "sensor_msgs/msg/Image", "sensor_msgs/msg/Imu", "sensor_msgs/msg/JointState", "sensor_msgs/msg/PointCloud2",
        "sensor_msgs/msg/PointField", "sensor_msgs/msg/RegionOfInterest", "std_msgs/msg/Header", "tf2_msgs/msg/TFMessage"
    ];
    public const ROUTES = [
        "/ai_subtitle", "/battery_state", "/booster/audio/bluetooth_events", "/booster/audio/errors",
        "/booster/audio/events", "/booster/audio/progress", "/CameraApiTopic", "/HandEyeCalibApiTopic",
        "/HandEyeCalibApiTopic", "/HandEyeCalibApiTopic", "/LightControlApiTopic", "/HandEyeCalibApiTopic",
        "/HandEyeCalibApiTopic", "/booster_rpc_service", "/booster_rpc_service", "/booster_rpc_service"
    ];
    public const RT_OPERATIONS = [
    ];
    public const ROUTE_ROLES = [
        "/ai_subtitle" => 'feedback',
        "/battery_state" => 'feedback',
        "/booster/audio/bluetooth_events" => 'feedback',
        "/booster/audio/errors" => 'feedback',
        "/booster/audio/events" => 'feedback',
        "/booster/audio/progress" => 'feedback',
        "/CameraApiTopic" => 'command',
        "/HandEyeCalibApiTopic" => 'command',
        "/LightControlApiTopic" => 'command',
        "/booster_rpc_service" => 'command',
    ];
    private const OFFICIAL_RECORD_SET = [
        "booster_interface/msg/BoosterApiReqMsg" => true, "booster_interface/msg/BoosterApiRespMsg" => true, "booster_interface/msg/ButtonEventMsg" => true, "booster_interface/msg/FallDownState" => true,
        "booster_interface/msg/HandActionStatus" => true, "booster_interface/msg/HandCommand" => true, "booster_interface/msg/HandDdsMsg" => true, "booster_interface/msg/HandParam" => true,
        "booster_interface/msg/ImuState" => true, "booster_interface/msg/LowCmd" => true, "booster_interface/msg/LowState" => true, "booster_interface/msg/MotorCmd" => true,
        "booster_interface/msg/MotorState" => true, "booster_interface/msg/Odometer" => true, "booster_interface/msg/ProneBodyControlStatus" => true, "booster_interface/msg/RawBytesMsg" => true,
        "booster_interface/msg/RemoteControllerState" => true, "booster_interface/msg/RobotReplayTrajID" => true, "booster_interface/msg/RobotStatesMsg" => true, "booster_interface/msg/Subtitle" => true,
        "booster_interface/srv/AgentService_Request" => true, "booster_interface/srv/AgentService_Response" => true, "booster_interface/srv/RpcService_Request" => true, "booster_interface/srv/RpcService_Response" => true,
        "builtin_interfaces/msg/Time" => true, "geometry_msgs/msg/Point" => true, "geometry_msgs/msg/Pose" => true, "geometry_msgs/msg/PoseWithCovariance" => true,
        "geometry_msgs/msg/Quaternion" => true, "geometry_msgs/msg/Transform" => true, "geometry_msgs/msg/TransformStamped" => true, "geometry_msgs/msg/Twist" => true,
        "geometry_msgs/msg/TwistWithCovariance" => true, "geometry_msgs/msg/Vector3" => true, "nav_msgs/msg/Odometry" => true, "sensor_msgs/msg/CameraInfo" => true,
        "sensor_msgs/msg/Image" => true, "sensor_msgs/msg/Imu" => true, "sensor_msgs/msg/JointState" => true, "sensor_msgs/msg/PointCloud2" => true,
        "sensor_msgs/msg/PointField" => true, "sensor_msgs/msg/RegionOfInterest" => true, "std_msgs/msg/Header" => true, "tf2_msgs/msg/TFMessage" => true
    ];
    private const ROUTE_SET = [
        "/ai_subtitle" => true, "/battery_state" => true, "/booster/audio/bluetooth_events" => true, "/booster/audio/errors" => true,
        "/booster/audio/events" => true, "/booster/audio/progress" => true, "/CameraApiTopic" => true, "/HandEyeCalibApiTopic" => true,
        "/HandEyeCalibApiTopic" => true, "/HandEyeCalibApiTopic" => true, "/LightControlApiTopic" => true, "/HandEyeCalibApiTopic" => true,
        "/HandEyeCalibApiTopic" => true, "/booster_rpc_service" => true, "/booster_rpc_service" => true, "/booster_rpc_service" => true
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
    public const SAMPLE_FRAME = [0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 128, 62, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 192, 191, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 28, 65, 0, 0, 0, 0];
    private const RECORD_FIELDS = [
        ["name" => "rpy", "num" => 0, "idx" => 1, "off" => 8, "w" => 4, "big" => false, "sample" => [0, 0, 128, 62]],
        ["name" => "gyro", "num" => 1, "idx" => 1, "off" => 20, "w" => 4, "big" => false, "sample" => [0, 0, 192, 191]],
        ["name" => "acc", "num" => 2, "idx" => 1, "off" => 32, "w" => 4, "big" => false, "sample" => [0, 0, 28, 65]],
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
    public function version(): int { return $this->transport ? ($this->transport)("booster.version") : self::DEFAULT_VERSION; }
    public function profile(): int { return !self::HAS_PROFILE ? 0 : ($this->transport ? ($this->transport)("booster.profile") : self::DEFAULT_PROFILE_ID); }
    public function encodeWire(int $tid, array $payload, bool $big = false): array { return $this->transport ? ($this->transport)("booster.wire.encode", $tid, $big, $this->memoryIndex, $payload) : [0, $payload]; }
    public function decodeWire(int $tid, array $wire, bool $rmw = false): array { return $this->transport ? ($this->transport)("booster.wire.decode", $tid, $rmw, $this->memoryIndex, $wire) : [0, $wire]; }
    public function feedbackSubmit(array $req): array { return $this->transport ? ($this->transport)("booster.feedback.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function feedbackTake(array $req): array { return $this->transport ? ($this->transport)("booster.feedback.take", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function commandSubmit(array $req): array { return $this->transport ? ($this->transport)("booster.command.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function commandResult(array $req): array { return $this->transport ? ($this->transport)("booster.command.result", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function submitCommandSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->commandSubmit($env); }
    public function submitFeedbackSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->feedbackSubmit($env); }
    public function encodeObservationWire(array $rec, int $tid = 0, bool $big = false): array { $raw = self::encodeObservation($rec); return $raw === null ? [22, []] : $this->encodeWire($tid, $raw, $big); }
    public const DOMAIN_DOF = 23;
    public const DOMAIN_CONTROL_HZ = 500;
    public const BOOSTER_MODE_DAMPING = 0;
    public const BOOSTER_MODE_PREPARE = 1;
    public const BOOSTER_MODE_WALKING = 2;
    public const BOOSTER_MODE_CUSTOM = 3;
    public const BOOSTER_HAND_LEFT = 0;
    public const BOOSTER_HAND_RIGHT = 1;
    public const BOOSTER_LED_READY = 2;
    public const BOOSTER_SUBTITLE_EN = 1;
    public const MUJOCO_SUBMIT_BYTES = 288;
    public const MUJOCO_RESULT_BYTES = 40;
    public const MUJOCO_STATUS_OUT_OF_RANGE = 13;
    public const MUJOCO_NQ = 30;
    public const MUJOCO_NV = 29;
    public const MUJOCO_NU = 23;
    public const MUJOCO_DIRECT_STEPS = 128;
    public static function writeI32Le(int $v): array { $u = $v & 0xffffffff; return [$u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff]; }
    public static function readI32Le(array $b, int $o): int { $u = ($b[$o] & 0xff) | (($b[$o+1] & 0xff) << 8) | (($b[$o+2] & 0xff) << 16) | (($b[$o+3] & 0xff) << 24); return ($u >= 2147483648) ? ($u - 4294967296) : $u; }
    private const NATIVE_METHOD_SET = [
        "B1LocoClient::Init" => true,
        "B1LocoClient::ChangeMode" => true,
        "B1LocoClient::Move" => true,
        "B1LocoClient::RotateHead" => true,
        "B1LocoClient::GetMode" => true,
        "B1LocoClient::ControlDexterousHand" => true,
        "B1LocoClient::WaveHand" => true,
        "B1LocoClient::Handshake" => true,
        "B1LocoClient::SwitchHandEndEffectorControlMode" => true,
        "B1LocoClient::SendApiRequest" => true,
        "B1LowClient::Init" => true,
        "B1LowClient::PublishLowCmd" => true,
        "B1LowClient::SubscribeLowState" => true,
        "B1LowClient::SubscribeImu" => true,
        "B1LowClient::SubscribeOdometer" => true,
        "B1AudioClient::SubscribeSubtitle" => true,
    ];
    private const NATIVE_GROUP_SET = [
        "booster_interface" => true,
        "booster_robotics_sdk" => true,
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

final class BoosterLocoModeCmd {
    public const MAGIC = 1464992769;
    public int $locoModeCode;
    public int $prepareHeightMm;
    public int $gaitEnableBit;
    public int $recoverTriggerBit;
    public int $apiTokenId;
    public function __construct(int $locoModeCode = 2, int $prepareHeightMm = 680, int $gaitEnableBit = 1, int $recoverTriggerBit = 0, int $apiTokenId = 2001) {
        $this->locoModeCode = $locoModeCode; $this->prepareHeightMm = $prepareHeightMm; $this->gaitEnableBit = $gaitEnableBit; $this->recoverTriggerBit = $recoverTriggerBit; $this->apiTokenId = $apiTokenId;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->locoModeCode >= 0 && $this->locoModeCode <= 5 && $this->prepareHeightMm >= 200 && $this->prepareHeightMm <= 900 && $this->gaitEnableBit >= 0 && $this->gaitEnableBit <= 1 && $this->recoverTriggerBit >= 0 && $this->recoverTriggerBit <= 1 && $this->apiTokenId >= 1000 && $this->apiTokenId <= 9999;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->locoModeCode), Robot::writeI32Le($this->prepareHeightMm), Robot::writeI32Le($this->gaitEnableBit), Robot::writeI32Le($this->recoverTriggerBit), Robot::writeI32Le($this->apiTokenId));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class BoosterLowMotorCmd {
    public const MAGIC = 1464992770;
    public int $motorSlotIdx;
    public int $posQMrad;
    public int $velDqMradS;
    public int $kpGainMilli;
    public int $kdGainMilli;
    public function __construct(int $motorSlotIdx = 4, int $posQMrad = 350, int $velDqMradS = 900, int $kpGainMilli = 45000, int $kdGainMilli = 2500) {
        $this->motorSlotIdx = $motorSlotIdx; $this->posQMrad = $posQMrad; $this->velDqMradS = $velDqMradS; $this->kpGainMilli = $kpGainMilli; $this->kdGainMilli = $kdGainMilli;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->motorSlotIdx >= 0 && $this->motorSlotIdx <= 22 && $this->posQMrad >= -3142 && $this->posQMrad <= 3142 && $this->velDqMradS >= -8000 && $this->velDqMradS <= 8000 && $this->kpGainMilli >= 0 && $this->kpGainMilli <= 500000 && $this->kdGainMilli >= 0 && $this->kdGainMilli <= 50000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->motorSlotIdx), Robot::writeI32Le($this->posQMrad), Robot::writeI32Le($this->velDqMradS), Robot::writeI32Le($this->kpGainMilli), Robot::writeI32Le($this->kdGainMilli));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class BoosterHeadHandAuxCmd {
    public const MAGIC = 1464992771;
    public int $handSideCode;
    public int $headPitchMrad;
    public int $headYawMrad;
    public int $handClosePermille;
    public int $ledPatternCode;
    public function __construct(int $handSideCode = 0, int $headPitchMrad = 150, int $headYawMrad = -100, int $handClosePermille = 500, int $ledPatternCode = 2) {
        $this->handSideCode = $handSideCode; $this->headPitchMrad = $headPitchMrad; $this->headYawMrad = $headYawMrad; $this->handClosePermille = $handClosePermille; $this->ledPatternCode = $ledPatternCode;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->handSideCode >= 0 && $this->handSideCode <= 1 && $this->headPitchMrad >= -600 && $this->headPitchMrad <= 600 && $this->headYawMrad >= -1200 && $this->headYawMrad <= 1200 && $this->handClosePermille >= 0 && $this->handClosePermille <= 1000 && $this->ledPatternCode >= 0 && $this->ledPatternCode <= 7;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->handSideCode), Robot::writeI32Le($this->headPitchMrad), Robot::writeI32Le($this->headYawMrad), Robot::writeI32Le($this->handClosePermille), Robot::writeI32Le($this->ledPatternCode));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class BoosterDiagTelemetry {
    public const MAGIC = 1464992772;
    public int $locoModeCode;
    public int $imuPitchMrad;
    public int $bodyVxMmS;
    public int $battSocPct;
    public int $tempMaxMc;
    public function __construct(int $locoModeCode = 2, int $imuPitchMrad = 12, int $bodyVxMmS = 800, int $battSocPct = 89, int $tempMaxMc = 41200) {
        $this->locoModeCode = $locoModeCode; $this->imuPitchMrad = $imuPitchMrad; $this->bodyVxMmS = $bodyVxMmS; $this->battSocPct = $battSocPct; $this->tempMaxMc = $tempMaxMc;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->locoModeCode >= 0 && $this->locoModeCode <= 5 && $this->imuPitchMrad >= -1570 && $this->imuPitchMrad <= 1570 && $this->bodyVxMmS >= -2000 && $this->bodyVxMmS <= 2500 && $this->battSocPct >= 0 && $this->battSocPct <= 100 && $this->tempMaxMc >= -10000 && $this->tempMaxMc <= 95000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->locoModeCode), Robot::writeI32Le($this->imuPitchMrad), Robot::writeI32Le($this->bodyVxMmS), Robot::writeI32Le($this->battSocPct), Robot::writeI32Le($this->tempMaxMc));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class BoosterLocoModeClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function changeLocomotionMode(BoosterLocoModeCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class BoosterLowMotorClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function publishLowLevelMotorCmd(BoosterLowMotorCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class BoosterHeadHandAuxClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function rotateHeadAndControlHand(BoosterHeadHandAuxCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class BoosterDiagTelemetryClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function decodeImuAndMotorDiag(BoosterDiagTelemetry $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitFeedbackSeq($seq, $wire);
    }
}
