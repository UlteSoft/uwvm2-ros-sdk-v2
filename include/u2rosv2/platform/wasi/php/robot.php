<?php
declare(strict_types=1);
namespace UwRosV2\Platform;
require_once __DIR__ . '/observation.php';

final class Robot {
    public const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.wasi.v1";
    public const DEFAULT_VERSION = 256;
    public const DEFAULT_PROFILE_ID = 127807053;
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
    public const NATIVE_METHOD_COUNT = 18;
    public const OPERATIONS = [
        "wasi.version", "wasi.profile", "wasi.wire.decode", "wasi.wire.encode",
        "wasi.feedback.submit", "wasi.feedback.take", "wasi.command.submit", "wasi.command.result"
    ];
    public const PROFILES = [
        "PROFILE_WASIP1_0_1_0" => 127807053
    ];
    public const WIRE_TYPES = [
        "WIRE_TYPE_WASI_FDSTAT_T" => 1
    ];
    public const OFFICIAL_CONSTANTS = [
        "CONST_WASI_FDSTAT_T_FILETYPE_UNKNOWN" => 0, "CONST_WASI_FDSTAT_T_FILETYPE_BLOCK_DEVICE" => 1, "CONST_WASI_FDSTAT_T_FILETYPE_CHARACTER_DEVICE" => 2, "CONST_WASI_FDSTAT_T_FILETYPE_DIRECTORY" => 3,
        "CONST_WASI_FDSTAT_T_FILETYPE_REGULAR_FILE" => 4, "CONST_WASI_FDSTAT_T_FILETYPE_SOCKET_DGRAM" => 5, "CONST_WASI_FDSTAT_T_FILETYPE_SOCKET_STREAM" => 6, "CONST_WASI_FDSTAT_T_FILETYPE_SYMBOLIC_LINK" => 7,
        "CONST_WASI_FDSTAT_T_FDFLAG_APPEND" => 1, "CONST_WASI_FDSTAT_T_FDFLAG_DSYNC" => 2, "CONST_WASI_FDSTAT_T_FDFLAG_NONBLOCK" => 4, "CONST_WASI_FDSTAT_T_FDFLAG_RSYNC" => 8,
        "CONST_WASI_FDSTAT_T_FDFLAG_SYNC" => 16
    ];
    public const OFFICIAL_RECORDS = [
        "__wasi_fdstat_t", "__wasi_filestat_t", "__wasi_prestat_t", "__wasi_iovec_t",
        "__wasi_ciovec_t", "__wasi_subscription_t", "__wasi_event_t", "__wasi_subscription_clock_t",
        "__wasi_subscription_fd_readwrite_t", "__wasi_dirent_t", "__wasi_fdstat_set_flags_arg", "__wasi_path_open_arg",
        "__wasi_clockid_t", "__wasi_errno_t", "__wasi_rights_t", "__wasi_whence_t",
        "__wasi_prestat_dir_t", "__wasi_exitcode_t"
    ];
    public const ROUTES = [
        "/wasi/read", "/wasi/publish", "/wasi/call"
    ];
    public const RT_OPERATIONS = [
    ];
    public const ROUTE_ROLES = [
        "/wasi/read" => 'feedback',
        "/wasi/publish" => 'command',
        "/wasi/call" => 'command',
    ];
    private const OFFICIAL_RECORD_SET = [
        "__wasi_fdstat_t" => true, "__wasi_filestat_t" => true, "__wasi_prestat_t" => true, "__wasi_iovec_t" => true,
        "__wasi_ciovec_t" => true, "__wasi_subscription_t" => true, "__wasi_event_t" => true, "__wasi_subscription_clock_t" => true,
        "__wasi_subscription_fd_readwrite_t" => true, "__wasi_dirent_t" => true, "__wasi_fdstat_set_flags_arg" => true, "__wasi_path_open_arg" => true,
        "__wasi_clockid_t" => true, "__wasi_errno_t" => true, "__wasi_rights_t" => true, "__wasi_whence_t" => true,
        "__wasi_prestat_dir_t" => true, "__wasi_exitcode_t" => true
    ];
    private const ROUTE_SET = [
        "/wasi/read" => true, "/wasi/publish" => true, "/wasi/call" => true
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
    public const SAMPLE_FRAME = [4, 0, 1, 0, 0, 0, 0, 0, 66, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0];
    private const RECORD_FIELDS = [
        ["name" => "fs_filetype", "num" => 0, "idx" => 0, "off" => 0, "w" => 1, "big" => false, "sample" => [4]],
        ["name" => "fs_flags", "num" => 2, "idx" => 0, "off" => 2, "w" => 2, "big" => false, "sample" => [1, 0]],
        ["name" => "fs_rights_base", "num" => 4, "idx" => 0, "off" => 8, "w" => 8, "big" => false, "sample" => [66, 0, 0, 0, 0, 0, 0, 0]],
        ["name" => "fs_rights_inheriting", "num" => 5, "idx" => 0, "off" => 16, "w" => 8, "big" => false, "sample" => [1, 0, 0, 0, 1, 0, 0, 0]],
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
    public function version(): int { return $this->transport ? ($this->transport)("wasi.version") : self::DEFAULT_VERSION; }
    public function profile(): int { return !self::HAS_PROFILE ? 0 : ($this->transport ? ($this->transport)("wasi.profile") : self::DEFAULT_PROFILE_ID); }
    public function encodeWire(int $tid, array $payload, bool $big = false): array { return $this->transport ? ($this->transport)("wasi.wire.encode", $tid, $big, $this->memoryIndex, $payload) : [0, $payload]; }
    public function decodeWire(int $tid, array $wire, bool $rmw = false): array { return $this->transport ? ($this->transport)("wasi.wire.decode", $tid, $rmw, $this->memoryIndex, $wire) : [0, $wire]; }
    public function feedbackSubmit(array $req): array { return $this->transport ? ($this->transport)("wasi.feedback.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function feedbackTake(array $req): array { return $this->transport ? ($this->transport)("wasi.feedback.take", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function commandSubmit(array $req): array { return $this->transport ? ($this->transport)("wasi.command.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function commandResult(array $req): array { return $this->transport ? ($this->transport)("wasi.command.result", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function submitCommandSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->commandSubmit($env); }
    public function submitFeedbackSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->feedbackSubmit($env); }
    public function encodeObservationWire(array $rec, int $tid = 0, bool $big = false): array { $raw = self::encodeObservation($rec); return $raw === null ? [22, []] : $this->encodeWire($tid, $raw, $big); }
    public const DOMAIN_DOF = 8;
    public const DOMAIN_CONTROL_HZ = 1000;
    public const WASI_RIGHT_FD_READ = 2;
    public const WASI_RIGHT_FD_SEEK = 4;
    public const WASI_RIGHT_FD_WRITE = 64;
    public const WASI_RIGHT_PATH_OPEN = 8192;
    public const WASI_CLOCK_REALTIME = 0;
    public const WASI_CLOCK_MONOTONIC = 1;
    public const WASI_EVENT_CLOCK = 0;
    public const WASI_ERRNO_SUCCESS = 0;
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
        "wasi::args_get" => true,
        "wasi::args_sizes_get" => true,
        "wasi::environ_get" => true,
        "wasi::clock_time_get" => true,
        "wasi::clock_res_get" => true,
        "wasi::fd_close" => true,
        "wasi::fd_fdstat_get" => true,
        "wasi::fd_fdstat_set_flags" => true,
        "wasi::fd_prestat_get" => true,
        "wasi::fd_prestat_dir_name" => true,
        "wasi::fd_read" => true,
        "wasi::fd_readdir" => true,
        "wasi::fd_seek" => true,
        "wasi::fd_write" => true,
        "wasi::path_open" => true,
        "wasi::poll_oneoff" => true,
        "wasi::random_get" => true,
        "wasi::proc_exit" => true,
    ];
    private const NATIVE_GROUP_SET = [
        "wasi_snapshot_preview1" => true,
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

final class WasiRightsModeCmd {
    public const MAGIC = 1465000705;
    public int $fdNum;
    public int $filetypeCode;
    public int $fdflagsMask;
    public int $rightsBaseMask;
    public int $noinheritEnvBit;
    public function __construct(int $fdNum = 3, int $filetypeCode = 3, int $fdflagsMask = 4, int $rightsBaseMask = 8198, int $noinheritEnvBit = 1) {
        $this->fdNum = $fdNum; $this->filetypeCode = $filetypeCode; $this->fdflagsMask = $fdflagsMask; $this->rightsBaseMask = $rightsBaseMask; $this->noinheritEnvBit = $noinheritEnvBit;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->fdNum >= 0 && $this->fdNum <= 1024 && $this->filetypeCode >= 0 && $this->filetypeCode <= 7 && $this->fdflagsMask >= 0 && $this->fdflagsMask <= 31 && $this->rightsBaseMask >= 0 && $this->rightsBaseMask <= 65535 && $this->noinheritEnvBit >= 0 && $this->noinheritEnvBit <= 1;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->fdNum), Robot::writeI32Le($this->filetypeCode), Robot::writeI32Le($this->fdflagsMask), Robot::writeI32Le($this->rightsBaseMask), Robot::writeI32Le($this->noinheritEnvBit));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class WasiFdReadWriteCmd {
    public const MAGIC = 1465000706;
    public int $fdNum;
    public int $ioOpCode;
    public int $iovLenBytes;
    public int $seekWhenceCode;
    public int $seekOffset;
    public function __construct(int $fdNum = 1, int $ioOpCode = 1, int $iovLenBytes = 4096, int $seekWhenceCode = 0, int $seekOffset = 0) {
        $this->fdNum = $fdNum; $this->ioOpCode = $ioOpCode; $this->iovLenBytes = $iovLenBytes; $this->seekWhenceCode = $seekWhenceCode; $this->seekOffset = $seekOffset;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->fdNum >= 0 && $this->fdNum <= 1024 && $this->ioOpCode >= 0 && $this->ioOpCode <= 3 && $this->iovLenBytes >= 0 && $this->iovLenBytes <= 1048576 && $this->seekWhenceCode >= 0 && $this->seekWhenceCode <= 2 && $this->seekOffset >= -1048576 && $this->seekOffset <= 1048576;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->fdNum), Robot::writeI32Le($this->ioOpCode), Robot::writeI32Le($this->iovLenBytes), Robot::writeI32Le($this->seekWhenceCode), Robot::writeI32Le($this->seekOffset));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class WasiClockPollSubCmd {
    public const MAGIC = 1465000707;
    public int $clockId;
    public int $timeoutUs;
    public int $precisionUs;
    public int $absTimeBit;
    public int $subTagId;
    public function __construct(int $clockId = 1, int $timeoutUs = 10000, int $precisionUs = 100, int $absTimeBit = 0, int $subTagId = 42) {
        $this->clockId = $clockId; $this->timeoutUs = $timeoutUs; $this->precisionUs = $precisionUs; $this->absTimeBit = $absTimeBit; $this->subTagId = $subTagId;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->clockId >= 0 && $this->clockId <= 3 && $this->timeoutUs >= 1 && $this->timeoutUs <= 10000000 && $this->precisionUs >= 0 && $this->precisionUs <= 100000 && $this->absTimeBit >= 0 && $this->absTimeBit <= 1 && $this->subTagId >= 1 && $this->subTagId <= 99999;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->clockId), Robot::writeI32Le($this->timeoutUs), Robot::writeI32Le($this->precisionUs), Robot::writeI32Le($this->absTimeBit), Robot::writeI32Le($this->subTagId));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class WasiFdStatTelemetry {
    public const MAGIC = 1465000708;
    public int $fsFiletypeCode;
    public int $fsFlagsMask;
    public int $bytesXferred;
    public int $errnoCode;
    public int $monotonicTicksUs;
    public function __construct(int $fsFiletypeCode = 4, int $fsFlagsMask = 4, int $bytesXferred = 4096, int $errnoCode = 0, int $monotonicTicksUs = 12500) {
        $this->fsFiletypeCode = $fsFiletypeCode; $this->fsFlagsMask = $fsFlagsMask; $this->bytesXferred = $bytesXferred; $this->errnoCode = $errnoCode; $this->monotonicTicksUs = $monotonicTicksUs;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->fsFiletypeCode >= 0 && $this->fsFiletypeCode <= 7 && $this->fsFlagsMask >= 0 && $this->fsFlagsMask <= 31 && $this->bytesXferred >= 0 && $this->bytesXferred <= 10485760 && $this->errnoCode >= 0 && $this->errnoCode <= 76 && $this->monotonicTicksUs >= 0 && $this->monotonicTicksUs <= 10000000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->fsFiletypeCode), Robot::writeI32Le($this->fsFlagsMask), Robot::writeI32Le($this->bytesXferred), Robot::writeI32Le($this->errnoCode), Robot::writeI32Le($this->monotonicTicksUs));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class WasiCapabilityGrantClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function verifyPreopenFdStat(WasiRightsModeCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class WasiDescriptorIoClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function executeBoundedFdIo(WasiFdReadWriteCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class WasiClockPollClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function sampleClockAndPoll(WasiClockPollSubCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class WasiFdStatTelemetryClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function decodeFdStatStruct(WasiFdStatTelemetry $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitFeedbackSeq($seq, $wire);
    }
}
