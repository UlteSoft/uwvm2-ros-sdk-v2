<?php
declare(strict_types=1);
namespace UwRosV2\Platform;
require_once __DIR__ . '/observation.php';

final class Robot {
    public const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.nvidia-groot.v1";
    public const DEFAULT_VERSION = 65536;
    public const DEFAULT_PROFILE_ID = 3366076661;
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
        "nvidia_groot.version", "nvidia_groot.profile", "nvidia_groot.wire.decode", "nvidia_groot.wire.encode",
        "nvidia_groot.feedback.submit", "nvidia_groot.feedback.take", "nvidia_groot.command.submit", "nvidia_groot.command.result"
    ];
    public const PROFILES = [
        "PROFILE_GROOT_1_0_0" => 3366076661
    ];
    public const WIRE_TYPES = [
        "WIRE_TYPE_DROID_OBSERVATION_STATE" => 1
    ];
    public const OFFICIAL_CONSTANTS = [
        "CONST_GR00T_EMBODIMENTTAG_GR1" => 1, "CONST_GR00T_EMBODIMENTTAG_OXE_DROID" => 2, "CONST_GR00T_EMBODIMENTTAG_NEW_EMBODIMENT" => 31, "CONST_GR00T_POLICYMETADATA_DEFAULT_HORIZON" => 16,
        "CONST_GR00T_POLICYMETADATA_DENOISING_STEPS_FAST" => 4, "CONST_GR00T_POLICYMETADATA_DROID_OBS_BYTES" => 68, "CONST_GR00T_SAFETYACTIONCLAMP_CLAMP_ACTIVE" => 1, "CONST_GR00T_ACTIONCHUNK_MAX_DOF" => 32,
        "CONST_GR00T_EMBODIMENTTAG_B1K_HUMANOID" => 24, "CONST_GR00T_EMBODIMENTTAG_UNITREE_G1" => 28, "CONST_GR00T_ACTIONCHUNK_DEFAULT_CHUNK_STEPS" => 16, "CONST_GR00T_POLICYMETADATA_INFERENCE_HZ" => 50,
        "CONST_GR00T_SAFETYACTIONCLAMP_CLAMP_NONE" => 0
    ];
    public const OFFICIAL_RECORDS = [
        "DROID observation.state", "gr00t/ObservationBatch", "gr00t/ActionChunk", "gr00t/PolicyMetadata",
        "gr00t/EmbodimentTag", "gr00t/VideoFrameToken", "gr00t/LanguageInstruction", "gr00t/ProprioState32",
        "gr00t/ActionHorizon16", "gr00t/SafetyActionClamp", "gr00t/GetActionRequest", "gr00t/GetActionResponse",
        "gr00t/EmbodimentStats", "gr00t/ModalityConfig", "gr00t/JointStateFrame", "gr00t/DenoisingSchedule",
        "gr00t/ResetPolicyRequest", "gr00t/ResetPolicyResponse"
    ];
    public const ROUTES = [
        "/nvidia_groot/read", "/nvidia_groot/publish", "/nvidia_groot/call"
    ];
    public const RT_OPERATIONS = [
    ];
    public const ROUTE_ROLES = [
        "/nvidia_groot/read" => 'feedback',
        "/nvidia_groot/publish" => 'command',
        "/nvidia_groot/call" => 'command',
    ];
    private const OFFICIAL_RECORD_SET = [
        "DROID observation.state" => true, "gr00t/ObservationBatch" => true, "gr00t/ActionChunk" => true, "gr00t/PolicyMetadata" => true,
        "gr00t/EmbodimentTag" => true, "gr00t/VideoFrameToken" => true, "gr00t/LanguageInstruction" => true, "gr00t/ProprioState32" => true,
        "gr00t/ActionHorizon16" => true, "gr00t/SafetyActionClamp" => true, "gr00t/GetActionRequest" => true, "gr00t/GetActionResponse" => true,
        "gr00t/EmbodimentStats" => true, "gr00t/ModalityConfig" => true, "gr00t/JointStateFrame" => true, "gr00t/DenoisingSchedule" => true,
        "gr00t/ResetPolicyRequest" => true, "gr00t/ResetPolicyResponse" => true
    ];
    private const ROUTE_SET = [
        "/nvidia_groot/read" => true, "/nvidia_groot/publish" => true, "/nvidia_groot/call" => true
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
    public const SAMPLE_FRAME = [0, 0, 0, 0, 0, 0, 0, 62, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 64, 63, 0, 0, 0, 0, 0, 0, 128, 190, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0];
    private const RECORD_FIELDS = [
        ["name" => "eef_9d", "num" => 0, "idx" => 1, "off" => 4, "w" => 4, "big" => false, "sample" => [0, 0, 0, 62]],
        ["name" => "gripper_position", "num" => 1, "idx" => 0, "off" => 36, "w" => 4, "big" => false, "sample" => [0, 0, 64, 63]],
        ["name" => "joint_position", "num" => 2, "idx" => 1, "off" => 44, "w" => 4, "big" => false, "sample" => [0, 0, 128, 190]],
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
    public function version(): int { return $this->transport ? ($this->transport)("nvidia_groot.version") : self::DEFAULT_VERSION; }
    public function profile(): int { return !self::HAS_PROFILE ? 0 : ($this->transport ? ($this->transport)("nvidia_groot.profile") : self::DEFAULT_PROFILE_ID); }
    public function encodeWire(int $tid, array $payload, bool $big = false): array { return $this->transport ? ($this->transport)("nvidia_groot.wire.encode", $tid, $big, $this->memoryIndex, $payload) : [0, $payload]; }
    public function decodeWire(int $tid, array $wire, bool $rmw = false): array { return $this->transport ? ($this->transport)("nvidia_groot.wire.decode", $tid, $rmw, $this->memoryIndex, $wire) : [0, $wire]; }
    public function feedbackSubmit(array $req): array { return $this->transport ? ($this->transport)("nvidia_groot.feedback.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function feedbackTake(array $req): array { return $this->transport ? ($this->transport)("nvidia_groot.feedback.take", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function commandSubmit(array $req): array { return $this->transport ? ($this->transport)("nvidia_groot.command.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function commandResult(array $req): array { return $this->transport ? ($this->transport)("nvidia_groot.command.result", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function submitCommandSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->commandSubmit($env); }
    public function submitFeedbackSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->feedbackSubmit($env); }
    public function encodeObservationWire(array $rec, int $tid = 0, bool $big = false): array { $raw = self::encodeObservation($rec); return $raw === null ? [22, []] : $this->encodeWire($tid, $raw, $big); }
    public const DOMAIN_DOF = 16;
    public const DOMAIN_CONTROL_HZ = 100;
    public const GROOT_POLICY_IDLE = 0;
    public const GROOT_POLICY_WARMUP = 1;
    public const GROOT_POLICY_INFER = 2;
    public const GROOT_EMBODIMENT_GR1 = 1;
    public const GROOT_EMBODIMENT_FRANKA = 2;
    public const GROOT_DIFFUSION_STEPS_4 = 4;
    public const GROOT_CHUNK_READY = 1;
    public const GROOT_SAFETY_CLAMP_ON = 1;
    public const MUJOCO_SUBMIT_BYTES = 288;
    public const MUJOCO_RESULT_BYTES = 40;
    public const MUJOCO_STATUS_OUT_OF_RANGE = 13;
    public const MUJOCO_NQ = 36;
    public const MUJOCO_NV = 35;
    public const MUJOCO_NU = 29;
    public const MUJOCO_DIRECT_STEPS = 128;
    public static function writeI32Le(int $v): array { $u = $v & 0xffffffff; return [$u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff]; }
    public static function readI32Le(array $b, int $o): int { $u = ($b[$o] & 0xff) | (($b[$o+1] & 0xff) << 8) | (($b[$o+2] & 0xff) << 16) | (($b[$o+3] & 0xff) << 24); return ($u >= 2147483648) ? ($u - 4294967296) : $u; }
    private const NATIVE_METHOD_SET = [
        "Gr00tPolicy::load_from_pretrained" => true,
        "Gr00tPolicy::get_action" => true,
        "Gr00tPolicy::reset" => true,
        "Gr00tPolicy::get_modality_config" => true,
        "RobotInferenceServer::start" => true,
        "RobotInferenceClient::get_action" => true,
        "ObservationEncoder::encode_video" => true,
        "ObservationEncoder::encode_state" => true,
        "ObservationEncoder::encode_language" => true,
        "ActionHead::denoise_step" => true,
        "ActionHead::unnormalize_action" => true,
        "SafetyFilter::clamp_joint_deltas" => true,
        "Gr00tPolicy::eval_action" => true,
        "RobotInferenceClient::ping" => true,
        "RobotInferenceServer::stop" => true,
        "ActionHead::sample_action" => true,
    ];
    private const NATIVE_GROUP_SET = [
        "gr00t.model.policy" => true,
        "gr00t.eval.service" => true,
        "DROID" => true,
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

final class GrootPolicyConfigCmd {
    public const MAGIC = 1464997121;
    public int $policyModeCode;
    public int $embodimentId;
    public int $denoisingSteps;
    public int $actionHorizon;
    public int $safetyClampBit;
    public function __construct(int $policyModeCode = 2, int $embodimentId = 1, int $denoisingSteps = 4, int $actionHorizon = 16, int $safetyClampBit = 1) {
        $this->policyModeCode = $policyModeCode; $this->embodimentId = $embodimentId; $this->denoisingSteps = $denoisingSteps; $this->actionHorizon = $actionHorizon; $this->safetyClampBit = $safetyClampBit;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->policyModeCode >= 0 && $this->policyModeCode <= 3 && $this->embodimentId >= 1 && $this->embodimentId <= 16 && $this->denoisingSteps >= 1 && $this->denoisingSteps <= 16 && $this->actionHorizon >= 1 && $this->actionHorizon <= 32 && $this->safetyClampBit >= 0 && $this->safetyClampBit <= 1;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->policyModeCode), Robot::writeI32Le($this->embodimentId), Robot::writeI32Le($this->denoisingSteps), Robot::writeI32Le($this->actionHorizon), Robot::writeI32Le($this->safetyClampBit));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class GrootActionChunkCmd {
    public const MAGIC = 1464997122;
    public int $horizonStepIdx;
    public int $dofChannelIdx;
    public int $deltaQMrad;
    public int $eefVelMmS;
    public int $confidencePermille;
    public function __construct(int $horizonStepIdx = 0, int $dofChannelIdx = 2, int $deltaQMrad = 85, int $eefVelMmS = 220, int $confidencePermille = 940) {
        $this->horizonStepIdx = $horizonStepIdx; $this->dofChannelIdx = $dofChannelIdx; $this->deltaQMrad = $deltaQMrad; $this->eefVelMmS = $eefVelMmS; $this->confidencePermille = $confidencePermille;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->horizonStepIdx >= 0 && $this->horizonStepIdx <= 15 && $this->dofChannelIdx >= 0 && $this->dofChannelIdx <= 15 && $this->deltaQMrad >= -500 && $this->deltaQMrad <= 500 && $this->eefVelMmS >= -800 && $this->eefVelMmS <= 800 && $this->confidencePermille >= 100 && $this->confidencePermille <= 1000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->horizonStepIdx), Robot::writeI32Le($this->dofChannelIdx), Robot::writeI32Le($this->deltaQMrad), Robot::writeI32Le($this->eefVelMmS), Robot::writeI32Le($this->confidencePermille));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class GrootObservationTokenCmd {
    public const MAGIC = 1464997123;
    public int $cameraRigMask;
    public int $imgWidthPx;
    public int $imgHeightPx;
    public int $proprioDim;
    public int $promptHashId;
    public function __construct(int $cameraRigMask = 3, int $imgWidthPx = 224, int $imgHeightPx = 224, int $proprioDim = 17, int $promptHashId = 4201) {
        $this->cameraRigMask = $cameraRigMask; $this->imgWidthPx = $imgWidthPx; $this->imgHeightPx = $imgHeightPx; $this->proprioDim = $proprioDim; $this->promptHashId = $promptHashId;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->cameraRigMask >= 1 && $this->cameraRigMask <= 15 && $this->imgWidthPx >= 64 && $this->imgWidthPx <= 1280 && $this->imgHeightPx >= 64 && $this->imgHeightPx <= 720 && $this->proprioDim >= 7 && $this->proprioDim <= 64 && $this->promptHashId >= 1 && $this->promptHashId <= 999999;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->cameraRigMask), Robot::writeI32Le($this->imgWidthPx), Robot::writeI32Le($this->imgHeightPx), Robot::writeI32Le($this->proprioDim), Robot::writeI32Le($this->promptHashId));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class GrootInferenceTelemetry {
    public const MAGIC = 1464997124;
    public int $policyStateCode;
    public int $inferLatencyUs;
    public int $activeHorizonLen;
    public int $proprioQMrad;
    public int $clampTriggeredBit;
    public function __construct(int $policyStateCode = 2, int $inferLatencyUs = 14500, int $activeHorizonLen = 16, int $proprioQMrad = 410, int $clampTriggeredBit = 0) {
        $this->policyStateCode = $policyStateCode; $this->inferLatencyUs = $inferLatencyUs; $this->activeHorizonLen = $activeHorizonLen; $this->proprioQMrad = $proprioQMrad; $this->clampTriggeredBit = $clampTriggeredBit;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->policyStateCode >= 0 && $this->policyStateCode <= 3 && $this->inferLatencyUs >= 100 && $this->inferLatencyUs <= 100000 && $this->activeHorizonLen >= 1 && $this->activeHorizonLen <= 32 && $this->proprioQMrad >= -3142 && $this->proprioQMrad <= 3142 && $this->clampTriggeredBit >= 0 && $this->clampTriggeredBit <= 1;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->policyStateCode), Robot::writeI32Le($this->inferLatencyUs), Robot::writeI32Le($this->activeHorizonLen), Robot::writeI32Le($this->proprioQMrad), Robot::writeI32Le($this->clampTriggeredBit));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class GrootPolicyLifecycleClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function loadAndWarmupPolicy(GrootPolicyConfigCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class GrootActionChunkClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function validateAndDispatchActionChunk(GrootActionChunkCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class GrootObservationTokenClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function encodeMultiModalObservation(GrootObservationTokenCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class GrootInferenceTelemetryClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function monitorPolicyLatency(GrootInferenceTelemetry $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitFeedbackSeq($seq, $wire);
    }
}
