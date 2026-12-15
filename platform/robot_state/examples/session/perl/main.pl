BEGIN { WrosGuest::bootstrap() }
my $rc;
do { $rc = WrosGuest::connect(3985133563, 8192) } while $rc == 11;
die "connect" if $rc;
do { $rc = WrosGuest::poll() } while $rc == 11;
my $ok = !$rc && WrosGuest::size() > 0 && WrosGuest::byte_at(0) == 87 && WrosGuest::read(0,0,0) == 2;
do { $rc = WrosGuest::disconnect() } while $rc == 11;
die "session" unless $ok && !$rc && WrosGuest::size() == 0;
