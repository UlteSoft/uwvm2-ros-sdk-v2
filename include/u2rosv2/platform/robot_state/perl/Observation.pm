package WrosRobotState;

use strict;
use warnings;
use B ();

my $MAX_PACKET_BYTES = 15380;
my $WDO1_PROFILE     = 3556486060;
my $WDO1_SIZE        = 872;

my @WDO1_FIELDS = (
    [ 'base_translation',        3 ],
    [ 'base_orientation',        4 ],
    [ 'base_linear_velocity',    3 ],
    [ 'base_angular_velocity',   3 ],
    [ 'imu_orientation',         4 ],
    [ 'imu_angular_velocity',    3 ],
    [ 'imu_linear_acceleration', 3 ],
    [ 'imu_magnetic_field',      3 ],
    [ 'motor_position',          20 ],
    [ 'motor_velocity',          20 ],
    [ 'motor_torque',            20 ],
    [ 'joint_position',          10 ],
    [ 'joint_velocity',          10 ],
);

my $UTF8_NO_NUL_RE = qr/\A(?:
    [\x01-\x7F]
  | [\xC2-\xDF][\x80-\xBF]
  | \xE0[\xA0-\xBF][\x80-\xBF]
  | [\xE1-\xEC\xEE\xEF][\x80-\xBF]{2}
  | \xED[\x80-\x9F][\x80-\xBF]
  | \xF0[\x90-\xBF][\x80-\xBF]{2}
  | [\xF1-\xF3][\x80-\xBF]{3}
  | \xF4[\x80-\x8F][\x80-\xBF]{2}
)*\z/x;

my $_u64_to_decimal = sub {
    my ($raw8) = @_;
    my @bs = unpack('C8', $raw8);
    my ($a0, $a1, $a2, $a3) = (0, 0, 0, 0);
    for (my $i = 7; $i >= 0; $i--) {
        my $t = $a0 * 256 + $bs[$i];
        $a0 = $t % 1000000;
        my $c = ($t - $a0) / 1000000;
        $t  = $a1 * 256 + $c;
        $a1 = $t % 1000000;
        $c  = ($t - $a1) / 1000000;
        $t  = $a2 * 256 + $c;
        $a2 = $t % 1000000;
        $a3 = $a3 * 256 + (($t - $a2) / 1000000);
    }
    if ($a3 > 0) {
        return sprintf('%d%06d%06d%06d', $a3, $a2, $a1, $a0);
    }
    if ($a2 > 0) {
        return sprintf('%d%06d%06d', $a2, $a1, $a0);
    }
    if ($a1 > 0) {
        return sprintf('%d%06d', $a1, $a0);
    }
    return sprintf('%d', $a0);
};

my $_read_floats = sub {
    my ($bytes_ref, $off, $count) = @_;
    my @out;
    for (my $i = 0; $i < $count; $i++) {
        my $hi16 = unpack('v', substr($$bytes_ref, $off + 6, 2));
        return undef if ($hi16 & 0x7ff0) == 0x7ff0;
        push @out, unpack('d<', substr($$bytes_ref, $off, 8));
        $off += 8;
    }
    return \@out;
};

