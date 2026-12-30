# file tests as values: 1, "" or undef
my @r = map { defined $_ ? "[$_]" : "undef" } (scalar(-d "/tmp"), scalar(-d "/etc/passwd"), scalar(-e "/nope"), scalar(-f "/tmp"), scalar(-l "/tmp"), scalar(-s "/nope"));
print join(" ", @r), "\n";
my $d = -d "/etc/passwd"; print "d='$d'\n";
print "yes\n" if -d "/tmp" && !-f "/tmp";
print -e "/nope" ? "there" : "not there", "\n";
sub same { return $_[0]; }
print same(same(same("nested"))), "\n";
