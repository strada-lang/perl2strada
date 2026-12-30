use strict; use warnings;
use Encode qw(decode encode);
my $b = 'été'; my $t = decode('UTF-8', $b);
print length($b), " ", length($t), " ", encode('UTF-8', $t), " ", ($b =~ /[\xc3]/ ? "bytes" : "characters"), "\n";
print "déjà ", length("x$b"), "\n";
