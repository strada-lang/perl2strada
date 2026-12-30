#!/usr/bin/perl
use strict;
use warnings;
# print does not use a $\ that is the variable of a loop; $\ tells its value
sub show { return defined $\ ? 1 : 0 }
for $\ (undef, "x") { print STDOUT show(), "\n"; }
{ local $\ = "!\n"; print STDOUT show(); }
print show(), "\n";
