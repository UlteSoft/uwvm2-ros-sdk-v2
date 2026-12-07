use strict;
use warnings;

{
    package ScopeGuard;

    sub new {
        my ($class, $events, $label) = @_;
        return bless [$events, $label], $class;
    }

    sub DESTROY {
        my ($self) = @_;
        push @{$self->[0]}, $self->[1];
    }
}

sub quote_price {
    my ($units, $events) = @_;
    my $outer = ScopeGuard->new($events, 'outer');
    my $value = eval {
        my $inner = ScopeGuard->new($events, 'inner');
        die "stock unavailable\n" if $units < 0;
        return $units * 3;
    };
    my $error = $@;
    return $value if $error eq '';
    die $error unless $error eq "stock unavailable\n";
    return 5;
}

my @events;
my $sum = 0;
for my $pair (1 .. 12) {
    $sum += quote_price($pair, \@events) + quote_price(-$pair, \@events);
}
die "wrong prices" unless $sum == 294;
die "scope cleanup order" unless join(',', @events) eq join(',', ('inner', 'outer') x 24);

my $nested = eval {
    my $unused = eval { die "inner failure\n" };
    my $inner_error = $@;
    die "inner exception lost" unless !defined($unused) && $inner_error eq "inner failure\n";
    die "outer failure\n";
};
my $outer_error = $@;
die "outer exception lost" unless !defined($nested) && $outer_error eq "outer failure\n";
my $resumed = eval { 6 * 7 };
die "exception state survived a successful eval" unless $resumed == 42 && $@ eq '';

print "prices=$sum cleanups=", scalar(@events), " resumed=$resumed\n";
