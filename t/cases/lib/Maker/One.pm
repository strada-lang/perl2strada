package Maker::One;
use strict; use warnings;
my %cache = (x => "One");
Maker::register(lc("One"), $cache{x});
%cache = ();
1;
