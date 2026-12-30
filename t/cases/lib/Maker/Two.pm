package Maker::Two;
use strict; use warnings;
my %cache = (x => "Two");
Maker::register(lc("Two"), $cache{x});
%cache = ();
1;
