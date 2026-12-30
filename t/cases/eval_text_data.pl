use strict; use warnings;
use Data::Dumper; $Data::Dumper::Sortkeys = 1;
for my $t ("12", "1_000", "0x1F", "0b101", "017", "1.5e3", "-4", "2 + 3 * 4", "2 ** 10", "(1 + 2) * 3", "10 - 4 - 3", "'a' . 'b'", "'it\\'s'", "\"tab\\t|\"", "1.50") { my $v = eval $t; print "$t = $v\n"; }
my $d = { list => [1, "two", undef, 3.5], h => { "a b" => 'q\'s', n => -1 }, o => bless({ x => 1 }, "Obj"), s => \"text" };
our $VAR1; my $x = eval Dumper($d);
print ref($x) || "none", " ", join("|", map { defined $_ ? $_ : "undef" } @{ $x->{list} }), " ", $x->{h}{"a b"}, " ", $x->{h}{n}, " ", ref($x->{o}), " ", ${ $x->{s} }, "\n";
my $txt = "[1, 2, { a => 1, 'b' => [ ] }, ]"; my $y = eval $txt; print scalar(@$y), " ", join(",", sort keys %{ $y->[2] }), "\n";
my @l = eval "(1, 2, 3)"; print scalar(@l), "\n"; my $s = eval "(4, 5, 6)"; print "$s\n";
my $re = eval "qr/^a+\$/i"; print "AAA" =~ $re ? "match\n" : "no\n";
my $name = "/b(.)/"; my $q = eval "qr$name"; print "abc" =~ $q ? "$1\n" : "no\n";
my $bad = "/b(/"; my $z = eval "qr$bad"; print defined $z ? "?" : "bad pattern", " ", $@ ? "error" : "none", "\n";
my $v = "1.05"; my $w = eval $v; print $w + 1, "\n";
for my $lt ("(1, 2, 3)", "(4)", "7, 8", "(1 + 1) * 5") { my @r = eval $lt; print scalar(@r), ":", join("|", @r), "\n"; }
