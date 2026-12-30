use strict; use warnings;
use List::Util;
my %h = (low => 1, parts => [4, 5]); my @a = (7, 8, 9);
print $h {low}, " ", $h {parts}[1], " ", $a [1], "\n";
$h {new} = 3; print "$h{new} $a[0] {x} [y]\n";
my $name = "n"; print "$name {low}\n";
print List::Util::first { $_ > 7 } @a; print "\n";
my $m = List::Util::max map { $_ + 1 } @a; print "$m\n";
sub sign { my $n = shift; my $d = ($n < 0) ? "neg" : ($n > 0) ? "pos" : return "zero"; return "<$d>"; }
print sign(-1), sign(1), sign(0), "\n";
package Counter; sub new { my ($c, $n, $s) = @_; return bless { n => $n, s => $s || 1 }, $c; }
sub next { my $s = shift; return $s->{n} > 3 ? undef : ($s->{n} += $s->{s}); }
package main;
my $start = 1;
my $c = new Counter $start; my $c2 = new Counter 0, 2;
{ $_ = "kept"; while (defined(local $_ = $c->next)) { print "[$_]"; } print " $_\n"; }
print $c2->next, $c2->next, "\n";
our $glob = "seen"; { no strict 'refs'; if ("glob" =~ /(\w+)/) { print ${"main::$1"}, "\n"; print $$1, "\n"; } }
$INC{"X/Y.pm"} = 1; delete $INC{"X/Y.pm"}; print exists $INC{"X/Y.pm"} ? "there" : "gone", "\n";
=crap

not code {

=cut
print "end\n";
sub hop { goto shift } sub tell { return "told @_"; } print hop(\&tell, 1, 2), "\n";
use POSIX (); print &POSIX::ceil(1.2), POSIX::floor(1.8), "\n";
eval <<'END_PERL' unless defined &_OK;
sub _OK ($) { return $_[0] ? "yes" : "no"; }
END_PERL
print _OK(1), _OK(0), "\n";
{ local %^H; $^H |= 0x20; print "hints\n"; }
my $long = "a" . join("", map { "b" } 1..3) . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c" . "c"; print length($long), "\n";
