use strict; use warnings;
my $x = 5;
sub f { &Internals::SvREADONLY(\$x, 0); $x++; &Internals::SvREADONLY(\$x, 0); return $x; }
Internals::SvREADONLY($x, 0);
print f(), "\n";
