# $f->(local $_ = X), COND and (X, last), print scalar(f()), LIST
sub by(&@) { my $c = shift; my %p; return grep { my $k = $c->(local $_ = $_); !$p{$k}++ } @_; }
sub top(&@) { my $c = shift; my @s = sort { $c->(local $_ = $b) <=> $c->(local $_ = $a) } @_; return wantarray ? @s : $s[0]; }
sub cnt(&@) { my $c = shift; my %n; $n{ $c->(local $_ = $_) }++ for @_; return join ",", map { "$_$n{$_}" } sort keys %n; }
$_ = "keep";
print join(" ", by { length $_ } qw(a bb c dd eee)), " $_\n";
print scalar(top { length $_ } "a", "ccc", "bb"), "\n";
print((scalar top { length $_ } "a", "ccc", "bb"), "\n");
print cnt { { a => 1, b => 2, c => 1 }->{$_} } qw(a b c);
print "\n";
my @R = (3, 2); my ($r, $t) = (7, 0);
while ($r) { $r >= $_ and ($t += $_, $r -= $_, last) for @R, 1; }
print "$t $r\n";
for my $x (1, 2, 3) { $x == 2 and (print("two\n"), next); print "x$x\n"; }
sub take(&\@) { my ($c, $l) = @_; my @r; for (my $i = 0; $i < @$l; $i++) { next unless $c->(local $_ = $l->[$i]); push @r, splice(@$l, $i, 1); $i--; } return @r; }
my @n = (1 .. 6); my @even = take { $_ % 2 == 0 } @n; print "@even @n\n";
sub total(\@;$) { my ($l, $m) = @_; my $s = 0; $s += $_ for @$l; return $s * ($m || 1); } print total(@n), " ", total(@n, 2), "\n";
my $re = "b|c"; for (qw(a b)) { print "$_ no\n" if !/$re/x; print "$_ yes\n" unless not /$re/x; }
