use strict; use warnings;
my $s = "abcXdeXf";
(my $t = $s) =~ s/(X)/"[" . length($1) . "]"/ge;
print "$t\n";
$s =~ s/(X|d)/"[" . pos($s) . "]"/ge;
print "$s\n";
sub decamel {
    my $s = shift;
    $s =~ s{([^a-zA-Z]?)([A-Z]*)([A-Z])([a-z]?)}{
        my $fc = pos($s) == 0;
        my ($p0, $p1, $p2, $p3) = ($1, lc $2, lc $3, $4);
        my $t = $p0 || $fc ? $p0 : '_';
        $t .= $p3 ? $p1 ? "${p1}_$p2$p3" : "$p2$p3" : "$p1$p2";
        $t;
    }ge;
    return $s;
}
print join(" ", map { decamel($_) } qw(SomeKeyword HogeMuge yearBBS ClientADClient)), "\n";
$_ = "a1b22"; s/\d+/"<" . pos() . ">"/ge; print "$_\n";
