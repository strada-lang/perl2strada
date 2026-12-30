# numbers in string escapes
use strict; use warnings;
sub v { return join(" ", map { sprintf("%x", ord($_)) } split(//, $_[0])); }
print v("\0\1\2"), "\n", v("\0\01x\1\0"), "\n", v("a\0\x01b\x{1_00FF}"), "\n", v("\x{ 41 }\x4z"), "\n";
print v("\o{101}\cA\c[\101\400"), "\n", v("\0" . 3), "\n", v(qq{\1\x{263a}$0} =~ /^(..)/s ? $1 : ""), "\n", '\1\o{1}', "\n";
my $s = "a-b"; $s =~ s/-/\1\0/ if 0; $s =~ s/-/\x{2_0}\0/; print v($s), "\n";
