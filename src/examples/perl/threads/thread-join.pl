use strict;
use warnings;
use threads;

my @amounts = (11, 7, 4, 20);
my $worker = threads->create(sub {
    my ($items) = @_;
    my $total = 0;
    $total += $_ for @$items;
    return [scalar(@$items), $total, $items->[1]];
}, \@amounts);
my $result = $worker->join();
printf "shipment item_count=%d total=%d second=%d\n", @$result;
