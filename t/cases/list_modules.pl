use strict; use warnings;
use FindBin; use lib "$FindBin::Bin/lib";
use List::AllUtils qw(first sum natatime);
use List::SomeUtils 0.50 qw(first_index);
print first { $_ > 2 } (1, 3, 5); print "\n";
print sum(1, 2, 3), "\n";
my $it = natatime 2, 1 .. 5; while (my @v = $it->()) { print "@v;"; } print "\n";
print first_index { $_ eq "c" } qw(a b c d); print "\n";
