#!/usr/bin/perl
use strict;
use warnings;
# *_ = $hashref: %_ is that hash until the block ends
%_ = (a => 1);
sub show { return join(",", map { "$_=" . ($_{$_} // "u") } qw(a b)) }
print show(), "\n";
my $r = {a => 5, b => 6};
for my $x ($r) { local %_; *_ = $x; print show(), "\n"; $_{b}++; print join("-", @_{qw(a b)}), "\n"; }
print show(), " $r->{b}\n";
{ local %_ = (b => 2); print show(), " ", scalar(keys %_), "\n"; }
print join(",", %_), "\n";
