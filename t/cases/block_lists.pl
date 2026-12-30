# List::MoreUtils with blocks, overloaded <> and @{}, reftype of a file handle, $; in a pattern, qw delimiters
use strict; use warnings; no strict "vars"; no warnings;
use List::MoreUtils qw(apply pairwise reduce_0 slide mesh minmax uniq);
my @l = ("ax", "bx"); my @m = apply { s/x/y/ } @l; print "@m @l\n"; my @a = (1,2); my @b = (3,4); print join(",", pairwise { $a + $b } @a, @b), "\n"; print join(",", mesh @a, @b), "\n";
print join(",", slide { $a . $b } 1 .. 4), "\n"; my $s = List::MoreUtils::reduce_0 { $a + $b } 1, 2, 3; print "$s\n";
use List::MoreUtils qw(firstidx lastidx one onlyidx onlyval part sort_by after_incl);
my @n = (3, 5, 7, 10); my $want = 5;
print join(" ", (firstidx { $_ == $want } @n), (lastidx { $_ > 4 } @n), (List::MoreUtils::first_index { $_ == 7 } @n), (onlyidx { $_ == 10 } @n), (onlyval { $_ < 4 } @n), (one { $_ == 3 } @n) ? "one" : "not one"), "\n";
my @p = part { $_ % 2 } @n; print "@{$p[0]}|@{$p[1]}\n"; print join(" ", (sort_by { -$_ } @n), "|", (after_incl { $_ == 5 } @n)), "\n";
my @o = qw [{ (*]; my @c = qw [} *)]; my @d = qw !{ ( [ /!; print "@o|@c|@d\n";
my %h; $h{"a", "-x"} = 1; print join(",", map { /^(\w)$;(.*)/ ? "$1:$2" : "no" } keys(%h)), "\n"; print "sep\n" if "x$;y" =~ /x\Q$;\Ey/; print "end\n" if "ab" =~ /b$/;
my $txt .= "new"; my $num += 3; my $dflt //= "d"; print "$txt $num $dflt\n";
my @arr = (1, 2, 3); my $r = \@arr; my $hr = { a => 1, b => 2 }; print $$r [1], " ", join(",", @$hr {qw(a b)}), " ", $arr [2], "\n";
print ++ $num, "\n";
use Scalar::Util qw(reftype blessed); use overload;
open(my $fh, "<", $0); print reftype($fh), " ", reftype([]), " ", reftype(\1), " ", reftype(bless({}, "X")), " ", defined(reftype("a")) ? "d" : "u", " ", reftype(sub {1}), "\n";
package It; use overload '<>' => sub { my $s = shift; return $s->{n} < 3 ? $s->{n}++ : undef; }, '@{}' => \&items, 'bool' => sub { 1 }; sub new { return bless({ n => 0 }, shift); } sub items { return [7, 8]; }
package Sub; our @ISA = ("It");
package main;
my $i = Sub->new; while (defined(my $x = <$i>)) { print "x$x"; } print "\n"; my $m = overload::Method($i, '@{}'); print "@{$m->($i)}\n"; print overload::Method($i, '&{}') ? "y" : "n", overload::Method([], '<>') ? "y" : "n", "\n";
