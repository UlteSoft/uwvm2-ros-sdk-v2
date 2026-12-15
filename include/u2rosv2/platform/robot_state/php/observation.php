<?php
declare(strict_types=1);

function wros_decode_state(mixed $bytes = null, mixed $expected_profile_id = null): ?array
{
    if (
        func_num_args() !== 2 ||
        !is_string($bytes) ||
        (!is_int($expected_profile_id) &&
         !(PHP_INT_SIZE === 4 && is_float($expected_profile_id) && $expected_profile_id > PHP_INT_MAX &&
           floor($expected_profile_id) === $expected_profile_id)) ||
        $expected_profile_id < 1 ||
        $expected_profile_id > 0xFFFFFFFF
    ) {
        return null;
    }

    $len = strlen($bytes);
    if ($len < 20 || $len > 15380) {
        return null;
    }

    $magic = substr($bytes, 0, 4);
    // BEGIN registered profiles
    static $profile_magic = [
        '11657121' => 'WRS1',
        '27947538' => 'WRS1',
        '188735780' => 'WRS1',
        '232052321' => 'WRS1',
        '244422447' => 'WRS1',
        '445272595' => 'WRS1',
        '448388385' => 'WRS1',
        '477655819' => 'WRS1',
        '637135452' => 'WRS1',
        '659928178' => 'WRS1',
        '668058368' => 'WRS1',
        '789176167' => 'WRS1',
        '955218943' => 'WRS1',
        '1004269330' => 'WRS1',
        '1021567774' => 'WRS1',
        '1092700045' => 'WRS1',
        '1178636763' => 'WRS1',
        '1191587145' => 'WRS1',
        '1213889200' => 'WRS1',
        '1265040993' => 'WRS1',
        '1292898139' => 'WRS1',
        '1347319495' => 'WRS1',
        '1460301915' => 'WRS1',
        '1498712297' => 'WRS1',
        '1599367481' => 'WRJ1',
        '1638869661' => 'WRS1',
        '1679239623' => 'WRS1',
        '1716719503' => 'WRS1',
        '1935638617' => 'WRS1',
        '1979200439' => 'WRS1',
        '2018360458' => 'WRS1',
        '2023009382' => 'WRS1',
        '2090083898' => 'WRS1',
        '2090993658' => 'WRS1',
        '2162894087' => 'WRS1',
        '2174055388' => 'WRJ1',
        '2342538221' => 'WRS1',
        '2401899530' => 'WRS1',
        '2402140300' => 'WRS1',
        '2500175152' => 'WRS1',
        '2537670725' => 'WRS1',
        '2597342363' => 'WRS1',
        '2598258370' => 'WRS1',
        '2650875768' => 'WRS1',
        '2712505726' => 'WRS1',
        '2802919495' => 'WRS1',
        '2814032727' => 'WRS1',
        '2826831334' => 'WRS1',
        '2927879605' => 'WRS1',
        '2930776338' => 'WRS1',
        '2982726094' => 'WRS1',
        '3076383894' => 'WRS1',
        '3095683715' => 'WRS1',
        '3152253907' => 'WRS1',
        '3180640539' => 'WRS1',
        '3233407244' => 'WRS1',
        '3285079776' => 'WRS1',
        '3300575982' => 'WRS1',
        '3329013418' => 'WRS1',
        '3353640779' => 'WRS1',
        '3368375111' => 'WRS1',
        '3450802936' => 'WRS1',
        '3556486060' => 'WDO1',
        '3690860177' => 'WRS1',
        '3746373025' => 'WRS1',
        '3753413759' => 'WRS1',
        '3767258524' => 'WRS1',
        '3805699709' => 'WRS1',
        '3813672514' => 'WRS1',
        '3859655637' => 'WRS1',
        '3985133563' => 'WRJ1',
        '3998976461' => 'WRS1',
        '4014886885' => 'WRS1',
        '4051599970' => 'WRS1',
        '4076195772' => 'WRS1',
        '4089617744' => 'WRS1',
        '4130730895' => 'WRS1',
        '4174078940' => 'WRS1',
        '4284136345' => 'WRS1',
        '4291098014' => 'WRJ1',
    ];
    // END registered profiles
    $key = unpack('V', $bytes, 4)[1];
    if ($key < 0) {
        $key += 4294967296.0;
    }
    if ($key !== $expected_profile_id || ($profile_magic[(string)$key] ?? null) !== $magic) {
        return null;
    }

    if ($magic === 'WRS1') {
        $hdr = unpack('vcount/vflags', $bytes, 16);
        $count = $hdr['count'];
        $flags = $hdr['flags'];
        if ($count < 1 || $count > 128 || $flags > 3) {
            return null;
        }

        $has_vel = ($flags & 1) !== 0;
        $has_eff = ($flags & 2) !== 0;
        $width = 8 * (1 + ($has_vel ? 1 : 0) + ($has_eff ? 1 : 0));

        $name = [];
        $position = [];
        $velocity = [];
        $effort = [];
        $prev = null;
        $off = 20;

        for ($i = 0; $i < $count; $i++) {
            if ($off >= $len) {
                return null;
            }
            $n = ord($bytes[$off]);
            $off++;
            if ($n < 1 || $n > 95 || ($len - $off) < ($n + $width)) {
                return null;
            }
            $joint = substr($bytes, $off, $n);
            if (preg_match('/\A[A-Za-z0-9_.\-\/]+\z/', $joint) !== 1) {
                return null;
            }
            if ($prev !== null && strcmp($joint, $prev) <= 0) {
                return null;
            }
            $prev = $joint;
            $name[] = $joint;
            $off += $n;

            $pos = unpack('e', $bytes, $off)[1];
            if (!is_finite($pos)) {
                return null;
            }
            $position[] = $pos;
            $off += 8;

            if ($has_vel) {
                $vel = unpack('e', $bytes, $off)[1];
                if (!is_finite($vel)) {
                    return null;
                }
                $velocity[] = $vel;
                $off += 8;
            }
            if ($has_eff) {
                $eff = unpack('e', $bytes, $off)[1];
                if (!is_finite($eff)) {
                    return null;
                }
                $effort[] = $eff;
                $off += 8;
            }
        }
        if ($off !== $len) {
            return null;
        }

        $a0 = 0;
        $a1 = 0;
        $a2 = 0;
        $a3 = 0;
        for ($i = 15; $i >= 8; $i--) {
            $t = $a0 * 256 + ord($bytes[$i]);
            $a0 = $t % 1000000;
            $c = intdiv($t, 1000000);
            $t = $a1 * 256 + $c;
            $a1 = $t % 1000000;
            $c = intdiv($t, 1000000);
            $t = $a2 * 256 + $c;
            $a2 = $t % 1000000;
            $a3 = $a3 * 256 + intdiv($t, 1000000);
        }
        if ($a3 > 0) {
            $stamp_ns = sprintf('%d%06d%06d%06d', $a3, $a2, $a1, $a0);
        } elseif ($a2 > 0) {
            $stamp_ns = sprintf('%d%06d%06d', $a2, $a1, $a0);
        } elseif ($a1 > 0) {
            $stamp_ns = sprintf('%d%06d', $a1, $a0);
        } else {
            $stamp_ns = sprintf('%d', $a0);
        }

        return [
            'kind' => 'WRS1',
            'profile' => $expected_profile_id,
            'stamp_ns' => $stamp_ns,
            'name' => $name,
            'position' => $position,
            'velocity' => $velocity,
            'effort' => $effort,
        ];
    }

    if ($magic === 'WRJ1') {
        if ($len < 24) {
            return null;
        }
        $hdr = unpack('Vsec/Vns/vn/vflags/vsize/vres', $bytes, 8);
        $sec = $hdr['sec'];
        if ($sec >= 0x80000000) {
            $sec -= 0x100000000;
        }
        $nanosec = $hdr['ns'];
        $n = $hdr['n'];
        $flags = $hdr['flags'];
        $size = $hdr['size'];
        $at = 24 + $size;

        if (
            $nanosec < 0 || $nanosec >= 1000000000 ||
            $n > 128 ||
            $flags > 7 ||
            ($n === 0 && $flags !== 0) ||
            $hdr['res'] !== 0 ||
            $size > 255 ||
            $at > $len
        ) {
            return null;
        }

        $bits = ($flags & 1) + (($flags >> 1) & 1) + (($flags >> 2) & 1);
        $end_names = $len - 8 * $n * $bits;
        if ($end_names < $at) {
            return null;
        }

        $utf8_re = '/\A(?:[\x01-\x7F]|[\xC2-\xDF][\x80-\xBF]|\xE0[\xA0-\xBF][\x80-\xBF]'
            . '|[\xE1-\xEC\xEE\xEF][\x80-\xBF]{2}|\xED[\x80-\x9F][\x80-\xBF]'
            . '|\xF0[\x90-\xBF][\x80-\xBF]{2}|[\xF1-\xF3][\x80-\xBF]{3}'
            . '|\xF4[\x80-\x8F][\x80-\xBF]{2})*\z/';

        $frame_id = substr($bytes, 24, $size);
        if (preg_match($utf8_re, $frame_id) !== 1) {
            return null;
        }

        $name = [];
        for ($i = 0; $i < $n; $i++) {
            if ($at >= $end_names) {
                return null;
            }
            $jlen = ord($bytes[$at]);
            if ($jlen < 1 || $jlen > 95) {
                return null;
            }
            $next_at = $at + 1 + $jlen;
            if ($next_at > $end_names) {
                return null;
            }
            $label = substr($bytes, $at + 1, $jlen);
            if (preg_match($utf8_re, $label) !== 1) {
                return null;
            }
            $name[] = $label;
            $at = $next_at;
        }
        if ($at !== $end_names) {
            return null;
        }

        $channels = [];
        foreach ([1, 2, 4] as $bit) {
            $arr = [];
            if (($flags & $bit) !== 0) {
                for ($i = 0; $i < $n; $i++) {
                    $v = unpack('e', $bytes, $at)[1];
                    if (!is_finite($v)) {
                        return null;
                    }
                    $arr[] = $v;
                    $at += 8;
                }
            }
            $channels[] = $arr;
        }

        return [
            'kind' => 'WRJ1',
            'profile' => $expected_profile_id,
            'sec' => $sec,
            'nanosec' => $nanosec,
            'frame_id' => $frame_id,
            'name' => $name,
            'position' => $channels[0],
            'velocity' => $channels[1],
            'effort' => $channels[2],
        ];
    }

    if ($magic === 'WDO1') {
        if ($expected_profile_id !== 3556486060 || $len !== 872) {
            return null;
        }
        $hdr = unpack('verr/vbat/Vres', $bytes, 8);
        if ($hdr['err'] > 1 || $hdr['bat'] > 100 || $hdr['res'] !== 0) {
            return null;
        }
        if (unpack('v', $bytes, 22)[1] >= 0x7ff0) {
            return null;
        }
        $time = unpack('e', $bytes, 16)[1];

        $out = [
            'kind' => 'WDO1',
            'profile' => 3556486060,
            'time' => $time,
            'error' => ($hdr['err'] === 1),
            'battery_charge' => $hdr['bat'],
        ];

        $fields = [
            ['base_translation', 3],
            ['base_orientation', 4],
            ['base_linear_velocity', 3],
            ['base_angular_velocity', 3],
            ['imu_orientation', 4],
            ['imu_angular_velocity', 3],
            ['imu_linear_acceleration', 3],
            ['imu_magnetic_field', 3],
            ['motor_position', 20],
            ['motor_velocity', 20],
            ['motor_torque', 20],
            ['joint_position', 10],
            ['joint_velocity', 10],
        ];

        $off = 24;
        foreach ($fields as [$field, $width]) {
            $arr = [];
            for ($i = 0; $i < $width; $i++) {
                $v = unpack('e', $bytes, $off)[1];
                if (!is_finite($v)) {
                    return null;
                }
                $arr[] = $v;
                $off += 8;
            }
            $out[$field] = $arr;
        }
        return $out;
    }

    return null;
}
