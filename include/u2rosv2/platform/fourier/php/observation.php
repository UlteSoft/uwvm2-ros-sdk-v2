<?php
declare(strict_types=1);
namespace UwRosV2\Platform;
final class Observation {
    private const LAYOUT = [[8, 1, 0], [4, 1, 2], [8, -1, 0], [8, -1, 0], [8, 3, 0], [8, 3, 0], [8, 4, 0], [8, 1, 0], [8, 1, 0], [8, 3, 0], [8, 3, 0]];
    private const LCM = [0x4a, 0xbe, 0xc5, 0x2f, 0x17, 0xed, 0xd1, 0x1f];
    private static function u32(array $b, int $o, bool $big): float {
        return $big ? ($b[$o]*16777216.0 + $b[$o+1]*65536.0 + $b[$o+2]*256.0 + $b[$o+3]) : ($b[$o] + $b[$o+1]*256.0 + $b[$o+2]*65536.0 + $b[$o+3]*16777216.0);
    }
    private static function validUtf8(array $b, int $start, int $slen, bool $forbidNul): bool {
        $i = 0;
        while ($i < $slen) {
            $c = $b[$start + $i];
            if ($c < 0x80) {
                if ($forbidNul && $c === 0) return false;
                ++$i;
            } elseif ($c >= 0xc2 && $c <= 0xdf) {
                if ($i + 2 > $slen || ($b[$start + $i + 1] & 0xc0) !== 0x80) return false;
                $i += 2;
            } elseif ($c >= 0xe0 && $c <= 0xef) {
                if ($i + 3 > $slen) return false;
                $b1 = $b[$start + $i + 1];
                if (($b1 & 0xc0) !== 0x80 || ($b[$start + $i + 2] & 0xc0) !== 0x80) return false;
                if (($c === 0xe0 && $b1 < 0xa0) || ($c === 0xed && $b1 >= 0xa0)) return false;
                $i += 3;
            } elseif ($c >= 0xf0 && $c <= 0xf4) {
                if ($i + 4 > $slen) return false;
                $b1 = $b[$start + $i + 1];
                if (($b1 & 0xc0) !== 0x80 || ($b[$start + $i + 2] & 0xc0) !== 0x80 || ($b[$start + $i + 3] & 0xc0) !== 0x80) return false;
                if (($c === 0xf0 && $b1 < 0x90) || ($c === 0xf4 && $b1 > 0x8f)) return false;
                $i += 4;
            } else return false;
        }
        return true;
    }
    public static function projectBytes(array $data, int $len, int $fmt, int $wanted, int $index, ?array &$loc = null): ?array {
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
            if ($fw !== 0 && $fw !== 1 && $fw !== 2 && $fw !== 4 && $fw !== 8) return null;
            if ($fr > 0) $count = $fr;
            elseif ($fr === 0) {
                $pad = $cdr ? ((4 - ($off % 4)) % 4) : 0;
                if ($pad + 4 > $blen - $off) return null;
                $off += $pad; $c = self::u32($data, $prefix + $off, $big); $off += 4;
                if ($c > 2147483647.0) return null; $count = (int)$c;
            } elseif ($fr === -1) $count = $saved;
            else {
                if ($fw === 0 || $fr < -32767) return null;
                $stride = (-1 - $fr) * $fw;
                if ($stride <= 0 || ($blen - $off) % $stride !== 0) return null;
                $count = intdiv($blen - $off, $fw);
            }
            if ($fw === 0) {
                for ($s = 0; $s < $count; ++$s) {
                    $pad = $cdr ? ((4 - ($off % 4)) % 4) : 0;
                    if ($pad + 4 > $blen - $off) return null;
                    $off += $pad; $sl = self::u32($data, $prefix + $off, $big); $off += 4;
                    if ($sl > (float)($blen - $off)) return null; $slen = (int)$sl;
                    if ($cdr) {
                        if ($slen === 0 || $data[$prefix + $off + $slen - 1] !== 0 || !self::validUtf8($data, $prefix + $off, $slen - 1, true)) return null;
                    } elseif (!self::validUtf8($data, $prefix + $off, $slen, false)) return null;
                    $off += $slen;
                }
                continue;
            }
            if ($count === 0) continue;
            $pad = $cdr ? (($fw - ($off % $fw)) % $fw) : 0;
            if ($pad > $blen - $off || $count > intdiv($blen - $off - $pad, $fw)) return null;
            $off += $pad; $base = $prefix + $off; $off += $count * $fw;
            if ($fk === 2) { if ($fw !== 4) return null; $sc = self::u32($data, $base, $big); if ($sc > 2147483647.0) return null; $saved = (int)$sc; }
            elseif ($fk === 1) { for ($k = 0; $k < $count * $fw; ++$k) if ($data[$base + $k] > 1) return null; }
            if ($j === $wanted && $index < $count) {
                $found = [];
                $loc = [$base + $index * $fw, $big];
                for ($i = 0; $i < $fw; ++$i) $found[] = $data[$big ? ($base + $index * $fw + $fw - 1 - $i) : ($base + $index * $fw + $i)];
            }
        }
        $left = $blen - $off; $exp = (4 - ($off % 4)) % 4;
        if ($found === null || $left !== $tail || ($tail !== 0 && $tail !== $exp)) return null;
        return $found;
    }
    public const SAMPLE = [74, 190, 197, 47, 23, 237, 209, 31, 0, 0, 0, 1, 0, 0, 0, 6, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 191, 192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 208, 0, 0, 0, 0, 0, 0, 63, 232, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0];
}
