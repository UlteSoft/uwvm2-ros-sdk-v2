package Readings;
use strict;
use warnings;

=head1 NAME

Readings - summarize a series of numerical observations

=head2 mean(@samples)

Return the arithmetic mean of one or more samples.

=cut

sub mean {
    die "at least one sample is required\n" unless @_;
    my $sum = 0;
    $sum += $_ for @_;
    return $sum / @_;
}

1;
