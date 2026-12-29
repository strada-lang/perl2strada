my ($r, $l, %is) = (0, 0); my $n = 7;
for my $d (3, 9) { $n > $d ? $r = $n : $l = $n; }
$r ? $is{a} = 1 : $is{b} = 1;
print "$r $l ", join(",", map { "$_=$is{$_}" } sort keys %is), "\n";
my $q = 0 ? 1 : 0 ? 2 : 3; my %o; my $w = $q ? "a" : "b"; $o{x} = $q == 3 ? $w : $w eq "a" ? 1 : 2; print "$q $w $o{x}\n";