# BEGIN registered profiles
my %profile_magic = (
    11657121 => 'WRS1',
    27947538 => 'WRS1',
    188735780 => 'WRS1',
    232052321 => 'WRS1',
    244422447 => 'WRS1',
    445272595 => 'WRS1',
    448388385 => 'WRS1',
    477655819 => 'WRS1',
    637135452 => 'WRS1',
    659928178 => 'WRS1',
    668058368 => 'WRS1',
    789176167 => 'WRS1',
    955218943 => 'WRS1',
    1004269330 => 'WRS1',
    1021567774 => 'WRS1',
    1092700045 => 'WRS1',
    1178636763 => 'WRS1',
    1191587145 => 'WRS1',
    1213889200 => 'WRS1',
    1265040993 => 'WRS1',
    1292898139 => 'WRS1',
    1347319495 => 'WRS1',
    1460301915 => 'WRS1',
    1498712297 => 'WRS1',
    1599367481 => 'WRJ1',
    1638869661 => 'WRS1',
    1679239623 => 'WRS1',
    1716719503 => 'WRS1',
    1935638617 => 'WRS1',
    1979200439 => 'WRS1',
    2018360458 => 'WRS1',
    2023009382 => 'WRS1',
    2090083898 => 'WRS1',
    2090993658 => 'WRS1',
    2162894087 => 'WRS1',
    2174055388 => 'WRJ1',
    2342538221 => 'WRS1',
    2401899530 => 'WRS1',
    2402140300 => 'WRS1',
    2500175152 => 'WRS1',
    2537670725 => 'WRS1',
    2597342363 => 'WRS1',
    2598258370 => 'WRS1',
    2650875768 => 'WRS1',
    2712505726 => 'WRS1',
    2802919495 => 'WRS1',
    2814032727 => 'WRS1',
    2826831334 => 'WRS1',
    2927879605 => 'WRS1',
    2930776338 => 'WRS1',
    2982726094 => 'WRS1',
    3076383894 => 'WRS1',
    3095683715 => 'WRS1',
    3152253907 => 'WRS1',
    3180640539 => 'WRS1',
    3233407244 => 'WRS1',
    3285079776 => 'WRS1',
    3300575982 => 'WRS1',
    3329013418 => 'WRS1',
    3353640779 => 'WRS1',
    3368375111 => 'WRS1',
    3450802936 => 'WRS1',
    3556486060 => 'WDO1',
    3690860177 => 'WRS1',
    3746373025 => 'WRS1',
    3753413759 => 'WRS1',
    3767258524 => 'WRS1',
    3805699709 => 'WRS1',
    3813672514 => 'WRS1',
    3859655637 => 'WRS1',
    3985133563 => 'WRJ1',
    3998976461 => 'WRS1',
    4014886885 => 'WRS1',
    4051599970 => 'WRS1',
    4076195772 => 'WRS1',
    4089617744 => 'WRS1',
    4130730895 => 'WRS1',
    4174078940 => 'WRS1',
    4284136345 => 'WRS1',
    4291098014 => 'WRJ1',
);
# END registered profiles

