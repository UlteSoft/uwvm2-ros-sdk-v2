package UwRosV2::PlatformObs;
use strict; use warnings;
my @LAYOUT = ([8, 1, 0], [4, 1, 2], [8, -1, 0], [8, -1, 0], [8, 3, 0], [8, 3, 0], [8, 4, 0], [8, 1, 0], [8, 1, 0], [8, 3, 0], [8, 3, 0]);
my @LCM = (0x4a, 0xbe, 0xc5, 0x2f, 0x17, 0xed, 0xd1, 0x1f);
sub _u32 { my ($b, $o, $big) = @_; return $big ? ($b->[$o]*16777216 + $b->[$o+1]*65536 + $b->[$o+2]*256 + $b->[$o+3]) : ($b->[$o] + $b->[$o+1]*256 + $b->[$o+2]*65536 + $b->[$o+3]*16777216); }
sub _valid_utf8 {
    my ($d, $start, $slen, $forbid_nul) = @_;
    my $i = 0;
    while ($i < $slen) {
        my $c = $d->[$start + $i];
        if ($c < 0x80) {
            return 0 if $forbid_nul && $c == 0;
            $i += 1;
        } elsif ($c >= 0xc2 && $c <= 0xdf) {
            return 0 if $i + 2 > $slen || ($d->[$start + $i + 1] & 0xc0) != 0x80;
            $i += 2;
        } elsif ($c >= 0xe0 && $c <= 0xef) {
            return 0 if $i + 3 > $slen;
            my $b1 = $d->[$start + $i + 1];
            return 0 if ($b1 & 0xc0) != 0x80 || ($d->[$start + $i + 2] & 0xc0) != 0x80;
            return 0 if ($c == 0xe0 && $b1 < 0xa0) || ($c == 0xed && $b1 >= 0xa0);
            $i += 3;
        } elsif ($c >= 0xf0 && $c <= 0xf4) {
            return 0 if $i + 4 > $slen;
            my $b1 = $d->[$start + $i + 1];
            return 0 if ($b1 & 0xc0) != 0x80 || ($d->[$start + $i + 2] & 0xc0) != 0x80 || ($d->[$start + $i + 3] & 0xc0) != 0x80;
            return 0 if ($c == 0xf0 && $b1 < 0x90) || ($c == 0xf4 && $b1 > 0x8f);
            $i += 4;
        } else { return 0; }
    }
    return 1;
}
sub project_bytes {
    my ($data, $len, $fmt, $wanted, $index) = @_;
    return undef if ref($data) ne 'ARRAY' || $index < 0 || $len < 0 || $len > scalar(@$data);
    my $cdr = ($fmt == 1) || ($fmt == 3 && $len != 32);
    my $big = ($fmt == 2); my ($prefix, $tail) = (0, 0);
    if ($cdr) {
        return undef if $len < 4 || $data->[0] != 0 || $data->[1] > 1 || $data->[2] != 0 || $data->[3] > 3;
        $big = ($data->[1] == 0); $prefix = 4; $tail = $data->[3];
    } elsif ($fmt == 2) {
        return undef if $len < 8;
        for my $i (0..7) { return undef if $data->[$i] != $LCM[$i]; }
        $prefix = 8;
    }
    my $blen = $len - $prefix; my ($off, $saved, $found) = (0, 0, undef);
    for my $j (0 .. $#LAYOUT) {
        my ($fw, $fr, $fk) = @{$LAYOUT[$j]}; my $count = 0;
        return undef if $fw != 0 && $fw != 1 && $fw != 2 && $fw != 4 && $fw != 8;
        if ($fr > 0) { $count = $fr; }
        elsif ($fr == 0) {
            my $pad = $cdr ? ((4 - ($off % 4)) % 4) : 0;
            return undef if $pad + 4 > $blen - $off;
            $off += $pad; $count = _u32($data, $prefix + $off, $big); $off += 4;
            return undef if $count > 0x7fffffff;
        } elsif ($fr == -1) { $count = $saved; }
        else {
            return undef if $fw == 0 || $fr < -32767;
            my $stride = (-1 - $fr) * $fw;
            return undef if $stride <= 0 || ($blen - $off) % $stride != 0;
            $count = int(($blen - $off) / $fw);
        }
        if ($fw == 0) {
            for (1 .. $count) {
                my $pad = $cdr ? ((4 - ($off % 4)) % 4) : 0;
                return undef if $pad + 4 > $blen - $off;
                $off += $pad; my $slen = _u32($data, $prefix + $off, $big); $off += 4;
                return undef if $slen > $blen - $off;
                if ($cdr) {
                    return undef if $slen == 0 || $data->[$prefix + $off + $slen - 1] != 0 || !_valid_utf8($data, $prefix + $off, $slen - 1, 1);
                } elsif (!_valid_utf8($data, $prefix + $off, $slen, 0)) { return undef; }
                $off += $slen;
            }
            next;
        }
        next if $count == 0;
        my $pad = $cdr ? (($fw - ($off % $fw)) % $fw) : 0;
        return undef if $pad > $blen - $off || $count > int(($blen - $off - $pad) / $fw);
        $off += $pad; my $base = $prefix + $off; $off += $count * $fw;
        if ($fk == 2) { return undef if $fw != 4; $saved = _u32($data, $base, $big); return undef if $saved > 0x7fffffff; }
        elsif ($fk == 1) { for my $k (0 .. $count * $fw - 1) { return undef if $data->[$base + $k] > 1; } }
        if ($j == $wanted && $index < $count) {
            my @slice = map { $data->[$big ? ($base + $index * $fw + $fw - 1 - $_) : ($base + $index * $fw + $_)] } (0 .. $fw - 1);
            $found = \@slice;
            @{$_[5]} = ($base + $index * $fw, $big) if defined $_[5];
        }
    }
    my $left = $blen - $off; my $exp = (4 - ($off % 4)) % 4;
    return undef if !defined($found) || $left != $tail || ($tail != 0 && $tail != $exp);
    return $found;
}
our @SAMPLE = (74, 190, 197, 47, 23, 237, 209, 31, 0, 0, 0, 1, 0, 0, 0, 6, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 191, 192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 208, 0, 0, 0, 0, 0, 0, 63, 232, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
1;
