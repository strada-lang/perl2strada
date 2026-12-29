package main; use strict; use vars qw(@ps %pm $fc $fn);
sub p { my @f = (["a", 1], ["b", 5]); my @s = ([1,2],[3]); my @m = ({x=>1}, {y=>2});
  local (*ps, *pm); local (*fn, *fc);
  *ps = $s[0]; *pm = $m[1];
  (*fn, *fc) = \(@{$f[0]});
  push(@ps, 9); $pm{z} = 3; $fc += 4; print "at $fn : line $fc. @{$s[0]} $ps[1] $#ps ", join(",", sort keys %pm), exists $pm{y} ? "Y" : "N", "\n";
  (*fn, *fc) = \(@{$f[$#f]}); $fc++; print "$fn $f[1][1] $f[0][1]\n"; *ps = $s[$#s]; print scalar(@ps), "\n";
}
p();
sub slurp1 { my $f = shift; open my $fh, "<", $f or die; my $t = do { local $/, <$fh> }; length $t }
sub slurp2 { my $f = shift; my $t = do { local (@ARGV, $/) = $f; <> }; length $t }
my $me = __FILE__; print slurp1($me) == -s $me ? "ok\n" : "no\n", slurp2($me) == -s $me ? "ok\n" : "no\n";
sub ex(&) { my $c = shift; eval { $c->(); 1 } ? "none" : $@ } sub two { print scalar(@_), " $_[0]$_[1]\n" }
two(ex { die "x\n" }, "b");