sub decode_state {
    return undef if @_ != 2;
    my ($bytes, $expected_profile_id) = @_;

    return undef
        if !defined($bytes)
        || ref($bytes) ne ''
        || ref(\$bytes) ne 'SCALAR'
        || !utf8::downgrade($bytes, 1);

    return undef
        if !defined($expected_profile_id)
        || ref($expected_profile_id) ne ''
        || ref(\$expected_profile_id) ne 'SCALAR';

    {
        no warnings;
        return undef
            if defined(&builtin::is_bool) && builtin::is_bool($expected_profile_id);
    }

    my $sv_flags = B::svref_2object(\$expected_profile_id)->FLAGS;
    return undef if !($sv_flags & B::SVf_IOK);
    return undef
        if $expected_profile_id !~ /\A[1-9][0-9]*\z/
        || $expected_profile_id < 1
        || $expected_profile_id > 4294967295;

    my $profile = $expected_profile_id + 0;
    my $len     = length($bytes);
    return undef if $len < 20 || $len > $MAX_PACKET_BYTES;

    my ($magic, $key) = unpack('a4V', substr($bytes, 0, 8));
    return undef if $key != $profile || !exists($profile_magic{$key}) || $profile_magic{$key} ne $magic;

    if ($magic eq 'WRS1') {
        my ($count, $flags) = unpack('vv', substr($bytes, 16, 4));
        return undef if $count < 1 || $count > 128 || $flags > 3;

        my $has_vel = ($flags & 1) != 0;
        my $has_eff = ($flags & 2) != 0;
        my $width   = 8 * (1 + ($has_vel ? 1 : 0) + ($has_eff ? 1 : 0));

        my (@name, @position, @velocity, @effort);
        my $prev;
        my $off = 20;

        for (my $i = 0; $i < $count; $i++) {
            return undef if $off >= $len;
            my $n = ord(substr($bytes, $off, 1));
            $off += 1;
            return undef if $n < 1 || $n > 95 || ($len - $off) < ($n + $width);

            my $joint = substr($bytes, $off, $n);
            return undef if $joint !~ /\A[A-Za-z0-9_.\-\/]+\z/;
            return undef if defined($prev) && ($joint cmp $prev) <= 0;
            $prev = $joint;
            push @name, $joint;
            $off += $n;

            return undef if (unpack('v', substr($bytes, $off + 6, 2)) & 0x7ff0) == 0x7ff0;
            push @position, unpack('d<', substr($bytes, $off, 8));
            $off += 8;

            if ($has_vel) {
                return undef if (unpack('v', substr($bytes, $off + 6, 2)) & 0x7ff0) == 0x7ff0;
                push @velocity, unpack('d<', substr($bytes, $off, 8));
                $off += 8;
            }
            if ($has_eff) {
                return undef if (unpack('v', substr($bytes, $off + 6, 2)) & 0x7ff0) == 0x7ff0;
                push @effort, unpack('d<', substr($bytes, $off, 8));
                $off += 8;
            }
        }
        return undef if $off != $len;

        return {
            kind     => 'WRS1',
            profile  => $profile,
            stamp_ns => $_u64_to_decimal->(substr($bytes, 8, 8)),
            name     => \@name,
            position => \@position,
            velocity => \@velocity,
            effort   => \@effort,
        };
    }

    if ($magic eq 'WRJ1') {
        return undef if $len < 24;
        my ($sec, $nanosec, $n, $flags, $size, $reserved) =
            unpack('l<Vvvvv', substr($bytes, 8, 16));
        my $at = 24 + $size;

        return undef
            if $nanosec >= 1000000000
            || $n > 128
            || $flags > 7
            || ($n == 0 && $flags != 0)
            || $reserved != 0
            || $size > 255
            || $at > $len;

        my $bits      = ($flags & 1) + (($flags >> 1) & 1) + (($flags >> 2) & 1);
        my $end_names = $len - 8 * $n * $bits;
        return undef if $end_names < $at;

        my $frame_id = substr($bytes, 24, $size);
        return undef if $frame_id !~ $UTF8_NO_NUL_RE;
        utf8::decode($frame_id);

        my @name;
        for (my $i = 0; $i < $n; $i++) {
            return undef if $at >= $end_names;
            my $jlen = ord(substr($bytes, $at, 1));
            return undef if $jlen < 1 || $jlen > 95;
            my $next_at = $at + 1 + $jlen;
            return undef if $next_at > $end_names;

            my $label = substr($bytes, $at + 1, $jlen);
            return undef if $label !~ $UTF8_NO_NUL_RE;
            utf8::decode($label);
            push @name, $label;
            $at = $next_at;
        }
        return undef if $at != $end_names;

        my @channels;
        for my $bit (1, 2, 4) {
            if (($flags & $bit) != 0) {
                my $arr = $_read_floats->(\$bytes, $at, $n);
                return undef if !defined($arr);
                push @channels, $arr;
                $at += 8 * $n;
            }
            else {
                push @channels, [];
            }
        }

        return {
            kind     => 'WRJ1',
            profile  => $profile,
            sec      => $sec + 0,
            nanosec  => $nanosec + 0,
            frame_id => $frame_id,
            name     => \@name,
            position => $channels[0],
            velocity => $channels[1],
            effort   => $channels[2],
        };
    }

    if ($magic eq 'WDO1') {
        return undef if $profile != $WDO1_PROFILE || $len != $WDO1_SIZE;
        my ($err_raw, $battery_charge, $reserved) = unpack('vvV', substr($bytes, 8, 8));
        return undef if $err_raw > 1 || $battery_charge > 100 || $reserved != 0;
        return undef if unpack('v', substr($bytes, 22, 2)) >= 0x7ff0;

        my $time = unpack('d<', substr($bytes, 16, 8));
        my %out  = (
            kind           => 'WDO1',
            profile        => $WDO1_PROFILE + 0,
            time           => $time,
            error          => ($err_raw == 1 ? !!1 : !!0),
            battery_charge => $battery_charge + 0,
        );

        my $off = 24;
        for my $spec (@WDO1_FIELDS) {
            my ($field, $width) = @$spec;
            my $arr = $_read_floats->(\$bytes, $off, $width);
            return undef if !defined($arr);
            $out{$field} = $arr;
            $off += 8 * $width;
        }
        return \%out;
    }

    return undef;
}

1;
