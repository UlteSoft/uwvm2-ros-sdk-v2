use strict;
use warnings;
use threads;
use threads::shared;

my $total :shared = 0;
my @shipments = ([3, 4, 5], [8, 10, 12]);
my @workers;
for my $shipment (@shipments) {
    push @workers, threads->create(sub {
        my ($items) = @_;
        my $subtotal = 0;
        for my $amount (@$items) {
            {
                lock($total);
                $total += $amount;
            }
            $subtotal += $amount;
        }
        return $subtotal;
    }, $shipment);
}

my @subtotals = map { $_->join() } @workers;
printf "shipment locked_total=%d subtotal_join=%s\n", $total, join(',', @subtotals);
