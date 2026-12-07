use strict;
use warnings;
use Readings;

my @samples = @ARGV ? @ARGV : (18, 21, 27);
printf "samples=%d mean=%.1f\n", scalar @samples, Readings::mean(@samples);
