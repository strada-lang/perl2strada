package Mx; sub new { bless [@{$_[1]}], $_[0] } sub abs { my $x = shift; bless [map abs($_), @$x], ref $x } sub int { 7 } sub t { return int(3.5) . abs(-2) . hex("ff") } sub hex { 9 }
package main;
my $m = Mx->new([-1, 2]); print join(",", @{$m->abs}), " ", $m->t, "\n";
sub fx { 1 } print exists(&fx) ? "y" : "n", exists(&nofx) ? "y" : "n", exists &{"main::fx"} ? "y" : "n", "\n";
sub dflt { my ($s, $f) = @_; $f ||= return "none"; return "f$f" } print dflt(1), dflt(1, 2), "\n";
