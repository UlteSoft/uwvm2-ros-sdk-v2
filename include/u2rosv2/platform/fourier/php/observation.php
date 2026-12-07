<?php
declare(strict_types=1);
namespace UwRosV2\Platform;
final class Observation {
    private const LAYOUT = [[8, 1, 0], [4, 1, 2], [8, -1, 0], [8, -1, 0], [8, 3, 0], [8, 3, 0], [8, 4, 0], [8, 1, 0], [8, 1, 0], [8, 3, 0], [8, 3, 0]];
    private const LCM = [0x4a, 0xbe, 0xc5, 0x2f, 0x17, 0xed, 0xd1, 0x1f];
    private static function u32(array $b, int $o, bool $big): float {
        return $big ? ($b[$o]*16777216.0 + $b[$o+1]*65536.0 + $b[$o+2]*256.0 + $b[$o+3]) : ($b[$o] + $b[$o+1]*256.0 + $b[$o+2]*65536.0 + $b[$o+3]*16777216.0);
    }
    public static function projectBytes(array $data, int $len, int $fmt, int $wanted, int $index): ?array {
        if ($index < 0 || $len < 0 || $len > count($data)) return null;
        $cdr = ($fmt === 1) || ($fmt === 3 && $len !== 32);
        $big = ($fmt === 2); $prefix = 0; $tail = 0;
        if ($cdr) {
            if ($len < 4 || $data[0] !== 0 || $data[1] > 1 || $data[2] !== 0 || $data[3] > 3) return null;
            $big = ($data[1] === 0); $prefix = 4; $tail = $data[3];
        } elseif ($fmt === 2) {
            if ($len < 8) return null;
            for ($i = 0; $i < 8; ++$i) if ($data[$i] !== self::LCM[$i]) return null;
            $prefix = 8;
        }
        $blen = $len - $prefix; $off = 0; $saved = 0; $found = null;
        foreach (self::LAYOUT as $j => $f) {
            [$fw, $fr, $fk] = $f; $count = 0;
            if ($fr > 0) $count = $fr;
            elseif ($fr === 0) {
                $pad = $cdr ? ((4 - ($off % 4)) % 4) : 0;
                if ($pad + 4 > $blen - $off) return null;
                $off += $pad; $c = self::u32($data, $prefix + $off, $big); $off += 4;
                if ($c > 2147483647.0) return null; $count = (int)$c;
            } elseif ($fr === -1) $count = $saved;
            else {
                $stride = (-1 - $fr) * $fw;
                if (($blen - $off) % $stride !== 0) return null;
                $count = intdiv($blen - $off, $fw);
            }
            if ($fw === 0) {
                for ($s = 0; $s < $count; ++$s) {
                    $pad = $cdr ? ((4 - ($off % 4)) % 4) : 0;
                    if ($pad + 4 > $blen - $off) return null;
                    $off += $pad; $sl = self::u32($data, $prefix + $off, $big); $off += 4;
                    if ($sl > (float)($blen - $off)) return null; $slen = (int)$sl;
                    if ($cdr && ($slen === 0 || $data[$prefix + $off + $slen - 1] !== 0)) return null;
                    $off += $slen;
                }
                continue;
            }
            if ($count === 0) continue;
            $pad = $cdr ? (($fw - ($off % $fw)) % $fw) : 0;
            if ($pad > $blen - $off || $count > intdiv($blen - $off - $pad, $fw)) return null;
            $off += $pad; $base = $prefix + $off; $off += $count * $fw;
            if ($fk === 2) { $sc = self::u32($data, $base, $big); if ($sc > 2147483647.0) return null; $saved = (int)$sc; }
            elseif ($fk === 1) { for ($k = 0; $k < $count * $fw; ++$k) if ($data[$base + $k] > 1) return null; }
            if ($j === $wanted && $index < $count) {
                $found = [];
                for ($i = 0; $i < $fw; ++$i) $found[] = $data[$big ? ($base + $index * $fw + $fw - 1 - $i) : ($base + $index * $fw + $i)];
            }
        }
        $left = $blen - $off; $exp = (4 - ($off % 4)) % 4;
        if ($found === null || ($left !== 0 && $left !== $tail) || ($tail !== 0 && $tail !== $exp)) return null;
        return $found;
    }
    public const SAMPLE = [74, 190, 197, 47, 23, 237, 209, 31, 0, 0, 0, 1, 0, 0, 0, 6, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 191, 192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 208, 0, 0, 0, 0, 0, 0, 63, 232, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0];
}
